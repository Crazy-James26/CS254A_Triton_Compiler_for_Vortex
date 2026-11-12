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
	addi	sp, sp, -464
	sw	ra, 460(sp)                     # 4-byte Folded Spill
	mv	s7, a0
	sw	a0, 224(sp)
	#APP
	csrr	s10, 3283
	#NO_APP
	#APP
	csrr	s11, 3289
	#NO_APP
	#APP
	csrr	s8, 3295
	#NO_APP
	#APP
	csrr	s9, 3282
	#NO_APP
	#APP
	csrr	t1, 3280
	#NO_APP
	#APP
	csrr	a0, 3281
	#NO_APP
	addi	t0, t1, 256
	slli	a1, t0, 4
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	bnez	a0, .LBB0_2
# %bb.1:
	lui	a2, 524288
	addi	a2, a2, 1
	#APP
	.insn r 11, 6, 0, a2, t0, a2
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
	mv	t6, s8
	#APP
	.insn r4 43, 0, 0, t6, a1, a0, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, t0, s9
	#NO_APP
	lui	a2, 1
	sltiu	a3, s10, 512
	vx_split_n	a0, a3
	slli	s4, s11, 2
	sw	a3, 156(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_5
# %bb.3:                                # %.preheader33.preheader
	slli	a3, s10, 2
	add	a4, s8, a2
	add	a3, a3, a4
	csrr	a4, tmask
	mv	a5, s10
.LBB0_4:                                # %.preheader33
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s11
	add	a3, a3, s4
	sltiu	a6, a5, 512
	vx_pred	a6, a4
	bnez	a6, .LBB0_4
.LBB0_5:                                # %join_stub256
	add	a2, s8, a2
	sw	a2, 72(sp)                      # 4-byte Folded Spill
	slli	a2, s10, 2
	sw	a2, 212(sp)                     # 4-byte Folded Spill
	vx_join	a0
	li	a0, 3
	#APP
	.insn r 11, 4, 0, zero, t1, s9
	#NO_APP
	slli	a0, a0, 11
	sltiu	a3, s10, 16
	vx_split_n	a2, a3
	sw	a3, 164(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_8
# %bb.6:                                # %.preheader31.preheader
	slli	a4, s10, 2
	csrr	a3, tmask
	add	a4, a4, a0
	add	a4, s8, a4
	lui	a5, 1046528
	mv	a6, s10
.LBB0_7:                                # %.preheader31
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s11
	add	a4, a4, s4
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
.LBB0_8:                                # %join_stub255
	add	a3, s8, a0
	sw	a3, 172(sp)                     # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, t1, s9
	#NO_APP
	lui	a2, 2
	addi	a3, a2, -1984
	lw	a4, 164(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a4
	beqz	a4, .LBB0_11
# %bb.9:                                # %.preheader29.preheader
	slli	a4, s10, 2
	add	a4, a0, a4
	add	a4, a4, s8
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, s10
.LBB0_10:                               # %.preheader29
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s11
	add	a4, a4, s4
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub254
	sw	t0, 128(sp)                     # 4-byte Folded Spill
	add	a3, s8, a3
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	vx_join	a2
	li	ra, 0
	#APP
	.insn r 11, 4, 0, zero, t1, s9
	#NO_APP
	lui	a2, 2
	slli	a3, s10, 3
	srli	a4, s10, 2
	addi	a1, a1, 1
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	lui	a5, 3
	andi	a1, s10, -4
	sw	a1, 68(sp)                      # 4-byte Folded Spill
	slli	a6, s10, 5
	slli	a7, s10, 1
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	add	s6, a1, s8
	lui	a1, 4
	fmv.w.x	fs0, zero
	#APP
	csrr	t4, 3286
	#NO_APP
	addi	s1, a2, -1920
	andi	a3, a3, -32
	addi	s2, a2, 640
	slli	a4, a4, 9
	sw	a4, 84(sp)                      # 4-byte Folded Spill
	addi	t3, a2, 128
	addi	t5, a2, 768
	addi	t6, a2, 832
	addi	s0, a2, 1472
	addi	s3, a5, -1856
	addi	s5, a5, 192
	sw	t1, 208(sp)                     # 4-byte Folded Spill
	addi	t2, a2, 1984
	andi	t0, a6, -128
	sw	t0, 188(sp)                     # 4-byte Folded Spill
	add	a7, a7, s8
	addi	a2, a2, 156
	add	a6, a6, s8
	add	a4, a0, s6
	addi	a5, a5, 320
	addi	t0, a1, -1728
	lui	a1, 1
	add	a1, s6, a1
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	lui	a1, 1046528
	fmv.w.x	fs1, a1
	lui	a1, 524288
	addi	a1, a1, 1
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	add	s1, s8, s1
	slli	t1, a3, 2
	add	s2, s8, s2
	add	t5, s8, t5
	sw	t5, 168(sp)                     # 4-byte Folded Spill
	add	t6, s8, t6
	sw	t6, 64(sp)                      # 4-byte Folded Spill
	add	s0, s8, s0
	sw	s0, 176(sp)                     # 4-byte Folded Spill
	slli	a3, a3, 1
	add	a1, s8, s3
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	add	s0, s8, s5
	add	a0, a0, a7
	add	a6, a6, a2
	add	a7, a7, a2
	add	a2, s6, a2
	add	a5, s6, a5
	sw	a5, 124(sp)                     # 4-byte Folded Spill
	add	s3, s6, s3
	sw	s3, 40(sp)                      # 4-byte Folded Spill
	add	t0, s6, t0
	add	t1, s8, t1
	sw	s8, 88(sp)                      # 4-byte Folded Spill
	add	a3, s8, a3
	lw	s8, 208(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 128
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 612
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	add	t1, t1, t3
	sw	t1, 56(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 676
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	add	a3, a3, t2
	sw	a3, 52(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 740
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1252
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	addi	a0, a7, 1828
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	slli	t4, t4, 4
	slli	t1, s11, 1
	slli	t6, s11, 5
	li	t5, 120
	sw	a4, 140(sp)                     # 4-byte Folded Spill
	addi	a0, a4, 64
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	sw	a6, 44(sp)                      # 4-byte Folded Spill
	addi	a0, a6, 768
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	sw	t0, 120(sp)                     # 4-byte Folded Spill
	addi	a0, t0, 64
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	sw	t4, 216(sp)                     # 4-byte Folded Spill
	addi	t4, t4, 16
	sw	t4, 132(sp)                     # 4-byte Folded Spill
	sw	s10, 180(sp)                    # 4-byte Folded Spill
	sw	s9, 204(sp)                     # 4-byte Folded Spill
	sw	t6, 160(sp)                     # 4-byte Folded Spill
	sw	s7, 80(sp)                      # 4-byte Folded Spill
	sw	t1, 136(sp)                     # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
.LBB0_13:                               # %join_stub233
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	addi	ra, ra, 8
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
                                        #     Child Loop BB0_72 Depth 2
                                        #     Child Loop BB0_75 Depth 2
                                        #     Child Loop BB0_77 Depth 2
                                        #     Child Loop BB0_81 Depth 2
                                        #     Child Loop BB0_84 Depth 2
                                        #     Child Loop BB0_86 Depth 2
	li	a0, 17
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 132(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	lw	t2, 88(sp)                      # 4-byte Folded Reload
	lw	t3, 84(sp)                      # 4-byte Folded Reload
	bge	ra, a0, .LBB0_87
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	sltiu	a1, s10, 1024
	vx_split_n	a0, a1
	beqz	a1, .LBB0_22
# %bb.18:                               # %.preheader27.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	mv	a3, s10
	j	.LBB0_20
.LBB0_19:                               # %join_stub252
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	a4
	sh	a5, 0(a2)
	add	a3, a3, s11
	add	a2, a2, t1
	sltiu	a4, a3, 1024
	xori	a4, a4, 1
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_22
.LBB0_20:                               # %.preheader27
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a5, 0
	andi	a4, a3, 7
	or	a6, a4, ra
	sltiu	a7, a6, 17
	vx_split_n	a4, a7
	beqz	a7, .LBB0_19
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=2
	lw	a5, 8(s7)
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
.LBB0_22:                               # %join_stub253
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	li	a1, 0
	#APP
	.insn r 11, 4, 0, zero, s8, s9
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
.LBB0_23:                               # %join_stub251
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	#APP
	csrr	a2, tid
	#NO_APP
	or	a1, a0, t3
	slli	a1, a1, 1
	add	a1, t2, a1
	srli	s7, a2, 1
	slli	a3, a2, 1
	andi	s3, a3, 2
	slli	a5, s7, 7
	slli	a3, s7, 8
	add	a3, a1, a3
	or	a4, s3, a5
	slli	a4, a4, 1
	add	a1, a4, a1
	slli	a4, s3, 1
	add	a3, a3, a4
	flw	fs8, 0(a3)
	flw	fs9, 8(a1)
	flw	fs10, 512(a1)
	flw	fs11, 520(a1)
	#APP
	csrr	a3, ng
	#NO_APP
	sub	a1, s2, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	addi	a1, a0, 8
	bgeu	a0, t5, .LBB0_27
.LBB0_24:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_26 Depth 3
	mv	a0, a1
	sltiu	a2, s10, 64
	vx_split_n	a1, a2
	sw	a2, 220(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_23
# %bb.25:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_24 Depth=2
	csrr	a2, tmask
	lw	a3, 212(sp)                     # 4-byte Folded Reload
	mv	a4, s10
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
	add	a4, a4, s11
	add	a3, a3, s4
	or	a5, a5, a0
	slli	a6, a6, 1
	slli	a5, a5, 4
	or	a5, a5, a6
	sltiu	a6, a4, 64
	slli	t0, t0, 3
	add	a5, s1, a5
	lh	a5, 0(a5)
	or	a7, t0, a7
	slli	a7, a7, 1
	add	a7, s2, a7
	sh	a5, 0(a7)
	vx_pred	a6, a2
	bnez	a6, .LBB0_26
	j	.LBB0_23
.LBB0_27:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a4, 192(sp)                     # 4-byte Folded Spill
	sw	a5, 196(sp)                     # 4-byte Folded Spill
	sw	a3, 152(sp)                     # 4-byte Folded Spill
	andi	a2, a2, 1
	slli	a0, s7, 5
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	sw	a2, 200(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 2
	sw	a2, 148(sp)                     # 4-byte Folded Spill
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
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, a0
.Lpcrel_hi0:
	auipc	s6, %pcrel_hi(.LCPI0_0)
	sw	ra, 184(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_49
# %bb.28:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a1, 144(sp)                     # 4-byte Folded Spill
	addi	a7, ra, 1
	addi	a0, ra, 2
	addi	a1, ra, 3
	addi	a2, ra, 4
	addi	a3, ra, 5
	addi	a4, ra, 6
	addi	a5, ra, 7
	csrr	a6, tmask
	sltiu	a7, a7, 17
	lw	t0, 44(sp)                      # 4-byte Folded Reload
	lw	t1, 116(sp)                     # 4-byte Folded Reload
	mv	t2, s10
	j	.LBB0_30
.LBB0_29:                               # %join_stub242
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa5, fa5, fa4
	vx_join	t3
	fmax.s	fa5, fa5, fa3
	add	t2, t2, s11
	add	t0, t0, t6
	fsw	fa5, 0(t1)
	add	t1, t1, s4
	sltiu	t3, t2, 16
	xori	t3, t3, 1
	vx_pred_n	t3, a6
	bnez	t3, .LBB0_46
.LBB0_30:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	t4, ra, 17
	lw	t3, 216(sp)                     # 4-byte Folded Reload
	add	t3, t3, t2
	slt	t5, t3, ra
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa5, fs1
	beqz	t5, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa5, -28(t0)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(s6)
	fmul.s	fa5, fa5, fa4
.LBB0_32:                               # %join_stub249
                                        #   in Loop: Header=BB0_30 Depth=2
	vx_join	t4
	slt	t4, ra, t3
	and	t5, a7, t4
	vx_split_n	t4, t5
	fmv.s	fa3, fs1
	beqz	t5, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa4, -24(t0)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(s6)
	fmul.s	fa3, fa4, fa3
.LBB0_34:                               # %join_stub248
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
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s6)
	fmul.s	fa4, fa4, fa2
.LBB0_36:                               # %join_stub247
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
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s6)
	fmul.s	fa5, fa5, fa2
.LBB0_38:                               # %join_stub246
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
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s6)
	fmul.s	fa4, fa4, fa2
.LBB0_40:                               # %join_stub245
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
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s6)
	fmul.s	fa5, fa5, fa2
.LBB0_42:                               # %join_stub244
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
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s6)
	fmul.s	fa4, fa4, fa2
.LBB0_44:                               # %join_stub243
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
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s6)
	fmul.s	fa3, fa3, fa2
	j	.LBB0_29
.LBB0_46:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	csrr	s5, tmask
	lw	s8, 140(sp)                     # 4-byte Folded Reload
	lw	s9, 112(sp)                     # 4-byte Folded Reload
.LBB0_47:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(s8)
	flw	fa4, -64(s9)
	fmax.s	fa4, fa5, fa4
	fsub.s	fa0, fa5, fa4
	call	expf
	fsw	fa0, 0(s9)
	add	s10, s10, s11
	add	s9, s9, s4
	add	s8, s8, s4
	sltiu	a0, s10, 16
	vx_pred	a0, s5
	bnez	a0, .LBB0_47
# %bb.48:                               # %.loopexit26.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s10, 180(sp)                    # 4-byte Folded Reload
	lw	s9, 204(sp)                     # 4-byte Folded Reload
	lw	s8, 208(sp)                     # 4-byte Folded Reload
	lw	t6, 160(sp)                     # 4-byte Folded Reload
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	j	.LBB0_50
.LBB0_49:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
.LBB0_50:                               # %join_stub250
                                        #   in Loop: Header=BB0_14 Depth=1
	slli	a0, s7, 3
	sw	a0, 144(sp)                     # 4-byte Folded Spill
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	sltiu	a7, s10, 128
	vx_split_n	a0, a7
	lw	a6, 184(sp)                     # 4-byte Folded Reload
	beqz	a7, .LBB0_56
# %bb.51:                               # %.preheader24.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	sw	a7, 96(sp)                      # 4-byte Folded Spill
	csrr	s9, tmask
	lw	s5, 108(sp)                     # 4-byte Folded Reload
	mv	s8, s10
	j	.LBB0_53
.LBB0_52:                               # %join_stub240
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a1
	slli	a0, a0, 2
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	add	a1, a1, a0
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	flw	fa4, 0(a1)
	flw	fa3, 0(a0)
	fmax.s	fa4, fa4, fa3
	fsub.s	fa0, fa5, fa4
	call	expf
	fsw	fa0, 0(s5)
	add	s8, s8, s11
	add	s5, s5, s4
	sltiu	a0, s8, 128
	xori	a0, a0, 1
	vx_pred_n	a0, s9
	lw	a6, 184(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_55
.LBB0_53:                               # %.preheader24
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a1, s8, 7
	srli	a0, s8, 3
	or	a1, a1, a6
	lw	a2, 216(sp)                     # 4-byte Folded Reload
	or	a2, a0, a2
	slt	a2, a2, a1
	not	a2, a2
	sltiu	a1, a1, 17
	and	a2, a2, a1
	vx_split_n	a1, a2
	fmv.s	fa5, fs1
	beqz	a2, .LBB0_52
# %bb.54:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa5, -768(s5)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(s6)
	fmul.s	fa5, fa5, fa4
	j	.LBB0_52
.LBB0_55:                               # %.loopexit25.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s9, 204(sp)                     # 4-byte Folded Reload
	lw	s8, 208(sp)                     # 4-byte Folded Reload
	lw	t6, 160(sp)                     # 4-byte Folded Reload
	lw	a7, 96(sp)                      # 4-byte Folded Reload
	lw	a0, 92(sp)                      # 4-byte Folded Reload
.LBB0_56:                               # %join_stub241
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_59
# %bb.57:                               # %.preheader22.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	lw	a3, 32(sp)                      # 4-byte Folded Reload
	mv	a4, s10
.LBB0_58:                               # %.preheader22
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
	add	a4, a4, s11
	add	a2, a2, t6
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_58
.LBB0_59:                               # %join_stub239
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 128(sp)                     # 4-byte Folded Reload
	lw	a1, 16(sp)                      # 4-byte Folded Reload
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
	add	a1, a1, a6
	add	a1, a2, a1
	lw	t6, 176(sp)                     # 4-byte Folded Reload
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_61:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 128(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, s9
	#NO_APP
	vx_split_n	a0, a7
	beqz	a7, .LBB0_65
# %bb.62:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	csrr	s6, tmask
	lw	s8, 108(sp)                     # 4-byte Folded Reload
	lw	s9, 28(sp)                      # 4-byte Folded Reload
	lw	s5, 136(sp)                     # 4-byte Folded Reload
.LBB0_63:                               # %.preheader20
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s8)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s10, s10, s11
	add	s8, s8, s4
	sh	a0, 0(s9)
	add	s9, s9, s5
	sltiu	a0, s10, 128
	vx_pred	a0, s6
	bnez	a0, .LBB0_63
# %bb.64:                               # %.loopexit21.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s9, 204(sp)                     # 4-byte Folded Reload
	lw	s8, 208(sp)                     # 4-byte Folded Reload
	lw	a0, 96(sp)                      # 4-byte Folded Reload
.LBB0_65:                               # %join_stub238
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	li	s5, 0
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	add	s7, s7, a0
	lw	a7, 52(sp)                      # 4-byte Folded Reload
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	add	a0, a7, a0
	lw	a3, 144(sp)                     # 4-byte Folded Reload
	slli	a1, a3, 1
	or	a2, a3, s3
	add	s3, a3, s3
	lw	a3, 60(sp)                      # 4-byte Folded Reload
	lw	a4, 196(sp)                     # 4-byte Folded Reload
	add	a3, a3, a4
	add	a0, a0, a1
	sw	a0, 196(sp)                     # 4-byte Folded Spill
	slli	a1, a2, 1
	slli	a4, s3, 1
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	add	a0, a3, a0
	sw	a0, 192(sp)                     # 4-byte Folded Spill
	slli	a5, s7, 7
	slli	a6, s7, 2
	addi	s7, s7, 2
	add	a3, a7, a1
	add	a4, a4, a7
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	add	a5, a0, a5
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	add	a6, a1, a6
	slli	a7, s7, 7
	slli	t0, s7, 2
	add	a7, a0, a7
	add	t0, a1, t0
	addi	t1, a5, 8
	addi	t2, a5, 16
	addi	t3, a5, 24
	addi	t4, a7, 8
	addi	t5, a7, 16
	addi	t6, a7, 24
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	sub	a1, s0, a0
	j	.LBB0_67
.LBB0_66:                               # %join_stub237
                                        #   in Loop: Header=BB0_67 Depth=2
	fmul.s	ft0, fa3, fa5
	fmul.s	ft1, fa2, fa4
	fmul.s	ft2, fa5, fa1
	fmul.s	ft3, fa4, fa0
	fmul.s	ft4, fa5, ft4
	fmul.s	ft5, fa4, ft5
	fmul.s	ft6, fa5, ft6
	fmul.s	ft7, fa4, ft7
	vx_join	s6
	lw	s9, 204(sp)                     # 4-byte Folded Reload
	lw	s8, 208(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	flw	fs9, 8(a3)
	flw	fs10, 32(a4)
	flw	fs11, 40(a4)
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	or	s5, s3, a0
	slli	s5, s5, 2
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	add	s5, a0, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	fsw	ft0, 0(s5)
	fsw	ft2, 8(s5)
	fsw	ft4, 16(s5)
	fsw	ft6, 24(s5)
	fsw	ft1, 256(s5)
	fsw	ft3, 264(s5)
	fsw	ft5, 272(s5)
	fsw	ft7, 280(s5)
	addi	s5, s3, 8
	li	a0, 24
	bgeu	s3, a0, .LBB0_70
.LBB0_67:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_69 Depth 3
	mv	s3, s5
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	or	s5, s5, a0
	flw	fa5, 0(a6)
	flw	fa4, 0(t0)
	slli	s5, s5, 2
	add	s6, a5, s5
	add	s7, a7, s5
	add	s8, t1, s5
	add	s9, t4, s5
	add	s10, t2, s5
	add	ra, t5, s5
	flw	fa3, 0(s6)
	flw	fa2, 0(s7)
	flw	fa1, 0(s8)
	flw	fa0, 0(s9)
	add	s6, t3, s5
	add	s5, t6, s5
	flw	ft4, 0(s10)
	flw	ft5, 0(ra)
	flw	ft6, 0(s6)
	flw	ft7, 0(s5)
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	vx_split_n	s6, a0
	beqz	a0, .LBB0_66
# %bb.68:                               #   in Loop: Header=BB0_67 Depth=2
	slli	s5, s3, 1
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	add	s5, a0, s5
	csrr	s7, tmask
	lw	s8, 212(sp)                     # 4-byte Folded Reload
	lw	s9, 180(sp)                     # 4-byte Folded Reload
.LBB0_69:                               #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_67 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	a2, s9, 3
	andi	ra, s9, 7
	slli	a0, ra, 1
	slli	s10, a2, 6
	or	a0, s10, a0
	andi	s10, a2, 4
	srli	ra, ra, 1
	or	s10, s10, ra
	andi	ra, s8, 4
	add	s9, s9, s11
	add	s8, s8, s4
	andi	a2, a2, 3
	or	a2, ra, a2
	sltiu	ra, s9, 64
	add	a0, s5, a0
	slli	s10, s10, 3
	lh	a0, 0(a0)
	or	a2, s10, a2
	slli	a2, a2, 1
	add	a2, s0, a2
	sh	a0, 0(a2)
	vx_pred	ra, s7
	bnez	ra, .LBB0_69
	j	.LBB0_66
.LBB0_70:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	s7, 80(sp)                      # 4-byte Folded Reload
	lw	s10, 180(sp)                    # 4-byte Folded Reload
	lw	ra, 184(sp)                     # 4-byte Folded Reload
	lw	t1, 136(sp)                     # 4-byte Folded Reload
	lw	t6, 160(sp)                     # 4-byte Folded Reload
	li	t5, 120
	beqz	a1, .LBB0_73
# %bb.71:                               # %.preheader18.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	lw	a3, 124(sp)                     # 4-byte Folded Reload
	mv	a4, s10
.LBB0_72:                               # %.preheader18
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s11
	add	a2, a2, s4
	sltiu	a5, a4, 512
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_72
.LBB0_73:                               # %join_stub236
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_78
# %bb.74:                               # %.preheader17.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 140(sp)                     # 4-byte Folded Reload
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	lw	a4, 120(sp)                     # 4-byte Folded Reload
	mv	a5, s10
.LBB0_75:                               # %.preheader17
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s11
	add	a3, a3, s4
	add	a2, a2, s4
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s4
	vx_pred	a6, a1
	bnez	a6, .LBB0_75
# %bb.76:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	csrr	a1, tmask
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	lw	a3, 112(sp)                     # 4-byte Folded Reload
	lw	a4, 100(sp)                     # 4-byte Folded Reload
	mv	a5, s10
.LBB0_77:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a3)
	flw	fa4, 0(a2)
	flw	fa3, 576(a3)
	add	a5, a5, s11
	add	a3, a3, s4
	add	a2, a2, s4
	sltiu	a6, a5, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a4)
	add	a4, a4, s4
	vx_pred	a6, a1
	bnez	a6, .LBB0_77
	j	.LBB0_79
.LBB0_78:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
.LBB0_79:                               # %join_stub235
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_82
# %bb.80:                               # %.preheader14.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	mv	a4, s10
.LBB0_81:                               # %.preheader14
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s11
	add	a2, a2, s4
	sltiu	a5, a4, 512
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_81
.LBB0_82:                               # %join_stub234
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_12
# %bb.83:                               # %.preheader13.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	mv	a4, s10
.LBB0_84:                               # %.preheader13
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s11
	add	a2, a2, s4
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_84
# %bb.85:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s9
	#NO_APP
	csrr	a1, tmask
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	mv	a4, s10
.LBB0_86:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s11
	add	a2, a2, s4
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_86
	j	.LBB0_13
.LBB0_87:
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_92
# %bb.88:
	#APP
	csrr	a2, 3288
	#NO_APP
	slli	a1, s10, 2
	add	a1, a1, t2
	lui	a3, 1
	add	a1, a1, a3
	slli	a2, a2, 5
	csrr	a3, tmask
	lw	t2, 12(sp)                      # 4-byte Folded Reload
	j	.LBB0_90
.LBB0_89:                               # %join_stub
                                        #   in Loop: Header=BB0_90 Depth=1
	vx_join	a4
	add	s10, s10, s11
	add	a1, a1, s4
	sltiu	a4, s10, 512
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_92
.LBB0_90:                               # =>This Inner Loop Header: Depth=1
	srli	a7, s10, 5
	andi	a4, s10, 31
	lw	a5, 216(sp)                     # 4-byte Folded Reload
	or	a5, a7, a5
	or	a6, a4, a2
	slti	a4, a5, 17
	slti	t0, a6, 128
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_89
# %bb.91:                               #   in Loop: Header=BB0_90 Depth=1
	flw	fa5, 0(a1)
	slli	a7, a7, 2
	lw	t0, 24(s7)
	add	a7, t2, a7
	flw	fa4, 0(a7)
	#APP
	csrr	a7, 3287
	#NO_APP
	slli	a6, a6, 2
	fdiv.s	fa5, fa5, fa4
	slli	t1, a7, 4
	add	a5, a7, a5
	add	a5, t1, a5
	slli	a5, a5, 9
	add	a6, t0, a6
	add	a5, a6, a5
	fsw	fa5, 0(a5)
	j	.LBB0_89
.LBB0_92:                               # %join_stub232
	vx_join	a0
	lw	ra, 460(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 464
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
