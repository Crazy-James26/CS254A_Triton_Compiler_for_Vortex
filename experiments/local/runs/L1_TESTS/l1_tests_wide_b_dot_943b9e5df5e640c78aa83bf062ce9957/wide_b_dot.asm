	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.wide_b_dot,"axR",@progbits
	.globl	wide_b_dot                      # -- Begin function wide_b_dot
	.p2align	2
	.type	wide_b_dot,@function
wide_b_dot:                             # @wide_b_dot
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	a0, 68(sp)
	lw	t5, 0(a0)
	lw	s1, 8(a0)
	lw	ra, 16(a0)
	lw	a1, 24(a0)
	lw	a2, 32(a0)
	lw	a4, 36(a0)
	lw	t4, 40(a0)
	sw	t5, 64(sp)
	sw	s1, 60(sp)
	sw	ra, 56(sp)
	sw	a1, 52(sp)
	sw	a2, 48(sp)
	sw	a4, 44(sp)
	sw	t4, 40(sp)
	#APP
	csrr	a5, 3283
	#NO_APP
	#APP
	csrr	a6, 3295
	#NO_APP
	li	a1, 16
	slt	a0, a5, a4
	blt	t4, a1, .LBB0_11
# %bb.1:
	blt	a4, a1, .LBB0_11
# %bb.2:
	andi	a1, a4, 1
	bnez	a1, .LBB0_11
# %bb.3:
	andi	a1, s1, 3
	bnez	a1, .LBB0_11
# %bb.4:
	addi	a7, a5, -64
	andi	a3, a5, 7
	srli	t1, a5, 3
	slli	a1, a4, 4
	addi	t2, a5, 48
	addi	t3, a5, 32
	addi	t6, a5, 16
	slli	t0, a3, 2
	mul	s0, a4, t1
	slli	a3, a3, 6
	srli	t2, t2, 3
	srli	t3, t3, 3
	slli	t1, t1, 1
	srli	t6, t6, 3
	slli	s0, s0, 1
	slli	s2, t2, 1
	add	s3, a3, a6
	mul	t2, a4, t2
	slli	s4, t3, 1
	add	s2, s3, s2
	add	s3, a3, a6
	mul	t3, a4, t3
	add	s5, a3, t1
	add	s3, s3, s4
	slli	s4, t6, 1
	add	a3, a3, a6
	mul	t6, a4, t6
	add	t1, s1, s0
	slli	t2, t2, 1
	slli	s0, t3, 1
	add	s5, s5, a6
	add	s4, a3, s4
	slli	s6, t6, 1
	addi	a3, s2, 32
	add	t2, s1, t2
	addi	t3, s3, 32
	add	t6, s1, s0
	addi	s0, s5, 32
	addi	s2, s4, 32
	add	s1, s1, s6
	csrr	s3, tmask
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	add	s4, t1, t0
	lw	s4, 0(s4)
	add	s5, s1, t0
	add	s6, t6, t0
	add	s7, t2, t0
	srli	s8, s4, 16
	sh	s4, -32(s0)
	sh	s8, 0(s0)
	lw	s4, 0(s5)
	addi	s5, a7, 64
	add	t1, t1, a1
	add	t2, t2, a1
	srli	s8, s4, 16
	sh	s4, -32(s2)
	sh	s8, 0(s2)
	lw	s4, 0(s6)
	add	t6, t6, a1
	add	s1, s1, a1
	sltu	s6, s5, a7
	srli	a7, s4, 16
	sh	s4, -32(t3)
	sh	a7, 0(t3)
	lw	a7, 0(s7)
	addi	s0, s0, 16
	addi	s2, s2, 16
	addi	t3, t3, 16
	srli	s4, a7, 16
	sh	a7, -32(a3)
	sh	s4, 0(a3)
	addi	a3, a3, 16
	vx_pred	s6, s3
	mv	a7, s5
	bnez	s6, .LBB0_5
.LBB0_6:                                # %.loopexit
	#APP
	csrr	s4, 3280
	#NO_APP
	#APP
	csrr	t0, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s4, t0
	#NO_APP
	#APP
	csrr	s5, tid
	#NO_APP
	addi	s6, a6, 512
	andi	a1, a5, 12
	li	a3, 16
	srli	s7, s5, 1
	blt	t4, a3, .LBB0_21
