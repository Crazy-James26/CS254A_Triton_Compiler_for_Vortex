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
	lw	s9, 8(a0)
	lw	ra, 16(a0)
	lw	a1, 24(a0)
	lw	a2, 32(a0)
	lw	a4, 36(a0)
	lw	t4, 40(a0)
	sw	t5, 64(sp)
	sw	s9, 60(sp)
	sw	ra, 56(sp)
	sw	a1, 52(sp)
	sw	a2, 48(sp)
	sw	a4, 44(sp)
	sw	t4, 40(sp)
	#APP
	csrr	a5, 3283
	#NO_APP
	slli	a1, a4, 3
	#APP
	csrr	a6, 3295
	#NO_APP
	csrr	a7, tmask
	slli	t3, a5, 5
	addi	t0, a5, -64
	slli	t1, a5, 1
	addi	a0, a5, 48
	addi	s0, a5, 32
	addi	s1, a5, 16
	srli	t2, a5, 4
	add	t3, a6, t3
	srli	t6, a0, 4
	srli	s0, s0, 4
	srli	s1, s1, 4
	mul	a0, a4, t2
	slli	s2, t2, 1
	mul	a3, a4, t6
	slli	s3, t6, 1
	mul	s6, a4, s0
	slli	s4, s0, 1
	mul	s7, a4, s1
	slli	s5, s1, 1
	slli	a0, a0, 1
	slli	a3, a3, 1
	slli	s8, s6, 1
	slli	s10, s7, 1
	add	s6, s9, a0
	add	s7, s9, a3
	add	s8, s9, s8
	add	s9, s9, s10
	slt	a0, a5, a4
	j	.LBB0_2
.LBB0_1:                                # %join_stub154
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s10
	add	s10, t3, s3
	addi	t0, t0, 64
	add	s7, s7, a1
	addi	t3, t3, 8
	addi	t6, t6, 4
	add	s8, s8, a1
	addi	s0, s0, 4
	add	s9, s9, a1
	addi	s1, s1, 4
	add	s6, s6, a1
	addi	t2, t2, 4
	sh	a3, 0(s10)
	sltiu	a3, t0, 192
	xori	a3, a3, 1
	vx_pred_n	a3, a7
	bnez	a3, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	a3, 0
	slt	s10, t2, t4
	and	s11, a0, s10
	vx_split_n	s10, s11
	beqz	s11, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	a3, s6, t1
	lh	a3, 0(a3)
.LBB0_4:                                # %join_stub157
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s10
	li	s10, 0
	add	s11, t3, s2
	sh	a3, 0(s11)
	slt	a3, s1, t4
	and	s11, a0, a3
	vx_split_n	a3, s11
	beqz	s11, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	s10, s9, t1
	lh	s10, 0(s10)
.LBB0_6:                                # %join_stub156
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a3
	li	s11, 0
	add	a3, t3, s5
	sh	s10, 0(a3)
	slt	a3, s0, t4
	and	s10, a0, a3
	vx_split_n	a3, s10
	beqz	s10, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	s10, s8, t1
	lh	s11, 0(s10)
.LBB0_8:                                # %join_stub155
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a3
	li	a3, 0
	add	s10, t3, s4
	sh	s11, 0(s10)
	slt	s10, t6, t4
	and	s11, a0, s10
	vx_split_n	s10, s11
	beqz	s11, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	a3, s7, t1
	lh	a3, 0(a3)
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
	#APP
	csrr	s5, tid
	#NO_APP
	addi	s4, a6, 512
	andi	a1, a5, 12
	li	a3, 16
	srli	s6, s5, 1
	blt	a2, a3, .LBB0_15
# %bb.11:
	blt	t4, a3, .LBB0_15
# %bb.12:
	andi	a3, t4, 1
	bnez	a3, .LBB0_15
# %bb.13:
	andi	a3, t5, 3
	bnez	a3, .LBB0_15
# %bb.14:
	add	t1, s6, a1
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
	.insn r 11, 4, 0, zero, a7, t0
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
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	mv	t2, a6
	j	.LBB0_112
