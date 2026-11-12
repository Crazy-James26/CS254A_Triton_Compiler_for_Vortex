	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.vector_add,"axR",@progbits
	.globl	vector_add                      # -- Begin function vector_add
	.p2align	2
	.type	vector_add,@function
vector_add:                             # @vector_add
# %bb.0:
	addi	sp, sp, -48
	sw	a0, 4(sp)
	#APP
	csrr	a1, 3283
	#NO_APP
	#APP
	csrr	a2, 3289
	#NO_APP
	#APP
	csrr	a6, 3295
	#NO_APP
	sltiu	a7, a1, 32
	slli	a4, a1, 2
	vx_split_n	a5, a7
	slli	a3, a2, 2
	beqz	a7, .LBB0_5
# %bb.1:
	#APP
	csrr	t4, 3286
	#NO_APP
	lw	t0, 24(a0)
	add	t1, a6, a4
	csrr	t2, tmask
	slli	t3, t4, 5
	slli	t4, t4, 7
	add	t4, t4, a4
	fmv.w.x	fa5, zero
	mv	t5, a1
	j	.LBB0_3
.LBB0_2:                                # %join_stub30
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	t6
	fsw	fa4, 0(t1)
	add	t5, t5, a2
	add	t4, t4, a3
	add	t1, t1, a3
	sltiu	t6, t5, 32
	xori	t6, t6, 1
	vx_pred_n	t6, t2
	bnez	t6, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	add	t6, t3, t5
	slt	s0, t6, t0
	vx_split_n	t6, s0
	fmv.s	fa4, fa5
	beqz	s0, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	lw	s0, 0(a0)
	add	s0, s0, t4
	flw	fa4, 0(s0)
	j	.LBB0_2
.LBB0_5:                                # %join_stub31
	vx_join	a5
	#APP
	csrr	t0, 3280
	#NO_APP
	#APP
	csrr	t1, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	vx_split_n	a5, a7
	beqz	a7, .LBB0_14
# %bb.6:
	#APP
	csrr	t3, 3286
	#NO_APP
	lw	t2, 24(a0)
	add	a7, a4, a6
	csrr	t4, tmask
	addi	t5, a7, 128
	slli	a6, t3, 5
	slli	t3, t3, 7
	add	t6, t3, a4
	fmv.w.x	fa5, zero
	mv	s0, a1
	j	.LBB0_8
.LBB0_7:                                # %join_stub28
                                        #   in Loop: Header=BB0_8 Depth=1
	vx_join	s1
	fsw	fa4, 0(t5)
	add	s0, s0, a2
	add	t5, t5, a3
	add	t6, t6, a3
	sltiu	s1, s0, 32
	xori	s1, s1, 1
	vx_pred_n	s1, t4
	bnez	s1, .LBB0_10
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	add	s1, a6, s0
	slt	s2, s1, t2
	vx_split_n	s1, s2
	fmv.s	fa4, fa5
	beqz	s2, .LBB0_7
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	lw	s2, 8(a0)
	add	s2, s2, t6
	flw	fa4, 0(s2)
	j	.LBB0_7
.LBB0_10:
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	t0, 24(a0)
	addi	a7, a7, 128
	add	a4, t3, a4
	csrr	t1, tmask
	j	.LBB0_12
.LBB0_11:                               # %join_stub
                                        #   in Loop: Header=BB0_12 Depth=1
	vx_join	t2
	add	a1, a1, a2
	add	a7, a7, a3
	add	a4, a4, a3
	sltiu	t2, a1, 32
	xori	t2, t2, 1
	vx_pred_n	t2, t1
	bnez	t2, .LBB0_15
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	add	t2, a6, a1
	slt	t3, t2, t0
	vx_split_n	t2, t3
	beqz	t3, .LBB0_11
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=1
	flw	fa5, -128(a7)
	flw	fa4, 0(a7)
	lw	t3, 16(a0)
	fadd.s	fa5, fa5, fa4
	add	t3, t3, a4
	fsw	fa5, 0(t3)
	j	.LBB0_11
.LBB0_14:
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
.LBB0_15:                               # %join_stub29
	vx_join	a5
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	vector_add, .Lfunc_end0-vector_add
                                        # -- End function
	.globl	__vx_kentry_vector_add
	.type	__vx_kentry_vector_add,@function
.set __vx_kentry_vector_add, vector_add
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym vector_add