# %bb.7:                                # %.loopexit
	blt	a2, a3, .LBB0_21
# %bb.8:                                # %.loopexit
	andi	a3, t4, 1
	bnez	a3, .LBB0_21
# %bb.9:                                # %.loopexit
	andi	a3, t5, 3
	bnez	a3, .LBB0_21
# %bb.10:
	add	t1, s7, a1
	#APP
	csrr	a1, ng
	#NO_APP
	slli	a3, s5, 2
	lui	t6, 512
	fmv.w.x	ft0, zero
	mul	t2, t1, t4
	andi	a3, a3, 4
	addi	t1, t1, 2
	slli	t2, t2, 1
	addi	t3, a3, 8
	mul	t1, t1, t4
	addi	t4, a3, 16
	addi	s0, a3, 24
	add	s1, t5, t2
	slli	t1, t1, 1
	add	s2, s1, a3
	add	s3, s1, t3
	add	t1, t5, t1
	sub	t2, a6, a1
	add	t5, s1, t4
	add	a3, t1, a3
	add	t3, t1, t3
	flw	fs8, 0(s2)
	flw	fs9, 0(s3)
	flw	fs10, 0(a3)
	flw	fs11, 0(t3)
	add	s1, s1, s0
	or	a1, t2, t6
	add	t4, t1, t4
	add	t1, t1, s0
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
	fmv.s	fs0, ft0
	fmv.s	fs1, ft0
	fmv.s	fa0, ft0
	fmv.s	fa1, ft0
	fmv.s	fa2, ft0
	fmv.s	fa3, ft0
	fmv.s	fa4, ft0
	fmv.s	fa5, ft0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s4, t0
	#NO_APP
	flw	fs8, 0(t5)
	flw	fs9, 0(s1)
	flw	fs10, 0(t4)
	flw	fs11, 0(t1)
	addi	t2, t2, 16
	or	a1, t2, t6
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s4, t0
	#NO_APP
	j	.LBB0_118
.LBB0_11:
	srli	a1, a5, 4
	slli	t2, a5, 5
	addi	a7, a5, -64
	slli	t0, a5, 1
	addi	a3, a5, 48
	slli	t1, a4, 3
	addi	t6, a5, 32
	addi	s0, a5, 16
	add	t2, a6, t2
	srli	t3, a3, 4
	srli	t6, t6, 4
	srli	s0, s0, 4
	mul	a3, a4, a1
	slli	s2, a1, 1
	mul	s6, a4, t3
	slli	s3, t3, 1
	mul	s7, a4, t6
	slli	s4, t6, 1
	mul	s8, a4, s0
	slli	s5, s0, 1
	slli	a3, a3, 1
	slli	s9, s6, 1
	slli	s10, s7, 1
	slli	s11, s8, 1
	add	s6, s1, a3
	add	s7, s1, s9
	add	s8, s1, s10
	add	s1, s1, s11
	csrr	s9, tmask
	j	.LBB0_13
.LBB0_12:                               # %join_stub
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s10
	add	s10, t2, s3
	addi	a7, a7, 64
	add	s7, s7, t1
	addi	t2, t2, 8
	addi	t3, t3, 4
	add	s8, s8, t1
	addi	t6, t6, 4
	add	s1, s1, t1
	addi	s0, s0, 4
	add	s6, s6, t1
	addi	a1, a1, 4
	sh	a3, 0(s10)
	sltiu	a3, a7, 192
	xori	a3, a3, 1
	vx_pred_n	a3, s9
	bnez	a3, .LBB0_6
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	li	a3, 0
	slt	s10, a1, t4
	and	s11, a0, s10
	vx_split_n	s10, s11
	beqz	s11, .LBB0_15
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=1
	add	a3, s6, t0
	lh	a3, 0(a3)
.LBB0_15:                               # %join_stub149
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s10
	li	s10, 0
	add	s11, t2, s2
	sh	a3, 0(s11)
	slt	a3, s0, t4
	and	s11, a0, a3
	vx_split_n	a3, s11
	beqz	s11, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_13 Depth=1
	add	s10, s1, t0
	lh	s10, 0(s10)
