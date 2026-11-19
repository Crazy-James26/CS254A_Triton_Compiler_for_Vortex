	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.offset_b_dot,"axR",@progbits
	.globl	offset_b_dot                    # -- Begin function offset_b_dot
	.p2align	2
	.type	offset_b_dot,@function
offset_b_dot:                           # @offset_b_dot
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	a0, 60(sp)
	lw	s4, 0(a0)
	lw	t2, 8(a0)
	lw	a1, 16(a0)
	lw	a3, 24(a0)
	lw	t3, 28(a0)
	lw	a2, 32(a0)
	li	a4, 511
	sw	s4, 56(sp)
	sw	t2, 52(sp)
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	sw	a1, 48(sp)
	sw	a3, 44(sp)
	sw	t3, 40(sp)
	sw	a2, 36(sp)
	#APP
	csrr	a5, 3283
	#NO_APP
	slli	a1, a2, 2
	#APP
	csrr	s8, 3295
	#NO_APP
	csrr	a6, tmask
	addi	s0, a5, 16
	slli	a7, a5, 1
	addi	s1, a5, 48
	srli	t0, a5, 5
	addi	s3, a5, 32
	sub	a4, a4, a5
	srli	t1, s1, 5
	srli	t4, s3, 5
	mul	t6, a2, t0
	srli	t5, s0, 5
	srli	a4, a4, 5
	mul	s2, a2, t1
	mul	s5, a2, t4
	slli	t6, t6, 1
	mul	s6, a2, t5
	andi	a4, a4, -2
	slli	s2, s2, 1
	slli	s5, s5, 1
	add	t6, s4, t6
	slli	s6, s6, 1
	add	a4, t1, a4
	add	s7, s2, s4
	add	s2, s4, s5
	add	s6, s6, s4
	addi	s4, a4, 2
	addi	s5, s7, 32
	addi	s6, s6, 32
	slt	s7, a5, a2
	sw	s8, 28(sp)                      # 4-byte Folded Spill
	j	.LBB0_2
.LBB0_1:                                # %join_stub112
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s9
	sh	s11, 96(a4)
	add	s5, s5, a1
	addi	t1, t1, 2
	addi	t0, t0, 2
	add	s2, s2, a1
	addi	t4, t4, 2
	add	t6, t6, a1
	add	s6, s6, a1
	addi	t5, t5, 2
	addi	s8, s8, 128
	xor	a4, t1, s4
	seqz	a4, a4
	vx_pred_n	a4, a6
	bnez	a4, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	s10, 0
	slt	a4, t0, a3
	and	s9, s7, a4
	vx_split_n	a4, s9
	beqz	s9, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	s9, t6, a7
	lh	s10, 0(s9)
.LBB0_4:                                # %join_stub115
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a4
	li	s11, 0
	slt	s9, s0, a2
	add	a4, s8, a7
	slt	ra, t5, a3
	sh	s10, 0(a4)
	and	ra, s9, ra
	vx_split_n	s10, ra
	beqz	ra, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	s11, s6, a7
	lh	s11, 0(s11)
.LBB0_6:                                # %join_stub114
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s10
	li	s10, 0
	sh	s11, 32(a4)
	slt	s11, t4, a3
	and	ra, s7, s11
	vx_split_n	s11, ra
	beqz	ra, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	s10, s2, a7
	lh	s10, 0(s10)
.LBB0_8:                                # %join_stub113
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s11
	li	s11, 0
	sh	s10, 64(a4)
	slt	s10, t1, a3
	and	s10, s9, s10
	vx_split_n	s9, s10
	beqz	s10, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	s10, s5, a7
	lh	s11, 0(s10)
	j	.LBB0_1
.LBB0_10:
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	t0, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	addi	a1, a0, 1024
	li	a4, 32
	slli	a0, a5, 2
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	blt	a2, a4, .LBB0_22
# %bb.11:
	li	a4, 9
	blt	t3, a4, .LBB0_22
# %bb.12:
	andi	a4, t3, 1
	bnez	a4, .LBB0_22
