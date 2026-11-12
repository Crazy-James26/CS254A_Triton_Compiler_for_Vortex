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
	addi	sp, sp, -384
	sw	ra, 380(sp)                     # 4-byte Folded Spill
	sw	a0, 188(sp)
	#APP
	csrr	s11, 3283
	#NO_APP
	#APP
	csrr	s8, 3289
	#NO_APP
	#APP
	csrr	s1, 3295
	#NO_APP
	#APP
	csrr	ra, 3282
	#NO_APP
	#APP
	csrr	s9, 3280
	#NO_APP
	#APP
	csrr	a2, 3281
	#NO_APP
	addi	t2, s9, 256
	slli	a1, t2, 4
	sw	a2, 156(sp)                     # 4-byte Folded Spill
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
	slli	a5, a4, 4
	add	a4, a5, a4
	add	a3, a4, a3
	mv	t6, s1
	#APP
	.insn r4 43, 0, 0, t6, a1, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, t2, ra
	#NO_APP
	srli	a2, s11, 11
	seqz	a4, a2
	vx_split_n	a3, a4
	slli	a2, s11, 2
	slli	s3, s8, 2
	sw	a4, 16(sp)                      # 4-byte Folded Spill
	beqz	a4, .LBB0_5
# %bb.3:                                # %.preheader29.preheader
	add	a4, a2, s1
	lui	a5, 1
	add	a4, a4, a5
	csrr	a5, tmask
	mv	a6, s11
.LBB0_4:                                # %.preheader29
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s8
	add	a4, a4, s3
	srli	a7, a6, 11
	seqz	a7, a7
	vx_pred	a7, a5
	bnez	a7, .LBB0_4
.LBB0_5:                                # %join_stub235
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	lui	a3, 3
	sltiu	t3, s11, 16
	vx_split_n	a4, t3
	beqz	t3, .LBB0_8
# %bb.6:                                # %.preheader27.preheader
	add	a6, a2, s1
	csrr	a5, tmask
	add	a6, a6, a3
	lui	a7, 1046528
	mv	t0, s11
.LBB0_7:                                # %.preheader27
                                        # =>This Inner Loop Header: Depth=1
	sw	a7, 0(a6)
	add	t0, t0, s8
	add	a6, a6, s3
	sltiu	t1, t0, 16
	vx_pred	t1, a5
	bnez	t1, .LBB0_7
.LBB0_8:                                # %join_stub234
	add	s4, s1, a3
	vx_join	a4
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	lui	a3, 3
	addi	a3, a3, 64
	vx_split_n	a4, t3
	beqz	t3, .LBB0_11
# %bb.9:                                # %.preheader25.preheader
	add	a5, a2, a3
	add	a5, s1, a5
	csrr	a6, tmask
	mv	a7, s11
.LBB0_10:                               # %.preheader25
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	add	a7, a7, s8
	add	a5, a5, s3
	sltiu	t0, a7, 16
	vx_pred	t0, a6
	bnez	t0, .LBB0_10