.LBB0_17:                               # %join_stub148
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	a3
	li	s11, 0
	add	a3, t2, s5
	sh	s10, 0(a3)
	slt	a3, t6, t4
	and	s10, a0, a3
	vx_split_n	a3, s10
	beqz	s10, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_13 Depth=1
	add	s10, s8, t0
	lh	s11, 0(s10)
.LBB0_19:                               # %join_stub147
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	a3
	li	a3, 0
	add	s10, t2, s4
	sh	s11, 0(s10)
	slt	s10, t3, t4
	and	s11, a0, s10
	vx_split_n	s10, s11
	beqz	s11, .LBB0_12
# %bb.20:                               #   in Loop: Header=BB0_13 Depth=1
	add	a3, s7, t0
	lh	a3, 0(a3)
	j	.LBB0_12
.LBB0_21:
	sw	s6, 20(sp)                      # 4-byte Folded Spill
	sw	s4, 32(sp)                      # 4-byte Folded Spill
	li	s4, 0
	li	t2, 0
	sw	s5, 24(sp)                      # 4-byte Folded Spill
	slli	a3, s5, 1
	#APP
	csrr	a7, ng
	#NO_APP
	sw	a7, 12(sp)                      # 4-byte Folded Spill
	sw	s7, 16(sp)                      # 4-byte Folded Spill
	add	a1, s7, a1
	li	t3, 1
	andi	s2, a3, 2
	slt	s0, a1, a2
	mul	a3, a1, t4
	addi	s1, a1, 2
	slli	a3, a3, 1
	mul	a1, s1, t4
	slt	s9, s2, t4
	addi	s3, s2, 1
	add	a3, t5, a3
	slli	a1, a1, 1
	and	t1, s0, s9
	sltu	s7, s3, t4
	vx_split_n	t6, t1
	slli	s5, s2, 1
                                        # implicit-def: $x22
	beqz	t1, .LBB0_27
# %bb.22:
	li	s4, 0
	xori	t1, s7, 1
	vx_split_n	t2, s7
                                        # implicit-def: $x22
	beqz	s7, .LBB0_24
# %bb.23:
	add	s6, a3, s5
	andi	t1, s6, 3
	snez	t1, t1
	li	s4, 1
.LBB0_24:                               # %join_stub196
	vx_join	t2
	li	t3, 0
	li	t2, 0
	vx_split_n	s8, t1
	beqz	t1, .LBB0_26
# %bb.25:
	li	s4, 0
	add	t1, a3, s5
	lhu	t2, 0(t1)
	li	t3, 1
.LBB0_26:                               # %join_stub195
	vx_join	s8
.LBB0_27:                               # %join_stub197
	add	a1, t5, a1
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	vx_join	t6
	vx_split_n	a1, t3
	slt	s10, s3, t4
                                        # implicit-def: $f24_f
	beqz	t3, .LBB0_31
# %bb.28:
	li	t3, 0
	and	t5, s0, s10
	vx_split_n	t1, t5
	beqz	t5, .LBB0_30
# %bb.29:
	slli	t3, s3, 1
	add	t3, a3, t3
	lh	t3, 0(t3)
	slli	t3, t3, 16
.LBB0_30:                               # %join_stub193
	vx_join	t1
	or	t1, t3, t2
	fmv.w.x	fs8, t1
.LBB0_31:                               # %join_stub194
	vx_join	a1
	vx_split_n	a1, s4
	beqz	s4, .LBB0_33
# %bb.32:
	flw	fs8, 0(s6)
.LBB0_33:                               # %join_stub192
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	vx_join	a1
	li	t2, 0
	li	a1, 0
	addi	s6, s2, 4
	addi	s4, s2, 5
	li	t1, 1
	slt	ra, s6, t4
	sltu	s8, s4, t4
	and	t5, s0, ra
	vx_split_n	t3, t5
	slli	s6, s6, 1
                                        # implicit-def: $x31
	beqz	t5, .LBB0_39
# %bb.34:
	li	t2, 0
	xori	s11, s8, 1
	vx_split_n	a1, s8
                                        # implicit-def: $x31
	beqz	s8, .LBB0_36
# %bb.35:
	add	t6, a3, s6
	andi	t1, t6, 3
	snez	s11, t1
	li	t2, 1
