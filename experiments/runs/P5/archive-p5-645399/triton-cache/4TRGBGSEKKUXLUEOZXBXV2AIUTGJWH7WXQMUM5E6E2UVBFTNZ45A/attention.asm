	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.attention,"axR",@progbits
	.globl	attention                       # -- Begin function attention
	.p2align	2
	.type	attention,@function
attention:                              # @attention
# %bb.0:
	addi	sp, sp, -496
	sw	ra, 492(sp)                     # 4-byte Folded Spill
	sw	a0, 268(sp)
	#APP
	csrr	s8, 3283
	#NO_APP
	#APP
	csrr	s2, 3289
	#NO_APP
	#APP
	csrr	s3, 3295
	#NO_APP
	#APP
	csrr	s7, 3282
	#NO_APP
	#APP
	csrr	s5, 3280
	#NO_APP
	#APP
	csrr	a1, 3281
	#NO_APP
	addi	t1, s5, 256
	slli	t0, t1, 4
	sw	a1, 84(sp)                      # 4-byte Folded Spill
	bnez	a1, .LBB0_2
# %bb.1:
	lui	a2, 524288
	addi	a2, a2, 1
	#APP
	.insn r 11, 6, 0, a2, t1, a2
	#NO_APP
	#APP
	csrr	a2, 3286
	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	slli	a2, a2, 4
	slli	a4, a3, 4
	add	a3, a4, a3
	add	a2, a3, a2
	mv	t6, s3
	#APP
	.insn r4 43, 0, 0, t6, t0, a1, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a2, 1
	#APP
	.insn r 11, 4, 0, zero, t1, s7
	#NO_APP
	addi	a1, s3, 2047
	slli	a2, a2, 11
	sw	a2, 8(sp)                       # 4-byte Folded Spill
	sltiu	a3, s8, 512
	vx_split_n	a2, a3
	slli	s6, s2, 2
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_5
# %bb.3:                                # %.preheader30.preheader
	slli	a3, s8, 2
	lw	a4, 8(sp)                       # 4-byte Folded Reload
	add	a4, s3, a4
	add	a3, a4, a3
	csrr	a4, tmask
	mv	a5, s8
.LBB0_4:                                # %.preheader30
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s2
	add	a3, a3, s6
	sltiu	a6, a5, 512
	vx_pred	a6, a4
	bnez	a6, .LBB0_4
