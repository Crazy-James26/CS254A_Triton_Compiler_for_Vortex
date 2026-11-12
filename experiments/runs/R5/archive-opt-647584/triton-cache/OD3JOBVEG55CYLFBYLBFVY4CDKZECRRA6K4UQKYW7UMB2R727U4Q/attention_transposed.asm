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
	addi	sp, sp, -448
	sw	ra, 444(sp)                     # 4-byte Folded Spill
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	sw	a0, 216(sp)
	#APP
	csrr	s9, 3283
	#NO_APP
	#APP
	csrr	s7, 3289
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	#APP
	csrr	s4, 3282
	#NO_APP
	#APP
	csrr	s5, 3280
	#NO_APP
	#APP
	csrr	a2, 3281
	#NO_APP
	addi	t2, s5, 256
	slli	a1, t2, 4
	sw	a2, 52(sp)                      # 4-byte Folded Spill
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
	mv	t6, a0
	#APP
	.insn r4 43, 0, 0, t6, a1, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, t2, s4
	#NO_APP
	sltiu	a4, s9, 1024
	vx_split_n	a3, a4
	slli	a2, s9, 2
	slli	s6, s7, 2
	sw	a4, 24(sp)                      # 4-byte Folded Spill
	beqz	a4, .LBB0_5
# %bb.3:                                # %.preheader30.preheader
	add	a4, a2, a0
	lui	a5, 1
	add	a4, a4, a5
	csrr	a5, tmask
	mv	a6, s9
.LBB0_4:                                # %.preheader30
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s7
	add	a4, a4, s6
	sltiu	a7, a6, 1024
	vx_pred	a7, a5
	bnez	a7, .LBB0_4
.LBB0_5:                                # %join_stub257
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lui	a3, 2
	sltiu	a5, s9, 16
	vx_split_n	a4, a5
	sw	a5, 140(sp)                     # 4-byte Folded Spill
	beqz	a5, .LBB0_9
# %bb.6:                                # %.preheader28.preheader
	add	a6, a2, a0
	csrr	a5, tmask
	add	a6, a6, a3
	lui	a7, 1046528
	mv	t0, s9
.LBB0_7:                                # %.preheader28
                                        # =>This Inner Loop Header: Depth=1
	sw	a7, 0(a6)
	add	t0, t0, s7
	add	a6, a6, s6
	sltiu	t1, t0, 16
	vx_pred	t1, a5
	bnez	t1, .LBB0_7
# %bb.8:                                # %.loopexit29.loopexit
	lw	a5, 140(sp)                     # 4-byte Folded Reload
.LBB0_9:                                # %join_stub256
	add	a3, a0, a3
	sw	a3, 176(sp)                     # 4-byte Folded Spill
	vx_join	a4
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lui	a3, 2
	addi	a3, a3, 64
	vx_split_n	a4, a5
	beqz	a5, .LBB0_12
# %bb.10:                               # %.preheader26.preheader
	add	a5, a2, a3
	add	a5, a0, a5
	csrr	a6, tmask
	mv	a7, s9
.LBB0_11:                               # %.preheader26
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	add	a7, a7, s7
	add	a5, a5, s6
	sltiu	t0, a7, 16
	vx_pred	t0, a6
	bnez	t0, .LBB0_11
.LBB0_12:                               # %join_stub255
	add	t0, a0, a3
	vx_join	a4
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	#APP
	csrr	s11, 3286
	#NO_APP
	sw	s11, 12(sp)                     # 4-byte Folded Spill
	slli	a5, s11, 4
	sw	a5, 212(sp)                     # 4-byte Folded Spill
	addi	a5, a5, 16
	li	a4, 1024
	sw	a5, 108(sp)                     # 4-byte Folded Spill
	bge	a5, a4, .LBB0_14
# %bb.13:
	blez	a5, .LBB0_16
.LBB0_14:
	lw	a4, 52(sp)                      # 4-byte Folded Reload
	bnez	a4, .LBB0_16