.LBB0_36:                               # %join_stub190
	vx_join	a1
	li	t1, 0
	li	a1, 0
	vx_split_n	t5, s11
	beqz	s11, .LBB0_38
# %bb.37:
	li	t2, 0
	add	a1, a3, s6
	lhu	a1, 0(a1)
	li	t1, 1
.LBB0_38:                               # %join_stub189
	vx_join	t5
.LBB0_39:                               # %join_stub191
	vx_join	t3
	vx_split_n	t3, t1
	slt	s11, s4, t4
                                        # implicit-def: $f25_f
	beqz	t1, .LBB0_43
# %bb.40:
	li	t5, 0
	and	a7, s0, s11
	vx_split_n	t1, a7
	beqz	a7, .LBB0_42
# %bb.41:
	slli	a7, s4, 1
	add	a7, a3, a7
	lh	t5, 0(a7)
	slli	t5, t5, 16
.LBB0_42:                               # %join_stub187
	vx_join	t1
	or	a1, t5, a1
	fmv.w.x	fs9, a1
.LBB0_43:                               # %join_stub188
	vx_join	t3
	vx_split_n	a1, t2
	beqz	t2, .LBB0_45
# %bb.44:
	flw	fs9, 0(t6)
.LBB0_45:                               # %join_stub186
	vx_join	a1
	li	t2, 0
	li	t3, 0
	slt	s1, s1, a2
	and	a7, s1, s9
	vx_split_n	a1, a7
	li	t1, 1
                                        # implicit-def: $x31
	beqz	a7, .LBB0_51
# %bb.46:
	li	t2, 0
	xori	s9, s7, 1
	vx_split_n	t1, s7
                                        # implicit-def: $x31
	beqz	s7, .LBB0_48
# %bb.47:
	lw	t6, 36(sp)                      # 4-byte Folded Reload
	add	t6, t6, s5
	andi	a7, t6, 3
	snez	s9, a7
	li	t2, 1
.LBB0_48:                               # %join_stub184
	vx_join	t1
	li	t1, 0
	li	t3, 0
	vx_split_n	t5, s9
	beqz	s9, .LBB0_50
# %bb.49:
	li	t2, 0
	lw	a7, 36(sp)                      # 4-byte Folded Reload
	add	s5, a7, s5
	lhu	t3, 0(s5)
	li	t1, 1
.LBB0_50:                               # %join_stub183
	vx_join	t5
.LBB0_51:                               # %join_stub185
	vx_join	a1
	vx_split_n	a1, t1
                                        # implicit-def: $f26_f
	beqz	t1, .LBB0_55
# %bb.52:
	li	t5, 0
	and	a7, s1, s10
	vx_split_n	t1, a7
	beqz	a7, .LBB0_54
# %bb.53:
	slli	s3, s3, 1
	lw	a7, 36(sp)                      # 4-byte Folded Reload
	add	s3, a7, s3
	lh	t5, 0(s3)
	slli	t5, t5, 16
.LBB0_54:                               # %join_stub181
	vx_join	t1
	or	a7, t5, t3
	fmv.w.x	fs10, a7
.LBB0_55:                               # %join_stub182
	vx_join	a1
	vx_split_n	a1, t2
	beqz	t2, .LBB0_57
# %bb.56:
	flw	fs10, 0(t6)
.LBB0_57:                               # %join_stub180
	vx_join	a1
	li	t2, 0
	li	t3, 0
	and	a7, s1, ra
	vx_split_n	a1, a7
	li	t1, 1
                                        # implicit-def: $x31
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	beqz	a7, .LBB0_63
# %bb.58:
	li	t2, 0
	xori	s3, s8, 1
	vx_split_n	t1, s8
                                        # implicit-def: $x31
	beqz	s8, .LBB0_60
# %bb.59:
	lw	t6, 36(sp)                      # 4-byte Folded Reload
	add	t6, t6, s6
	andi	a7, t6, 3
	snez	s3, a7
	li	t2, 1
.LBB0_60:                               # %join_stub178
	vx_join	t1
	li	t1, 0
	li	t3, 0
	vx_split_n	t5, s3
	beqz	s3, .LBB0_62
