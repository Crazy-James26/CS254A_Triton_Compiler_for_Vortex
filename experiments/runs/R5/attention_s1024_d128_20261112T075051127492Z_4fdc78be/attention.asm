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
	sw	a0, 188(sp)
	#APP
	csrr	s11, 3283
	#NO_APP
	#APP
	csrr	s6, 3289
	#NO_APP
	#APP
	csrr	s2, 3295
	#NO_APP
	#APP
	csrr	s5, 3282
	#NO_APP
	#APP
	csrr	ra, 3280
	#NO_APP
	#APP
	csrr	a2, 3281
	#NO_APP
	addi	t2, ra, 256
	slli	a1, t2, 4
	sw	a2, 152(sp)                     # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	lui	a3, 524288
	addi	a3, a3, 1
	#APP
	.insn r 11, 6, 0, a3, t2, a3
	#NO_APP
	#APP
	csrr	a3, 3286
	#NO_APP
	#APP
	csrr	a4, 3287
	#NO_APP
	slli	a3, a3, 4
	slli	a4, a4, 10
	add	a3, a4, a3
	mv	t6, s2
	#APP
	.insn r4 43, 0, 0, t6, a1, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, t2, s5
	#NO_APP
	srli	a2, s11, 11
	seqz	a4, a2
	vx_split_n	a3, a4
	slli	a2, s11, 2
	slli	s1, s6, 2
	sw	a4, 16(sp)                      # 4-byte Folded Spill
	beqz	a4, .LBB0_5
# %bb.3:                                # %.preheader27.preheader
	add	a4, a2, s2
	lui	a5, 1
	add	a4, a4, a5
	csrr	a5, tmask
	mv	a6, s11
.LBB0_4:                                # %.preheader27
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s6
	add	a4, a4, s1
	srli	a7, a6, 11
	seqz	a7, a7
	vx_pred	a7, a5
	bnez	a7, .LBB0_4
.LBB0_5:                                # %join_stub250
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	lui	a3, 3
	sltiu	s3, s11, 16
	vx_split_n	a4, s3
	beqz	s3, .LBB0_8
# %bb.6:                                # %.preheader25.preheader
	add	a6, a2, s2
	csrr	a5, tmask
	add	a6, a6, a3
	lui	a7, 1046528
	mv	t0, s11
.LBB0_7:                                # %.preheader25
                                        # =>This Inner Loop Header: Depth=1
	sw	a7, 0(a6)
	add	t0, t0, s6
	add	a6, a6, s1
	sltiu	t1, t0, 16
	vx_pred	t1, a5
	bnez	t1, .LBB0_7
.LBB0_8:                                # %join_stub249
	add	a3, s2, a3
	sw	a3, 112(sp)                     # 4-byte Folded Spill
	vx_join	a4
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	lui	a3, 3
	addi	a3, a3, 64
	vx_split_n	a4, s3
	beqz	s3, .LBB0_11
# %bb.9:                                # %.preheader23.preheader
	add	a5, a2, a3
	add	a5, s2, a5
	csrr	a6, tmask
	mv	a7, s11
.LBB0_10:                               # %.preheader23
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	add	a7, a7, s6
	add	a5, a5, s1
	sltiu	t0, a7, 16
	vx_pred	t0, a6
	bnez	t0, .LBB0_10
