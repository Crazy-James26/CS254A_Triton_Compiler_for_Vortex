"""Lower the pinned TTIR text to cooperative SIMT C++, then use Vortex LLVM."""

from dataclasses import dataclass
import math
import re
from backend.vortex.affine import Poly, Address, Less, All, rectangular


@dataclass(frozen=True)
class Type:
    element: str
    shape: tuple = ()

    @staticmethod
    def parse(text):
        text = text.strip()
        if text.startswith('tensor<'):
            match = re.fullmatch(r'tensor<((?:\d+x)*)(.+)>', text)
            if not match:
                raise NotImplementedError(f'unsupported tensor type: {text}')
            dims = tuple(int(d) for d in match[1].split('x') if d)
            return Type(match[2], dims)
        return Type(text)

    @property
    def pointer(self):
        return self.element.startswith('!tt.ptr<')

    @property
    def pointee(self):
        if not self.pointer:
            raise TypeError(self.element)
        return self.element[len('!tt.ptr<'):-1].split(',')[0].strip()

    @property
    def ctype(self):
        if self.pointer:
            return Type(self.pointee).ctype+'*'
        mapping = dict(f16='_Float16', f32='float', i1='uint8_t', i8='int8_t',
                       i16='int16_t', i32='int32_t', i64='int64_t', index='int32_t')
        if self.element not in mapping:
            raise NotImplementedError(f'unsupported element type: {self.element}')
        return mapping[self.element]

    @property
    def size(self):
        return 4 if self.pointer else dict(f16=2, f32=4, i1=1, i8=1, i16=2, i32=4, i64=8, index=4)[self.element]


@dataclass
class Value:
    type: Type
    expression: object
    typed: bool = False
    pattern: object = None
    layout: str = 'row_major'

    def at(self, indices):
        expression = self.expression(tuple(indices))
        if not self.typed and self.type.element.startswith('i') and not self.type.pointer:
            return f'static_cast<{self.type.ctype}>({expression})'
        return expression


def split_top(text, delimiter=','):
    result, start, depth = [], 0, 0
    for i, character in enumerate(text):
        if character in '<([{': depth += 1
        if character in '>)]}': depth -= 1
        if character == delimiter and depth == 0:
            result.append(text[start:i].strip()); start = i+1
    result.append(text[start:].strip())
    return result