# %bb.61:
	li	t2, 0
	lw	a7, 36(sp)                      # 4-byte Folded Reload
	add	s6, a7, s6
	lhu	t3, 0(s6)
	li	t1, 1
.LBB0_62:                               # %join_stub177
	vx_join	t5
.LBB0_63:                               # %join_stub179
	vx_join	a1
	vx_split_n	a1, t1
                                        # implicit-def: $f27_f
	beqz	t1, .LBB0_67
# %bb.64:
	li	t5, 0
	and	a7, s1, s11
	vx_split_n	t1, a7
	beqz	a7, .LBB0_66
# %bb.65:
	slli	s4, s4, 1
	lw	a7, 36(sp)                      # 4-byte Folded Reload
	add	s4, a7, s4
	lh	t5, 0(s4)
	slli	t5, t5, 16
.LBB0_66:                               # %join_stub175
	vx_join	t1
	or	a7, t5, t3
	fmv.w.x	fs11, a7
.LBB0_67:                               # %join_stub176
	vx_join	a1
	vx_split_n	a1, t2
	beqz	t2, .LBB0_69
# %bb.68:
	flw	fs11, 0(t6)
.LBB0_69:                               # %join_stub174
	vx_join	a1
	li	s7, 0
	li	s8, 0
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	sub	s3, a6, a1
	lui	a1, 512
	fmv.w.x	ft0, zero
	addi	a7, s2, 8
	addi	s4, s2, 9
	or	a1, s3, a1
	slt	s5, a7, t4
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
	fmv.s	fs0, ft0
	fmv.s	fs1, ft0
	fmv.s	fa0, ft0
	fmv.s	fa1, ft0
	fmv.s	fa2, ft0
	fmv.s	fa3, ft0
	fmv.s	fa4, ft0
	fmv.s	fa5, ft0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t0
	#NO_APP
	and	t1, s0, s5
	vx_split_n	t2, t1
	li	t6, 1
	sltu	s6, s4, t4
	slli	a1, a7, 1
                                        # implicit-def: $x26
	beqz	t1, .LBB0_75
# %bb.70:
	li	s7, 0
	xori	t1, s6, 1
	vx_split_n	t3, s6
                                        # implicit-def: $x26
	beqz	s6, .LBB0_72
# %bb.71:
	add	s10, a3, a1
	andi	a7, s10, 3
	snez	t1, a7
	li	s7, 1
.LBB0_72:                               # %join_stub172
	vx_join	t3
	li	t6, 0
	li	s8, 0
	vx_split_n	t3, t1
	beqz	t1, .LBB0_74
# %bb.73:
	li	s7, 0
	add	a7, a3, a1
	lhu	s8, 0(a7)
	li	t6, 1
.LBB0_74:                               # %join_stub171
	vx_join	t3
.LBB0_75:                               # %join_stub173
	vx_join	t2
	vx_split_n	t1, t6
	slt	s9, s4, t4
                                        # implicit-def: $f24_f
	beqz	t6, .LBB0_79
# %bb.76:
	li	t3, 0
	and	a7, s0, s9
	vx_split_n	t2, a7
	beqz	a7, .LBB0_78
# %bb.77:
	slli	a7, s4, 1
	add	a7, a3, a7
	lh	t3, 0(a7)
	slli	t3, t3, 16
.LBB0_78:                               # %join_stub169
	vx_join	t2
	or	a7, t3, s8
	fmv.w.x	fs8, a7
.LBB0_79:                               # %join_stub170
	vx_join	t1
	vx_split_n	t1, s7
	beqz	s7, .LBB0_81
# %bb.80:
	flw	fs8, 0(s10)
.LBB0_81:                               # %join_stub168
	vx_join	t1
	li	t2, 0
	li	s11, 0
	addi	s7, s2, 12
	addi	s2, s2, 13
	li	t1, 1
	slt	s10, s7, t4
	sltu	s8, s2, t4
	and	a7, s0, s10
	vx_split_n	t3, a7
	slli	s7, s7, 1
                                        # implicit-def: $x31
	beqz	a7, .LBB0_87
# %bb.82:
	li	t2, 0
	xori	ra, s8, 1
	vx_split_n	t1, s8
                                        # implicit-def: $x31
	beqz	s8, .LBB0_84
