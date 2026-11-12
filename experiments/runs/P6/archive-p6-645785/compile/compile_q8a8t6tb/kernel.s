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
	addi	sp, sp, -432
	sw	ra, 428(sp)                     # 4-byte Folded Spill
	sw	a0, 208(sp)
	#APP
	csrr	s8, 3283
	#NO_APP
	#APP
	csrr	s1, 3289
	#NO_APP
	#APP
	csrr	t2, 3295
	#NO_APP
	#APP
	csrr	ra, 3282
	#NO_APP
	#APP
	csrr	s7, 3280
	#NO_APP
	#APP
	csrr	a1, 3281
	#NO_APP
	addi	t1, s7, 256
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
	mv	t6, t2
	#APP
	.insn r4 43, 0, 0, t6, t0, a1, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, t1, ra
	#NO_APP
	addi	a2, t2, 2047
	sltiu	a3, s8, 1024
	vx_split_n	a1, a3
	slli	s5, s1, 2
	sw	a3, 16(sp)                      # 4-byte Folded Spill
	beqz	a3, .LBB0_5
# %bb.3:                                # %.preheader36.preheader
	slli	a3, s8, 2
	add	a3, a3, t2
	addi	a3, a3, 2047
	addi	a3, a3, 1
	csrr	a4, tmask
	mv	a5, s8
.LBB0_4:                                # %.preheader36
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s1
	add	a3, a3, s5
	sltiu	a6, a5, 1024
	vx_pred	a6, a4
	bnez	a6, .LBB0_4
.LBB0_5:                                # %join_stub246
	addi	a2, a2, 1
	sw	a2, 76(sp)                      # 4-byte Folded Spill
	slli	a2, s8, 2
	sw	a2, 192(sp)                     # 4-byte Folded Spill
	vx_join	a1
	li	a1, 3
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	slli	a1, a1, 11
	sltiu	s10, s8, 16
	vx_split_n	a2, s10
	beqz	s10, .LBB0_8
# %bb.6:                                # %.preheader34.preheader
	slli	a4, s8, 2
	csrr	a3, tmask
	add	a4, a4, a1
	add	a4, t2, a4
	lui	a5, 1046528
	mv	a6, s8
.LBB0_7:                                # %.preheader34
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s1
	add	a4, a4, s5
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
.LBB0_8:                                # %join_stub245
	add	s6, t2, a1
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	lui	a2, 2
	addi	a3, a2, -1984
	vx_split_n	a2, s10
	beqz	s10, .LBB0_11
