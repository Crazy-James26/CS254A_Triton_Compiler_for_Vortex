	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0                          # -- Begin function attention
.LCPI0_0:
	.word	0x3db504f3                      # float 0.0883883461
.LCPI0_1:
	.word	0x42b17218                      # float 88.7228394
.LCPI0_2:
	.word	0xc2cff1b5                      # float -103.972084
.LCPI0_3:
	.word	0x3fb8aa3b                      # float 1.44269502
.LCPI0_4:
	.word	0xbf317200                      # float -0.693145751
.LCPI0_5:
	.word	0xb5bfbe8e                      # float -1.42860677E-6
.LCPI0_6:
	.word	0x39500d01                      # float 1.98412701E-4
.LCPI0_7:
	.word	0x37d00d01                      # float 2.48015876E-5
.LCPI0_8:
	.word	0x3ab60b61                      # float 0.00138888892
.LCPI0_9:
	.word	0x3c088889                      # float 0.00833333377
.LCPI0_10:
	.word	0x3d2aaaab                      # float 0.0416666679
.LCPI0_11:
	.word	0x3e2aaaab                      # float 0.166666672
	.section	.text.attention,"axR",@progbits
	.globl	attention
	.p2align	2
	.type	attention,@function
attention:                              # @attention
# %bb.0:
	addi	sp, sp, -432
	sw	ra, 428(sp)                     # 4-byte Folded Spill
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	sw	a0, 208(sp)
	#APP
	csrr	s8, 3283
	#NO_APP
	#APP
	csrr	s10, 3289
	#NO_APP
	#APP
	csrr	t4, 3295
	#NO_APP
	#APP
	csrr	ra, 3282
	#NO_APP
	#APP
	csrr	s6, 3280
	#NO_APP
	#APP
	csrr	a1, 3281
	#NO_APP
	addi	t0, s6, 256
	slli	a0, t0, 4
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	bnez	a1, .LBB0_2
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
	slli	a3, a3, 10
	add	a2, a3, a2
	mv	t6, t4
	#APP
	.insn r4 43, 0, 0, t6, a0, a1, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, t0, ra
	#NO_APP
	lui	a1, 1
	srli	a2, s8, 11
	seqz	a3, a2
	vx_split_n	a2, a3
	slli	s5, s10, 2
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	beqz	a3, .LBB0_5
# %bb.3:                                # %.preheader31.preheader
	slli	a3, s8, 2
	add	a4, t4, a1
	add	a3, a3, a4
	csrr	a4, tmask
	mv	a5, s8
.LBB0_4:                                # %.preheader31
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s10
	add	a3, a3, s5
	srli	a6, a5, 11
	seqz	a6, a6
	vx_pred	a6, a4
	bnez	a6, .LBB0_4