# %bb.83:
	add	t6, a3, s7
	andi	a7, t6, 3
	snez	ra, a7
	li	t2, 1
.LBB0_84:                               # %join_stub166
	vx_join	t1
	li	t1, 0
	li	s11, 0
	vx_split_n	t5, ra
	beqz	ra, .LBB0_86
# %bb.85:
	li	t2, 0
	add	a7, a3, s7
	lhu	s11, 0(a7)
	li	t1, 1
.LBB0_86:                               # %join_stub165
	vx_join	t5
	lw	ra, 28(sp)                      # 4-byte Folded Reload
.LBB0_87:                               # %join_stub167
	vx_join	t3
	vx_split_n	t3, t1
	slt	t4, s2, t4
                                        # implicit-def: $f25_f
	beqz	t1, .LBB0_91
# %bb.88:
	li	t5, 0
	and	a7, s0, t4
	vx_split_n	t1, a7
	beqz	a7, .LBB0_90
# %bb.89:
	slli	a7, s2, 1
	add	a3, a3, a7
	lh	t5, 0(a3)
	slli	t5, t5, 16
.LBB0_90:                               # %join_stub163
	vx_join	t1
	or	a3, t5, s11
	fmv.w.x	fs9, a3
.LBB0_91:                               # %join_stub164
	vx_join	t3
	vx_split_n	a3, t2
	beqz	t2, .LBB0_93
# %bb.92:
	flw	fs9, 0(t6)
.LBB0_93:                               # %join_stub162
	vx_join	a3
	li	t2, 0
	li	t3, 0
	and	a7, s1, s5
	vx_split_n	t6, a7
	li	t1, 1
                                        # implicit-def: $x13
	lw	s5, 24(sp)                      # 4-byte Folded Reload
	beqz	a7, .LBB0_99
# %bb.94:
	li	t2, 0
	xori	s0, s6, 1
	vx_split_n	t1, s6
                                        # implicit-def: $x13
	beqz	s6, .LBB0_96
# %bb.95:
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	add	a3, a3, a1
	andi	a7, a3, 3
	snez	s0, a7
	li	t2, 1
.LBB0_96:                               # %join_stub160
	vx_join	t1
	li	t1, 0
	li	t3, 0
	vx_split_n	t5, s0
	beqz	s0, .LBB0_98
# %bb.97:
	li	t2, 0
	lw	a7, 36(sp)                      # 4-byte Folded Reload
	add	a1, a7, a1
	lhu	t3, 0(a1)
	li	t1, 1
.LBB0_98:                               # %join_stub159
	vx_join	t5
.LBB0_99:                               # %join_stub161
	vx_join	t6
	vx_split_n	a1, t1
                                        # implicit-def: $f26_f
	lw	s6, 20(sp)                      # 4-byte Folded Reload
	beqz	t1, .LBB0_103
# %bb.100:
	li	t5, 0
	and	a7, s1, s9
	vx_split_n	t1, a7
	beqz	a7, .LBB0_102
# %bb.101:
	slli	s4, s4, 1
	lw	a7, 36(sp)                      # 4-byte Folded Reload
	add	s4, a7, s4
	lh	t5, 0(s4)
	slli	t5, t5, 16
.LBB0_102:                              # %join_stub157
	vx_join	t1
	or	a7, t5, t3
	fmv.w.x	fs10, a7
.LBB0_103:                              # %join_stub158
	vx_join	a1
	vx_split_n	a1, t2
	lw	s4, 32(sp)                      # 4-byte Folded Reload
	beqz	t2, .LBB0_105
# %bb.104:
	flw	fs10, 0(a3)
.LBB0_105:                              # %join_stub156
	vx_join	a1
	li	a1, 0
	li	t3, 0
	and	a7, s1, s10
	vx_split_n	t2, a7
	li	t1, 1
                                        # implicit-def: $x13
	beqz	a7, .LBB0_111
# %bb.106:
	li	a1, 0
	xori	t6, s8, 1
	vx_split_n	t1, s8
                                        # implicit-def: $x13
	beqz	s8, .LBB0_108
# %bb.107:
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	add	a3, a3, s7
	andi	a1, a3, 3
	snez	t6, a1
	li	a1, 1
