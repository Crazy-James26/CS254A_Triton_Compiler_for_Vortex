	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0                          # -- Begin function attention
.LCPI0_0:
	.word	0x3db504f3                      # float 0.0883883461
	.section	.text.attention,"axR",@progbits
	.globl	attention
	.p2align	2
	.type	attention,@function
attention:                              # @attention
# %bb.0:
	addi	sp, sp, -416
	sw	ra, 412(sp)                     # 4-byte Folded Spill
	sw	a0, 192(sp)
	#APP
	csrr	s1, 3283
	#NO_APP
	#APP
	csrr	s3, 3289
	#NO_APP
	#APP
	csrr	s6, 3295
	#NO_APP
	#APP
	csrr	s10, 3282
	#NO_APP
	#APP
	csrr	s7, 3280
	#NO_APP
	#APP
	csrr	a1, 3281
	#NO_APP
	addi	t1, s7, 256
	slli	t0, t1, 4
	sw	a1, 76(sp)                      # 4-byte Folded Spill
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
	mv	t6, s6
	#APP
	.insn r4 43, 0, 0, t6, t0, a1, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, t1, s10
	#NO_APP
	lui	a1, 1
	srli	a2, s1, 11
	seqz	a3, a2
	vx_split_n	a2, a3
	slli	s5, s3, 2
	sw	a3, 16(sp)                      # 4-byte Folded Spill
	beqz	a3, .LBB0_5
# %bb.3:                                # %.preheader29.preheader
	slli	a3, s1, 2
	add	a4, s6, a1
	add	a3, a3, a4
	csrr	a4, tmask
	mv	a5, s1
.LBB0_4:                                # %.preheader29
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s3
	add	a3, a3, s5
	srli	a6, a5, 11
	seqz	a6, a6
	vx_pred	a6, a4
	bnez	a6, .LBB0_4
.LBB0_5:                                # %join_stub226
	add	a1, s6, a1
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	slli	a1, s1, 2
	sw	a1, 176(sp)                     # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lui	a1, 3
	sltiu	a3, s1, 16
	vx_split_n	a2, a3
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_8
# %bb.6:                                # %.preheader27.preheader
	slli	a4, s1, 2
	csrr	a3, tmask
	add	a4, a4, s6
	add	a4, a4, a1
	lui	a5, 1046528
	mv	a6, s1
.LBB0_7:                                # %.preheader27
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s3
	add	a4, a4, s5
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
.LBB0_8:                                # %join_stub225
	add	a1, s6, a1
	sw	a1, 148(sp)                     # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lui	a1, 3
	addi	a1, a1, 64
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a3
	beqz	a3, .LBB0_11
# %bb.9:                                # %.preheader25.preheader
	slli	a3, s1, 2
	add	a3, a3, a1
	add	a3, s6, a3
	csrr	a4, tmask
	mv	a5, s1
.LBB0_10:                               # %.preheader25
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s3
	add	a3, a3, s5
	sltiu	a6, a5, 16
	vx_pred	a6, a4
	bnez	a6, .LBB0_10
