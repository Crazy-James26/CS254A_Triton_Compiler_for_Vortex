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
	addi	sp, sp, -416
	sw	ra, 412(sp)                     # 4-byte Folded Spill
	sw	a0, 248(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t1, 24(a0)
	sw	a1, 244(sp)
	sw	a2, 240(sp)
	sw	a3, 236(sp)
	sw	t1, 232(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 228(sp)
	#APP
	csrr	t2, 3287
	#NO_APP
	sw	t2, 224(sp)
	#APP
	csrr	a1, 3288
	#NO_APP
	sw	a1, 220(sp)
	#APP
	csrr	s10, 3283
	#NO_APP
	#APP
	csrr	s4, 3289
	#NO_APP
	#APP
	csrr	s5, 3295
	#NO_APP
	#APP
	csrr	s8, 3282
	#NO_APP
	#APP
	csrr	s9, 3280
	#NO_APP
	#APP
	csrr	a2, 3281
	#NO_APP
	slli	a3, t2, 7
	sw	a3, 88(sp)                      # 4-byte Folded Spill
	addi	t3, s9, 256
	slli	a0, a0, 4
	sw	a0, 216(sp)                     # 4-byte Folded Spill
	slli	a0, t3, 4
	sw	a2, 180(sp)                     # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	lw	a3, 216(sp)                     # 4-byte Folded Reload
	lw	a4, 88(sp)                      # 4-byte Folded Reload
	add	a3, a4, a3
	lui	a4, 524288
	addi	a4, a4, 1
	#APP
	.insn r 11, 6, 0, a4, t3, a4
	#NO_APP
	mv	t6, s5
	#APP
	.insn r4 43, 0, 0, t6, a0, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, t3, s8
	#NO_APP
	srli	a2, s10, 11
	seqz	t5, a2
	vx_split_n	a2, t5
	slli	t4, s10, 2
	slli	s0, s4, 2
	beqz	t5, .LBB0_5
# %bb.3:                                # %.preheader36.preheader
	add	a3, t4, s5
	lui	a4, 1
	add	a3, a3, a4
	csrr	a4, tmask
	mv	a5, s10
.LBB0_4:                                # %.preheader36
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s4
	add	a3, a3, s0
	srli	a6, a5, 11
	seqz	a6, a6
	vx_pred	a6, a4
	bnez	a6, .LBB0_4
.LBB0_5:                                # %join_stub259
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	lui	a2, 3
	sltiu	s7, s10, 16
	vx_split_n	a3, s7
	beqz	s7, .LBB0_8
# %bb.6:                                # %.preheader34.preheader
	add	a5, t4, s5
	csrr	a4, tmask
	add	a5, a5, a2
	lui	a6, 1046528
	mv	a7, s10
.LBB0_7:                                # %.preheader34
                                        # =>This Inner Loop Header: Depth=1
	sw	a6, 0(a5)
	add	a7, a7, s4
	add	a5, a5, s0
	sltiu	t0, a7, 16
	vx_pred	t0, a4
	bnez	t0, .LBB0_7
.LBB0_8:                                # %join_stub258
	add	a4, s5, a2
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	lui	a2, 3
	addi	a2, a2, 64
	vx_split_n	a3, s7
	sw	a4, 152(sp)                     # 4-byte Folded Spill
	beqz	s7, .LBB0_11
# %bb.9:                                # %.preheader32.preheader
	add	a4, t4, a2
	add	a4, s5, a4
	csrr	a5, tmask
	mv	a6, s10
.LBB0_10:                               # %.preheader32
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s4
	add	a4, a4, s0
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub257
	add	s6, s5, a2
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	lw	a3, 216(sp)                     # 4-byte Folded Reload
	addi	a3, a3, 16
	slli	t6, a1, 7
	blez	a3, .LBB0_99
# %bb.12:
	sw	t6, 40(sp)                      # 4-byte Folded Spill
	sw	t5, 8(sp)                       # 4-byte Folded Spill
	sw	t2, 20(sp)                      # 4-byte Folded Spill
	sw	t1, 24(sp)                      # 4-byte Folded Spill
	sw	zero, 36(sp)                    # 4-byte Folded Spill
	slti	a4, a3, 128
	li	a5, 128
	addi	a6, a0, 1
	sw	a6, 32(sp)                      # 4-byte Folded Spill
	slli	a7, s10, 3
	lui	a6, 4
	addi	a0, a0, 2
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	andi	a0, s10, -4
	sw	a0, 132(sp)                     # 4-byte Folded Spill
	srli	t0, s10, 2
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	add	t4, t4, s5
	slli	t1, s10, 5
	slli	t2, s10, 1
	sw	t3, 156(sp)                     # 4-byte Folded Spill
	li	t3, 5
	fmv.w.x	fs2, zero
	lui	ra, 782336
	lui	s11, 258048
	lui	a1, 260096
	czero.nez	a5, a5, a4
	czero.eqz	a3, a3, a4
	lui	a0, 3
	addi	a4, a0, 128
	andi	a7, a7, -32
	addi	t5, a6, -1920
	addi	t6, a6, -1408
	addi	s1, a6, -1344
	addi	s2, a6, -704
	slli	s3, t0, 10
	addi	a6, a6, -1892
	add	t1, t1, s5
	add	a0, t4, a0
	sw	a0, 160(sp)                     # 4-byte Folded Spill
	add	t2, t2, s5
	slli	t0, t0, 11
	slli	t3, t3, 10
	add	a2, t4, a2
	sw	a2, 148(sp)                     # 4-byte Folded Spill
	lui	a0, 524288
	addi	a0, a0, 1
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	lui	a0, 1046528
	fmv.w.x	fs3, a0
	lui	a0, 522240
	fmv.w.x	fs7, a0
	fmv.w.x	fa5, ra
	fsw	fa5, 44(sp)                     # 4-byte Folded Spill
	fmv.w.x	fa6, s11
	fmv.w.x	fs4, a1
	or	a3, a3, a5
	sw	a3, 124(sp)                     # 4-byte Folded Spill
	add	a4, s5, a4
	sw	a4, 80(sp)                      # 4-byte Folded Spill
	slli	a1, a7, 2
	add	t6, s5, t6
	add	s1, s5, s1
	sw	s1, 120(sp)                     # 4-byte Folded Spill
	slli	a7, a7, 1
	add	s3, s3, s5
	add	a0, t4, a6
	add	a2, t1, a6
	add	a6, t2, a6
	add	t0, t0, s5
	add	a1, s5, a1
	sw	s5, 16(sp)                      # 4-byte Folded Spill
	add	a7, s5, a7
	addi	a3, s3, 512
	sw	a3, 116(sp)                     # 4-byte Folded Spill
	addi	a3, a0, 484
	sw	a3, 72(sp)                      # 4-byte Folded Spill
	addi	a3, a0, 548
	sw	a3, 68(sp)                      # 4-byte Folded Spill
	add	t0, t0, t3
	lw	t1, 156(sp)                     # 4-byte Folded Reload
	addi	a3, a0, 612
	sw	a3, 144(sp)                     # 4-byte Folded Spill
	add	a1, a1, t5
	sw	a1, 108(sp)                     # 4-byte Folded Spill
	addi	a1, a0, 1124
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 1188
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	add	a7, a7, s2
	sw	a7, 104(sp)                     # 4-byte Folded Spill
	mv	s2, t6
	addi	a1, a0, 1444
	sw	a1, 140(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 1508
	sw	a0, 136(sp)                     # 4-byte Folded Spill
	sw	s6, 4(sp)                       # 4-byte Folded Spill
	addi	t2, s6, 64
	lui	s6, 522240
	slli	a0, s4, 5
	sw	a0, 212(sp)                     # 4-byte Folded Spill
	slli	a6, s4, 1
	csrr	a0, tmask
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	lui	t3, 4096
	li	t4, 120
	sw	a2, 76(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 640
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	sw	t0, 112(sp)                     # 4-byte Folded Spill
	addi	a0, t0, 56
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	li	ra, 112
	lw	s11, 36(sp)                     # 4-byte Folded Reload
	sw	t6, 208(sp)                     # 4-byte Folded Spill
	fsw	fa6, 128(sp)                    # 4-byte Folded Spill
	sw	t2, 100(sp)                     # 4-byte Folded Spill
	sw	a6, 56(sp)                      # 4-byte Folded Spill
	sw	s7, 48(sp)                      # 4-byte Folded Spill
	j	.LBB0_15
.LBB0_13:                               #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
.LBB0_14:                               # %join_stub240
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	addi	s11, s11, 8
	lw	a0, 124(sp)                     # 4-byte Folded Reload
	slt	a0, s11, a0
	xori	a0, a0, 1
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	vx_pred_n	a0, a1
	bnez	a0, .LBB0_98
.LBB0_15:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_18 Depth 2
                                        #     Child Loop BB0_22 Depth 2
                                        #     Child Loop BB0_45 Depth 2
                                        #     Child Loop BB0_64 Depth 2
                                        #     Child Loop BB0_78 Depth 2
                                        #     Child Loop BB0_83 Depth 2
                                        #     Child Loop BB0_86 Depth 2
                                        #     Child Loop BB0_89 Depth 2
                                        #     Child Loop BB0_91 Depth 2
                                        #     Child Loop BB0_95 Depth 2
                                        #     Child Loop BB0_97 Depth 2
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=1
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	add	a0, s11, a0
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, t1, a1
	#NO_APP
	lw	t6, 80(sp)                      # 4-byte Folded Reload
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_17:                               #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, s8
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a2, ng
	#NO_APP
	srli	t5, a0, 1
	slli	a1, a0, 1
	sw	a2, 176(sp)                     # 4-byte Folded Spill
	sub	a2, t2, a2
	slli	a3, a0, 2
	andi	a1, a1, 2
	sw	a1, 168(sp)                     # 4-byte Folded Spill
	slli	a1, t5, 8
	andi	a3, a3, 4
	sw	a3, 172(sp)                     # 4-byte Folded Spill
	or	a3, a1, a3
	lw	a1, 116(sp)                     # 4-byte Folded Reload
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
	lw	a6, 152(sp)                     # 4-byte Folded Reload
	lui	a7, 1046528
.LBB0_18:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -512(a3)
	flw	fs9, -504(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a2, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a4, t4, .LBB0_18
# %bb.19:                               #   in Loop: Header=BB0_15 Depth=1
	andi	a3, a0, 1
	slli	a4, t5, 5
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a2, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a5, %pcrel_hi(.LCPI0_3)
	sw	a5, 204(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a5, %pcrel_hi(.LCPI0_4)
	sw	a5, 200(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a5, %pcrel_hi(.LCPI0_5)
	sw	a5, 196(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a5, %pcrel_hi(.LCPI0_6)
	sw	a5, 192(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	a5, %pcrel_hi(.LCPI0_7)
	sw	a5, 188(sp)                     # 4-byte Folded Spill
.Lpcrel_hi8:
	auipc	t0, %pcrel_hi(.LCPI0_8)
	lw	a5, 108(sp)                     # 4-byte Folded Reload
	add	a4, a5, a4
	slli	a3, a3, 2
	add	a3, a4, a3
	fsw	ft0, 0(a3)
	fsw	ft2, 8(a3)
	fsw	ft4, 16(a3)
	fsw	ft6, 24(a3)
	fsw	ft1, 64(a3)
	fsw	ft3, 72(a3)
	fsw	ft5, 80(a3)
	fsw	ft7, 88(a3)
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	vx_split_n	t4, s7
.Lpcrel_hi9:
	auipc	t1, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t2, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	t3, %pcrel_hi(.LCPI0_11)
	lui	a3, 520192
	fmv.w.x	fa5, a3
	sw	t5, 184(sp)                     # 4-byte Folded Spill
	beqz	s7, .LBB0_55
# %bb.20:                               #   in Loop: Header=BB0_15 Depth=1
	mv	a7, s7
	addi	t5, s11, 2
	addi	t6, s11, 3
	addi	s3, s11, 4
	addi	ra, s11, 5
	addi	s1, s11, 6
	addi	s7, s11, 7
	csrr	a3, tmask
	lw	s5, 76(sp)                      # 4-byte Folded Reload
	lw	s6, 72(sp)                      # 4-byte Folded Reload
	mv	a6, s10
	j	.LBB0_22
.LBB0_21:                               # %join_stub248
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa4, fa4, fa3
	vx_join	a4
	fmax.s	fa4, fa4, fa2
	add	s10, s10, s4
	lw	a4, 212(sp)                     # 4-byte Folded Reload
	add	s5, s5, a4
	fsw	fa4, 0(s6)
	add	s6, s6, s0
	sltiu	a4, s10, 16
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_38
.LBB0_22:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s2, 216(sp)                     # 4-byte Folded Reload
	add	s2, s2, s10
	slt	a5, s2, s11
	vx_split	a4, a5
	fmv.s	fa4, fs3
	bnez	a5, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa4, -28(s5)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa3
.LBB0_24:                               # %join_stub255
                                        #   in Loop: Header=BB0_22 Depth=2
	vx_join	a4
	slt	a5, s11, s2
	vx_split_n	a4, a5
	fmv.s	fa2, fs3
	beqz	a5, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -24(s5)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa2, fa3, fa2
.LBB0_26:                               # %join_stub254
                                        #   in Loop: Header=BB0_22 Depth=2
	vx_join	a4
	slt	a5, s2, t5
	vx_split	a4, a5
	fmv.s	fa3, fs3
	bnez	a5, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -20(s5)
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa3, fa1
.LBB0_28:                               # %join_stub253
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa4, fa2
	vx_join	a4
	slt	a5, s2, t6
	vx_split	a4, a5
	fmv.s	fa4, fs3
	bnez	a5, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa4, -16(s5)
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa1
.LBB0_30:                               # %join_stub252
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a4
	slt	a5, s2, s3
	vx_split	a4, a5
	fmv.s	fa3, fs3
	bnez	a5, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -12(s5)
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa3, fa1
.LBB0_32:                               # %join_stub251
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa2, fa4
	vx_join	a4
	slt	a5, s2, ra
	vx_split	a4, a5
	fmv.s	fa4, fs3
	bnez	a5, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa4, -8(s5)
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa1
.LBB0_34:                               # %join_stub250
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a4
	slt	a5, s2, s1
	vx_split	a4, a5
	fmv.s	fa3, fs3
	bnez	a5, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -4(s5)
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa3, fa1
.LBB0_36:                               # %join_stub249
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa4, fa2, fa4
	vx_join	a4
	slt	a5, s2, s7
	vx_split	a4, a5
	fmv.s	fa2, fs3
	bnez	a5, .LBB0_21
# %bb.37:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa2, 0(s5)
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa2, fa2, fa1
	j	.LBB0_21
.LBB0_38:                               #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	csrr	a3, tmask
	lw	t5, 160(sp)                     # 4-byte Folded Reload
	lw	t6, 68(sp)                      # 4-byte Folded Reload
	mv	s10, a6
	mv	s1, a6
	mv	s7, a7
	lw	a6, 152(sp)                     # 4-byte Folded Reload
	lui	s6, 522240
	li	ra, 112
	j	.LBB0_45
.LBB0_39:                               #   in Loop: Header=BB0_45 Depth=2
	fadd.s	fa3, fa3, fa2
	lw	a4, 200(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a4)
	lw	a4, 196(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(a4)
	lw	a4, 192(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(a4)
	lw	a4, 188(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(a4)
	fcvt.w.s	s7, fa3, rtz
	fcvt.s.w	fa3, s7
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(t0)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(t1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(t2)
	fmadd.s	fa0, fa4, ft0, fa0
	fmadd.s	fa2, fa4, fa0, fa2
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(t3)
	vx_join	s6
	slti	a4, s7, 128
	xori	a4, a4, 1
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fa6
	fmadd.s	fa3, fa4, fa3, fs4
	fmadd.s	fa4, fa4, fa3, fs4
	vx_split_n	s6, a4
	beqz	a4, .LBB0_50
# %bb.40:                               #   in Loop: Header=BB0_45 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_41:                               # %join_stub231
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	s6
	mv	s7, a7
	lui	s6, 522240
.LBB0_42:                               # %join_stub232
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	s5
.LBB0_43:                               # %join_stub233
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	s3
	fmv.s	fa4, fa3
.LBB0_44:                               # %join_stub247
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	s2
	fsw	fa4, 0(t6)
	add	s1, s1, s4
	add	t6, t6, s0
	add	t5, t5, s0
	sltiu	a4, s1, 16
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_54
.LBB0_45:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa4, 0(t5)
	flw	fa3, -64(t6)
	fmax.s	fa3, fa4, fa3
	fsub.s	fa4, fa4, fa3
	feq.s	a4, fa4, fa4
	xori	a4, a4, 1
	vx_split	s2, a4
	bnez	a4, .LBB0_44
# %bb.46:                               #   in Loop: Header=BB0_45 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a4, fa3, fa4
	vx_split	s3, a4
	fmv.s	fa3, fs7
	bnez	a4, .LBB0_43
# %bb.47:                               #   in Loop: Header=BB0_45 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a2)
	flt.s	a4, fa4, fa3
	vx_split	s5, a4
	fmv.s	fa3, fs2
	bnez	a4, .LBB0_42
# %bb.48:                               #   in Loop: Header=BB0_45 Depth=2
	lw	a4, 204(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(a4)
	fmul.s	fa3, fa4, fa3
	fle.s	a4, fs2, fa3
	xor	a4, a4, zero
	snez	a4, a4
	vx_split	s6, a4
	fmv.s	fa2, fa6
	bnez	a4, .LBB0_39
# %bb.49:                               #   in Loop: Header=BB0_45 Depth=2
	flw	fa2, 44(sp)                     # 4-byte Folded Reload
	j	.LBB0_39
.LBB0_50:                               #   in Loop: Header=BB0_45 Depth=2
	slti	a5, s7, -126
	slli	a4, s7, 23
	vx_split_n	s7, a5
	beqz	a5, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_45 Depth=2
	lui	a5, 309248
	add	a4, a4, a5
	fmv.w.x	fa3, a4
	fmul.s	fa4, fa4, fa3
	lui	a4, 210944
	fmv.w.x	fa3, a4
	fmul.s	fa3, fa4, fa3
	j	.LBB0_53
.LBB0_52:                               #   in Loop: Header=BB0_45 Depth=2
	lui	a5, 260096
	add	a4, a4, a5
	fmv.w.x	fa3, a4
	fmul.s	fa3, fa4, fa3
.LBB0_53:                               # %join_stub
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	s7
	j	.LBB0_41
.LBB0_54:                               # %.loopexit30.loopexit
                                        #   in Loop: Header=BB0_15 Depth=1
	lui	a7, 1046528
	lw	s2, 208(sp)                     # 4-byte Folded Reload
	lw	t5, 184(sp)                     # 4-byte Folded Reload
	j	.LBB0_56
.LBB0_55:                               #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
.LBB0_56:                               # %join_stub256
                                        #   in Loop: Header=BB0_15 Depth=1
	slli	t5, t5, 3
	sw	t5, 164(sp)                     # 4-byte Folded Spill
	vx_join	t4
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	sltiu	t4, s10, 128
	vx_split_n	t5, t4
	beqz	t4, .LBB0_76
# %bb.57:                               # %.preheader28.preheader
                                        #   in Loop: Header=BB0_15 Depth=1
	csrr	t6, tmask
	lw	ra, 144(sp)                     # 4-byte Folded Reload
	mv	s3, s10
	j	.LBB0_64
.LBB0_58:                               #   in Loop: Header=BB0_64 Depth=2
	fadd.s	fa2, fa2, fa1
	lw	a4, 200(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a4)
	lw	a4, 196(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(a4)
	lw	a4, 192(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(a4)
	lw	a4, 188(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(a4)
	fcvt.w.s	s6, fa2, rtz
	fcvt.s.w	fa2, s6
	fmadd.s	fa4, fa2, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t0)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(t1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t2)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t3)
	vx_join	s5
	slti	a4, s6, 128
	xori	a4, a4, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fs4
	fmadd.s	fa4, fa4, fa3, fs4
	vx_split_n	s5, a4
	beqz	a4, .LBB0_71
# %bb.59:                               #   in Loop: Header=BB0_64 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_60:                               # %join_stub235
                                        #   in Loop: Header=BB0_64 Depth=2
	vx_join	s5
	lui	s6, 522240
.LBB0_61:                               # %join_stub236
                                        #   in Loop: Header=BB0_64 Depth=2
	vx_join	s2
	lw	s2, 208(sp)                     # 4-byte Folded Reload
.LBB0_62:                               # %join_stub237
                                        #   in Loop: Header=BB0_64 Depth=2
	vx_join	s1
	fmv.s	fa4, fa3
.LBB0_63:                               # %join_stub244
                                        #   in Loop: Header=BB0_64 Depth=2
	vx_join	a3
	fsw	fa4, 0(ra)
	add	s3, s3, s4
	add	ra, ra, s0
	sltiu	a3, s3, 128
	xori	a3, a3, 1
	vx_pred_n	a3, t6
	bnez	a3, .LBB0_75
.LBB0_64:                               # %.preheader28
                                        #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a4, s3, 7
	srli	a3, s3, 3
	or	a4, a4, s11
	lw	a5, 216(sp)                     # 4-byte Folded Reload
	or	a5, a3, a5
	slt	a5, a5, a4
	vx_split	a4, a5
	fmv.w.x	fa4, a7
	bnez	a5, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_64 Depth=2
	flw	fa4, -640(ra)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa3
.LBB0_66:                               # %join_stub245
                                        #   in Loop: Header=BB0_64 Depth=2
	vx_join	a4
	slli	a3, a3, 2
	add	a4, a6, a3
	add	a3, s2, a3
	flw	fa3, 0(a4)
	flw	fa2, 0(a3)
	fmax.s	fa3, fa3, fa2
	fsub.s	fa4, fa4, fa3
	feq.s	a3, fa4, fa4
	xori	a4, a3, 1
	vx_split	a3, a4
	bnez	a4, .LBB0_63
# %bb.67:                               #   in Loop: Header=BB0_64 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a4, fa3, fa4
	vx_split	s1, a4
	fmv.w.x	fa3, s6
	bnez	a4, .LBB0_62
# %bb.68:                               #   in Loop: Header=BB0_64 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a2)
	flt.s	a4, fa4, fa3
	vx_split	s2, a4
	fmv.w.x	fa3, zero
	bnez	a4, .LBB0_61
# %bb.69:                               #   in Loop: Header=BB0_64 Depth=2
	lw	a4, 204(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(a4)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	a4, fa1, fa2
	lui	a5, 258048
	fmv.w.x	fa3, a5
	xor	a4, a4, zero
	snez	a4, a4
	vx_split	s5, a4
	fmv.s	fa1, fa3
	bnez	a4, .LBB0_58
# %bb.70:                               #   in Loop: Header=BB0_64 Depth=2
	lui	a4, 782336
	fmv.w.x	fa1, a4
	j	.LBB0_58
.LBB0_71:                               #   in Loop: Header=BB0_64 Depth=2
	slti	a5, s6, -126
	slli	a4, s6, 23
	vx_split_n	s6, a5
	beqz	a5, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_64 Depth=2
	lui	a5, 309248
	add	a4, a4, a5
	fmv.w.x	fa3, a4
	fmul.s	fa4, fa4, fa3
	lui	a4, 210944
	fmv.w.x	fa3, a4
	fmul.s	fa3, fa4, fa3
	j	.LBB0_74
.LBB0_73:                               #   in Loop: Header=BB0_64 Depth=2
	lui	a5, 260096
	add	a4, a4, a5
	fmv.w.x	fa3, a4
	fmul.s	fa3, fa4, fa3
.LBB0_74:                               # %join_stub234
                                        #   in Loop: Header=BB0_64 Depth=2
	vx_join	s6
	j	.LBB0_60
.LBB0_75:                               # %.loopexit29.loopexit
                                        #   in Loop: Header=BB0_15 Depth=1
	li	ra, 112
.LBB0_76:                               # %join_stub246
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	vx_split_n	a0, s7
	lw	t1, 156(sp)                     # 4-byte Folded Reload
	lw	a6, 212(sp)                     # 4-byte Folded Reload
	lui	t5, 256
	beqz	s7, .LBB0_79
# %bb.77:                               # %.preheader26.preheader
                                        #   in Loop: Header=BB0_15 Depth=1
	csrr	a1, tmask
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	lw	a3, 64(sp)                      # 4-byte Folded Reload
	mv	a4, s10
.LBB0_78:                               # %.preheader26
                                        #   Parent Loop BB0_15 Depth=1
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
	add	a4, a4, s4
	add	a2, a2, a6
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s0
	vx_pred	a5, a1
	bnez	a5, .LBB0_78
.LBB0_79:                               # %join_stub243
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_15 Depth=1
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	add	a0, s11, a0
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, t1, a1
	#NO_APP
	lw	t6, 80(sp)                      # 4-byte Folded Reload
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_81:                               #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, s8
	#NO_APP
	vx_split_n	s1, t4
	beqz	t4, .LBB0_85
# %bb.82:                               # %.preheader24.preheader
                                        #   in Loop: Header=BB0_15 Depth=1
	mv	s6, s10
	csrr	s2, tmask
	lw	s3, 144(sp)                     # 4-byte Folded Reload
	lw	s5, 60(sp)                      # 4-byte Folded Reload
	lw	s7, 56(sp)                      # 4-byte Folded Reload
.LBB0_83:                               # %.preheader24
                                        #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s3)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s6, s6, s4
	add	s3, s3, s0
	sh	a0, 0(s5)
	add	s5, s5, s7
	sltiu	a0, s6, 128
	vx_pred	a0, s2
	bnez	a0, .LBB0_83
# %bb.84:                               # %.loopexit25.loopexit
                                        #   in Loop: Header=BB0_15 Depth=1
	lw	t1, 156(sp)                     # 4-byte Folded Reload
	lui	s6, 522240
	lw	s2, 208(sp)                     # 4-byte Folded Reload
	lui	t5, 256
	li	ra, 112
	lw	s7, 48(sp)                      # 4-byte Folded Reload
.LBB0_85:                               # %join_stub242
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	s1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	lw	a6, 184(sp)                     # 4-byte Folded Reload
	add	a1, a6, a1
	lw	a4, 168(sp)                     # 4-byte Folded Reload
	slli	a2, a4, 1
	lw	a5, 164(sp)                     # 4-byte Folded Reload
	or	a3, a5, a4
	add	a4, a5, a4
	slli	a5, a5, 1
	slli	a6, a6, 9
	lw	t2, 100(sp)                     # 4-byte Folded Reload
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	sub	a0, t2, a0
	lw	t0, 104(sp)                     # 4-byte Folded Reload
	add	a2, t0, a2
	slli	a3, a3, 1
	slli	a4, a4, 1
	slli	a1, a1, 2
	lw	a7, 172(sp)                     # 4-byte Folded Reload
	or	a7, a6, a7
	add	a2, a2, a5
	add	a3, t0, a3
	add	a4, a4, t0
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a6, 92(sp)                      # 4-byte Folded Reload
	add	a6, a6, a7
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	add	a7, a1, a7
	li	t0, -16
	lui	t3, 4096
	li	t4, 120
.LBB0_86:                               #   Parent Loop BB0_15 Depth=1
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
	or	a1, a0, t5
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, s8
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
	bltu	t0, ra, .LBB0_86
# %bb.87:                               #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	vx_split_n	a0, s7
	beqz	s7, .LBB0_92
# %bb.88:                               # %.preheader23.preheader
                                        #   in Loop: Header=BB0_15 Depth=1
	csrr	a1, tmask
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	mv	a4, s10
	flw	fa6, 128(sp)                    # 4-byte Folded Reload
.LBB0_89:                               # %.preheader23
                                        #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, -960(a3)
	add	a4, a4, s4
	add	a2, a2, s0
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s0
	vx_pred	a5, a1
	bnez	a5, .LBB0_89
# %bb.90:                               #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	csrr	a1, tmask
	lw	a2, 148(sp)                     # 4-byte Folded Reload
	lw	a3, 136(sp)                     # 4-byte Folded Reload
	mv	a4, s10
.LBB0_91:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -960(a3)
	flw	fa4, 0(a2)
	flw	fa3, -384(a3)
	add	a4, a4, s4
	add	a2, a2, s0
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s0
	vx_pred	a5, a1
	bnez	a5, .LBB0_91
	j	.LBB0_93
.LBB0_92:                               #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	flw	fa6, 128(sp)                    # 4-byte Folded Reload
.LBB0_93:                               # %join_stub241
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	vx_split_n	a0, s7
	beqz	s7, .LBB0_13
# %bb.94:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_15 Depth=1
	csrr	a1, tmask
	lw	a2, 140(sp)                     # 4-byte Folded Reload
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	mv	a4, s10
.LBB0_95:                               # %.preheader
                                        #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s4
	add	a2, a2, s0
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s0
	vx_pred	a5, a1
	bnez	a5, .LBB0_95
# %bb.96:                               #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	csrr	a1, tmask
	lw	a2, 136(sp)                     # 4-byte Folded Reload
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	mv	a4, s10
.LBB0_97:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s4
	add	a2, a2, s0
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s0
	vx_pred	a5, a1
	bnez	a5, .LBB0_97
	j	.LBB0_14
.LBB0_98:                               # %.loopexit31.loopexit
	lw	t1, 24(sp)                      # 4-byte Folded Reload
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	lw	s5, 16(sp)                      # 4-byte Folded Reload
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	t5, 8(sp)                       # 4-byte Folded Reload
	lw	s6, 4(sp)                       # 4-byte Folded Reload
	lw	t6, 40(sp)                      # 4-byte Folded Reload
.LBB0_99:                               # %.loopexit31
	vx_split_n	a0, t5
	beqz	t5, .LBB0_104
# %bb.100:
	slli	a1, t2, 16
	add	a3, t4, s5
	lui	a4, 1
	add	a1, t1, a1
	csrr	a2, tmask
	add	a3, a3, a4
	li	a4, 2047
	j	.LBB0_102
.LBB0_101:                              # %join_stub238
                                        #   in Loop: Header=BB0_102 Depth=1
	vx_join	a5
	add	s10, s10, s4
	add	a3, a3, s0
	sltu	a5, a4, s10
	vx_pred_n	a5, a2
	bnez	a5, .LBB0_104
.LBB0_102:                              # =>This Inner Loop Header: Depth=1
	srli	a7, s10, 7
	andi	a5, s10, 127
	lw	a6, 216(sp)                     # 4-byte Folded Reload
	or	t0, a7, a6
	or	a6, a5, t6
	slti	a5, t0, 128
	slti	t1, a6, 128
	and	t1, a5, t1
	vx_split_n	a5, t1
	beqz	t1, .LBB0_101
# %bb.103:                              #   in Loop: Header=BB0_102 Depth=1
	slli	a7, a7, 2
	slli	t0, t0, 9
	add	a7, s6, a7
	flw	fa5, 0(a3)
	flw	fa4, 0(a7)
	add	t0, a1, t0
	slli	a6, a6, 2
	add	a6, t0, a6
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a6)
	j	.LBB0_101
.LBB0_104:                              # %join_stub239
	vx_join	a0
	lw	ra, 412(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 416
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