# %bb.15:
	lui	a5, 524288
	lui	a6, 2
	addi	a5, a5, 2
	#APP
	.insn r 11, 6, 0, a5, t2, a5
	#NO_APP
	#APP
	csrr	a5, 3287
	#NO_APP
	addi	a7, a1, 1
	addi	t6, a6, 128
	add	t6, a0, t6
	slli	a5, a5, 10
	#APP
	.insn r4 43, 0, 0, t6, a7, a4, a5
	#NO_APP
	lui	a4, 3
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a6, 3288
	#NO_APP
	addi	a7, a1, 2
	addi	t6, a4, 1344
	add	t6, a0, t6
	slli	a6, a6, 6
	#APP
	.insn r4 43, 0, 0, t6, a7, a6, a5
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_16:
	sw	t2, 112(sp)                     # 4-byte Folded Spill
	lui	a4, 2
	addi	a5, a1, 1
	sw	a5, 44(sp)                      # 4-byte Folded Spill
	lui	a5, 3
	addi	a1, a1, 2
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	slli	a6, s9, 3
	andi	a1, s9, -4
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	lui	a7, 4
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	addi	a1, t0, 64
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	srli	t0, s9, 2
	add	s2, a2, a0
	slli	a1, s9, 5
	slli	a2, s9, 1
	li	t1, 9
	lui	t2, 524288
	fmv.w.x	fs2, zero
	lui	s3, 1046528
	lui	s8, 522240
	addi	t3, a4, 128
	addi	t4, a5, 1344
	andi	a6, a6, -32
	addi	t5, a5, 128
	addi	t6, a5, 640
	addi	s0, a5, 704
	addi	a7, a7, -704
	slli	t0, t0, 10
	addi	a5, a5, 156
	add	a4, s2, a4
	sw	a4, 144(sp)                     # 4-byte Folded Spill
	add	a2, a2, a0
	slli	t1, t1, 9
	add	a3, s2, a3
	sw	a3, 136(sp)                     # 4-byte Folded Spill
	addi	t2, t2, 2
	sw	t2, 36(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs3, s3
	fmv.w.x	fs4, s8
	add	t3, a0, t3
	sw	t3, 32(sp)                      # 4-byte Folded Spill
	add	t4, a0, t4
	sw	t4, 28(sp)                      # 4-byte Folded Spill
	slli	a3, a6, 2
	add	t6, a0, t6
	lw	t2, 108(sp)                     # 4-byte Folded Reload
	add	s0, a0, s0
	sw	s0, 96(sp)                      # 4-byte Folded Spill
	slli	a6, a6, 1
	add	t0, t0, a0
	add	a4, s2, a5
	add	a5, a0, a5
	add	a2, a2, a7
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	sw	s2, 8(sp)                       # 4-byte Folded Spill
	add	a2, s2, a7
	mv	s2, t6
	add	a3, a0, a3
	add	a0, a0, a6
	addi	a6, t0, 512
	sw	a6, 92(sp)                      # 4-byte Folded Spill
	addi	a6, a4, 484
	sw	a6, 132(sp)                     # 4-byte Folded Spill
	add	a1, a5, a1
	add	t0, t0, t1
	addi	a6, a4, 548
	sw	a6, 128(sp)                     # 4-byte Folded Spill
	add	a3, a3, t5
	sw	a3, 84(sp)                      # 4-byte Folded Spill
	addi	a3, a4, 612
	sw	a3, 124(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1124
	sw	a3, 60(sp)                      # 4-byte Folded Spill
	addi	a3, a5, 1188
	sw	a3, 80(sp)                      # 4-byte Folded Spill
	add	a0, a0, a7
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 256
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 320
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	slli	s10, s7, 5
	slli	t3, s7, 1
	li	t4, 1023
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 640
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	sw	t0, 88(sp)                      # 4-byte Folded Spill
	addi	a0, t0, 56
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	li	a7, 0
	sw	zero, 48(sp)                    # 4-byte Folded Spill
	li	a6, 0
	lw	t1, 140(sp)                     # 4-byte Folded Reload
	lw	t0, 176(sp)                     # 4-byte Folded Reload
	sw	t6, 208(sp)                     # 4-byte Folded Spill
	j	.LBB0_19
.LBB0_17:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
.LBB0_18:                               # %join_stub238
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	addi	a7, a7, 1
	lw	a6, 168(sp)                     # 4-byte Folded Reload
.LBB0_19:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_28 Depth 2
                                        #     Child Loop BB0_32 Depth 2
                                        #     Child Loop BB0_55 Depth 2
                                        #     Child Loop BB0_74 Depth 2
                                        #     Child Loop BB0_87 Depth 2
                                        #     Child Loop BB0_90 Depth 2
                                        #     Child Loop BB0_93 Depth 2
                                        #     Child Loop BB0_96 Depth 2
                                        #     Child Loop BB0_98 Depth 2
                                        #     Child Loop BB0_102 Depth 2
                                        #     Child Loop BB0_104 Depth 2
	li	a0, 1024
	blt	t4, t2, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_19 Depth=1
	mv	a0, t2
.LBB0_21:                               #   in Loop: Header=BB0_19 Depth=1
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	bge	a6, a0, .LBB0_105
# %bb.22:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a1, s4
	#NO_APP
	li	a0, 1024
	blt	t4, t2, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_19 Depth=1
	mv	a0, t2
.LBB0_24:                               #   in Loop: Header=BB0_19 Depth=1
	addi	a4, a6, 8
	bge	a4, a0, .LBB0_27
# %bb.25:                               #   in Loop: Header=BB0_19 Depth=1
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_19 Depth=1
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a1, a0
	#NO_APP
	andi	a0, a6, 8
	#APP
	csrr	a1, 3287
	#NO_APP
	seqz	a0, a0
	slli	t6, a0, 11
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	add	t6, a2, t6
	slli	a1, a1, 10
	add	a1, a1, a4
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a2, 3288
	#NO_APP
	slli	a0, a0, 10
	lw	t6, 28(sp)                      # 4-byte Folded Reload
	add	t6, t6, a0
	slli	a2, a2, 6
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_27:                               #   in Loop: Header=BB0_19 Depth=1
	sw	a4, 168(sp)                     # 4-byte Folded Spill
	mv	s11, t3
	sw	a7, 172(sp)                     # 4-byte Folded Spill
	andi	a0, a7, 1
	#APP
	csrr	a1, tid
	#NO_APP
	#APP
	csrr	a4, ng
	#NO_APP
	slli	a2, a0, 10
	sw	a2, 160(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 11
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	srli	t6, a1, 1
	slli	a3, a1, 1
	sw	a4, 164(sp)                     # 4-byte Folded Spill
	sub	a2, a0, a4
	andi	a0, a1, 1
	andi	a3, a3, 2
	sw	a3, 152(sp)                     # 4-byte Folded Spill
	slli	a1, t6, 8
	slli	a0, a0, 2
	or	a1, a1, a0
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	sw	a1, 156(sp)                     # 4-byte Folded Spill
	add	a3, a3, a1
	li	a4, -8
	fmv.s	ft0, fs2
	fmv.s	ft1, fs2
	fmv.s	ft2, fs2
	fmv.s	ft3, fs2
	fmv.s	ft4, fs2
	fmv.s	ft5, fs2
	fmv.s	ft6, fs2
	fmv.s	ft7, fs2
	lui	a5, 4096
	li	a7, 120
.LBB0_28:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -512(a3)
	flw	fs9, -504(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a2, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a4, a7, .LBB0_28
# %bb.29:                               #   in Loop: Header=BB0_19 Depth=1
	slli	a4, t6, 5
	sltiu	a1, a6, 1024
.Lpcrel_hi0:
	auipc	a2, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi1:
	auipc	a3, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi2:
	auipc	a5, %pcrel_hi(.LCPI0_3)
	sw	a5, 204(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a5, %pcrel_hi(.LCPI0_4)
	sw	a5, 200(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a5, %pcrel_hi(.LCPI0_5)
	sw	a5, 196(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a5, %pcrel_hi(.LCPI0_6)
	sw	a5, 192(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a5, %pcrel_hi(.LCPI0_7)
	sw	a5, 188(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	a5, %pcrel_hi(.LCPI0_8)
	sw	a5, 184(sp)                     # 4-byte Folded Spill
.Lpcrel_hi8:
	auipc	t2, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi9:
	auipc	t3, %pcrel_hi(.LCPI0_10)
	lw	a5, 84(sp)                      # 4-byte Folded Reload
	add	a4, a5, a4
	add	a0, a4, a0
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	vx_split_n	a4, t1
.Lpcrel_hi10:
	auipc	t4, %pcrel_hi(.LCPI0_11)
	lui	a0, 260096
	fmv.w.x	fa5, a0
	lui	a0, 520192
	fmv.w.x	fa4, a0
.Lpcrel_hi11:
	auipc	t5, %pcrel_hi(.LCPI0_0)
	sw	t6, 180(sp)                     # 4-byte Folded Spill
	beqz	t1, .LBB0_65
# %bb.30:                               #   in Loop: Header=BB0_19 Depth=1
	sw	a4, 148(sp)                     # 4-byte Folded Spill
	addi	a4, a6, 2
	addi	s0, a6, 3
	addi	s3, a6, 4
	addi	ra, a6, 5
	addi	a0, a6, 6
	addi	a5, a6, 7
	csrr	t6, tmask
	mv	s8, s9
	lw	s9, 64(sp)                      # 4-byte Folded Reload
	lw	s2, 132(sp)                     # 4-byte Folded Reload
	mv	t1, s8
	j	.LBB0_32
.LBB0_31:                               # %join_stub246
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa3, fa2
	vx_join	a7
	fmax.s	fa3, fa3, fa1
	add	s8, s8, s7
	add	s9, s9, s10
	fsw	fa3, 0(s2)
	add	s2, s2, s6
	sltiu	a7, s8, 16
	xori	a7, a7, 1
	vx_pred_n	a7, t6
	bnez	a7, .LBB0_48
.LBB0_32:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s1, 212(sp)                     # 4-byte Folded Reload
	add	s1, s1, s8
	slt	a7, s1, a6
	xori	a7, a7, 1
	and	t0, a1, a7
	vx_split_n	a7, t0
	fmv.s	fa3, fs3
	beqz	t0, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -28(s9)
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa3, fa3, fa2
.LBB0_34:                               # %join_stub253
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	a7
	slt	a7, a6, s1
	and	t0, a1, a7
	vx_split_n	a7, t0
	fmv.s	fa1, fs3
	beqz	t0, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, -24(s9)
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa1, fa2, fa1
.LBB0_36:                               # %join_stub252
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	a7
	slt	a7, s1, a4
	xori	a7, a7, 1
	and	t0, a1, a7
	vx_split_n	a7, t0
	fmv.s	fa2, fs3
	beqz	t0, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, -20(s9)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa2, fa2, fa0
.LBB0_38:                               # %join_stub251
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	a7
	slt	a7, s1, s0
	xori	a7, a7, 1
	and	t0, a1, a7
	vx_split_n	a7, t0
	fmv.s	fa3, fs3
	beqz	t0, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -16(s9)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa3, fa3, fa0
.LBB0_40:                               # %join_stub250
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a7
	slt	a7, s1, s3
	xori	a7, a7, 1
	and	t0, a1, a7
	vx_split_n	a7, t0
	fmv.s	fa2, fs3
	beqz	t0, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, -12(s9)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa2, fa2, fa0
.LBB0_42:                               # %join_stub249
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	a7
	slt	a7, s1, ra
	xori	a7, a7, 1
	and	t0, a1, a7
	vx_split_n	a7, t0
	fmv.s	fa3, fs3
	beqz	t0, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -8(s9)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa3, fa3, fa0
.LBB0_44:                               # %join_stub248
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a7
	slt	a7, s1, a0
	xori	a7, a7, 1
	and	t0, a1, a7
	vx_split_n	a7, t0
	fmv.s	fa2, fs3
	beqz	t0, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, -4(s9)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa2, fa2, fa0
.LBB0_46:                               # %join_stub247
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa1, fa3
	vx_join	a7
	slt	a7, s1, a5
	xori	a7, a7, 1
	and	t0, a1, a7
	vx_split_n	a7, t0
	fmv.s	fa1, fs3
	beqz	t0, .LBB0_31
# %bb.47:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa1, 0(s9)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa1, fa1, fa0
	j	.LBB0_31
.LBB0_48:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	csrr	a0, tmask
	lw	a4, 144(sp)                     # 4-byte Folded Reload
	lw	a5, 128(sp)                     # 4-byte Folded Reload
	mv	s9, t1
	mv	t6, t1
	lw	t1, 140(sp)                     # 4-byte Folded Reload
	lw	t0, 176(sp)                     # 4-byte Folded Reload
	lui	s8, 1046528
	lw	s2, 208(sp)                     # 4-byte Folded Reload
	j	.LBB0_55
.LBB0_49:                               #   in Loop: Header=BB0_55 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	a7, 200(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(a7)
	lw	a7, 196(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(a7)
	lw	a7, 192(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(a7)
	lw	a7, 188(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s8, fa1, rtz
	fcvt.s.w	fa1, s8
	fmadd.s	fa3, fa1, fa0, fa3
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(a7)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(t3)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t4)
	vx_join	s3
	slti	a7, s8, 128
	xori	a7, a7, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	s3, a7
	beqz	a7, .LBB0_60
# %bb.50:                               #   in Loop: Header=BB0_55 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_51:                               # %join_stub231
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s3
	lui	s8, 1046528
.LBB0_52:                               # %join_stub232
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s2
	lw	s2, 208(sp)                     # 4-byte Folded Reload
.LBB0_53:                               # %join_stub233
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s1
	fmv.s	fa3, fa2
.LBB0_54:                               # %join_stub245
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s0
	fsw	fa3, 0(a5)
	add	t6, t6, s7
	add	a5, a5, s6
	add	a4, a4, s6
	sltiu	a7, t6, 16
	xori	a7, a7, 1
	vx_pred_n	a7, a0
	bnez	a7, .LBB0_64
.LBB0_55:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa3, 0(a4)
	flw	fa2, -64(a5)
	fmax.s	fa2, fa3, fa2
	fsub.s	fa3, fa3, fa2
	feq.s	a7, fa3, fa3
	xori	a7, a7, 1
	vx_split	s0, a7
	bnez	a7, .LBB0_54
# %bb.56:                               #   in Loop: Header=BB0_55 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	a7, fa2, fa3
	vx_split	s1, a7
	fmv.s	fa2, fs4
	bnez	a7, .LBB0_53
# %bb.57:                               #   in Loop: Header=BB0_55 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	a7, fa3, fa2
	vx_split	s2, a7
	fmv.w.x	fa2, zero
	bnez	a7, .LBB0_52
# %bb.58:                               #   in Loop: Header=BB0_55 Depth=2
	lw	a7, 204(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a7)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a7, fa0, fa1
	lui	s3, 258048
	fmv.w.x	fa2, s3
	xor	a7, a7, zero
	snez	a7, a7
	vx_split	s3, a7
	fmv.s	fa0, fa2
	bnez	a7, .LBB0_49
# %bb.59:                               #   in Loop: Header=BB0_55 Depth=2
	lui	a7, 782336
	fmv.w.x	fa0, a7
	j	.LBB0_49
.LBB0_60:                               #   in Loop: Header=BB0_55 Depth=2
	slti	t0, s8, -126
	slli	a7, s8, 23
	vx_split_n	s8, t0
	beqz	t0, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_55 Depth=2
	lui	t0, 309248
	add	a7, a7, t0
	fmv.w.x	fa2, a7
	fmul.s	fa3, fa3, fa2
	lui	a7, 210944
	fmv.w.x	fa2, a7
	fmul.s	fa2, fa3, fa2
	lw	t0, 176(sp)                     # 4-byte Folded Reload
	j	.LBB0_63
.LBB0_62:                               #   in Loop: Header=BB0_55 Depth=2
	lui	t0, 260096
	add	a7, a7, t0
	fmv.w.x	fa2, a7
	fmul.s	fa2, fa3, fa2
	lw	t0, 176(sp)                     # 4-byte Folded Reload
.LBB0_63:                               # %join_stub230
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s8
	j	.LBB0_51
.LBB0_64:                               # %.loopexit25.loopexit
                                        #   in Loop: Header=BB0_19 Depth=1
	lw	t6, 180(sp)                     # 4-byte Folded Reload
	lw	a4, 148(sp)                     # 4-byte Folded Reload
	j	.LBB0_66
.LBB0_65:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lui	s8, 1046528
.LBB0_66:                               # %join_stub254
                                        #   in Loop: Header=BB0_19 Depth=1
	slli	t6, t6, 3
	sw	t6, 148(sp)                     # 4-byte Folded Spill
	lui	a0, 782336
	fmv.w.x	fa3, a0
	lui	a0, 258048
	fmv.w.x	fa2, a0
	vx_join	a4
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	sltiu	t6, s9, 128
	vx_split_n	ra, t6
	beqz	t6, .LBB0_85
# %bb.67:                               # %.preheader216
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	a4, tmask
	lw	s3, 124(sp)                     # 4-byte Folded Reload
	mv	s0, s9
	j	.LBB0_74
.LBB0_68:                               #   in Loop: Header=BB0_74 Depth=2
	fadd.s	fa0, fa0, ft0
	lw	a7, 200(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a7)
	lw	a7, 196(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a7)
	lw	a7, 192(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a7)
	lw	a7, 188(sp)                     # 4-byte Folded Reload
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s8, fa0, rtz
	fcvt.s.w	fa0, s8
	fmadd.s	fa1, fa0, ft0, fa1
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(a7)
	fmadd.s	fa1, fa0, ft1, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t2)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t3)
	fmadd.s	ft2, fa1, ft3, ft2
	fmadd.s	ft0, fa1, ft2, ft0
	fmadd.s	fa0, fa1, ft0, fa0
	fmadd.s	fa0, fa1, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t4)
	vx_join	s2
	slti	a7, s8, 128
	xori	a7, a7, 1
	fmadd.s	fa0, fa1, fa0, ft0
	fmadd.s	fa0, fa1, fa0, fa2
	fmadd.s	fa0, fa1, fa0, fa5
	fmadd.s	fa1, fa1, fa0, fa5
	vx_split_n	s2, a7
	beqz	a7, .LBB0_81
# %bb.69:                               #   in Loop: Header=BB0_74 Depth=2
	fmul.s	fa1, fa1, fa4
	fadd.s	fa0, fa1, fa1
	lui	s8, 1046528
.LBB0_70:                               # %join_stub235
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s2
	lw	s2, 208(sp)                     # 4-byte Folded Reload
.LBB0_71:                               # %join_stub236
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s1
.LBB0_72:                               # %join_stub237
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	a5
	fmv.s	fa1, fa0
.LBB0_73:                               # %join_stub242
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	a0
	fsw	fa1, 0(s3)
	add	s0, s0, s7
	add	s3, s3, s6
	sltiu	a0, s0, 128
	xori	a0, a0, 1
	vx_pred_n	a0, a4
	bnez	a0, .LBB0_85
.LBB0_74:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a5, s0, 7
	srli	a0, s0, 3
	or	a5, a5, a6
	lw	a7, 212(sp)                     # 4-byte Folded Reload
	or	a7, a0, a7
	slt	a5, a7, a5
	xori	a5, a5, 1
	and	a7, a1, a5
	vx_split_n	a5, a7
	fmv.w.x	fa1, s8
	beqz	a7, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_74 Depth=2
	flw	fa1, -640(s3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa1, fa1, fa0
.LBB0_76:                               # %join_stub243
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	a5
	slli	a0, a0, 2
	add	a5, t0, a0
	add	a0, s2, a0
	flw	fa0, 0(a5)
	flw	ft0, 0(a0)
	fmax.s	fa0, fa0, ft0
	fsub.s	fa1, fa1, fa0
	feq.s	a0, fa1, fa1
	xori	a5, a0, 1
	vx_split	a0, a5
	bnez	a5, .LBB0_73
# %bb.77:                               #   in Loop: Header=BB0_74 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	a7, fa0, fa1
	vx_split	a5, a7
	lui	s1, 522240
	fmv.w.x	fa0, s1
	bnez	a7, .LBB0_72
# %bb.78:                               #   in Loop: Header=BB0_74 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	a7, fa1, fa0
	vx_split	s1, a7
	fmv.w.x	fa0, zero
	bnez	a7, .LBB0_71
# %bb.79:                               #   in Loop: Header=BB0_74 Depth=2
	lw	a7, 204(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a7)
	fmul.s	fa0, fa1, fa0
	fmv.w.x	ft0, zero
	fle.s	a7, ft0, fa0
	xor	a7, a7, zero
	snez	a7, a7
	vx_split	s2, a7
	fmv.s	ft0, fa2
	bnez	a7, .LBB0_68
# %bb.80:                               #   in Loop: Header=BB0_74 Depth=2
	fmv.s	ft0, fa3
	j	.LBB0_68
.LBB0_81:                               #   in Loop: Header=BB0_74 Depth=2
	slti	t0, s8, -126
	slli	a7, s8, 23
	vx_split_n	s8, t0
	beqz	t0, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_74 Depth=2
	lui	t0, 309248
	add	a7, a7, t0
	fmv.w.x	fa0, a7
	fmul.s	fa1, fa1, fa0
	lui	a7, 210944
	fmv.w.x	fa0, a7
	fmul.s	fa0, fa1, fa0
	lw	t0, 176(sp)                     # 4-byte Folded Reload
	j	.LBB0_84
.LBB0_83:                               #   in Loop: Header=BB0_74 Depth=2
	lui	t0, 260096
	add	a7, a7, t0
	fmv.w.x	fa0, a7
	fmul.s	fa0, fa1, fa0
	lw	t0, 176(sp)                     # 4-byte Folded Reload
.LBB0_84:                               # %join_stub234
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s8
	lui	s8, 1046528
	j	.LBB0_70
.LBB0_85:                               # %join_stub244
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	ra
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	vx_split_n	a0, t1
	mv	t3, s11
	beqz	t1, .LBB0_88
# %bb.86:                               # %.preheader22.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	a1, tmask
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	lw	a3, 60(sp)                      # 4-byte Folded Reload
	mv	a4, s9
.LBB0_87:                               # %.preheader22
                                        #   Parent Loop BB0_19 Depth=1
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
	add	a4, a4, s7
	add	a2, a2, s10
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s6
	vx_pred	a5, a1
	bnez	a5, .LBB0_87
.LBB0_88:                               # %join_stub241
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	vx_split_n	s0, t6
	beqz	t6, .LBB0_92
# %bb.89:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	s1, tmask
	lw	s2, 124(sp)                     # 4-byte Folded Reload
	lw	s3, 68(sp)                      # 4-byte Folded Reload
	mv	s8, s9
.LBB0_90:                               # %.preheader20
                                        #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s2)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s8, s8, s7
	add	s2, s2, s6
	sh	a0, 0(s3)
	add	s3, s3, s11
	sltiu	a0, s8, 128
	vx_pred	a0, s1
	bnez	a0, .LBB0_90
# %bb.91:                               # %.loopexit21.loopexit
                                        #   in Loop: Header=BB0_19 Depth=1
	mv	t3, s11
	lw	t1, 140(sp)                     # 4-byte Folded Reload
	lw	s2, 208(sp)                     # 4-byte Folded Reload
.LBB0_92:                               # %join_stub240
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	add	a1, a0, a1
	lw	a5, 152(sp)                     # 4-byte Folded Reload
	slli	a3, a5, 1
	lw	a6, 148(sp)                     # 4-byte Folded Reload
	or	a4, a6, a5
	add	a5, a6, a5
	slli	a6, a6, 1
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	add	a0, a0, a2
	lw	a2, 164(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a2
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	lw	t0, 156(sp)                     # 4-byte Folded Reload
	add	a2, a2, t0
	lw	a7, 76(sp)                      # 4-byte Folded Reload
	add	a3, a7, a3
	slli	a4, a4, 1
	slli	a5, a5, 1
	slli	a1, a1, 2
	add	a3, a3, a6
	add	a4, a7, a4
	add	a5, a5, a7
	lw	a6, 96(sp)                      # 4-byte Folded Reload
	add	a6, a6, a1
	lw	a7, 88(sp)                      # 4-byte Folded Reload
	add	a7, a7, t0
	li	t0, -16
	lw	t2, 108(sp)                     # 4-byte Folded Reload
	li	t4, 1023
	lui	t5, 256
	li	t6, 48
.LBB0_93:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a3)
	flw	fa5, 0(a6)
	flw	fa4, -568(a2)
	flw	fa3, -560(a2)
	flw	fa2, -552(a2)
	flw	fa1, -544(a2)
	flw	ft1, -56(a2)
	flw	ft3, -48(a2)
	flw	ft5, -40(a2)
	flw	ft7, -32(a2)
	flw	fa0, -536(a2)
	flw	fa6, -528(a2)
	flw	fa7, -520(a2)
	flw	ft8, -512(a2)
	flw	ft9, -24(a2)
	flw	ft10, -16(a2)
	flw	ft11, -8(a2)
	flw	fs5, 0(a2)
	flw	fs6, 8(a6)
	flw	fs9, 8(a4)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, fa6
	fmul.s	fa2, fa5, fa7
	fmul.s	fa4, fa5, ft8
	flw	fs10, 32(a5)
	flw	fs11, 40(a5)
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
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	fsw	ft0, -512(a7)
	fsw	ft2, -504(a7)
	fsw	ft4, -496(a7)
	fsw	ft6, -488(a7)
	fsw	ft1, 0(a7)
	fsw	ft3, 8(a7)
	fsw	ft5, 16(a7)
	fsw	ft7, 24(a7)
	fsw	fs0, -480(a7)
	fsw	fa0, -472(a7)
	fsw	fa2, -464(a7)
	fsw	fa4, -456(a7)
	fsw	fs1, 32(a7)
	fsw	fa1, 40(a7)
	fsw	fa3, 48(a7)
	fsw	fa5, 56(a7)
	addi	t0, t0, 16
	addi	a2, a2, 64
	addi	a0, a0, 256
	addi	a7, a7, 64
	bltu	t0, t6, .LBB0_93
# %bb.94:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	vx_split_n	a0, t1
	beqz	t1, .LBB0_99
# %bb.95:                               # %.preheader19.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	a1, tmask
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	lw	a4, 120(sp)                     # 4-byte Folded Reload
	mv	a5, s9
	lw	a7, 172(sp)                     # 4-byte Folded Reload
.LBB0_96:                               # %.preheader19
                                        #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s7
	add	a3, a3, s6
	add	a2, a2, s6
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s6
	vx_pred	a6, a1
	bnez	a6, .LBB0_96
# %bb.97:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	csrr	a1, tmask
	lw	a2, 136(sp)                     # 4-byte Folded Reload
	lw	a3, 128(sp)                     # 4-byte Folded Reload
	lw	a4, 116(sp)                     # 4-byte Folded Reload
	mv	a5, s9
	lw	t0, 176(sp)                     # 4-byte Folded Reload
.LBB0_98:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a3)
	flw	fa4, 0(a2)
	flw	fa3, 576(a3)
	add	a5, a5, s7
	add	a3, a3, s6
	add	a2, a2, s6
	sltiu	a6, a5, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a4)
	add	a4, a4, s6
	vx_pred	a6, a1
	bnez	a6, .LBB0_98
	j	.LBB0_100
.LBB0_99:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	t0, 176(sp)                     # 4-byte Folded Reload
	lw	a7, 172(sp)                     # 4-byte Folded Reload
.LBB0_100:                              # %join_stub239
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	vx_split_n	a0, t1
	beqz	t1, .LBB0_17
# %bb.101:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	a1, tmask
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	lw	a3, 144(sp)                     # 4-byte Folded Reload
	mv	a4, s9
.LBB0_102:                              # %.preheader
                                        #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s7
	add	a2, a2, s6
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s6
	vx_pred	a5, a1
	bnez	a5, .LBB0_102
# %bb.103:                              #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	csrr	a1, tmask
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	lw	a3, 136(sp)                     # 4-byte Folded Reload
	mv	a4, s9
.LBB0_104:                              #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s7
	add	a2, a2, s6
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s6
	vx_pred	a5, a1
	bnez	a5, .LBB0_104
	j	.LBB0_18
.LBB0_105:
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_110
# %bb.106:
	#APP
	csrr	a3, 3288
	#NO_APP
	lw	a4, 12(sp)                      # 4-byte Folded Reload
	slli	a4, a4, 11
	lui	a1, 1
	lw	a2, 8(sp)                       # 4-byte Folded Reload
	add	a1, a2, a1
	csrr	a2, tmask
	slli	a3, a3, 6
	slli	a4, a4, 2
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	j	.LBB0_108
.LBB0_107:                              # %join_stub
                                        #   in Loop: Header=BB0_108 Depth=1
	vx_join	a6
	add	s9, s9, s7
	add	a1, a1, s6
	sltiu	a5, s9, 1024
	xori	a5, a5, 1
	vx_pred_n	a5, a2
	bnez	a5, .LBB0_110
.LBB0_108:                              # =>This Inner Loop Header: Depth=1
	srli	a7, s9, 6
	andi	a5, s9, 63
	lw	a6, 212(sp)                     # 4-byte Folded Reload
	or	a6, a7, a6
	or	a5, a5, a3
	slti	a6, a6, 1024
	slti	t0, a5, 128
	and	t0, a6, t0
	vx_split_n	a6, t0
	beqz	t0, .LBB0_107
# %bb.109:                              #   in Loop: Header=BB0_108 Depth=1
	flw	fa5, 0(a1)
	slli	t0, a7, 2
	lw	t1, 24(t2)
	slli	a7, a7, 9
	add	t0, t3, t0
	flw	fa4, 0(t0)
	#APP
	csrr	t0, 3287
	#NO_APP
	or	a7, a7, a4
	add	a7, t1, a7
	fdiv.s	fa5, fa5, fa4
	slli	t0, t0, 19
	add	a7, a7, t0
	slli	a5, a5, 2
	add	a5, a7, a5
	fsw	fa5, 0(a5)
	j	.LBB0_107
.LBB0_110:                              # %join_stub229
	vx_join	a0
	lw	ra, 444(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 448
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