.LBB0_108:                              # %join_stub154
	vx_join	t1
	li	t1, 0
	li	t3, 0
	vx_split_n	t5, t6
	beqz	t6, .LBB0_110
# %bb.109:
	li	a1, 0
	lw	a7, 36(sp)                      # 4-byte Folded Reload
	add	s7, a7, s7
	lhu	t3, 0(s7)
	li	t1, 1
.LBB0_110:                              # %join_stub153
	vx_join	t5
.LBB0_111:                              # %join_stub155
	vx_join	t2
	vx_split_n	t2, t1
                                        # implicit-def: $f27_f
	lw	s7, 16(sp)                      # 4-byte Folded Reload
	beqz	t1, .LBB0_115
# %bb.112:
	li	t5, 0
	and	a7, s1, t4
	vx_split_n	t1, a7
	beqz	a7, .LBB0_114
# %bb.113:
	slli	s2, s2, 1
	lw	a7, 36(sp)                      # 4-byte Folded Reload
	add	s2, a7, s2
	lh	t5, 0(s2)
	slli	t5, t5, 16
.LBB0_114:                              # %join_stub151
	vx_join	t1
	or	a7, t5, t3
	fmv.w.x	fs11, a7
.LBB0_115:                              # %join_stub152
	vx_join	t2
	vx_split_n	t1, a1
	beqz	a1, .LBB0_117
# %bb.116:
	flw	fs11, 0(a3)
.LBB0_117:                              # %join_stub150
	vx_join	t1
	addi	s3, s3, 16
	lui	a1, 512
	or	a1, s3, a1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s4, t0
	#NO_APP
.LBB0_118:
	slli	a1, a5, 6
	slli	a3, s7, 6
	slli	a7, a5, 2
	andi	a1, a1, 768
	add	a1, s6, a1
	li	t1, 255
	sub	t1, t1, a5
	srli	a5, a5, 4
	add	a6, a7, a6
	add	a3, a1, a3
	mul	a1, a4, a5
	slli	a1, a1, 2
	add	a7, a1, a7
	andi	a1, s5, 1
	slli	a4, a4, 2
	slli	t2, a1, 2
	addi	a1, a6, 512
	add	t2, a3, t2
	add	a3, ra, a7
	fsw	ft0, 0(t2)
	fsw	ft2, 8(t2)
	fsw	ft4, 16(t2)
	fsw	ft6, 24(t2)
	fsw	ft1, 128(t2)
	fsw	ft3, 136(t2)
	fsw	ft5, 144(t2)
	fsw	ft7, 152(t2)
	fsw	fs0, 32(t2)
	fsw	fa0, 40(t2)
	fsw	fa2, 48(t2)
	fsw	fa4, 56(t2)
	fsw	fs1, 160(t2)
	fsw	fa1, 168(t2)
	fsw	fa3, 176(t2)
	fsw	fa5, 184(t2)
	#APP
	.insn r 11, 4, 0, zero, s4, t0
	#NO_APP
	srli	a6, t1, 4
	add	a6, a5, a6
	addi	a6, a6, 1
	csrr	a7, tmask
	j	.LBB0_120
.LBB0_119:                              # %join_stub198
                                        #   in Loop: Header=BB0_120 Depth=1
	vx_join	t0
	addi	a1, a1, 64
	add	a3, a3, a4
	addi	a5, a5, 1
	xor	t0, a5, a6
	seqz	t0, t0
	vx_pred_n	t0, a7
	bnez	t0, .LBB0_122
.LBB0_120:                              # =>This Inner Loop Header: Depth=1
	slt	t0, a5, a2
	and	t1, a0, t0
	vx_split_n	t0, t1
	beqz	t1, .LBB0_119
# %bb.121:                              #   in Loop: Header=BB0_120 Depth=1
	flw	fa5, 0(a1)
	fsw	fa5, 0(a3)
	j	.LBB0_119
.LBB0_122:
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.Lfunc_end0:
	.size	wide_b_dot, .Lfunc_end0-wide_b_dot
                                        # -- End function
	.globl	__vx_kentry_wide_b_dot
	.type	__vx_kentry_wide_b_dot,@function
.set __vx_kentry_wide_b_dot, wide_b_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym wide_b_dot
