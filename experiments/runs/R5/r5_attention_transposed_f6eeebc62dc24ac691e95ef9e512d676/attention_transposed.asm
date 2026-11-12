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
	sw	a0, 216(sp)
	#APP
	csrr	s7, 3283
	#NO_APP
	#APP
	csrr	s1, 3289
	#NO_APP
	#APP
	csrr	s0, 3295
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
	addi	t0, s6, 256
	slli	a1, t0, 4
	sw	a2, 56(sp)                      # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	li	a5, 0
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
	mv	t6, s0
	#APP
	.insn r4 43, 0, 0, t6, a1, a5, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a2, 1
	#APP
	.insn r 11, 4, 0, zero, t0, s5
	#NO_APP
	sltiu	a3, s7, 1024
	slli	a2, a2, 11
	sw	a2, 28(sp)                      # 4-byte Folded Spill
	vx_split_n	a6, a3
	slli	t1, s7, 2
	slli	s8, s1, 2
	sw	a3, 24(sp)                      # 4-byte Folded Spill
	beqz	a3, .LBB0_5
# %bb.3:                                # %.preheader32.preheader
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	add	a2, t1, a2
	add	a2, s0, a2
	csrr	a3, tmask
	mv	a4, s7
.LBB0_4:                                # %.preheader32
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s8
	sltiu	a5, a4, 1024
	vx_pred	a5, a3
	bnez	a5, .LBB0_4
.LBB0_5:                                # %join_stub261
	vx_join	a6
	li	s2, 3
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	slli	s2, s2, 11
	sltiu	s9, s7, 16
	vx_split_n	a2, s9
	beqz	s9, .LBB0_8
# %bb.6:                                # %.preheader30.preheader
	add	a4, t1, s2
	csrr	a3, tmask
	add	a4, s0, a4
	lui	a5, 1046528
	mv	a6, s7
.LBB0_7:                                # %.preheader30
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s1
	add	a4, a4, s8
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
.LBB0_8:                                # %join_stub260
	add	a7, s0, s2
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lui	a2, 2
	addi	a3, a2, -1984
	vx_split_n	a2, s9
	sw	a7, 184(sp)                     # 4-byte Folded Spill
	beqz	s9, .LBB0_12
# %bb.9:                                # %.preheader28.preheader
	add	a4, s2, t1
	add	a4, a4, s0
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, s7
.LBB0_10:                               # %.preheader28
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s1
	add	a4, a4, s8
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
# %bb.11:                               # %.loopexit29.loopexit
	lw	a7, 184(sp)                     # 4-byte Folded Reload