.LBB0_11:                               # %join_stub224
	sw	t1, 112(sp)                     # 4-byte Folded Spill
	add	a3, s6, a1
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	vx_join	a2
	li	s8, 0
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lui	a2, 3
	slli	a4, s1, 3
	lui	a3, 4
	srli	a5, s1, 2
	addi	t0, t0, 1
	sw	t0, 24(sp)                      # 4-byte Folded Spill
	andi	a6, s1, -4
	sw	a6, 68(sp)                      # 4-byte Folded Spill
	slli	t6, s1, 1
	slli	s0, s3, 1
	lw	a6, 176(sp)                     # 4-byte Folded Reload
	add	a6, a6, s6
	slli	a7, s1, 5
	slli	t0, s3, 5
	sw	t0, 136(sp)                     # 4-byte Folded Spill
	fmv.w.x	fs0, zero
	lui	t0, 1046528
	lui	t1, 524288
	#APP
	csrr	t2, 3286
	#NO_APP
	addi	s2, a2, 128
	andi	a4, a4, -32
	addi	s11, a3, -1408
	slli	a5, a5, 9
	sw	a5, 188(sp)                     # 4-byte Folded Spill
	addi	a5, a3, -1920
	addi	t3, a3, -1280
	addi	t4, a3, -1216
	addi	t5, a3, -576
	add	t6, t6, s6
	addi	a3, a3, -1892
	add	a7, a7, s6
	add	a2, a6, a2
	sw	a2, 124(sp)                     # 4-byte Folded Spill
	add	a2, a6, a1
	sw	a2, 108(sp)                     # 4-byte Folded Spill
	fmv.w.x	fs1, t0
	add	s2, s6, s2
	slli	a2, a4, 2
	add	s11, s6, s11
	add	t3, s6, t3
	sw	t3, 144(sp)                     # 4-byte Folded Spill
	add	t4, s6, t4
	sw	t4, 64(sp)                      # 4-byte Folded Spill
	slli	a4, a4, 1
	add	a1, a1, t6
	add	a6, a6, a3
	add	a7, a7, a3
	add	a3, t6, a3
	add	a2, s6, a2
	add	a4, s6, a4
	addi	a1, a1, 64
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 612
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 676
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 740
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	addi	a1, a6, 1252
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	sw	a7, 52(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 768
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	addi	a1, a3, 1316
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	add	a2, a2, a5
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 1572
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	addi	a1, a6, 1636
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	add	a4, a4, t5
	sw	a4, 56(sp)                      # 4-byte Folded Spill
	slli	t2, t2, 4
	sw	t2, 180(sp)                     # 4-byte Folded Spill
	addi	t2, t2, 16
	sw	t2, 116(sp)                     # 4-byte Folded Spill
	addi	t1, t1, 1
	sw	t1, 20(sp)                      # 4-byte Folded Spill
	sw	s1, 152(sp)                     # 4-byte Folded Spill
	sw	s6, 80(sp)                      # 4-byte Folded Spill
	sw	s10, 160(sp)                    # 4-byte Folded Spill
	sw	s7, 172(sp)                     # 4-byte Folded Spill
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	sw	s0, 120(sp)                     # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
.LBB0_13:                               # %join_stub205
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a6
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	addi	s8, s8, 8
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #       Child Loop BB0_26 Depth 3
                                        #     Child Loop BB0_30 Depth 2
                                        #     Child Loop BB0_47 Depth 2
                                        #     Child Loop BB0_53 Depth 2
                                        #     Child Loop BB0_58 Depth 2
                                        #     Child Loop BB0_63 Depth 2
                                        #     Child Loop BB0_67 Depth 2
                                        #       Child Loop BB0_69 Depth 3
                                        #     Child Loop BB0_73 Depth 2
                                        #     Child Loop BB0_75 Depth 2
                                        #     Child Loop BB0_79 Depth 2
                                        #     Child Loop BB0_81 Depth 2
	li	a1, 17
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	bge	a2, a1, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 116(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	bge	s8, a1, .LBB0_82
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	sltiu	a1, s1, 1024
	vx_split_n	t1, a1
	beqz	a1, .LBB0_22
# %bb.18:                               # %.preheader23.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	mv	a3, s1
	j	.LBB0_20
.LBB0_19:                               # %join_stub222
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	a4
	sh	a5, 0(a2)
	add	a3, a3, s3
	add	a2, a2, s0
	sltiu	a4, a3, 1024
	xori	a4, a4, 1
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_22
.LBB0_20:                               # %.preheader23
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a5, 0
	andi	a4, a3, 7
	or	a6, a4, s8
	sltiu	a7, a6, 17
	vx_split_n	a4, a7
	beqz	a7, .LBB0_19
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=2
	lw	a5, 8(a0)
	#APP
	csrr	a7, 3287
	#NO_APP
	srli	t0, a3, 2
	andi	t0, t0, -2
	add	a6, a7, a6
	slli	a7, a7, 4
	add	a6, a7, a6
	slli	a6, a6, 8
	add	a5, a5, t0
	add	a5, a5, a6
	lh	a5, 0(a5)
	j	.LBB0_19
.LBB0_22:                               # %join_stub223
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t1
	li	a4, 0
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	fmv.s	ft7, fs0
	fmv.s	ft6, fs0
	fmv.s	ft5, fs0
	fmv.s	ft4, fs0
	fmv.s	ft3, fs0
	fmv.s	ft2, fs0
	fmv.s	ft1, fs0
	fmv.s	ft0, fs0
	j	.LBB0_24
.LBB0_23:                               # %join_stub221
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	#APP
	csrr	a2, tid
	#NO_APP
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	or	a1, a0, a1
	slli	a1, a1, 1
	add	a1, s6, a1
	srli	s0, a2, 1
	slli	a3, a2, 1
	andi	s4, a3, 2
	slli	a3, s0, 8
	slli	s9, s4, 1
	add	a4, a1, a3
	add	a4, a4, s9
	or	a3, a3, s9
	add	a1, a3, a1
	flw	fs8, 0(a4)
	flw	fs9, 8(a1)
	flw	fs10, 512(a1)
	flw	fs11, 520(a1)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, s11, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	addi	a4, a0, 8
	li	a3, 120
	bgeu	a0, a3, .LBB0_27
.LBB0_24:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_26 Depth 3
	mv	a0, a4
	sltiu	a2, s1, 64
	vx_split_n	a1, a2
	sw	a2, 184(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_23
# %bb.25:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_24 Depth=2
	csrr	a2, tmask
	lw	a3, 176(sp)                     # 4-byte Folded Reload
	mv	a4, s1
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
	add	a4, a4, s3
	add	a3, a3, s5
	or	a5, a5, a0
	slli	a6, a6, 1
	slli	a5, a5, 4
	or	a5, a5, a6
	sltiu	a6, a4, 64
	slli	t0, t0, 3
	add	a5, s2, a5
	lh	a5, 0(a5)
	or	a7, t0, a7
	slli	a7, a7, 1
	add	a7, s11, a7
	sh	a5, 0(a7)
	vx_pred	a6, a2
	bnez	a6, .LBB0_26
	j	.LBB0_23
.LBB0_27:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a1, 168(sp)                     # 4-byte Folded Spill
	andi	a2, a2, 1
	slli	a0, s0, 5
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	sw	a2, 164(sp)                     # 4-byte Folded Spill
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
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a1
	mv	a0, s10
.Lpcrel_hi0:
	auipc	s10, %pcrel_hi(.LCPI0_0)
	sw	s8, 156(sp)                     # 4-byte Folded Spill
	beqz	a1, .LBB0_49
# %bb.28:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a2, 128(sp)                     # 4-byte Folded Spill
	addi	a7, s8, 1
	addi	a0, s8, 2
	addi	a1, s8, 3
	addi	a2, s8, 4
	addi	a3, s8, 5
	addi	a4, s8, 6
	addi	a5, s8, 7
	csrr	a6, tmask
	sltiu	a7, a7, 17
	lw	t0, 52(sp)                      # 4-byte Folded Reload
	lw	t1, 44(sp)                      # 4-byte Folded Reload
	mv	t2, s1
	lw	t6, 136(sp)                     # 4-byte Folded Reload
	j	.LBB0_30
.LBB0_29:                               # %join_stub212
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa5, fa5, fa4
	vx_join	t3
	fmax.s	fa5, fa5, fa3
	add	t2, t2, s3
	add	t0, t0, t6
	fsw	fa5, 0(t1)
	add	t1, t1, s5
	sltiu	t3, t2, 16
	xori	t3, t3, 1
	vx_pred_n	t3, a6
	bnez	t3, .LBB0_46
.LBB0_30:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	t4, s8, 17
	lw	t3, 180(sp)                     # 4-byte Folded Reload
	add	t3, t3, t2
	slt	t5, t3, s8
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa5, fs1
	beqz	t5, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa5, -28(t0)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(s10)
	fmul.s	fa5, fa5, fa4
.LBB0_32:                               # %join_stub219
                                        #   in Loop: Header=BB0_30 Depth=2
	vx_join	t4
	slt	t4, s8, t3
	and	t5, a7, t4
	vx_split_n	t4, t5
	fmv.s	fa3, fs1
	beqz	t5, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa4, -24(t0)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(s10)
	fmul.s	fa3, fa4, fa3
.LBB0_34:                               # %join_stub218
                                        #   in Loop: Header=BB0_30 Depth=2
	vx_join	t4
	sltiu	t4, a0, 17
	slt	t5, t3, a0
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa4, fs1
	beqz	t5, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa4, -20(t0)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s10)
	fmul.s	fa4, fa4, fa2
.LBB0_36:                               # %join_stub217
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa3, fa5, fa3
	vx_join	t4
	sltiu	t4, a1, 17
	slt	t5, t3, a1
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa5, fs1
	beqz	t5, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa5, -16(t0)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s10)
	fmul.s	fa5, fa5, fa2
.LBB0_38:                               # %join_stub216
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	t4
	sltiu	t4, a2, 17
	slt	t5, t3, a2
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa4, fs1
	beqz	t5, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa4, -12(t0)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s10)
	fmul.s	fa4, fa4, fa2
