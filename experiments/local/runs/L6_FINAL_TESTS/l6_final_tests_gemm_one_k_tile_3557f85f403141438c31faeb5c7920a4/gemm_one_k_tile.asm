	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm_one_k_tile,"axR",@progbits
	.globl	gemm_one_k_tile                 # -- Begin function gemm_one_k_tile
	.p2align	2
	.type	gemm_one_k_tile,@function
gemm_one_k_tile:                        # @gemm_one_k_tile
# %bb.0:
	addi	sp, sp, -128
	sw	ra, 124(sp)                     # 4-byte Folded Spill
	sw	a0, 92(sp)
	lw	s1, 0(a0)
	lw	a3, 8(a0)
	lw	ra, 16(a0)
	lw	a2, 24(a0)
	lw	a4, 28(a0)
	lw	s0, 32(a0)
	sw	s1, 88(sp)
	sw	a3, 84(sp)
	sw	ra, 80(sp)
	sw	a2, 76(sp)
	sw	a4, 72(sp)
	sw	s0, 68(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 64(sp)
	#APP
	csrr	t0, 3287
	#NO_APP
	slli	a1, a4, 4
	sw	t0, 60(sp)
	slli	a5, t0, 3
	sw	t0, 52(sp)                      # 4-byte Folded Spill
	slli	t0, t0, 4
	#APP
	csrr	a6, 3283
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	add	s4, a3, t0
	add	s3, a3, t0
	add	s6, a3, t0
	add	s7, a3, t0
	csrr	a3, tmask
	mv	s2, a6
	andi	t0, a6, 7
	addi	t6, a6, -64
	srli	t1, a6, 3
	addi	t2, a6, 48
	addi	t3, a6, 32
	slli	t5, a6, 1
	addi	s5, a6, 16
	or	a5, t0, a5
	slli	t4, t0, 1
	srli	t2, t2, 3
	mul	s8, a4, t1
	srli	t3, t3, 3
	add	s9, t5, a7
	srli	t5, s5, 3
	slli	s8, s8, 1
	add	s3, s3, s8
	mul	s5, a4, t2
	slli	s5, s5, 1
	add	s4, s4, s5
	mul	s8, a4, t3
	addi	s5, s9, 64
	slli	s8, s8, 1
	add	s6, s6, s8
	mul	s8, a4, t5
	slli	s8, s8, 1
	add	s7, s7, s8
	slt	a5, a5, a4
	j	.LBB0_2
.LBB0_1:                                # %join_stub180
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s8
	sh	s9, 32(s5)
	addi	s8, t6, 64
	addi	t1, t1, 8
	add	s4, s4, a1
	addi	t2, t2, 8
	add	s3, s3, a1
	add	s6, s6, a1
	addi	t3, t3, 8
	addi	s5, s5, 128
	add	s7, s7, a1
	sltu	t6, s8, t6
	xori	s9, t6, 1
	addi	t5, t5, 8
	vx_pred_n	s9, a3
	mv	t6, s8
	bnez	s9, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	s8, 0
	slt	s9, t1, s0
	and	s10, a5, s9
	vx_split_n	s9, s10
	beqz	s10, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	s8, s3, t4
	lh	s8, 0(s8)
.LBB0_4:                                # %join_stub183
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s9
	li	s9, 0
	sh	s8, -64(s5)
	slt	s8, t5, s0
	and	s10, a5, s8
	vx_split_n	s8, s10
	beqz	s10, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	s9, s7, t4
	lh	s9, 0(s9)
.LBB0_6:                                # %join_stub182
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s8
	li	s8, 0
	sh	s9, -32(s5)
	slt	s9, t3, s0
	and	s10, a5, s9
	vx_split_n	s9, s10
	beqz	s10, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	s8, s6, t4
	lh	s8, 0(s8)
.LBB0_8:                                # %join_stub181
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s9
	li	s9, 0
	sh	s8, 0(s5)
	slt	s8, t2, s0
	and	s10, a5, s8
	vx_split_n	s8, s10
	beqz	s10, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	s9, s4, t4
	lh	s9, 0(s9)
	j	.LBB0_1
.LBB0_10:
	li	t3, 0
	#APP
	csrr	s9, 3280
	#NO_APP
	#APP
	csrr	t2, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, t2
	#NO_APP
	slli	s7, a0, 4
	bltz	a2, .LBB0_14
# %bb.11:
	bltz	s0, .LBB0_14
# %bb.12:
	lui	a1, 32768
	addi	a1, a1, -1
	bgeu	a0, a1, .LBB0_14
# %bb.13:
	addi	a0, s7, 16
	sltiu	a1, s0, 16
	andi	a3, s0, 1
	not	a1, a1
	seqz	a3, a3
	and	a1, a1, a3
	andi	a3, s1, 3
	sltu	a0, a2, a0
	not	a0, a0
	seqz	a3, a3
	and	a1, a1, a3
	and	t3, a0, a1
.LBB0_14:                               # %._crit_edge
	addi	a0, a7, 256
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	addi	s4, a7, 768
	lui	s6, 524288
	#APP
	csrr	a1, tid
	#NO_APP
	andi	a0, a6, 12
	slli	t1, a6, 2
	srli	s5, t0, 1
	addi	s6, s6, -8
	or	a3, a0, s7
	sw	t1, 36(sp)                      # 4-byte Folded Spill
	andi	s8, t1, 4
	srli	a0, a1, 1
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	slli	a1, a1, 1
	add	a3, a0, a3
	andi	s10, a1, 2
	mul	a0, a3, s0
	slli	s11, s10, 1
	addi	a1, a3, 2
	beqz	t3, .LBB0_20
# %bb.15:
	srli	a3, a6, 3
	csrr	t3, tmask
	mv	t5, s2
.LBB0_16:                               # =>This Inner Loop Header: Depth=1
	and	t1, t5, s6
	andi	t6, a3, 4
	andi	s3, a3, 3
	or	t6, t6, s5
	or	s3, s3, s8
	slli	t6, t6, 3
	or	t6, t6, s3
	sltiu	s3, t5, 48
	addi	t5, t5, 16
	or	t1, t1, t0
	slli	t1, t1, 1
	add	t1, a7, t1
	lh	t1, 0(t1)
	addi	a3, a3, 2
	slli	t6, t6, 1
	add	t6, s4, t6
	sh	t1, 0(t6)
	vx_pred	s3, t3
	bnez	s3, .LBB0_16
# %bb.17:
	slli	a0, a0, 1
	#APP
	.insn r 11, 4, 0, zero, s9, t2
	#NO_APP
	addi	a3, s11, 8
	mul	a1, a1, s0
	add	a0, s1, a0
	slli	a1, a1, 1
	add	t1, a0, s11
	add	t3, a0, a3
	add	s1, s1, a1
	add	a1, s1, s11
	add	a3, s1, a3
	flw	fs8, 0(t1)
	flw	fs9, 0(t3)
	flw	fs10, 0(a1)
	flw	fs11, 0(a3)
	#APP
	csrr	a1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	sub	a1, s4, a1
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
	.insn r 11, 4, 0, zero, s9, t2
	#NO_APP
	add	t4, a7, t4
	addi	a3, t4, 128
	srli	t3, a6, 3
	csrr	t4, tmask
.LBB0_18:                               # =>This Inner Loop Header: Depth=1
	and	t1, s2, s6
	andi	t5, t3, 4
	andi	t6, t3, 3
	or	t5, t5, s5
	or	t6, t6, s8
	slli	t5, t5, 3
	or	t5, t5, t6
	sltiu	t6, s2, 48
	addi	s2, s2, 16
	slli	t1, t1, 1
	add	t1, a3, t1
	lh	t1, 0(t1)
	addi	t3, t3, 2
	slli	t5, t5, 1
	add	t5, s4, t5
	sh	t1, 0(t5)
	vx_pred	t6, t4
	bnez	t6, .LBB0_18
# %bb.19:
	#APP
	.insn r 11, 4, 0, zero, s9, t2
	#NO_APP
	addi	a3, s11, 16
	addi	s11, s11, 24
	add	t1, a0, a3
	add	a0, a0, s11
	add	a3, s1, a3
	add	s1, s1, s11
	flw	fs8, 0(t1)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(s1)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, t2
	#NO_APP
	j	.LBB0_121
.LBB0_20:
	sw	s7, 20(sp)                      # 4-byte Folded Spill
	slli	t1, a0, 1
	mul	t3, a1, s0
	srli	a0, a6, 3
	add	t1, s1, t1
	sw	t1, 56(sp)                      # 4-byte Folded Spill
	slli	t3, t3, 1
	add	t3, s1, t3
	sw	t3, 32(sp)                      # 4-byte Folded Spill
	csrr	t3, tmask
	mv	t4, s2
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	and	t1, t4, s6
	andi	t5, a0, 4
	andi	t6, a0, 3
	or	t5, t5, s5
	or	t6, t6, s8
	slli	t5, t5, 3
	or	t5, t5, t6
	sltiu	t6, t4, 48
	addi	t4, t4, 16
	or	t1, t1, t0
	slli	t1, t1, 1
	add	t1, a7, t1
	lh	t1, 0(t1)
	addi	a0, a0, 2
	slli	t5, t5, 1
	add	t5, s4, t5
	sh	t1, 0(t5)
	vx_pred	t6, t3
	bnez	t6, .LBB0_21
# %bb.22:
	li	a0, 0
	li	t4, 0
	slt	s7, a3, a2
	#APP
	.insn r 11, 4, 0, zero, s9, t2
	#NO_APP
	slt	s1, s10, s0
	addi	a3, s10, 1
	and	t1, s7, s1
	vx_split_n	t5, t1
	li	t6, 1
	sw	a3, 16(sp)                      # 4-byte Folded Spill
	slt	a3, a3, s0
                                        # implicit-def: $x28
	sw	s9, 48(sp)                      # 4-byte Folded Spill
	beqz	t1, .LBB0_28
# %bb.23:
	li	a0, 0
	xori	s3, a3, 1
	vx_split_n	t1, a3
                                        # implicit-def: $x28
	beqz	a3, .LBB0_25
# %bb.24:
	lw	t3, 56(sp)                      # 4-byte Folded Reload
	add	t3, t3, s11
	andi	a0, t3, 3
	snez	s3, a0
	li	a0, 1
.LBB0_25:                               # %join_stub177
	vx_join	t1
	li	t6, 0
	li	t4, 0
	vx_split_n	s9, s3
	beqz	s3, .LBB0_27
# %bb.26:
	li	a0, 0
	lw	t1, 56(sp)                      # 4-byte Folded Reload
	add	t1, t1, s11
	lhu	t4, 0(t1)
	li	t6, 1
.LBB0_27:                               # %join_stub176
	vx_join	s9
.LBB0_28:                               # %join_stub178
	vx_join	t5
	vx_split_n	t5, t6
                                        # implicit-def: $f24_f
	beqz	t6, .LBB0_32
# %bb.29:
	li	t6, 0
	and	s3, s7, a3
	vx_split_n	t1, s3
	beqz	s3, .LBB0_31
# %bb.30:
	lw	t6, 16(sp)                      # 4-byte Folded Reload
	slli	t6, t6, 1
	lw	s3, 56(sp)                      # 4-byte Folded Reload
	add	t6, s3, t6
	lh	t6, 0(t6)
	slli	t6, t6, 16
.LBB0_31:                               # %join_stub174
	vx_join	t1
	or	t1, t6, t4
	fmv.w.x	fs8, t1
.LBB0_32:                               # %join_stub175
	vx_join	t5
	vx_split_n	t1, a0
	beqz	a0, .LBB0_34
# %bb.33:
	flw	fs8, 0(t3)
.LBB0_34:                               # %join_stub173
	sw	ra, 24(sp)                      # 4-byte Folded Spill
	vx_join	t1
	li	s9, 0
	li	t5, 0
	addi	t1, s10, 4
	addi	t3, s10, 5
	li	t4, 1
	slt	a0, t1, s0
	sw	t3, 12(sp)                      # 4-byte Folded Spill
	slt	t6, t3, s0
	and	t3, s7, a0
	vx_split_n	ra, t3
	slli	t1, t1, 1
	sw	t1, 28(sp)                      # 4-byte Folded Spill
                                        # implicit-def: $x19
	beqz	t3, .LBB0_40
# %bb.35:
	li	s9, 0
	xori	t3, t6, 1
	vx_split_n	t1, t6
                                        # implicit-def: $x19
	beqz	t6, .LBB0_37
# %bb.36:
	lw	s3, 56(sp)                      # 4-byte Folded Reload
	lw	t3, 28(sp)                      # 4-byte Folded Reload
	add	s3, s3, t3
	andi	t3, s3, 3
	snez	t3, t3
	li	s9, 1
.LBB0_37:                               # %join_stub171
	vx_join	t1
	li	t4, 0
	li	t5, 0
	vx_split_n	t1, t3
	beqz	t3, .LBB0_39
# %bb.38:
	li	s9, 0
	lw	t3, 56(sp)                      # 4-byte Folded Reload
	lw	t4, 28(sp)                      # 4-byte Folded Reload
	add	t3, t3, t4
	lhu	t5, 0(t3)
	li	t4, 1
.LBB0_39:                               # %join_stub170
	vx_join	t1
.LBB0_40:                               # %join_stub172
	vx_join	ra
	vx_split_n	ra, t4
                                        # implicit-def: $f25_f
	beqz	t4, .LBB0_44
# %bb.41:
	li	t3, 0
	and	t4, s7, t6
	vx_split_n	t1, t4
	beqz	t4, .LBB0_43
# %bb.42:
	lw	t3, 12(sp)                      # 4-byte Folded Reload
	slli	t3, t3, 1
	lw	t4, 56(sp)                      # 4-byte Folded Reload
	add	t3, t4, t3
	lh	t3, 0(t3)
	slli	t3, t3, 16
.LBB0_43:                               # %join_stub168
	vx_join	t1
	or	t1, t3, t5
	fmv.w.x	fs9, t1
.LBB0_44:                               # %join_stub169
	vx_join	ra
	vx_split_n	t1, s9
	beqz	s9, .LBB0_46
# %bb.45:
	flw	fs9, 0(s3)
.LBB0_46:                               # %join_stub167
	vx_join	t1
	li	s3, 0
	li	ra, 0
	slt	s9, a1, a2
	and	t1, s9, s1
	vx_split_n	t5, t1
	li	t4, 1
                                        # implicit-def: $x11
	beqz	t1, .LBB0_52
# %bb.47:
	li	s3, 0
	xori	t3, a3, 1
	vx_split_n	t1, a3
                                        # implicit-def: $x11
	beqz	a3, .LBB0_49
# %bb.48:
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	add	a1, a1, s11
	andi	t3, a1, 3
	snez	t3, t3
	li	s3, 1
.LBB0_49:                               # %join_stub165
	vx_join	t1
	li	t4, 0
	li	ra, 0
	vx_split_n	t1, t3
	beqz	t3, .LBB0_51
# %bb.50:
	li	s3, 0
	lw	t3, 32(sp)                      # 4-byte Folded Reload
	add	s11, t3, s11
	lhu	ra, 0(s11)
	li	t4, 1
.LBB0_51:                               # %join_stub164
	vx_join	t1
.LBB0_52:                               # %join_stub166
	vx_join	t5
	vx_split_n	t5, t4
                                        # implicit-def: $f26_f
	lw	s11, 32(sp)                     # 4-byte Folded Reload
	beqz	t4, .LBB0_56
# %bb.53:
	li	t1, 0
	and	t3, s9, a3
	vx_split_n	a3, t3
	beqz	t3, .LBB0_55
# %bb.54:
	lw	t1, 16(sp)                      # 4-byte Folded Reload
	slli	t1, t1, 1
	add	t1, s11, t1
	lh	t1, 0(t1)
	slli	t1, t1, 16
.LBB0_55:                               # %join_stub162
	vx_join	a3
	or	a3, t1, ra
	fmv.w.x	fs10, a3
.LBB0_56:                               # %join_stub163
	vx_join	t5
	vx_split_n	a3, s3
	lw	ra, 24(sp)                      # 4-byte Folded Reload
	beqz	s3, .LBB0_58
# %bb.57:
	flw	fs10, 0(a1)
.LBB0_58:                               # %join_stub161
	vx_join	a3
	li	a1, 0
	li	t5, 0
	and	t1, s9, a0
	vx_split_n	a3, t1
	li	t4, 1
                                        # implicit-def: $x10
	beqz	t1, .LBB0_64
# %bb.59:
	li	a1, 0
	xori	t3, t6, 1
	vx_split_n	t1, t6
                                        # implicit-def: $x10
	beqz	t6, .LBB0_61
# %bb.60:
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	add	a0, s11, a0
	andi	a1, a0, 3
	snez	t3, a1
	li	a1, 1
.LBB0_61:                               # %join_stub159
	vx_join	t1
	li	t4, 0
	li	t5, 0
	vx_split_n	t1, t3
	beqz	t3, .LBB0_63
# %bb.62:
	li	a1, 0
	lw	t3, 28(sp)                      # 4-byte Folded Reload
	add	t3, s11, t3
	lhu	t5, 0(t3)
	li	t4, 1
.LBB0_63:                               # %join_stub158
	vx_join	t1
.LBB0_64:                               # %join_stub160
	vx_join	a3
	vx_split_n	a3, t4
                                        # implicit-def: $f27_f
	beqz	t4, .LBB0_68
# %bb.65:
	li	t3, 0
	and	t4, s9, t6
	vx_split_n	t1, t4
	beqz	t4, .LBB0_67
# %bb.66:
	lw	t3, 12(sp)                      # 4-byte Folded Reload
	slli	t3, t3, 1
	add	t3, s11, t3
	lh	t3, 0(t3)
	slli	t3, t3, 16
.LBB0_67:                               # %join_stub156
	vx_join	t1
	or	t1, t3, t5
	fmv.w.x	fs11, t1
.LBB0_68:                               # %join_stub157
	vx_join	a3
	vx_split_n	a3, a1
	beqz	a1, .LBB0_70
# %bb.69:
	flw	fs11, 0(a0)
.LBB0_70:                               # %join_stub155
	vx_join	a3
	#APP
	csrr	a0, ng
	#NO_APP
	fmv.w.x	ft0, zero
	sub	a1, s4, a0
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
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, t2
	#NO_APP
	srli	a0, a6, 3
	csrr	a3, tmask
.LBB0_71:                               # =>This Inner Loop Header: Depth=1
	and	t1, s2, s6
	andi	t3, a0, 4
	andi	t4, a0, 3
	or	t3, t3, s5
	or	t4, t4, s8
	slli	t3, t3, 3
	or	t3, t3, t4
	sltiu	t4, s2, 48
	addi	s2, s2, 16
	add	t1, t1, t0
	slli	t1, t1, 1
	add	t1, t1, a7
	lh	t1, 128(t1)
	addi	a0, a0, 2
	slli	t3, t3, 1
	add	t3, s4, t3
	sh	t1, 0(t3)
	vx_pred	t4, a3
	bnez	t4, .LBB0_71
# %bb.72:
	li	a0, 0
	li	t3, 0
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a3, t2
	#NO_APP
	addi	t6, s10, 8
	addi	s2, s10, 9
	li	s3, 1
	slt	s1, t6, s0
	slt	t4, s2, s0
	and	t1, s7, s1
	vx_split_n	t5, t1
	slli	t6, t6, 1
                                        # implicit-def: $x13
	beqz	t1, .LBB0_78
# %bb.73:
	li	a0, 0
	xori	s4, t4, 1
	vx_split_n	t1, t4
                                        # implicit-def: $x13
	beqz	t4, .LBB0_75
# %bb.74:
	lw	a3, 56(sp)                      # 4-byte Folded Reload
	add	a3, a3, t6
	andi	a0, a3, 3
	snez	s4, a0
	li	a0, 1
.LBB0_75:                               # %join_stub153
	vx_join	t1
	li	s3, 0
	li	t3, 0
	vx_split_n	t1, s4
	beqz	s4, .LBB0_77
# %bb.76:
	li	a0, 0
	lw	t3, 56(sp)                      # 4-byte Folded Reload
	add	t3, t3, t6
	lhu	t3, 0(t3)
	li	s3, 1
.LBB0_77:                               # %join_stub152
	vx_join	t1
.LBB0_78:                               # %join_stub154
	vx_join	t5
	vx_split_n	t5, s3
                                        # implicit-def: $f24_f
	beqz	s3, .LBB0_82
# %bb.79:
	li	s3, 0
	and	s4, s7, t4
	vx_split_n	t1, s4
	beqz	s4, .LBB0_81
# %bb.80:
	slli	s3, s2, 1
	lw	s4, 56(sp)                      # 4-byte Folded Reload
	add	s3, s4, s3
	lh	s3, 0(s3)
	slli	s3, s3, 16
.LBB0_81:                               # %join_stub150
	vx_join	t1
	or	t1, s3, t3
	fmv.w.x	fs8, t1
.LBB0_82:                               # %join_stub151
	vx_join	t5
	vx_split_n	t1, a0
	beqz	a0, .LBB0_84
# %bb.83:
	flw	fs8, 0(a3)
.LBB0_84:                               # %join_stub149
	vx_join	t1
	li	s4, 0
	li	t5, 0
	addi	t3, s10, 12
	addi	s10, s10, 13
	li	s5, 1
	slt	a0, t3, s0
	slt	a3, s10, s0
	and	t1, s7, a0
	vx_split_n	s3, t1
	slli	t3, t3, 1
                                        # implicit-def: $x8
	beqz	t1, .LBB0_90
# %bb.85:
	li	s4, 0
	xori	s6, a3, 1
	vx_split_n	t1, a3
                                        # implicit-def: $x8
	beqz	a3, .LBB0_87
# %bb.86:
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	add	s0, s0, t3
	andi	t5, s0, 3
	snez	s6, t5
	li	s4, 1
.LBB0_87:                               # %join_stub147
	vx_join	t1
	li	s5, 0
	li	t5, 0
	vx_split_n	t1, s6
	beqz	s6, .LBB0_89
# %bb.88:
	li	s4, 0
	lw	t5, 56(sp)                      # 4-byte Folded Reload
	add	t5, t5, t3
	lhu	t5, 0(t5)
	li	s5, 1
.LBB0_89:                               # %join_stub146
	vx_join	t1
.LBB0_90:                               # %join_stub148
	vx_join	s3
	vx_split_n	s3, s5
                                        # implicit-def: $f25_f
	beqz	s5, .LBB0_94
# %bb.91:
	li	s5, 0
	and	s6, s7, a3
	vx_split_n	t1, s6
	beqz	s6, .LBB0_93
# %bb.92:
	slli	s5, s10, 1
	lw	s6, 56(sp)                      # 4-byte Folded Reload
	add	s5, s6, s5
	lh	s5, 0(s5)
	slli	s5, s5, 16
.LBB0_93:                               # %join_stub144
	vx_join	t1
	or	t1, s5, t5
	fmv.w.x	fs9, t1
.LBB0_94:                               # %join_stub145
	vx_join	s3
	vx_split_n	t1, s4
	lw	s7, 20(sp)                      # 4-byte Folded Reload
	beqz	s4, .LBB0_96
# %bb.95:
	flw	fs9, 0(s0)
.LBB0_96:                               # %join_stub143
	vx_join	t1
	li	s0, 0
	li	s3, 0
	and	t1, s9, s1
	vx_split_n	t5, t1
	li	s4, 1
                                        # implicit-def: $x9
	beqz	t1, .LBB0_102
# %bb.97:
	li	s0, 0
	xori	s5, t4, 1
	vx_split_n	t1, t4
                                        # implicit-def: $x9
	beqz	t4, .LBB0_99
# %bb.98:
	add	s1, s11, t6
	andi	s0, s1, 3
	snez	s5, s0
	li	s0, 1
.LBB0_99:                               # %join_stub141
	vx_join	t1
	li	s4, 0
	li	s3, 0
	vx_split_n	t1, s5
	beqz	s5, .LBB0_101
# %bb.100:
	li	s0, 0
	add	t6, s11, t6
	lhu	s3, 0(t6)
	li	s4, 1
.LBB0_101:                              # %join_stub140
	vx_join	t1
.LBB0_102:                              # %join_stub142
	vx_join	t5
	vx_split_n	t5, s4
                                        # implicit-def: $f26_f
	beqz	s4, .LBB0_106
# %bb.103:
	li	t6, 0
	and	t4, s9, t4
	vx_split_n	t1, t4
	beqz	t4, .LBB0_105
# %bb.104:
	slli	s2, s2, 1
	add	s2, s11, s2
	lh	t6, 0(s2)
	slli	t6, t6, 16
.LBB0_105:                              # %join_stub138
	vx_join	t1
	or	t1, t6, s3
	fmv.w.x	fs10, t1
.LBB0_106:                              # %join_stub139
	vx_join	t5
	vx_split_n	t1, s0
	beqz	s0, .LBB0_108
# %bb.107:
	flw	fs10, 0(s1)
.LBB0_108:                              # %join_stub137
	vx_join	t1
	li	t4, 0
	li	t6, 0
	and	t1, s9, a0
	vx_split_n	t5, t1
	li	s0, 1
                                        # implicit-def: $x10
	beqz	t1, .LBB0_114
# %bb.109:
	li	t4, 0
	xori	s1, a3, 1
	vx_split_n	t1, a3
                                        # implicit-def: $x10
	beqz	a3, .LBB0_111
# %bb.110:
	add	a0, s11, t3
	andi	t4, a0, 3
	snez	s1, t4
	li	t4, 1
.LBB0_111:                              # %join_stub135
	vx_join	t1
	li	s0, 0
	li	t6, 0
	vx_split_n	t1, s1
	beqz	s1, .LBB0_113
# %bb.112:
	li	t4, 0
	add	t3, s11, t3
	lhu	t6, 0(t3)
	li	s0, 1
.LBB0_113:                              # %join_stub134
	vx_join	t1
.LBB0_114:                              # %join_stub136
	vx_join	t5
	vx_split_n	t3, s0
                                        # implicit-def: $f27_f
	beqz	s0, .LBB0_118
# %bb.115:
	li	t1, 0
	and	t5, s9, a3
	vx_split_n	a3, t5
	beqz	t5, .LBB0_117
# %bb.116:
	slli	s10, s10, 1
	add	s10, s11, s10
	lh	t1, 0(s10)
	slli	t1, t1, 16
.LBB0_117:                              # %join_stub132
	vx_join	a3
	or	a3, t1, t6
	fmv.w.x	fs11, a3
.LBB0_118:                              # %join_stub133
	vx_join	t3
	vx_split_n	a3, t4
	lw	s9, 48(sp)                      # 4-byte Folded Reload
	beqz	t4, .LBB0_120
# %bb.119:
	flw	fs11, 0(a0)
.LBB0_120:                              # %join_stub
	vx_join	a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, t2
	#NO_APP
.LBB0_121:                              # %.loopexit
	slli	a3, a6, 5
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	add	a7, a0, a7
	srli	a0, a6, 3
	add	a0, a0, s7
	lw	t3, 40(sp)                      # 4-byte Folded Reload
	andi	t1, t3, 1
	slli	t3, t3, 4
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	slli	a1, a1, 5
	slli	t0, t0, 2
	add	t0, a1, t0
	li	a1, 127
	sub	a6, a1, a6
	slli	a1, a4, 3
	andi	t4, a3, 384
	andi	t3, t3, -32
	slli	t1, t1, 2
	addi	a3, a7, 256
	lw	a7, 44(sp)                      # 4-byte Folded Reload
	add	t4, a7, t4
	add	t1, t3, t1
	mul	a4, a4, a0
	srli	a6, a6, 3
	add	t1, t4, t1
	slli	a4, a4, 2
	fsw	ft0, 0(t1)
	fsw	ft2, 8(t1)
	fsw	ft4, 16(t1)
	fsw	ft6, 24(t1)
	fsw	ft1, 64(t1)
	fsw	ft3, 72(t1)
	fsw	ft5, 80(t1)
	fsw	ft7, 88(t1)
	add	a4, a4, t0
	#APP
	.insn r 11, 4, 0, zero, s9, t2
	#NO_APP
	add	a4, ra, a4
	andi	a6, a6, -2
	add	a6, a0, a6
	addi	a6, a6, 2
	csrr	a7, tmask
	j	.LBB0_123
.LBB0_122:                              # %join_stub179
                                        #   in Loop: Header=BB0_123 Depth=1
	vx_join	t0
	addi	a3, a3, 64
	add	a4, a4, a1
	addi	a0, a0, 2
	xor	t0, a0, a6
	seqz	t0, t0
	vx_pred_n	t0, a7
	bnez	t0, .LBB0_125
.LBB0_123:                              # =>This Inner Loop Header: Depth=1
	slt	t0, a0, a2
	and	t1, a5, t0
	vx_split_n	t0, t1
	beqz	t1, .LBB0_122
# %bb.124:                              #   in Loop: Header=BB0_123 Depth=1
	flw	fa5, 0(a3)
	fsw	fa5, 0(a4)
	j	.LBB0_122
.LBB0_125:
	lw	ra, 124(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 128
	ret
.Lfunc_end0:
	.size	gemm_one_k_tile, .Lfunc_end0-gemm_one_k_tile
                                        # -- End function
	.globl	__vx_kentry_gemm_one_k_tile
	.type	__vx_kentry_gemm_one_k_tile,@function
.set __vx_kentry_gemm_one_k_tile, gemm_one_k_tile
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym gemm_one_k_tile
