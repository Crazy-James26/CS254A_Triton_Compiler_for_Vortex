"""Lower the pinned TTIR text to cooperative SIMT C++, then use Vortex LLVM."""

from dataclasses import dataclass
import math
import re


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
    def __init__(self, text, num_warps=4):
        self.text = text
        self.num_warps = num_warps
        self.values = {}
        self.lines = []
        self.local_bytes = 0
        self.metadata = {}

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
        symbol = 'v_'+name.lstrip('%')
        self.emit(f'auto {symbol} = reinterpret_cast<{ty.ctype}*>(smem+{offset});')
        return Value(ty, lambda indices: f'{symbol}[{self.flat_index(indices, ty.shape)}]', typed=True)

    def materialize(self, name, ty, expression):
        if not ty.shape:
            symbol = 'v_'+name.lstrip('%')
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
        operands = re.findall(r'%[A-Za-z0-9_]+', text)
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
            self.values[name] = result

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
            abi.append(dict(type=type_text, offset=offset, bytes=size, pointer=ty.pointer))
            offset += size
        self.emit('const uint32_t tid = threadIdx.x, nt = blockDim.x;')
        self.emit('auto smem = reinterpret_cast<uint8_t*>(__local_mem());')
        for line in text[match.end():].splitlines():
            line = line.strip()
            if line == '}': break
            if line: self.operation(line)
        if not self.lines[-1].strip().startswith('return'):
            raise ValueError('unterminated TTIR function')
        total = (offset+alignment-1)//alignment*alignment
        self.metadata = dict(name=function, abi=abi, args_size=total,
                             shared=(self.local_bytes+15)//16*16,
                             block_threads=4*self.num_warps)
        helpers = '''#include <vx_spawn2.h>
#include <stdint.h>
#include <stddef.h>
'''
        body = '\n'.join(self.lines)
        if 'float_bits(' in body:
            helpers += 'static inline float float_bits(uint32_t x) { union { uint32_t u; float f; } v; v.u=x; return v.f; }\n'
        if 'half_bits(' in body:
            helpers += 'static inline _Float16 half_bits(uint16_t x) { union { uint16_t u; _Float16 f; } v; v.u=x; return v.f; }\n'
        header = 'struct KernelArgs {\n'+'\n'.join(fields)+'\n};\n'
        checks = f'static_assert(sizeof(KernelArgs)=={total}, "kernel argument ABI size");\n'
        checks += ''.join(f'static_assert(offsetof(KernelArgs,a{i})=={entry["offset"]}, "argument offset");\n' for i, entry in enumerate(abi))
        return helpers+header+checks+f'__kernel void {function}(KernelArgs* __UNIFORM__ arg) {{\n'+'\n'.join(self.lines)+'\n}\n'