.LBB0_40:                               # %join_stub215
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa3, fa3, fa5
	vx_join	t4
	sltiu	t4, a3, 17
	slt	t5, t3, a3
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa5, fs1
	beqz	t5, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa5, -8(t0)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s10)
	fmul.s	fa5, fa5, fa2
.LBB0_42:                               # %join_stub214
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	t4
	sltiu	t4, a4, 17
	slt	t5, t3, a4
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa4, fs1
	beqz	t5, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa4, -4(t0)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s10)
	fmul.s	fa4, fa4, fa2
.LBB0_44:                               # %join_stub213
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa5, fa3, fa5
	vx_join	t4
	sltiu	t4, a5, 17
	slt	t3, t3, a5
	xori	t3, t3, 1
	and	t4, t4, t3
	vx_split_n	t3, t4
	fmv.s	fa3, fs1
	beqz	t4, .LBB0_29
# %bb.45:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa3, 0(t0)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s10)
	fmul.s	fa3, fa3, fa2
	j	.LBB0_29
.LBB0_46:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s7, a0
	#NO_APP
	csrr	s6, tmask
	lw	s7, 124(sp)                     # 4-byte Folded Reload
	lw	s8, 40(sp)                      # 4-byte Folded Reload
.LBB0_47:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(s7)
	flw	fa4, -64(s8)
	fmax.s	fa4, fa5, fa4
	fsub.s	fa0, fa5, fa4
	call	expf
	fsw	fa0, 0(s8)
	add	s1, s1, s3
	add	s8, s8, s5
	add	s7, s7, s5
	sltiu	a0, s1, 16
	vx_pred	a0, s6
	bnez	a0, .LBB0_47