.LBB0_5:                                # %join_stub239
	addi	a1, a1, 1
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	slli	a1, s8, 2
	sw	a1, 228(sp)                     # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	lui	a1, 1
	sltiu	a3, s8, 16
	vx_split_n	a2, a3
	sw	a3, 136(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_8
# %bb.6:                                # %.preheader28.preheader
	slli	a4, s8, 2
	csrr	a3, tmask
	add	a4, a4, s3
	add	a4, a4, a1
	lui	a5, 1046528
	mv	a6, s8
.LBB0_7:                                # %.preheader28
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s2
	add	a4, a4, s6
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
.LBB0_8:                                # %join_stub238
	add	a1, s3, a1
	sw	a1, 152(sp)                     # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	lui	a1, 1
	addi	a1, a1, 64
	lw	a3, 136(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a3
	beqz	a3, .LBB0_11
# %bb.9:                                # %.preheader26.preheader
	slli	a3, s8, 2
	add	a3, a3, a1
	add	a3, s3, a3
	csrr	a4, tmask
	mv	a5, s8
.LBB0_10:                               # %.preheader26
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s2
	add	a3, a3, s6
	sltiu	a6, a5, 16
	vx_pred	a6, a4
	bnez	a6, .LBB0_10
.LBB0_11:                               # %join_stub237
	sw	t1, 116(sp)                     # 4-byte Folded Spill
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	add	a0, s3, a1
	sw	a0, 4(sp)                       # 4-byte Folded Spill
	vx_join	a2
	li	s9, 0
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	lui	a2, 1
	slli	a3, s8, 3
	srli	a4, s8, 2
	li	a6, 23
	addi	t0, t0, 1
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	lui	a0, 2
	andi	a5, s8, -4
	sw	a5, 76(sp)                      # 4-byte Folded Spill
	slli	a7, s8, 5
	slli	t0, s8, 1
	slli	a5, s2, 1
	sw	a5, 224(sp)                     # 4-byte Folded Spill
	lw	a5, 228(sp)                     # 4-byte Folded Reload
	add	a5, a5, s3
	slli	t1, s2, 5
	sw	t1, 220(sp)                     # 4-byte Folded Spill
	lui	t1, 3
	fmv.w.x	fa5, zero
	fsw	fa5, 72(sp)                     # 4-byte Folded Spill
	lui	s4, 1046528
	lui	t2, 253952
	lui	t3, 524288
	#APP
	csrr	t4, 3286
	#NO_APP
	addi	s10, a2, 128
	andi	a3, a3, -32
	addi	s0, a2, 1664
	slli	a4, a4, 8
	sw	a4, 164(sp)                     # 4-byte Folded Spill
	addi	a4, a2, 1152
	slli	a6, a6, 8
	addi	t5, a2, 1920
	addi	t6, a0, -1408
	addi	s11, a0, 640
	addi	s1, a0, -1664
	andi	ra, a7, -128
	sw	ra, 160(sp)                     # 4-byte Folded Spill
	add	t0, t0, s3
	fmv.w.x	fs2, t2
	slli	t2, a3, 2
	add	t2, s3, t2
	add	a4, t2, a4
	sw	a4, 64(sp)                      # 4-byte Folded Spill
	add	t2, a1, a5
	add	a7, a1, a7
	addi	a0, a0, 768
	addi	a4, t1, -1280
	add	a2, a5, a2
	sw	a2, 44(sp)                      # 4-byte Folded Spill
	slli	a3, a3, 1
	add	a1, a1, t0
	add	t0, t0, s1
	sw	t0, 40(sp)                      # 4-byte Folded Spill
	add	a0, a5, a0
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	add	a3, s3, a3
	add	a3, a3, s1
	sw	a3, 60(sp)                      # 4-byte Folded Spill
	add	s1, a5, s1
	add	a4, a5, a4
	lw	a0, 8(sp)                       # 4-byte Folded Reload
	add	a0, a5, a0
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs3, s4
	addi	t3, t3, 1
	sw	t3, 12(sp)                      # 4-byte Folded Spill
	add	s10, s3, s10
	add	s0, s3, s0
	add	a6, s3, a6
	sw	a6, 148(sp)                     # 4-byte Folded Spill
	add	t5, s3, t5
	sw	t5, 144(sp)                     # 4-byte Folded Spill
	add	t6, s3, t6
	sw	t6, 52(sp)                      # 4-byte Folded Spill
	add	s11, s3, s11
	add	a7, a7, s3
	addi	a0, a1, 64
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	addi	a0, a7, 1116
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	addi	a0, s1, 256
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	slli	t4, t4, 4
	addi	a0, t2, 1728
	sw	a0, 128(sp)                     # 4-byte Folded Spill
	addi	a0, t2, 1792
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	sw	t2, 48(sp)                      # 4-byte Folded Spill
	addi	a0, t2, 1088
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	sw	a4, 108(sp)                     # 4-byte Folded Spill
	addi	a0, a4, 64
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	sw	t4, 240(sp)                     # 4-byte Folded Spill
	addi	t4, t4, 16
	sw	t4, 120(sp)                     # 4-byte Folded Spill
	lw	t2, 88(sp)                      # 4-byte Folded Reload
	sw	s8, 156(sp)                     # 4-byte Folded Spill
	sw	s3, 124(sp)                     # 4-byte Folded Spill
	sw	s7, 184(sp)                     # 4-byte Folded Spill
	sw	s5, 188(sp)                     # 4-byte Folded Spill
	fsw	fs2, 68(sp)                     # 4-byte Folded Spill
	fsw	fs3, 56(sp)                     # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
.LBB0_13:                               # %join_stub210
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	addi	s9, s9, 8
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #       Child Loop BB0_26 Depth 3
                                        #     Child Loop BB0_30 Depth 2
                                        #     Child Loop BB0_48 Depth 2
                                        #     Child Loop BB0_71 Depth 2
                                        #     Child Loop BB0_76 Depth 2
                                        #       Child Loop BB0_78 Depth 3
                                        #     Child Loop BB0_81 Depth 2
                                        #     Child Loop BB0_84 Depth 2
                                        #     Child Loop BB0_86 Depth 2
                                        #     Child Loop BB0_91 Depth 2
                                        #     Child Loop BB0_94 Depth 2
                                        #     Child Loop BB0_96 Depth 2
	li	a0, 17
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 120(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	bge	s9, a0, .LBB0_97
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_22
# %bb.18:                               # %.preheader24.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	mv	a3, s8
	j	.LBB0_20
.LBB0_19:                               # %join_stub235
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	a4
	sh	a5, 0(a2)
	add	a3, a3, s2
	lw	a4, 224(sp)                     # 4-byte Folded Reload
	add	a2, a2, a4
	sltiu	a4, a3, 512
	xori	a4, a4, 1
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_22
.LBB0_20:                               # %.preheader24
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a5, 0
	andi	a4, a3, 7
	or	a6, a4, s9
	sltiu	a7, a6, 17
	vx_split_n	a4, a7
	beqz	a7, .LBB0_19
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=2
	lw	a5, 8(t2)
	#APP
	csrr	a7, 3287
	#NO_APP
	srli	t0, a3, 2
	andi	t0, t0, -2
	add	a6, a7, a6
	slli	a7, a7, 4
	add	a6, a7, a6
	slli	a6, a6, 7
	add	a5, a5, t0
	add	a5, a5, a6
	lh	a5, 0(a5)
	j	.LBB0_19
.LBB0_22:                               # %join_stub236
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	li	a1, 0
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	flw	ft0, 72(sp)                     # 4-byte Folded Reload
	fmv.s	ft7, ft0
	fmv.s	ft6, ft0
	fmv.s	ft5, ft0
	fmv.s	ft4, ft0
	fmv.s	ft3, ft0
	fmv.s	ft2, ft0
	fmv.s	ft1, ft0
	j	.LBB0_24
.LBB0_23:                               # %join_stub234
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	#APP
	csrr	a2, tid
	#NO_APP
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	or	a1, a0, a1
	slli	a1, a1, 1
	add	a1, s3, a1
	srli	a5, a2, 1
	slli	a3, a2, 1
	andi	a4, a3, 2
	slli	s1, a5, 7
	slli	s4, a4, 1
	or	a3, s1, s4
	add	a3, a3, a1
	add	a1, a1, s1
	add	a1, a1, s4
	flw	fs8, 0(a1)
	flw	fs9, 8(a3)
	flw	fs10, 256(a3)
	flw	fs11, 264(a3)
	#APP
	csrr	a6, ng
	#NO_APP
	sub	a1, s0, a6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	addi	a1, a0, 8
	li	a3, 56
	bgeu	a0, a3, .LBB0_27
.LBB0_24:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_26 Depth 3
	mv	a0, a1
	sltiu	a2, s8, 64
	vx_split_n	a1, a2
	sw	a2, 264(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_23
# %bb.25:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_24 Depth=2
	csrr	a2, tmask
	lw	a3, 228(sp)                     # 4-byte Folded Reload
	mv	a4, s8
.LBB0_26:                               # %.preheader
                                        #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_24 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	a5, a4, 3
	andi	a6, a4, 7
	andi	a7, a3, 4
	andi	t0, a5, 4
	srli	t1, a6, 1
	or	t0, t0, t1
	andi	t1, a5, 3
	or	a7, a7, t1
	add	a4, a4, s2
	add	a3, a3, s6
	or	a5, a5, a0
	slli	a6, a6, 1
	slli	a5, a5, 4
	or	a5, a5, a6
	sltiu	a6, a4, 64
	slli	t0, t0, 3
	add	a5, s10, a5
	lh	a5, 0(a5)
	or	a7, t0, a7
	slli	a7, a7, 1
	add	a7, s0, a7
	sh	a5, 0(a7)
	vx_pred	a6, a2
	bnez	a6, .LBB0_26
	j	.LBB0_23
.LBB0_27:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a4, 172(sp)                     # 4-byte Folded Spill
	andi	a2, a2, 1
	slli	a0, a5, 5
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	sw	a2, 180(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 2
	sw	a2, 132(sp)                     # 4-byte Folded Spill
	add	a0, a0, a2
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, a0
	sw	s9, 244(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_65
# %bb.28:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	sw	a5, 168(sp)                     # 4-byte Folded Spill
	sw	a6, 96(sp)                      # 4-byte Folded Spill
	addi	a0, s9, 1
	addi	a1, s9, 2
	sw	a1, 260(sp)                     # 4-byte Folded Spill
	addi	a1, s9, 3
	sw	a1, 256(sp)                     # 4-byte Folded Spill
	addi	a1, s9, 4
	sw	a1, 252(sp)                     # 4-byte Folded Spill
	addi	a1, s9, 5
	sw	a1, 248(sp)                     # 4-byte Folded Spill
	addi	a1, s9, 6
	sw	a1, 236(sp)                     # 4-byte Folded Spill
	addi	a1, s9, 7
	sw	a1, 232(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	lw	a3, 128(sp)                     # 4-byte Folded Reload
	mv	a4, s8
	j	.LBB0_30
.LBB0_29:                               # %join_stub225
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa5, fa5, fa4
	vx_join	a5
	fmax.s	fa5, fa5, fa3
	add	a4, a4, s2
	lw	a5, 220(sp)                     # 4-byte Folded Reload
	add	a2, a2, a5
	fsw	fa5, 0(a3)
	add	a3, a3, s6
	sltiu	a5, a4, 16
	xori	a5, a5, 1
	vx_pred_n	a5, a1
	bnez	a5, .LBB0_46
.LBB0_30:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	a7, s9, 17
	lw	a5, 240(sp)                     # 4-byte Folded Reload
	add	a5, a5, a4
	slt	a6, a5, s9
	xori	a6, a6, 1
	sw	a7, 216(sp)                     # 4-byte Folded Spill
	and	a7, a7, a6
	vx_split_n	a6, a7
	fmv.s	fa5, fs3
	beqz	a7, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa5, -28(a2)
	fmul.s	fa5, fa5, fs2
.LBB0_32:                               # %join_stub232
                                        #   in Loop: Header=BB0_30 Depth=2
	vx_join	a6
	sltiu	a7, a0, 17
	slt	a6, s9, a5
	sw	a7, 212(sp)                     # 4-byte Folded Spill
	and	a7, a7, a6
	vx_split_n	a6, a7
	fmv.s	fa3, fs3
	beqz	a7, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa4, -24(a2)
	fmul.s	fa3, fa4, fs2
.LBB0_34:                               # %join_stub231
                                        #   in Loop: Header=BB0_30 Depth=2
	vx_join	a6
	lw	a6, 260(sp)                     # 4-byte Folded Reload
	sltiu	a7, a6, 17
	slt	a6, a5, a6
	xori	a6, a6, 1
	sw	a7, 208(sp)                     # 4-byte Folded Spill
	and	a7, a7, a6
	vx_split_n	a6, a7
	fmv.s	fa4, fs3
	beqz	a7, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa4, -20(a2)
	fmul.s	fa4, fa4, fs2
.LBB0_36:                               # %join_stub230
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa3, fa5, fa3
	vx_join	a6
	lw	a6, 256(sp)                     # 4-byte Folded Reload
	sltiu	a7, a6, 17
	slt	a6, a5, a6
	xori	a6, a6, 1
	sw	a7, 204(sp)                     # 4-byte Folded Spill
	and	a7, a7, a6
	vx_split_n	a6, a7
	fmv.s	fa5, fs3
	beqz	a7, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa5, -16(a2)
	fmul.s	fa5, fa5, fs2
.LBB0_38:                               # %join_stub229
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	a6
	lw	a6, 252(sp)                     # 4-byte Folded Reload
	sltiu	a7, a6, 17
	slt	a6, a5, a6
	xori	a6, a6, 1
	sw	a7, 200(sp)                     # 4-byte Folded Spill
	and	a7, a7, a6
	vx_split_n	a6, a7
	fmv.s	fa4, fs3
	beqz	a7, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa4, -12(a2)
	fmul.s	fa4, fa4, fs2
.LBB0_40:                               # %join_stub228
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa3, fa3, fa5
	vx_join	a6
	lw	a6, 248(sp)                     # 4-byte Folded Reload
	sltiu	a7, a6, 17
	slt	a6, a5, a6
	xori	a6, a6, 1
	sw	a7, 196(sp)                     # 4-byte Folded Spill
	and	a7, a7, a6
	vx_split_n	a6, a7
	fmv.s	fa5, fs3
	beqz	a7, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa5, -8(a2)
	fmul.s	fa5, fa5, fs2
.LBB0_42:                               # %join_stub227
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	a6
	lw	a6, 236(sp)                     # 4-byte Folded Reload
	sltiu	a7, a6, 17
	slt	a6, a5, a6
	xori	a6, a6, 1
	sw	a7, 192(sp)                     # 4-byte Folded Spill
	and	a7, a7, a6
	vx_split_n	a6, a7
	fmv.s	fa4, fs3
	beqz	a7, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa4, -4(a2)
	fmul.s	fa4, fa4, fs2
.LBB0_44:                               # %join_stub226
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa5, fa3, fa5
	vx_join	a6
	lw	a6, 232(sp)                     # 4-byte Folded Reload
	sltiu	s5, a6, 17
	slt	a5, a5, a6
	xori	a5, a5, 1
	and	a6, s5, a5
	vx_split_n	a5, a6
	fmv.s	fa3, fs3
	beqz	a6, .LBB0_29
# %bb.45:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa3, 0(a2)
	fmul.s	fa3, fa3, fs2
	j	.LBB0_29
.LBB0_46:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, s7
	#NO_APP
	csrr	a0, tmask
	sw	a0, 176(sp)                     # 4-byte Folded Spill
	lw	s3, 24(sp)                      # 4-byte Folded Reload
	lw	s7, 104(sp)                     # 4-byte Folded Reload
	j	.LBB0_48
.LBB0_47:                               # %join_stub217
                                        #   in Loop: Header=BB0_48 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs1
	call	expf
	fadd.s	fa5, fs0, fa0
	add	s8, s8, s2
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	add	s7, s7, a0
	fsw	fa5, 0(s3)
	add	s3, s3, s6
	sltiu	a0, s8, 16
	xori	a0, a0, 1
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	vx_pred_n	a0, a1
	bnez	a0, .LBB0_64
.LBB0_48:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s9, 240(sp)                     # 4-byte Folded Reload
	add	s9, s9, s8
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	slt	a0, s9, a0
	xori	a0, a0, 1
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs3
	beqz	a1, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_48 Depth=2
	flw	fa5, -28(s7)
	fmul.s	fa5, fa5, fs2
.LBB0_50:                               # %join_stub224
                                        #   in Loop: Header=BB0_48 Depth=2
	vx_join	a0
	flw	fa4, -1856(s3)
	flw	fa3, -64(s3)
	fmax.s	fs1, fa4, fa3
	fsub.s	fa0, fa5, fs1
	call	expf
	fmv.s	fs0, fa0
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	slt	a0, a0, s9
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs3
	beqz	a1, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_48 Depth=2
	flw	fa5, -24(s7)
	fmul.s	fa5, fa5, fs2
.LBB0_52:                               # %join_stub223
                                        #   in Loop: Header=BB0_48 Depth=2
	vx_join	a0
	fsub.s	fa0, fa5, fs1
	call	expf
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	slt	a0, s9, a0
	xori	a0, a0, 1
	lw	a1, 208(sp)                     # 4-byte Folded Reload
	and	a1, a1, a0
	vx_split_n	a0, a1
	lui	a2, 1046528
	fmv.w.x	fa5, a2
	beqz	a1, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_48 Depth=2
	flw	fa5, -20(s7)
	fmul.s	fa5, fa5, fs2
.LBB0_54:                               # %join_stub222
                                        #   in Loop: Header=BB0_48 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs1
	call	expf
	lw	a0, 256(sp)                     # 4-byte Folded Reload
	slt	a0, s9, a0
	xori	a0, a0, 1
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	and	a1, a1, a0
	vx_split_n	a0, a1
	lui	a2, 1046528
	fmv.w.x	fa5, a2
	beqz	a1, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_48 Depth=2
	flw	fa5, -16(s7)
	fmul.s	fa5, fa5, fs2
.LBB0_56:                               # %join_stub221
                                        #   in Loop: Header=BB0_48 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs1
	call	expf
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	slt	a0, s9, a0
	xori	a0, a0, 1
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	and	a1, a1, a0
	vx_split_n	a0, a1
	lui	a2, 1046528
	fmv.w.x	fa5, a2
	beqz	a1, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_48 Depth=2
	flw	fa5, -12(s7)
	fmul.s	fa5, fa5, fs2
.LBB0_58:                               # %join_stub220
                                        #   in Loop: Header=BB0_48 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs1
	call	expf
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	slt	a0, s9, a0
	xori	a0, a0, 1
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	and	a1, a1, a0
	vx_split_n	a0, a1
	lui	a2, 1046528
	fmv.w.x	fa5, a2
	beqz	a1, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_48 Depth=2
	flw	fa5, -8(s7)
	fmul.s	fa5, fa5, fs2
.LBB0_60:                               # %join_stub219
                                        #   in Loop: Header=BB0_48 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs1
	call	expf
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	slt	a0, s9, a0
	xori	a0, a0, 1
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	and	a1, a1, a0
	vx_split_n	a0, a1
	lui	a2, 1046528
	fmv.w.x	fa5, a2
	beqz	a1, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_48 Depth=2
	flw	fa5, -4(s7)
	fmul.s	fa5, fa5, fs2
.LBB0_62:                               # %join_stub218
                                        #   in Loop: Header=BB0_48 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs1
	call	expf
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	slt	a0, s9, a0
	xori	a0, a0, 1
	and	a1, s5, a0
	vx_split_n	a0, a1
	lui	a2, 1046528
	fmv.w.x	fa5, a2
	beqz	a1, .LBB0_47
# %bb.63:                               #   in Loop: Header=BB0_48 Depth=2
	flw	fa5, 0(s7)
	fmul.s	fa5, fa5, fs2
	j	.LBB0_47
.LBB0_64:                               # %.loopexit23.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s8, 156(sp)                     # 4-byte Folded Reload
	lw	s7, 184(sp)                     # 4-byte Folded Reload
	lw	s5, 188(sp)                     # 4-byte Folded Reload
	lw	s9, 244(sp)                     # 4-byte Folded Reload
	lw	a6, 96(sp)                      # 4-byte Folded Reload
	lw	a5, 168(sp)                     # 4-byte Folded Reload
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	j	.LBB0_66
.LBB0_65:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
.LBB0_66:                               # %join_stub233
                                        #   in Loop: Header=BB0_14 Depth=1
	slli	a0, a5, 3
	sw	a0, 260(sp)                     # 4-byte Folded Spill
	vx_join	a1
	lw	s3, 172(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 116(sp)                     # 4-byte Folded Reload
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a0, a1
	#NO_APP
	#APP
	csrr	a0, 3288
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 5
	slli	a2, a1, 4
	add	a1, a1, s9
	add	a1, a2, a1
	lw	t6, 144(sp)                     # 4-byte Folded Reload
	lw	a2, 16(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_68:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 116(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, s7
	#NO_APP
	sltiu	a0, s8, 128
	vx_split_n	a1, a0
	beqz	a0, .LBB0_74
# %bb.69:                               # %.preheader21.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	sw	a1, 256(sp)                     # 4-byte Folded Spill
	sw	a5, 168(sp)                     # 4-byte Folded Spill
	csrr	s7, tmask
	lw	s8, 20(sp)                      # 4-byte Folded Reload
	lw	s9, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 156(sp)                     # 4-byte Folded Reload
	j	.LBB0_71
.LBB0_70:                               # %join_stub215
                                        #   in Loop: Header=BB0_71 Depth=2
	vx_join	a1
	mv	s3, a6
	slli	a0, a0, 2
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	add	a1, a1, a0
	lw	a2, 148(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	flw	fa4, 0(a1)
	flw	fa3, 0(a0)
	fmax.s	fa4, fa4, fa3
	fsub.s	fa0, fa5, fa4
	call	expf
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s5, s5, s2
	add	s8, s8, s6
	sh	a0, 0(s9)
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	add	s9, s9, a0
	sltiu	a0, s5, 128
	xori	a0, a0, 1
	vx_pred_n	a0, s7
	mv	a6, s3
	bnez	a0, .LBB0_73
.LBB0_71:                               # %.preheader21
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a1, s5, 7
	srli	a0, s5, 3
	lw	a2, 244(sp)                     # 4-byte Folded Reload
	or	a1, a1, a2
	lw	a2, 240(sp)                     # 4-byte Folded Reload
	or	a2, a0, a2
	slt	a2, a2, a1
	sltiu	a1, a1, 17
	not	a2, a2
	and	a2, a2, a1
	vx_split_n	a1, a2
	lui	a3, 1046528
	fmv.w.x	fa5, a3
	beqz	a2, .LBB0_70
# %bb.72:                               #   in Loop: Header=BB0_71 Depth=2
	flw	fa5, 0(s8)
	fmul.s	fa5, fa5, fs2
	j	.LBB0_70
.LBB0_73:                               # %.loopexit22.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s7, 184(sp)                     # 4-byte Folded Reload
	lw	s5, 188(sp)                     # 4-byte Folded Reload
	lw	s3, 172(sp)                     # 4-byte Folded Reload
	lw	a5, 168(sp)                     # 4-byte Folded Reload
	lw	a1, 256(sp)                     # 4-byte Folded Reload
.LBB0_74:                               # %join_stub216
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a1
	li	a0, 0
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	add	a1, a5, a1
	lw	s7, 60(sp)                      # 4-byte Folded Reload
	add	s4, s7, s4
	lw	a4, 260(sp)                     # 4-byte Folded Reload
	slli	a2, a4, 1
	or	a3, a4, s3
	add	s3, a4, s3
	lw	a4, 52(sp)                      # 4-byte Folded Reload
	add	s1, a4, s1
	add	a2, s4, a2
	sw	a2, 236(sp)                     # 4-byte Folded Spill
	slli	a3, a3, 1
	slli	s3, s3, 1
	lw	a2, 132(sp)                     # 4-byte Folded Reload
	add	a2, s1, a2
	sw	a2, 232(sp)                     # 4-byte Folded Spill
	slli	s8, a1, 7
	slli	a2, a1, 2
	addi	a1, a1, 2
	add	a3, s7, a3
	sw	a3, 216(sp)                     # 4-byte Folded Spill
	add	s7, s3, s7
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	add	s8, a3, s8
	lw	a4, 152(sp)                     # 4-byte Folded Reload
	add	a5, a4, a2
	sw	a5, 212(sp)                     # 4-byte Folded Spill
	lw	a5, 148(sp)                     # 4-byte Folded Reload
	add	a2, a5, a2
	sw	a2, 208(sp)                     # 4-byte Folded Spill
	slli	s5, a1, 7
	slli	a1, a1, 2
	add	s5, a3, s5
	add	a4, a4, a1
	sw	a4, 204(sp)                     # 4-byte Folded Spill
	add	a1, a5, a1
	sw	a1, 200(sp)                     # 4-byte Folded Spill
	addi	a1, s8, 8
	sw	a1, 196(sp)                     # 4-byte Folded Spill
	addi	a1, s8, 16
	sw	a1, 192(sp)                     # 4-byte Folded Spill
	addi	a1, s8, 24
	sw	a1, 176(sp)                     # 4-byte Folded Spill
	addi	a1, s5, 8
	sw	a1, 172(sp)                     # 4-byte Folded Spill
	addi	a1, s5, 16
	sw	a1, 168(sp)                     # 4-byte Folded Spill
	addi	s9, s5, 24
	sub	s3, s11, a6
	j	.LBB0_76
.LBB0_75:                               # %join_stub214
                                        #   in Loop: Header=BB0_76 Depth=2
	flw	fa5, 260(sp)                    # 4-byte Folded Reload
	flw	fa4, 256(sp)                    # 4-byte Folded Reload
	fmul.s	ft0, fa5, fa4
	flw	fa5, 252(sp)                    # 4-byte Folded Reload
	fmul.s	ft1, fa5, fs1
	flw	fa5, 248(sp)                    # 4-byte Folded Reload
	fmul.s	ft2, fa5, fs2
	fmul.s	ft3, fs11, fs3
	fmul.s	ft4, fs8, fs4
	fmul.s	ft5, fs0, fs5
	fmul.s	ft6, fs9, fs6
	fmul.s	ft7, fs10, fa0
	vx_join	a0
	mv	a1, s3
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	lw	a3, 188(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a3, a2
	#NO_APP
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	flw	fs9, 8(a0)
	flw	fs10, 32(s7)
	flw	fs11, 40(s7)
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	or	a0, s1, a0
	slli	a0, a0, 2
	lw	a4, 232(sp)                     # 4-byte Folded Reload
	add	a0, a4, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, a2
	#NO_APP
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 256(a0)
	fsw	ft3, 264(a0)
	fsw	ft5, 272(a0)
	fsw	ft7, 280(a0)
	addi	a0, s1, 8
	li	a1, 24
	bgeu	s1, a1, .LBB0_79
.LBB0_76:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_78 Depth 3
	mv	s1, a0
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	or	s4, s1, a0
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	slli	s4, s4, 2
	lw	a0, 208(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	add	a0, s8, s4
	flw	fa3, 0(a0)
	fsw	fa3, 260(sp)                    # 4-byte Folded Spill
	fmax.s	fa4, fa5, fa4
	fsub.s	fs6, fa5, fa4
	fmv.s	fa0, fs6
	call	expf
	fsw	fa0, 256(sp)                    # 4-byte Folded Spill
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	add	a0, s5, s4
	flw	fa3, 0(a0)
	fsw	fa3, 252(sp)                    # 4-byte Folded Spill
	fmax.s	fa4, fa5, fa4
	fsub.s	fs7, fa5, fa4
	fmv.s	fa0, fs7
	call	expf
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	add	a0, a0, s4
	flw	fa5, 0(a0)
	fsw	fa5, 248(sp)                    # 4-byte Folded Spill
	fmv.s	fs1, fa0
	fmv.s	fa0, fs6
	call	expf
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	add	a0, a0, s4
	flw	fs11, 0(a0)
	fmv.s	fs2, fa0
	fmv.s	fa0, fs7
	call	expf
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	add	a0, a0, s4
	flw	fs8, 0(a0)
	fmv.s	fs3, fa0
	fmv.s	fa0, fs6
	call	expf
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	add	a0, a0, s4
	flw	fs0, 0(a0)
	fmv.s	fs4, fa0
	fmv.s	fa0, fs7
	call	expf
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	add	a0, a0, s4
	flw	fs9, 0(a0)
	fmv.s	fs5, fa0
	fmv.s	fa0, fs6
	call	expf
	add	s4, s9, s4
	flw	fs10, 0(s4)
	fmv.s	fs6, fa0
	fmv.s	fa0, fs7
	call	expf
	lw	a1, 264(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_75
# %bb.77:                               #   in Loop: Header=BB0_76 Depth=2
	slli	a1, s1, 1
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	csrr	a2, tmask
	lw	a3, 228(sp)                     # 4-byte Folded Reload
	lw	a4, 156(sp)                     # 4-byte Folded Reload
.LBB0_78:                               #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_76 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	a5, a4, 3
	andi	a6, a4, 7
	slli	a7, a6, 1
	slli	t0, a5, 6
	or	a7, t0, a7
	andi	t0, a5, 4
	srli	a6, a6, 1
	or	a6, t0, a6
	andi	t0, a3, 4
	add	a4, a4, s2
	add	a3, a3, s6
	andi	a5, a5, 3
	or	a5, t0, a5
	sltiu	t0, a4, 64
	add	a7, a1, a7
	slli	a6, a6, 3
	lh	a7, 0(a7)
	or	a5, a6, a5
	slli	a5, a5, 1
	add	a5, s11, a5
	sh	a7, 0(a5)
	vx_pred	t0, a2
	bnez	t0, .LBB0_78
	j	.LBB0_75
.LBB0_79:                               #   in Loop: Header=BB0_14 Depth=1
	lw	s7, 184(sp)                     # 4-byte Folded Reload
	lw	s5, 188(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	s8, 156(sp)                     # 4-byte Folded Reload
	lw	s3, 124(sp)                     # 4-byte Folded Reload
	lw	s9, 244(sp)                     # 4-byte Folded Reload
	flw	fs2, 68(sp)                     # 4-byte Folded Reload
	flw	fs3, 56(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_82
# %bb.80:                               # %.preheader19.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	lw	a3, 112(sp)                     # 4-byte Folded Reload
	mv	a4, s8
.LBB0_81:                               # %.preheader19
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s2
	add	a2, a2, s6
	sltiu	a5, a4, 512
	fsw	fa5, 0(a3)
	add	a3, a3, s6
	vx_pred	a5, a1
	bnez	a5, .LBB0_81
.LBB0_82:                               # %join_stub213
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	vx_split_n	s1, a0
	beqz	a0, .LBB0_88
# %bb.83:                               # %.preheader18.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a0, tmask
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	mv	a3, s8
.LBB0_84:                               # %.preheader18
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -1792(a1)
	flw	fa4, 0(a1)
	add	a3, a3, s2
	add	a1, a1, s6
	sltiu	a4, a3, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a2)
	add	a2, a2, s6
	vx_pred	a4, a0
	bnez	a4, .LBB0_84
# %bb.85:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	csrr	s3, tmask
	lw	s4, 128(sp)                     # 4-byte Folded Reload
	lw	s5, 100(sp)                     # 4-byte Folded Reload
	mv	s7, s8
.LBB0_86:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -1792(s4)
	flw	fa4, 0(s4)
	fmax.s	fa4, fa5, fa4
	fsub.s	fa0, fa5, fa4
	call	expf
	flw	fa5, -1728(s4)
	flw	fa4, 64(s4)
	add	s7, s7, s2
	add	s4, s4, s6
	sltiu	a0, s7, 16
	fmadd.s	fa5, fa0, fa5, fa4
	fsw	fa5, 0(s5)
	add	s5, s5, s6
	vx_pred	a0, s3
	bnez	a0, .LBB0_86
# %bb.87:                               # %.loopexit17.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s3, 124(sp)                     # 4-byte Folded Reload
	lw	s7, 184(sp)                     # 4-byte Folded Reload
	lw	s5, 188(sp)                     # 4-byte Folded Reload
	j	.LBB0_89
.LBB0_88:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
.LBB0_89:                               # %join_stub212
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s1
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	t2, 88(sp)                      # 4-byte Folded Reload
	beqz	a1, .LBB0_92
# %bb.90:                               # %.preheader15.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	mv	a4, s8
.LBB0_91:                               # %.preheader15
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s2
	add	a2, a2, s6
	sltiu	a5, a4, 512
	fsw	fa5, 0(a3)
	add	a3, a3, s6
	vx_pred	a5, a1
	bnez	a5, .LBB0_91
.LBB0_92:                               # %join_stub211
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_12
# %bb.93:                               # %.preheader14.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	mv	a4, s8
.LBB0_94:                               # %.preheader14
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s2
	add	a2, a2, s6
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s6
	vx_pred	a5, a1
	bnez	a5, .LBB0_94
# %bb.95:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	csrr	a1, tmask
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	mv	a4, s8
.LBB0_96:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s2
	add	a2, a2, s6
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s6
	vx_pred	a5, a1
	bnez	a5, .LBB0_96
	j	.LBB0_13
.LBB0_97:
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_102
# %bb.98:
	#APP
	csrr	a2, 3288
	#NO_APP
	slli	a1, s8, 2
	lw	a3, 8(sp)                       # 4-byte Folded Reload
	add	a1, a1, a3
	add	a1, s3, a1
	slli	a2, a2, 5
	csrr	a3, tmask
	lw	t3, 4(sp)                       # 4-byte Folded Reload
	j	.LBB0_100
.LBB0_99:                               # %join_stub
                                        #   in Loop: Header=BB0_100 Depth=1
	vx_join	a4
	add	s8, s8, s2
	add	a1, a1, s6
	sltiu	a4, s8, 512
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_102
.LBB0_100:                              # =>This Inner Loop Header: Depth=1
	srli	a7, s8, 5
	andi	a4, s8, 31
	lw	a5, 240(sp)                     # 4-byte Folded Reload
	or	a5, a7, a5
	or	a6, a4, a2
	slti	a4, a5, 17
	slti	t0, a6, 64
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_99
# %bb.101:                              #   in Loop: Header=BB0_100 Depth=1
	flw	fa5, 0(a1)
	slli	a7, a7, 2
	lw	t0, 24(t2)
	add	a7, t3, a7
	flw	fa4, 0(a7)
	#APP
	csrr	a7, 3287
	#NO_APP
	slli	a6, a6, 2
	fdiv.s	fa5, fa5, fa4
	slli	t1, a7, 4
	add	a5, a7, a5
	add	a5, t1, a5
	slli	a5, a5, 8
	add	a6, t0, a6
	add	a5, a6, a5
	fsw	fa5, 0(a5)
	j	.LBB0_99
.LBB0_102:                              # %join_stub209
	vx_join	a0
	lw	ra, 492(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 496
	ret
.Lfunc_end0:
	.size	attention, .Lfunc_end0-attention
                                        # -- End function
	.globl	__vx_kentry_attention
	.type	__vx_kentry_attention,@function
.set __vx_kentry_attention, attention
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym attention