.LBB0_15:
	sw	s4, 20(sp)                      # 4-byte Folded Spill
	li	s4, 0
	li	t2, 0
	sw	s5, 24(sp)                      # 4-byte Folded Spill
	slli	a3, s5, 1
	#APP
	csrr	t1, ng
	#NO_APP
	sw	t1, 12(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	add	a1, s6, a1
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
	beqz	t1, .LBB0_21
# %bb.16:
	li	s4, 0
	xori	t1, s7, 1
	vx_split_n	t2, s7
                                        # implicit-def: $x22
	beqz	s7, .LBB0_18
# %bb.17:
	add	s6, a3, s5
	andi	t1, s6, 3
	snez	t1, t1
	li	s4, 1
.LBB0_18:                               # %join_stub151
	vx_join	t2
	li	t3, 0
	li	t2, 0
	vx_split_n	s8, t1
	beqz	t1, .LBB0_20
# %bb.19:
	li	s4, 0
	add	t1, a3, s5
	lhu	t2, 0(t1)
	li	t3, 1
.LBB0_20:                               # %join_stub150
	vx_join	s8
.LBB0_21:                               # %join_stub152
	add	a1, t5, a1
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	vx_join	t6
	vx_split_n	a1, t3
	slt	s10, s3, t4
                                        # implicit-def: $f24_f
	beqz	t3, .LBB0_25
# %bb.22:
	li	t3, 0
	and	t5, s0, s10
	vx_split_n	t1, t5
	beqz	t5, .LBB0_24
# %bb.23:
	slli	t3, s3, 1
	add	t3, a3, t3
	lh	t3, 0(t3)
	slli	t3, t3, 16
.LBB0_24:                               # %join_stub148
	vx_join	t1
	or	t1, t3, t2
	fmv.w.x	fs8, t1
.LBB0_25:                               # %join_stub149
	vx_join	a1
	vx_split_n	a1, s4
	beqz	s4, .LBB0_27
# %bb.26:
	flw	fs8, 0(s6)
.LBB0_27:                               # %join_stub147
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
	beqz	t5, .LBB0_33
# %bb.28:
	li	t2, 0
	xori	s11, s8, 1
	vx_split_n	a1, s8
                                        # implicit-def: $x31
	beqz	s8, .LBB0_30
# %bb.29:
	add	t6, a3, s6
	andi	t1, t6, 3
	snez	s11, t1
	li	t2, 1
.LBB0_30:                               # %join_stub145
	vx_join	a1
	li	t1, 0
	li	a1, 0
	vx_split_n	t5, s11
	beqz	s11, .LBB0_32
# %bb.31:
	li	t2, 0
	add	a1, a3, s6
	lhu	a1, 0(a1)
	li	t1, 1
.LBB0_32:                               # %join_stub144
	vx_join	t5
.LBB0_33:                               # %join_stub146
	vx_join	t3
	vx_split_n	t3, t1
	slt	s11, s4, t4
                                        # implicit-def: $f25_f
	sw	a6, 32(sp)                      # 4-byte Folded Spill
	beqz	t1, .LBB0_37
# %bb.34:
	li	t5, 0
	and	a6, s0, s11
	vx_split_n	t1, a6
	beqz	a6, .LBB0_36
# %bb.35:
	slli	a6, s4, 1
	add	a6, a3, a6
	lh	t5, 0(a6)
	slli	t5, t5, 16
.LBB0_36:                               # %join_stub142
	vx_join	t1
	or	a1, t5, a1
	fmv.w.x	fs9, a1
.LBB0_37:                               # %join_stub143
	vx_join	t3
	vx_split_n	a1, t2
	beqz	t2, .LBB0_39
# %bb.38:
	flw	fs9, 0(t6)
.LBB0_39:                               # %join_stub141
	vx_join	a1
	li	t2, 0
	li	t3, 0
	slt	s1, s1, a2
	and	a6, s1, s9
	vx_split_n	a1, a6
	li	t1, 1
                                        # implicit-def: $x31
	beqz	a6, .LBB0_45
# %bb.40:
	li	t2, 0
	xori	s9, s7, 1
	vx_split_n	t1, s7
                                        # implicit-def: $x31
	beqz	s7, .LBB0_42
# %bb.41:
	lw	t6, 36(sp)                      # 4-byte Folded Reload
	add	t6, t6, s5
	andi	a6, t6, 3
	snez	s9, a6
	li	t2, 1
.LBB0_42:                               # %join_stub139
	vx_join	t1
	li	t1, 0
	li	t3, 0
	vx_split_n	t5, s9
	beqz	s9, .LBB0_44
# %bb.43:
	li	t2, 0
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	add	s5, a6, s5
	lhu	t3, 0(s5)
	li	t1, 1
.LBB0_44:                               # %join_stub138
	vx_join	t5
.LBB0_45:                               # %join_stub140
	vx_join	a1
	vx_split_n	a1, t1
                                        # implicit-def: $f26_f
	beqz	t1, .LBB0_49
# %bb.46:
	li	t5, 0
	and	a6, s1, s10
	vx_split_n	t1, a6
	beqz	a6, .LBB0_48
# %bb.47:
	slli	s3, s3, 1
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	add	s3, a6, s3
	lh	t5, 0(s3)
	slli	t5, t5, 16
.LBB0_48:                               # %join_stub136
	vx_join	t1
	or	a6, t5, t3
	fmv.w.x	fs10, a6
.LBB0_49:                               # %join_stub137
	vx_join	a1
	vx_split_n	a1, t2
	beqz	t2, .LBB0_51
# %bb.50:
	flw	fs10, 0(t6)
.LBB0_51:                               # %join_stub135
	vx_join	a1
	li	t2, 0
	li	t3, 0
	and	a6, s1, ra
	vx_split_n	a1, a6
	li	t1, 1
                                        # implicit-def: $x31
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	beqz	a6, .LBB0_57
# %bb.52:
	li	t2, 0
	xori	s3, s8, 1
	vx_split_n	t1, s8
                                        # implicit-def: $x31
	beqz	s8, .LBB0_54
# %bb.53:
	lw	t6, 36(sp)                      # 4-byte Folded Reload
	add	t6, t6, s6
	andi	a6, t6, 3
	snez	s3, a6
	li	t2, 1
.LBB0_54:                               # %join_stub133
	vx_join	t1
	li	t1, 0
	li	t3, 0
	vx_split_n	t5, s3
	beqz	s3, .LBB0_56
# %bb.55:
	li	t2, 0
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	add	s6, a6, s6
	lhu	t3, 0(s6)
	li	t1, 1
.LBB0_56:                               # %join_stub132
	vx_join	t5
.LBB0_57:                               # %join_stub134
	vx_join	a1
	vx_split_n	a1, t1
                                        # implicit-def: $f27_f
	beqz	t1, .LBB0_61
# %bb.58:
	li	t5, 0
	and	a6, s1, s11
	vx_split_n	t1, a6
	beqz	a6, .LBB0_60
# %bb.59:
	slli	s4, s4, 1
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	add	s4, a6, s4
	lh	t5, 0(s4)
	slli	t5, t5, 16
.LBB0_60:                               # %join_stub130
	vx_join	t1
	or	a6, t5, t3
	fmv.w.x	fs11, a6
.LBB0_61:                               # %join_stub131
	vx_join	a1
	vx_split_n	a1, t2
	lw	a6, 32(sp)                      # 4-byte Folded Reload
	beqz	t2, .LBB0_63
# %bb.62:
	flw	fs11, 0(t6)
.LBB0_63:                               # %join_stub129
	vx_join	a1
	li	s7, 0
	li	s8, 0
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	sub	s3, a6, a1
	lui	a1, 512
	fmv.w.x	ft0, zero
	addi	a6, s2, 8
	addi	s4, s2, 9
	or	a1, s3, a1
	slt	s5, a6, t4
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
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	and	t1, s0, s5
	vx_split_n	t2, t1
	li	t6, 1
	sltu	s6, s4, t4
	slli	a1, a6, 1
                                        # implicit-def: $x26
	beqz	t1, .LBB0_69
# %bb.64:
	li	s7, 0
	xori	t1, s6, 1
	vx_split_n	t3, s6
                                        # implicit-def: $x26
	beqz	s6, .LBB0_66
# %bb.65:
	add	s10, a3, a1
	andi	a6, s10, 3
	snez	t1, a6
	li	s7, 1
.LBB0_66:                               # %join_stub127
	vx_join	t3
	li	t6, 0
	li	s8, 0
	vx_split_n	t3, t1
	beqz	t1, .LBB0_68
# %bb.67:
	li	s7, 0
	add	a6, a3, a1
	lhu	s8, 0(a6)
	li	t6, 1
.LBB0_68:                               # %join_stub126
	vx_join	t3
.LBB0_69:                               # %join_stub128
	vx_join	t2
	vx_split_n	t1, t6
	slt	s9, s4, t4
                                        # implicit-def: $f24_f
	beqz	t6, .LBB0_73
# %bb.70:
	li	t3, 0
	and	a6, s0, s9
	vx_split_n	t2, a6
	beqz	a6, .LBB0_72
# %bb.71:
	slli	a6, s4, 1
	add	a6, a3, a6
	lh	t3, 0(a6)
	slli	t3, t3, 16
.LBB0_72:                               # %join_stub124
	vx_join	t2
	or	a6, t3, s8
	fmv.w.x	fs8, a6
.LBB0_73:                               # %join_stub125
	vx_join	t1
	vx_split_n	t1, s7
	beqz	s7, .LBB0_75
# %bb.74:
	flw	fs8, 0(s10)
.LBB0_75:                               # %join_stub123
	vx_join	t1
	li	t2, 0
	li	s11, 0
	addi	s7, s2, 12
	addi	s2, s2, 13
	li	t1, 1
	slt	s10, s7, t4
	sltu	s8, s2, t4
	and	a6, s0, s10
	vx_split_n	t3, a6
	slli	s7, s7, 1
                                        # implicit-def: $x31
	beqz	a6, .LBB0_81
# %bb.76:
	li	t2, 0
	xori	ra, s8, 1
	vx_split_n	t1, s8
                                        # implicit-def: $x31
	beqz	s8, .LBB0_78
# %bb.77:
	add	t6, a3, s7
	andi	a6, t6, 3
	snez	ra, a6
	li	t2, 1
.LBB0_78:                               # %join_stub121
	vx_join	t1
	li	t1, 0
	li	s11, 0
	vx_split_n	t5, ra
	beqz	ra, .LBB0_80
# %bb.79:
	li	t2, 0
	add	a6, a3, s7
	lhu	s11, 0(a6)
	li	t1, 1
.LBB0_80:                               # %join_stub120
	vx_join	t5
	lw	ra, 28(sp)                      # 4-byte Folded Reload
.LBB0_81:                               # %join_stub122
	vx_join	t3
	vx_split_n	t3, t1
	slt	t4, s2, t4
                                        # implicit-def: $f25_f
	beqz	t1, .LBB0_85
# %bb.82:
	li	t5, 0
	and	a6, s0, t4
	vx_split_n	t1, a6
	beqz	a6, .LBB0_84
# %bb.83:
	slli	a6, s2, 1
	add	a3, a3, a6
	lh	t5, 0(a3)
	slli	t5, t5, 16
.LBB0_84:                               # %join_stub118
	vx_join	t1
	or	a3, t5, s11
	fmv.w.x	fs9, a3
.LBB0_85:                               # %join_stub119
	vx_join	t3
	vx_split_n	a3, t2
	beqz	t2, .LBB0_87
# %bb.86:
	flw	fs9, 0(t6)
.LBB0_87:                               # %join_stub117
	vx_join	a3
	li	t2, 0
	li	t3, 0
	and	a6, s1, s5
	vx_split_n	t6, a6
	li	t1, 1
                                        # implicit-def: $x13
	lw	s5, 24(sp)                      # 4-byte Folded Reload
	beqz	a6, .LBB0_93
# %bb.88:
	li	t2, 0
	xori	s0, s6, 1
	vx_split_n	t1, s6
                                        # implicit-def: $x13
	beqz	s6, .LBB0_90
# %bb.89:
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	add	a3, a3, a1
	andi	a6, a3, 3
	snez	s0, a6
	li	t2, 1
.LBB0_90:                               # %join_stub115
	vx_join	t1
	li	t1, 0
	li	t3, 0
	vx_split_n	t5, s0
	beqz	s0, .LBB0_92
# %bb.91:
	li	t2, 0
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	add	a1, a6, a1
	lhu	t3, 0(a1)
	li	t1, 1
.LBB0_92:                               # %join_stub114
	vx_join	t5
.LBB0_93:                               # %join_stub116
	vx_join	t6
	vx_split_n	a1, t1
                                        # implicit-def: $f26_f
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	beqz	t1, .LBB0_97
# %bb.94:
	li	t5, 0
	and	a6, s1, s9
	vx_split_n	t1, a6
	beqz	a6, .LBB0_96
# %bb.95:
	slli	s4, s4, 1
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	add	s4, a6, s4
	lh	t5, 0(s4)
	slli	t5, t5, 16
.LBB0_96:                               # %join_stub112
	vx_join	t1
	or	a6, t5, t3
	fmv.w.x	fs10, a6
.LBB0_97:                               # %join_stub113
	vx_join	a1
	vx_split_n	a1, t2
	lw	s4, 20(sp)                      # 4-byte Folded Reload
	beqz	t2, .LBB0_99
# %bb.98:
	flw	fs10, 0(a3)
.LBB0_99:                               # %join_stub111
	vx_join	a1
	li	a1, 0
	li	t3, 0
	and	a6, s1, s10
	vx_split_n	t2, a6
	li	t1, 1
                                        # implicit-def: $x13
	beqz	a6, .LBB0_105
# %bb.100:
	li	a1, 0
	xori	t6, s8, 1
	vx_split_n	t1, s8
                                        # implicit-def: $x13
	beqz	s8, .LBB0_102
# %bb.101:
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	add	a3, a3, s7
	andi	a1, a3, 3
	snez	t6, a1
	li	a1, 1
.LBB0_102:                              # %join_stub109
	vx_join	t1
	li	t1, 0
	li	t3, 0
	vx_split_n	t5, t6
	beqz	t6, .LBB0_104
# %bb.103:
	li	a1, 0
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	add	s7, a6, s7
	lhu	t3, 0(s7)
	li	t1, 1
.LBB0_104:                              # %join_stub108
	vx_join	t5
.LBB0_105:                              # %join_stub110
	vx_join	t2
	vx_split_n	t2, t1
                                        # implicit-def: $f27_f
	beqz	t1, .LBB0_109
# %bb.106:
	li	t5, 0
	and	a6, s1, t4
	vx_split_n	t1, a6
	beqz	a6, .LBB0_108
# %bb.107:
	slli	s2, s2, 1
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	add	s2, a6, s2
	lh	t5, 0(s2)
	slli	t5, t5, 16
.LBB0_108:                              # %join_stub106
	vx_join	t1
	or	a6, t5, t3
	fmv.w.x	fs11, a6
.LBB0_109:                              # %join_stub107
	vx_join	t2
	vx_split_n	t1, a1
	beqz	a1, .LBB0_111
# %bb.110:
	flw	fs11, 0(a3)
.LBB0_111:                              # %join_stub
	vx_join	t1
	addi	s3, s3, 16
	lui	a1, 512
	or	a1, s3, a1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	lw	t2, 32(sp)                      # 4-byte Folded Reload
.LBB0_112:
	slli	a1, a5, 6
	slli	a3, s6, 6
	slli	a6, a5, 2
	andi	a1, a1, 768
	add	a1, s4, a1
	li	t1, 255
	sub	t1, t1, a5
	srli	a5, a5, 4
	add	t2, a6, t2
	add	a3, a1, a3
	mul	a1, a4, a5
	slli	a1, a1, 2
	add	a6, a1, a6
	andi	a1, s5, 1
	slli	a4, a4, 2
	slli	t3, a1, 2
	addi	a1, t2, 512
	add	t3, a3, t3
	add	a3, ra, a6
	fsw	ft0, 0(t3)
	fsw	ft2, 8(t3)
	fsw	ft4, 16(t3)
	fsw	ft6, 24(t3)
	fsw	ft1, 128(t3)
	fsw	ft3, 136(t3)
	fsw	ft5, 144(t3)
	fsw	ft7, 152(t3)
	fsw	fs0, 32(t3)
	fsw	fa0, 40(t3)
	fsw	fa2, 48(t3)
	fsw	fa4, 56(t3)
	fsw	fs1, 160(t3)
	fsw	fa1, 168(t3)
	fsw	fa3, 176(t3)
	fsw	fa5, 184(t3)
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	srli	a6, t1, 4
	add	a6, a5, a6
	addi	a6, a6, 1
	csrr	a7, tmask
	j	.LBB0_114
.LBB0_113:                              # %join_stub153
                                        #   in Loop: Header=BB0_114 Depth=1
	vx_join	t0
	addi	a1, a1, 64
	add	a3, a3, a4
	addi	a5, a5, 1
	xor	t0, a5, a6
	seqz	t0, t0
	vx_pred_n	t0, a7
	bnez	t0, .LBB0_116
.LBB0_114:                              # =>This Inner Loop Header: Depth=1
	slt	t0, a5, a2
	and	t1, a0, t0
	vx_split_n	t0, t1
	beqz	t1, .LBB0_113
# %bb.115:                              #   in Loop: Header=BB0_114 Depth=1
	flw	fa5, 0(a1)
	fsw	fa5, 0(a3)
	j	.LBB0_113
.LBB0_116:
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