# %bb.13:
	addi	a4, t2, 2
	andi	a4, a4, 3
	bnez	a4, .LBB0_22
# %bb.14:
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	sw	a7, 16(sp)                      # 4-byte Folded Spill
	andi	a2, a5, 3
	srli	t1, a5, 2
	addi	s7, a5, -64
	srli	a6, s1, 2
	slli	t4, t3, 5
	srli	t5, s3, 2
	srli	s0, s0, 2
	slli	t6, a2, 2
	addi	s2, t1, 4
	mul	a4, t3, a6
	mul	s3, t3, t5
	mul	s4, t3, s0
	mul	t3, t3, t1
	slli	a4, a4, 1
	slli	s3, s3, 1
	slli	s4, s4, 1
	slli	t3, t3, 1
	add	a4, a4, t2
	add	s3, s3, t2
	add	s4, s4, t2
	add	s5, t3, t2
	addi	t2, a4, 2
	addi	t3, s3, 2
	addi	s3, s4, 2
	addi	s4, s5, 2
	csrr	a0, tmask
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	mv	s6, t1
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	add	s11, s4, t6
	andi	a4, s6, 28
	add	s8, s3, t6
	andi	t0, s0, 28
	add	s9, t3, t6
	andi	a0, t5, 28
	add	ra, t2, t6
	andi	s1, a6, 28
	addi	s10, s7, 64
	addi	a6, a6, 16
	add	t2, t2, t4
	addi	t5, t5, 16
	add	t3, t3, t4
	addi	s0, s0, 16
	add	s3, s3, t4
	addi	s6, s6, 16
	add	s4, s4, t4
	lw	s11, 0(s11)
	or	a4, a4, a2
	or	t0, t0, a2
	or	a0, a0, a2
	or	s1, s1, a2
	sltu	a7, s10, s7
	slli	a4, a4, 3
	slli	t0, t0, 3
	slli	a0, a0, 3
	slli	s1, s1, 3
	or	s7, a4, t1
	or	a4, a4, s2
	slli	s7, s7, 1
	slli	a4, a4, 1
	add	s7, a1, s7
	srli	s5, s11, 16
	add	a4, a1, a4
	sh	s11, 0(s7)
	sh	s5, 0(a4)
	or	a4, t0, t1
	or	t0, t0, s2
	slli	a4, a4, 1
	lw	s5, 0(s8)
	slli	t0, t0, 1
	add	a4, a1, a4
	add	t0, a1, t0
	srli	s7, s5, 16
	sh	s5, 0(a4)
	sh	s7, 0(t0)
	or	a4, a0, t1
	or	a0, a0, s2
	slli	a4, a4, 1
	lw	t0, 0(s9)
	slli	a0, a0, 1
	add	a4, a1, a4
	add	a0, a1, a0
	srli	s5, t0, 16
	sh	t0, 0(a4)
	sh	s5, 0(a0)
	or	a0, s1, t1
	or	a4, s1, s2
	slli	a0, a0, 1
	lw	t0, 0(ra)
	slli	a4, a4, 1
	add	a0, a1, a0
	add	a4, a1, a4
	srli	s1, t0, 16
	sh	t0, 0(a0)
	sh	s1, 0(a4)
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	vx_pred	a7, a0
	mv	s7, s10
	bnez	a7, .LBB0_15
# %bb.16:
	andi	t1, a5, 7
	lw	a7, 16(sp)                      # 4-byte Folded Reload
	lw	t0, 12(sp)                      # 4-byte Folded Reload