# %bb.48:                               # %.loopexit22.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s1, 152(sp)                     # 4-byte Folded Reload
	lw	s7, 172(sp)                     # 4-byte Folded Reload
	lw	s8, 156(sp)                     # 4-byte Folded Reload
	lw	a6, 136(sp)                     # 4-byte Folded Reload
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	j	.LBB0_50
.LBB0_49:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, a0
	#NO_APP
	lw	a6, 136(sp)                     # 4-byte Folded Reload
.LBB0_50:                               # %join_stub220
                                        #   in Loop: Header=BB0_14 Depth=1
	slli	a0, s0, 3
	sw	a0, 128(sp)                     # 4-byte Folded Spill
	vx_join	a2
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s7, a0
	#NO_APP
	sltiu	a7, s1, 128
	vx_split_n	a0, a7
	beqz	a7, .LBB0_56
# %bb.51:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	sw	a7, 92(sp)                      # 4-byte Folded Spill
	csrr	s8, tmask
	lw	s6, 104(sp)                     # 4-byte Folded Reload
	mv	s7, s1
	j	.LBB0_53
.LBB0_52:                               # %join_stub210
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a1
	slli	a0, a0, 2
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	add	a1, a1, a0
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	flw	fa4, 0(a1)
	flw	fa3, 0(a0)
	fmax.s	fa4, fa4, fa3
	fsub.s	fa0, fa5, fa4
	call	expf
	fsw	fa0, 0(s6)
	add	s7, s7, s3
	add	s6, s6, s5
	sltiu	a0, s7, 128
	xori	a0, a0, 1
	vx_pred_n	a0, s8
	bnez	a0, .LBB0_55