class Lowerer:
    def __init__(self, text, num_warps=4, enable_wgmma=False, enable_dxa=False):
        self.text = text
        self.num_warps = num_warps
        self.values = {}
        self.lines = []
        self.local_bytes = 0
        self.metadata = {}
        self.enable_wgmma = enable_wgmma
        self.tensor_call_sites = 0
        self.enable_dxa = enable_dxa
        self.dxa_descriptors = []
        self.dxa_decisions = []
        self.uniform_symbols = {f'p{axis}': f'blockIdx.{axis}' for axis in 'xyz'}
        self.nonnegative_symbols = set(self.uniform_symbols)
        self.uses = {}

    @staticmethod
    def symbol(name):
        return 'v_'+name.lstrip('%').replace('#', '_').replace(':', '_')

    def emit(self, line):
        self.lines.append('  '+line)

    @staticmethod
    def flat_index(indices, shape):
        if not shape: return '0'
        terms = [f'({index})*{math.prod(shape[i+1:])}' for i, index in enumerate(indices)]
        return '('+'+'.join(terms)+')'

    @staticmethod
    def coordinates(index, shape):
        return tuple(f'(({index})/{math.prod(shape[i+1:])}%{extent})' for i, extent in enumerate(shape))

    def allocate(self, name, ty):
        self.local_bytes = (self.local_bytes+15)//16*16
        offset = self.local_bytes
        self.local_bytes += math.prod(ty.shape)*ty.size
        if self.local_bytes > 16384:
            raise NotImplementedError(f'tile needs {self.local_bytes} bytes of local memory')
        symbol = self.symbol(name)
        self.emit(f'auto {symbol} = reinterpret_cast<{ty.ctype}*>(smem+{offset});')
        return Value(ty, lambda indices: f'{symbol}[{self.flat_index(indices, ty.shape)}]', typed=True)

    def materialize(self, name, ty, expression):
        if not ty.shape:
            symbol = self.symbol(name)
            self.emit(f'{ty.ctype} {symbol} = {expression(())};')
            return Value(ty, lambda indices: symbol, typed=True)
        value = self.allocate(name, ty)
        coords = self.coordinates('i', ty.shape)
        self.emit(f'for (uint32_t i=tid; i<{math.prod(ty.shape)}; i+=nt) {{')
        self.emit(f'  {value.at(coords)} = {expression(coords)};')
        self.emit('}')
        self.emit('__syncthreads();')
        return value

    @staticmethod
    def constant(text, ty):
        match = re.search(r'\barith.constant (.+?) : ', text)
        if not match: raise ValueError(text)
        value = match[1]
        if value.startswith('dense<'):
            value = value[len('dense<'):-1]
        if value in {'true', 'false'}: return '1' if value == 'true' else '0'
        if value.startswith('['):
            raise NotImplementedError('non-splat dense constant')
        if ty.element == 'f32' and value.startswith('0x'):
            return f'float_bits({value}u)'
        if ty.element == 'f16' and value.startswith('0xH'):
            return f'half_bits(0x{value[3:]}u)'
        return value+'f' if ty.element == 'f32' and ('.' in value or 'e' in value.lower()) else value

    def operation(self, text):
        name = None
        if text.startswith('%'):
            name, text = text.split(' = ', 1)
        opcode = text.split(' ', 1)[0]
        operands = re.findall(r'%[A-Za-z0-9_]+(?:#\d+)?', text)
        args = [self.values[operand] for operand in operands]
        result = None
        if opcode == 'arith.constant':
            ty = Type.parse(text.rsplit(' : ', 1)[1])
            constant = self.constant(text, ty)
            result = Value(ty, lambda indices, c=constant: c)
        elif opcode in {'tt.get_program_id', 'tt.get_num_programs'}:
            axis = re.search(r'tt.get_(?:program_id|num_programs) ([xyz])', text)[1]
            source = 'blockIdx' if opcode == 'tt.get_program_id' else 'gridDim'
            result = Value(Type('i32'), lambda indices, a=axis, s=source: f'uint32_t({s}.{a})')
        elif opcode == 'tt.make_range':
            start = int(re.search(r'start = (-?\d+)', text)[1])
            ty = Type.parse(text.rsplit(' : ', 1)[1])
            result = Value(ty, lambda indices, s=start: f'({indices[0]}+{s})')
        elif opcode in {'tt.splat', 'tt.broadcast', 'tt.expand_dims', 'tt.trans'}:
            ty = Type.parse(text.rsplit(' -> ', 1)[1])
            source = args[0]
            if opcode == 'tt.splat':
                result = Value(ty, lambda indices: source.at(()))
            elif opcode == 'tt.expand_dims':
                axis = int(re.search(r'axis = (\d+)', text)[1])
                result = Value(ty, lambda indices: source.at(indices[:axis]+indices[axis+1:]))
            elif opcode == 'tt.broadcast':
                result = Value(ty, lambda indices: source.at(tuple('0' if d == 1 else i for d, i in zip(source.type.shape, indices))))
            else:
                order = tuple(map(int, re.search(r'order = array<i32: ([^>]+)>', text)[1].split(',')))
                result = Value(ty, lambda indices: source.at(tuple(indices[order.index(i)] for i in range(len(order)))))
        elif opcode == 'tt.addptr':
            result = Value(args[0].type, lambda indices: f'({args[0].at(indices)}+{args[1].at(indices)})')
        elif opcode == 'tt.load':
            pointer = args[0]
            ty = Type(pointer.type.pointee, pointer.type.shape)
            result = self.dxa_load(name, ty, args) if self.enable_dxa else None
            if result is None:
                result = self.materialize(name, ty, lambda indices:
                    f'({args[1].at(indices)} ? *({pointer.at(indices)}) : {args[2].at(indices) if len(args)>2 else "0"})'
                    if len(args)>1 else f'*({pointer.at(indices)})')
        elif opcode == 'tt.store':
            pointer, data = args[:2]
            coords = self.coordinates('i', pointer.type.shape)
            count = math.prod(pointer.type.shape)
            self.emit(f'for (uint32_t i=tid; i<{count}; i+=nt) {{')
            predicate = args[2].at(coords) if len(args)>2 else 'true'
            self.emit(f'  if ({predicate}) *({pointer.at(coords)}) = {data.at(coords)};')
            self.emit('}')
        elif opcode in {'arith.addi', 'arith.subi', 'arith.muli', 'arith.addf', 'arith.subf', 'arith.mulf', 'arith.divf', 'arith.andi', 'arith.ori', 'arith.xori', 'arith.divsi', 'arith.remsi'}:
            symbol = {'addi': '+', 'subi': '-', 'muli': '*', 'addf': '+', 'subf': '-', 'mulf': '*', 'divf': '/',
                      'andi': '&', 'ori': '|', 'xori': '^', 'divsi': '/', 'remsi': '%'}[opcode.split('.')[1]]
            ty = args[0].type
            if opcode in {'arith.addi', 'arith.subi', 'arith.muli'}:
                unsigned = 'uint64_t' if ty.size == 8 else 'uint32_t'
                result = Value(ty, lambda indices: f'({unsigned}({args[0].at(indices)}) {symbol} {unsigned}({args[1].at(indices)}))')
            else:
                result = Value(ty, lambda indices: f'({args[0].at(indices)} {symbol} {args[1].at(indices)})')
        elif opcode in {'arith.cmpi', 'arith.cmpf'}:
            predicate = text.split(' ', 2)[1].rstrip(',')
            symbol = {'slt': '<', 'sle': '<=', 'sgt': '>', 'sge': '>=', 'eq': '==', 'ne': '!=',
                      'olt': '<', 'ole': '<=', 'ogt': '>', 'oge': '>=', 'oeq': '==', 'one': '!='}.get(predicate)
            if symbol is None: raise NotImplementedError(predicate)
            if opcode == 'arith.cmpf' and predicate == 'one':
                result = Value(Type('i1', args[0].type.shape), lambda indices:
                    f'(!__builtin_isnan({args[0].at(indices)}) && !__builtin_isnan({args[1].at(indices)}) && ({args[0].at(indices)} != {args[1].at(indices)}))')
            else:
                result = Value(Type('i1', args[0].type.shape), lambda indices: f'({args[0].at(indices)} {symbol} {args[1].at(indices)})')
        elif opcode in {'arith.extsi', 'arith.extui', 'arith.trunci', 'arith.sitofp', 'arith.uitofp', 'arith.fptosi', 'arith.extf', 'arith.truncf', 'arith.index_cast'}:
            ty = Type.parse(text.rsplit(' to ', 1)[1])
            if opcode in {'arith.extui', 'arith.uitofp'}:
                unsigned = f'uint{args[0].type.size*8}_t'
                result = Value(ty, lambda indices: f'static_cast<{ty.ctype}>({unsigned}({args[0].at(indices)}))')
            else:
                result = Value(ty, lambda indices: f'static_cast<{ty.ctype}>({args[0].at(indices)})')
        elif opcode == 'arith.select':
            result = Value(args[1].type, lambda indices: f'({args[0].at(indices)} ? {args[1].at(indices)} : {args[2].at(indices)})')
        elif opcode == 'tt.dot':
            a, b, c = args[:3]
            m, k = a.type.shape
            k2, n = b.type.shape
            if k != k2: raise ValueError('dot K dimensions disagree')
            if self.enable_wgmma:
                result = self.tensor_dot(name, a, b, c)
            else:
                result = self.allocate(name, c.type)
                self.emit(f'for (uint32_t i=tid; i<{m*n}; i+=nt) {{')
                indices = (f'(i/{n})', f'(i%{n})')
                self.emit(f'  float acc = {c.at(indices)};')
                self.emit(f'  for (uint32_t k=0; k<{k2}; ++k)')
                self.emit(f'    acc += float({a.at((indices[0], "k"))}) * float({b.at(("k", indices[1]))});')
                self.emit(f'  {result.at(indices)} = acc;')
                self.emit('}')
                self.emit('__syncthreads();')
        elif opcode == 'tt.return':
            self.emit('return;')
        else:
            raise NotImplementedError(f'unsupported TTIR operation: {text}')
        if result is not None:
            self.attach_pattern(opcode, text, args, result)
            self.values[name] = result

    def attach_pattern(self, opcode, text, args, result):
        if opcode == 'arith.constant':
            raw = result.expression(()).rstrip('f')
            if re.fullmatch(r'-?\d+', raw):
                result.pattern = lambda indices, n=int(raw): Poly.constant(n)
            elif re.fullmatch(r'[-+0-9.eE]+', raw) and float(raw) == 0:
                result.pattern = lambda indices: Poly.constant(0)
        elif opcode == 'tt.get_program_id':
            axis = re.search(r'tt.get_program_id ([xyz])', text)[1]
            result.pattern = lambda indices, a=axis: Poly.variable('p'+a)
        elif opcode == 'tt.make_range':
            start = int(re.search(r'start = (-?\d+)', text)[1])
            result.pattern = lambda indices, s=start: indices[0]+s
        elif args and all(arg.pattern is not None for arg in args):
            source = args[0]
            if opcode == 'tt.splat':
                result.pattern = lambda indices: source.pattern(())
            elif opcode == 'tt.expand_dims':
                axis = int(re.search(r'axis = (\d+)', text)[1])
                result.pattern = lambda indices: source.pattern(indices[:axis]+indices[axis+1:])
            elif opcode == 'tt.broadcast':
                result.pattern = lambda indices: source.pattern(tuple(Poly.constant(0) if d == 1 else i for d, i in zip(source.type.shape, indices)))
            elif opcode == 'tt.addptr':
                def pointer_pattern(indices):
                    base, offset = args[0].pattern(indices), args[1].pattern(indices)
                    return Address(base.argument, base.offset+offset)
                result.pattern = pointer_pattern
            elif opcode in {'arith.addi', 'arith.subi', 'arith.muli'}:
                def arithmetic(indices):
                    left, right = args[0].pattern(indices), args[1].pattern(indices)
                    return left+right if opcode == 'arith.addi' else left-right if opcode == 'arith.subi' else left*right
                result.pattern = arithmetic
            elif opcode == 'arith.cmpi' and text.startswith('arith.cmpi slt,'):
                result.pattern = lambda indices: Less(args[0].pattern(indices), args[1].pattern(indices))
            elif opcode == 'arith.andi':
                result.pattern = lambda indices: All(args[0].pattern(indices), args[1].pattern(indices))
            elif opcode in {'arith.extsi', 'arith.trunci', 'arith.index_cast'}:
                result.pattern = source.pattern

    def dxa_load(self, name, ty, args):
        decision = dict(result=name, eligible=False)
        self.dxa_decisions.append(decision)
        try:
            if ty.element != 'f16' or len(ty.shape) != 2 or len(args) != 3:
                raise ValueError('requires a masked rank-two FP16 load with zero fill')
            if any(arg.pattern is None for arg in args): raise ValueError('address/mask/fill has no affine proof')
            coordinates = (Poly.variable('r'), Poly.variable('c'))
            if args[2].pattern(coordinates) != Poly.constant(0): raise ValueError('nonzero padding')
            proof = rectangular(args[0].pattern(coordinates), args[1].pattern(coordinates))
            row, column = proof.pop('row_origin'), proof.pop('column_origin')
            if any(atom not in self.nonnegative_symbols
                   for poly in [row, column] for term in poly.terms for atom in term):
                raise ValueError('tile origin is not proven nonnegative')
            row_cpp, column_cpp = row.cpp(self.uniform_symbols), column.cpp(self.uniform_symbols)
        except (ValueError, TypeError, KeyError, AttributeError) as error:
            decision['reason'] = str(error)
            return None
        slot = len(self.dxa_descriptors)
        if slot >= 16: raise NotImplementedError('DXA descriptor slots exhausted')
        block_major = self.uses.get(name) == [('tt.dot', 1)] and ty.shape[1] == 8
        descriptor = dict(slot=slot, **proof, tile=list(ty.shape), element_bytes=2,
                          layout='block_major' if block_major else 'row_major',
                          row_coordinate=row_cpp, column_coordinate=column_cpp)
        self.dxa_descriptors.append(descriptor)
        decision.update(eligible=True, slot=slot, layout=descriptor['layout'])
        value = self.allocate(name, ty)
        value.layout = descriptor['layout']
        self.emit('{')
        self.emit('vortex::barrier ready(1);')
        self.emit('if (get_sub_group_id()==0) {')
        self.emit('  ready.expect_tx(1);')
        self.emit(f'  vx_dxa_issue_2d_wg({slot},ready.id(),&{value.at(("0", "0"))},{column_cpp},{row_cpp});')
        self.emit('}')
        self.emit('ready.arrive_and_wait();')
        self.emit('}')
        return value

    def tensor_dot(self, name, a, b, c):
        m, k = a.type.shape
        _, n = b.type.shape
        if (self.num_warps != 4 or m % 16 or n % 8 or k % 8
                or a.type.element != 'f16' or b.type.element != 'f16' or c.type.element != 'f32'):
            raise NotImplementedError('WGMMA requires four warps, FP16/FP32 and M%16=N%8=K%8=0')
        if not a.typed: a = self.materialize(name+'_a', a.type, a.at)
        if not b.typed: b = self.materialize(name+'_b', b.type, b.at)
        result = self.allocate(name, c.type)
        direct_b = b.layout == 'block_major' and n == 8
        staging = b if direct_b else self.allocate(name+'_bstage', Type('f16', (8, 8)))
        self.tensor_call_sites += 1
        self.emit('{')
        self.emit('using Tcu = vortex::tensor::wgmma_context<4, vortex::tensor::fp16, vortex::tensor::fp32, false, 8>;')
        row, col = '(mi+warp*4+lane/2+(r%2)*2)', '(ni+lane%2+(r/2)*2)'
        initial = c.at((row, col))
        self.emit('const uint32_t warp=tid/4;')
        if 'lane' in initial: self.emit('const uint32_t lane=vx_thread_id();')
        self.emit(f'auto bp = reinterpret_cast<uint16_t*>(&{staging.at(("0", "0"))});')
        self.emit(f'for (uint32_t mi=0; mi<{m}; mi+=16) {{')
        self.emit(f'for (uint32_t ni=0; ni<{n}; ni+=8) {{')
        self.emit('Tcu::fragment_acc accumulator;')
        self.emit('#pragma unroll')
        self.emit('for (uint32_t r=0; r<8; ++r) {')
        self.emit(f'  accumulator.data[r] = {initial};')
        self.emit('}')
        self.emit(f'for (uint32_t ki=0; ki<{k}; ki+=8) {{')
        if not direct_b:
            self.emit('for (uint32_t j=tid; j<64; j+=nt) {')
            self.emit(f'  bp[Tcu::b_blockmajor_idx(j/8,j%8)] = *reinterpret_cast<const uint16_t*>(&{b.at(("(ki+j/8)", "(ni+j%8)"))});')
            self.emit('}')
            self.emit('__syncthreads();')
        self.emit('Tcu::fragment_a fragment;')
        self.emit(f'Tcu::load_matrix_sync(fragment, &{a.at(("(mi+warp*4)", "ki"))}, {k});')
        self.emit('auto descriptor = vortex::tensor::vx_make_smem_desc('+('bp+ki*8' if direct_b else 'bp')+',0);')
        self.emit('Tcu::wgmma_sync(accumulator,fragment,descriptor,accumulator);')
        self.emit('__syncthreads();')
        self.emit('}')
        self.emit(f'Tcu::store_matrix_sync(&{result.at(("(mi+warp*4)", "ni"))},accumulator,{n});')
        self.emit('}}')
        self.emit('}')
        self.emit('__syncthreads();')
        return result

    def copy_value(self, destination, source):
        if destination.type.shape:
            shape = destination.type.shape
            indices = self.coordinates('i', shape)
            self.emit(f'for (uint32_t i=tid; i<{math.prod(shape)}; i+=nt) {{')
            self.emit(f'  {destination.at(indices)} = {source.at(indices)};')
            self.emit('}')
            self.emit('__syncthreads();')
        else:
            self.emit(f'{destination.at(())} = {source.at(())};')

    def lower_for(self, header, body):
        result_name, loop = header.split(' = scf.for ', 1)
        match = re.match(r'(%\w+) = (%\w+) to (%\w+) step (%\w+)', loop)
        if not match: raise NotImplementedError(header)
        induction, lower, upper, step = match.groups()
        step_value = self.values[step].expression(())
        if not re.fullmatch(r'\d+', step_value) or int(step_value) <= 0:
            raise NotImplementedError('loop step must be a positive constant')
        iter_args = re.search(r'iter_args\((.*)\) ->', loop)
        pairs = [part.split(' = ') for part in split_top(iter_args[1])] if iter_args else []
        carried = []
        for i, (argument, initial) in enumerate(pairs):
            value = self.values[initial]
            carried.append(self.materialize(result_name+f'_carry{i}', value.type, value.at))
        outer = self.values.copy()
        induction_symbol = self.symbol(result_name)+'_index'
        self.values[induction] = Value(Type('i32'), lambda indices: induction_symbol, typed=True)
        atom = 'iv:'+induction_symbol
        self.values[induction].pattern = lambda indices: Poly.variable(atom)
        self.uniform_symbols[atom] = induction_symbol
        lower_literal = outer[lower].expression(())
        if re.fullmatch(r'\d+', lower_literal): self.nonnegative_symbols.add(atom)
        for (argument, _), value in zip(pairs, carried): self.values[argument] = value
        self.emit(f'for (int32_t {induction_symbol}={outer[lower].at(())}; {induction_symbol}<{outer[upper].at(())}; {induction_symbol}+={step_value}) {{')
        if not body[-1].startswith('scf.yield'):
            raise ValueError('expected loop yield terminator')
        self.lower_block(body[:-1])
        yielded = re.findall(r'%[A-Za-z0-9_]+(?:#\d+)?', body[-1])
        if len(yielded) != len(carried): raise ValueError('loop yield arity mismatch')
        temporaries = []
        for i, operand in enumerate(yielded):
            value = self.values[operand]
            temporaries.append(self.materialize(result_name+f'_yield{i}', value.type, value.at))
        for destination, source in zip(carried, temporaries): self.copy_value(destination, source)
        self.emit('}')
        self.values = outer
        if len(carried) == 1: self.values[result_name] = carried[0]
        else:
            base = result_name.split(':')[0]
            for i, value in enumerate(carried): self.values[f'{base}#{i}'] = value

    def lower_block(self, lines):
        i = 0
        while i < len(lines):
            line = lines[i]
            if ' = scf.for ' in line:
                depth, end = 1, i+1
                while depth:
                    if end >= len(lines): raise ValueError('unterminated loop')
                    depth += lines[end].count('{')-lines[end].count('}')
                    end += 1
                self.lower_for(line, lines[i+1:end-1])
                i = end
            else:
                self.operation(line)
                i += 1

    def lower(self):
        # The version-pinned printer emits single-line locations and operations.
        text = '\n'.join(line for line in self.text.splitlines() if not line.lstrip().startswith('#loc'))
        text = re.sub(r' loc\([^()]*\)', '', text)
        match = re.search(r'tt.func (?:public )?@([A-Za-z0-9_]+)\(([^\n]*)\).*?\{\n', text)
        if not match: raise ValueError('expected one public TTIR function')
        function, arguments = match[1], split_top(match[2])
        fields, abi, offset, alignment = [], [], 0, 1
        for i, argument in enumerate(arguments):
            if not argument: continue
            name, type_text = argument.split(':', 1)
            type_text = type_text.split(' {', 1)[0].strip()
            ty = Type.parse(type_text)
            size = 8 if ty.pointer else ty.size
            offset = (offset+size-1)//size*size
            alignment = max(alignment, size)
            field_type = 'uint64_t' if ty.pointer else ty.ctype
            fields.append(f'  {field_type} a{i};')
            expression = f'reinterpret_cast<{ty.ctype}>(uintptr_t(arg->a{i}))' if ty.pointer else f'arg->a{i}'
            self.values[name.strip()] = Value(ty, lambda indices, e=expression: e)
            if ty.pointer:
                self.values[name.strip()].pattern = lambda indices, n=i: Address(n, Poly.constant(0))
            elif ty.element.startswith('i'):
                self.values[name.strip()].pattern = lambda indices, n=i: Poly.variable(f'a{n}')
                self.uniform_symbols[f'a{i}'] = f'arg->a{i}'
            abi.append(dict(type=type_text, offset=offset, bytes=size, pointer=ty.pointer))
            offset += size
        self.emit('const uint32_t tid = threadIdx.x, nt = blockDim.x;')
        self.emit('auto smem = reinterpret_cast<uint8_t*>(__local_mem());')
        body_lines = []
        depth = 1
        for line in text[match.end():].splitlines():
            line = line.strip()
            depth += line.count('{')-line.count('}')
            if depth == 0: break
            if line: body_lines.append(line)
        for line in body_lines:
            operation = line.split(' = ', 1)[1] if line.startswith('%') and ' = ' in line else line
            opcode = operation.split(' ', 1)[0]
            for index, operand in enumerate(re.findall(r'%[A-Za-z0-9_]+(?:#\d+)?', operation)):
                self.uses.setdefault(operand, []).append((opcode, index))
        self.lower_block(body_lines)
        if not self.lines[-1].strip().startswith('return'):
            raise ValueError('unterminated TTIR function')
        total = (offset+alignment-1)//alignment*alignment
        self.metadata = dict(name=function, abi=abi, args_size=total,
                             shared=(self.local_bytes+15)//16*16,
                             block_threads=4*self.num_warps,
                             wgmma_call_sites=self.tensor_call_sites,
                             wgmma_uops_per_warp_instruction=2*4*2,
                             dxa_descriptors=self.dxa_descriptors, dxa_decisions=self.dxa_decisions)
        helpers = '''#include <vx_spawn2.h>
#include <stdint.h>
#include <stddef.h>
'''
        if self.tensor_call_sites: helpers += '#include <vx_tensor.h>\n'
        if self.dxa_descriptors: helpers += '#include <vx_dxa.h>\n#include <vx_barrier.h>\n'
        body = '\n'.join(self.lines)
        if 'float_bits(' in body:
            helpers += 'static inline float float_bits(uint32_t x) { union { uint32_t u; float f; } v; v.u=x; return v.f; }\n'
        if 'half_bits(' in body:
            helpers += 'static inline _Float16 half_bits(uint16_t x) { union { uint16_t u; _Float16 f; } v; v.u=x; return v.f; }\n'
        header = 'struct KernelArgs {\n'+'\n'.join(fields)+'\n};\n'
        checks = f'static_assert(sizeof(KernelArgs)=={total}, "kernel argument ABI size");\n'
        checks += ''.join(f'static_assert(offsetof(KernelArgs,a{i})=={entry["offset"]}, "argument offset");\n' for i, entry in enumerate(abi))
        return helpers+header+checks+f'__kernel void {function}(KernelArgs* __UNIFORM__ arg) {{\n'+'\n'.join(self.lines)+'\n}\n'
