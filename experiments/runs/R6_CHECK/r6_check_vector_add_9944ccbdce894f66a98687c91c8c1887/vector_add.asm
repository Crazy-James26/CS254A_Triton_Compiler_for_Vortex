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
	sw	a0, 24(sp)
	lw	t6, 0(a0)
	lw	a7, 8(a0)
	lw	a5, 16(a0)
	lw	a0, 24(a0)
	sw	t6, 20(sp)
	sw	a7, 16(sp)
	sw	a5, 12(sp)
	sw	a0, 8(sp)
	#APP
	csrr	t0, 3286
	#NO_APP
	sw	t0, 4(sp)
	slli	a1, t0, 5
	#APP
	csrr	a2, 3283
	#NO_APP
	slli	t0, t0, 7
	#APP
	csrr	a3, 3289
	#NO_APP
	#APP
	csrr	t1, 3295
	#NO_APP
	sltiu	t4, a2, 32
	slli	t2, a2, 2
	vx_split_n	a6, t4
	slli	a4, a3, 2
	beqz	t4, .LBB0_5
# %bb.1:
	add	s0, t0, t2
	add	t3, t1, t2
	csrr	t5, tmask
	add	t6, t6, s0
	fmv.w.x	fa5, zero
	mv	s0, a2
	j	.LBB0_3
.LBB0_2:                                # %join_stub34
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	s1
	fsw	fa4, 0(t3)
	add	s0, s0, a3
	add	t6, t6, a4
	add	t3, t3, a4
	sltiu	s1, s0, 32
	xori	s1, s1, 1
	vx_pred_n	s1, t5
	bnez	s1, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	add	s1, a1, s0
	slt	s2, s1, a0
	vx_split_n	s1, s2
	fmv.s	fa4, fa5
	beqz	s2, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	flw	fa4, 0(t6)
	j	.LBB0_2
.LBB0_5:                                # %join_stub35
	vx_join	a6
	#APP
	csrr	t3, 3280
	#NO_APP
	#APP
	csrr	t5, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t5
	#NO_APP
	vx_split_n	a6, t4
	beqz	t4, .LBB0_14
# %bb.6:
	add	t1, t2, t1
	add	t0, t0, t2
	csrr	t2, tmask
	addi	t4, t1, 128
	add	a7, a7, t0
	fmv.w.x	fa5, zero
	mv	t6, a2
	j	.LBB0_8
.LBB0_7:                                # %join_stub32
                                        #   in Loop: Header=BB0_8 Depth=1
	vx_join	s0
	fsw	fa4, 0(t4)
	add	t6, t6, a3
	add	t4, t4, a4
	add	a7, a7, a4
	sltiu	s0, t6, 32
	xori	s0, s0, 1
	vx_pred_n	s0, t2
	bnez	s0, .LBB0_10
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	add	s0, a1, t6
	slt	s1, s0, a0
	vx_split_n	s0, s1
	fmv.s	fa4, fa5
	beqz	s1, .LBB0_7
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	flw	fa4, 0(a7)
	j	.LBB0_7
.LBB0_10:
	#APP
	.insn r 11, 4, 0, zero, t3, t5
	#NO_APP
	addi	a7, t1, 128
	add	a5, a5, t0
	csrr	t0, tmask
	j	.LBB0_12
.LBB0_11:                               # %join_stub
                                        #   in Loop: Header=BB0_12 Depth=1
	vx_join	t1
	add	a2, a2, a3
	add	a7, a7, a4
	add	a5, a5, a4
	sltiu	t1, a2, 32
	xori	t1, t1, 1
	vx_pred_n	t1, t0
	bnez	t1, .LBB0_15
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	add	t1, a1, a2
	slt	t2, t1, a0
	vx_split_n	t1, t2
	beqz	t2, .LBB0_11
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=1
	flw	fa5, -128(a7)
	flw	fa4, 0(a7)
	fadd.s	fa5, fa5, fa4
	fsw	fa5, 0(a5)
	j	.LBB0_11
.LBB0_14:
	#APP
	.insn r 11, 4, 0, zero, t3, t5
	#NO_APP
.LBB0_15:                               # %join_stub33
	vx_join	a6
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
