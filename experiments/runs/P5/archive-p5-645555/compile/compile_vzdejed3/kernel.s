	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0                          # -- Begin function attention
.LCPI0_0:
	.word	0x42b17218                      # float 88.7228394
.LCPI0_1:
	.word	0xc2cff1b5                      # float -103.972084
.LCPI0_2:
	.word	0x3fb8aa3b                      # float 1.44269502
.LCPI0_3:
	.word	0xbf317200                      # float -0.693145751
.LCPI0_4:
	.word	0xb5bfbe8e                      # float -1.42860677E-6
.LCPI0_5:
	.word	0x39500d01                      # float 1.98412701E-4
.LCPI0_6:
	.word	0x37d00d01                      # float 2.48015876E-5
.LCPI0_7:
	.word	0x3ab60b61                      # float 0.00138888892
.LCPI0_8:
	.word	0x3c088889                      # float 0.00833333377
.LCPI0_9:
	.word	0x3d2aaaab                      # float 0.0416666679
.LCPI0_10:
	.word	0x3e2aaaab                      # float 0.166666672
	.section	.text.attention,"axR",@progbits
	.globl	attention
	.p2align	2
	.type	attention,@function
attention:                              # @attention
# %bb.0:
	addi	sp, sp, -384
	sw	ra, 380(sp)                     # 4-byte Folded Spill
	mv	s7, a0
	sw	a0, 192(sp)
	#APP
	csrr	s11, 3283
	#NO_APP
	#APP
	csrr	s9, 3289
	#NO_APP
	#APP
	csrr	t5, 3295
	#NO_APP
	sltiu	a2, s11, 1024
	slli	a0, s11, 1
	vx_split_n	a1, a2
	slli	ra, s9, 1
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_5
# %bb.1:
	#APP
	csrr	a5, 3287
	#NO_APP
	#APP
	csrr	a4, 3286
	#NO_APP
	add	a2, t5, a0
	csrr	a3, tmask
	slli	a6, a5, 9
	slli	a7, a4, 4
	slli	a4, a4, 10
	slli	a5, a5, 16
	add	a6, a7, a6
	lui	a7, 1
	mv	t0, s11
	j	.LBB0_3
.LBB0_2:                                # %join_stub192
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	t1
	sh	t2, 0(a2)
	add	t0, t0, s9
	add	a2, a2, ra
	sltiu	t1, t0, 1024
	xori	t1, t1, 1
	vx_pred_n	t1, a3
	bnez	t1, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	t2, 0
	srli	t1, t0, 6
	or	t1, t1, a6
	slt	t3, t1, a7
	vx_split_n	t1, t3
	beqz	t3, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	andi	t2, t0, 63
	lw	t3, 0(s7)
	andi	t4, t0, 960
	or	t4, t4, a4
	slli	t4, t4, 1
	add	t4, a5, t4
	add	t3, t3, t4
	slli	t2, t2, 1
	add	t2, t3, t2
	lh	t2, 0(t2)
	j	.LBB0_2
.LBB0_5:                                # %join_stub193
	vx_join	a1
	#APP
	csrr	t6, 3280
	#NO_APP
	#APP
	csrr	s2, 3282
	#NO_APP
	li	a1, 1
	slli	a1, a1, 11
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a2
	slli	t0, s11, 2
	slli	s1, s9, 2
	beqz	a2, .LBB0_8
# %bb.6:                                # %.preheader35.preheader
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	add	a2, t0, a2
	add	a2, t5, a2
	csrr	a3, tmask
	mv	a4, s11
.LBB0_7:                                # %.preheader35
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s9
	add	a2, a2, s1
	sltiu	a5, a4, 1024
	vx_pred	a5, a3
	bnez	a5, .LBB0_7
.LBB0_8:                                # %join_stub191
	vx_join	a1
	li	a1, 3
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	slli	a1, a1, 11
	sltiu	a3, s11, 16
	vx_split_n	a2, a3
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_11
# %bb.9:                                # %.preheader33.preheader
	add	a4, t0, a1
	csrr	a3, tmask
	add	a4, t5, a4
	lui	a5, 1046528
	mv	a6, s11
