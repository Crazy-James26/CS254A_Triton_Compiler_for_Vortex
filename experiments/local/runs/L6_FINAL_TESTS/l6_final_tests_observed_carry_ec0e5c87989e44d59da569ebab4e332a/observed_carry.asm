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
	sw	a0, 60(sp)
	#APP
	csrr	s4, 3283
	#NO_APP
	#APP
	csrr	a5, 3289
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	sltiu	s9, s4, 128
	slli	t5, s4, 2
	vx_split_n	a1, s9
	slli	a6, a5, 2
	beqz	s9, .LBB0_3
# %bb.1:                                # %.preheader13.preheader
	add	a2, a7, t5
	csrr	a3, tmask
	mv	a4, s4
.LBB0_2:                                # %.preheader13
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, a5
	add	a2, a2, a6
	sltiu	t0, a4, 128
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
	blt	a1, a2, .LBB0_22
# %bb.4:
	li	t4, 0
	addi	s10, a7, 512
	addi	s0, t2, 256
	#APP
	csrr	a1, 3281
	#NO_APP
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	addi	t1, a7, 1024
	addi	s8, a7, 1280
	lui	a1, 131072
	srli	a2, s4, 2
	addi	a3, a7, 1152
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	add	a3, a7, t5
	sw	a3, 32(sp)                      # 4-byte Folded Spill
	lui	a4, 524288
	slli	a3, s0, 4
	addi	a1, a1, -4
	slli	a2, a2, 7
	add	t0, s8, t5
	sw	t0, 28(sp)                      # 4-byte Folded Spill
	sw	t5, 4(sp)                       # 4-byte Folded Spill
	add	t5, s10, t5
	sw	t5, 24(sp)                      # 4-byte Folded Spill
	sw	a3, 16(sp)                      # 4-byte Folded Spill
	addi	a3, a3, 1
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	and	a1, s4, a1
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	add	s8, s8, a2
	sw	s8, 36(sp)                      # 4-byte Folded Spill
	sw	s10, 20(sp)                     # 4-byte Folded Spill
	add	s10, s10, a2
	addi	t5, s10, 16
	addi	a4, a4, 1
	sw	a4, 8(sp)                       # 4-byte Folded Spill
	sw	s9, 48(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	j	.LBB0_6
.LBB0_5:                                # %join_stub39
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 15
	srai	a2, a1, 31
	srli	a2, a2, 28
	add	a1, a1, a2
	srai	a1, a1, 4
	bge	t4, a1, .LBB0_21
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_12 Depth 2
                                        #     Child Loop BB0_15 Depth 2
                                        #     Child Loop BB0_20 Depth 2
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	beqz	a1, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s0, t3
	#NO_APP
	j	.LBB0_9
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a4, 8(sp)                       # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, s0, a4
	#NO_APP
	#APP
	csrr	a1, 3286
	#NO_APP
	slli	a2, t4, 4
	slli	a1, a1, 4
	lw	t6, 20(sp)                      # 4-byte Folded Reload
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, t3
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, s0, a4
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a1, a1, 3
	mv	t6, t1
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a1, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_9:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s0, t3
	#NO_APP
	#APP
	csrr	ra, tid
	#NO_APP
	srli	a1, ra, 1
	andi	t6, ra, 1
	slli	t0, ra, 2
	slli	ra, ra, 4
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	add	a2, a1, a2
	addi	a4, t6, 2
	addi	s0, t6, 4
	addi	s2, t6, 6
	andi	t0, t0, 4
	slli	a1, a1, 5
	andi	ra, ra, -32
	slli	a2, a2, 3
	or	s3, a1, t0
	add	s5, s10, t0
	add	t0, t5, t0
	or	s6, a2, t6
	addi	s11, a2, 16
	or	s1, a2, a4
	or	s7, a2, s0
	or	a2, a2, s2
	add	s5, s5, a1
	addi	s8, s3, 8
	addi	a3, s3, 64
	addi	s3, s3, 72
	add	t0, t0, a1
	slli	s6, s6, 2
	or	a1, s11, t6
	slli	s1, s1, 2
	or	a4, s11, a4
	slli	s7, s7, 2
	or	s0, s11, s0
	slli	a2, a2, 2
	or	s2, s11, s2
	add	s11, s10, s8
	add	s9, s10, a3
	add	s6, a7, s6
	slli	a1, a1, 2
	add	s1, a7, s1
	slli	a4, a4, 2
	add	a1, a7, a1
	add	a4, a7, a4
	flw	ft0, 0(s6)
	flw	ft1, 0(a1)
	flw	ft2, 0(s1)
	flw	ft3, 0(a4)
	add	a1, s10, s3
	add	s7, a7, s7
	slli	s0, s0, 2
	add	a2, a7, a2
	slli	s2, s2, 2
	add	s0, a7, s0
	add	s2, a7, s2
	flw	ft4, 0(s7)
	flw	ft5, 0(s0)
	flw	ft6, 0(a2)
	flw	ft7, 0(s2)
	#APP
	csrr	a2, ng
	#NO_APP
	flw	fs8, 0(s5)
	flw	fs9, 0(s11)
	flw	fs10, 0(s9)
	flw	fs11, 0(a1)
	add	s8, t5, s8
	add	a3, t5, a3
	sub	a1, t1, a2
	add	s3, t5, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t0)
	flw	fs9, 0(s8)
	flw	fs10, 0(a3)
	flw	fs11, 0(s3)
	slli	t6, t6, 2
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	add	ra, a1, ra
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a2
	add	t6, ra, t6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	fsw	ft0, 0(t6)
	fsw	ft2, 8(t6)
	fsw	ft4, 16(t6)
	fsw	ft6, 24(t6)
	fsw	ft1, 64(t6)
	fsw	ft3, 72(t6)
	fsw	ft5, 80(t6)
	fsw	ft7, 88(t6)
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	s9, 48(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, s9
	beqz	s9, .LBB0_17
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	ra, 3286
	#NO_APP
	#APP
	csrr	s6, 3287
	#NO_APP
	addi	a2, t4, 1
	lw	t0, 24(a0)
	lw	t6, 28(a0)
	slli	ra, ra, 4
	slli	s6, s6, 3
	mul	a2, t0, a2
	mul	a2, a2, t6
	csrr	s3, tmask
	slli	a2, a2, 2
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	mv	a4, s4
	j	.LBB0_12
.LBB0_11:                               # %join_stub40
                                        #   in Loop: Header=BB0_12 Depth=2
	vx_join	s5
	add	a4, a4, a5
	add	s2, s2, a6
	sltiu	a3, a4, 128
	xori	a3, a3, 1
	vx_pred_n	a3, s3
	bnez	a3, .LBB0_14
.LBB0_12:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	a3, a4, 3
	andi	s1, a4, 7
	or	s0, a3, ra
	or	s11, s1, s6
	slt	a3, s0, t0
	slt	s1, s11, t6
	and	a3, a3, s1
	vx_split_n	s5, a3
	beqz	a3, .LBB0_11
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=2
	flw	fa5, 0(s2)
	lw	a3, 16(a0)
	mul	s0, s0, t6
	slli	s11, s11, 2
	slli	s0, s0, 2
	add	a3, a3, a2
	add	s0, s0, s11
	add	a3, a3, s0
	fsw	fa5, 0(a3)
	j	.LBB0_11
.LBB0_14:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	csrr	a2, tmask
	lw	a4, 28(sp)                      # 4-byte Folded Reload
	mv	t0, s4
.LBB0_15:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a4)
	add	t0, t0, a5
	sltiu	a3, t0, 128
	fsw	fa5, -768(a4)
	add	a4, a4, a6
	vx_pred	a3, a2
	bnez	a3, .LBB0_15
