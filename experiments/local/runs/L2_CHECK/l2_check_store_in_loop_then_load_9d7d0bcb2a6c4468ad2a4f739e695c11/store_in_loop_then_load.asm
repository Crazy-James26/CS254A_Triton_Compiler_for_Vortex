	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.store_in_loop_then_load,"axR",@progbits
	.globl	store_in_loop_then_load         # -- Begin function store_in_loop_then_load
	.p2align	2
	.type	store_in_loop_then_load,@function
store_in_loop_then_load:                # @store_in_loop_then_load
# %bb.0:
	addi	sp, sp, -32
	lw	a6, 0(a0)
	lw	a5, 8(a0)
	lw	a1, 16(a0)
	sw	a0, 16(sp)
	sw	a6, 12(sp)
	sw	a5, 8(sp)
	sw	a1, 4(sp)
	#APP
	csrr	t0, 3283
	#NO_APP
	#APP
	csrr	t1, 3295
	#NO_APP
	slli	a0, t0, 2
	add	a2, t1, a0
	sw	zero, 0(a2)
	#APP
	csrr	a3, 3280
	#NO_APP
	#APP
	csrr	a4, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	addi	a7, t1, 64
	sltiu	t3, t0, 8
	vx_split_n	t2, t3
	beqz	t3, .LBB0_2
# %bb.1:
	add	t4, a6, a0
	flw	fa5, 0(t4)
	add	t4, a7, a0
	fsw	fa5, 0(t4)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	flw	fa5, 0(t4)
	fmv.w.x	fa4, zero
	lui	t4, 263168
	fadd.s	fa5, fa5, fa4
	fmv.w.x	fa4, t4
	lui	t4, 264704
	fdiv.s	fa5, fa5, fa4
	fmv.w.x	fa4, t4
	lui	t4, 265728
	fdiv.s	fa5, fa5, fa4
	fmv.w.x	fa4, t4
	fdiv.s	fa5, fa5, fa4
	add	t4, a5, a0
	fsw	fa5, 0(t4)
	j	.LBB0_3
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
.LBB0_3:                                # %join_stub5
	addi	t5, t1, 96
	addi	t4, t1, 160
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	andi	t0, t0, 7
	slli	t0, t0, 2
	add	t1, a5, t0
	flw	fa5, 0(t1)
	add	t0, t5, a0
	fsw	fa5, 0(t0)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	flw	fa5, 0(a2)
	flw	fa4, 0(t0)
	fadd.s	fa5, fa5, fa4
	add	t2, t4, a0
	fsw	fa5, 0(t2)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	flw	fa5, 0(t2)
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	vx_split_n	t4, t3
	beqz	t3, .LBB0_5
# %bb.4:
	add	t5, a6, a0
	flw	fa5, 0(t5)
	add	t5, a7, a0
	fsw	fa5, 0(t5)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	flw	fa5, 0(t5)
	lui	t5, 260096
	fmv.w.x	fa4, t5
	lui	t5, 263168
	fadd.s	fa5, fa5, fa4
	fmv.w.x	fa4, t5
	lui	t5, 264704
	fdiv.s	fa5, fa5, fa4
	fmv.w.x	fa4, t5
	lui	t5, 265728
	fdiv.s	fa5, fa5, fa4
	fmv.w.x	fa4, t5
	fdiv.s	fa5, fa5, fa4
	add	t5, a5, a0
	fsw	fa5, 0(t5)
	j	.LBB0_6
.LBB0_5:
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
.LBB0_6:                                # %join_stub4
	vx_join	t4
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	flw	fa5, 0(t1)
	fsw	fa5, 0(t0)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	flw	fa5, 0(a2)
	flw	fa4, 0(t0)
	fadd.s	fa5, fa5, fa4
	fsw	fa5, 0(t2)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	flw	fa5, 0(t2)
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	vx_split_n	t4, t3
	beqz	t3, .LBB0_8
# %bb.7:
	add	a6, a6, a0
	flw	fa5, 0(a6)
	add	a7, a7, a0
	lui	a6, 262144
	fsw	fa5, 0(a7)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	flw	fa5, 0(a7)
	lui	a7, 263168
	fmv.w.x	fa4, a6
	lui	a6, 264704
	fadd.s	fa5, fa5, fa4
	fmv.w.x	fa4, a7
	lui	a7, 265728
	fdiv.s	fa5, fa5, fa4
	fmv.w.x	fa4, a6
	fdiv.s	fa5, fa5, fa4
	fmv.w.x	fa4, a7
	fdiv.s	fa5, fa5, fa4
	add	a5, a5, a0
	fsw	fa5, 0(a5)
	j	.LBB0_9
.LBB0_8:
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
.LBB0_9:                                # %join_stub
	vx_join	t4
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	flw	fa5, 0(t1)
	fsw	fa5, 0(t0)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	flw	fa5, 0(a2)
	flw	fa4, 0(t0)
	fadd.s	fa5, fa5, fa4
	fsw	fa5, 0(t2)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	flw	fa5, 0(t2)
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	flw	fa5, 0(a2)
	add	a0, a1, a0
	fsw	fa5, 0(a0)
	addi	sp, sp, 32
	ret
.Lfunc_end0:
	.size	store_in_loop_then_load, .Lfunc_end0-store_in_loop_then_load
                                        # -- End function
	.globl	__vx_kentry_store_in_loop_then_load
	.type	__vx_kentry_store_in_loop_then_load,@function
.set __vx_kentry_store_in_loop_then_load, store_in_loop_then_load
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym store_in_loop_then_load
