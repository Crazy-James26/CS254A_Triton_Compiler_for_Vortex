	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.store_then_overlapping_store,"axR",@progbits
	.globl	store_then_overlapping_store    # -- Begin function store_then_overlapping_store
	.p2align	2
	.type	store_then_overlapping_store,@function
store_then_overlapping_store:           # @store_then_overlapping_store
# %bb.0:
	addi	sp, sp, -32
	sw	a0, 0(sp)
	#APP
	csrr	a1, 3283
	#NO_APP
	#APP
	csrr	a2, 3289
	#NO_APP
	#APP
	csrr	a4, 3295
	#NO_APP
	sltiu	t1, a1, 8
	slli	a5, a1, 2
	vx_split_n	a6, t1
	slli	a3, a2, 2
	beqz	t1, .LBB0_3
# %bb.1:
	lw	t0, 0(a0)
	add	a7, a4, a5
	add	t0, t0, a5
	csrr	t2, tmask
	mv	t3, a1
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(t0)
	add	t3, t3, a2
	add	t0, t0, a3
	sltiu	t4, t3, 8
	fsw	fa5, 0(a7)
	add	a7, a7, a3
	vx_pred	t4, t2
	bnez	t4, .LBB0_2
.LBB0_3:                                # %join_stub31
	vx_join	a6
	#APP
	csrr	a6, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	sltiu	t0, a1, 16
	vx_split_n	t2, t0
	beqz	t0, .LBB0_6
# %bb.4:
	lw	t4, 0(a0)
	add	t3, a5, a4
	addi	t3, t3, 32
	add	t4, t4, a5
	csrr	t5, tmask
	mv	t6, a1
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(t4)
	add	t6, t6, a2
	add	t4, t4, a3
	sltiu	s0, t6, 16
	fsw	fa5, 0(t3)
	add	t3, t3, a3
	vx_pred	s0, t5
	bnez	s0, .LBB0_5
.LBB0_6:                                # %join_stub30
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	vx_split_n	t2, t1
	beqz	t1, .LBB0_9
# %bb.7:
	lw	t4, 8(a0)
	add	t1, a4, a5
	csrr	t3, tmask
	lui	t5, 263168
	fmv.w.x	fa5, t5
	lui	t5, 264704
	fmv.w.x	fa4, t5
	lui	t5, 265728
	add	t4, t4, a5
	fmv.w.x	fa3, t5
	mv	t5, a1
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	flw	fa2, 0(t1)
	add	t5, t5, a2
	add	t1, t1, a3
	sltiu	t6, t5, 8
	fdiv.s	fa2, fa2, fa5
	fdiv.s	fa2, fa2, fa4
	fdiv.s	fa2, fa2, fa3
	fsw	fa2, 0(t4)
	add	t4, t4, a3
	vx_pred	t6, t3
	bnez	t6, .LBB0_8
.LBB0_9:                                # %join_stub29
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	vx_split_n	a6, t0
	beqz	t0, .LBB0_12
# %bb.10:
	lw	a7, 8(a0)
	neg	a0, a3
	add	t0, a5, a4
	csrr	a4, tmask
	sub	a7, a7, a5
	lui	t1, 273536
	addi	a5, t0, 32
	addi	a7, a7, 60
	fmv.w.x	fa5, t1
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	flw	fa4, 0(a5)
	add	a1, a1, a2
	add	a5, a5, a3
	sltiu	t0, a1, 16
	fadd.s	fa4, fa4, fa5
	fsw	fa4, 0(a7)
	add	a7, a7, a0
	vx_pred	t0, a4
	bnez	t0, .LBB0_11
.LBB0_12:                               # %join_stub
	vx_join	a6
	addi	sp, sp, 32
	ret
.Lfunc_end0:
	.size	store_then_overlapping_store, .Lfunc_end0-store_then_overlapping_store
                                        # -- End function
	.globl	__vx_kentry_store_then_overlapping_store
	.type	__vx_kentry_store_then_overlapping_store,@function
.set __vx_kentry_store_then_overlapping_store, store_then_overlapping_store
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym store_then_overlapping_store