# %bb.16:                               # %.loopexit11.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	j	.LBB0_18
.LBB0_17:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	s0, 56(sp)                      # 4-byte Folded Reload
.LBB0_18:                               # %join_stub41
                                        #   in Loop: Header=BB0_6 Depth=1
	addi	t4, t4, 1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	vx_split_n	a1, s9
	beqz	s9, .LBB0_5
# %bb.19:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_6 Depth=1
	csrr	a2, tmask
	lw	a4, 24(sp)                      # 4-byte Folded Reload
	mv	t0, s4
.LBB0_20:                               # %.preheader
                                        #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a4)
	add	t0, t0, a5
	sltiu	a3, t0, 128
	fsw	fa5, -512(a4)
	add	a4, a4, a6
	vx_pred	a3, a2
	bnez	a3, .LBB0_20
	j	.LBB0_5
.LBB0_21:                               # %.loopexit12.loopexit
	lw	t5, 4(sp)                       # 4-byte Folded Reload
.LBB0_22:                               # %.loopexit12
	vx_split_n	a1, s9
	beqz	s9, .LBB0_27
# %bb.23:
	#APP
	csrr	t0, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	add	a7, a7, t5
	slli	t0, t0, 4
	slli	t1, t1, 3
	csrr	t2, tmask
	j	.LBB0_25
.LBB0_24:                               # %join_stub
                                        #   in Loop: Header=BB0_25 Depth=1
	vx_join	t3
	add	s4, s4, a5
	add	a7, a7, a6
	sltiu	a4, s4, 128
	xori	a4, a4, 1
	vx_pred_n	a4, t2
	bnez	a4, .LBB0_27
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	srli	a4, s4, 3
	andi	t3, s4, 7
	or	t4, a4, t0
	or	a4, t3, t1
	slt	t3, t4, a2
	slt	t5, a4, a3
	and	t5, t3, t5
	vx_split_n	t3, t5
	beqz	t5, .LBB0_24
# %bb.26:                               #   in Loop: Header=BB0_25 Depth=1
	lw	t5, 16(a0)
	flw	fa5, 0(a7)
	mul	t4, t4, a3
	slli	t4, t4, 2
	add	t4, t5, t4
	slli	a4, a4, 2
	add	a4, t4, a4
	fsw	fa5, 0(a4)
	j	.LBB0_24
.LBB0_27:                               # %join_stub38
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