.LBB0_53:                               # %.preheader20
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a1, s7, 7
	srli	a0, s7, 3
	lw	a2, 156(sp)                     # 4-byte Folded Reload
	or	a1, a1, a2
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	or	a2, a0, a2
	slt	a2, a2, a1
	not	a2, a2
	sltiu	a1, a1, 17
	and	a2, a2, a1
	vx_split_n	a1, a2
	fmv.s	fa5, fs1
	beqz	a2, .LBB0_52
# %bb.54:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa5, -768(s6)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(s10)
	fmul.s	fa5, fa5, fa4
	j	.LBB0_52
.LBB0_55:                               # %.loopexit21.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s7, 172(sp)                     # 4-byte Folded Reload
	lw	s8, 156(sp)                     # 4-byte Folded Reload
	lw	a6, 136(sp)                     # 4-byte Folded Reload
	lw	a7, 92(sp)                      # 4-byte Folded Reload
	lw	a0, 88(sp)                      # 4-byte Folded Reload
.LBB0_56:                               # %join_stub211
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	lw	s10, 160(sp)                    # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_59
# %bb.57:                               # %.preheader18.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	mv	a4, s1
.LBB0_58:                               # %.preheader18
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -28(a2)
	flw	fa4, -24(a2)
	flw	fa3, -20(a2)
	flw	fa2, -16(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	flw	fa4, -12(a2)
	flw	fa3, -8(a2)
	flw	fa2, -4(a2)
	flw	fa1, 0(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	add	a4, a4, s3
	add	a2, a2, a6
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_58
.LBB0_59:                               # %join_stub209
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a0, a1
	#NO_APP
	#APP
	csrr	a0, 3288
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 7
	slli	a2, a1, 4
	add	a1, a1, s8
	add	a1, a2, a1
	mv	t6, s2
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_61:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, s10
	#NO_APP
	vx_split_n	a0, a7
	beqz	a7, .LBB0_65
# %bb.62:                               # %.preheader16.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	csrr	s7, tmask
	lw	s8, 104(sp)                     # 4-byte Folded Reload
	lw	s10, 28(sp)                     # 4-byte Folded Reload
	lw	s6, 120(sp)                     # 4-byte Folded Reload
.LBB0_63:                               # %.preheader16
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s8)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s1, s1, s3
	add	s8, s8, s5
	sh	a0, 0(s10)
	add	s10, s10, s6
	sltiu	a0, s1, 128
	vx_pred	a0, s7
	bnez	a0, .LBB0_63
# %bb.64:                               # %.loopexit17.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s10, 160(sp)                    # 4-byte Folded Reload
	lw	s7, 172(sp)                     # 4-byte Folded Reload
	lw	a0, 92(sp)                      # 4-byte Folded Reload
.LBB0_65:                               # %join_stub208
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	li	a1, 0
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	add	a2, s0, a2
	lw	t0, 56(sp)                      # 4-byte Folded Reload
	add	a0, t0, s9
	lw	a5, 128(sp)                     # 4-byte Folded Reload
	slli	a3, a5, 1
	or	a4, a5, s4
	add	s4, a5, s4
	slli	s0, s0, 9
	add	a0, a0, a3
	slli	a4, a4, 1
	slli	a3, s4, 1
	lw	t2, 72(sp)                      # 4-byte Folded Reload
	add	s0, t2, s0
	slli	a5, a2, 9
	slli	a6, a2, 2
	addi	a7, a2, 2
	add	a2, t0, a4
	add	a3, a3, t0
	lw	a4, 132(sp)                     # 4-byte Folded Reload
	add	a4, s0, a4
	add	a5, t2, a5
	lw	t3, 64(sp)                      # 4-byte Folded Reload
	add	a6, t3, a6
	slli	t0, a7, 9
	slli	t1, a7, 2
	add	a7, t2, t0
	add	t0, t3, t1
	addi	t1, a5, 8
	addi	t2, a5, 16
	addi	t3, a5, 24
	addi	t4, a7, 8
	addi	t5, a7, 16
	addi	t6, a7, 24
	j	.LBB0_67
.LBB0_66:                               # %join_stub207
                                        #   in Loop: Header=BB0_67 Depth=2
	fmul.s	ft0, fa3, fa5
	fmul.s	ft1, fa2, fa4
	fmul.s	ft2, fa5, fa1
	fmul.s	ft3, fa4, fa0
	fmul.s	ft4, fa5, ft4
	fmul.s	ft5, fa4, ft5
	fmul.s	ft6, fa5, ft6
	fmul.s	ft7, fa4, ft7
	vx_join	a1
	lw	s7, 172(sp)                     # 4-byte Folded Reload
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	flw	fs8, 0(a0)
	flw	fs9, 8(a2)
	flw	fs10, 32(a3)
	flw	fs11, 40(a3)
	lw	s1, 188(sp)                     # 4-byte Folded Reload
	or	s1, s0, s1
	slli	s1, s1, 2
	add	s1, a4, s1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	fsw	ft0, 0(s1)
	fsw	ft2, 8(s1)
	fsw	ft4, 16(s1)
	fsw	ft6, 24(s1)
	fsw	ft1, 1024(s1)
	fsw	ft3, 1032(s1)
	fsw	ft5, 1040(s1)
	fsw	ft7, 1048(s1)
	addi	a1, s0, 8
	li	s1, 120
	bgeu	s0, s1, .LBB0_71
.LBB0_67:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_69 Depth 3
	mv	s0, a1
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	or	a1, s0, a1
	flw	fa5, 0(a6)
	flw	fa4, 0(t0)
	slli	a1, a1, 2
	add	s1, a5, a1
	add	s4, a7, a1
	add	s6, t1, a1
	add	s7, t4, a1
	add	s8, t2, a1
	add	s9, t5, a1
	flw	fa3, 0(s1)
	flw	fa2, 0(s4)
	flw	fa1, 0(s6)
	flw	fa0, 0(s7)
	add	s1, t3, a1
	add	a1, t6, a1
	flw	ft4, 0(s8)
	flw	ft5, 0(s9)
	flw	ft6, 0(s1)
	flw	ft7, 0(a1)
	lw	s1, 184(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, s1
	beqz	s1, .LBB0_66
# %bb.68:                               #   in Loop: Header=BB0_67 Depth=2
	slli	s4, s0, 1
	add	s4, s2, s4
	csrr	s6, tmask
	lw	s7, 176(sp)                     # 4-byte Folded Reload
	lw	s8, 152(sp)                     # 4-byte Folded Reload
.LBB0_69:                               #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_67 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	s1, s8, 3
	andi	s9, s8, 7
	slli	s10, s9, 1
	slli	ra, s1, 8
	or	s10, ra, s10
	andi	ra, s1, 4
	srli	s9, s9, 1
	or	s9, ra, s9
	andi	ra, s7, 4
	add	s8, s8, s3
	add	s7, s7, s5
	andi	s1, s1, 3
	or	s1, ra, s1
	sltiu	ra, s8, 64
	add	s10, s4, s10
	slli	s9, s9, 3
	lh	s10, 0(s10)
	or	s1, s9, s1
	slli	s1, s1, 1
	add	s1, s11, s1
	sh	s10, 0(s1)
	vx_pred	ra, s6
	bnez	ra, .LBB0_69
# %bb.70:                               # %.loopexit10.loopexit
                                        #   in Loop: Header=BB0_67 Depth=2
	lw	s10, 160(sp)                    # 4-byte Folded Reload
	j	.LBB0_66
.LBB0_71:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a0, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a6, a0
	beqz	a0, .LBB0_76
# %bb.72:                               # %.preheader15.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	lw	a3, 100(sp)                     # 4-byte Folded Reload
	lw	s1, 152(sp)                     # 4-byte Folded Reload
	mv	a4, s1
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	lw	s6, 80(sp)                      # 4-byte Folded Reload
	lw	s8, 156(sp)                     # 4-byte Folded Reload
	lw	s0, 120(sp)                     # 4-byte Folded Reload
.LBB0_73:                               # %.preheader15
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, -960(a3)
	add	a4, a4, s3
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_73
# %bb.74:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	csrr	a1, tmask
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	mv	a4, s1
.LBB0_75:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -960(a3)
	flw	fa4, 0(a2)
	flw	fa3, -384(a3)
	add	a4, a4, s3
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_75
	j	.LBB0_77
.LBB0_76:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	lw	s1, 152(sp)                     # 4-byte Folded Reload
	lw	s6, 80(sp)                      # 4-byte Folded Reload
	lw	s8, 156(sp)                     # 4-byte Folded Reload
	lw	s0, 120(sp)                     # 4-byte Folded Reload
.LBB0_77:                               # %join_stub206
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a6
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a6, a1
	beqz	a1, .LBB0_12
# %bb.78:                               # %.preheader13.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	lw	a3, 124(sp)                     # 4-byte Folded Reload
	mv	a4, s1
.LBB0_79:                               # %.preheader13
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s3
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_79
# %bb.80:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	csrr	a1, tmask
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	lw	a3, 108(sp)                     # 4-byte Folded Reload
	mv	a4, s1
.LBB0_81:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s3
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_81
	j	.LBB0_13
.LBB0_82:
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	vx_split_n	t3, a1
	beqz	a1, .LBB0_87
# %bb.83:
	#APP
	csrr	a3, 3288
	#NO_APP
	slli	a1, s1, 2
	lui	a2, 1
	add	a4, a1, s6
	csrr	a1, tmask
	add	a2, a4, a2
	slli	a3, a3, 7
	li	a4, 2047
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	j	.LBB0_85
.LBB0_84:                               # %join_stub
                                        #   in Loop: Header=BB0_85 Depth=1
	vx_join	a5
	add	s1, s1, s3
	add	a2, a2, s5
	sltu	a5, a4, s1
	vx_pred_n	a5, a1
	bnez	a5, .LBB0_87
.LBB0_85:                               # =>This Inner Loop Header: Depth=1
	srli	t0, s1, 7
	andi	a5, s1, 127
	lw	a6, 180(sp)                     # 4-byte Folded Reload
	or	a6, t0, a6
	or	a7, a5, a3
	slti	a5, a6, 17
	slti	t1, a7, 128
	and	t1, a5, t1
	vx_split_n	a5, t1
	beqz	t1, .LBB0_84
# %bb.86:                               #   in Loop: Header=BB0_85 Depth=1
	flw	fa5, 0(a2)
	slli	t0, t0, 2
	lw	t1, 24(a0)
	add	t0, t4, t0
	flw	fa4, 0(t0)
	#APP
	csrr	t0, 3287
	#NO_APP
	slli	a7, a7, 2
	fdiv.s	fa5, fa5, fa4
	slli	t2, t0, 4
	add	a6, t0, a6
	add	a6, t2, a6
	slli	a6, a6, 9
	add	a7, t1, a7
	add	a6, a7, a6
	fsw	fa5, 0(a6)
	j	.LBB0_84
.LBB0_87:                               # %join_stub204
	vx_join	t3
	lw	ra, 412(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 416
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