# %bb.9:                                # %.preheader32.preheader
	slli	a4, s8, 2
	add	a4, a1, a4
	add	a4, a4, t2
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, s8
.LBB0_10:                               # %.preheader32
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s1
	add	a4, a4, s5
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub244
	sw	t1, 80(sp)                      # 4-byte Folded Spill
	add	a3, t2, a3
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	vx_join	a2
	sw	zero, 204(sp)                   # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	lui	a2, 2
	slli	a3, s8, 3
	srli	a4, s8, 2
	li	a5, 31
	addi	t0, t0, 1
	sw	t0, 24(sp)                      # 4-byte Folded Spill
	andi	a6, s8, -4
	sw	a6, 72(sp)                      # 4-byte Folded Spill
	slli	t3, s8, 1
	slli	t5, s1, 1
	lw	a6, 192(sp)                     # 4-byte Folded Reload
	add	a6, a6, t2
	slli	a7, s8, 5
	slli	t0, s1, 5
	sw	t0, 164(sp)                     # 4-byte Folded Spill
	fmv.w.x	fs0, zero
	lui	t6, 1046528
	lui	t0, 253952
	lui	s3, 522240
	lui	t1, 524288
	mv	t4, t2
	#APP
	csrr	t2, 3286
	#NO_APP
	addi	s2, a2, -1920
	andi	a3, a3, -32
	addi	s0, a2, -384
	slli	a4, a4, 8
	sw	a4, 200(sp)                     # 4-byte Folded Spill
	addi	a4, a2, -896
	slli	a5, a5, 8
	add	t3, t3, t4
	add	s4, a1, a6
	add	a7, a1, a7
	fmv.w.x	fs1, t0
	addi	t0, a2, 384
	add	a1, a1, t3
	add	s9, a6, t0
	add	t0, t3, t0
	slli	a6, a3, 2
	add	a6, t4, a6
	add	a4, a6, a4
	sw	a4, 68(sp)                      # 4-byte Folded Spill
	addi	a4, a2, -192
	addi	a2, a2, 448
	fmv.w.x	fs2, t6
	fmv.w.x	fs3, s3
	addi	t1, t1, 1
	sw	t1, 20(sp)                      # 4-byte Folded Spill
	add	s2, t4, s2
	add	s0, t4, s0
	add	a5, t4, a5
	sw	a5, 160(sp)                     # 4-byte Folded Spill
	add	a4, t4, a4
	sw	a4, 64(sp)                      # 4-byte Folded Spill
	slli	a3, a3, 1
	add	a7, a7, t4
	sw	t4, 92(sp)                      # 4-byte Folded Spill
	add	a3, t4, a3
	addi	a1, a1, 128
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	add	a2, a3, a2
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 1180
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 1948
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	addi	a1, t0, 64
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	slli	s3, t2, 4
	addi	a1, s4, 1792
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	addi	a1, s4, 1856
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	addi	a1, s4, 1920
	sw	a1, 108(sp)                     # 4-byte Folded Spill
	sw	s4, 112(sp)                     # 4-byte Folded Spill
	addi	a1, s4, 64
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	addi	a1, s9, 320
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	sw	s9, 52(sp)                      # 4-byte Folded Spill
	addi	a1, s9, 384
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	addi	a1, s3, 16
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	sw	s8, 168(sp)                     # 4-byte Folded Spill
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	sw	s7, 188(sp)                     # 4-byte Folded Spill
	sw	s10, 124(sp)                    # 4-byte Folded Spill
	sw	s6, 136(sp)                     # 4-byte Folded Spill
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	sw	t5, 120(sp)                     # 4-byte Folded Spill
	sw	s3, 56(sp)                      # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
