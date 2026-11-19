	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.round_half,"axR",@progbits
	.globl	round_half                      # -- Begin function round_half
	.p2align	2
	.type	round_half,@function
round_half:                             # @round_half
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	lw	a3, 0(a0)
	lw	a1, 8(a0)
	lw	s0, 16(a0)
	sw	a0, 28(sp)
	sw	a3, 24(sp)
	sw	a1, 20(sp)
	sw	s0, 16(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 12(sp)
	slli	s1, a0, 7
	#APP
	csrr	s2, 3283
	#NO_APP
	slli	a4, a0, 9
	#APP
	csrr	s3, 3295
	#NO_APP
	csrr	a2, tmask
	slli	a5, s2, 2
	add	a4, a4, a5
	add	s3, a5, s3
	addi	a5, s2, -64
	add	a4, a4, a3
	addi	a3, s3, 128
	addi	a4, a4, 128
	fmv.w.x	fa5, zero
	j	.LBB0_2
.LBB0_1:                                # %join_stub27
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a6
	fsw	fa4, 64(a3)
	addi	a6, a5, 64
	addi	a4, a4, 256
	sltu	a5, a6, a5
	xori	a7, a5, 1
	addi	a3, a3, 256
	vx_pred_n	a7, a2
	mv	a5, a6
	bnez	a7, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	add	a6, s1, a5
	addi	a7, a6, 64
	slt	t0, a7, s0
	vx_split_n	a7, t0
	fmv.s	fa4, fa5
	beqz	t0, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, -128(a4)
.LBB0_4:                                # %join_stub30
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a7
	fsw	fa4, -128(a3)
	addi	a7, a6, 80
	slt	t0, a7, s0
	vx_split_n	a7, t0
	fmv.s	fa4, fa5
	beqz	t0, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, -64(a4)
.LBB0_6:                                # %join_stub29
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a7
	fsw	fa4, -64(a3)
	addi	a7, a6, 96
	slt	t0, a7, s0
	vx_split_n	a7, t0
	fmv.s	fa4, fa5
	beqz	t0, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, 0(a4)
.LBB0_8:                                # %join_stub28
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a7
	fsw	fa4, 0(a3)
	addi	a6, a6, 112
	slt	a7, a6, s0
	vx_split_n	a6, a7
	fmv.s	fa4, fa5
	beqz	a7, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, 64(a4)
	j	.LBB0_1
.LBB0_10:
	#APP
	csrr	a2, 3280
	#NO_APP
	#APP
	csrr	a3, 3282
	#NO_APP
	slli	a0, a0, 8
	#APP
	.insn r 11, 4, 0, zero, a2, a3
	#NO_APP
	slli	a2, s2, 1
	add	a0, a0, a2
	add	s4, a1, a0
	csrr	s5, tmask
	j	.LBB0_12
.LBB0_11:                               # %join_stub
                                        #   in Loop: Header=BB0_12 Depth=1
	vx_join	s6
	sltiu	a0, s2, 112
	addi	s2, s2, 16
	addi	s3, s3, 64
	addi	s4, s4, 32
	xori	a0, a0, 1
	vx_pred_n	a0, s5
	bnez	a0, .LBB0_14
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	add	a0, s1, s2
	slt	a0, a0, s0
	vx_split_n	s6, a0
	beqz	a0, .LBB0_11
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=1
	flw	fa0, 0(s3)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	sh	a0, 0(s4)
	j	.LBB0_11
.LBB0_14:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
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