.LBB0_11:                               # %join_stub248
	sw	t2, 116(sp)                     # 4-byte Folded Spill
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	add	a0, s2, a3
	vx_join	a4
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	lui	a4, 3
	addi	a5, a1, 1
	sw	a5, 24(sp)                      # 4-byte Folded Spill
	slli	a6, s11, 3
	lui	a5, 4
	addi	a1, a1, 2
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	andi	a1, s11, -4
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	addi	a0, a0, 64
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	srli	a1, s11, 2
	add	a0, a2, s2
	slli	a2, s11, 5
	slli	a7, s6, 5
	sw	a7, 180(sp)                     # 4-byte Folded Spill
	slli	a7, s11, 1
	slli	s9, s6, 1
	li	t0, 5
	lui	t1, 524288
	fmv.w.x	fs2, zero
	lui	s10, 1046528
	lui	s7, 522240
	addi	t2, a4, 128
	andi	a6, a6, -32
	addi	t3, a5, -1920
	addi	t4, a5, -1408
	addi	t5, a5, -1344
	addi	t6, a5, -704
	slli	s0, a1, 10
	addi	a5, a5, -1892
	add	a2, a2, s2
	add	a4, a0, a4
	sw	a4, 120(sp)                     # 4-byte Folded Spill
	add	a7, a7, s2
	slli	a1, a1, 11
	slli	t0, t0, 10
	add	a3, a0, a3
	sw	a3, 104(sp)                     # 4-byte Folded Spill
	addi	t1, t1, 1
	sw	t1, 60(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs3, s10
	fmv.w.x	fs4, s7
	add	t2, s2, t2
	sw	t2, 56(sp)                      # 4-byte Folded Spill
	slli	a3, a6, 2
	add	t4, s2, t4
	sw	t4, 176(sp)                     # 4-byte Folded Spill
	add	t5, s2, t5
	sw	t5, 84(sp)                      # 4-byte Folded Spill
	slli	a6, a6, 1
	add	s0, s0, s2
	sw	a0, 4(sp)                       # 4-byte Folded Spill
	add	a4, a0, a5
	add	a2, a2, a5
	add	a5, a7, a5
	add	a1, a1, s2
	add	a3, s2, a3
	add	a0, s2, a6
	addi	a6, s0, 512
	sw	a6, 80(sp)                      # 4-byte Folded Spill
	addi	a6, a4, 484
	sw	a6, 48(sp)                      # 4-byte Folded Spill
	addi	a6, a4, 548
	sw	a6, 44(sp)                      # 4-byte Folded Spill
	add	a1, a1, t0
	addi	a6, a4, 612
	sw	a6, 100(sp)                     # 4-byte Folded Spill
	add	a3, a3, t3
	sw	a3, 72(sp)                      # 4-byte Folded Spill
	addi	a3, a4, 1124
	sw	a3, 40(sp)                      # 4-byte Folded Spill
	addi	a3, a5, 1188
	sw	a3, 36(sp)                      # 4-byte Folded Spill
	add	a0, a0, t6
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	addi	a0, a4, 1444
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	addi	a0, a4, 1508
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	lui	a6, 4096
	li	a7, 120
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	addi	a2, a2, 640
	sw	a2, 32(sp)                      # 4-byte Folded Spill
	sw	a1, 76(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 56
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	sw	a0, 0(sp)                       # 4-byte Folded Spill
	slli	a0, a0, 4
	sw	a0, 184(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 16
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	sw	zero, 28(sp)                    # 4-byte Folded Spill
	li	s2, 0
	sw	ra, 128(sp)                     # 4-byte Folded Spill
	lw	t1, 116(sp)                     # 4-byte Folded Reload
	sw	s3, 124(sp)                     # 4-byte Folded Spill
	sw	s9, 160(sp)                     # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
.LBB0_13:                               # %join_stub231
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	addi	s2, s2, 8
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #     Child Loop BB0_47 Depth 2
                                        #     Child Loop BB0_66 Depth 2
                                        #     Child Loop BB0_80 Depth 2
                                        #     Child Loop BB0_85 Depth 2
                                        #     Child Loop BB0_88 Depth 2
                                        #     Child Loop BB0_91 Depth 2
                                        #     Child Loop BB0_93 Depth 2
                                        #     Child Loop BB0_97 Depth 2
                                        #     Child Loop BB0_99 Depth 2
	li	a0, 1024
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 108(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a5, 112(sp)                     # 4-byte Folded Reload
	bge	s2, a0, .LBB0_100
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, t1, a0
	#NO_APP
	#APP
	csrr	a0, 3287
	#NO_APP
	slli	a0, a0, 10
	add	a0, a0, s2
	lw	t6, 56(sp)                      # 4-byte Folded Reload
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_19:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, s5
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a3, ng
	#NO_APP
	srli	t5, a0, 1
	slli	a1, a0, 1
	lw	a2, 148(sp)                     # 4-byte Folded Reload
	sw	a3, 144(sp)                     # 4-byte Folded Spill
	sub	a2, a2, a3
	slli	a3, a0, 2
	andi	a1, a1, 2
	sw	a1, 136(sp)                     # 4-byte Folded Spill
	slli	a1, t5, 8
	andi	a3, a3, 4
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	or	a3, a1, a3
	lw	a1, 80(sp)                      # 4-byte Folded Reload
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
	or	a1, a2, a6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a4, a7, .LBB0_20
# %bb.21:                               #   in Loop: Header=BB0_14 Depth=1
	andi	a3, a0, 1
	slli	t3, t5, 5
	sltiu	a4, s2, 1024
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi1:
	auipc	a2, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_3)
	sw	a0, 172(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a0, %pcrel_hi(.LCPI0_4)
	sw	a0, 168(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a0, %pcrel_hi(.LCPI0_5)
	sw	a0, 164(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a6, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi6:
	auipc	a7, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi7:
	auipc	t0, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi8:
	auipc	t1, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi9:
	auipc	t2, %pcrel_hi(.LCPI0_10)
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	add	t3, a0, t3
	slli	a3, a3, 2
	add	a3, t3, a3
	fsw	ft0, 0(a3)
	fsw	ft2, 8(a3)
	fsw	ft4, 16(a3)
	fsw	ft6, 24(a3)
	fsw	ft1, 64(a3)
	fsw	ft3, 72(a3)
	fsw	ft5, 80(a3)
	fsw	ft7, 88(a3)
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	vx_split_n	a3, s3
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_11)
	lui	a0, 260096
	fmv.w.x	fa5, a0
	lui	a0, 520192
	fmv.w.x	fa4, a0
.Lpcrel_hi11:
	auipc	t4, %pcrel_hi(.LCPI0_0)
	sw	t5, 156(sp)                     # 4-byte Folded Spill
	beqz	s3, .LBB0_57
# %bb.22:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a3, 132(sp)                     # 4-byte Folded Spill
	addi	t6, s2, 2
	addi	s0, s2, 3
	addi	s4, s2, 4
	addi	ra, s2, 5
	addi	s10, s2, 6
	addi	s9, s2, 7
	csrr	t5, tmask
	mv	s7, s11
	lw	s11, 52(sp)                     # 4-byte Folded Reload
	lw	s3, 48(sp)                      # 4-byte Folded Reload
	mv	a5, s7
	j	.LBB0_24
.LBB0_23:                               # %join_stub239
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa3, fa3, fa2
	vx_join	a3
	fmax.s	fa3, fa3, fa1
	add	s7, s7, s6
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	add	s11, s11, a0
	fsw	fa3, 0(s3)
	add	s3, s3, s1
	sltiu	a0, s7, 16
	xori	a0, a0, 1
	vx_pred_n	a0, t5
	bnez	a0, .LBB0_40
.LBB0_24:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s8, 184(sp)                     # 4-byte Folded Reload
	add	s8, s8, s7
	slt	a3, s8, s2
	xori	a3, a3, 1
	and	a0, a4, a3
	vx_split_n	a3, a0
	fmv.s	fa3, fs3
	beqz	a0, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -28(s11)
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa3, fa3, fa2
.LBB0_26:                               # %join_stub246
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a3
	slt	a0, s2, s8
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa1, fs3
	beqz	a0, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -24(s11)
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa1, fa2, fa1
.LBB0_28:                               # %join_stub245
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a3
	slt	a0, s8, t6
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa2, fs3
	beqz	a0, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -20(s11)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa2, fa2, fa0
.LBB0_30:                               # %join_stub244
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	a3
	slt	a0, s8, s0
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa3, fs3
	beqz	a0, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -16(s11)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa3, fa3, fa0
.LBB0_32:                               # %join_stub243
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a3
	slt	a0, s8, s4
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa2, fs3
	beqz	a0, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -12(s11)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa2, fa2, fa0
.LBB0_34:                               # %join_stub242
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	a3
	slt	a0, s8, ra
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa3, fs3
	beqz	a0, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -8(s11)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa3, fa3, fa0
.LBB0_36:                               # %join_stub241
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a3
	slt	a0, s8, s10
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa2, fs3
	beqz	a0, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -4(s11)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa2, fa2, fa0
.LBB0_38:                               # %join_stub240
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa3, fa1, fa3
	vx_join	a3
	slt	a0, s8, s9
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa1, fs3
	beqz	a0, .LBB0_23
# %bb.39:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa1, 0(s11)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa1, fa1, fa0
	j	.LBB0_23
.LBB0_40:                               #   in Loop: Header=BB0_14 Depth=1
	lw	ra, 128(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	csrr	t5, tmask
	lw	t6, 120(sp)                     # 4-byte Folded Reload
	lw	s0, 44(sp)                      # 4-byte Folded Reload
	mv	s11, a5
	mv	s3, a5
	lw	a5, 112(sp)                     # 4-byte Folded Reload
	lw	s9, 160(sp)                     # 4-byte Folded Reload
	lui	s10, 1046528
	j	.LBB0_47
.LBB0_41:                               #   in Loop: Header=BB0_47 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(a0)
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(a0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(a6)
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s10, fa1, rtz
	fcvt.s.w	fa1, s10
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(t2)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	s9
	slti	a0, s10, 128
	xori	a0, a0, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	s9, a0
	beqz	a0, .LBB0_52
# %bb.42:                               #   in Loop: Header=BB0_47 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_43:                               # %join_stub224
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s9
	lw	s9, 160(sp)                     # 4-byte Folded Reload
	lui	s10, 1046528
.LBB0_44:                               # %join_stub225
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s8
.LBB0_45:                               # %join_stub226
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s7
	fmv.s	fa3, fa2
.LBB0_46:                               # %join_stub238
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s4
	fsw	fa3, 0(s0)
	add	s3, s3, s6
	add	s0, s0, s1
	add	t6, t6, s1
	sltiu	a0, s3, 16
	xori	a0, a0, 1
	vx_pred_n	a0, t5
	bnez	a0, .LBB0_56
.LBB0_47:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa3, 0(t6)
	flw	fa2, -64(s0)
	fmax.s	fa2, fa3, fa2
	fsub.s	fa3, fa3, fa2
	feq.s	a0, fa3, fa3
	xori	a0, a0, 1
	vx_split	s4, a0
	bnez	a0, .LBB0_46
# %bb.48:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a0, fa2, fa3
	vx_split	s7, a0
	fmv.s	fa2, fs4
	bnez	a0, .LBB0_45
# %bb.49:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a0, fa3, fa2
	vx_split	s8, a0
	fmv.w.x	fa2, zero
	bnez	a0, .LBB0_44
# %bb.50:                               #   in Loop: Header=BB0_47 Depth=2
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a0)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a0, fa0, fa1
	lui	a3, 258048
	fmv.w.x	fa2, a3
	xor	a0, a0, zero
	snez	a0, a0
	vx_split	s9, a0
	fmv.s	fa0, fa2
	bnez	a0, .LBB0_41
# %bb.51:                               #   in Loop: Header=BB0_47 Depth=2
	lui	a0, 782336
	fmv.w.x	fa0, a0
	j	.LBB0_41
.LBB0_52:                               #   in Loop: Header=BB0_47 Depth=2
	slti	a0, s10, -126
	slli	a3, s10, 23
	vx_split_n	s10, a0
	beqz	a0, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_47 Depth=2
	lui	a0, 309248
	add	a3, a3, a0
	fmv.w.x	fa2, a3
	fmul.s	fa3, fa3, fa2
	lui	a0, 210944
	fmv.w.x	fa2, a0
	fmul.s	fa2, fa3, fa2
	j	.LBB0_55
.LBB0_54:                               #   in Loop: Header=BB0_47 Depth=2
	lui	a0, 260096
	add	a3, a3, a0
	fmv.w.x	fa2, a3
	fmul.s	fa2, fa3, fa2
.LBB0_55:                               # %join_stub223
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s10
	j	.LBB0_43
.LBB0_56:                               # %.loopexit22.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s3, 124(sp)                     # 4-byte Folded Reload
	lw	t5, 156(sp)                     # 4-byte Folded Reload
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	j	.LBB0_58
.LBB0_57:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
.LBB0_58:                               # %join_stub247
                                        #   in Loop: Header=BB0_14 Depth=1
	slli	t5, t5, 3
	sw	t5, 132(sp)                     # 4-byte Folded Spill
	lui	a0, 782336
	fmv.w.x	fa3, a0
	lui	a0, 258048
	fmv.w.x	fa2, a0
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	sltiu	t5, s11, 128
	vx_split_n	t6, t5
	beqz	t5, .LBB0_78
# %bb.59:                               # %.preheader209
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	ra, tmask
	lw	s4, 100(sp)                     # 4-byte Folded Reload
	mv	s0, s11
	j	.LBB0_66
.LBB0_60:                               #   in Loop: Header=BB0_66 Depth=2
	fadd.s	fa0, fa0, ft0
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a0)
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a0)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s10, fa0, rtz
	fcvt.s.w	fa0, s10
	fmadd.s	fa1, fa0, ft0, fa1
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa1, fa0, ft1, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t1)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t2)
	fmadd.s	ft2, fa1, ft3, ft2
	fmadd.s	ft0, fa1, ft2, ft0
	fmadd.s	fa0, fa1, ft0, fa0
	fmadd.s	fa0, fa1, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	s9
	slti	a0, s10, 128
	xori	a0, a0, 1
	fmadd.s	fa0, fa1, fa0, ft0
	fmadd.s	fa0, fa1, fa0, fa2
	fmadd.s	fa0, fa1, fa0, fa5
	fmadd.s	fa1, fa1, fa0, fa5
	vx_split_n	s9, a0
	beqz	a0, .LBB0_73
# %bb.61:                               #   in Loop: Header=BB0_66 Depth=2
	fmul.s	fa1, fa1, fa4
	fadd.s	fa0, fa1, fa1
	lui	s10, 1046528
.LBB0_62:                               # %join_stub228
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s9
	lw	s9, 160(sp)                     # 4-byte Folded Reload
.LBB0_63:                               # %join_stub229
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s8
.LBB0_64:                               # %join_stub230
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s7
	fmv.s	fa1, fa0
.LBB0_65:                               # %join_stub235
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s3
	fsw	fa1, 0(s4)
	add	s0, s0, s6
	add	s4, s4, s1
	sltiu	a0, s0, 128
	xori	a0, a0, 1
	vx_pred_n	a0, ra
	bnez	a0, .LBB0_77
.LBB0_66:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a0, s0, 7
	srli	s3, s0, 3
	or	a0, a0, s2
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	or	a3, s3, a3
	slt	a0, a3, a0
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.w.x	fa1, s10
	beqz	a0, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_66 Depth=2
	flw	fa1, -640(s4)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa1, fa1, fa0
.LBB0_68:                               # %join_stub236
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	a3
	slli	s3, s3, 2
	add	a0, a5, s3
	lw	a3, 176(sp)                     # 4-byte Folded Reload
	add	s3, a3, s3
	flw	fa0, 0(a0)
	flw	ft0, 0(s3)
	fmax.s	fa0, fa0, ft0
	fsub.s	fa1, fa1, fa0
	feq.s	a0, fa1, fa1
	xori	a0, a0, 1
	vx_split	s3, a0
	bnez	a0, .LBB0_65
# %bb.69:                               #   in Loop: Header=BB0_66 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a0, fa0, fa1
	vx_split	s7, a0
	lui	a3, 522240
	fmv.w.x	fa0, a3
	bnez	a0, .LBB0_64
# %bb.70:                               #   in Loop: Header=BB0_66 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a0, fa1, fa0
	vx_split	s8, a0
	fmv.w.x	fa0, zero
	bnez	a0, .LBB0_63
# %bb.71:                               #   in Loop: Header=BB0_66 Depth=2
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a0)
	fmul.s	fa0, fa1, fa0
	fmv.w.x	ft0, zero
	fle.s	a0, ft0, fa0
	xor	a0, a0, zero
	snez	a0, a0
	vx_split	s9, a0
	fmv.s	ft0, fa2
	bnez	a0, .LBB0_60
# %bb.72:                               #   in Loop: Header=BB0_66 Depth=2
	fmv.s	ft0, fa3
	j	.LBB0_60
.LBB0_73:                               #   in Loop: Header=BB0_66 Depth=2
	slti	a0, s10, -126
	slli	a3, s10, 23
	vx_split_n	s10, a0
	beqz	a0, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_66 Depth=2
	lui	a0, 309248
	add	a3, a3, a0
	fmv.w.x	fa0, a3
	fmul.s	fa1, fa1, fa0
	lui	a0, 210944
	fmv.w.x	fa0, a0
	fmul.s	fa0, fa1, fa0
	j	.LBB0_76
.LBB0_75:                               #   in Loop: Header=BB0_66 Depth=2
	lui	a0, 260096
	add	a3, a3, a0
	fmv.w.x	fa0, a3
	fmul.s	fa0, fa1, fa0
.LBB0_76:                               # %join_stub227
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s10
	lui	s10, 1046528
	j	.LBB0_62
.LBB0_77:                               # %.loopexit21.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	ra, 128(sp)                     # 4-byte Folded Reload
	lw	s3, 124(sp)                     # 4-byte Folded Reload
.LBB0_78:                               # %join_stub237
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t6
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	vx_split_n	a0, s3
	lw	t1, 116(sp)                     # 4-byte Folded Reload
	lw	a6, 180(sp)                     # 4-byte Folded Reload
	beqz	s3, .LBB0_81
# %bb.79:                               # %.preheader19.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	lw	a3, 40(sp)                      # 4-byte Folded Reload
	mv	a4, s11
.LBB0_80:                               # %.preheader19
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
	add	a4, a4, s6
	add	a2, a2, a6
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s1
	vx_pred	a5, a1
	bnez	a5, .LBB0_80
.LBB0_81:                               # %join_stub234
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, t1, a0
	#NO_APP
	#APP
	csrr	a0, 3288
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 7
	slli	a1, a1, 10
	add	a1, a1, s2
	lw	t6, 56(sp)                      # 4-byte Folded Reload
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_83:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, s5
	#NO_APP
	vx_split_n	s0, t5
	beqz	t5, .LBB0_87
# %bb.84:                               # %.preheader17.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	s3, tmask
	lw	s4, 100(sp)                     # 4-byte Folded Reload
	lw	s7, 36(sp)                      # 4-byte Folded Reload
	mv	s8, s11
.LBB0_85:                               # %.preheader17
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s4)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s8, s8, s6
	add	s4, s4, s1
	sh	a0, 0(s7)
	add	s7, s7, s9
	sltiu	a0, s8, 128
	vx_pred	a0, s3
	bnez	a0, .LBB0_85