.LBB0_12:                               # %join_stub259
	add	a3, s0, a3
	sw	a3, 8(sp)                       # 4-byte Folded Spill
	vx_join	a2
	sw	a0, 20(sp)                      # 4-byte Folded Spill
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
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_16
# %bb.15:
	li	a2, 0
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
	add	t6, s0, t6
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
	add	t6, s0, t6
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
	addi	a0, a1, 1
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 2
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	slli	a4, s7, 3
	andi	a0, s7, -4
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	lui	a6, 3
	addi	a0, a7, 128
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	srli	a5, s7, 2
	sw	t1, 12(sp)                      # 4-byte Folded Spill
	add	a3, t1, s0
	slli	a1, s7, 5
	slli	s10, s1, 5
	slli	a7, s7, 1
	lui	t0, 524288
	fmv.w.x	fs2, zero
	lui	a0, 1046528
	lui	t1, 253952
	lui	ra, 522240
	sw	t2, 112(sp)                     # 4-byte Folded Spill
	addi	t2, a2, -1920
	addi	t3, a2, 1344
	andi	a4, a4, -32
	addi	t4, a2, 128
	addi	t5, a2, 640
	addi	t6, a2, 704
	addi	a6, a6, -704
	mv	s3, s0
	slli	s0, a5, 9
	addi	a2, a2, 156
	add	s2, a3, s2
	add	a7, a7, s3
	slli	a5, a5, 10
	addi	t0, t0, 2
	sw	t0, 40(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs3, a0
	fmv.w.x	fs4, t1
	fmv.w.x	fs5, ra
	add	t2, s3, t2
	sw	t2, 36(sp)                      # 4-byte Folded Spill
	lw	t1, 112(sp)                     # 4-byte Folded Reload
	add	t3, s3, t3
	sw	t3, 32(sp)                      # 4-byte Folded Spill
	slli	a0, a4, 2
	add	t5, s3, t5
	sw	t5, 212(sp)                     # 4-byte Folded Spill
	add	t6, s3, t6
	sw	t6, 100(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 1
	add	s0, s0, s3
	add	t0, a3, a2
	add	a2, s3, a2
	add	a7, a7, a6
	sw	a7, 72(sp)                      # 4-byte Folded Spill
	lw	a7, 28(sp)                      # 4-byte Folded Reload
	add	a5, a7, a5
	add	a3, a3, a6
	add	a0, s3, a0
	add	a4, s3, a4
	addi	a7, s0, 256
	sw	a7, 96(sp)                      # 4-byte Folded Spill
	addi	a7, t0, 484
	sw	a7, 140(sp)                     # 4-byte Folded Spill
	add	a1, a2, a1
	addi	a7, t0, 548
	sw	a7, 64(sp)                      # 4-byte Folded Spill
	addi	a7, t0, 612
	sw	a7, 136(sp)                     # 4-byte Folded Spill
	addi	a7, t0, 1124
	sw	a7, 132(sp)                     # 4-byte Folded Spill
	sw	s3, 16(sp)                      # 4-byte Folded Spill
	add	a5, a5, s3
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
	addi	a0, a5, 568
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	addi	a0, a5, 512
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	slli	s0, s1, 1
	li	t0, 16
	lui	t2, 2048
	li	t3, 56
	sw	s2, 152(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 64
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	sw	a1, 68(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 640
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	li	t4, 0
	sw	zero, 52(sp)                    # 4-byte Folded Spill
	li	a4, 0
	sw	s7, 148(sp)                     # 4-byte Folded Spill
	sw	s9, 144(sp)                     # 4-byte Folded Spill
	j	.LBB0_19
.LBB0_17:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
.LBB0_18:                               # %join_stub242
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
                                        #     Child Loop BB0_74 Depth 2
                                        #     Child Loop BB0_88 Depth 2
                                        #     Child Loop BB0_91 Depth 2
                                        #     Child Loop BB0_94 Depth 2
                                        #     Child Loop BB0_97 Depth 2
                                        #     Child Loop BB0_99 Depth 2
                                        #     Child Loop BB0_103 Depth 2
                                        #     Child Loop BB0_105 Depth 2
	li	a0, 17
	blt	t0, t1, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_19 Depth=1
	mv	a0, t1
.LBB0_21:                               #   in Loop: Header=BB0_19 Depth=1
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	lw	a6, 212(sp)                     # 4-byte Folded Reload
	bge	a4, a0, .LBB0_106
# %bb.22:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a1, s5
	#NO_APP
	li	a0, 17
	blt	t0, t1, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_19 Depth=1
	mv	a0, t1
.LBB0_24:                               #   in Loop: Header=BB0_19 Depth=1
	addi	a5, a4, 8
	bge	a5, a0, .LBB0_27
# %bb.25:                               #   in Loop: Header=BB0_19 Depth=1
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_19 Depth=1
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a1, a0
	#NO_APP
	not	a0, a4
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 7
	andi	a0, a0, 1024
	lw	t6, 36(sp)                      # 4-byte Folded Reload
	add	t6, t6, a0
	slli	a2, a1, 4
	add	a1, a1, a5
	add	a1, a2, a1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a2, 3288
	#NO_APP
	lw	t6, 32(sp)                      # 4-byte Folded Reload
	add	t6, t6, a0
	slli	a2, a2, 6
	lw	a0, 44(sp)                      # 4-byte Folded Reload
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
	fmv.s	ft0, fs2
	fmv.s	ft1, fs2
	fmv.s	ft2, fs2
	fmv.s	ft3, fs2
	fmv.s	ft4, fs2
	fmv.s	ft5, fs2
	fmv.s	ft6, fs2
	fmv.s	ft7, fs2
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
	vx_split_n	a3, s9
.Lpcrel_hi9:
	auipc	t2, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_10)
	lui	a0, 260096
	fmv.w.x	fa5, a0
	lui	a0, 520192
	fmv.w.x	fa4, a0
	sw	ra, 188(sp)                     # 4-byte Folded Spill
	beqz	s9, .LBB0_65
# %bb.30:                               #   in Loop: Header=BB0_19 Depth=1
	sw	a3, 156(sp)                     # 4-byte Folded Spill
	addi	a5, a4, 1
	addi	t5, a4, 2
	addi	t6, a4, 3
	addi	s3, a4, 4
	addi	ra, a4, 5
	addi	a0, a4, 6
	addi	a3, a4, 7
	csrr	t4, tmask
	sltiu	a5, a5, 17
	lw	s9, 68(sp)                      # 4-byte Folded Reload
	lw	s4, 140(sp)                     # 4-byte Folded Reload
	j	.LBB0_32
.LBB0_31:                               # %join_stub250
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa3, fa2
	vx_join	a6
	fmax.s	fa3, fa3, fa1
	add	s7, s7, s1
	add	s9, s9, s10
	fsw	fa3, 0(s4)
	add	s4, s4, s8
	sltiu	a6, s7, 16
	xori	a6, a6, 1
	vx_pred_n	a6, t4
	bnez	a6, .LBB0_48
.LBB0_32:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	a6, a4, 17
	add	s2, s11, s7
	slt	a7, s2, a4
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa3, fs3
	beqz	a7, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -28(s9)
	fmul.s	fa3, fa3, fs4
.LBB0_34:                               # %join_stub257
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	a6
	slt	a6, a4, s2
	and	a7, a5, a6
	vx_split_n	a6, a7
	fmv.s	fa1, fs3
	beqz	a7, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, -24(s9)
	fmul.s	fa1, fa2, fs4
.LBB0_36:                               # %join_stub256
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	a6
	sltiu	a6, t5, 17
	slt	a7, s2, t5
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa2, fs3
	beqz	a7, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, -20(s9)
	fmul.s	fa2, fa2, fs4
.LBB0_38:                               # %join_stub255
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	a6
	sltiu	a6, t6, 17
	slt	a7, s2, t6
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa3, fs3
	beqz	a7, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -16(s9)
	fmul.s	fa3, fa3, fs4
.LBB0_40:                               # %join_stub254
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a6
	sltiu	a6, s3, 17
	slt	a7, s2, s3
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa2, fs3
	beqz	a7, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, -12(s9)
	fmul.s	fa2, fa2, fs4
.LBB0_42:                               # %join_stub253
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	a6
	sltiu	a6, ra, 17
	slt	a7, s2, ra
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa3, fs3
	beqz	a7, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, -8(s9)
	fmul.s	fa3, fa3, fs4
.LBB0_44:                               # %join_stub252
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a6
	sltiu	a6, a0, 17
	slt	a7, s2, a0
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa2, fs3
	beqz	a7, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa2, -4(s9)
	fmul.s	fa2, fa2, fs4
.LBB0_46:                               # %join_stub251
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa1, fa3
	vx_join	a6
	sltiu	a6, a3, 17
	slt	a7, s2, a3
	xori	a7, a7, 1
	and	a7, a6, a7
	vx_split_n	a6, a7
	fmv.s	fa1, fs3
	beqz	a7, .LBB0_31
# %bb.47:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa1, 0(s9)
	fmul.s	fa1, fa1, fs4
	j	.LBB0_31
.LBB0_48:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	a0, tmask
	lw	a3, 152(sp)                     # 4-byte Folded Reload
	lw	a5, 64(sp)                      # 4-byte Folded Reload
	lw	s7, 148(sp)                     # 4-byte Folded Reload
	mv	t4, s7
	lw	s9, 144(sp)                     # 4-byte Folded Reload
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	lui	s4, 1046528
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
	fcvt.w.s	s4, fa1, rtz
	fcvt.s.w	fa1, s4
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
	vx_join	s3
	slti	a6, s4, 128
	xori	a6, a6, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	s3, a6
	beqz	a6, .LBB0_60
# %bb.50:                               #   in Loop: Header=BB0_55 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_51:                               # %join_stub235
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s3
	lui	s4, 1046528
.LBB0_52:                               # %join_stub236
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s2
.LBB0_53:                               # %join_stub237
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	t6
	fmv.s	fa3, fa2
.LBB0_54:                               # %join_stub249
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	t5
	fsw	fa3, 0(a5)
	add	t4, t4, s1
	add	a5, a5, s8
	add	a3, a3, s8
	sltiu	a6, t4, 16
	xori	a6, a6, 1
	vx_pred_n	a6, a0
	bnez	a6, .LBB0_64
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
	fmv.s	fa2, fs5
	bnez	a6, .LBB0_53
# %bb.57:                               #   in Loop: Header=BB0_55 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a6, fa3, fa2
	vx_split	s2, a6
	fmv.w.x	fa2, zero
	bnez	a6, .LBB0_52
# %bb.58:                               #   in Loop: Header=BB0_55 Depth=2
	lw	a6, 208(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a6)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a6, fa0, fa1
	lui	s3, 258048
	fmv.w.x	fa2, s3
	xor	a6, a6, zero
	snez	a6, a6
	vx_split	s3, a6
	fmv.s	fa0, fa2
	bnez	a6, .LBB0_49
# %bb.59:                               #   in Loop: Header=BB0_55 Depth=2
	lui	a6, 782336
	fmv.w.x	fa0, a6
	j	.LBB0_49
.LBB0_60:                               #   in Loop: Header=BB0_55 Depth=2
	slti	a7, s4, -126
	slli	a6, s4, 23
	vx_split_n	s4, a7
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
.LBB0_63:                               # %join_stub234
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	s4
	j	.LBB0_51
.LBB0_64:                               # %.loopexit27.loopexit
                                        #   in Loop: Header=BB0_19 Depth=1
	lw	a6, 212(sp)                     # 4-byte Folded Reload
	lw	a3, 156(sp)                     # 4-byte Folded Reload
	j	.LBB0_66
.LBB0_65:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lui	s4, 1046528
.LBB0_66:                               # %join_stub258
                                        #   in Loop: Header=BB0_19 Depth=1
	slli	a0, ra, 3
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	lui	a0, 782336
	fmv.w.x	fa3, a0
	lui	a0, 258048
	fmv.w.x	fa2, a0
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	sltiu	t4, s7, 128
	vx_split_n	t5, t4
	beqz	t4, .LBB0_86
# %bb.67:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	t6, tmask
	lw	ra, 136(sp)                     # 4-byte Folded Reload
	mv	s3, s7
	j	.LBB0_74
.LBB0_68:                               #   in Loop: Header=BB0_74 Depth=2
	fadd.s	fa0, fa0, ft0
	lw	a6, 204(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a6)
	lw	a6, 200(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a6)
	lw	a6, 196(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a6)
	lw	a6, 192(sp)                     # 4-byte Folded Reload
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s4, fa0, rtz
	fcvt.s.w	fa0, s4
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
	vx_join	s2
	slti	a6, s4, 128
	xori	a6, a6, 1
	fmadd.s	fa0, fa1, fa0, ft0
	fmadd.s	fa0, fa1, fa0, fa2
	fmadd.s	fa0, fa1, fa0, fa5
	fmadd.s	fa1, fa1, fa0, fa5
	vx_split_n	s2, a6
	beqz	a6, .LBB0_81
# %bb.69:                               #   in Loop: Header=BB0_74 Depth=2
	fmul.s	fa1, fa1, fa4
	fadd.s	fa0, fa1, fa1
.LBB0_70:                               # %join_stub239
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s2
	lui	s4, 1046528
.LBB0_71:                               # %join_stub240
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	a5
.LBB0_72:                               # %join_stub241
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	a3
	fmv.s	fa1, fa0
	lw	a6, 212(sp)                     # 4-byte Folded Reload
.LBB0_73:                               # %join_stub246
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	a0
	fsw	fa1, 0(ra)
	add	s3, s3, s1
	add	ra, ra, s8
	sltiu	a0, s3, 128
	xori	a0, a0, 1
	vx_pred_n	a0, t6
	bnez	a0, .LBB0_85
.LBB0_74:                               # %.preheader25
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
	fmv.w.x	fa1, s4
	beqz	a5, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_74 Depth=2
	flw	fa1, -640(ra)
	fmul.s	fa1, fa1, fs4
.LBB0_76:                               # %join_stub247
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	a3
	slli	a0, a0, 2
	add	a3, a7, a0
	add	a0, a6, a0
	flw	fa0, 0(a3)
	flw	ft0, 0(a0)
	fmax.s	fa0, fa0, ft0
	fsub.s	fa1, fa1, fa0
	feq.s	a0, fa1, fa1
	xori	a3, a0, 1
	vx_split	a0, a3
	bnez	a3, .LBB0_73
# %bb.77:                               #   in Loop: Header=BB0_74 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a5, fa0, fa1
	vx_split	a3, a5
	lui	a6, 522240
	fmv.w.x	fa0, a6
	bnez	a5, .LBB0_72
# %bb.78:                               #   in Loop: Header=BB0_74 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a6, fa1, fa0
	vx_split	a5, a6
	fmv.w.x	fa0, zero
	bnez	a6, .LBB0_71
# %bb.79:                               #   in Loop: Header=BB0_74 Depth=2
	lw	a6, 208(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a6)
	fmul.s	fa0, fa1, fa0
	fmv.w.x	ft0, zero
	fle.s	a6, ft0, fa0
	xor	a6, a6, zero
	snez	a6, a6
	vx_split	s2, a6
	fmv.s	ft0, fa2
	bnez	a6, .LBB0_68
# %bb.80:                               #   in Loop: Header=BB0_74 Depth=2
	fmv.s	ft0, fa3
	j	.LBB0_68
.LBB0_81:                               #   in Loop: Header=BB0_74 Depth=2
	slti	a7, s4, -126
	slli	a6, s4, 23
	vx_split_n	s4, a7
	beqz	a7, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_74 Depth=2
	lui	a7, 309248
	add	a6, a6, a7
	fmv.w.x	fa0, a6
	fmul.s	fa1, fa1, fa0
	lui	a6, 210944
	fmv.w.x	fa0, a6
	fmul.s	fa0, fa1, fa0
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	j	.LBB0_84
.LBB0_83:                               #   in Loop: Header=BB0_74 Depth=2
	lui	a7, 260096
	add	a6, a6, a7
	fmv.w.x	fa0, a6
	fmul.s	fa0, fa1, fa0
	lw	a7, 184(sp)                     # 4-byte Folded Reload
.LBB0_84:                               # %join_stub238
                                        #   in Loop: Header=BB0_74 Depth=2
	vx_join	s4
	j	.LBB0_70
.LBB0_85:                               # %.loopexit26.loopexit
                                        #   in Loop: Header=BB0_19 Depth=1
	lw	ra, 188(sp)                     # 4-byte Folded Reload
.LBB0_86:                               # %join_stub248
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	a0, s9
	beqz	s9, .LBB0_89
# %bb.87:                               # %.preheader23.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	a1, tmask
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	mv	a4, s7
.LBB0_88:                               # %.preheader23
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
	add	a4, a4, s1
	add	a2, a2, s10
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_88
.LBB0_89:                               # %join_stub245
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	s2, t4
	beqz	t4, .LBB0_93
# %bb.90:                               # %.preheader21.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	s3, tmask
	lw	s4, 136(sp)                     # 4-byte Folded Reload
	mv	s9, s7
	lw	s7, 72(sp)                      # 4-byte Folded Reload
.LBB0_91:                               # %.preheader21
                                        #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s4)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s9, s9, s1
	add	s4, s4, s8
	sh	a0, 0(s7)
	add	s7, s7, s0
	sltiu	a0, s9, 128
	vx_pred	a0, s3
	bnez	a0, .LBB0_91
# %bb.92:                               # %.loopexit22.loopexit
                                        #   in Loop: Header=BB0_19 Depth=1
	lw	s7, 148(sp)                     # 4-byte Folded Reload
	lw	s9, 144(sp)                     # 4-byte Folded Reload
	lw	ra, 188(sp)                     # 4-byte Folded Reload
.LBB0_93:                               # %join_stub244
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	s2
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
	li	t0, -16
	lui	t1, 256
	li	t2, 48
	lw	t4, 180(sp)                     # 4-byte Folded Reload
.LBB0_94:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(a5)
	flw	fa4, -568(a6)
	flw	fa3, -560(a6)
	flw	fa2, -552(a6)
	flw	fa1, -544(a6)
	flw	ft1, -56(a6)
	flw	ft3, -48(a6)
	flw	ft5, -40(a6)
	flw	ft7, -32(a6)
	flw	fa0, -536(a6)
	flw	fa6, -528(a6)
	flw	fa7, -520(a6)
	flw	ft8, -512(a6)
	flw	ft9, -24(a6)
	flw	ft10, -16(a6)
	flw	ft11, -8(a6)
	flw	fs6, 0(a6)
	flw	fs7, 8(a5)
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
	fmul.s	ft1, ft1, fs7
	fmul.s	ft3, fs7, ft3
	fmul.s	ft5, fs7, ft5
	fmul.s	ft7, fs7, ft7
	fmul.s	fs1, fs7, ft9
	fmul.s	fa1, fs7, ft10
	fmul.s	fa3, fs7, ft11
	fmul.s	fa5, fs7, fs6
	or	a1, a0, t1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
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
	fsw	fs0, -480(a7)
	fsw	fa0, -472(a7)
	fsw	fa2, -464(a7)
	fsw	fa4, -456(a7)
	fsw	fs1, 32(a7)
	fsw	fa1, 40(a7)
	fsw	fa3, 48(a7)
	fsw	fa5, 56(a7)
	addi	t0, t0, 16
	addi	a6, a6, 64
	addi	a0, a0, 256
	addi	a7, a7, 64
	bltu	t0, t2, .LBB0_94
# %bb.95:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	a0, s9
	lw	t1, 112(sp)                     # 4-byte Folded Reload
	lui	t2, 2048
	li	t3, 56
	beqz	s9, .LBB0_100
# %bb.96:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	a1, tmask
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	lw	a4, 128(sp)                     # 4-byte Folded Reload
	mv	a5, s7
	li	t0, 16
.LBB0_97:                               # %.preheader20
                                        #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s1
	add	a3, a3, s8
	add	a2, a2, s8
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s8
	vx_pred	a6, a1
	bnez	a6, .LBB0_97
# %bb.98:                               #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	lw	a4, 124(sp)                     # 4-byte Folded Reload
	mv	a5, s7
.LBB0_99:                               #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -576(a3)
	flw	fa4, 0(a2)
	flw	fa3, 0(a3)
	add	a5, a5, s1
	add	a3, a3, s8
	add	a2, a2, s8
	sltiu	a6, a5, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a4)
	add	a4, a4, s8
	vx_pred	a6, a1
	bnez	a6, .LBB0_99
	j	.LBB0_101
.LBB0_100:                              #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	li	t0, 16
.LBB0_101:                              # %join_stub243
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	a0, s9
	beqz	s9, .LBB0_17
# %bb.102:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_19 Depth=1
	csrr	a1, tmask
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	lw	a3, 152(sp)                     # 4-byte Folded Reload
	mv	a4, s7
.LBB0_103:                              # %.preheader
                                        #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s8
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_103
# %bb.104:                              #   in Loop: Header=BB0_19 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	mv	a4, s7
.LBB0_105:                              #   Parent Loop BB0_19 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s8
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_105
	j	.LBB0_18
.LBB0_106:
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_111
# %bb.107:
	#APP
	csrr	a2, 3288
	#NO_APP
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	add	a1, a3, a1
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	add	a1, a3, a1
	slli	a2, a2, 6
	csrr	a3, tmask
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_109
.LBB0_108:                              # %join_stub
                                        #   in Loop: Header=BB0_109 Depth=1
	vx_join	a4
	add	s7, s7, s1
	add	a1, a1, s8
	sltiu	a4, s7, 1024
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_111
.LBB0_109:                              # =>This Inner Loop Header: Depth=1
	srli	a7, s7, 6
	andi	a4, s7, 63
	or	a5, a7, s11
	or	a6, a4, a2
	slti	a4, a5, 17
	slti	t0, a6, 64
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_108
# %bb.110:                              #   in Loop: Header=BB0_109 Depth=1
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
	j	.LBB0_108
.LBB0_111:                              # %join_stub233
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