.LBB0_17:                               # %.loopexit
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	slli	a2, a5, 5
	fmv.w.x	ft0, zero
	lw	t4, 28(sp)                      # 4-byte Folded Reload
	addi	t2, t4, 1536
	slli	t1, t1, 2
	andi	t3, a2, 384
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a2, ng
	#NO_APP
	slli	a4, t3, 1
	add	t3, t2, t3
	add	a6, t4, a4
	mv	s10, a7
	addi	a7, a6, 16
	addi	a4, a6, 32
	addi	s0, a6, 48
	mv	s11, t0
	slli	t0, a0, 1
	slli	t6, a0, 4
	sub	a1, a1, a2
	sub	t4, t4, a2
	andi	t5, a0, 1
	andi	t0, t0, 2
	andi	t6, t6, -32
	addi	a2, t4, 1152
	addi	a0, t4, 1280
	or	s2, t6, t0
	slli	t0, t0, 1
	slli	s1, t6, 1
	slli	s5, s2, 1
	add	s3, a6, t0
	add	s6, a7, t0
	add	s7, a4, t0
	add	s2, s0, t0
	add	t0, s3, s1
	addi	s3, s5, 8
	addi	s4, s5, 128
	addi	s5, s5, 136
	add	s8, a6, s3
	add	s9, a6, s4
	add	a6, a6, s5
	flw	fs8, 0(t0)
	flw	fs9, 0(s8)
	flw	fs10, 0(s9)
	flw	fs11, 0(a6)
	add	s6, s6, s1
	add	a6, a7, s3
	add	t0, a7, s4
	add	a7, a7, s5
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s10, s11
	#NO_APP
	flw	fs8, 0(s6)
	flw	fs9, 0(a6)
	flw	fs10, 0(t0)
	flw	fs11, 0(a7)
	add	s7, s7, s1
	add	a6, a4, s3
	add	a7, a4, s4
	add	a4, a4, s5
	mv	a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s10, s11
	#NO_APP
	flw	fs8, 0(s7)
	flw	fs9, 0(a6)
	flw	fs10, 0(a7)
	flw	fs11, 0(a4)
	add	s1, s2, s1
	add	s3, s0, s3
	add	s4, s0, s4
	add	s0, s0, s5
	mv	a1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s10, s11
	#NO_APP
	flw	fs8, 0(s1)
	flw	fs9, 0(s3)
	flw	fs10, 0(s4)
	flw	fs11, 0(s0)
	addi	a1, t4, 1408
	slli	t5, t5, 2
	add	t3, t3, t6
	add	t3, t3, t5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s10, s11
	#NO_APP
	fsw	ft0, 0(t3)
	fsw	ft2, 8(t3)
	fsw	ft4, 16(t3)
	fsw	ft6, 24(t3)
	fsw	ft1, 64(t3)
	fsw	ft3, 72(t3)
	fsw	ft5, 80(t3)
	fsw	ft7, 88(t3)
	#APP
	.insn r 11, 4, 0, zero, s10, s11
	#NO_APP
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	add	t1, a0, t1
	lw	t0, 20(sp)                      # 4-byte Folded Reload
	add	t0, t2, t0
	srli	a0, a5, 3
	csrr	a1, tmask
	j	.LBB0_19
.LBB0_18:                               # %join_stub111
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	a2
	sltiu	a2, a5, 112
	addi	a5, a5, 16
	addi	t0, t0, 64
	addi	a0, a0, 2
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_21
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	slt	a4, a0, a3
	vx_split_n	a2, a4
	beqz	a4, .LBB0_18
# %bb.20:                               #   in Loop: Header=BB0_19 Depth=1
	flw	fa5, 0(t0)
	andi	a4, a5, 120
	slli	a4, a4, 2
	add	a4, t1, a4
	fsw	fa5, 0(a4)
	j	.LBB0_18
.LBB0_21:
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.LBB0_22:
	srli	t4, a5, 3
	andi	t1, a5, 7
	addi	t5, a5, -64
	addi	t6, a0, 192
	srli	s1, s1, 3
	slli	s2, t3, 4
	srli	s3, s3, 3
	srli	s0, s0, 3
	csrr	s4, tmask
	addi	a4, t1, 1
	srli	s5, t1, 1
	addi	s6, t4, 2
	mul	s7, t3, s1
	mul	s8, t3, s3
	mul	s9, t3, s0
	mul	s10, t3, t4
	slli	s7, s7, 1
	slli	s8, s8, 1
	slli	s9, s9, 1
	slli	s10, s10, 1
	add	s7, s7, t2
	add	s8, s8, t2
	add	s9, s9, t2
	add	s10, s10, t2
	slli	t2, t1, 1
	addi	s7, s7, 2
	addi	s8, s8, 2
	addi	s9, s9, 2
	addi	s10, s10, 2
	slt	t3, a4, t3
	mv	s11, t4
	j	.LBB0_24
