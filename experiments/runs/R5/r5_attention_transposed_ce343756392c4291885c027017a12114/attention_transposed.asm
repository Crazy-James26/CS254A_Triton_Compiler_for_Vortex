	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0                          # -- Begin function attention_transposed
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
	.section	.text.attention_transposed,"axR",@progbits
	.globl	attention_transposed
	.p2align	2
	.type	attention_transposed,@function
attention_transposed:                   # @attention_transposed
# %bb.0:
	addi	sp, sp, -400
	sw	ra, 396(sp)                     # 4-byte Folded Spill
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	sw	a0, 188(sp)
	#APP
	csrr	s11, 3283
	#NO_APP
	#APP
	csrr	s10, 3289
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	#APP
	csrr	s5, 3282
	#NO_APP
	#APP
	csrr	s6, 3280
	#NO_APP
	#APP
	csrr	a2, 3281
	#NO_APP
	addi	ra, s6, 256
	slli	a1, ra, 4
	sw	a2, 148(sp)                     # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	lui	a3, 524288
	addi	a3, a3, 1
	#APP
	.insn r 11, 6, 0, a3, ra, a3
	#NO_APP
	#APP
	csrr	a3, 3286
	#NO_APP
	#APP
	csrr	a4, 3287
	#NO_APP
	slli	a3, a3, 4
	slli	a5, a4, 4
	add	a4, a5, a4
	add	a3, a4, a3
	mv	t6, a0
	#APP
	.insn r4 43, 0, 0, t6, a1, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	srli	a2, s11, 11
	seqz	a4, a2
	vx_split_n	a3, a4
	slli	a2, s11, 2
	slli	s3, s10, 2
	sw	a4, 12(sp)                      # 4-byte Folded Spill
	beqz	a4, .LBB0_5
# %bb.3:                                # %.preheader29.preheader
	add	a4, a2, a0
	lui	a5, 1
	add	a4, a4, a5
	csrr	a5, tmask
	mv	a6, s11
.LBB0_4:                                # %.preheader29
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s10
	add	a4, a4, s3
	srli	a7, a6, 11
	seqz	a7, a7
	vx_pred	a7, a5
	bnez	a7, .LBB0_4
.LBB0_5:                                # %join_stub251
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lui	a3, 3
	sltiu	t2, s11, 16
	vx_split_n	a4, t2
	beqz	t2, .LBB0_8
# %bb.6:                                # %.preheader27.preheader
	add	a6, a2, a0
	csrr	a5, tmask
	add	a6, a6, a3
	lui	a7, 1046528
	mv	t0, s11
.LBB0_7:                                # %.preheader27
                                        # =>This Inner Loop Header: Depth=1
	sw	a7, 0(a6)
	add	t0, t0, s10
	add	a6, a6, s3
	sltiu	t1, t0, 16
	vx_pred	t1, a5
	bnez	t1, .LBB0_7
.LBB0_8:                                # %join_stub250
	add	s8, a0, a3
	vx_join	a4
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lui	a3, 3
	addi	a3, a3, 64
	vx_split_n	a4, t2
	beqz	t2, .LBB0_11
# %bb.9:                                # %.preheader25.preheader
	add	a5, a2, a3
	add	a5, a0, a5
	csrr	a6, tmask
	mv	a7, s11
.LBB0_10:                               # %.preheader25
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	add	a7, a7, s10
	add	a5, a5, s3
	sltiu	t0, a7, 16
	vx_pred	t0, a6
	bnez	t0, .LBB0_10
