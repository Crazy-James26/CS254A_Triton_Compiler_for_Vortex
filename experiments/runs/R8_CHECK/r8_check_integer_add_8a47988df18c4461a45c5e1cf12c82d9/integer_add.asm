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
	sw	a0, 24(sp)
	lw	t1, 0(a0)
	lw	a5, 8(a0)
	lw	a3, 16(a0)
	lw	a0, 24(a0)
	sw	t1, 20(sp)
	sw	a5, 16(sp)
	sw	a3, 12(sp)
	sw	a0, 8(sp)
	#APP
	csrr	a4, 3286
	#NO_APP
	sw	a4, 4(sp)
	#APP
	csrr	a2, 3283
	#NO_APP
	#APP
	csrr	a6, 3295
	#NO_APP
	slli	a1, a4, 5
	slli	a4, a4, 7
	slli	t0, a2, 2
	add	a7, a6, t0
	add	a4, a4, t0
	add	t1, t1, a4
	csrr	t2, tmask
	mv	t3, a2
	j	.LBB0_2
.LBB0_1:                                # %join_stub28
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t5
	sw	t4, 0(a7)
	sltiu	t4, t3, 16
	addi	t3, t3, 16
	addi	a7, a7, 64
	addi	t1, t1, 64
	xori	t4, t4, 1
	vx_pred_n	t4, t2
	bnez	t4, .LBB0_4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	t4, 0
	add	t5, a1, t3
	slt	t6, t5, a0
	vx_split_n	t5, t6
	beqz	t6, .LBB0_1
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	lw	t4, 0(t1)
	j	.LBB0_1
.LBB0_4:
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	t1, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t1
	#NO_APP
	add	a6, a6, t0
	addi	t0, a6, 128
	add	a5, a5, a4
	csrr	t2, tmask
	mv	t3, a2
	j	.LBB0_6
.LBB0_5:                                # %join_stub27
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t5
	sw	t4, 0(t0)
	sltiu	t4, t3, 16
	addi	t3, t3, 16
	addi	t0, t0, 64
	addi	a5, a5, 64
	xori	t4, t4, 1
	vx_pred_n	t4, t2
	bnez	t4, .LBB0_8
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	li	t4, 0
	add	t5, a1, t3
	slt	t6, t5, a0
	vx_split_n	t5, t6
	beqz	t6, .LBB0_5
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	t4, 0(a5)
	j	.LBB0_5
.LBB0_8:
	#APP
	.insn r 11, 4, 0, zero, a7, t1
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
	lw	a7, -128(a5)
	lw	t0, 0(a5)
	add	a7, t0, a7
	sw	a7, 0(a3)
	j	.LBB0_9
.LBB0_12:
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
