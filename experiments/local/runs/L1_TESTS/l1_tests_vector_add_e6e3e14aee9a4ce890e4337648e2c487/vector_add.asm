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
	lw	t2, 0(a0)
	lw	a5, 8(a0)
	lw	a3, 16(a0)
	lw	a0, 24(a0)
	sw	t2, 20(sp)
	sw	a5, 16(sp)
	sw	a3, 12(sp)
	sw	a0, 8(sp)
	#APP
	csrr	a4, 3286
	#NO_APP
	sw	a4, 4(sp)
	slli	a1, a4, 5
	#APP
	csrr	a2, 3283
	#NO_APP
	#APP
	csrr	a6, 3295
	#NO_APP
	slli	a4, a4, 7
	csrr	a7, tmask
	slli	t1, a2, 2
	add	t0, a6, t1
	add	a4, a4, t1
	add	t2, t2, a4
	fmv.w.x	fa5, zero
	mv	t3, a2
	j	.LBB0_2
.LBB0_1:                                # %join_stub28
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t4
	fsw	fa4, 0(t0)
	sltiu	t4, t3, 16
	addi	t3, t3, 16
	addi	t0, t0, 64
	addi	t2, t2, 64
	xori	t4, t4, 1
	vx_pred_n	t4, a7
	bnez	t4, .LBB0_4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	add	t4, a1, t3
	slt	t5, t4, a0
	vx_split_n	t4, t5
	fmv.s	fa4, fa5
	beqz	t5, .LBB0_1
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, 0(t2)
	j	.LBB0_1
.LBB0_4:
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	t0, 3282
	#NO_APP
	add	a6, a6, t1
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	t1, a6, 128
	add	a5, a5, a4
	csrr	t2, tmask
	fmv.w.x	fa5, zero
	mv	t3, a2
	j	.LBB0_6
.LBB0_5:                                # %join_stub27
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t4
	fsw	fa4, 0(t1)
	sltiu	t4, t3, 16
	addi	t3, t3, 16
	addi	t1, t1, 64
	addi	a5, a5, 64
	xori	t4, t4, 1
	vx_pred_n	t4, t2
	bnez	t4, .LBB0_8
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	add	t4, a1, t3
	slt	t5, t4, a0
	vx_split_n	t4, t5
	fmv.s	fa4, fa5
	beqz	t5, .LBB0_5
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 0(a5)
	j	.LBB0_5
.LBB0_8:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	a5, a6, 128
	add	a3, a3, a4
	csrr	a4, tmask
	j	.LBB0_10
.LBB0_9:                                # %join_stub
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a6
	sltiu	a6, a2, 16
	addi	a2, a2, 16
	addi	a5, a5, 64
	addi	a3, a3, 64
	xori	a6, a6, 1
	vx_pred_n	a6, a4
	bnez	a6, .LBB0_12
.LBB0_10:                               # =>This Inner Loop Header: Depth=1
	add	a6, a1, a2
	slt	a7, a6, a0
	vx_split_n	a6, a7
	beqz	a7, .LBB0_9
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=1
	flw	fa5, -128(a5)
	flw	fa4, 0(a5)
	fadd.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	j	.LBB0_9
.LBB0_12:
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
