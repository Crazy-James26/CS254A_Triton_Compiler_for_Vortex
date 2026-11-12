	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.integer_add,"axR",@progbits
	.globl	integer_add                     # -- Begin function integer_add
	.p2align	2
	.type	integer_add,@function
integer_add:                            # @integer_add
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
	csrr	t2, 3286
	#NO_APP
	add	t0, a6, a4
	slli	t1, t2, 5
	slli	t2, t2, 7
	add	t2, t2, a4
	csrr	t3, tmask
	mv	t4, a1
	j	.LBB0_3
.LBB0_2:                                # %join_stub32
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	t6
	sw	t5, 0(t0)
	add	t4, t4, a2
	add	t2, t2, a3
	add	t0, t0, a3
	sltiu	t5, t4, 32
	xori	t5, t5, 1
	vx_pred_n	t5, t3
	bnez	t5, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	t5, 0
	lw	t6, 24(a0)
	add	s0, t1, t4
	slt	s0, s0, t6
	vx_split_n	t6, s0
	beqz	s0, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	lw	t5, 0(a0)
	add	t5, t5, t2
	lw	t5, 0(t5)
	j	.LBB0_2
.LBB0_5:                                # %join_stub33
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
	csrr	t2, 3286
	#NO_APP
	add	a7, a4, a6
	addi	t3, a7, 128
	slli	a6, t2, 5
	slli	t2, t2, 7
	add	t4, t2, a4
	csrr	t5, tmask
	mv	t6, a1
	j	.LBB0_8
.LBB0_7:                                # %join_stub30
                                        #   in Loop: Header=BB0_8 Depth=1
	vx_join	s1
	sw	s0, 0(t3)
	add	t6, t6, a2
	add	t3, t3, a3
	add	t4, t4, a3
	sltiu	s0, t6, 32
	xori	s0, s0, 1
	vx_pred_n	s0, t5
	bnez	s0, .LBB0_10
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	li	s0, 0
	lw	s1, 24(a0)
	add	s2, a6, t6
	slt	s2, s2, s1
	vx_split_n	s1, s2
	beqz	s2, .LBB0_7
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	lw	s0, 8(a0)
	add	s0, s0, t4
	lw	s0, 0(s0)
	j	.LBB0_7
.LBB0_10:
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	addi	a7, a7, 128
	add	a4, t2, a4
	csrr	t0, tmask
	j	.LBB0_12
.LBB0_11:                               # %join_stub
                                        #   in Loop: Header=BB0_12 Depth=1
	vx_join	t1
	add	a1, a1, a2
	add	a7, a7, a3
	add	a4, a4, a3
	sltiu	t1, a1, 32
	xori	t1, t1, 1
	vx_pred_n	t1, t0
	bnez	t1, .LBB0_15
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	lw	t1, 24(a0)
	add	t2, a6, a1
	slt	t2, t2, t1
	vx_split_n	t1, t2
	beqz	t2, .LBB0_11
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=1
	lw	t2, -128(a7)
	lw	t3, 0(a7)
	lw	t4, 16(a0)
	add	t2, t3, t2
	add	t4, t4, a4
	sw	t2, 0(t4)
	j	.LBB0_11
.LBB0_14:
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
.LBB0_15:                               # %join_stub31
	vx_join	a5
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	integer_add, .Lfunc_end0-integer_add
                                        # -- End function
	.globl	__vx_kentry_integer_add
	.type	__vx_kentry_integer_add,@function
.set __vx_kentry_integer_add, integer_add
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym integer_add