.LBB0_23:                               # %join_stub
                                        #   in Loop: Header=BB0_24 Depth=1
	vx_join	ra
	andi	a0, s1, 28
	andi	a6, t6, 4
	addi	t5, t5, 64
	addi	t6, t6, 256
	add	s7, s7, s2
	addi	s1, s1, 8
	add	s8, s8, s2
	addi	s3, s3, 8
	add	s9, s9, s2
	addi	s0, s0, 8
	add	s10, s10, s2
	addi	s11, s11, 8
	or	a0, a0, s5
	or	a6, a6, s6
	slli	a0, a0, 3
	or	a0, a0, a6
	sltiu	a6, t5, 192
	xori	a6, a6, 1
	slli	a0, a0, 1
	add	a0, a1, a0
	sh	a4, 0(a0)
	vx_pred_n	a6, s4
	bnez	a6, .LBB0_17
.LBB0_24:                               # =>This Inner Loop Header: Depth=1
	li	ra, 0
	slt	a0, s11, a2
	and	a0, t3, a0
	vx_split_n	a4, a0
	beqz	a0, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_24 Depth=1
	add	a0, s10, t2
	lh	ra, 0(a0)
.LBB0_26:                               # %join_stub110
                                        #   in Loop: Header=BB0_24 Depth=1
	vx_join	a4
	li	a4, 0
	andi	a0, s11, 28
	addi	a6, t6, -192
	or	a0, a0, s5
	andi	a6, a6, 4
	slli	a0, a0, 3
	or	a6, a6, t4
	or	a0, a0, a6
	slli	a0, a0, 1
	add	a0, a1, a0
	sh	ra, 0(a0)
	slt	a0, s0, a2
	and	a0, t3, a0
	vx_split_n	ra, a0
	beqz	a0, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_24 Depth=1
	add	a0, s9, t2
	lh	a4, 0(a0)
.LBB0_28:                               # %join_stub109
                                        #   in Loop: Header=BB0_24 Depth=1
	vx_join	ra
	li	ra, 0
	andi	a0, s0, 28
	addi	a6, t6, -128
	or	a0, a0, s5
	andi	a6, a6, 4
	slli	a0, a0, 3
	or	a6, a6, s6
	or	a0, a0, a6
	slli	a0, a0, 1
	add	a0, a1, a0
	sh	a4, 0(a0)
	slt	a0, s3, a2
	and	a0, t3, a0
	vx_split_n	a4, a0
	beqz	a0, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_24 Depth=1
	add	a0, s8, t2
	lh	ra, 0(a0)
.LBB0_30:                               # %join_stub108
                                        #   in Loop: Header=BB0_24 Depth=1
	vx_join	a4
	li	a4, 0
	andi	a0, s3, 28
	addi	a6, t6, -64
	or	a0, a0, s5
	andi	a6, a6, 4
	slli	a0, a0, 3
	or	a6, a6, t4
	or	a0, a0, a6
	slli	a0, a0, 1
	add	a0, a1, a0
	sh	ra, 0(a0)
	slt	a0, s1, a2
	and	a0, t3, a0
	vx_split_n	ra, a0
	beqz	a0, .LBB0_23
# %bb.31:                               #   in Loop: Header=BB0_24 Depth=1
	add	a0, s7, t2
	lh	a4, 0(a0)
	j	.LBB0_23
.Lfunc_end0:
	.size	offset_b_dot, .Lfunc_end0-offset_b_dot
                                        # -- End function
	.globl	__vx_kentry_offset_b_dot
	.type	__vx_kentry_offset_b_dot,@function
.set __vx_kentry_offset_b_dot, offset_b_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym offset_b_dot
