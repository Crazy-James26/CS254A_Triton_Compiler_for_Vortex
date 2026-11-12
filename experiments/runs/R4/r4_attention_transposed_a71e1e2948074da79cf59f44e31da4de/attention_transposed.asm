	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0                          # -- Begin function attention_transposed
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
	.section	.text.attention_transposed,"axR",@progbits
	.globl	attention_transposed
	.p2align	2
	.type	attention_transposed,@function
attention_transposed:                   # @attention_transposed
# %bb.0:
	addi	sp, sp, -448
	sw	ra, 444(sp)                     # 4-byte Folded Spill
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	sw	a0, 216(sp)
	#APP
	csrr	s9, 3283
	#NO_APP
	#APP
	csrr	s0, 3289
	#NO_APP
	#APP
	csrr	s2, 3295
	#NO_APP
	#APP
	csrr	s5, 3282
	#NO_APP
	#APP
	csrr	s6, 3280
	#NO_APP
	#APP
	csrr	a0, 3281
	#NO_APP
	addi	t0, s6, 256
	slli	a1, t0, 4
	sw	a0, 52(sp)                      # 4-byte Folded Spill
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
	mv	t6, s2
	#APP
	.insn r4 43, 0, 0, t6, a1, a0, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a0, 1
	#APP
	.insn r 11, 4, 0, zero, t0, s5
	#NO_APP
	sltiu	a2, s9, 1024
	slli	a6, a0, 11
	vx_split_n	a0, a2
	slli	t1, s9, 2
	slli	s8, s0, 2
	sw	a2, 20(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_5
# %bb.3:                                # %.preheader32.preheader
	add	a2, t1, a6
	add	a2, s2, a2
	csrr	a3, tmask
	mv	a4, s9
.LBB0_4:                                # %.preheader32
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s0
	add	a2, a2, s8
	sltiu	a5, a4, 1024
	vx_pred	a5, a3
	bnez	a5, .LBB0_4
.LBB0_5:                                # %join_stub245
	sw	a6, 24(sp)                      # 4-byte Folded Spill
	vx_join	a0
	li	a0, 3
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	slli	a0, a0, 11
	sltiu	s4, s9, 16
	vx_split_n	a2, s4
	beqz	s4, .LBB0_8
# %bb.6:                                # %.preheader30.preheader
	add	a4, t1, a0
	csrr	a3, tmask
	add	a4, s2, a4
	lui	a5, 1046528
	mv	a6, s9
.LBB0_7:                                # %.preheader30
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s0
	add	a4, a4, s8
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
.LBB0_8:                                # %join_stub244
	add	a7, s2, a0
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lui	a2, 2
	addi	a3, a2, -1984
	vx_split_n	a2, s4
	sw	a7, 184(sp)                     # 4-byte Folded Spill
	beqz	s4, .LBB0_12
# %bb.9:                                # %.preheader28.preheader
	add	a4, a0, t1
	add	a4, a4, s2
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, s9
.LBB0_10:                               # %.preheader28
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s0
	add	a4, a4, s8
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
# %bb.11:                               # %.loopexit29.loopexit
	lw	a7, 184(sp)                     # 4-byte Folded Reload
.LBB0_12:                               # %join_stub243
	add	a3, s2, a3
	sw	a3, 4(sp)                       # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	#APP
	csrr	s11, 3286
	#NO_APP
	slli	s11, s11, 4
	addi	t2, s11, 16
	li	a2, 17
	bge	t2, a2, .LBB0_14
# %bb.13:
	blez	t2, .LBB0_16
.LBB0_14:
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	bnez	a2, .LBB0_16
# %bb.15:
	lui	a3, 524288
	addi	a3, a3, 2
	#APP
	.insn r 11, 6, 0, a3, t0, a3
	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	lui	a4, 2
	addi	t6, a4, -1920
	add	t6, s2, t6
	slli	a5, a3, 4
	add	a3, a5, a3
	addi	a5, a1, 1
	#APP
	.insn r4 43, 0, 0, t6, a5, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a2, 3288
	#NO_APP
	addi	a5, a1, 2
	addi	t6, a4, 1344
	add	t6, s2, t6
	slli	a2, a2, 6
	#APP
	.insn r4 43, 0, 0, t6, a5, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_16:
	sw	t0, 116(sp)                     # 4-byte Folded Spill
	lui	a2, 2
	addi	a3, a1, 1
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 2
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	slli	a4, s9, 3
	andi	a1, s9, -4
	sw	a1, 108(sp)                     # 4-byte Folded Spill
	lui	a6, 3
	addi	a1, a7, 128
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	srli	a5, s9, 2
	sw	t1, 8(sp)                       # 4-byte Folded Spill
	add	a3, t1, s2
	slli	a1, s9, 5
	sw	a1, 208(sp)                     # 4-byte Folded Spill
	slli	s10, s0, 5
	slli	a7, s9, 1
	lui	t0, 524288
	fmv.w.x	fs0, zero
	lui	s7, 1046528
	lui	t1, 253952
	lui	s3, 522240
	sw	t2, 112(sp)                     # 4-byte Folded Spill
	addi	t2, a2, -1920
	addi	t3, a2, 1344
	andi	a4, a4, -32
	addi	t4, a2, 128
	addi	t5, a2, 640
	addi	t6, a2, 704
	addi	a6, a6, -704
	slli	s1, a5, 9
	addi	a2, a2, 156
	add	a1, a3, a0
	add	a7, a7, s2
	slli	a5, a5, 10
	addi	t0, t0, 2
	sw	t0, 36(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs1, s7
	fmv.w.x	fs2, t1
	fmv.w.x	fs3, s3
	add	t2, s2, t2
	sw	t2, 32(sp)                      # 4-byte Folded Spill
	lw	t1, 112(sp)                     # 4-byte Folded Reload
	add	t3, s2, t3
	sw	t3, 28(sp)                      # 4-byte Folded Spill
	slli	a0, a4, 2
	add	t5, s2, t5
	sw	t5, 212(sp)                     # 4-byte Folded Spill
	add	t6, s2, t6
	sw	t6, 100(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 1
	add	s1, s1, s2
	add	t0, a3, a2
	add	a2, s2, a2
	add	a7, a7, a6
	sw	a7, 72(sp)                      # 4-byte Folded Spill
	lw	a7, 24(sp)                      # 4-byte Folded Reload
	add	a5, a7, a5
	add	a3, a3, a6
	add	a0, s2, a0
	add	a4, s2, a4
	addi	a7, s1, 256
	sw	a7, 96(sp)                      # 4-byte Folded Spill
	addi	a7, t0, 484
	sw	a7, 140(sp)                     # 4-byte Folded Spill
	lw	a7, 208(sp)                     # 4-byte Folded Reload
	add	a7, a2, a7
	addi	t2, t0, 548
	sw	t2, 64(sp)                      # 4-byte Folded Spill
	addi	t2, t0, 612
	sw	t2, 136(sp)                     # 4-byte Folded Spill
	addi	t0, t0, 1124
	sw	t0, 132(sp)                     # 4-byte Folded Spill
	sw	s2, 12(sp)                      # 4-byte Folded Spill
	add	a5, a5, s2
	lui	s2, 1046528
	addi	a2, a2, 1188
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	add	a0, a0, t4
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	addi	a0, a3, 256
	sw	a0, 128(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 320
	sw	a0, 124(sp)                     # 4-byte Folded Spill
	add	a4, a4, a6
	sw	a4, 84(sp)                      # 4-byte Folded Spill
	addi	a0, a5, 536
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	addi	a0, a5, 512
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	slli	t0, s0, 1
	li	s7, 16
	lui	t2, 2048
	li	t3, 56
	sw	a1, 152(sp)                     # 4-byte Folded Spill
	addi	a0, a1, 64
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	sw	a7, 68(sp)                      # 4-byte Folded Spill
	addi	a0, a7, 640
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	li	t4, 0
	sw	zero, 48(sp)                    # 4-byte Folded Spill
	li	a4, 0
	sw	s9, 148(sp)                     # 4-byte Folded Spill
	sw	s4, 144(sp)                     # 4-byte Folded Spill
	sw	t0, 60(sp)                      # 4-byte Folded Spill
	j	.LBB0_19
.LBB0_17:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
.LBB0_18:                               # %join_stub226
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	t4, t4, 1
	lw	a4, 176(sp)                     # 4-byte Folded Reload
.LBB0_19:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_28 Depth 2
                                        #     Child Loop BB0_32 Depth 2
                                        #     Child Loop BB0_55 Depth 2
                                        #     Child Loop BB0_73 Depth 2
                                        #     Child Loop BB0_87 Depth 2
                                        #     Child Loop BB0_90 Depth 2
                                        #     Child Loop BB0_93 Depth 2
                                        #     Child Loop BB0_96 Depth 2
                                        #     Child Loop BB0_98 Depth 2
                                        #     Child Loop BB0_102 Depth 2
                                        #     Child Loop BB0_104 Depth 2
	li	a0, 17
	blt	s7, t1, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_19 Depth=1
	mv	a0, t1
.LBB0_21:                               #   in Loop: Header=BB0_19 Depth=1
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	lw	s1, 212(sp)                     # 4-byte Folded Reload
	bge	a4, a0, .LBB0_105
# %bb.22:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a1, s5
	#NO_APP
	li	a0, 17
	blt	s7, t1, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_19 Depth=1
	mv	a0, t1
.LBB0_24:                               #   in Loop: Header=BB0_19 Depth=1
	addi	a5, a4, 8
	bge	a5, a0, .LBB0_27
# %bb.25:                               #   in Loop: Header=BB0_19 Depth=1
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_19 Depth=1
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a1, a0
	#NO_APP
	not	a0, a4
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 7
	andi	a0, a0, 1024
	lw	t6, 32(sp)                      # 4-byte Folded Reload
	add	t6, t6, a0
	slli	a2, a1, 4
	add	a1, a1, a5
	add	a1, a2, a1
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
	sw	a5, 176(sp)                     # 4-byte Folded Spill
	slli	a1, t4, 31
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a2, ng
	#NO_APP
	srli	a3, a1, 21
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	sw	a3, 168(sp)                     # 4-byte Folded Spill
	add	a1, a1, a3
	srli	ra, a0, 1
	slli	a3, a0, 1
	sw	a2, 172(sp)                     # 4-byte Folded Spill
	sub	a2, a1, a2
	slli	a1, a0, 2
	andi	a3, a3, 2
	sw	a3, 160(sp)                     # 4-byte Folded Spill
	slli	a3, ra, 7
	andi	a1, a1, 4
	sw	a1, 164(sp)                     # 4-byte Folded Spill
	or	a3, a3, a1
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	add	a3, a1, a3
	li	a5, -8
	fmv.s	ft0, fs0
	fmv.s	ft1, fs0
	fmv.s	ft2, fs0
	fmv.s	ft3, fs0
	fmv.s	ft4, fs0
	fmv.s	ft5, fs0
	fmv.s	ft6, fs0
	fmv.s	ft7, fs0
.LBB0_28:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a3)
	flw	fs9, -248(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a2, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	a5, a5, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a5, t3, .LBB0_28
# %bb.29:                               #   in Loop: Header=BB0_19 Depth=1
	sw	t4, 180(sp)                     # 4-byte Folded Spill
	andi	a0, a0, 1
	slli	a3, ra, 5
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a2, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a5, %pcrel_hi(.LCPI0_2)
	sw	a5, 208(sp)                     # 4-byte Folded Spill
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
	auipc	t0, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	t1, %pcrel_hi(.LCPI0_8)
	lw	a5, 88(sp)                      # 4-byte Folded Reload
	add	a3, a5, a3
	slli	a0, a0, 2
	add	a0, a3, a0
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	s7, s4
.Lpcrel_hi9:
	auipc	t2, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_10)
	lui	a0, 260096
	fmv.w.x	fa5, a0
	lui	a0, 520192
	fmv.w.x	fa4, a0
	sw	ra, 188(sp)                     # 4-byte Folded Spill
	beqz	s4, .LBB0_64
# %bb.30:                               #   in Loop: Header=BB0_19 Depth=1
	addi	a5, a4, 1
	addi	t5, a4, 2
	addi	t6, a4, 3
	addi	s3, a4, 4
	addi	ra, a4, 5
	addi	a0, a4, 6
	addi	a3, a4, 7
	csrr	t4, tmask
	sltiu	a5, a5, 17
	mv	s1, s9
	lw	s9, 68(sp)                      # 4-byte Folded Reload
	lw	s4, 140(sp)                     # 4-byte Folded Reload
	j	.LBB0_32
.LBB0_31:                               # %join_stub234
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa3, fa2
	vx_join	a6
	fmax.s	fa3, fa3, fa1
	add	s1, s1, s0
	add	s9, s9, s10
	fsw	fa3, 0(s4)
	add	s4, s4, s8
	sltiu	a6, s1, 16
	xori	a6, a6, 1
	vx_pred_n	a6, t4
	bnez	a6, .LBB0_48
.LBB0_32:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	a6, a4, 17
	add	s2, s11, s1
	slt	a7, s2, a4
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa3, fs1
	beqz	a7, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -28(s9)
	fmul.s	fa3, fa3, fs2
.LBB0_34:                               # %join_stub241
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	a6
	slt	a6, a4, s2
	and	a7, a5, a6
	vx_split_n	a6, a7
	fmv.s	fa1, fs1
	beqz	a7, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, -24(s9)
	fmul.s	fa1, fa2, fs2
.LBB0_36:                               # %join_stub240
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	a6
	sltiu	a6, t5, 17
	slt	a7, s2, t5
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa2, fs1
	beqz	a7, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, -20(s9)
	fmul.s	fa2, fa2, fs2
.LBB0_38:                               # %join_stub239
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	a6
	sltiu	a6, t6, 17
	slt	a7, s2, t6
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa3, fs1
	beqz	a7, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -16(s9)
	fmul.s	fa3, fa3, fs2
.LBB0_40:                               # %join_stub238
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a6
	sltiu	a6, s3, 17
	slt	a7, s2, s3
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa2, fs1
	beqz	a7, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, -12(s9)
	fmul.s	fa2, fa2, fs2
.LBB0_42:                               # %join_stub237
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	a6
	sltiu	a6, ra, 17
	slt	a7, s2, ra
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa3, fs1
	beqz	a7, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -8(s9)
	fmul.s	fa3, fa3, fs2
.LBB0_44:                               # %join_stub236
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a6
	sltiu	a6, a0, 17
	slt	a7, s2, a0
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa2, fs1
	beqz	a7, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, -4(s9)
	fmul.s	fa2, fa2, fs2
.LBB0_46:                               # %join_stub235
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa1, fa3
	vx_join	a6
	sltiu	a6, a3, 17
	slt	a7, s2, a3
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa1, fs1
	beqz	a7, .LBB0_31
# %bb.47:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa1, 0(s9)
	fmul.s	fa1, fa1, fs2
	j	.LBB0_31
.LBB0_48:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	a0, tmask
	lw	a3, 152(sp)                     # 4-byte Folded Reload
	lw	a5, 64(sp)                      # 4-byte Folded Reload
	lw	s9, 148(sp)                     # 4-byte Folded Reload
	mv	t4, s9
	lw	s4, 144(sp)                     # 4-byte Folded Reload
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	lui	s2, 1046528
	lw	s1, 212(sp)                     # 4-byte Folded Reload
	lw	ra, 188(sp)                     # 4-byte Folded Reload
	j	.LBB0_55
.LBB0_49:                               #   in Loop: Header=BB0_55 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	a6, 204(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(a6)
	lw	a6, 200(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(a6)
	lw	a6, 196(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(a6)
	lw	a6, 192(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s3, fa1, rtz
	fcvt.s.w	fa1, s3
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
	vx_join	s2
	slti	a6, s3, 128
	xori	a6, a6, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	s2, a6
	beqz	a6, .LBB0_60
# %bb.50:                               #   in Loop: Header=BB0_55 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_51:                               # %join_stub219
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s2
	lui	s2, 1046528
.LBB0_52:                               # %join_stub220
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s1
	lw	s1, 212(sp)                     # 4-byte Folded Reload
.LBB0_53:                               # %join_stub221
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	t6
	fmv.s	fa3, fa2
.LBB0_54:                               # %join_stub233
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	t5
	fsw	fa3, 0(a5)
	add	t4, t4, s0
	add	a5, a5, s8
	add	a3, a3, s8
	sltiu	a6, t4, 16
	xori	a6, a6, 1
	vx_pred_n	a6, a0
	bnez	a6, .LBB0_65
.LBB0_55:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa3, 0(a3)
	flw	fa2, -64(a5)
	fmax.s	fa2, fa3, fa2
	fsub.s	fa3, fa3, fa2
	feq.s	a6, fa3, fa3
	xori	a6, a6, 1
	vx_split	t5, a6
	bnez	a6, .LBB0_54
# %bb.56:                               #   in Loop: Header=BB0_55 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a6, fa2, fa3
	vx_split	t6, a6
	fmv.s	fa2, fs3
	bnez	a6, .LBB0_53
# %bb.57:                               #   in Loop: Header=BB0_55 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a6, fa3, fa2
	vx_split	s1, a6
	fmv.w.x	fa2, zero
	bnez	a6, .LBB0_52
# %bb.58:                               #   in Loop: Header=BB0_55 Depth=2
	lw	a6, 208(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a6)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a6, fa0, fa1
	lui	s2, 258048
	fmv.w.x	fa2, s2
	xor	a6, a6, zero
	snez	a6, a6
	vx_split	s2, a6
	fmv.s	fa0, fa2
	bnez	a6, .LBB0_49
# %bb.59:                               #   in Loop: Header=BB0_55 Depth=2
	lui	a6, 782336
	fmv.w.x	fa0, a6
	j	.LBB0_49
.LBB0_60:                               #   in Loop: Header=BB0_55 Depth=2
	slti	a7, s3, -126
	slli	a6, s3, 23
	vx_split_n	s3, a7
	beqz	a7, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_55 Depth=2
	lui	a7, 309248
	add	a6, a6, a7
	fmv.w.x	fa2, a6
	fmul.s	fa3, fa3, fa2
	lui	a6, 210944
	fmv.w.x	fa2, a6
	fmul.s	fa2, fa3, fa2
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	j	.LBB0_63
.LBB0_62:                               #   in Loop: Header=BB0_55 Depth=2
	lui	a7, 260096
	add	a6, a6, a7
	fmv.w.x	fa2, a6
	fmul.s	fa2, fa3, fa2
	lw	a7, 184(sp)                     # 4-byte Folded Reload
.LBB0_63:                               # %join_stub218
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s3
	j	.LBB0_51
.LBB0_64:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
.LBB0_65:                               # %join_stub242
                                        #   in Loop: Header=BB0_19 Depth=1
	slli	a0, ra, 3
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	lui	a0, 782336
	fmv.w.x	fa3, a0
	lui	a0, 258048
	fmv.w.x	fa2, a0
	vx_join	s7
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	sltiu	t4, s9, 128
	vx_split_n	t5, t4
	li	s7, 16
	beqz	t4, .LBB0_85
# %bb.66:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	t6, tmask
	lw	ra, 136(sp)                     # 4-byte Folded Reload
	mv	s3, s9
	j	.LBB0_73
.LBB0_67:                               #   in Loop: Header=BB0_73 Depth=2
	fadd.s	fa0, fa0, ft0
	lw	a6, 204(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a6)
	lw	a6, 200(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a6)
	lw	a6, 196(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a6)
	lw	a6, 192(sp)                     # 4-byte Folded Reload
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s2, fa0, rtz
	fcvt.s.w	fa0, s2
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
	vx_join	s1
	slti	a6, s2, 128
	xori	a6, a6, 1
	fmadd.s	fa0, fa1, fa0, ft0
	fmadd.s	fa0, fa1, fa0, fa2
	fmadd.s	fa0, fa1, fa0, fa5
	fmadd.s	fa1, fa1, fa0, fa5
	vx_split_n	s1, a6
	beqz	a6, .LBB0_80
# %bb.68:                               #   in Loop: Header=BB0_73 Depth=2
	fmul.s	fa1, fa1, fa4
	fadd.s	fa0, fa1, fa1
	lui	s2, 1046528
.LBB0_69:                               # %join_stub223
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	s1
	lw	s1, 212(sp)                     # 4-byte Folded Reload
.LBB0_70:                               # %join_stub224
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	a5
.LBB0_71:                               # %join_stub225
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	a3
	fmv.s	fa1, fa0
.LBB0_72:                               # %join_stub230
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	a0
	fsw	fa1, 0(ra)
	add	s3, s3, s0
	add	ra, ra, s8
	sltiu	a0, s3, 128
	xori	a0, a0, 1
	vx_pred_n	a0, t6
	bnez	a0, .LBB0_84
.LBB0_73:                               # %.preheader25
                                        #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a3, s3, 7
	srli	a0, s3, 3
	or	a3, a3, a4
	or	a5, a0, s11
	slt	a5, a5, a3
	sltiu	a3, a3, 17
	not	a5, a5
	and	a5, a5, a3
	vx_split_n	a3, a5
	fmv.w.x	fa1, s2
	beqz	a5, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_73 Depth=2
	flw	fa1, -640(ra)
	fmul.s	fa1, fa1, fs2
.LBB0_75:                               # %join_stub231
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	a3
	slli	a0, a0, 2
	add	a3, a7, a0
	add	a0, s1, a0
	flw	fa0, 0(a3)
	flw	ft0, 0(a0)
	fmax.s	fa0, fa0, ft0
	fsub.s	fa1, fa1, fa0
	feq.s	a0, fa1, fa1
	xori	a3, a0, 1
	vx_split	a0, a3
	bnez	a3, .LBB0_72
# %bb.76:                               #   in Loop: Header=BB0_73 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a5, fa0, fa1
	vx_split	a3, a5
	lui	a6, 522240
	fmv.w.x	fa0, a6
	bnez	a5, .LBB0_71
# %bb.77:                               #   in Loop: Header=BB0_73 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a6, fa1, fa0
	vx_split	a5, a6
	fmv.w.x	fa0, zero
	bnez	a6, .LBB0_70
# %bb.78:                               #   in Loop: Header=BB0_73 Depth=2
	lw	a6, 208(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a6)
	fmul.s	fa0, fa1, fa0
	fmv.w.x	ft0, zero
	fle.s	a6, ft0, fa0
	xor	a6, a6, zero
	snez	a6, a6
	vx_split	s1, a6
	fmv.s	ft0, fa2
	bnez	a6, .LBB0_67
# %bb.79:                               #   in Loop: Header=BB0_73 Depth=2
	fmv.s	ft0, fa3
	j	.LBB0_67
.LBB0_80:                               #   in Loop: Header=BB0_73 Depth=2
	slti	a7, s2, -126
	slli	a6, s2, 23
	vx_split_n	s2, a7
	beqz	a7, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_73 Depth=2
	lui	a7, 309248
	add	a6, a6, a7
	fmv.w.x	fa0, a6
	fmul.s	fa1, fa1, fa0
	lui	a6, 210944
	fmv.w.x	fa0, a6
	fmul.s	fa0, fa1, fa0
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	j	.LBB0_83
.LBB0_82:                               #   in Loop: Header=BB0_73 Depth=2
	lui	a7, 260096
	add	a6, a6, a7
	fmv.w.x	fa0, a6
	fmul.s	fa0, fa1, fa0
	lw	a7, 184(sp)                     # 4-byte Folded Reload
.LBB0_83:                               # %join_stub222
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	s2
	lui	s2, 1046528
	j	.LBB0_69
.LBB0_84:                               # %.loopexit26.loopexit
                                        #   in Loop: Header=BB0_19 Depth=1
	lw	ra, 188(sp)                     # 4-byte Folded Reload
.LBB0_85:                               # %join_stub232
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	a0, s4
	beqz	s4, .LBB0_88
# %bb.86:                               # %.preheader23.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	a1, tmask
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	mv	a4, s9
.LBB0_87:                               # %.preheader23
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
	add	a4, a4, s0
	add	a2, a2, s10
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_87
.LBB0_88:                               # %join_stub229
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	s1, t4
	beqz	t4, .LBB0_92
# %bb.89:                               # %.preheader21.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	s2, tmask
	lw	s3, 136(sp)                     # 4-byte Folded Reload
	lw	s4, 72(sp)                      # 4-byte Folded Reload
	lw	s7, 60(sp)                      # 4-byte Folded Reload
.LBB0_90:                               # %.preheader21
                                        #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s3)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s9, s9, s0
	add	s3, s3, s8
	sh	a0, 0(s4)
	add	s4, s4, s7
	sltiu	a0, s9, 128
	vx_pred	a0, s2
	bnez	a0, .LBB0_90
# %bb.91:                               # %.loopexit22.loopexit
                                        #   in Loop: Header=BB0_19 Depth=1
	lw	s9, 148(sp)                     # 4-byte Folded Reload
	lw	s4, 144(sp)                     # 4-byte Folded Reload
	lui	s2, 1046528
	li	s7, 16
	lw	ra, 188(sp)                     # 4-byte Folded Reload
.LBB0_92:                               # %join_stub228
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	s1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	add	a0, ra, a0
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	slli	a1, a3, 1
	lw	a4, 156(sp)                     # 4-byte Folded Reload
	or	a2, a4, a3
	add	a3, a4, a3
	slli	a4, a4, 1
	slli	a5, ra, 8
	lw	a6, 92(sp)                      # 4-byte Folded Reload
	lw	a7, 168(sp)                     # 4-byte Folded Reload
	add	a6, a6, a7
	lw	t3, 84(sp)                      # 4-byte Folded Reload
	add	a1, t3, a1
	slli	a7, a2, 1
	slli	t0, a3, 1
	slli	t1, a0, 2
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	or	t2, a5, a0
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	sub	a0, a6, a0
	add	a2, a1, a4
	add	a3, t3, a7
	add	a4, t0, t3
	lw	a5, 100(sp)                     # 4-byte Folded Reload
	add	a5, a5, t1
	lw	a6, 80(sp)                      # 4-byte Folded Reload
	add	a6, a6, t2
	lw	a7, 76(sp)                      # 4-byte Folded Reload
	add	a7, a7, t2
	li	t0, -8
	li	t3, 56
	lui	t1, 256
	lw	t4, 180(sp)                     # 4-byte Folded Reload
.LBB0_93:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(a5)
	flw	fa4, -536(a6)
	flw	fa3, -528(a6)
	flw	fa2, -520(a6)
	flw	fa1, -512(a6)
	flw	fa0, -24(a6)
	flw	ft3, -16(a6)
	flw	ft5, -8(a6)
	flw	ft7, 0(a6)
	flw	fa6, 8(a5)
	flw	fs9, 8(a3)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	flw	fs10, 32(a4)
	flw	fs11, 40(a4)
	fmul.s	ft1, fa0, fa6
	fmul.s	ft3, fa6, ft3
	fmul.s	ft5, fa6, ft5
	fmul.s	ft7, fa6, ft7
	or	a1, a0, t1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	fsw	ft0, -512(a7)
	fsw	ft2, -504(a7)
	fsw	ft4, -496(a7)
	fsw	ft6, -488(a7)
	fsw	ft1, 0(a7)
	fsw	ft3, 8(a7)
	fsw	ft5, 16(a7)
	fsw	ft7, 24(a7)
	addi	t0, t0, 8
	addi	a6, a6, 32
	addi	a0, a0, 128
	addi	a7, a7, 32
	bltu	t0, t3, .LBB0_93
# %bb.94:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	a0, s4
	lw	t1, 112(sp)                     # 4-byte Folded Reload
	lui	t2, 2048
	beqz	s4, .LBB0_99
# %bb.95:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	a1, tmask
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	lw	a4, 128(sp)                     # 4-byte Folded Reload
	mv	a5, s9
.LBB0_96:                               # %.preheader20
                                        #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s0
	add	a3, a3, s8
	add	a2, a2, s8
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s8
	vx_pred	a6, a1
	bnez	a6, .LBB0_96
# %bb.97:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	lw	a4, 124(sp)                     # 4-byte Folded Reload
	mv	a5, s9
.LBB0_98:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -576(a3)
	flw	fa4, 0(a2)
	flw	fa3, 0(a3)
	add	a5, a5, s0
	add	a3, a3, s8
	add	a2, a2, s8
	sltiu	a6, a5, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a4)
	add	a4, a4, s8
	vx_pred	a6, a1
	bnez	a6, .LBB0_98
	j	.LBB0_100
.LBB0_99:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
.LBB0_100:                              # %join_stub227
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	a0, s4
	beqz	s4, .LBB0_17
# %bb.101:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	a1, tmask
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	lw	a3, 152(sp)                     # 4-byte Folded Reload
	mv	a4, s9
.LBB0_102:                              # %.preheader
                                        #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s0
	add	a2, a2, s8
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_102
# %bb.103:                              #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	mv	a4, s9
.LBB0_104:                              #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s0
	add	a2, a2, s8
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_104
	j	.LBB0_18
.LBB0_105:
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_110
# %bb.106:
	#APP
	csrr	a2, 3288
	#NO_APP
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	lw	a3, 8(sp)                       # 4-byte Folded Reload
	add	a1, a3, a1
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	add	a1, a3, a1
	slli	a2, a2, 6
	csrr	a3, tmask
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	lw	t3, 4(sp)                       # 4-byte Folded Reload
	j	.LBB0_108
.LBB0_107:                              # %join_stub
                                        #   in Loop: Header=BB0_108 Depth=1
	vx_join	a4
	add	s9, s9, s0
	add	a1, a1, s8
	sltiu	a4, s9, 1024
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_110
.LBB0_108:                              # =>This Inner Loop Header: Depth=1
	srli	a7, s9, 6
	andi	a4, s9, 63
	or	a5, a7, s11
	or	a6, a4, a2
	slti	a4, a5, 17
	slti	t0, a6, 64
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_107
# %bb.109:                              #   in Loop: Header=BB0_108 Depth=1
	flw	fa5, 0(a1)
	slli	a7, a7, 2
	lw	t0, 24(t2)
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
	j	.LBB0_107
.LBB0_110:                              # %join_stub217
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
