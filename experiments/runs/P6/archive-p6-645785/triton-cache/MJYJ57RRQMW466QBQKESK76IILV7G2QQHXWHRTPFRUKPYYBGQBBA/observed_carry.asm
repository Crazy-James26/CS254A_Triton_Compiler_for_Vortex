	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.observed_carry,"axR",@progbits
	.globl	observed_carry                  # -- Begin function observed_carry
	.p2align	2
	.type	observed_carry,@function
observed_carry:                         # @observed_carry
# %bb.0:
	addi	sp, sp, -160
	sw	ra, 156(sp)                     # 4-byte Folded Spill
	sw	a0, 68(sp)
	#APP
	csrr	s6, 3283
	#NO_APP
	#APP
	csrr	a4, 3289
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	sltiu	a2, s6, 128
	slli	t6, s6, 2
	vx_split_n	a1, a2
	slli	a5, a4, 2
	sw	a2, 64(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_3
# %bb.1:                                # %.preheader12.preheader
	add	a2, a7, t6
	csrr	a3, tmask
	mv	a6, s6
.LBB0_2:                                # %.preheader12
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a6, a6, a4
	add	a2, a2, a5
	sltiu	t0, a6, 128
	vx_pred	t0, a3
	bnez	t0, .LBB0_2
.LBB0_3:                                # %join_stub42
	vx_join	a1
	#APP
	csrr	t2, 3280
	#NO_APP
	#APP
	csrr	t3, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 15
	li	a2, 16
	blt	a1, a2, .LBB0_20
# %bb.4:
	li	t4, 0
	addi	s10, a7, 512
	addi	a3, t2, 256
	#APP
	csrr	a1, 3281
	#NO_APP
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	addi	t5, a7, 1024
	addi	s9, a7, 1280
	lui	a1, 131072
	srli	a2, s6, 2
	addi	a6, a7, 1152
	sw	a6, 52(sp)                      # 4-byte Folded Spill
	add	a6, a7, t6
	sw	a6, 36(sp)                      # 4-byte Folded Spill
	csrr	a6, tmask
	sw	a6, 48(sp)                      # 4-byte Folded Spill
	lui	a6, 524288
	slli	t0, a3, 4
	addi	a1, a1, -4
	slli	a2, a2, 7
	add	t1, s9, t6
	sw	t1, 32(sp)                      # 4-byte Folded Spill
	sw	t6, 8(sp)                       # 4-byte Folded Spill
	add	t6, s10, t6
	sw	t6, 28(sp)                      # 4-byte Folded Spill
	sw	t0, 20(sp)                      # 4-byte Folded Spill
	addi	t0, t0, 1
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	and	a1, s6, a1
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	add	s9, s9, a2
	sw	s9, 40(sp)                      # 4-byte Folded Spill
	sw	s10, 24(sp)                     # 4-byte Folded Spill
	add	s10, s10, a2
	addi	s11, s10, 16
	addi	a6, a6, 1
	sw	a6, 12(sp)                      # 4-byte Folded Spill
	sw	a3, 56(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	addi	t4, t4, 1
.LBB0_6:                                # %join_stub40
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a1
	lw	a3, 56(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 15
	srai	a2, a1, 31
	srli	a2, a2, 28
	add	a1, a1, a2
	srai	a1, a1, 4
	slt	a1, t4, a1
	xori	a1, a1, 1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	vx_pred_n	a1, a2
	bnez	a1, .LBB0_19
.LBB0_7:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_13 Depth 2
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_18 Depth 2
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	beqz	a1, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a3, t3
	#NO_APP
	j	.LBB0_10
.LBB0_9:                                #   in Loop: Header=BB0_7 Depth=1
	lw	t0, 12(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a3, t0
	#NO_APP
	#APP
	csrr	a1, 3286
	#NO_APP
	slli	a2, t4, 4
	slli	a1, a1, 4
	lw	t6, 24(sp)                      # 4-byte Folded Reload
	lw	a6, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a6, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, t3
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, a3, t0
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a1, a1, 3
	mv	t6, t5
	lw	a6, 16(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a6, a1, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_10:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a3, t3
	#NO_APP
	#APP
	csrr	a1, tid
	#NO_APP
	srli	t0, a1, 1
	andi	t6, a1, 1
	slli	s7, a1, 2
	slli	a1, a1, 4
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	add	a2, t0, a2
	addi	a6, t6, 2
	addi	s0, t6, 4
	addi	s1, t6, 6
	andi	s2, s7, 4
	slli	s7, t0, 5
	andi	t0, a1, -32
	slli	a2, a2, 3
	or	a1, s7, s2
	add	s4, s10, s2
	add	s2, s11, s2
	or	s5, a2, t6
	addi	ra, a2, 16
	or	s3, a2, a6
	or	s8, a2, s0
	or	a2, a2, s1
	add	s4, s4, s7
	addi	s9, a1, 8
	addi	a3, a1, 64
	addi	t1, a1, 72
	add	s7, s2, s7
	slli	s5, s5, 2
	or	a1, ra, t6
	slli	s3, s3, 2
	or	a6, ra, a6
	slli	s8, s8, 2
	or	s0, ra, s0
	slli	a2, a2, 2
	or	s1, ra, s1
	add	s2, s10, s9
	add	ra, s10, a3
	add	s5, a7, s5
	slli	a1, a1, 2
	add	s3, a7, s3
	slli	a6, a6, 2
	add	a1, a7, a1
	add	a6, a7, a6
	flw	ft0, 0(s5)
	flw	ft1, 0(a1)
	flw	ft2, 0(s3)
	flw	ft3, 0(a6)
	add	a1, s10, t1
	add	s8, a7, s8
	slli	s0, s0, 2
	add	a2, a7, a2
	slli	s1, s1, 2
	add	s0, a7, s0
	add	s1, a7, s1
	flw	ft4, 0(s8)
	flw	ft5, 0(s0)
	flw	ft6, 0(a2)
	flw	ft7, 0(s1)
	#APP
	csrr	a2, ng
	#NO_APP
	flw	fs8, 0(s4)
	flw	fs9, 0(s2)
	flw	fs10, 0(ra)
	flw	fs11, 0(a1)
	add	s9, s11, s9
	add	a3, s11, a3
	sub	a1, t5, a2
	add	t1, s11, t1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(s7)
	flw	fs9, 0(s9)
	flw	fs10, 0(a3)
	flw	fs11, 0(t1)
	slli	t6, t6, 2
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	add	t0, a1, t0
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a2
	add	t0, t0, t6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	fsw	ft0, 0(t0)
	fsw	ft2, 8(t0)
	fsw	ft4, 16(t0)
	fsw	ft6, 24(t0)
	fsw	ft1, 64(t0)
	fsw	ft3, 72(t0)
	fsw	ft5, 80(t0)
	fsw	ft7, 88(t0)
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a2
	beqz	a2, .LBB0_5
# %bb.11:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	csrr	s7, 3286
	#NO_APP
	#APP
	csrr	s4, 3287
	#NO_APP
	addi	t4, t4, 1
	lw	t0, 24(a0)
	lw	t6, 28(a0)
	slli	s7, s7, 4
	slli	s4, s4, 3
	mul	a2, t0, t4
	mul	s2, a2, t6
	csrr	a2, tmask
	slli	s2, s2, 2
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	mv	s5, s6
	j	.LBB0_13
.LBB0_12:                               # %join_stub39
                                        #   in Loop: Header=BB0_13 Depth=2
	vx_join	ra
	add	s5, s5, a4
	add	a6, a6, a5
	sltiu	a3, s5, 128
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_15
.LBB0_13:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	a3, s5, 3
	andi	t1, s5, 7
	or	s1, a3, s7
	or	s0, t1, s4
	slt	a3, s1, t0
	slt	t1, s0, t6
	and	a3, a3, t1
	vx_split_n	ra, a3
	beqz	a3, .LBB0_12
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=2
	flw	fa5, 0(a6)
	lw	a3, 16(a0)
	mul	t1, s1, t6
	slli	s0, s0, 2
	slli	t1, t1, 2
	add	a3, a3, s2
	add	t1, t1, s0
	add	a3, a3, t1
	fsw	fa5, 0(a3)
	j	.LBB0_12
.LBB0_15:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_7 Depth=1
	csrr	a2, tmask
	lw	a6, 32(sp)                      # 4-byte Folded Reload
	mv	t0, s6
.LBB0_16:                               # %.preheader
                                        #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a6)
	add	t0, t0, a4
	sltiu	a3, t0, 128
	fsw	fa5, -768(a6)
	add	a6, a6, a5
	vx_pred	a3, a2
	bnez	a3, .LBB0_16
# %bb.17:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	csrr	a2, tmask
	lw	a6, 28(sp)                      # 4-byte Folded Reload
	mv	t0, s6
.LBB0_18:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a6)
	add	t0, t0, a4
	sltiu	a3, t0, 128
	fsw	fa5, -512(a6)
	add	a6, a6, a5
	vx_pred	a3, a2
	bnez	a3, .LBB0_18
	j	.LBB0_6
.LBB0_19:                               # %.loopexit11.loopexit
	lw	t6, 8(sp)                       # 4-byte Folded Reload
.LBB0_20:                               # %.loopexit11
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a2
	beqz	a2, .LBB0_25
# %bb.21:
	#APP
	csrr	t0, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	add	a7, a7, t6
	slli	t0, t0, 4
	slli	t1, t1, 3
	csrr	t2, tmask
	j	.LBB0_23
.LBB0_22:                               # %join_stub
                                        #   in Loop: Header=BB0_23 Depth=1
	vx_join	t3
	add	s6, s6, a4
	add	a7, a7, a5
	sltiu	a6, s6, 128
	xori	a6, a6, 1
	vx_pred_n	a6, t2
	bnez	a6, .LBB0_25
.LBB0_23:                               # =>This Inner Loop Header: Depth=1
	srli	a6, s6, 3
	andi	t3, s6, 7
	or	t4, a6, t0
	or	a6, t3, t1
	slt	t3, t4, a2
	slt	t5, a6, a3
	and	t5, t3, t5
	vx_split_n	t3, t5
	beqz	t5, .LBB0_22
# %bb.24:                               #   in Loop: Header=BB0_23 Depth=1
	lw	t5, 16(a0)
	flw	fa5, 0(a7)
	mul	t4, t4, a3
	slli	t4, t4, 2
	add	t4, t5, t4
	slli	a6, a6, 2
	add	a6, t4, a6
	fsw	fa5, 0(a6)
	j	.LBB0_22
.LBB0_25:                               # %join_stub38
	vx_join	a1
	lw	ra, 156(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 160
	ret
.Lfunc_end0:
	.size	observed_carry, .Lfunc_end0-observed_carry
                                        # -- End function
	.globl	__vx_kentry_observed_carry
	.type	__vx_kentry_observed_carry,@function
.set __vx_kentry_observed_carry, observed_carry
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym observed_carry