.LBB0_11:                               # %join_stub233
	sw	t3, 128(sp)                     # 4-byte Folded Spill
	sw	t2, 132(sp)                     # 4-byte Folded Spill
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	add	a0, s1, a3
	vx_join	a4
	li	s7, 0
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	lui	a4, 3
	addi	a5, a1, 1
	sw	a5, 24(sp)                      # 4-byte Folded Spill
	slli	a6, s11, 3
	lui	a5, 4
	addi	a1, a1, 2
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	andi	a1, s11, -4
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	addi	a0, a0, 64
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	srli	a1, s11, 2
	add	a0, a2, s1
	slli	a2, s11, 5
	slli	s10, s8, 5
	slli	a7, s11, 1
	li	t0, 5
	lui	t1, 524288
	fmv.w.x	fs0, zero
	lui	s2, 1046528
	lui	s5, 522240
	#APP
	csrr	s6, 3286
	#NO_APP
	addi	t2, a4, 128
	andi	a6, a6, -32
	addi	t3, a5, -1920
	addi	t4, a5, -1408
	addi	t5, a5, -1344
	addi	t6, a5, -704
	slli	s0, a1, 10
	addi	a5, a5, -1892
	add	a2, a2, s1
	add	a4, a0, a4
	sw	a4, 136(sp)                     # 4-byte Folded Spill
	add	a7, a7, s1
	slli	a1, a1, 11
	slli	t0, t0, 10
	add	a3, a0, a3
	sw	a3, 112(sp)                     # 4-byte Folded Spill
	addi	t1, t1, 1
	sw	t1, 64(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs1, s2
	fmv.w.x	fs2, s5
	add	t2, s1, t2
	sw	t2, 60(sp)                      # 4-byte Folded Spill
	slli	a3, a6, 2
	add	t4, s1, t4
	sw	t4, 184(sp)                     # 4-byte Folded Spill
	add	t5, s1, t5
	sw	t5, 88(sp)                      # 4-byte Folded Spill
	slli	a6, a6, 1
	add	s0, s0, s1
	sw	a0, 4(sp)                       # 4-byte Folded Spill
	add	a4, a0, a5
	add	a2, a2, a5
	add	a5, a7, a5
	add	a1, a1, s1
	add	a3, s1, a3
	add	a0, s1, a6
	addi	a6, s0, 512
	sw	a6, 84(sp)                      # 4-byte Folded Spill
	addi	a6, a4, 484
	sw	a6, 52(sp)                      # 4-byte Folded Spill
	addi	a6, a4, 548
	sw	a6, 48(sp)                      # 4-byte Folded Spill
	add	a1, a1, t0
	addi	a6, a4, 612
	sw	a6, 108(sp)                     # 4-byte Folded Spill
	add	a3, a3, t3
	sw	a3, 76(sp)                      # 4-byte Folded Spill
	addi	a3, a4, 1124
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	addi	a3, a5, 1188
	sw	a3, 40(sp)                      # 4-byte Folded Spill
	add	a0, a0, t6
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	addi	a0, a4, 1444
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	addi	a0, a4, 1508
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	slli	s6, s6, 4
	slli	a6, s8, 1
	lui	a7, 4096
	li	t2, 120
	sw	a2, 56(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 640
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 24
	sw	a1, 68(sp)                      # 4-byte Folded Spill
	addi	a0, s6, 16
	sw	a0, 124(sp)                     # 4-byte Folded Spill
	sw	zero, 28(sp)                    # 4-byte Folded Spill
	sw	s11, 120(sp)                    # 4-byte Folded Spill
	sw	ra, 116(sp)                     # 4-byte Folded Spill
	sw	s9, 160(sp)                     # 4-byte Folded Spill
	lw	t1, 132(sp)                     # 4-byte Folded Reload
	lw	t5, 128(sp)                     # 4-byte Folded Reload
	sw	s4, 180(sp)                     # 4-byte Folded Spill
	sw	a6, 36(sp)                      # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
.LBB0_13:                               # %join_stub216
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	addi	s7, s7, 8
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
	li	a0, 17
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 124(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	lui	s0, 1046528
	bge	s7, a0, .LBB0_100
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, t1, a0
	#NO_APP
	#APP
	csrr	a0, 3287
	#NO_APP
	slli	a1, a0, 4
	add	a0, a0, s7
	add	a0, a1, a0
	lw	t6, 60(sp)                      # 4-byte Folded Reload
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
	.insn r 11, 4, 0, zero, t1, ra
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a3, ng
	#NO_APP
	srli	t4, a0, 1
	slli	a1, a0, 1
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	sw	a3, 148(sp)                     # 4-byte Folded Spill
	sub	a2, a2, a3
	slli	a3, a0, 2
	andi	a1, a1, 2
	sw	a1, 140(sp)                     # 4-byte Folded Spill
	slli	a1, t4, 8
	andi	a3, a3, 4
	sw	a3, 144(sp)                     # 4-byte Folded Spill
	or	a3, a1, a3
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	add	a3, a1, a3
	li	a4, -8
	fmv.s	ft0, fs0
	fmv.s	ft1, fs0
	fmv.s	ft2, fs0
	fmv.s	ft3, fs0
	fmv.s	ft4, fs0
	fmv.s	ft5, fs0
	fmv.s	ft6, fs0
	fmv.s	ft7, fs0
.LBB0_20:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -512(a3)
	flw	fs9, -504(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a2, a7
	addi	a4, a4, 8
	addi	a2, a2, 16
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	addi	a3, a3, 16
	bltu	a4, t2, .LBB0_20
# %bb.21:                               #   in Loop: Header=BB0_14 Depth=1
	andi	a2, a0, 1
	slli	a3, t4, 5
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi2:
	auipc	a4, %pcrel_hi(.LCPI0_3)
	sw	a4, 176(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a4, %pcrel_hi(.LCPI0_4)
	sw	a4, 172(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a4, %pcrel_hi(.LCPI0_5)
	sw	a4, 168(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a5, %pcrel_hi(.LCPI0_6)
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
	.insn r 11, 4, 0, zero, s9, ra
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
	sw	t4, 164(sp)                     # 4-byte Folded Spill
	beqz	t5, .LBB0_57
# %bb.22:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a3, 96(sp)                      # 4-byte Folded Spill
	addi	a2, s7, 1
	addi	t5, s7, 2
	addi	t6, s7, 3
	addi	s5, s7, 4
	addi	ra, s7, 5
	addi	s2, s7, 6
	mv	s9, s11
	addi	s11, s7, 7
	csrr	t4, tmask
	sltiu	a2, a2, 17
	lw	s1, 56(sp)                      # 4-byte Folded Reload
	lw	s4, 52(sp)                      # 4-byte Folded Reload
	j	.LBB0_24
.LBB0_23:                               # %join_stub224
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa3, fa3, fa2
	vx_join	a3
	fmax.s	fa3, fa3, fa1
	add	s9, s9, s8
	add	s1, s1, s10
	fsw	fa3, 0(s4)
	add	s4, s4, s3
	sltiu	a3, s9, 16
	xori	a3, a3, 1
	vx_pred_n	a3, t4
	bnez	a3, .LBB0_40
.LBB0_24:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	a3, s7, 17
	add	s0, s6, s9
	slt	a4, s0, s7
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa3, fs1
	beqz	a4, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -28(s1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa3, fa3, fa2
.LBB0_26:                               # %join_stub231
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a3
	slt	a3, s7, s0
	and	a4, a2, a3
	vx_split_n	a3, a4
	fmv.s	fa1, fs1
	beqz	a4, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -24(s1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa1, fa2, fa1
.LBB0_28:                               # %join_stub230
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a3
	sltiu	a3, t5, 17
	slt	a4, s0, t5
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa2, fs1
	beqz	a4, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -20(s1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa2, fa2, fa0
.LBB0_30:                               # %join_stub229
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	a3
	sltiu	a3, t6, 17
	slt	a4, s0, t6
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa3, fs1
	beqz	a4, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -16(s1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa3, fa3, fa0
.LBB0_32:                               # %join_stub228
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a3
	sltiu	a3, s5, 17
	slt	a4, s0, s5
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa2, fs1
	beqz	a4, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -12(s1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa2, fa2, fa0
.LBB0_34:                               # %join_stub227
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	a3
	sltiu	a3, ra, 17
	slt	a4, s0, ra
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa3, fs1
	beqz	a4, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -8(s1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa3, fa3, fa0
.LBB0_36:                               # %join_stub226
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a3
	sltiu	a3, s2, 17
	slt	a4, s0, s2
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa2, fs1
	beqz	a4, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -4(s1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa2, fa2, fa0
.LBB0_38:                               # %join_stub225
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa3, fa1, fa3
	vx_join	a3
	sltiu	a3, s11, 17
	slt	a4, s0, s11
	xori	a4, a4, 1
	and	a4, a3, a4
	vx_split_n	a3, a4
	fmv.s	fa1, fs1
	beqz	a4, .LBB0_23
# %bb.39:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa1, 0(s1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa1, fa1, fa0
	j	.LBB0_23
.LBB0_40:                               #   in Loop: Header=BB0_14 Depth=1
	lw	ra, 116(sp)                     # 4-byte Folded Reload
	lw	s9, 160(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	csrr	a2, tmask
	lw	t4, 136(sp)                     # 4-byte Folded Reload
	lw	t5, 48(sp)                      # 4-byte Folded Reload
	lw	s11, 120(sp)                    # 4-byte Folded Reload
	mv	t6, s11
	lw	s4, 180(sp)                     # 4-byte Folded Reload
	j	.LBB0_47
.LBB0_41:                               #   in Loop: Header=BB0_47 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(a3)
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(a3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s5, fa1, rtz
	fcvt.s.w	fa1, s5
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
	slti	a3, s5, 128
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
.LBB0_43:                               # %join_stub209
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s4
	lw	s4, 180(sp)                     # 4-byte Folded Reload
.LBB0_44:                               # %join_stub210
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s2
.LBB0_45:                               # %join_stub211
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s1
	fmv.s	fa3, fa2
.LBB0_46:                               # %join_stub223
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s0
	fsw	fa3, 0(t5)
	add	t6, t6, s8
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
	fmv.s	fa2, fs2
	bnez	a3, .LBB0_45
# %bb.49:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a3, fa3, fa2
	vx_split	s2, a3
	fmv.w.x	fa2, zero
	bnez	a3, .LBB0_44
# %bb.50:                               #   in Loop: Header=BB0_47 Depth=2
	lw	a3, 176(sp)                     # 4-byte Folded Reload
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
	slti	a4, s5, -126
	slli	a3, s5, 23
	vx_split_n	s5, a4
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
.LBB0_55:                               # %join_stub208
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s5
	j	.LBB0_43
.LBB0_56:                               # %.loopexit24.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lui	s0, 1046528
	lw	t4, 164(sp)                     # 4-byte Folded Reload
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	j	.LBB0_58
.LBB0_57:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	lw	s4, 180(sp)                     # 4-byte Folded Reload
.LBB0_58:                               # %join_stub232
                                        #   in Loop: Header=BB0_14 Depth=1
	slli	s5, t4, 3
	lui	a2, 782336
	fmv.w.x	fa3, a2
	lui	a2, 258048
	fmv.w.x	fa2, a2
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	sltiu	t4, s11, 128
	vx_split_n	t5, t4
	beqz	t4, .LBB0_78
# %bb.59:                               # %.preheader22.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	t6, tmask
	lw	s2, 108(sp)                     # 4-byte Folded Reload
	j	.LBB0_66
.LBB0_60:                               #   in Loop: Header=BB0_66 Depth=2
	fadd.s	fa0, fa0, ft0
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a3)
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a3)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s9, fa0, rtz
	fcvt.s.w	fa0, s9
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
	slti	a3, s9, 128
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
.LBB0_62:                               # %join_stub213
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s4
	lw	s9, 160(sp)                     # 4-byte Folded Reload
	lw	s4, 180(sp)                     # 4-byte Folded Reload
.LBB0_63:                               # %join_stub214
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s1
.LBB0_64:                               # %join_stub215
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s0
	fmv.s	fa1, fa0
	lui	s0, 1046528
.LBB0_65:                               # %join_stub220
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	a2
	fsw	fa1, 0(s2)
	add	s11, s11, s8
	add	s2, s2, s3
	sltiu	a2, s11, 128
	xori	a2, a2, 1
	vx_pred_n	a2, t6
	bnez	a2, .LBB0_77
.LBB0_66:                               # %.preheader22
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a3, s11, 7
	srli	a2, s11, 3
	or	a3, a3, s7
	or	a4, a2, s6
	slt	a4, a4, a3
	sltiu	a3, a3, 17
	not	a4, a4
	and	a4, a4, a3
	vx_split_n	a3, a4
	fmv.w.x	fa1, s0
	beqz	a4, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_66 Depth=2
	flw	fa1, -640(s2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	fmul.s	fa1, fa1, fa0
.LBB0_68:                               # %join_stub221
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	a3
	slli	a2, a2, 2
	add	a3, s4, a2
	lw	a4, 184(sp)                     # 4-byte Folded Reload
	add	a2, a4, a2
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
	lui	a4, 522240
	fmv.w.x	fa0, a4
	bnez	a3, .LBB0_64
# %bb.70:                               #   in Loop: Header=BB0_66 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a3, fa1, fa0
	vx_split	s1, a3
	fmv.w.x	fa0, zero
	bnez	a3, .LBB0_63
# %bb.71:                               #   in Loop: Header=BB0_66 Depth=2
	lw	a3, 176(sp)                     # 4-byte Folded Reload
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
	slti	a4, s9, -126
	slli	a3, s9, 23
	vx_split_n	s9, a4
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
.LBB0_76:                               # %join_stub212
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s9
	j	.LBB0_62
.LBB0_77:                               # %.loopexit23.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s11, 120(sp)                    # 4-byte Folded Reload
.LBB0_78:                               # %join_stub222
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	lw	t5, 128(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, t5
	lw	t1, 132(sp)                     # 4-byte Folded Reload
	beqz	t5, .LBB0_81
# %bb.79:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	mv	a4, s11
.LBB0_80:                               # %.preheader20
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
	add	a4, a4, s8
	add	a2, a2, s10
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_80
.LBB0_81:                               # %join_stub219
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 64(sp)                      # 4-byte Folded Reload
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
	slli	a2, a1, 4
	add	a1, a1, s7
	add	a1, a2, a1
	lw	t6, 60(sp)                      # 4-byte Folded Reload
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_83:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, ra
	#NO_APP
	vx_split_n	s0, t4
	beqz	t4, .LBB0_87
# %bb.84:                               # %.preheader18.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	mv	s9, s11
	sw	s5, 176(sp)                     # 4-byte Folded Spill
	csrr	s1, tmask
	lw	s2, 108(sp)                     # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
.LBB0_85:                               # %.preheader18
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s2)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s9, s9, s8
	add	s2, s2, s3
	sh	a0, 0(s4)
	add	s4, s4, s5
	sltiu	a0, s9, 128
	vx_pred	a0, s1
	bnez	a0, .LBB0_85
# %bb.86:                               # %.loopexit19.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	ra, 116(sp)                     # 4-byte Folded Reload
	lw	s9, 160(sp)                     # 4-byte Folded Reload
	lw	t1, 132(sp)                     # 4-byte Folded Reload
	lw	t5, 128(sp)                     # 4-byte Folded Reload
	lw	s5, 176(sp)                     # 4-byte Folded Reload
.LBB0_87:                               # %join_stub218
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	lw	a5, 164(sp)                     # 4-byte Folded Reload
	add	a1, a5, a1
	lw	a4, 140(sp)                     # 4-byte Folded Reload
	slli	a2, a4, 1
	or	a3, s5, a4
	add	a4, s5, a4
	slli	s5, s5, 1
	slli	a5, a5, 9
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	lw	a6, 148(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a6
	lw	a6, 72(sp)                      # 4-byte Folded Reload
	add	a2, a6, a2
	slli	a3, a3, 1
	slli	a4, a4, 1
	slli	a1, a1, 2
	lw	a7, 144(sp)                     # 4-byte Folded Reload
	or	a7, a5, a7
	add	a2, a2, s5
	add	a3, a6, a3
	add	a4, a4, a6
	lw	a5, 88(sp)                      # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a6, 68(sp)                      # 4-byte Folded Reload
	add	a6, a6, a7
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	add	a7, a1, a7
	li	t0, -8
	li	t2, 120
	lui	t3, 256
.LBB0_88:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(a5)
	flw	fa4, 8(a5)
	flw	fa3, -1048(a6)
	flw	fa2, -1040(a6)
	flw	fa1, -1032(a6)
	flw	fa0, -1024(a6)
	flw	ft1, -24(a6)
	flw	ft3, -16(a6)
	flw	ft5, -8(a6)
	flw	ft7, 0(a6)
	flw	fs9, 8(a3)
	fmul.s	ft0, fa3, fa5
	fmul.s	ft1, ft1, fa4
	fmul.s	ft2, fa5, fa2
	fmul.s	ft3, fa4, ft3
	fmul.s	ft4, fa5, fa1
	fmul.s	ft5, fa4, ft5
	fmul.s	ft6, fa5, fa0
	fmul.s	ft7, fa4, ft7
	flw	fs10, 32(a4)
	flw	fs11, 40(a4)
	or	a1, a0, t3
	addi	t0, t0, 8
	addi	a6, a6, 32
	addi	a0, a0, 128
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	fsw	ft0, -1024(a7)
	fsw	ft2, -1016(a7)
	fsw	ft4, -1008(a7)
	fsw	ft6, -1000(a7)
	fsw	ft1, 0(a7)
	fsw	ft3, 8(a7)
	fsw	ft5, 16(a7)
	fsw	ft7, 24(a7)
	addi	a7, a7, 32
	bltu	t0, t2, .LBB0_88
# %bb.89:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	vx_split_n	a0, t5
	beqz	t5, .LBB0_94
# %bb.90:                               # %.preheader17.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 136(sp)                     # 4-byte Folded Reload
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	mv	a4, s11
	lui	a7, 4096
.LBB0_91:                               # %.preheader17
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, -960(a3)
	add	a4, a4, s8
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_91
# %bb.92:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	csrr	a1, tmask
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	lw	a3, 100(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_93:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -960(a3)
	flw	fa4, 0(a2)
	flw	fa3, -384(a3)
	add	a4, a4, s8
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_93
	j	.LBB0_95
.LBB0_94:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	lui	a7, 4096
.LBB0_95:                               # %join_stub217
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	vx_split_n	a0, t5
	beqz	t5, .LBB0_12
# %bb.96:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	lw	a3, 136(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_97:                               # %.preheader
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s8
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_97
# %bb.98:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, ra
	#NO_APP
	csrr	a1, tmask
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	lw	a3, 112(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_99:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s8
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_99
	j	.LBB0_13
.LBB0_100:
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_105
# %bb.101:
	#APP
	csrr	a3, 3288
	#NO_APP
	lui	a2, 1
	csrr	a1, tmask
	lw	a4, 4(sp)                       # 4-byte Folded Reload
	add	a2, a4, a2
	slli	a3, a3, 7
	li	a4, 2047
	lw	t3, 12(sp)                      # 4-byte Folded Reload
	lw	t4, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_103
.LBB0_102:                              # %join_stub
                                        #   in Loop: Header=BB0_103 Depth=1
	vx_join	a5
	add	s11, s11, s8
	add	a2, a2, s3
	sltu	a5, a4, s11
	vx_pred_n	a5, a1
	bnez	a5, .LBB0_105
.LBB0_103:                              # =>This Inner Loop Header: Depth=1
	srli	t0, s11, 7
	andi	a5, s11, 127
	or	a6, t0, s6
	or	a7, a5, a3
	slti	a5, a6, 17
	slti	t1, a7, 128
	and	t1, a5, t1
	vx_split_n	a5, t1
	beqz	t1, .LBB0_102
# %bb.104:                              #   in Loop: Header=BB0_103 Depth=1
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
	j	.LBB0_102
.LBB0_105:                              # %join_stub207
	vx_join	a0
	lw	ra, 380(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 384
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
