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
	addi	sp, sp, -384
	sw	ra, 380(sp)                     # 4-byte Folded Spill
	mv	s10, a0
	sw	a0, 192(sp)
	#APP
	csrr	ra, 3283
	#NO_APP
	#APP
	csrr	s4, 3289
	#NO_APP
	#APP
	csrr	s3, 3295
	#NO_APP
	srli	a1, ra, 11
	slli	a0, ra, 1
	seqz	a2, a1
	vx_split_n	a1, a2
	slli	t6, s4, 1
	sw	a2, 76(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_5
# %bb.1:
	#APP
	csrr	a6, 3287
	#NO_APP
	#APP
	csrr	a5, 3286
	#NO_APP
	add	a2, s3, a0
	csrr	a3, tmask
	lui	a4, 2
	slli	a7, a6, 10
	slli	t0, a5, 4
	slli	a5, a5, 11
	slli	a6, a6, 18
	add	a7, t0, a7
	li	t0, 2047
	mv	t1, ra
	j	.LBB0_3
.LBB0_2:                                # %join_stub190
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	t2
	sh	t3, 0(a2)
	add	t1, t1, s4
	add	a2, a2, t6
	sltu	t2, t0, t1
	vx_pred_n	t2, a3
	bnez	t2, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	t3, 0
	srli	t2, t1, 7
	or	t2, t2, a7
	slt	t4, t2, a4
	vx_split_n	t2, t4
	beqz	t4, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	andi	t3, t1, 127
	lw	t4, 0(s10)
	andi	t5, t1, 1920
	or	t5, t5, a5
	slli	t5, t5, 1
	add	t5, a6, t5
	add	t4, t4, t5
	slli	t3, t3, 1
	add	t3, t4, t3
	lh	t3, 0(t3)
	j	.LBB0_2
.LBB0_5:                                # %join_stub191
	vx_join	a1
	#APP
	csrr	a1, 3280
	#NO_APP
	#APP
	csrr	t5, 3282
	#NO_APP
	sw	a1, 128(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a1, t5
	#NO_APP
	lw	a3, 76(sp)                      # 4-byte Folded Reload
	vx_split_n	a2, a3
	slli	a1, ra, 2
	slli	s8, s4, 2
	beqz	a3, .LBB0_8
# %bb.6:                                # %.preheader35.preheader
	add	a3, a1, s3
	lui	a4, 1
	add	a3, a3, a4
	csrr	a4, tmask
	mv	a5, ra
.LBB0_7:                                # %.preheader35
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s4
	add	a3, a3, s8
	srli	a6, a5, 11
	seqz	a6, a6
	vx_pred	a6, a4
	bnez	a6, .LBB0_7
.LBB0_8:                                # %join_stub189
	vx_join	a2
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a2, t5
	#NO_APP
	lui	a2, 3
	sltiu	a4, ra, 16
	vx_split_n	a3, a4
	sw	a4, 140(sp)                     # 4-byte Folded Spill
	beqz	a4, .LBB0_11
# %bb.9:                                # %.preheader33.preheader
	add	a5, a1, s3
	csrr	a4, tmask
	add	a5, a5, a2
	lui	a6, 1046528
	mv	a7, ra
.LBB0_10:                               # %.preheader33
                                        # =>This Inner Loop Header: Depth=1
	sw	a6, 0(a5)
	add	a7, a7, s4
	add	a5, a5, s8
	sltiu	t0, a7, 16
	vx_pred	t0, a4
	bnez	t0, .LBB0_10
.LBB0_11:                               # %join_stub188
	add	s7, s3, a2
	vx_join	a3
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a2, t5
	#NO_APP
	lui	a2, 3
	addi	s11, a2, 64
	lw	a4, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a3, a4
	beqz	a4, .LBB0_14
# %bb.12:                               # %.preheader31.preheader
	add	a4, a1, s11
	add	a4, s3, a4
	csrr	a5, tmask
	mv	a6, ra
.LBB0_13:                               # %.preheader31
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s4
	add	a4, a4, s8
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_13
.LBB0_14:                               # %join_stub187
	sw	t6, 104(sp)                     # 4-byte Folded Spill
	add	a4, s3, s11
	sw	a4, 20(sp)                      # 4-byte Folded Spill
	vx_join	a3
	li	s9, 0
	lw	s5, 128(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s5, t5
	#NO_APP
	lui	a2, 3
	lui	a4, 4
	add	s6, s11, a0
	add	a0, a1, s3
	slli	a1, ra, 5
	fmv.w.x	fs1, zero
	lui	a5, 260096
	addi	a6, a2, 128
	lui	a3, 3
	addi	a7, a4, -1920
	addi	t0, a4, -1408
	addi	t1, a4, -1344
	addi	t2, a4, -1280
	addi	t3, a4, -1276
	addi	t4, a4, -1272
	sw	t5, 132(sp)                     # 4-byte Folded Spill
	addi	t5, a4, -1268
	addi	t6, a4, -1264
	addi	s0, a4, -1260
	addi	s1, a4, -1256
	addi	s2, a4, -1252
	add	a2, s6, s3
	addi	a4, a4, -1892
	add	a1, a1, s3
	add	s6, a0, a3
	sw	s6, 108(sp)                     # 4-byte Folded Spill
	lui	s6, 1
	add	s6, a0, s6
	sw	s6, 72(sp)                      # 4-byte Folded Spill
	add	s11, a0, s11
	sw	s11, 96(sp)                     # 4-byte Folded Spill
	lui	a3, 1046528
	fmv.w.x	fs2, a3
	lui	a3, 522240
	fmv.w.x	fs3, a3
	lui	a3, 782336
	fmv.w.x	fs4, a3
	lui	a3, 258048
	fmv.w.x	fs5, a3
	fmv.w.x	fs6, a5
	add	a6, s3, a6
	sw	a6, 188(sp)                     # 4-byte Folded Spill
	add	a7, s3, a7
	sw	a7, 160(sp)                     # 4-byte Folded Spill
	add	t0, s3, t0
	add	t1, s3, t1
	add	t2, s3, t2
	add	t3, s3, t3
	add	t4, s3, t4
	sw	t4, 24(sp)                      # 4-byte Folded Spill
	add	a6, s3, t5
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	add	a7, s3, t6
	mv	t6, s5
	add	s0, s3, s0
	add	a3, s3, s1
	mv	s1, t0
	sw	s3, 164(sp)                     # 4-byte Folded Spill
	add	s2, s3, s2
	lui	s3, 1046528
	addi	a2, a2, 64
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	add	a0, a0, a4
	add	a1, a1, a4
	addi	a2, a0, 484
	sw	a2, 48(sp)                      # 4-byte Folded Spill
	addi	a2, a0, 548
	sw	a2, 44(sp)                      # 4-byte Folded Spill
	addi	a2, a0, 612
	sw	a2, 40(sp)                      # 4-byte Folded Spill
	addi	a2, a0, 1124
	sw	a2, 36(sp)                      # 4-byte Folded Spill
	addi	a2, a0, 1188
	sw	a2, 88(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1252
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	slli	a0, ra, 4
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	slli	a0, s4, 4
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	slli	a0, s4, 5
	sw	a0, 172(sp)                     # 4-byte Folded Spill
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 640
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	slli	a0, a0, 4
	sw	a0, 184(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 16
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	sw	s10, 112(sp)                    # 4-byte Folded Spill
	sw	ra, 120(sp)                     # 4-byte Folded Spill
	lw	t4, 104(sp)                     # 4-byte Folded Reload
	sw	s7, 136(sp)                     # 4-byte Folded Spill
	sw	t0, 144(sp)                     # 4-byte Folded Spill
	sw	t1, 180(sp)                     # 4-byte Folded Spill
	sw	t2, 176(sp)                     # 4-byte Folded Spill
	sw	t3, 156(sp)                     # 4-byte Folded Spill
	sw	a6, 152(sp)                     # 4-byte Folded Spill
	sw	a7, 68(sp)                      # 4-byte Folded Spill
	sw	s0, 64(sp)                      # 4-byte Folded Spill
	sw	a3, 60(sp)                      # 4-byte Folded Spill
	sw	s2, 56(sp)                      # 4-byte Folded Spill
	j	.LBB0_17
.LBB0_15:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
.LBB0_16:                               # %join_stub166
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
	addi	s9, s9, 8
.LBB0_17:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_22 Depth 2
                                        #     Child Loop BB0_25 Depth 2
                                        #       Child Loop BB0_26 Depth 3
                                        #     Child Loop BB0_32 Depth 2
                                        #     Child Loop BB0_55 Depth 2
                                        #     Child Loop BB0_74 Depth 2
                                        #     Child Loop BB0_88 Depth 2
                                        #     Child Loop BB0_92 Depth 2
                                        #     Child Loop BB0_97 Depth 2
                                        #     Child Loop BB0_101 Depth 2
                                        #     Child Loop BB0_103 Depth 2
                                        #     Child Loop BB0_107 Depth 2
                                        #     Child Loop BB0_109 Depth 2
	li	a0, 1024
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a0, 100(sp)                     # 4-byte Folded Reload
.LBB0_19:                               #   in Loop: Header=BB0_17 Depth=1
	bge	s9, a0, .LBB0_110
# %bb.20:                               #   in Loop: Header=BB0_17 Depth=1
	sltiu	a1, ra, 1024
	vx_split_n	a0, a1
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	beqz	a1, .LBB0_23
# %bb.21:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	csrr	a3, 3287
	#NO_APP
	lw	a1, 8(s10)
	csrr	a2, tmask
	slli	a3, a3, 10
	or	a3, a3, s9
	lw	a4, 92(sp)                      # 4-byte Folded Reload
	mv	a5, ra
.LBB0_22:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a6, a5, 7
	srli	a7, a5, 2
	or	a6, a6, a3
	andi	a7, a7, -2
	slli	a6, a6, 8
	add	a6, a1, a6
	add	a6, a6, a7
	lh	a6, 0(a6)
	add	a5, a5, s4
	sltiu	a7, a5, 1024
	sh	a6, 0(a4)
	add	a4, a4, t4
	vx_pred	a7, a2
	bnez	a7, .LBB0_22
.LBB0_23:                               # %join_stub186
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
	sltiu	a0, ra, 128
	vx_split_n	s0, a0
	lw	s6, 188(sp)                     # 4-byte Folded Reload
	mv	s11, a0
	beqz	a0, .LBB0_29
# %bb.24:                               # %.preheader28.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	s1, tmask
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	mv	s3, ra
	mv	s5, ra
.LBB0_25:                               # %.preheader28
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_26 Depth 3
	andi	a0, s3, 7
	andi	a1, s2, 1920
	slli	a0, a0, 1
	slli	a1, a1, 1
	add	s6, s6, a0
	lw	s7, 164(sp)                     # 4-byte Folded Reload
	add	s7, s7, a1
	li	s10, 128
	fmv.s	fs7, fs1
.LBB0_26:                               #   Parent Loop BB0_17 Depth=1
                                        #     Parent Loop BB0_25 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lhu	a0, 0(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 0(s6)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmadd.s	fs7, fs0, fa0, fs7
	addi	s10, s10, -1
	addi	s6, s6, 16
	addi	s7, s7, 2
	bnez	s10, .LBB0_26
# %bb.27:                               #   in Loop: Header=BB0_25 Depth=2
	slli	a0, s5, 2
	add	s5, s5, s4
	add	s3, s3, s4
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	add	s2, s2, a1
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	fsw	fs7, 0(a0)
	sltiu	a0, s5, 128
	xori	a0, a0, 1
	vx_pred_n	a0, s1
	lw	s6, 188(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_25
# %bb.28:                               # %.loopexit29.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s10, 112(sp)                    # 4-byte Folded Reload
	lw	t6, 128(sp)                     # 4-byte Folded Reload
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	lw	s7, 136(sp)                     # 4-byte Folded Reload
	lui	s3, 1046528
	lw	s1, 144(sp)                     # 4-byte Folded Reload
.LBB0_29:                               # %join_stub185
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
	lw	a0, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	s2, a0
	sltiu	a4, s9, 1024
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi1:
	auipc	a2, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi2:
	auipc	a3, %pcrel_hi(.LCPI0_3)
	sw	a3, 168(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a3, %pcrel_hi(.LCPI0_4)
	sw	a3, 124(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a5, %pcrel_hi(.LCPI0_5)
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
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_11)
	lui	a3, 520192
	fmv.w.x	fa5, a3
.Lpcrel_hi11:
	auipc	t4, %pcrel_hi(.LCPI0_0)
	lui	s0, 2
	beqz	a0, .LBB0_65
# %bb.30:                               #   in Loop: Header=BB0_17 Depth=1
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	addi	t6, s9, 2
	addi	s5, s9, 3
	addi	s6, s9, 4
	addi	s7, s9, 5
	addi	s1, s9, 6
	addi	ra, s9, 7
	csrr	t5, tmask
	lw	s3, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s10, 120(sp)                    # 4-byte Folded Reload
	j	.LBB0_32
.LBB0_31:                               # %join_stub176
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa4, fa4, fa3
	vx_join	a3
	fmax.s	fa4, fa4, fa2
	add	s10, s10, s4
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	add	s3, s3, a0
	fsw	fa4, 0(s2)
	add	s2, s2, s8
	sltiu	a0, s10, 16
	xori	a0, a0, 1
	vx_pred_n	a0, t5
	bnez	a0, .LBB0_48
.LBB0_32:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s0, 184(sp)                     # 4-byte Folded Reload
	add	s0, s0, s10
	slt	a3, s0, s9
	xori	a3, a3, 1
	and	a0, a4, a3
	vx_split_n	a3, a0
	fmv.s	fa4, fs2
	beqz	a0, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -28(s3)
	flw	fa3, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa4, fa4, fa3
.LBB0_34:                               # %join_stub183
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	a3
	slt	a0, s9, s0
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa2, fs2
	beqz	a0, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -24(s3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa2, fa3, fa2
.LBB0_36:                               # %join_stub182
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	a3
	slt	a0, s0, t6
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa3, fs2
	beqz	a0, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -20(s3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa3, fa3, fa1
.LBB0_38:                               # %join_stub181
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa2, fa4, fa2
	vx_join	a3
	slt	a0, s0, s5
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa4, fs2
	beqz	a0, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -16(s3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa4, fa4, fa1
.LBB0_40:                               # %join_stub180
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a3
	slt	a0, s0, s6
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa3, fs2
	beqz	a0, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -12(s3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa3, fa3, fa1
.LBB0_42:                               # %join_stub179
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa2, fa2, fa4
	vx_join	a3
	slt	a0, s0, s7
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa4, fs2
	beqz	a0, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -8(s3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa4, fa4, fa1
.LBB0_44:                               # %join_stub178
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a3
	slt	a0, s0, s1
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa3, fs2
	beqz	a0, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -4(s3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa3, fa3, fa1
.LBB0_46:                               # %join_stub177
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa4, fa2, fa4
	vx_join	a3
	slt	a0, s0, ra
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.s	fa2, fs2
	beqz	a0, .LBB0_31
# %bb.47:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, 0(s3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa2, fa2, fa1
	j	.LBB0_31
.LBB0_48:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a0, 128(sp)                     # 4-byte Folded Reload
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a3
	#NO_APP
	csrr	t5, tmask
	lw	t6, 108(sp)                     # 4-byte Folded Reload
	lw	s0, 44(sp)                      # 4-byte Folded Reload
	lw	ra, 120(sp)                     # 4-byte Folded Reload
	mv	s1, ra
	lw	s10, 112(sp)                    # 4-byte Folded Reload
	lw	s7, 136(sp)                     # 4-byte Folded Reload
	j	.LBB0_55
.LBB0_49:                               #   in Loop: Header=BB0_55 Depth=2
	fadd.s	fa3, fa3, fa2
	lw	a0, 124(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a0)
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(a6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s7, fa3, rtz
	fcvt.s.w	fa3, s7
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi8)(t1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t2)
	fmadd.s	fa0, fa4, ft0, fa0
	fmadd.s	fa2, fa4, fa0, fa2
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	s6
	slti	a0, s7, 128
	xori	a0, a0, 1
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fs5
	fmadd.s	fa3, fa4, fa3, fs6
	fmadd.s	fa4, fa4, fa3, fs6
	vx_split_n	s6, a0
	beqz	a0, .LBB0_60
# %bb.50:                               #   in Loop: Header=BB0_55 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_51:                               # %join_stub159
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s6
	lw	s7, 136(sp)                     # 4-byte Folded Reload
.LBB0_52:                               # %join_stub160
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s5
.LBB0_53:                               # %join_stub161
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s3
	fmv.s	fa4, fa3
.LBB0_54:                               # %join_stub175
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s2
	fsw	fa4, 0(s0)
	add	s1, s1, s4
	add	s0, s0, s8
	add	t6, t6, s8
	sltiu	a0, s1, 16
	xori	a0, a0, 1
	vx_pred_n	a0, t5
	bnez	a0, .LBB0_64
.LBB0_55:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa4, 0(t6)
	flw	fa3, -64(s0)
	fmax.s	fa3, fa4, fa3
	fsub.s	fa4, fa4, fa3
	feq.s	a0, fa4, fa4
	xori	a0, a0, 1
	vx_split	s2, a0
	bnez	a0, .LBB0_54
# %bb.56:                               #   in Loop: Header=BB0_55 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a0, fa3, fa4
	vx_split	s3, a0
	fmv.s	fa3, fs3
	bnez	a0, .LBB0_53
# %bb.57:                               #   in Loop: Header=BB0_55 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a0, fa4, fa3
	vx_split	s5, a0
	fmv.s	fa3, fs1
	bnez	a0, .LBB0_52
# %bb.58:                               #   in Loop: Header=BB0_55 Depth=2
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a0)
	fmul.s	fa3, fa4, fa3
	fle.s	a0, fs1, fa3
	xor	a0, a0, zero
	snez	a0, a0
	vx_split	s6, a0
	fmv.s	fa2, fs5
	bnez	a0, .LBB0_49
# %bb.59:                               #   in Loop: Header=BB0_55 Depth=2
	fmv.s	fa2, fs4
	j	.LBB0_49
.LBB0_60:                               #   in Loop: Header=BB0_55 Depth=2
	slti	a0, s7, -126
	slli	a3, s7, 23
	vx_split_n	s7, a0
	beqz	a0, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_55 Depth=2
	lui	a0, 309248
	add	a3, a3, a0
	fmv.w.x	fa3, a3
	fmul.s	fa4, fa4, fa3
	lui	a0, 210944
	fmv.w.x	fa3, a0
	fmul.s	fa3, fa4, fa3
	j	.LBB0_63
.LBB0_62:                               #   in Loop: Header=BB0_55 Depth=2
	lui	a0, 260096
	add	a3, a3, a0
	fmv.w.x	fa3, a3
	fmul.s	fa3, fa4, fa3
.LBB0_63:                               # %join_stub158
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s7
	j	.LBB0_51
.LBB0_64:                               # %.loopexit27.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	t6, 128(sp)                     # 4-byte Folded Reload
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	lui	s3, 1046528
	lw	s1, 144(sp)                     # 4-byte Folded Reload
	lui	s0, 2
	lw	s2, 80(sp)                      # 4-byte Folded Reload
	j	.LBB0_66
.LBB0_65:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
	lw	ra, 120(sp)                     # 4-byte Folded Reload
.LBB0_66:                               # %join_stub184
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	s2
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
	vx_split_n	t5, s11
	beqz	s11, .LBB0_86
# %bb.67:                               # %.preheader140
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	t6, tmask
	lw	s5, 40(sp)                      # 4-byte Folded Reload
	mv	s6, ra
	j	.LBB0_74
.LBB0_68:                               #   in Loop: Header=BB0_74 Depth=2
	fadd.s	fa2, fa2, fa1
	lw	a0, 124(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a0)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(a6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s7, fa2, rtz
	fcvt.s.w	fa2, s7
	fmadd.s	fa4, fa2, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(t1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi9)(t2)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	s3
	slti	a0, s7, 128
	xori	a0, a0, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fs6
	fmadd.s	fa4, fa4, fa3, fs6
	vx_split_n	s3, a0
	beqz	a0, .LBB0_81
# %bb.69:                               #   in Loop: Header=BB0_74 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_70:                               # %join_stub163
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s3
	lw	s7, 136(sp)                     # 4-byte Folded Reload
.LBB0_71:                               # %join_stub164
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s2
	lui	s3, 1046528
.LBB0_72:                               # %join_stub165
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s1
	fmv.s	fa4, fa3
	lw	s1, 144(sp)                     # 4-byte Folded Reload
.LBB0_73:                               # %join_stub172
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s0
	fsw	fa4, 0(s5)
	add	s6, s6, s4
	add	s5, s5, s8
	sltiu	a0, s6, 128
	xori	a0, a0, 1
	vx_pred_n	a0, t6
	bnez	a0, .LBB0_85
.LBB0_74:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a0, s6, 7
	srli	s0, s6, 3
	or	a0, a0, s9
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	or	a3, s0, a3
	slt	a0, a3, a0
	xori	a0, a0, 1
	and	a0, a4, a0
	vx_split_n	a3, a0
	fmv.w.x	fa4, s3
	beqz	a0, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_74 Depth=2
	flw	fa4, -640(s5)
	flw	fa3, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa4, fa4, fa3
.LBB0_76:                               # %join_stub173
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	a3
	slli	s0, s0, 2
	add	a0, s7, s0
	add	s0, s1, s0
	flw	fa3, 0(a0)
	flw	fa2, 0(s0)
	fmax.s	fa3, fa3, fa2
	fsub.s	fa4, fa4, fa3
	feq.s	a0, fa4, fa4
	xori	a0, a0, 1
	vx_split	s0, a0
	bnez	a0, .LBB0_73
# %bb.77:                               #   in Loop: Header=BB0_74 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a0, fa3, fa4
	vx_split	s1, a0
	lui	a3, 522240
	fmv.w.x	fa3, a3
	bnez	a0, .LBB0_72
# %bb.78:                               #   in Loop: Header=BB0_74 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a0, fa4, fa3
	vx_split	s2, a0
	fmv.w.x	fa3, zero
	bnez	a0, .LBB0_71
# %bb.79:                               #   in Loop: Header=BB0_74 Depth=2
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a0)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	a0, fa1, fa2
	lui	a3, 258048
	fmv.w.x	fa3, a3
	xor	a0, a0, zero
	snez	a0, a0
	vx_split	s3, a0
	fmv.s	fa1, fa3
	bnez	a0, .LBB0_68
# %bb.80:                               #   in Loop: Header=BB0_74 Depth=2
	lui	a0, 782336
	fmv.w.x	fa1, a0
	j	.LBB0_68
.LBB0_81:                               #   in Loop: Header=BB0_74 Depth=2
	slti	a0, s7, -126
	slli	a3, s7, 23
	vx_split_n	s7, a0
	beqz	a0, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_74 Depth=2
	lui	a0, 309248
	add	a3, a3, a0
	fmv.w.x	fa3, a3
	fmul.s	fa4, fa4, fa3
	lui	a0, 210944
	fmv.w.x	fa3, a0
	fmul.s	fa3, fa4, fa3
	j	.LBB0_84
.LBB0_83:                               #   in Loop: Header=BB0_74 Depth=2
	lui	a0, 260096
	add	a3, a3, a0
	fmv.w.x	fa3, a3
	fmul.s	fa3, fa4, fa3
.LBB0_84:                               # %join_stub162
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s7
	j	.LBB0_70
.LBB0_85:                               # %.loopexit26.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	t6, 128(sp)                     # 4-byte Folded Reload
	lui	s0, 2
.LBB0_86:                               # %join_stub174
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	t5
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	t4, 104(sp)                     # 4-byte Folded Reload
	lw	t1, 180(sp)                     # 4-byte Folded Reload
	lw	t2, 176(sp)                     # 4-byte Folded Reload
	lw	a6, 172(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_89
# %bb.87:                               # %.preheader24.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	mv	a4, ra
.LBB0_88:                               # %.preheader24
                                        #   Parent Loop BB0_17 Depth=1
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
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_88
.LBB0_89:                               # %join_stub171
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
	lw	s11, 116(sp)                    # 4-byte Folded Reload
	vx_split_n	a0, s11
	beqz	s11, .LBB0_95
# %bb.90:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	csrr	a4, 3287
	#NO_APP
	#APP
	csrr	a3, 3288
	#NO_APP
	csrr	a1, tmask
	slli	a2, a4, 10
	slli	a3, a3, 7
	slli	a4, a4, 18
	lw	a5, 92(sp)                      # 4-byte Folded Reload
	mv	a6, ra
	j	.LBB0_92
.LBB0_91:                               # %join_stub169
                                        #   in Loop: Header=BB0_92 Depth=2
	vx_join	t0
	sh	a7, 0(a5)
	add	a6, a6, s4
	add	a5, a5, t4
	sltiu	a7, a6, 1024
	xori	a7, a7, 1
	vx_pred_n	a7, a1
	bnez	a7, .LBB0_94
.LBB0_92:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a7, 0
	srli	t0, a6, 7
	andi	t1, a6, 127
	or	t2, t0, s9
	or	t1, t1, a3
	add	t0, t2, a2
	slt	t0, t0, s0
	slti	t3, t1, 128
	and	t3, t3, t0
	vx_split_n	t0, t3
	beqz	t3, .LBB0_91
# %bb.93:                               #   in Loop: Header=BB0_92 Depth=2
	lw	a7, 16(s10)
	slli	t2, t2, 8
	add	t2, a4, t2
	add	a7, a7, t2
	slli	t1, t1, 1
	add	a7, a7, t1
	lh	a7, 0(a7)
	j	.LBB0_91
.LBB0_94:                               # %.loopexit23.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	t1, 180(sp)                     # 4-byte Folded Reload
	lw	t2, 176(sp)                     # 4-byte Folded Reload
.LBB0_95:                               # %join_stub170
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a0
	beqz	a0, .LBB0_99
# %bb.96:                               # %.preheader21.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	sw	s9, 124(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 168(sp)                     # 4-byte Folded Spill
	lw	s6, 72(sp)                      # 4-byte Folded Reload
	mv	s5, ra
	lw	s11, 24(sp)                     # 4-byte Folded Reload
	lw	s7, 68(sp)                      # 4-byte Folded Reload
	lw	s10, 64(sp)                     # 4-byte Folded Reload
	lw	s2, 60(sp)                      # 4-byte Folded Reload
	lw	s9, 56(sp)                      # 4-byte Folded Reload
.LBB0_97:                               # %.preheader21
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	s1, s5, 7
	flw	fs7, 0(s6)
	slli	a0, s1, 2
	slli	s1, s1, 5
	add	a0, t1, a0
	add	a1, t2, s1
	flw	fs8, 0(a0)
	flw	fa0, 0(a1)
	andi	s0, s5, 127
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	s0, s0, 1
	lw	s3, 188(sp)                     # 4-byte Folded Reload
	add	s3, s3, s0
	lhu	a0, 0(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	add	a0, a0, s1
	flw	fa5, 0(a0)
	fmul.s	fa4, fs0, fa0
	fmadd.s	fs7, fs7, fs8, fa4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 256(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s11, s1
	flw	fa5, 0(a0)
	fmadd.s	fs7, fs0, fa0, fs7
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 512(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	add	a0, a0, s1
	flw	fa5, 0(a0)
	fmadd.s	fs7, fs0, fa0, fs7
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 768(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s7, s1
	flw	fa5, 0(a0)
	fmadd.s	fs7, fs0, fa0, fs7
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 1024(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s10, s1
	flw	fa5, 0(a0)
	fmadd.s	fs7, fs0, fa0, fs7
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 1280(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s2, s1
	flw	fa5, 0(a0)
	fmadd.s	fs7, fs0, fa0, fs7
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 1536(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	s1, s9, s1
	flw	fa5, 0(s1)
	fmadd.s	fs7, fs0, fa0, fs7
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 1792(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lw	t2, 176(sp)                     # 4-byte Folded Reload
	lw	t1, 180(sp)                     # 4-byte Folded Reload
	fmadd.s	fa5, fs0, fa0, fs7
	add	s5, s5, s4
	fsw	fa5, 0(s6)
	add	s6, s6, s8
	srli	a0, s5, 11
	seqz	a0, a0
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	bnez	a0, .LBB0_97
# %bb.98:                               # %.loopexit22.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	ra, 120(sp)                     # 4-byte Folded Reload
	lw	t4, 104(sp)                     # 4-byte Folded Reload
	lw	t6, 128(sp)                     # 4-byte Folded Reload
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	lw	s7, 136(sp)                     # 4-byte Folded Reload
	lw	s10, 112(sp)                    # 4-byte Folded Reload
	lw	s1, 144(sp)                     # 4-byte Folded Reload
	lw	s9, 124(sp)                     # 4-byte Folded Reload
	lui	s3, 1046528
	lw	a1, 116(sp)                     # 4-byte Folded Reload
.LBB0_99:                               # %join_stub168
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_104
# %bb.100:                              # %.preheader20.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	lw	a3, 88(sp)                      # 4-byte Folded Reload
	mv	a4, ra
.LBB0_101:                              # %.preheader20
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, -704(a3)
	add	a4, a4, s4
	add	a2, a2, s8
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_101
# %bb.102:                              #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	lw	a3, 84(sp)                      # 4-byte Folded Reload
	mv	a4, ra
.LBB0_103:                              #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -704(a3)
	flw	fa4, 0(a2)
	flw	fa3, -128(a3)
	add	a4, a4, s4
	add	a2, a2, s8
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_103
	j	.LBB0_105
.LBB0_104:                              #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
.LBB0_105:                              # %join_stub167
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_15
# %bb.106:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	lw	a3, 108(sp)                     # 4-byte Folded Reload
	mv	a4, ra
.LBB0_107:                              # %.preheader
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s4
	add	a2, a2, s8
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_107
# %bb.108:                              #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, t5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	mv	a4, ra
.LBB0_109:                              #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s4
	add	a2, a2, s8
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_109
	j	.LBB0_16
.LBB0_110:
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_115
# %bb.111:
	#APP
	csrr	a4, 3288
	#NO_APP
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	slli	a1, a1, 11
	lui	a3, 1
	csrr	a2, tmask
	lw	a5, 16(sp)                      # 4-byte Folded Reload
	add	a3, a5, a3
	slli	a4, a4, 7
	li	a5, 2047
	lw	t3, 20(sp)                      # 4-byte Folded Reload
	j	.LBB0_113
.LBB0_112:                              # %join_stub
                                        #   in Loop: Header=BB0_113 Depth=1
	vx_join	a7
	add	ra, ra, s4
	add	a3, a3, s8
	sltu	a6, a5, ra
	vx_pred_n	a6, a2
	bnez	a6, .LBB0_115
.LBB0_113:                              # =>This Inner Loop Header: Depth=1
	srli	t0, ra, 7
	andi	a6, ra, 127
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	or	a7, t0, a7
	or	a6, a6, a4
	slti	a7, a7, 1024
	slti	t1, a6, 128
	and	t1, a7, t1
	vx_split_n	a7, t1
	beqz	t1, .LBB0_112
# %bb.114:                              #   in Loop: Header=BB0_113 Depth=1
	flw	fa5, 0(a3)
	slli	t0, t0, 2
	lw	t1, 24(s10)
	andi	t2, ra, 1920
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
	j	.LBB0_112
.LBB0_115:                              # %join_stub157
	vx_join	a0
	lw	ra, 380(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 384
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