.LBB0_13:                               # %join_stub223
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a6
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 8
	sw	a1, 204(sp)                     # 4-byte Folded Spill
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #       Child Loop BB0_26 Depth 3
                                        #     Child Loop BB0_30 Depth 2
                                        #     Child Loop BB0_53 Depth 2
                                        #     Child Loop BB0_72 Depth 2
                                        #     Child Loop BB0_86 Depth 2
                                        #     Child Loop BB0_91 Depth 2
                                        #     Child Loop BB0_95 Depth 2
                                        #       Child Loop BB0_97 Depth 3
                                        #     Child Loop BB0_101 Depth 2
                                        #     Child Loop BB0_103 Depth 2
                                        #     Child Loop BB0_107 Depth 2
                                        #     Child Loop BB0_109 Depth 2
	li	a1, 17
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	bge	a2, a1, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 116(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	lw	t2, 92(sp)                      # 4-byte Folded Reload
	lw	a2, 204(sp)                     # 4-byte Folded Reload
	bge	a2, a1, .LBB0_110
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	sltiu	a1, s8, 512
	vx_split_n	t1, a1
	beqz	a1, .LBB0_22
# %bb.18:                               # %.preheader30.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	mv	a3, s8
	j	.LBB0_20
.LBB0_19:                               # %join_stub242
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	a4
	sh	a5, 0(a2)
	add	a3, a3, s1
	add	a2, a2, t5
	sltiu	a4, a3, 512
	xori	a4, a4, 1
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_22
.LBB0_20:                               # %.preheader30
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a5, 0
	andi	a4, a3, 7
	lw	a6, 204(sp)                     # 4-byte Folded Reload
	or	a6, a4, a6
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
	slli	a6, a6, 7
	add	a5, a5, t0
	add	a5, a5, a6
	lh	a5, 0(a5)
	j	.LBB0_19
.LBB0_22:                               # %join_stub243
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t1
	li	a4, 0
	#APP
	.insn r 11, 4, 0, zero, s7, ra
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
.LBB0_23:                               # %join_stub241
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	#APP
	csrr	a2, tid
	#NO_APP
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	or	a1, a0, a1
	slli	a1, a1, 1
	add	a1, t2, a1
	srli	s11, a2, 1
	slli	a3, a2, 1
	andi	s4, a3, 2
	slli	a3, s11, 7
	slli	s9, s4, 1
	add	a4, a1, a3
	add	a4, a4, s9
	or	a3, a3, s9
	add	a1, a3, a1
	flw	fs8, 0(a4)
	flw	fs9, 8(a1)
	flw	fs10, 256(a1)
	flw	fs11, 264(a1)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, s0, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	addi	a4, a0, 8
	li	a3, 56
	bgeu	a0, a3, .LBB0_27
.LBB0_24:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_26 Depth 3
	mv	a0, a4
	sltiu	a2, s8, 64
	vx_split_n	a1, a2
	sw	a2, 196(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_23
# %bb.25:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_24 Depth=2
	csrr	a2, tmask
	lw	a3, 192(sp)                     # 4-byte Folded Reload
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
	add	a4, a4, s1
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
	add	a7, s0, a7
	sh	a5, 0(a7)
	vx_pred	a6, a2
	bnez	a6, .LBB0_26
	j	.LBB0_23
.LBB0_27:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a1, 184(sp)                     # 4-byte Folded Spill
	andi	a4, a2, 1
	slli	a2, s11, 5
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a3, %pcrel_hi(.LCPI0_2)
	sw	a3, 176(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a3, %pcrel_hi(.LCPI0_3)
	sw	a3, 156(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a3, %pcrel_hi(.LCPI0_4)
	sw	a3, 152(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a3, %pcrel_hi(.LCPI0_5)
	sw	a3, 148(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a3, %pcrel_hi(.LCPI0_6)
	sw	a3, 144(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	a3, %pcrel_hi(.LCPI0_7)
	sw	a3, 140(sp)                     # 4-byte Folded Spill
.Lpcrel_hi8:
	auipc	t0, %pcrel_hi(.LCPI0_8)
	lw	a3, 68(sp)                      # 4-byte Folded Reload
	add	a2, a3, a2
	sw	a4, 180(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 2
	sw	a4, 132(sp)                     # 4-byte Folded Spill
	add	a2, a2, a4
	fsw	ft0, 0(a2)
	fsw	ft2, 8(a2)
	fsw	ft4, 16(a2)
	fsw	ft6, 24(a2)
	fsw	ft1, 64(a2)
	fsw	ft3, 72(a2)
	fsw	ft5, 80(a2)
	fsw	ft7, 88(a2)
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	vx_split_n	a3, s10
.Lpcrel_hi9:
	auipc	t1, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t2, %pcrel_hi(.LCPI0_10)
	lui	a2, 260096
	fmv.w.x	fa5, a2
	lui	a2, 520192
	fmv.w.x	fa4, a2
	beqz	s10, .LBB0_63
# %bb.28:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a3, 128(sp)                     # 4-byte Folded Spill
	lw	a2, 204(sp)                     # 4-byte Folded Reload
	addi	a3, a2, 1
	addi	t4, a2, 2
	addi	t5, a2, 3
	addi	t6, a2, 4
	addi	ra, a2, 5
	addi	s10, a2, 6
	addi	a2, a2, 7
	csrr	t3, tmask
	sltiu	a3, a3, 17
	lw	a4, 44(sp)                      # 4-byte Folded Reload
	lw	a5, 32(sp)                      # 4-byte Folded Reload
	mv	a7, s8
	j	.LBB0_30
.LBB0_29:                               # %join_stub232
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa3, fa3, fa2
	vx_join	a6
	fmax.s	fa3, fa3, fa1
	add	a7, a7, s1
	lw	a6, 164(sp)                     # 4-byte Folded Reload
	add	a4, a4, a6
	fsw	fa3, 0(a5)
	add	a5, a5, s5
	sltiu	a6, a7, 16
	xori	a6, a6, 1
	vx_pred_n	a6, t3
	bnez	a6, .LBB0_46
.LBB0_30:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s7, 204(sp)                     # 4-byte Folded Reload
	sltiu	s6, s7, 17
	add	a6, s3, a7
	slt	s7, a6, s7
	xori	s7, s7, 1
	and	s7, s6, s7
	vx_split_n	s6, s7
	fmv.s	fa3, fs2
	beqz	s7, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa3, -28(a4)
	fmul.s	fa3, fa3, fs1
.LBB0_32:                               # %join_stub239
                                        #   in Loop: Header=BB0_30 Depth=2
	vx_join	s6
	lw	s6, 204(sp)                     # 4-byte Folded Reload
	slt	s6, s6, a6
	and	s7, a3, s6
	vx_split_n	s6, s7
	fmv.s	fa1, fs2
	beqz	s7, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa2, -24(a4)
	fmul.s	fa1, fa2, fs1
.LBB0_34:                               # %join_stub238
                                        #   in Loop: Header=BB0_30 Depth=2
	vx_join	s6
	sltiu	s6, t4, 17
	slt	s7, a6, t4
	xori	s7, s7, 1
	and	s7, s6, s7
	vx_split_n	s6, s7
	fmv.s	fa2, fs2
	beqz	s7, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa2, -20(a4)
	fmul.s	fa2, fa2, fs1
.LBB0_36:                               # %join_stub237
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	s6
	sltiu	s6, t5, 17
	slt	s7, a6, t5
	xori	s7, s7, 1
	and	s7, s6, s7
	vx_split_n	s6, s7
	fmv.s	fa3, fs2
	beqz	s7, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa3, -16(a4)
	fmul.s	fa3, fa3, fs1
.LBB0_38:                               # %join_stub236
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	s6
	sltiu	s6, t6, 17
	slt	s7, a6, t6
	xori	s7, s7, 1
	and	s7, s6, s7
	vx_split_n	s6, s7
	fmv.s	fa2, fs2
	beqz	s7, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa2, -12(a4)
	fmul.s	fa2, fa2, fs1
.LBB0_40:                               # %join_stub235
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	s6
	sltiu	s6, ra, 17
	slt	s7, a6, ra
	xori	s7, s7, 1
	and	s7, s6, s7
	vx_split_n	s6, s7
	fmv.s	fa3, fs2
	beqz	s7, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa3, -8(a4)
	fmul.s	fa3, fa3, fs1
.LBB0_42:                               # %join_stub234
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	s6
	sltiu	s6, s10, 17
	slt	s7, a6, s10
	xori	s7, s7, 1
	and	s7, s6, s7
	vx_split_n	s6, s7
	fmv.s	fa2, fs2
	beqz	s7, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa2, -4(a4)
	fmul.s	fa2, fa2, fs1
.LBB0_44:                               # %join_stub233
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa3, fa1, fa3
	vx_join	s6
	sltiu	s6, a2, 17
	slt	a6, a6, a2
	xori	a6, a6, 1
	and	s6, s6, a6
	vx_split_n	a6, s6
	fmv.s	fa1, fs2
	beqz	s6, .LBB0_29
# %bb.45:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa1, 0(a4)
	fmul.s	fa1, fa1, fs1
	j	.LBB0_29
.LBB0_46:                               #   in Loop: Header=BB0_14 Depth=1
	lw	ra, 172(sp)                     # 4-byte Folded Reload
	lw	s7, 188(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	csrr	a2, tmask
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	mv	a4, s8
	lw	s10, 124(sp)                    # 4-byte Folded Reload
	lw	s6, 136(sp)                     # 4-byte Folded Reload
	j	.LBB0_53
.LBB0_47:                               #   in Loop: Header=BB0_53 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	t4, 156(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(t4)
	lw	t4, 152(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(t4)
	lw	t4, 148(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(t4)
	lw	t4, 144(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(t4)
	fcvt.w.s	t4, fa1, rtz
	fcvt.s.w	fa1, t4
	fmadd.s	fa3, fa1, fa0, fa3
	lw	t5, 140(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(t5)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t2)
	vx_join	t3
	slti	t3, t4, 128
	xori	t5, t3, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	t3, t5
	beqz	t5, .LBB0_58
# %bb.48:                               #   in Loop: Header=BB0_53 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_49:                               # %join_stub216
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	t3
.LBB0_50:                               # %join_stub217
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a7
.LBB0_51:                               # %join_stub218
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a6
	fmv.s	fa3, fa2
.LBB0_52:                               # %join_stub231
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a5
	fsw	fa3, 0(a3)
	add	a4, a4, s1
	add	a3, a3, s5
	sltiu	a5, a4, 16
	xori	a5, a5, 1
	vx_pred_n	a5, a2
	bnez	a5, .LBB0_62
.LBB0_53:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa3, -1856(a3)
	flw	fa2, -64(a3)
	fmax.s	fa2, fa3, fa2
	fsub.s	fa3, fa3, fa2
	feq.s	a5, fa3, fa3
	xori	a6, a5, 1
	vx_split	a5, a6
	bnez	a6, .LBB0_52
# %bb.54:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	a7, fa2, fa3
	vx_split	a6, a7
	fmv.s	fa2, fs3
	bnez	a7, .LBB0_51
# %bb.55:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	t3, fa3, fa2
	vx_split	a7, t3
	fmv.w.x	fa2, zero
	bnez	t3, .LBB0_50
# %bb.56:                               #   in Loop: Header=BB0_53 Depth=2
	lw	t3, 176(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(t3)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	t3, fa0, fa1
	lui	t4, 258048
	fmv.w.x	fa2, t4
	xor	t3, t3, zero
	snez	t4, t3
	vx_split	t3, t4
	fmv.s	fa0, fa2
	bnez	t4, .LBB0_47
# %bb.57:                               #   in Loop: Header=BB0_53 Depth=2
	lui	t4, 782336
	fmv.w.x	fa0, t4
	j	.LBB0_47
.LBB0_58:                               #   in Loop: Header=BB0_53 Depth=2
	slti	t6, t4, -126
	slli	t5, t4, 23
	vx_split_n	t4, t6
	beqz	t6, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_53 Depth=2
	lui	t6, 309248
	add	t5, t5, t6
	fmv.w.x	fa2, t5
	fmul.s	fa3, fa3, fa2
	lui	t5, 210944
	fmv.w.x	fa2, t5
	fmul.s	fa2, fa3, fa2
	j	.LBB0_61
.LBB0_60:                               #   in Loop: Header=BB0_53 Depth=2
	lui	t6, 260096
	add	t5, t5, t6
	fmv.w.x	fa2, t5
	fmul.s	fa2, fa3, fa2
.LBB0_61:                               # %join_stub215
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	t4
	j	.LBB0_49
.LBB0_62:                               # %.loopexit29.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	a3, 128(sp)                     # 4-byte Folded Reload
	j	.LBB0_64
.LBB0_63:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
.LBB0_64:                               # %join_stub240
                                        #   in Loop: Header=BB0_14 Depth=1
	slli	a2, s11, 3
	sw	a2, 128(sp)                     # 4-byte Folded Spill
	lui	a2, 782336
	fmv.w.x	fa3, a2
	lui	a2, 258048
	fmv.w.x	fa2, a2
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	sltiu	t3, s8, 128
	vx_split_n	t4, t3
	beqz	t3, .LBB0_84
# %bb.65:                               # %.preheader27.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	t5, tmask
	lw	t6, 108(sp)                     # 4-byte Folded Reload
	mv	ra, s8
	j	.LBB0_72
.LBB0_66:                               #   in Loop: Header=BB0_72 Depth=2
	fadd.s	fa0, fa0, ft0
	lw	a6, 156(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a6)
	lw	a6, 152(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a6)
	lw	a6, 148(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a6)
	lw	a6, 144(sp)                     # 4-byte Folded Reload
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	a6, fa0, rtz
	fcvt.s.w	fa0, a6
	fmadd.s	fa1, fa0, ft0, fa1
	lw	a7, 140(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(a7)
	fmadd.s	fa1, fa0, ft1, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	ft2, fa1, ft3, ft2
	fmadd.s	ft0, fa1, ft2, ft0
	fmadd.s	fa0, fa1, ft0, fa0
	fmadd.s	fa0, fa1, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t2)
	vx_join	a5
	slti	a5, a6, 128
	xori	a7, a5, 1
	fmadd.s	fa0, fa1, fa0, ft0
	fmadd.s	fa0, fa1, fa0, fa2
	fmadd.s	fa0, fa1, fa0, fa5
	fmadd.s	fa1, fa1, fa0, fa5
	vx_split_n	a5, a7
	beqz	a7, .LBB0_79
# %bb.67:                               #   in Loop: Header=BB0_72 Depth=2
	fmul.s	fa1, fa1, fa4
	fadd.s	fa0, fa1, fa1
.LBB0_68:                               # %join_stub220
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	a5
.LBB0_69:                               # %join_stub221
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	a4
.LBB0_70:                               # %join_stub222
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	a3
	fmv.s	fa1, fa0
.LBB0_71:                               # %join_stub228
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	a2
	fsw	fa1, 0(t6)
	add	ra, ra, s1
	add	t6, t6, s5
	sltiu	a2, ra, 128
	xori	a2, a2, 1
	vx_pred_n	a2, t5
	bnez	a2, .LBB0_83
.LBB0_72:                               # %.preheader27
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a3, ra, 7
	srli	a2, ra, 3
	lw	a4, 204(sp)                     # 4-byte Folded Reload
	or	a3, a3, a4
	or	a4, a2, s3
	slt	a4, a4, a3
	sltiu	a3, a3, 17
	not	a4, a4
	and	a4, a4, a3
	vx_split_n	a3, a4
	lui	a5, 1046528
	fmv.w.x	fa1, a5
	beqz	a4, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_72 Depth=2
	flw	fa1, -768(t6)
	fmul.s	fa1, fa1, fs1
.LBB0_74:                               # %join_stub229
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	a3
	slli	a2, a2, 2
	add	a3, s6, a2
	lw	a4, 160(sp)                     # 4-byte Folded Reload
	add	a2, a4, a2
	flw	fa0, 0(a3)
	flw	ft0, 0(a2)
	fmax.s	fa0, fa0, ft0
	fsub.s	fa1, fa1, fa0
	feq.s	a2, fa1, fa1
	xori	a3, a2, 1
	vx_split	a2, a3
	bnez	a3, .LBB0_71
# %bb.75:                               #   in Loop: Header=BB0_72 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	a4, fa0, fa1
	vx_split	a3, a4
	lui	a5, 522240
	fmv.w.x	fa0, a5
	bnez	a4, .LBB0_70
# %bb.76:                               #   in Loop: Header=BB0_72 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a5, fa1, fa0
	vx_split	a4, a5
	fmv.w.x	fa0, zero
	bnez	a5, .LBB0_69
# %bb.77:                               #   in Loop: Header=BB0_72 Depth=2
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a5)
	fmul.s	fa0, fa1, fa0
	fmv.w.x	ft0, zero
	fle.s	a5, ft0, fa0
	xor	a5, a5, zero
	snez	a6, a5
	vx_split	a5, a6
	fmv.s	ft0, fa2
	bnez	a6, .LBB0_66
# %bb.78:                               #   in Loop: Header=BB0_72 Depth=2
	fmv.s	ft0, fa3
	j	.LBB0_66
.LBB0_79:                               #   in Loop: Header=BB0_72 Depth=2
	slti	s6, a6, -126
	slli	a7, a6, 23
	vx_split_n	a6, s6
	beqz	s6, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_72 Depth=2
	lui	s6, 309248
	add	a7, a7, s6
	fmv.w.x	fa0, a7
	fmul.s	fa1, fa1, fa0
	lui	a7, 210944
	fmv.w.x	fa0, a7
	fmul.s	fa0, fa1, fa0
	lw	s6, 136(sp)                     # 4-byte Folded Reload
	j	.LBB0_82
.LBB0_81:                               #   in Loop: Header=BB0_72 Depth=2
	lui	s6, 260096
	add	a7, a7, s6
	fmv.w.x	fa0, a7
	fmul.s	fa0, fa1, fa0
	lw	s6, 136(sp)                     # 4-byte Folded Reload
.LBB0_82:                               # %join_stub219
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	a6
	j	.LBB0_68
.LBB0_83:                               # %.loopexit28.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	ra, 172(sp)                     # 4-byte Folded Reload
.LBB0_84:                               # %join_stub230
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t4
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	vx_split_n	a0, s10
	lw	a6, 80(sp)                      # 4-byte Folded Reload
	beqz	s10, .LBB0_87
# %bb.85:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	lw	a3, 52(sp)                      # 4-byte Folded Reload
	mv	a4, s8
	lw	a7, 164(sp)                     # 4-byte Folded Reload
.LBB0_86:                               # %.preheader25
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
	add	a4, a4, s1
	add	a2, a2, a7
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_86
.LBB0_87:                               # %join_stub227
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_89
# %bb.88:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a6, a0
	#NO_APP
	#APP
	csrr	a0, 3288
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 6
	slli	a2, a1, 4
	lw	a3, 204(sp)                     # 4-byte Folded Reload
	add	a1, a1, a3
	add	a1, a2, a1
	mv	t6, s2
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_89:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a6, ra
	#NO_APP
	vx_split_n	a0, t3
	beqz	t3, .LBB0_93
# %bb.90:                               # %.preheader23.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	sw	a0, 176(sp)                     # 4-byte Folded Spill
	csrr	s10, tmask
	lw	s6, 108(sp)                     # 4-byte Folded Reload
	lw	s7, 36(sp)                      # 4-byte Folded Reload
	lw	s3, 120(sp)                     # 4-byte Folded Reload
.LBB0_91:                               # %.preheader23
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s6)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s8, s8, s1
	add	s6, s6, s5
	sh	a0, 0(s7)
	add	s7, s7, s3
	sltiu	a0, s8, 128
	vx_pred	a0, s10
	bnez	a0, .LBB0_91
# %bb.92:                               # %.loopexit24.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	ra, 172(sp)                     # 4-byte Folded Reload
	lw	s7, 188(sp)                     # 4-byte Folded Reload
	lw	s3, 56(sp)                      # 4-byte Folded Reload
	lw	a0, 176(sp)                     # 4-byte Folded Reload
.LBB0_93:                               # %join_stub226
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	li	a1, 0
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	add	a2, s11, a2
	lw	t0, 60(sp)                      # 4-byte Folded Reload
	add	a0, t0, s9
	lw	a5, 128(sp)                     # 4-byte Folded Reload
	slli	a3, a5, 1
	or	a4, a5, s4
	add	s4, a5, s4
	slli	s11, s11, 8
	add	a0, a0, a3
	sw	a0, 176(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 1
	slli	a3, s4, 1
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	add	s11, a0, s11
	slli	a5, a2, 8
	slli	a6, a2, 2
	addi	a7, a2, 2
	add	a2, t0, a4
	add	a3, a3, t0
	lw	a4, 132(sp)                     # 4-byte Folded Reload
	add	a4, s11, a4
	add	a5, a0, a5
	lw	t2, 64(sp)                      # 4-byte Folded Reload
	add	a6, t2, a6
	slli	t0, a7, 8
	slli	t1, a7, 2
	add	a7, a0, t0
	add	t0, t2, t1
	addi	t1, a5, 8
	addi	t2, a5, 16
	addi	t3, a5, 24
	addi	t4, a7, 8
	addi	t5, a7, 16
	addi	t6, a7, 24
	j	.LBB0_95
.LBB0_94:                               # %join_stub225
                                        #   in Loop: Header=BB0_95 Depth=2
	fmul.s	ft0, fa3, fa5
	fmul.s	ft1, fa2, fa4
	fmul.s	ft2, fa5, fa1
	fmul.s	ft3, fa4, fa0
	fmul.s	ft4, fa5, ft4
	fmul.s	ft5, fa4, ft5
	fmul.s	ft6, fa5, ft6
	fmul.s	ft7, fa4, ft7
	vx_join	a1
	lw	s7, 188(sp)                     # 4-byte Folded Reload
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	flw	fs9, 8(a2)
	flw	fs10, 32(a3)
	flw	fs11, 40(a3)
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	or	s6, s4, a0
	slli	s6, s6, 2
	add	s6, a4, s6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	fsw	ft0, 0(s6)
	fsw	ft2, 8(s6)
	fsw	ft4, 16(s6)
	fsw	ft6, 24(s6)
	fsw	ft1, 512(s6)
	fsw	ft3, 520(s6)
	fsw	ft5, 528(s6)
	fsw	ft7, 536(s6)
	addi	a1, s4, 8
	li	a0, 56
	bgeu	s4, a0, .LBB0_99
.LBB0_95:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_97 Depth 3
	mv	s4, a1
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	or	a1, a1, a0
	flw	fa5, 0(a6)
	flw	fa4, 0(t0)
	slli	a1, a1, 2
	add	s6, a5, a1
	add	s7, a7, a1
	add	s8, t1, a1
	add	s9, t4, a1
	add	s10, t2, a1
	add	s11, t5, a1
	flw	fa3, 0(s6)
	flw	fa2, 0(s7)
	flw	fa1, 0(s8)
	flw	fa0, 0(s9)
	add	s6, t3, a1
	add	a1, t6, a1
	flw	ft4, 0(s10)
	flw	ft5, 0(s11)
	flw	ft6, 0(s6)
	flw	ft7, 0(a1)
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, a0
	beqz	a0, .LBB0_94
# %bb.96:                               #   in Loop: Header=BB0_95 Depth=2
	slli	s9, s4, 1
	add	s9, s2, s9
	csrr	s10, tmask
	lw	s11, 192(sp)                    # 4-byte Folded Reload
	lw	ra, 168(sp)                     # 4-byte Folded Reload
.LBB0_97:                               #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_95 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	a0, ra, 3
	andi	s7, ra, 7
	slli	s8, s7, 1
	slli	s6, a0, 7
	or	s6, s6, s8
	andi	s8, a0, 4
	srli	s7, s7, 1
	or	s7, s8, s7
	andi	s8, s11, 4
	add	ra, ra, s1
	add	s11, s11, s5
	andi	a0, a0, 3
	or	a0, s8, a0
	sltiu	s8, ra, 64
	add	s6, s9, s6
	slli	s7, s7, 3
	lh	s6, 0(s6)
	or	a0, s7, a0
	slli	a0, a0, 1
	add	a0, s0, a0
	sh	s6, 0(a0)
	vx_pred	s8, s10
	bnez	s8, .LBB0_97
# %bb.98:                               # %.loopexit17.loopexit
                                        #   in Loop: Header=BB0_95 Depth=2
	lw	ra, 172(sp)                     # 4-byte Folded Reload
	j	.LBB0_94
.LBB0_99:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	lw	s10, 124(sp)                    # 4-byte Folded Reload
	vx_split_n	a6, s10
	beqz	s10, .LBB0_104
# %bb.100:                              # %.preheader22.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	lw	a3, 100(sp)                     # 4-byte Folded Reload
	lw	s8, 168(sp)                     # 4-byte Folded Reload
	mv	a4, s8
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	s6, 136(sp)                     # 4-byte Folded Reload
	lw	t5, 120(sp)                     # 4-byte Folded Reload
.LBB0_101:                              # %.preheader22
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, -960(a3)
	add	a4, a4, s1
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_101
# %bb.102:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	csrr	a1, tmask
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	mv	a4, s8
.LBB0_103:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -960(a3)
	flw	fa4, 0(a2)
	flw	fa3, -384(a3)
	add	a4, a4, s1
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_103
	j	.LBB0_105
.LBB0_104:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	s8, 168(sp)                     # 4-byte Folded Reload
	lw	s6, 136(sp)                     # 4-byte Folded Reload
	lw	t5, 120(sp)                     # 4-byte Folded Reload
.LBB0_105:                              # %join_stub224
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a6
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	vx_split_n	a6, s10
	beqz	s10, .LBB0_12
# %bb.106:                              # %.preheader20.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	lw	a3, 112(sp)                     # 4-byte Folded Reload
	mv	a4, s8
.LBB0_107:                              # %.preheader20
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_107
# %bb.108:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, ra
	#NO_APP
	csrr	a1, tmask
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	mv	a4, s8
.LBB0_109:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_109
	j	.LBB0_13
.LBB0_110:
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	vx_split_n	t2, a1
	beqz	a1, .LBB0_115
# %bb.111:
	#APP
	csrr	a2, 3288
	#NO_APP
	slli	a1, s8, 2
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	add	a1, a1, a3
	addi	a1, a1, 2047
	addi	a1, a1, 1
	slli	a2, a2, 6
	csrr	a3, tmask
	lw	t3, 12(sp)                      # 4-byte Folded Reload
	j	.LBB0_113
.LBB0_112:                              # %join_stub
                                        #   in Loop: Header=BB0_113 Depth=1
	vx_join	a4
	add	s8, s8, s1
	add	a1, a1, s5
	sltiu	a4, s8, 1024
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_115
.LBB0_113:                              # =>This Inner Loop Header: Depth=1
	srli	a7, s8, 6
	andi	a4, s8, 63
	or	a5, a7, s3
	or	a6, a4, a2
	slti	a4, a5, 17
	slti	t0, a6, 64
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_112
# %bb.114:                              #   in Loop: Header=BB0_113 Depth=1
	flw	fa5, 0(a1)
	slli	a7, a7, 2
	lw	t0, 24(a0)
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
	j	.LBB0_112
.LBB0_115:                              # %join_stub214
	vx_join	t2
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