.LBB0_5:                                # %join_stub238
	add	a1, t4, a1
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	slli	a1, s8, 2
	sw	a1, 188(sp)                     # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lui	a1, 3
	sltiu	a3, s8, 16
	vx_split_n	a2, a3
	sw	a3, 156(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_8
# %bb.6:                                # %.preheader29.preheader
	slli	a4, s8, 2
	csrr	a3, tmask
	add	a4, a4, t4
	add	a4, a4, a1
	lui	a5, 1046528
	mv	a6, s8
.LBB0_7:                                # %.preheader29
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s10
	add	a4, a4, s5
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
.LBB0_8:                                # %join_stub237
	add	s7, t4, a1
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lui	a1, 3
	addi	a1, a1, 64
	lw	a3, 156(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a3
	beqz	a3, .LBB0_11
# %bb.9:                                # %.preheader27.preheader
	slli	a3, s8, 2
	add	a3, a3, a1
	add	a3, t4, a3
	csrr	a4, tmask
	mv	a5, s8
.LBB0_10:                               # %.preheader27
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s10
	add	a3, a3, s5
	sltiu	a6, a5, 16
	vx_pred	a6, a4
	bnez	a6, .LBB0_10
.LBB0_11:                               # %join_stub236
	sw	t0, 76(sp)                      # 4-byte Folded Spill
	add	a3, t4, a1
	sw	a3, 8(sp)                       # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lui	a2, 3
	slli	a4, s8, 3
	lui	a3, 4
	srli	a5, s8, 2
	addi	a0, a0, 1
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	andi	a0, s8, -4
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	slli	a0, s8, 1
	slli	t6, s10, 1
	lw	a6, 188(sp)                     # 4-byte Folded Reload
	add	a6, a6, t4
	slli	a7, s8, 5
	slli	s3, s10, 5
	fmv.w.x	fs0, zero
	lui	s0, 1046528
	lui	s1, 522240
	lui	t0, 524288
	addi	s2, a2, 128
	andi	a4, a4, -32
	addi	s9, a3, -1408
	slli	a5, a5, 9
	sw	a5, 204(sp)                     # 4-byte Folded Spill
	addi	a5, a3, -1920
	addi	t1, a3, -1280
	addi	t2, a3, -1216
	addi	t3, a3, -576
	add	a0, a0, t4
	addi	a3, a3, -1892
	add	a7, a7, t4
	add	a2, a6, a2
	sw	a2, 120(sp)                     # 4-byte Folded Spill
	add	a2, a6, a1
	sw	a2, 104(sp)                     # 4-byte Folded Spill
	fmv.w.x	fs1, s0
	fmv.w.x	fs2, s1
	addi	t0, t0, 1
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	add	s2, t4, s2
	slli	a2, a4, 2
	add	s9, t4, s9
	add	t1, t4, t1
	sw	t1, 160(sp)                     # 4-byte Folded Spill
	add	t2, t4, t2
	sw	t2, 64(sp)                      # 4-byte Folded Spill
	li	t2, 0
	slli	a4, a4, 1
	add	a1, a1, a0
	add	a6, a6, a3
	add	a7, a7, a3
	add	a0, a0, a3
	add	a2, t4, a2
	add	a4, t4, a4
	addi	a1, a1, 64
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 612
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 676
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 740
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	add	a2, a2, a5
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 1252
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1316
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	add	a4, a4, t3
	sw	a4, 56(sp)                      # 4-byte Folded Spill
	addi	a0, a6, 1572
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	addi	a0, a6, 1636
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a7, 48(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 768
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	sw	a0, 4(sp)                       # 4-byte Folded Spill
	slli	a0, a0, 4
	sw	a0, 192(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 16
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	sw	s8, 164(sp)                     # 4-byte Folded Spill
	sw	ra, 168(sp)                     # 4-byte Folded Spill
	sw	s6, 184(sp)                     # 4-byte Folded Spill
	sw	s7, 116(sp)                     # 4-byte Folded Spill
	sw	t4, 84(sp)                      # 4-byte Folded Spill
	sw	t6, 112(sp)                     # 4-byte Folded Spill
	sw	s3, 52(sp)                      # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
.LBB0_13:                               # %join_stub216
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	addi	t2, t2, 8
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_19 Depth 2
                                        #     Child Loop BB0_22 Depth 2
                                        #       Child Loop BB0_24 Depth 3
                                        #     Child Loop BB0_28 Depth 2
                                        #     Child Loop BB0_51 Depth 2
                                        #     Child Loop BB0_70 Depth 2
                                        #     Child Loop BB0_84 Depth 2
                                        #     Child Loop BB0_89 Depth 2
                                        #     Child Loop BB0_93 Depth 2
                                        #       Child Loop BB0_95 Depth 3
                                        #     Child Loop BB0_99 Depth 2
                                        #     Child Loop BB0_101 Depth 2
                                        #     Child Loop BB0_105 Depth 2
                                        #     Child Loop BB0_107 Depth 2
	li	a0, 1024
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 108(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	bge	t2, a0, .LBB0_108
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	sltiu	a1, s8, 1024
	vx_split_n	a0, a1
	beqz	a1, .LBB0_20
# %bb.18:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	csrr	a3, 3287
	#NO_APP
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	lw	a1, 8(a1)
	csrr	a2, tmask
	slli	a3, a3, 10
	or	a3, a3, t2
	lw	a4, 44(sp)                      # 4-byte Folded Reload
	mv	a5, s8
.LBB0_19:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a6, a5, 7
	srli	a7, a5, 2
	or	a6, a6, a3
	andi	a7, a7, -2
	slli	a6, a6, 8
	add	a6, a1, a6
	add	a6, a6, a7
	lh	a6, 0(a6)
	add	a5, a5, s10
	sltiu	a7, a5, 1024
	sh	a6, 0(a4)
	add	a4, a4, t6
	vx_pred	a7, a2
	bnez	a7, .LBB0_19
.LBB0_20:                               # %join_stub235
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	li	a4, 0
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	fmv.s	ft7, fs0
	fmv.s	ft6, fs0
	fmv.s	ft5, fs0
	fmv.s	ft4, fs0
	fmv.s	ft3, fs0
	fmv.s	ft2, fs0
	fmv.s	ft1, fs0
	fmv.s	ft0, fs0
	j	.LBB0_22
.LBB0_21:                               # %join_stub234
                                        #   in Loop: Header=BB0_22 Depth=2
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	#APP
	csrr	a2, tid
	#NO_APP
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	or	a1, a0, a1
	slli	a1, a1, 1
	add	a1, t4, a1
	srli	s1, a2, 1
	slli	a3, a2, 1
	andi	s11, a3, 2
	slli	a3, s1, 8
	slli	s0, s11, 1
	add	a4, a1, a3
	add	a4, a4, s0
	or	a3, a3, s0
	add	a1, a3, a1
	flw	fs8, 0(a4)
	flw	fs9, 8(a1)
	flw	fs10, 512(a1)
	flw	fs11, 520(a1)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, s9, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	addi	a4, a0, 8
	li	a3, 120
	bgeu	a0, a3, .LBB0_25
.LBB0_22:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_24 Depth 3
	mv	a0, a4
	sltiu	a2, s8, 64
	vx_split_n	a1, a2
	sw	a2, 200(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_21
# %bb.23:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_22 Depth=2
	csrr	a2, tmask
	lw	a3, 188(sp)                     # 4-byte Folded Reload
	mv	a4, s8
.LBB0_24:                               # %.preheader
                                        #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_22 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	a5, a4, 3
	andi	a6, a4, 7
	andi	a7, a3, 4
	andi	t0, a5, 4
	srli	t1, a6, 1
	or	t0, t0, t1
	andi	t1, a5, 3
	or	a7, a7, t1
	add	a4, a4, s10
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
	add	a7, s9, a7
	sh	a5, 0(a7)
	vx_pred	a6, a2
	bnez	a6, .LBB0_24
	j	.LBB0_21
.LBB0_25:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a1, 180(sp)                     # 4-byte Folded Spill
	andi	a6, a2, 1
	slli	a3, s1, 5
	sltiu	a0, t2, 1024
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi1:
	auipc	a2, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi2:
	auipc	a4, %pcrel_hi(.LCPI0_3)
	sw	a4, 172(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a4, %pcrel_hi(.LCPI0_4)
	sw	a4, 152(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a4, %pcrel_hi(.LCPI0_5)
	sw	a4, 148(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a4, %pcrel_hi(.LCPI0_6)
	sw	a4, 144(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a4, %pcrel_hi(.LCPI0_7)
	sw	a4, 140(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	a4, %pcrel_hi(.LCPI0_8)
	sw	a4, 136(sp)                     # 4-byte Folded Spill
.Lpcrel_hi8:
	auipc	a4, %pcrel_hi(.LCPI0_9)
	sw	a4, 132(sp)                     # 4-byte Folded Spill
	mv	a4, t2
.Lpcrel_hi9:
	auipc	t2, %pcrel_hi(.LCPI0_10)
	lw	a5, 60(sp)                      # 4-byte Folded Reload
	add	a3, a5, a3
	sw	a6, 176(sp)                     # 4-byte Folded Spill
	slli	a6, a6, 2
	sw	a6, 128(sp)                     # 4-byte Folded Spill
	add	a3, a3, a6
	fsw	ft0, 0(a3)
	fsw	ft2, 8(a3)
	fsw	ft4, 16(a3)
	fsw	ft6, 24(a3)
	fsw	ft1, 64(a3)
	fsw	ft3, 72(a3)
	fsw	ft5, 80(a3)
	fsw	ft7, 88(a3)
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	a3, 156(sp)                     # 4-byte Folded Reload
	vx_split_n	a6, a3
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_11)
	lui	a5, 260096
	fmv.w.x	fa5, a5
	lui	a5, 520192
	fmv.w.x	fa4, a5
.Lpcrel_hi11:
	auipc	t4, %pcrel_hi(.LCPI0_0)
	sw	a4, 196(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_61
# %bb.26:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a6, 124(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 2
	addi	t6, a4, 3
	addi	s4, a4, 4
	addi	ra, a4, 5
	addi	t5, a4, 6
	addi	a4, a4, 7
	csrr	a5, tmask
	lw	a6, 48(sp)                      # 4-byte Folded Reload
	lw	a7, 40(sp)                      # 4-byte Folded Reload
	mv	t1, s8
	j	.LBB0_28
.LBB0_27:                               # %join_stub225
                                        #   in Loop: Header=BB0_28 Depth=2
	fmax.s	fa3, fa3, fa2
	vx_join	t0
	fmax.s	fa3, fa3, fa1
	add	t1, t1, s10
	add	a6, a6, s3
	fsw	fa3, 0(a7)
	add	a7, a7, s5
	sltiu	t0, t1, 16
	xori	t0, t0, 1
	vx_pred_n	t0, a5
	bnez	t0, .LBB0_44
.LBB0_28:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	t0, 192(sp)                     # 4-byte Folded Reload
	add	t0, t0, t1
	lw	s6, 196(sp)                     # 4-byte Folded Reload
	slt	s6, t0, s6
	xori	s6, s6, 1
	and	s7, a0, s6
	vx_split_n	s6, s7
	fmv.s	fa3, fs1
	beqz	s7, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_28 Depth=2
	flw	fa3, -28(a6)
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa3, fa3, fa2
.LBB0_30:                               # %join_stub232
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	s6
	lw	s6, 196(sp)                     # 4-byte Folded Reload
	slt	s6, s6, t0
	and	s7, a0, s6
	vx_split_n	s6, s7
	fmv.s	fa1, fs1
	beqz	s7, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_28 Depth=2
	flw	fa2, -24(a6)
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa1, fa2, fa1
.LBB0_32:                               # %join_stub231
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	s6
	slt	s6, t0, a3
	xori	s6, s6, 1
	and	s7, a0, s6
	vx_split_n	s6, s7
	fmv.s	fa2, fs1
	beqz	s7, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_28 Depth=2
	flw	fa2, -20(a6)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa2, fa2, fa0
.LBB0_34:                               # %join_stub230
                                        #   in Loop: Header=BB0_28 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	s6
	slt	s6, t0, t6
	xori	s6, s6, 1
	and	s7, a0, s6
	vx_split_n	s6, s7
	fmv.s	fa3, fs1
	beqz	s7, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_28 Depth=2
	flw	fa3, -16(a6)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa3, fa3, fa0
.LBB0_36:                               # %join_stub229
                                        #   in Loop: Header=BB0_28 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	s6
	slt	s6, t0, s4
	xori	s6, s6, 1
	and	s7, a0, s6
	vx_split_n	s6, s7
	fmv.s	fa2, fs1
	beqz	s7, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_28 Depth=2
	flw	fa2, -12(a6)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa2, fa2, fa0
.LBB0_38:                               # %join_stub228
                                        #   in Loop: Header=BB0_28 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	s6
	slt	s6, t0, ra
	xori	s6, s6, 1
	and	s7, a0, s6
	vx_split_n	s6, s7
	fmv.s	fa3, fs1
	beqz	s7, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_28 Depth=2
	flw	fa3, -8(a6)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa3, fa3, fa0
.LBB0_40:                               # %join_stub227
                                        #   in Loop: Header=BB0_28 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	s6
	slt	s6, t0, t5
	xori	s6, s6, 1
	and	s7, a0, s6
	vx_split_n	s6, s7
	fmv.s	fa2, fs1
	beqz	s7, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_28 Depth=2
	flw	fa2, -4(a6)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa2, fa2, fa0
.LBB0_42:                               # %join_stub226
                                        #   in Loop: Header=BB0_28 Depth=2
	fmax.s	fa3, fa1, fa3
	vx_join	s6
	slt	t0, t0, a4
	xori	t0, t0, 1
	and	s6, a0, t0
	vx_split_n	t0, s6
	fmv.s	fa1, fs1
	beqz	s6, .LBB0_27
# %bb.43:                               #   in Loop: Header=BB0_28 Depth=2
	flw	fa1, 0(a6)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa1, fa1, fa0
	j	.LBB0_27
.LBB0_44:                               #   in Loop: Header=BB0_14 Depth=1
	lw	ra, 168(sp)                     # 4-byte Folded Reload
	lw	s6, 184(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	csrr	a3, tmask
	lw	a4, 120(sp)                     # 4-byte Folded Reload
	lw	a5, 36(sp)                      # 4-byte Folded Reload
	mv	a6, s8
	lw	s7, 116(sp)                     # 4-byte Folded Reload
	lui	t1, 1046528
	j	.LBB0_51
.LBB0_45:                               #   in Loop: Header=BB0_51 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	t6, 152(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(t6)
	lw	t6, 148(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(t6)
	lw	t6, 144(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(t6)
	lw	t6, 140(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(t6)
	fcvt.w.s	t6, fa1, rtz
	fcvt.s.w	fa1, t6
	fmadd.s	fa3, fa1, fa0, fa3
	lw	s4, 136(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(s4)
	fmadd.s	fa3, fa1, ft0, fa3
	lw	s4, 132(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(s4)
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(t2)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	t5
	slti	t5, t6, 128
	xori	s4, t5, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	t5, s4
	beqz	s4, .LBB0_56
# %bb.46:                               #   in Loop: Header=BB0_51 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_47:                               # %join_stub209
                                        #   in Loop: Header=BB0_51 Depth=2
	vx_join	t5
.LBB0_48:                               # %join_stub210
                                        #   in Loop: Header=BB0_51 Depth=2
	vx_join	t1
.LBB0_49:                               # %join_stub211
                                        #   in Loop: Header=BB0_51 Depth=2
	vx_join	t0
	fmv.s	fa3, fa2
	lui	t1, 1046528
.LBB0_50:                               # %join_stub224
                                        #   in Loop: Header=BB0_51 Depth=2
	vx_join	a7
	fsw	fa3, 0(a5)
	add	a6, a6, s10
	add	a5, a5, s5
	add	a4, a4, s5
	sltiu	a7, a6, 16
	xori	a7, a7, 1
	vx_pred_n	a7, a3
	bnez	a7, .LBB0_60
.LBB0_51:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa3, 0(a4)
	flw	fa2, -64(a5)
	fmax.s	fa2, fa3, fa2
	fsub.s	fa3, fa3, fa2
	feq.s	a7, fa3, fa3
	xori	t0, a7, 1
	vx_split	a7, t0
	bnez	t0, .LBB0_50
# %bb.52:                               #   in Loop: Header=BB0_51 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	t1, fa2, fa3
	vx_split	t0, t1
	fmv.s	fa2, fs2
	bnez	t1, .LBB0_49
# %bb.53:                               #   in Loop: Header=BB0_51 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	t5, fa3, fa2
	vx_split	t1, t5
	fmv.w.x	fa2, zero
	bnez	t5, .LBB0_48
# %bb.54:                               #   in Loop: Header=BB0_51 Depth=2
	lw	t5, 172(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(t5)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	t5, fa0, fa1
	lui	t6, 258048
	fmv.w.x	fa2, t6
	xor	t5, t5, zero
	snez	t6, t5
	vx_split	t5, t6
	fmv.s	fa0, fa2
	bnez	t6, .LBB0_45
# %bb.55:                               #   in Loop: Header=BB0_51 Depth=2
	lui	t6, 782336
	fmv.w.x	fa0, t6
	j	.LBB0_45
.LBB0_56:                               #   in Loop: Header=BB0_51 Depth=2
	slti	s6, t6, -126
	slli	s4, t6, 23
	vx_split_n	t6, s6
	beqz	s6, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_51 Depth=2
	lui	s6, 309248
	add	s4, s4, s6
	fmv.w.x	fa2, s4
	fmul.s	fa3, fa3, fa2
	lui	s4, 210944
	fmv.w.x	fa2, s4
	fmul.s	fa2, fa3, fa2
	lw	s6, 184(sp)                     # 4-byte Folded Reload
	j	.LBB0_59
.LBB0_58:                               #   in Loop: Header=BB0_51 Depth=2
	lui	s6, 260096
	add	s4, s4, s6
	fmv.w.x	fa2, s4
	fmul.s	fa2, fa3, fa2
	lw	s6, 184(sp)                     # 4-byte Folded Reload
.LBB0_59:                               # %join_stub208
                                        #   in Loop: Header=BB0_51 Depth=2
	vx_join	t6
	j	.LBB0_47
.LBB0_60:                               # %.loopexit25.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	a6, 124(sp)                     # 4-byte Folded Reload
	j	.LBB0_62
.LBB0_61:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lui	t1, 1046528
.LBB0_62:                               # %join_stub233
                                        #   in Loop: Header=BB0_14 Depth=1
	slli	a3, s1, 3
	sw	a3, 124(sp)                     # 4-byte Folded Spill
	lui	a3, 782336
	fmv.w.x	fa3, a3
	lui	a3, 258048
	fmv.w.x	fa2, a3
	vx_join	a6
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	sltiu	t5, s8, 128
	vx_split_n	t6, t5
	beqz	t5, .LBB0_82
# %bb.63:                               # %.preheader189
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	ra, tmask
	lw	a3, 100(sp)                     # 4-byte Folded Reload
	mv	s4, s8
	j	.LBB0_70
.LBB0_64:                               #   in Loop: Header=BB0_70 Depth=2
	fadd.s	fa0, fa0, ft0
	lw	t0, 152(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(t0)
	lw	t0, 148(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(t0)
	lw	t0, 144(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(t0)
	lw	t0, 140(sp)                     # 4-byte Folded Reload
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(t0)
	fcvt.w.s	t0, fa0, rtz
	fcvt.s.w	fa0, t0
	fmadd.s	fa1, fa0, ft0, fa1
	lw	t1, 136(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	fa1, fa0, ft1, fa1
	lw	t1, 132(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t1)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t2)
	fmadd.s	ft2, fa1, ft3, ft2
	fmadd.s	ft0, fa1, ft2, ft0
	fmadd.s	fa0, fa1, ft0, fa0
	fmadd.s	fa0, fa1, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	a7
	slti	a7, t0, 128
	xori	t1, a7, 1
	fmadd.s	fa0, fa1, fa0, ft0
	fmadd.s	fa0, fa1, fa0, fa2
	fmadd.s	fa0, fa1, fa0, fa5
	fmadd.s	fa1, fa1, fa0, fa5
	vx_split_n	a7, t1
	beqz	t1, .LBB0_77
# %bb.65:                               #   in Loop: Header=BB0_70 Depth=2
	fmul.s	fa1, fa1, fa4
	fadd.s	fa0, fa1, fa1
	lui	t1, 1046528
.LBB0_66:                               # %join_stub213
                                        #   in Loop: Header=BB0_70 Depth=2
	vx_join	a7
.LBB0_67:                               # %join_stub214
                                        #   in Loop: Header=BB0_70 Depth=2
	vx_join	a6
.LBB0_68:                               # %join_stub215
                                        #   in Loop: Header=BB0_70 Depth=2
	vx_join	a5
	fmv.s	fa1, fa0
.LBB0_69:                               # %join_stub221
                                        #   in Loop: Header=BB0_70 Depth=2
	vx_join	a4
	fsw	fa1, 0(a3)
	add	s4, s4, s10
	add	a3, a3, s5
	sltiu	a4, s4, 128
	xori	a4, a4, 1
	vx_pred_n	a4, ra
	bnez	a4, .LBB0_81
.LBB0_70:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a5, s4, 7
	srli	a4, s4, 3
	lw	a6, 196(sp)                     # 4-byte Folded Reload
	or	a5, a5, a6
	lw	a6, 192(sp)                     # 4-byte Folded Reload
	or	a6, a4, a6
	slt	a5, a6, a5
	xori	a5, a5, 1
	and	a6, a0, a5
	vx_split_n	a5, a6
	fmv.w.x	fa1, t1
	beqz	a6, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_70 Depth=2
	flw	fa1, -768(a3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa1, fa1, fa0
.LBB0_72:                               # %join_stub222
                                        #   in Loop: Header=BB0_70 Depth=2
	vx_join	a5
	slli	a4, a4, 2
	add	a5, s7, a4
	lw	a6, 160(sp)                     # 4-byte Folded Reload
	add	a4, a6, a4
	flw	fa0, 0(a5)
	flw	ft0, 0(a4)
	fmax.s	fa0, fa0, ft0
	fsub.s	fa1, fa1, fa0
	feq.s	a4, fa1, fa1
	xori	a5, a4, 1
	vx_split	a4, a5
	bnez	a5, .LBB0_69
# %bb.73:                               #   in Loop: Header=BB0_70 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a6, fa0, fa1
	vx_split	a5, a6
	lui	a7, 522240
	fmv.w.x	fa0, a7
	bnez	a6, .LBB0_68
# %bb.74:                               #   in Loop: Header=BB0_70 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a7, fa1, fa0
	vx_split	a6, a7
	fmv.w.x	fa0, zero
	bnez	a7, .LBB0_67
# %bb.75:                               #   in Loop: Header=BB0_70 Depth=2
	lw	a7, 172(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a7)
	fmul.s	fa0, fa1, fa0
	fmv.w.x	ft0, zero
	fle.s	a7, ft0, fa0
	xor	a7, a7, zero
	snez	t0, a7
	vx_split	a7, t0
	fmv.s	ft0, fa2
	bnez	t0, .LBB0_64
# %bb.76:                               #   in Loop: Header=BB0_70 Depth=2
	fmv.s	ft0, fa3
	j	.LBB0_64
.LBB0_77:                               #   in Loop: Header=BB0_70 Depth=2
	slti	s6, t0, -126
	slli	t1, t0, 23
	vx_split_n	t0, s6
	beqz	s6, .LBB0_79
# %bb.78:                               #   in Loop: Header=BB0_70 Depth=2
	lui	s6, 309248
	add	t1, t1, s6
	fmv.w.x	fa0, t1
	fmul.s	fa1, fa1, fa0
	lui	t1, 210944
	fmv.w.x	fa0, t1
	fmul.s	fa0, fa1, fa0
	lw	s6, 184(sp)                     # 4-byte Folded Reload
	j	.LBB0_80
.LBB0_79:                               #   in Loop: Header=BB0_70 Depth=2
	lui	s6, 260096
	add	t1, t1, s6
	fmv.w.x	fa0, t1
	fmul.s	fa0, fa1, fa0
	lw	s6, 184(sp)                     # 4-byte Folded Reload
.LBB0_80:                               # %join_stub212
                                        #   in Loop: Header=BB0_70 Depth=2
	vx_join	t0
	lui	t1, 1046528
	j	.LBB0_66
.LBB0_81:                               # %.loopexit24.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	ra, 168(sp)                     # 4-byte Folded Reload
.LBB0_82:                               # %join_stub223
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t6
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	a6, 76(sp)                      # 4-byte Folded Reload
	lw	a7, 196(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_85
# %bb.83:                               # %.preheader22.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	lw	a3, 32(sp)                      # 4-byte Folded Reload
	mv	a4, s8
.LBB0_84:                               # %.preheader22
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
	add	a4, a4, s10
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_84
.LBB0_85:                               # %join_stub220
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 16(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a6, a0
	#NO_APP
	#APP
	csrr	a0, 3288
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 7
	slli	a1, a1, 10
	add	a1, a1, a7
	mv	t6, s2
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_87:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a6, ra
	#NO_APP
	vx_split_n	a0, t5
	beqz	t5, .LBB0_91
# %bb.88:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	sw	a0, 172(sp)                     # 4-byte Folded Spill
	csrr	s4, tmask
	lw	s6, 100(sp)                     # 4-byte Folded Reload
	lw	s7, 28(sp)                      # 4-byte Folded Reload
	lw	s3, 112(sp)                     # 4-byte Folded Reload
.LBB0_89:                               # %.preheader20
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s6)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s8, s8, s10
	add	s6, s6, s5
	sh	a0, 0(s7)
	add	s7, s7, s3
	sltiu	a0, s8, 128
	vx_pred	a0, s4
	bnez	a0, .LBB0_89
# %bb.90:                               # %.loopexit21.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	ra, 168(sp)                     # 4-byte Folded Reload
	lw	s6, 184(sp)                     # 4-byte Folded Reload
	lw	s3, 52(sp)                      # 4-byte Folded Reload
	lw	a0, 172(sp)                     # 4-byte Folded Reload
.LBB0_91:                               # %join_stub219
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	li	a1, 0
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	add	a2, s1, a2
	lw	t0, 56(sp)                      # 4-byte Folded Reload
	add	a0, t0, s0
	lw	a5, 124(sp)                     # 4-byte Folded Reload
	slli	a3, a5, 1
	or	a4, a5, s11
	add	s11, a5, s11
	slli	s1, s1, 9
	add	a0, a0, a3
	sw	a0, 172(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 1
	slli	a3, s11, 1
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	add	s1, a0, s1
	slli	a5, a2, 9
	slli	a6, a2, 2
	addi	a7, a2, 2
	add	a2, t0, a4
	add	a3, a3, t0
	lw	a4, 128(sp)                     # 4-byte Folded Reload
	add	a4, s1, a4
	add	a5, a0, a5
	lw	t2, 64(sp)                      # 4-byte Folded Reload
	add	a6, t2, a6
	slli	t0, a7, 9
	slli	t1, a7, 2
	add	a7, a0, t0
	add	t0, t2, t1
	addi	t1, a5, 8
	addi	t2, a5, 16
	addi	t3, a5, 24
	addi	t4, a7, 8
	addi	t5, a7, 16
	addi	t6, a7, 24
	j	.LBB0_93
.LBB0_92:                               # %join_stub218
                                        #   in Loop: Header=BB0_93 Depth=2
	fmul.s	ft0, fa3, fa5
	fmul.s	ft1, fa2, fa4
	fmul.s	ft2, fa5, fa1
	fmul.s	ft3, fa4, fa0
	fmul.s	ft4, fa5, ft4
	fmul.s	ft5, fa4, ft5
	fmul.s	ft6, fa5, ft6
	fmul.s	ft7, fa4, ft7
	vx_join	a1
	lw	s6, 184(sp)                     # 4-byte Folded Reload
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	flw	fs9, 8(a2)
	flw	fs10, 32(a3)
	flw	fs11, 40(a3)
	lw	s1, 204(sp)                     # 4-byte Folded Reload
	or	s1, s0, s1
	slli	s1, s1, 2
	add	s1, a4, s1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, ra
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
	li	a0, 120
	bgeu	s0, a0, .LBB0_97
.LBB0_93:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_95 Depth 3
	mv	s0, a1
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	or	a1, s0, a1
	flw	fa5, 0(a6)
	flw	fa4, 0(t0)
	slli	a1, a1, 2
	add	s1, a5, a1
	add	s4, a7, a1
	add	s6, t1, a1
	add	s7, t4, a1
	add	s8, t2, a1
	add	s11, t5, a1
	flw	fa3, 0(s1)
	flw	fa2, 0(s4)
	flw	fa1, 0(s6)
	flw	fa0, 0(s7)
	add	s1, t3, a1
	add	a1, t6, a1
	flw	ft4, 0(s8)
	flw	ft5, 0(s11)
	flw	ft6, 0(s1)
	flw	ft7, 0(a1)
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, a0
	beqz	a0, .LBB0_92
# %bb.94:                               #   in Loop: Header=BB0_93 Depth=2
	slli	s1, s0, 1
	add	s1, s2, s1
	csrr	s4, tmask
	lw	s11, 188(sp)                    # 4-byte Folded Reload
	lw	ra, 164(sp)                     # 4-byte Folded Reload
.LBB0_95:                               #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_93 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	a0, ra, 3
	andi	s7, ra, 7
	slli	s8, s7, 1
	slli	s6, a0, 8
	or	s6, s6, s8
	andi	s8, a0, 4
	srli	s7, s7, 1
	or	s7, s8, s7
	andi	s8, s11, 4
	add	ra, ra, s10
	add	s11, s11, s5
	andi	a0, a0, 3
	or	a0, s8, a0
	sltiu	s8, ra, 64
	add	s6, s1, s6
	slli	s7, s7, 3
	lh	s6, 0(s6)
	or	a0, s7, a0
	slli	a0, a0, 1
	add	a0, s9, a0
	sh	s6, 0(a0)
	vx_pred	s8, s4
	bnez	s8, .LBB0_95
# %bb.96:                               # %.loopexit14.loopexit
                                        #   in Loop: Header=BB0_93 Depth=2
	lw	ra, 168(sp)                     # 4-byte Folded Reload
	j	.LBB0_92
.LBB0_97:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_102
# %bb.98:                               # %.preheader19.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	lw	s8, 164(sp)                     # 4-byte Folded Reload
	mv	a4, s8
	lw	t4, 84(sp)                      # 4-byte Folded Reload
	lw	s7, 116(sp)                     # 4-byte Folded Reload
	lw	t6, 112(sp)                     # 4-byte Folded Reload
.LBB0_99:                               # %.preheader19
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, -960(a3)
	add	a4, a4, s10
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_99
# %bb.100:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	csrr	a1, tmask
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	mv	a4, s8
	lw	t2, 196(sp)                     # 4-byte Folded Reload
.LBB0_101:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -960(a3)
	flw	fa4, 0(a2)
	flw	fa3, -384(a3)
	add	a4, a4, s10
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_101
	j	.LBB0_103
.LBB0_102:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	s8, 164(sp)                     # 4-byte Folded Reload
	lw	t4, 84(sp)                      # 4-byte Folded Reload
	lw	s7, 116(sp)                     # 4-byte Folded Reload
	lw	t2, 196(sp)                     # 4-byte Folded Reload
	lw	t6, 112(sp)                     # 4-byte Folded Reload
.LBB0_103:                              # %join_stub217
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_12
# %bb.104:                              # %.preheader17.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	mv	a4, s8
.LBB0_105:                              # %.preheader17
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s10
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_105
# %bb.106:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	csrr	a1, tmask
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	mv	a4, s8
.LBB0_107:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s10
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_107
	j	.LBB0_13
.LBB0_108:
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_113
# %bb.109:
	#APP
	csrr	a4, 3288
	#NO_APP
	lw	a1, 4(sp)                       # 4-byte Folded Reload
	slli	a1, a1, 11
	slli	a2, s8, 2
	lui	a3, 1
	add	a5, a2, t4
	csrr	a2, tmask
	add	a3, a5, a3
	slli	a4, a4, 7
	li	a5, 2047
	lw	t3, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_111
.LBB0_110:                              # %join_stub
                                        #   in Loop: Header=BB0_111 Depth=1
	vx_join	a7
	add	s8, s8, s10
	add	a3, a3, s5
	sltu	a6, a5, s8
	vx_pred_n	a6, a2
	bnez	a6, .LBB0_113
.LBB0_111:                              # =>This Inner Loop Header: Depth=1
	srli	t0, s8, 7
	andi	a6, s8, 127
	lw	a7, 192(sp)                     # 4-byte Folded Reload
	or	a7, t0, a7
	or	a6, a6, a4
	slti	a7, a7, 1024
	slti	t1, a6, 128
	and	t1, a7, t1
	vx_split_n	a7, t1
	beqz	t1, .LBB0_110
# %bb.112:                              #   in Loop: Header=BB0_111 Depth=1
	flw	fa5, 0(a3)
	slli	t0, t0, 2
	lw	t1, 88(sp)                      # 4-byte Folded Reload
	lw	t1, 24(t1)
	andi	t2, s8, 1920
	add	t0, t3, t0
	or	t2, t2, a1
	flw	fa4, 0(t0)
	#APP
	csrr	t0, 3287
	#NO_APP
	slli	t2, t2, 2
	add	t1, t1, t2
	fdiv.s	fa5, fa5, fa4
	slli	t0, t0, 19
	add	t0, t1, t0
	slli	a6, a6, 2
	add	a6, t0, a6
	fsw	fa5, 0(a6)
	j	.LBB0_110
.LBB0_113:                              # %join_stub207
	vx_join	a0
	lw	ra, 428(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 432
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
