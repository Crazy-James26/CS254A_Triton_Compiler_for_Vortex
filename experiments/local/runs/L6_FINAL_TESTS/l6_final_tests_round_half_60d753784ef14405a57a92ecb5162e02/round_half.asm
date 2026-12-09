	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.round_half,"axR",@progbits
	.globl	round_half                      # -- Begin function round_half
	.p2align	2
	.type	round_half,@function
round_half:                             # @round_half
# %bb.0:
	addi	sp, sp, -32
	lw	a7, 0(a0)
	lw	a4, 8(a0)
	lw	a1, 16(a0)
	sw	a0, 16(sp)
	sw	a7, 12(sp)
	sw	a4, 8(sp)
	sw	a1, 4(sp)
	#APP
	csrr	a5, 3286
	#NO_APP
	sw	a5, 0(sp)
	slli	a0, a5, 7
	#APP
	csrr	a2, 3283
	#NO_APP
	slli	a3, a5, 9
	#APP
	csrr	t0, 3295
	#NO_APP
	csrr	a6, tmask
	slli	t1, a2, 2
	add	t2, a3, t1
	add	a3, t1, t0
	addi	t1, a2, -64
	add	t2, t2, a7
	addi	a7, a3, 128
	addi	t0, t2, 128
	fmv.w.x	fa5, zero
	j	.LBB0_2
.LBB0_1:                                # %join_stub31
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t2
	fsw	fa4, 64(a7)
	addi	t2, t1, 64
	addi	t0, t0, 256
	sltu	t1, t2, t1
	xori	t3, t1, 1
	addi	a7, a7, 256
	vx_pred_n	t3, a6
	mv	t1, t2
	bnez	t3, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	add	t2, a0, t1
	addi	t3, t2, 64
	slt	t4, t3, a1
	vx_split_n	t3, t4
	fmv.s	fa4, fa5
	beqz	t4, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, -128(t0)
.LBB0_4:                                # %join_stub34
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t3
	fsw	fa4, -128(a7)
	addi	t3, t2, 80
	slt	t4, t3, a1
	vx_split_n	t3, t4
	fmv.s	fa4, fa5
	beqz	t4, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, -64(t0)
.LBB0_6:                                # %join_stub33
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t3
	fsw	fa4, -64(a7)
	addi	t3, t2, 96
	slt	t4, t3, a1
	vx_split_n	t3, t4
	fmv.s	fa4, fa5
	beqz	t4, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, 0(t0)
.LBB0_8:                                # %join_stub32
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t3
	fsw	fa4, 0(a7)
	addi	t2, t2, 112
	slt	t3, t2, a1
	vx_split_n	t2, t3
	fmv.s	fa4, fa5
	beqz	t3, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, 64(t0)
	j	.LBB0_1
.LBB0_10:
	#APP
	csrr	t5, 3280
	#NO_APP
	#APP
	csrr	t6, 3282
	#NO_APP
	slli	t2, a5, 8
	slli	t3, a2, 1
	lui	a5, 817152
	lui	t4, 32769
	lui	s0, 208896
	li	a6, 126
	lui	a7, 2048
	li	t0, 125
	li	t1, -1
	add	s1, t2, t3
	lui	t2, 522240
	addi	t3, t4, -1
	addi	t4, s0, 1
	add	a4, a4, s1
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	csrr	t5, tmask
	lui	t6, 8
	addi	t6, t6, -512
	li	s0, 31
	slli	s0, s0, 10
	j	.LBB0_14
.LBB0_11:                               #   in Loop: Header=BB0_14 Depth=1
	slli	s4, s6, 18
	srli	s4, s4, 31
	add	s6, s6, t3
	add	s4, s6, s4
	srli	s4, s4, 13
	or	s2, s4, s2
.LBB0_12:                               # %join_stub29
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s3
	sh	s2, 0(a4)
.LBB0_13:                               # %join_stub30
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s1
	sltiu	s1, a2, 112
	addi	a2, a2, 16
	addi	a3, a3, 64
	addi	a4, a4, 32
	xori	s1, s1, 1
	vx_pred_n	s1, t5
	bnez	s1, .LBB0_22
.LBB0_14:                               # =>This Inner Loop Header: Depth=1
	add	s1, a0, a2
	slt	s2, s1, a1
	vx_split_n	s1, s2
	beqz	s2, .LBB0_13
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	s2, 0(a3)
	slli	s3, s2, 1
	srli	s2, s2, 31
	srli	s6, s3, 1
	slli	s2, s2, 15
	add	s3, s6, a5
	srli	s3, s3, 24
	sltiu	s4, s3, 15
	vx_split	s3, s4
	bnez	s4, .LBB0_11
# %bb.16:                               #   in Loop: Header=BB0_14 Depth=1
	sltu	s5, s6, t4
	vx_split	s4, s5
	bnez	s5, .LBB0_21
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	srli	s7, s6, 23
	sltiu	s8, s7, 113
	vx_split_n	s5, s8
	beqz	s8, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_14 Depth=1
	sub	s8, a6, s7
	slli	s6, s6, 9
	sub	s7, t0, s7
	srli	s6, s6, 9
	sll	s7, t1, s7
	or	s6, s6, a7
	not	s7, s7
	add	s7, s6, s7
	srl	s6, s6, s8
	andi	s6, s6, 1
	add	s6, s7, s6
	srl	s6, s6, s8
	or	s2, s6, s2
	j	.LBB0_20
.LBB0_19:                               #   in Loop: Header=BB0_14 Depth=1
	sltu	s7, t2, s6
	slli	s6, s6, 10
	srli	s6, s6, 23
	or	s6, s6, t6
	czero.eqz	s6, s6, s7
	czero.nez	s7, s0, s7
	or	s2, s7, s2
	or	s2, s6, s2
.LBB0_20:                               # %join_stub
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s5
.LBB0_21:                               # %join_stub28
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s4
	j	.LBB0_12
.LBB0_22:
	addi	sp, sp, 32
	ret
.Lfunc_end0:
	.size	round_half, .Lfunc_end0-round_half
                                        # -- End function
	.globl	__vx_kentry_round_half
	.type	__vx_kentry_round_half,@function
.set __vx_kentry_round_half, round_half
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym round_half