# %bb.86:                               # %.loopexit18.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	ra, 128(sp)                     # 4-byte Folded Reload
	lw	t1, 116(sp)                     # 4-byte Folded Reload
	lw	s3, 124(sp)                     # 4-byte Folded Reload
.LBB0_87:                               # %join_stub233
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	lw	a6, 156(sp)                     # 4-byte Folded Reload
	add	a1, a6, a1
	lw	a4, 136(sp)                     # 4-byte Folded Reload
	slli	a2, a4, 1
	lw	a5, 132(sp)                     # 4-byte Folded Reload
	or	a3, a5, a4
	add	a4, a5, a4
	slli	a5, a5, 1
	slli	a6, a6, 9
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	lw	a7, 144(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a7
	lw	t0, 68(sp)                      # 4-byte Folded Reload
	add	a2, t0, a2
	slli	a3, a3, 1
	slli	a4, a4, 1
	slli	a1, a1, 2
	lw	a7, 140(sp)                     # 4-byte Folded Reload
	or	a7, a6, a7
	add	a2, a2, a5
	add	a3, t0, a3
	add	a4, a4, t0
	lw	a5, 84(sp)                      # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a6, 64(sp)                      # 4-byte Folded Reload
	add	a6, a6, a7
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	add	a7, a1, a7
	li	t0, -16
	lui	t2, 256
	li	t3, 112
.LBB0_88:                               #   Parent Loop BB0_14 Depth=1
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
	or	a1, a0, t2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, ra, s5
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
	bltu	t0, t3, .LBB0_88
# %bb.89:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	vx_split_n	a0, s3
	beqz	s3, .LBB0_94
# %bb.90:                               # %.preheader16.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	mv	a4, s11
	lui	a6, 4096
	li	a7, 120
.LBB0_91:                               # %.preheader16
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, -960(a3)
	add	a4, a4, s6
	add	a2, a2, s1
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s1
	vx_pred	a5, a1
	bnez	a5, .LBB0_91
# %bb.92:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	mv	a4, s11
.LBB0_93:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -960(a3)
	flw	fa4, 0(a2)
	flw	fa3, -384(a3)
	add	a4, a4, s6
	add	a2, a2, s1
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s1
	vx_pred	a5, a1
	bnez	a5, .LBB0_93
	j	.LBB0_95
.LBB0_94:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	lui	a6, 4096
	li	a7, 120
.LBB0_95:                               # %join_stub232
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	vx_split_n	a0, s3
	beqz	s3, .LBB0_12
# %bb.96:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_97:                               # %.preheader
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s6
	add	a2, a2, s1
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s1
	vx_pred	a5, a1
	bnez	a5, .LBB0_97
# %bb.98:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, ra, s5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_99:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s6
	add	a2, a2, s1
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s1
	vx_pred	a5, a1
	bnez	a5, .LBB0_99
	j	.LBB0_13
.LBB0_100:
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_105
# %bb.101:
	#APP
	csrr	a4, 3288
	#NO_APP
	lw	a1, 0(sp)                       # 4-byte Folded Reload
	slli	a1, a1, 11
	lui	a3, 1
	csrr	a2, tmask
	lw	a5, 4(sp)                       # 4-byte Folded Reload
	add	a3, a5, a3
	slli	a4, a4, 7
	li	a5, 2047
	lw	t3, 12(sp)                      # 4-byte Folded Reload
	lw	t4, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_103
.LBB0_102:                              # %join_stub
                                        #   in Loop: Header=BB0_103 Depth=1
	vx_join	a7
	add	s11, s11, s6
	add	a3, a3, s1
	sltu	a6, a5, s11
	vx_pred_n	a6, a2
	bnez	a6, .LBB0_105
.LBB0_103:                              # =>This Inner Loop Header: Depth=1
	srli	t0, s11, 7
	andi	a6, s11, 127
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	or	a7, t0, a7
	or	a6, a6, a4
	slti	a7, a7, 1024
	slti	t1, a6, 128
	and	t1, a7, t1
	vx_split_n	a7, t1
	beqz	t1, .LBB0_102
# %bb.104:                              #   in Loop: Header=BB0_103 Depth=1
	flw	fa5, 0(a3)
	slli	t0, t0, 2
	lw	t1, 24(t3)
	andi	t2, s11, 1920
	add	t0, t4, t0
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
	j	.LBB0_102
.LBB0_105:                              # %join_stub222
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