.LBB0_11:                               # %join_stub249
	sw	t2, 120(sp)                     # 4-byte Folded Spill
	add	a7, a0, a3
	vx_join	a4
	li	s9, 0
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lui	a4, 3
	addi	a5, a1, 1
	sw	a5, 20(sp)                      # 4-byte Folded Spill
	slli	a6, s11, 3
	lui	a5, 4
	addi	a1, a1, 2
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	andi	a1, s11, -4
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	sw	a7, 4(sp)                       # 4-byte Folded Spill
	addi	a1, a7, 64
	sw	a1, 144(sp)                     # 4-byte Folded Spill
	srli	a1, s11, 2
	add	s2, a2, a0
	slli	a2, s11, 5
	slli	a7, s10, 5
	sw	a7, 180(sp)                     # 4-byte Folded Spill
	slli	a7, s11, 1
	li	t0, 5
	lui	t1, 524288
	fmv.w.x	fs2, zero
	lui	s4, 1046528
	#APP
	csrr	t2, 3286
	#NO_APP
	addi	t3, a4, 128
	andi	a6, a6, -32
	addi	t4, a5, -1920
	addi	t5, a5, -1408
	addi	t6, a5, -1344
	addi	s0, a5, -704
	slli	s1, a1, 10
	addi	a5, a5, -1892
	add	a2, a2, a0
	add	a4, s2, a4
	sw	a4, 124(sp)                     # 4-byte Folded Spill
	add	a7, a7, a0
	slli	a1, a1, 11
	slli	t0, t0, 10
	add	a3, s2, a3
	sw	a3, 108(sp)                     # 4-byte Folded Spill
	addi	t1, t1, 1
	sw	t1, 64(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs3, s4
	lui	s4, 522240
	fmv.w.x	fs4, s4
	add	t3, a0, t3
	sw	t3, 60(sp)                      # 4-byte Folded Spill
	slli	a3, a6, 2
	add	t5, a0, t5
	sw	t5, 176(sp)                     # 4-byte Folded Spill
	add	t6, a0, t6
	sw	t6, 88(sp)                      # 4-byte Folded Spill
	slli	a6, a6, 1
	add	s1, s1, a0
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	add	a4, s2, a5
	add	a2, a2, a5
	add	a5, a7, a5
	add	a1, a1, a0
	add	a3, a0, a3
	add	a0, a0, a6
	addi	a6, s1, 512
	sw	a6, 84(sp)                      # 4-byte Folded Spill
	addi	a6, a4, 484
	sw	a6, 52(sp)                      # 4-byte Folded Spill
	addi	a6, a4, 548
	sw	a6, 48(sp)                      # 4-byte Folded Spill
	add	a1, a1, t0
	addi	a6, a4, 612
	sw	a6, 104(sp)                     # 4-byte Folded Spill
	add	a3, a3, t4
	sw	a3, 76(sp)                      # 4-byte Folded Spill
	addi	a3, a4, 1124
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	addi	a3, a5, 1188
	sw	a3, 40(sp)                      # 4-byte Folded Spill
	add	a0, a0, s0
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	addi	a0, a4, 1444
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	addi	a0, a4, 1508
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	slli	t2, t2, 4
	slli	a6, s10, 1
	lui	a7, 4096
	li	t0, 120
	sw	a2, 56(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 640
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 56
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	sw	t2, 184(sp)                     # 4-byte Folded Spill
	addi	t2, t2, 16
	sw	t2, 116(sp)                     # 4-byte Folded Spill
	sw	zero, 24(sp)                    # 4-byte Folded Spill
	sw	ra, 112(sp)                     # 4-byte Folded Spill
	lw	t5, 120(sp)                     # 4-byte Folded Reload
	sw	s8, 152(sp)                     # 4-byte Folded Spill
	sw	a6, 36(sp)                      # 4-byte Folded Spill
	sw	s11, 32(sp)                     # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
.LBB0_13:                               # %join_stub232
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	s9, s9, 8
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #     Child Loop BB0_47 Depth 2
                                        #     Child Loop BB0_66 Depth 2
                                        #     Child Loop BB0_79 Depth 2
                                        #     Child Loop BB0_84 Depth 2
                                        #     Child Loop BB0_87 Depth 2
                                        #     Child Loop BB0_90 Depth 2
                                        #     Child Loop BB0_92 Depth 2
                                        #     Child Loop BB0_96 Depth 2
                                        #     Child Loop BB0_98 Depth 2
	li	a0, 17
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 116(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	lui	a5, 1046528
	lw	s0, 176(sp)                     # 4-byte Folded Reload
	bge	s9, a0, .LBB0_99
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, ra, a0
	#NO_APP
	#APP
	csrr	a0, 3287
	#NO_APP
	slli	a1, a0, 4
	add	a0, a0, s9
	add	a0, a1, a0
	lw	t6, 60(sp)                      # 4-byte Folded Reload
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_19:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a3, ng
	#NO_APP
	srli	t4, a0, 1
	slli	a1, a0, 1
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	sub	a2, a2, a3
	slli	a3, a0, 2
	andi	a1, a1, 2
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	slli	a1, t4, 8
	andi	a3, a3, 4
	sw	a3, 136(sp)                     # 4-byte Folded Spill
	or	a3, a1, a3
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	add	a3, a1, a3
	li	a4, -8
	fmv.s	ft0, fs2
	fmv.s	ft1, fs2
	fmv.s	ft2, fs2
	fmv.s	ft3, fs2
	fmv.s	ft4, fs2
	fmv.s	ft5, fs2
	fmv.s	ft6, fs2
	fmv.s	ft7, fs2
.LBB0_20:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -512(a3)
	flw	fs9, -504(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a2, a7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a4, t0, .LBB0_20
# %bb.21:                               #   in Loop: Header=BB0_14 Depth=1
	andi	a2, a0, 1
	slli	a3, t4, 5
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi2:
	auipc	a4, %pcrel_hi(.LCPI0_3)
	sw	a4, 172(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a4, %pcrel_hi(.LCPI0_4)
	sw	a4, 168(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a4, %pcrel_hi(.LCPI0_5)
	sw	a4, 164(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a4, %pcrel_hi(.LCPI0_6)
	sw	a4, 160(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a6, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi7:
	auipc	a7, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi8:
	auipc	t0, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi9:
	auipc	t1, %pcrel_hi(.LCPI0_10)
	lw	a4, 76(sp)                      # 4-byte Folded Reload
	add	a3, a4, a3
	slli	a2, a2, 2
	add	a2, a3, a2
	fsw	ft0, 0(a2)
	fsw	ft2, 8(a2)
	fsw	ft4, 16(a2)
	fsw	ft6, 24(a2)
	fsw	ft1, 64(a2)
	fsw	ft3, 72(a2)
	fsw	ft5, 80(a2)
	fsw	ft7, 88(a2)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	a3, t5
.Lpcrel_hi10:
	auipc	t2, %pcrel_hi(.LCPI0_11)
	lui	a2, 260096
	fmv.w.x	fa5, a2
	lui	a2, 520192
	fmv.w.x	fa4, a2
.Lpcrel_hi11:
	auipc	t3, %pcrel_hi(.LCPI0_0)
	sw	t4, 156(sp)                     # 4-byte Folded Spill
	beqz	t5, .LBB0_57
# %bb.22:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a3, 128(sp)                     # 4-byte Folded Spill
	addi	a2, s9, 1
	addi	t5, s9, 2
	addi	t6, s9, 3
	addi	ra, s9, 4
	addi	s7, s9, 5
	addi	s2, s9, 6
	mv	s8, s11
	addi	s11, s9, 7
	csrr	t4, tmask
	sltiu	a2, a2, 17
	lw	s1, 56(sp)                      # 4-byte Folded Reload
	lw	s4, 52(sp)                      # 4-byte Folded Reload
	mv	a5, s8
	j	.LBB0_24
.LBB0_23:                               # %join_stub240
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa3, fa3, fa2
	vx_join	a3
	fmax.s	fa3, fa3, fa1
	add	s8, s8, s10
	lw	a3, 180(sp)                     # 4-byte Folded Reload
	add	s1, s1, a3
	fsw	fa3, 0(s4)
	add	s4, s4, s3
	sltiu	a3, s8, 16
	xori	a3, a3, 1
	vx_pred_n	a3, t4
	bnez	a3, .LBB0_40
.LBB0_24:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	a3, s9, 17
	lw	s0, 184(sp)                     # 4-byte Folded Reload
	add	s0, s0, s8
	slt	a4, s0, s9
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa3, fs3
	beqz	a4, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -28(s1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa3, fa3, fa2
.LBB0_26:                               # %join_stub247
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a3
	slt	a3, s9, s0
	and	a4, a2, a3
	vx_split_n	a3, a4
	fmv.s	fa1, fs3
	beqz	a4, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -24(s1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa1, fa2, fa1
.LBB0_28:                               # %join_stub246
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a3
	sltiu	a3, t5, 17
	slt	a4, s0, t5
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa2, fs3
	beqz	a4, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -20(s1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa2, fa2, fa0
.LBB0_30:                               # %join_stub245
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	a3
	sltiu	a3, t6, 17
	slt	a4, s0, t6
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa3, fs3
	beqz	a4, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -16(s1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa3, fa3, fa0
.LBB0_32:                               # %join_stub244
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a3
	sltiu	a3, ra, 17
	slt	a4, s0, ra
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa2, fs3
	beqz	a4, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -12(s1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa2, fa2, fa0
.LBB0_34:                               # %join_stub243
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	a3
	sltiu	a3, s7, 17
	slt	a4, s0, s7
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa3, fs3
	beqz	a4, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -8(s1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa3, fa3, fa0
.LBB0_36:                               # %join_stub242
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a3
	sltiu	a3, s2, 17
	slt	a4, s0, s2
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa2, fs3
	beqz	a4, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -4(s1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa2, fa2, fa0
.LBB0_38:                               # %join_stub241
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa3, fa1, fa3
	vx_join	a3
	sltiu	a3, s11, 17
	slt	a4, s0, s11
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa1, fs3
	beqz	a4, .LBB0_23
# %bb.39:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa1, 0(s1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa1, fa1, fa0
	j	.LBB0_23
.LBB0_40:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	a2, tmask
	lw	t4, 124(sp)                     # 4-byte Folded Reload
	lw	t5, 48(sp)                      # 4-byte Folded Reload
	mv	s11, a5
	mv	t6, a5
	lw	ra, 112(sp)                     # 4-byte Folded Reload
	lw	s8, 152(sp)                     # 4-byte Folded Reload
	lui	a5, 1046528
	lui	s4, 522240
	j	.LBB0_47
.LBB0_41:                               #   in Loop: Header=BB0_47 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(a3)
	lw	a3, 164(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(a3)
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(a3)
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s7, fa1, rtz
	fcvt.s.w	fa1, s7
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(a7)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t2)
	vx_join	s4
	slti	a3, s7, 128
	xori	a3, a3, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	s4, a3
	beqz	a3, .LBB0_52
# %bb.42:                               #   in Loop: Header=BB0_47 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_43:                               # %join_stub225
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s4
	lui	s4, 522240
.LBB0_44:                               # %join_stub226
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s2
.LBB0_45:                               # %join_stub227
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s1
	fmv.s	fa3, fa2
.LBB0_46:                               # %join_stub239
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s0
	fsw	fa3, 0(t5)
	add	t6, t6, s10
	add	t5, t5, s3
	add	t4, t4, s3
	sltiu	a3, t6, 16
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_56
.LBB0_47:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa3, 0(t4)
	flw	fa2, -64(t5)
	fmax.s	fa2, fa3, fa2
	fsub.s	fa3, fa3, fa2
	feq.s	a3, fa3, fa3
	xori	a3, a3, 1
	vx_split	s0, a3
	bnez	a3, .LBB0_46
# %bb.48:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	a3, fa2, fa3
	vx_split	s1, a3
	fmv.s	fa2, fs4
	bnez	a3, .LBB0_45
# %bb.49:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a3, fa3, fa2
	vx_split	s2, a3
	fmv.w.x	fa2, zero
	bnez	a3, .LBB0_44
# %bb.50:                               #   in Loop: Header=BB0_47 Depth=2
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a3)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a3, fa0, fa1
	lui	a4, 258048
	fmv.w.x	fa2, a4
	xor	a3, a3, zero
	snez	a3, a3
	vx_split	s4, a3
	fmv.s	fa0, fa2
	bnez	a3, .LBB0_41
# %bb.51:                               #   in Loop: Header=BB0_47 Depth=2
	lui	a3, 782336
	fmv.w.x	fa0, a3
	j	.LBB0_41
.LBB0_52:                               #   in Loop: Header=BB0_47 Depth=2
	slti	a4, s7, -126
	slli	a3, s7, 23
	vx_split_n	s7, a4
	beqz	a4, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_47 Depth=2
	lui	a4, 309248
	add	a3, a3, a4
	fmv.w.x	fa2, a3
	fmul.s	fa3, fa3, fa2
	lui	a3, 210944
	fmv.w.x	fa2, a3
	fmul.s	fa2, fa3, fa2
	j	.LBB0_55
.LBB0_54:                               #   in Loop: Header=BB0_47 Depth=2
	lui	a4, 260096
	add	a3, a3, a4
	fmv.w.x	fa2, a3
	fmul.s	fa2, fa3, fa2
.LBB0_55:                               # %join_stub224
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s7
	j	.LBB0_43
.LBB0_56:                               # %.loopexit24.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s0, 176(sp)                     # 4-byte Folded Reload
	lw	t4, 156(sp)                     # 4-byte Folded Reload
	lw	a3, 128(sp)                     # 4-byte Folded Reload
	j	.LBB0_58
.LBB0_57:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	s8, 152(sp)                     # 4-byte Folded Reload
.LBB0_58:                               # %join_stub248
                                        #   in Loop: Header=BB0_14 Depth=1
	slli	t4, t4, 3
	sw	t4, 128(sp)                     # 4-byte Folded Spill
	lui	a2, 782336
	fmv.w.x	fa3, a2
	lui	a2, 258048
	fmv.w.x	fa2, a2
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	sltiu	t4, s11, 128
	vx_split_n	t5, t4
	beqz	t4, .LBB0_77
# %bb.59:                               # %.preheader22.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	t6, tmask
	lw	s2, 104(sp)                     # 4-byte Folded Reload
	mv	s7, s11
	j	.LBB0_66
.LBB0_60:                               #   in Loop: Header=BB0_66 Depth=2
	fadd.s	fa0, fa0, ft0
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a3)
	lw	a3, 164(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a3)
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a3)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s8, fa0, rtz
	fcvt.s.w	fa0, s8
	fmadd.s	fa1, fa0, ft0, fa1
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(a7)
	fmadd.s	fa1, fa0, ft1, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	ft2, fa1, ft3, ft2
	fmadd.s	ft0, fa1, ft2, ft0
	fmadd.s	fa0, fa1, ft0, fa0
	fmadd.s	fa0, fa1, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t2)
	vx_join	s4
	slti	a3, s8, 128
	xori	a3, a3, 1
	fmadd.s	fa0, fa1, fa0, ft0
	fmadd.s	fa0, fa1, fa0, fa2
	fmadd.s	fa0, fa1, fa0, fa5
	fmadd.s	fa1, fa1, fa0, fa5
	vx_split_n	s4, a3
	beqz	a3, .LBB0_73
# %bb.61:                               #   in Loop: Header=BB0_66 Depth=2
	fmul.s	fa1, fa1, fa4
	fadd.s	fa0, fa1, fa1
.LBB0_62:                               # %join_stub229
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s4
	lw	s8, 152(sp)                     # 4-byte Folded Reload
	lui	s4, 522240
.LBB0_63:                               # %join_stub230
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s1
.LBB0_64:                               # %join_stub231
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s0
	fmv.s	fa1, fa0
	lw	s0, 176(sp)                     # 4-byte Folded Reload
.LBB0_65:                               # %join_stub236
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	a2
	fsw	fa1, 0(s2)
	add	s7, s7, s10
	add	s2, s2, s3
	sltiu	a2, s7, 128
	xori	a2, a2, 1
	vx_pred_n	a2, t6
	bnez	a2, .LBB0_77
.LBB0_66:                               # %.preheader22
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a3, s7, 7
	srli	a2, s7, 3
	or	a3, a3, s9
	lw	a4, 184(sp)                     # 4-byte Folded Reload
	or	a4, a2, a4
	slt	a4, a4, a3
	sltiu	a3, a3, 17
	not	a4, a4
	and	a4, a4, a3
	vx_split_n	a3, a4
	fmv.w.x	fa1, a5
	beqz	a4, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_66 Depth=2
	flw	fa1, -640(s2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa1, fa1, fa0
.LBB0_68:                               # %join_stub237
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	a3
	slli	a2, a2, 2
	add	a3, s8, a2
	add	a2, s0, a2
	flw	fa0, 0(a3)
	flw	ft0, 0(a2)
	fmax.s	fa0, fa0, ft0
	fsub.s	fa1, fa1, fa0
	feq.s	a2, fa1, fa1
	xori	a3, a2, 1
	vx_split	a2, a3
	bnez	a3, .LBB0_65
# %bb.69:                               #   in Loop: Header=BB0_66 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	a3, fa0, fa1
	vx_split	s0, a3
	fmv.w.x	fa0, s4
	bnez	a3, .LBB0_64
# %bb.70:                               #   in Loop: Header=BB0_66 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a3, fa1, fa0
	vx_split	s1, a3
	fmv.w.x	fa0, zero
	bnez	a3, .LBB0_63
# %bb.71:                               #   in Loop: Header=BB0_66 Depth=2
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a3)
	fmul.s	fa0, fa1, fa0
	fmv.w.x	ft0, zero
	fle.s	a3, ft0, fa0
	xor	a3, a3, zero
	snez	a3, a3
	vx_split	s4, a3
	fmv.s	ft0, fa2
	bnez	a3, .LBB0_60
# %bb.72:                               #   in Loop: Header=BB0_66 Depth=2
	fmv.s	ft0, fa3
	j	.LBB0_60
.LBB0_73:                               #   in Loop: Header=BB0_66 Depth=2
	slti	a4, s8, -126
	slli	a3, s8, 23
	vx_split_n	s8, a4
	beqz	a4, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_66 Depth=2
	lui	a4, 309248
	add	a3, a3, a4
	fmv.w.x	fa0, a3
	fmul.s	fa1, fa1, fa0
	lui	a3, 210944
	fmv.w.x	fa0, a3
	fmul.s	fa0, fa1, fa0
	j	.LBB0_76
.LBB0_75:                               #   in Loop: Header=BB0_66 Depth=2
	lui	a4, 260096
	add	a3, a3, a4
	fmv.w.x	fa0, a3
	fmul.s	fa0, fa1, fa0
.LBB0_76:                               # %join_stub228
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s8
	j	.LBB0_62
.LBB0_77:                               # %join_stub238
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	t5, 120(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, t5
	lw	a6, 180(sp)                     # 4-byte Folded Reload
	beqz	t5, .LBB0_80
# %bb.78:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	mv	a4, s11
.LBB0_79:                               # %.preheader20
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
	add	a2, a2, a6
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_79
.LBB0_80:                               # %join_stub235
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, ra, a0
	#NO_APP
	#APP
	csrr	a0, 3288
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 7
	slli	a2, a1, 4
	add	a1, a1, s9
	add	a1, a2, a1
	lw	t6, 60(sp)                      # 4-byte Folded Reload
	lw	a2, 16(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_82:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	vx_split_n	s0, t4
	beqz	t4, .LBB0_86
# %bb.83:                               # %.preheader18.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	s1, tmask
	lw	s2, 104(sp)                     # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	mv	s7, s11
	lw	s11, 36(sp)                     # 4-byte Folded Reload
.LBB0_84:                               # %.preheader18
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s2)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s7, s7, s10
	add	s2, s2, s3
	sh	a0, 0(s4)
	add	s4, s4, s11
	sltiu	a0, s7, 128
	vx_pred	a0, s1
	bnez	a0, .LBB0_84
# %bb.85:                               # %.loopexit19.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	ra, 112(sp)                     # 4-byte Folded Reload
	lw	t5, 120(sp)                     # 4-byte Folded Reload
	lui	s4, 522240
	lw	s11, 32(sp)                     # 4-byte Folded Reload
.LBB0_86:                               # %join_stub234
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	lw	a6, 156(sp)                     # 4-byte Folded Reload
	add	a1, a6, a1
	lw	a4, 132(sp)                     # 4-byte Folded Reload
	slli	a2, a4, 1
	lw	a5, 128(sp)                     # 4-byte Folded Reload
	or	a3, a5, a4
	add	a4, a5, a4
	slli	a5, a5, 1
	slli	a6, a6, 9
	lw	a0, 144(sp)                     # 4-byte Folded Reload
	lw	a7, 140(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a7
	lw	t0, 72(sp)                      # 4-byte Folded Reload
	add	a2, t0, a2
	slli	a3, a3, 1
	slli	a4, a4, 1
	slli	a1, a1, 2
	lw	a7, 136(sp)                     # 4-byte Folded Reload
	or	a7, a6, a7
	add	a2, a2, a5
	add	a3, t0, a3
	add	a4, a4, t0
	lw	a5, 88(sp)                      # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a6, 68(sp)                      # 4-byte Folded Reload
	add	a6, a6, a7
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	add	a7, a1, a7
	li	t0, -16
	lui	t1, 256
	li	t2, 112
.LBB0_87:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(a5)
	flw	fa4, -1080(a6)
	flw	fa3, -1072(a6)
	flw	fa2, -1064(a6)
	flw	fa1, -1056(a6)
	flw	ft1, -56(a6)
	flw	ft3, -48(a6)
	flw	ft5, -40(a6)
	flw	ft7, -32(a6)
	flw	fa0, -1048(a6)
	flw	fa6, -1040(a6)
	flw	fa7, -1032(a6)
	flw	ft8, -1024(a6)
	flw	ft9, -24(a6)
	flw	ft10, -16(a6)
	flw	ft11, -8(a6)
	flw	fs5, 0(a6)
	flw	fs6, 8(a5)
	flw	fs9, 8(a3)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, fa6
	fmul.s	fa2, fa5, fa7
	fmul.s	fa4, fa5, ft8
	flw	fs10, 32(a4)
	flw	fs11, 40(a4)
	fmul.s	ft1, ft1, fs6
	fmul.s	ft3, fs6, ft3
	fmul.s	ft5, fs6, ft5
	fmul.s	ft7, fs6, ft7
	fmul.s	fs1, fs6, ft9
	fmul.s	fa1, fs6, ft10
	fmul.s	fa3, fs6, ft11
	fmul.s	fa5, fs6, fs5
	or	a1, a0, t1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	fsw	ft0, -1024(a7)
	fsw	ft2, -1016(a7)
	fsw	ft4, -1008(a7)
	fsw	ft6, -1000(a7)
	fsw	ft1, 0(a7)
	fsw	ft3, 8(a7)
	fsw	ft5, 16(a7)
	fsw	ft7, 24(a7)
	fsw	fs0, -992(a7)
	fsw	fa0, -984(a7)
	fsw	fa2, -976(a7)
	fsw	fa4, -968(a7)
	fsw	fs1, 32(a7)
	fsw	fa1, 40(a7)
	fsw	fa3, 48(a7)
	fsw	fa5, 56(a7)
	addi	t0, t0, 16
	addi	a6, a6, 64
	addi	a0, a0, 256
	addi	a7, a7, 64
	bltu	t0, t2, .LBB0_87
# %bb.88:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	a0, t5
	beqz	t5, .LBB0_93
# %bb.89:                               # %.preheader17.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	lw	a3, 100(sp)                     # 4-byte Folded Reload
	mv	a4, s11
	lui	a7, 4096
	li	t0, 120
.LBB0_90:                               # %.preheader17
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, -960(a3)
	add	a4, a4, s10
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_90
# %bb.91:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	mv	a4, s11
.LBB0_92:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -960(a3)
	flw	fa4, 0(a2)
	flw	fa3, -384(a3)
	add	a4, a4, s10
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_92
	j	.LBB0_94
.LBB0_93:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lui	a7, 4096
	li	t0, 120
.LBB0_94:                               # %join_stub233
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	a0, t5
	beqz	t5, .LBB0_12
# %bb.95:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	lw	a3, 124(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_96:                               # %.preheader
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s10
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_96
# %bb.97:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	lw	a3, 108(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_98:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s10
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_98
	j	.LBB0_13
.LBB0_99:
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_104
# %bb.100:
	#APP
	csrr	a3, 3288
	#NO_APP
	lui	a2, 1
	csrr	a1, tmask
	lw	a4, 0(sp)                       # 4-byte Folded Reload
	add	a2, a4, a2
	slli	a3, a3, 7
	li	a4, 2047
	lw	t3, 8(sp)                       # 4-byte Folded Reload
	lw	t4, 4(sp)                       # 4-byte Folded Reload
	j	.LBB0_102
.LBB0_101:                              # %join_stub
                                        #   in Loop: Header=BB0_102 Depth=1
	vx_join	a5
	add	s11, s11, s10
	add	a2, a2, s3
	sltu	a5, a4, s11
	vx_pred_n	a5, a1
	bnez	a5, .LBB0_104
.LBB0_102:                              # =>This Inner Loop Header: Depth=1
	srli	t0, s11, 7
	andi	a5, s11, 127
	lw	a6, 184(sp)                     # 4-byte Folded Reload
	or	a6, t0, a6
	or	a7, a5, a3
	slti	a5, a6, 17
	slti	t1, a7, 128
	and	t1, a5, t1
	vx_split_n	a5, t1
	beqz	t1, .LBB0_101
# %bb.103:                              #   in Loop: Header=BB0_102 Depth=1
	flw	fa5, 0(a2)
	slli	t0, t0, 2
	lw	t1, 24(t3)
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
	j	.LBB0_101
.LBB0_104:                              # %join_stub223
	vx_join	a0
	lw	ra, 396(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 400
	ret
.Lfunc_end0:
	.size	attention_transposed, .Lfunc_end0-attention_transposed
                                        # -- End function
	.globl	__vx_kentry_attention_transposed
	.type	__vx_kentry_attention_transposed,@function
.set __vx_kentry_attention_transposed, attention_transposed
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym attention_transposed