.LBB0_10:                               # %.preheader33
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s9
	add	a4, a4, s1
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub190
	add	s5, t5, a1
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	lui	a2, 2
	addi	a3, a2, -1984
	lw	a4, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a4
	beqz	a4, .LBB0_14
# %bb.12:                               # %.preheader31.preheader
	add	a4, a1, t0
	add	a4, a4, t5
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, s11
.LBB0_13:                               # %.preheader31
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s9
	add	a4, a4, s1
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_13
.LBB0_14:                               # %join_stub189
	add	a3, t5, a3
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	vx_join	a2
	li	s8, 0
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	lui	a2, 2
	li	a3, 31
	add	a4, a1, a0
	slli	a0, s11, 3
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	slli	a0, s9, 3
	sw	a0, 164(sp)                     # 4-byte Folded Spill
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	add	t0, t0, t5
	slli	a5, s11, 5
	slli	a6, s9, 5
	fmv.w.x	fs1, zero
	lui	s6, 1046528
	mv	s3, t5
	addi	s10, a2, -1920
	addi	a7, a2, -896
	addi	s4, a2, -384
	addi	t1, a2, -320
	slli	a3, a3, 8
	addi	t2, a2, -252
	addi	t3, a2, -248
	addi	t4, a2, -244
	addi	t5, a2, -240
	sw	t6, 132(sp)                     # 4-byte Folded Spill
	addi	t6, a2, -236
	addi	s0, a2, -232
	sw	s2, 128(sp)                     # 4-byte Folded Spill
	addi	s2, a2, -228
	add	a4, a4, s3
	add	a5, a1, a5
	add	a0, a1, t0
	addi	a1, a2, 256
	lui	a2, 253952
	fmv.w.x	fs2, a2
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	add	a2, t0, a2
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs3, s6
	lui	a2, 522240
	fmv.w.x	fs4, a2
	lui	a2, 782336
	fmv.w.x	fs5, a2
	lui	a2, 258048
	fmv.w.x	fs6, a2
	lui	a2, 260096
	fmv.w.x	fs7, a2
	add	s10, s3, s10
	add	a7, s3, a7
	sw	a7, 160(sp)                     # 4-byte Folded Spill
	add	s4, s3, s4
	sw	s4, 156(sp)                     # 4-byte Folded Spill
	add	t1, s3, t1
	add	a7, s3, a3
	add	t2, s3, t2
	add	t3, s3, t3
	add	t4, s3, t4
	add	a2, s3, t5
	add	a3, s3, t6
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	add	s0, s3, s0
	add	s2, s3, s2
	sw	s2, 144(sp)                     # 4-byte Folded Spill
	lw	t6, 128(sp)                     # 4-byte Folded Reload
	addi	a4, a4, 128
	sw	a4, 88(sp)                      # 4-byte Folded Spill
	sw	s3, 168(sp)                     # 4-byte Folded Spill
	add	a5, a5, s3
	add	t0, t0, a1
	addi	a1, a5, 1180
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	addi	a1, a5, 1820
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	#APP
	csrr	a1, 3286
	#NO_APP
	addi	a4, a0, 1664
	sw	a4, 32(sp)                      # 4-byte Folded Spill
	addi	a4, a0, 1728
	sw	a4, 28(sp)                      # 4-byte Folded Spill
	addi	a4, a0, 1792
	sw	a4, 24(sp)                      # 4-byte Folded Spill
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 64
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	addi	a0, t0, 64
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	sw	t0, 44(sp)                      # 4-byte Folded Spill
	addi	a0, t0, 128
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	sw	a1, 8(sp)                       # 4-byte Folded Spill
	slli	a0, a1, 4
	sw	a0, 188(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 16
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	sw	s7, 124(sp)                     # 4-byte Folded Spill
	sw	s11, 120(sp)                    # 4-byte Folded Spill
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	sw	s5, 136(sp)                     # 4-byte Folded Spill
	sw	a6, 176(sp)                     # 4-byte Folded Spill
	sw	t1, 184(sp)                     # 4-byte Folded Spill
	sw	a7, 180(sp)                     # 4-byte Folded Spill
	sw	t2, 152(sp)                     # 4-byte Folded Spill
	sw	t3, 148(sp)                     # 4-byte Folded Spill
	sw	t4, 56(sp)                      # 4-byte Folded Spill
	sw	s10, 104(sp)                    # 4-byte Folded Spill
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	sw	a3, 48(sp)                      # 4-byte Folded Spill
	sw	s0, 100(sp)                     # 4-byte Folded Spill
	j	.LBB0_17
.LBB0_15:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
.LBB0_16:                               # %join_stub168
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	addi	s8, s8, 8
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
	li	a0, 512
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	bge	a1, a0, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a0, 96(sp)                      # 4-byte Folded Reload
.LBB0_19:                               #   in Loop: Header=BB0_17 Depth=1
	bge	s8, a0, .LBB0_110
# %bb.20:                               #   in Loop: Header=BB0_17 Depth=1
	sltiu	a1, s11, 512
	vx_split_n	a0, a1
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	beqz	a1, .LBB0_23
# %bb.21:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	csrr	a3, 3287
	#NO_APP
	lw	a1, 8(s7)
	csrr	a2, tmask
	slli	a3, a3, 9
	or	a3, a3, s8
	lw	a4, 88(sp)                      # 4-byte Folded Reload
	mv	a5, s11
.LBB0_22:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a6, a5, 7
	srli	a7, a5, 2
	or	a6, a6, a3
	andi	a7, a7, -2
	slli	a6, a6, 7
	add	a6, a1, a6
	add	a6, a6, a7
	lh	a6, 0(a6)
	add	a5, a5, s9
	sltiu	a7, a5, 512
	sh	a6, 0(a4)
	add	a4, a4, ra
	vx_pred	a7, a2
	bnez	a7, .LBB0_22
.LBB0_23:                               # %join_stub188
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	sltiu	a0, s11, 128
	vx_split_n	s0, a0
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_29
# %bb.24:                               # %.preheader28.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	s2, tmask
	lw	s3, 64(sp)                      # 4-byte Folded Reload
	mv	s4, s11
	mv	s5, s11
.LBB0_25:                               # %.preheader28
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_26 Depth 3
	andi	a0, s4, 7
	slli	a1, s3, 1
	slli	a0, a0, 1
	andi	s7, a1, 1920
	add	s6, s10, a0
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	add	s7, a0, s7
	li	s11, 64
	fmv.s	fs8, fs1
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
	fmadd.s	fs8, fs0, fa0, fs8
	addi	s11, s11, -1
	addi	s6, s6, 16
	addi	s7, s7, 2
	bnez	s11, .LBB0_26
# %bb.27:                               #   in Loop: Header=BB0_25 Depth=2
	slli	a0, s5, 2
	add	s5, s5, s9
	add	s4, s4, s9
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	add	s3, s3, a1
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	fsw	fs8, 0(a0)
	sltiu	a0, s5, 128
	xori	a0, a0, 1
	vx_pred_n	a0, s2
	beqz	a0, .LBB0_25
# %bb.28:                               # %.loopexit29.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s7, 124(sp)                     # 4-byte Folded Reload
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	lw	t6, 128(sp)                     # 4-byte Folded Reload
	lw	s5, 136(sp)                     # 4-byte Folded Reload
	lui	s6, 1046528
.LBB0_29:                               # %join_stub187
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	s0, a3
	sltiu	a0, s8, 512
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a2, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a4, %pcrel_hi(.LCPI0_2)
	sw	a4, 172(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a4, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a5, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	a6, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	a7, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t0, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	t1, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	t2, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_10)
	lui	t4, 520192
	fmv.w.x	fa5, t4
	beqz	a3, .LBB0_65
# %bb.30:                               #   in Loop: Header=BB0_17 Depth=1
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	addi	t5, s8, 2
	addi	t6, s8, 3
	addi	s0, s8, 4
	addi	s4, s8, 5
	addi	s5, s8, 6
	addi	s6, s8, 7
	csrr	s11, tmask
	lw	ra, 40(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s7, 120(sp)                     # 4-byte Folded Reload
	j	.LBB0_32
.LBB0_31:                               # %join_stub178
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa4, fa4, fa3
	vx_join	t4
	fmax.s	fa4, fa4, fa2
	add	s7, s7, s9
	lw	a3, 176(sp)                     # 4-byte Folded Reload
	add	ra, ra, a3
	fsw	fa4, 0(s2)
	add	s2, s2, s1
	sltiu	a3, s7, 16
	xori	a3, a3, 1
	vx_pred_n	a3, s11
	bnez	a3, .LBB0_48
.LBB0_32:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s3, 188(sp)                     # 4-byte Folded Reload
	add	s3, s3, s7
	slt	t4, s3, s8
	xori	t4, t4, 1
	and	a3, a0, t4
	vx_split_n	t4, a3
	fmv.s	fa4, fs3
	beqz	a3, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -28(ra)
	fmul.s	fa4, fa4, fs2
.LBB0_34:                               # %join_stub185
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	t4
	slt	a3, s8, s3
	and	a3, a0, a3
	vx_split_n	t4, a3
	fmv.s	fa2, fs3
	beqz	a3, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -24(ra)
	fmul.s	fa2, fa3, fs2
.LBB0_36:                               # %join_stub184
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	t4
	slt	a3, s3, t5
	xori	a3, a3, 1
	and	a3, a0, a3
	vx_split_n	t4, a3
	fmv.s	fa3, fs3
	beqz	a3, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -20(ra)
	fmul.s	fa3, fa3, fs2
.LBB0_38:                               # %join_stub183
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa2, fa4, fa2
	vx_join	t4
	slt	a3, s3, t6
	xori	a3, a3, 1
	and	a3, a0, a3
	vx_split_n	t4, a3
	fmv.s	fa4, fs3
	beqz	a3, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -16(ra)
	fmul.s	fa4, fa4, fs2
.LBB0_40:                               # %join_stub182
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	t4
	slt	a3, s3, s0
	xori	a3, a3, 1
	and	a3, a0, a3
	vx_split_n	t4, a3
	fmv.s	fa3, fs3
	beqz	a3, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -12(ra)
	fmul.s	fa3, fa3, fs2
.LBB0_42:                               # %join_stub181
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa2, fa2, fa4
	vx_join	t4
	slt	a3, s3, s4
	xori	a3, a3, 1
	and	a3, a0, a3
	vx_split_n	t4, a3
	fmv.s	fa4, fs3
	beqz	a3, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -8(ra)
	fmul.s	fa4, fa4, fs2
.LBB0_44:                               # %join_stub180
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	t4
	slt	a3, s3, s5
	xori	a3, a3, 1
	and	a3, a0, a3
	vx_split_n	t4, a3
	fmv.s	fa3, fs3
	beqz	a3, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -4(ra)
	fmul.s	fa3, fa3, fs2
.LBB0_46:                               # %join_stub179
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa4, fa2, fa4
	vx_join	t4
	slt	a3, s3, s6
	xori	a3, a3, 1
	and	a3, a0, a3
	vx_split_n	t4, a3
	fmv.s	fa2, fs3
	beqz	a3, .LBB0_31
# %bb.47:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, 0(ra)
	fmul.s	fa2, fa2, fs2
	j	.LBB0_31
.LBB0_48:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	lw	t4, 128(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a3, t4
	#NO_APP
	csrr	t5, tmask
	lw	t6, 28(sp)                      # 4-byte Folded Reload
	lw	s11, 120(sp)                    # 4-byte Folded Reload
	mv	s0, s11
	lw	s7, 124(sp)                     # 4-byte Folded Reload
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	lw	s5, 136(sp)                     # 4-byte Folded Reload
	lui	s6, 1046528
	j	.LBB0_55
.LBB0_49:                               #   in Loop: Header=BB0_55 Depth=2
	fadd.s	fa3, fa3, fa2
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a4)
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(a6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s6, fa3, rtz
	fcvt.s.w	fa3, s6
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
	vx_join	s5
	slti	a3, s6, 128
	xori	a3, a3, 1
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fs6
	fmadd.s	fa3, fa4, fa3, fs7
	fmadd.s	fa4, fa4, fa3, fs7
	vx_split_n	s5, a3
	beqz	a3, .LBB0_60
# %bb.50:                               #   in Loop: Header=BB0_55 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_51:                               # %join_stub161
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s5
	lw	s5, 136(sp)                     # 4-byte Folded Reload
	lui	s6, 1046528
.LBB0_52:                               # %join_stub162
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s4
.LBB0_53:                               # %join_stub163
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s3
	fmv.s	fa4, fa3
.LBB0_54:                               # %join_stub177
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s2
	fsw	fa4, 0(t6)
	add	s0, s0, s9
	add	t6, t6, s1
	sltiu	a3, s0, 16
	xori	a3, a3, 1
	vx_pred_n	a3, t5
	bnez	a3, .LBB0_64
.LBB0_55:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa4, -1728(t6)
	flw	fa3, -64(t6)
	fmax.s	fa3, fa4, fa3
	fsub.s	fa4, fa4, fa3
	feq.s	a3, fa4, fa4
	xori	a3, a3, 1
	vx_split	s2, a3
	bnez	a3, .LBB0_54
# %bb.56:                               #   in Loop: Header=BB0_55 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a3, fa3, fa4
	vx_split	s3, a3
	fmv.s	fa3, fs4
	bnez	a3, .LBB0_53
# %bb.57:                               #   in Loop: Header=BB0_55 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a3, fa4, fa3
	vx_split	s4, a3
	fmv.s	fa3, fs1
	bnez	a3, .LBB0_52
# %bb.58:                               #   in Loop: Header=BB0_55 Depth=2
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a3)
	fmul.s	fa3, fa4, fa3
	fle.s	a3, fs1, fa3
	xor	a3, a3, zero
	snez	a3, a3
	vx_split	s5, a3
	fmv.s	fa2, fs6
	bnez	a3, .LBB0_49
# %bb.59:                               #   in Loop: Header=BB0_55 Depth=2
	fmv.s	fa2, fs5
	j	.LBB0_49
.LBB0_60:                               #   in Loop: Header=BB0_55 Depth=2
	slti	a3, s6, -126
	slli	t4, s6, 23
	vx_split_n	s6, a3
	beqz	a3, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_55 Depth=2
	lui	a3, 309248
	add	t4, t4, a3
	fmv.w.x	fa3, t4
	fmul.s	fa4, fa4, fa3
	lui	a3, 210944
	fmv.w.x	fa3, a3
	fmul.s	fa3, fa4, fa3
	j	.LBB0_63
.LBB0_62:                               #   in Loop: Header=BB0_55 Depth=2
	lui	a3, 260096
	add	t4, t4, a3
	fmv.w.x	fa3, t4
	fmul.s	fa3, fa4, fa3
.LBB0_63:                               # %join_stub160
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s6
	j	.LBB0_51
.LBB0_64:                               # %.loopexit27.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	lw	t6, 128(sp)                     # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	j	.LBB0_66
.LBB0_65:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	lw	s11, 120(sp)                    # 4-byte Folded Reload
.LBB0_66:                               # %join_stub186
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	s0
	lw	s0, 100(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	lw	a3, 112(sp)                     # 4-byte Folded Reload
	vx_split_n	t4, a3
	beqz	a3, .LBB0_86
# %bb.67:                               # %.preheader142
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	t5, tmask
	lw	t6, 24(sp)                      # 4-byte Folded Reload
	mv	s0, s11
	j	.LBB0_74
.LBB0_68:                               #   in Loop: Header=BB0_74 Depth=2
	fadd.s	fa2, fa2, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a4)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(a6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s6, fa2, rtz
	fcvt.s.w	fa2, s6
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
	vx_join	s5
	slti	a3, s6, 128
	xori	a3, a3, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fs7
	fmadd.s	fa4, fa4, fa3, fs7
	vx_split_n	s5, a3
	beqz	a3, .LBB0_81
# %bb.69:                               #   in Loop: Header=BB0_74 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
	lui	s6, 1046528
.LBB0_70:                               # %join_stub165
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s5
	lw	s5, 136(sp)                     # 4-byte Folded Reload
.LBB0_71:                               # %join_stub166
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s4
.LBB0_72:                               # %join_stub167
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s3
	fmv.s	fa4, fa3
.LBB0_73:                               # %join_stub174
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s2
	fsw	fa4, 0(t6)
	add	s0, s0, s9
	add	t6, t6, s1
	sltiu	a3, s0, 128
	xori	a3, a3, 1
	vx_pred_n	a3, t5
	bnez	a3, .LBB0_85
.LBB0_74:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a3, s0, 7
	srli	s2, s0, 3
	or	a3, a3, s8
	lw	s3, 188(sp)                     # 4-byte Folded Reload
	or	s3, s2, s3
	slt	a3, s3, a3
	xori	a3, a3, 1
	and	a3, a0, a3
	vx_split_n	s3, a3
	fmv.w.x	fa4, s6
	beqz	a3, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_74 Depth=2
	flw	fa4, -640(t6)
	fmul.s	fa4, fa4, fs2
.LBB0_76:                               # %join_stub175
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s3
	slli	s2, s2, 2
	add	a3, s5, s2
	lw	s3, 156(sp)                     # 4-byte Folded Reload
	add	s2, s3, s2
	flw	fa3, 0(a3)
	flw	fa2, 0(s2)
	fmax.s	fa3, fa3, fa2
	fsub.s	fa4, fa4, fa3
	feq.s	a3, fa4, fa4
	xori	a3, a3, 1
	vx_split	s2, a3
	bnez	a3, .LBB0_73
# %bb.77:                               #   in Loop: Header=BB0_74 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a3, fa3, fa4
	vx_split	s3, a3
	lui	s4, 522240
	fmv.w.x	fa3, s4
	bnez	a3, .LBB0_72
# %bb.78:                               #   in Loop: Header=BB0_74 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a3, fa4, fa3
	vx_split	s4, a3
	fmv.w.x	fa3, zero
	bnez	a3, .LBB0_71
# %bb.79:                               #   in Loop: Header=BB0_74 Depth=2
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a3)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	a3, fa1, fa2
	lui	s5, 258048
	fmv.w.x	fa3, s5
	xor	a3, a3, zero
	snez	a3, a3
	vx_split	s5, a3
	fmv.s	fa1, fa3
	bnez	a3, .LBB0_68
# %bb.80:                               #   in Loop: Header=BB0_74 Depth=2
	lui	a3, 782336
	fmv.w.x	fa1, a3
	j	.LBB0_68
.LBB0_81:                               #   in Loop: Header=BB0_74 Depth=2
	slti	a3, s6, -126
	slli	s7, s6, 23
	vx_split_n	s6, a3
	beqz	a3, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_74 Depth=2
	lui	a3, 309248
	add	s7, s7, a3
	fmv.w.x	fa3, s7
	fmul.s	fa4, fa4, fa3
	lui	a3, 210944
	fmv.w.x	fa3, a3
	fmul.s	fa3, fa4, fa3
	j	.LBB0_84
.LBB0_83:                               #   in Loop: Header=BB0_74 Depth=2
	lui	a3, 260096
	add	s7, s7, a3
	fmv.w.x	fa3, s7
	fmul.s	fa3, fa4, fa3
.LBB0_84:                               # %join_stub164
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s6
	lw	s7, 124(sp)                     # 4-byte Folded Reload
	lui	s6, 1046528
	j	.LBB0_70
.LBB0_85:                               # %.loopexit26.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	lw	t6, 128(sp)                     # 4-byte Folded Reload
	lw	s0, 100(sp)                     # 4-byte Folded Reload
.LBB0_86:                               # %join_stub176
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	t4
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	a6, 176(sp)                     # 4-byte Folded Reload
	lw	t1, 184(sp)                     # 4-byte Folded Reload
	lw	a7, 180(sp)                     # 4-byte Folded Reload
	lui	t4, 1
	beqz	a1, .LBB0_89
# %bb.87:                               # %.preheader24.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	mv	a4, s11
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
	add	a4, a4, s9
	add	a2, a2, a6
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s1
	vx_pred	a5, a1
	bnez	a5, .LBB0_88
.LBB0_89:                               # %join_stub173
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_95
# %bb.90:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	csrr	a4, 3287
	#NO_APP
	#APP
	csrr	a3, 3288
	#NO_APP
	csrr	a1, tmask
	slli	a2, a4, 9
	slli	a3, a3, 6
	slli	a4, a4, 16
	lw	a5, 88(sp)                      # 4-byte Folded Reload
	mv	a6, s11
	j	.LBB0_92
.LBB0_91:                               # %join_stub171
                                        #   in Loop: Header=BB0_92 Depth=2
	vx_join	t0
	sh	a7, 0(a5)
	add	a6, a6, s9
	add	a5, a5, ra
	sltiu	a7, a6, 512
	xori	a7, a7, 1
	vx_pred_n	a7, a1
	bnez	a7, .LBB0_94
.LBB0_92:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a7, 0
	srli	t0, a6, 6
	andi	t1, a6, 63
	or	t2, t0, s8
	or	t1, t1, a3
	add	t0, t2, a2
	slt	t0, t0, t4
	slti	t3, t1, 64
	and	t3, t3, t0
	vx_split_n	t0, t3
	beqz	t3, .LBB0_91
# %bb.93:                               #   in Loop: Header=BB0_92 Depth=2
	lw	a7, 16(s7)
	slli	t2, t2, 7
	add	t2, a4, t2
	add	a7, a7, t2
	slli	t1, t1, 1
	add	a7, a7, t1
	lh	a7, 0(a7)
	j	.LBB0_91
.LBB0_94:                               # %.loopexit23.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	t1, 184(sp)                     # 4-byte Folded Reload
	lw	a7, 180(sp)                     # 4-byte Folded Reload
.LBB0_95:                               # %join_stub172
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a0
	beqz	a0, .LBB0_99
# %bb.96:                               # %.preheader21.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	sw	a1, 112(sp)                     # 4-byte Folded Spill
	sw	s8, 116(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 172(sp)                     # 4-byte Folded Spill
	lw	s6, 60(sp)                      # 4-byte Folded Reload
	mv	s5, s11
	lw	s10, 56(sp)                     # 4-byte Folded Reload
	lw	s8, 104(sp)                     # 4-byte Folded Reload
	mv	s3, s0
	lw	s0, 52(sp)                      # 4-byte Folded Reload
	lw	s7, 48(sp)                      # 4-byte Folded Reload
.LBB0_97:                               # %.preheader21
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	s4, s5, 6
	flw	fs8, 0(s6)
	slli	a0, s4, 2
	slli	s4, s4, 5
	add	a0, t1, a0
	add	a1, a7, s4
	flw	fs9, 0(a0)
	flw	fa0, 0(a1)
	andi	s2, s5, 63
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	s2, s2, 1
	add	s11, s8, s2
	lhu	a0, 0(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	add	a0, a0, s4
	flw	fa5, 0(a0)
	fmul.s	fa4, fs0, fa0
	fmadd.s	fs8, fs8, fs9, fa4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 128(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	add	a0, a0, s4
	flw	fa5, 0(a0)
	fmadd.s	fs8, fs0, fa0, fs8
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 256(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s10, s4
	flw	fa5, 0(a0)
	fmadd.s	fs8, fs0, fa0, fs8
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 384(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s0, s4
	flw	fa5, 0(a0)
	fmadd.s	fs8, fs0, fa0, fs8
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 512(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s7, s4
	flw	fa5, 0(a0)
	fmadd.s	fs8, fs0, fa0, fs8
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 640(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s3, s4
	flw	fa5, 0(a0)
	fmadd.s	fs8, fs0, fa0, fs8
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 768(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lw	a0, 144(sp)                     # 4-byte Folded Reload
	add	s4, a0, s4
	flw	fa5, 0(s4)
	fmadd.s	fs8, fs0, fa0, fs8
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 896(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lw	a7, 180(sp)                     # 4-byte Folded Reload
	lw	t1, 184(sp)                     # 4-byte Folded Reload
	fmadd.s	fa5, fs0, fa0, fs8
	add	s5, s5, s9
	fsw	fa5, 0(s6)
	add	s6, s6, s1
	sltiu	a0, s5, 1024
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	bnez	a0, .LBB0_97
# %bb.98:                               # %.loopexit22.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s11, 120(sp)                    # 4-byte Folded Reload
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	lw	t6, 128(sp)                     # 4-byte Folded Reload
	lw	s5, 136(sp)                     # 4-byte Folded Reload
	lui	s6, 1046528
	lw	s7, 124(sp)                     # 4-byte Folded Reload
	lw	s8, 116(sp)                     # 4-byte Folded Reload
	lw	a1, 112(sp)                     # 4-byte Folded Reload
.LBB0_99:                               # %join_stub170
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	s10, 104(sp)                    # 4-byte Folded Reload
	beqz	a1, .LBB0_104
# %bb.100:                              # %.preheader20.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	mv	a4, s11
.LBB0_101:                              # %.preheader20
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, -704(a3)
	add	a4, a4, s9
	add	a2, a2, s1
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s1
	vx_pred	a5, a1
	bnez	a5, .LBB0_101
# %bb.102:                              #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	csrr	a1, tmask
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	lw	a3, 76(sp)                      # 4-byte Folded Reload
	mv	a4, s11
.LBB0_103:                              #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -704(a3)
	flw	fa4, 0(a2)
	flw	fa3, -128(a3)
	add	a4, a4, s9
	add	a2, a2, s1
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s1
	vx_pred	a5, a1
	bnez	a5, .LBB0_103
	j	.LBB0_105
.LBB0_104:                              #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
.LBB0_105:                              # %join_stub169
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_15
# %bb.106:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	mv	a4, s11
.LBB0_107:                              # %.preheader
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s9
	add	a2, a2, s1
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s1
	vx_pred	a5, a1
	bnez	a5, .LBB0_107
# %bb.108:                              #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	csrr	a1, tmask
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	lw	a3, 84(sp)                      # 4-byte Folded Reload
	mv	a4, s11
.LBB0_109:                              #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s9
	add	a2, a2, s1
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s1
	vx_pred	a5, a1
	bnez	a5, .LBB0_109
	j	.LBB0_16
.LBB0_110:
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_115
# %bb.111:
	#APP
	csrr	a3, 3288
	#NO_APP
	lw	a1, 8(sp)                       # 4-byte Folded Reload
	slli	a1, a1, 10
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	lw	a4, 16(sp)                      # 4-byte Folded Reload
	add	a2, a4, a2
	lw	a4, 168(sp)                     # 4-byte Folded Reload
	add	a2, a4, a2
	slli	a3, a3, 6
	csrr	a4, tmask
	lw	t2, 12(sp)                      # 4-byte Folded Reload
	j	.LBB0_113
.LBB0_112:                              # %join_stub
                                        #   in Loop: Header=BB0_113 Depth=1
	vx_join	a6
	add	s11, s11, s9
	add	a2, a2, s1
	sltiu	a5, s11, 1024
	xori	a5, a5, 1
	vx_pred_n	a5, a4
	bnez	a5, .LBB0_115
.LBB0_113:                              # =>This Inner Loop Header: Depth=1
	srli	a7, s11, 6
	andi	a5, s11, 63
	lw	a6, 188(sp)                     # 4-byte Folded Reload
	or	a6, a7, a6
	or	a5, a5, a3
	slti	a6, a6, 512
	slti	t0, a5, 64
	and	t0, a6, t0
	vx_split_n	a6, t0
	beqz	t0, .LBB0_112
# %bb.114:                              #   in Loop: Header=BB0_113 Depth=1
	flw	fa5, 0(a2)
	slli	a7, a7, 2
	lw	t0, 24(s7)
	andi	t1, s11, 960
	add	a7, t2, a7
	or	t1, t1, a1
	flw	fa4, 0(a7)
	#APP
	csrr	a7, 3287
	#NO_APP
	slli	t1, t1, 2
	add	t0, t0, t1
	fdiv.s	fa5, fa5, fa4
	slli	a7, a7, 17
	add	a7, t0, a7
	slli	a5, a5, 2
	add	a5, a7, a5
	fsw	fa5, 0(a5)
	j	.LBB0_112
.LBB0_115:                              # %join_stub159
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
