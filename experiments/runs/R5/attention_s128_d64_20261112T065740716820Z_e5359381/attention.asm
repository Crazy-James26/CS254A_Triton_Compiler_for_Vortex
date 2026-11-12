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
	csrr	t0, 3295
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
	addi	t1, s6, 256
	slli	a1, t1, 4
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	bnez	a0, .LBB0_2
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
	slli	a3, a3, 7
	add	a2, a3, a2
	mv	t6, t0
	#APP
	.insn r4 43, 0, 0, t6, a1, a0, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a0, 1
	#APP
	.insn r 11, 4, 0, zero, t1, s5
	#NO_APP
	sltiu	a2, s9, 1024
	slli	a0, a0, 11
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	vx_split_n	a0, a2
	slli	t2, s9, 2
	slli	s7, s0, 2
	sw	a2, 20(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_5
# %bb.3:                                # %.preheader30.preheader
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	add	a2, t2, a2
	add	a2, t0, a2
	csrr	a3, tmask
	mv	a4, s9
.LBB0_4:                                # %.preheader30
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s0
	add	a2, a2, s7
	sltiu	a5, a4, 1024
	vx_pred	a5, a3
	bnez	a5, .LBB0_4
.LBB0_5:                                # %join_stub260
	vx_join	a0
	li	a0, 3
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	slli	a0, a0, 11
	sltiu	a3, s9, 16
	vx_split_n	a2, a3
	sw	a3, 148(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_8
# %bb.6:                                # %.preheader28.preheader
	add	a4, t2, a0
	csrr	a3, tmask
	add	a4, t0, a4
	lui	a5, 1046528
	mv	a6, s9
.LBB0_7:                                # %.preheader28
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s0
	add	a4, a4, s7
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
.LBB0_8:                                # %join_stub259
	add	t3, t0, a0
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lui	a2, 2
	addi	a3, a2, -1984
	lw	a4, 148(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a4
	beqz	a4, .LBB0_11
# %bb.9:                                # %.preheader26.preheader
	add	a4, a0, t2
	add	a4, a4, t0
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, s9
.LBB0_10:                               # %.preheader26
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s0
	add	a4, a4, s7
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub258
	add	a3, t0, a3
	sw	a3, 4(sp)                       # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	#APP
	csrr	s11, 3286
	#NO_APP
	sw	s11, 0(sp)                      # 4-byte Folded Spill
	slli	s11, s11, 4
	addi	t5, s11, 16
	li	a2, 128
	bge	t5, a2, .LBB0_13
# %bb.12:
	blez	t5, .LBB0_15
.LBB0_13:
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	bnez	a2, .LBB0_15
# %bb.14:
	lui	a3, 524288
	lui	a4, 2
	addi	a3, a3, 2
	#APP
	.insn r 11, 6, 0, a3, t1, a3
	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	addi	a5, a1, 1
	addi	t6, a4, -1920
	add	t6, t0, t6
	slli	a3, a3, 7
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
	add	t6, t0, t6
	slli	a2, a2, 6
	#APP
	.insn r4 43, 0, 0, t6, a5, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_15:
	sw	t1, 120(sp)                     # 4-byte Folded Spill
	lui	a2, 2
	addi	a3, a1, 1
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 2
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	slli	a4, s9, 3
	andi	a1, s9, -4
	sw	a1, 112(sp)                     # 4-byte Folded Spill
	lui	a6, 3
	addi	a1, t3, 128
	sw	a1, 108(sp)                     # 4-byte Folded Spill
	srli	a5, s9, 2
	sw	t2, 8(sp)                       # 4-byte Folded Spill
	add	a3, t2, t0
	slli	a1, s9, 5
	sw	t3, 184(sp)                     # 4-byte Folded Spill
	mv	s2, t0
	slli	s10, s0, 5
	slli	a7, s9, 1
	lui	t0, 524288
	fmv.w.x	fs2, zero
	lui	s4, 1046528
	lui	t1, 253952
	lui	s8, 522240
	addi	t2, a2, -1920
	addi	t3, a2, 1344
	andi	a4, a4, -32
	addi	t4, a2, 128
	sw	t5, 116(sp)                     # 4-byte Folded Spill
	addi	t5, a2, 640
	addi	t6, a2, 704
	addi	a6, a6, -704
	slli	s1, a5, 9
	addi	a2, a2, 156
	add	ra, a3, a0
	add	a7, a7, s2
	slli	a5, a5, 10
	addi	t0, t0, 2
	sw	t0, 36(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs3, s4
	fmv.w.x	fs4, t1
	fmv.w.x	fs5, s8
	add	t2, s2, t2
	sw	t2, 32(sp)                      # 4-byte Folded Spill
	add	t3, s2, t3
	sw	t3, 28(sp)                      # 4-byte Folded Spill
	slli	a0, a4, 2
	add	t5, s2, t5
	lw	t1, 116(sp)                     # 4-byte Folded Reload
	add	t6, s2, t6
	sw	t6, 104(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 1
	add	s1, s1, s2
	add	t0, a3, a2
	add	a2, s2, a2
	add	a7, a7, a6
	sw	a7, 76(sp)                      # 4-byte Folded Spill
	lw	a7, 24(sp)                      # 4-byte Folded Reload
	add	a5, a7, a5
	add	a3, a3, a6
	add	a0, s2, a0
	add	a4, s2, a4
	addi	a7, s1, 256
	sw	a7, 100(sp)                     # 4-byte Folded Spill
	addi	a7, t0, 484
	sw	a7, 144(sp)                     # 4-byte Folded Spill
	add	a1, a2, a1
	addi	a7, t0, 548
	sw	a7, 68(sp)                      # 4-byte Folded Spill
	addi	a7, t0, 612
	sw	a7, 140(sp)                     # 4-byte Folded Spill
	addi	a7, t0, 1124
	sw	a7, 136(sp)                     # 4-byte Folded Spill
	sw	s2, 12(sp)                      # 4-byte Folded Spill
	add	a5, a5, s2
	lw	s2, 184(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 1188
	sw	a2, 96(sp)                      # 4-byte Folded Spill
	add	a0, a0, t4
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	addi	a0, a3, 256
	sw	a0, 132(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 320
	sw	a0, 128(sp)                     # 4-byte Folded Spill
	add	a4, a4, a6
	sw	a4, 88(sp)                      # 4-byte Folded Spill
	addi	a0, a5, 568
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	addi	a0, a5, 512
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	slli	a6, s0, 1
	li	t2, 127
	lui	t3, 2048
	sw	ra, 152(sp)                     # 4-byte Folded Spill
	addi	a0, ra, 64
	sw	a0, 124(sp)                     # 4-byte Folded Spill
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 640
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	sw	zero, 48(sp)                    # 4-byte Folded Spill
	li	a5, 0
	mv	s3, t5
	li	t4, 0
	lw	t0, 148(sp)                     # 4-byte Folded Reload
	sw	t5, 212(sp)                     # 4-byte Folded Spill
	sw	a6, 64(sp)                      # 4-byte Folded Spill
	sw	s9, 60(sp)                      # 4-byte Folded Spill
	j	.LBB0_18
.LBB0_16:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
.LBB0_17:                               # %join_stub241
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	t4, t4, 1
	lw	a5, 176(sp)                     # 4-byte Folded Reload
.LBB0_18:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_27 Depth 2
                                        #     Child Loop BB0_31 Depth 2
                                        #     Child Loop BB0_54 Depth 2
                                        #     Child Loop BB0_73 Depth 2
                                        #     Child Loop BB0_86 Depth 2
                                        #     Child Loop BB0_89 Depth 2
                                        #     Child Loop BB0_92 Depth 2
                                        #     Child Loop BB0_95 Depth 2
                                        #     Child Loop BB0_97 Depth 2
                                        #     Child Loop BB0_101 Depth 2
                                        #     Child Loop BB0_103 Depth 2
	li	a0, 128
	blt	t2, t1, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_18 Depth=1
	mv	a0, t1
.LBB0_20:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	lui	a7, 1046528
	bge	a5, a0, .LBB0_104
# %bb.21:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a1, s5
	#NO_APP
	li	a0, 128
	blt	t2, t1, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_18 Depth=1
	mv	a0, t1
.LBB0_23:                               #   in Loop: Header=BB0_18 Depth=1
	addi	a4, a5, 8
	bge	a4, a0, .LBB0_26
# %bb.24:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a1, a0
	#NO_APP
	not	a0, a5
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 7
	andi	a0, a0, 1024
	lw	t6, 32(sp)                      # 4-byte Folded Reload
	add	t6, t6, a0
	slli	a1, a1, 7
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
.LBB0_26:                               #   in Loop: Header=BB0_18 Depth=1
	sw	a4, 176(sp)                     # 4-byte Folded Spill
	slli	a1, t4, 31
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a2, ng
	#NO_APP
	srli	a3, a1, 21
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	sw	a3, 168(sp)                     # 4-byte Folded Spill
	add	a1, a1, a3
	srli	t5, a0, 1
	slli	a3, a0, 1
	sw	a2, 172(sp)                     # 4-byte Folded Spill
	sub	a2, a1, a2
	slli	a1, a0, 2
	andi	a3, a3, 2
	sw	a3, 160(sp)                     # 4-byte Folded Spill
	slli	a3, t5, 7
	andi	a1, a1, 4
	sw	a1, 164(sp)                     # 4-byte Folded Spill
	or	a3, a3, a1
	lw	a1, 100(sp)                     # 4-byte Folded Reload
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
	li	a6, 56
.LBB0_27:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a3)
	flw	fs9, -248(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a2, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a4, a6, .LBB0_27
# %bb.28:                               #   in Loop: Header=BB0_18 Depth=1
	sw	t4, 180(sp)                     # 4-byte Folded Spill
	andi	a0, a0, 1
	slli	a4, t5, 5
	sltiu	a1, a5, 128
.Lpcrel_hi0:
	auipc	a2, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a3, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a6, %pcrel_hi(.LCPI0_2)
	sw	a6, 208(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a6, %pcrel_hi(.LCPI0_3)
	sw	a6, 204(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a6, %pcrel_hi(.LCPI0_4)
	sw	a6, 200(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a6, %pcrel_hi(.LCPI0_5)
	sw	a6, 196(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a6, %pcrel_hi(.LCPI0_6)
	sw	a6, 192(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	t1, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	t2, %pcrel_hi(.LCPI0_8)
	lw	a6, 92(sp)                      # 4-byte Folded Reload
	add	a4, a6, a4
	slli	a0, a0, 2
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
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	a4, t0
.Lpcrel_hi9:
	auipc	t3, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t4, %pcrel_hi(.LCPI0_10)
	lui	a0, 260096
	fmv.w.x	fa5, a0
	lui	a0, 520192
	fmv.w.x	fa4, a0
	sw	t5, 188(sp)                     # 4-byte Folded Spill
	beqz	t0, .LBB0_64
# %bb.29:                               #   in Loop: Header=BB0_18 Depth=1
	sw	a4, 156(sp)                     # 4-byte Folded Spill
	addi	t6, a5, 2
	addi	s4, a5, 3
	addi	s8, a5, 4
	addi	ra, a5, 5
	addi	a0, a5, 6
	addi	a4, a5, 7
	csrr	t5, tmask
	mv	s1, s9
	lw	s9, 72(sp)                      # 4-byte Folded Reload
	lw	s3, 144(sp)                     # 4-byte Folded Reload
	mv	t0, s1
	j	.LBB0_31
.LBB0_30:                               # %join_stub249
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa3, fa3, fa2
	vx_join	a6
	fmax.s	fa3, fa3, fa1
	add	s1, s1, s0
	add	s9, s9, s10
	fsw	fa3, 0(s3)
	add	s3, s3, s7
	sltiu	a6, s1, 16
	xori	a6, a6, 1
	vx_pred_n	a6, t5
	bnez	a6, .LBB0_47
.LBB0_31:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	s2, s11, s1
	slt	a6, s2, a5
	xori	a6, a6, 1
	and	a7, a1, a6
	vx_split_n	a6, a7
	fmv.s	fa3, fs3
	beqz	a7, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa3, -28(s9)
	fmul.s	fa3, fa3, fs4
.LBB0_33:                               # %join_stub256
                                        #   in Loop: Header=BB0_31 Depth=2
	vx_join	a6
	slt	a6, a5, s2
	and	a7, a1, a6
	vx_split_n	a6, a7
	fmv.s	fa1, fs3
	beqz	a7, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa2, -24(s9)
	fmul.s	fa1, fa2, fs4
.LBB0_35:                               # %join_stub255
                                        #   in Loop: Header=BB0_31 Depth=2
	vx_join	a6
	slt	a6, s2, t6
	xori	a6, a6, 1
	and	a7, a1, a6
	vx_split_n	a6, a7
	fmv.s	fa2, fs3
	beqz	a7, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa2, -20(s9)
	fmul.s	fa2, fa2, fs4
.LBB0_37:                               # %join_stub254
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	a6
	slt	a6, s2, s4
	xori	a6, a6, 1
	and	a7, a1, a6
	vx_split_n	a6, a7
	fmv.s	fa3, fs3
	beqz	a7, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa3, -16(s9)
	fmul.s	fa3, fa3, fs4
.LBB0_39:                               # %join_stub253
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a6
	slt	a6, s2, s8
	xori	a6, a6, 1
	and	a7, a1, a6
	vx_split_n	a6, a7
	fmv.s	fa2, fs3
	beqz	a7, .LBB0_41
# %bb.40:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa2, -12(s9)
	fmul.s	fa2, fa2, fs4
.LBB0_41:                               # %join_stub252
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	a6
	slt	a6, s2, ra
	xori	a6, a6, 1
	and	a7, a1, a6
	vx_split_n	a6, a7
	fmv.s	fa3, fs3
	beqz	a7, .LBB0_43
# %bb.42:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa3, -8(s9)
	fmul.s	fa3, fa3, fs4
.LBB0_43:                               # %join_stub251
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a6
	slt	a6, s2, a0
	xori	a6, a6, 1
	and	a7, a1, a6
	vx_split_n	a6, a7
	fmv.s	fa2, fs3
	beqz	a7, .LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa2, -4(s9)
	fmul.s	fa2, fa2, fs4
.LBB0_45:                               # %join_stub250
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa3, fa1, fa3
	vx_join	a6
	slt	a6, s2, a4
	xori	a6, a6, 1
	and	a7, a1, a6
	vx_split_n	a6, a7
	fmv.s	fa1, fs3
	beqz	a7, .LBB0_30
# %bb.46:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa1, 0(s9)
	fmul.s	fa1, fa1, fs4
	j	.LBB0_30
.LBB0_47:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	a0, tmask
	lw	a4, 152(sp)                     # 4-byte Folded Reload
	lw	t5, 68(sp)                      # 4-byte Folded Reload
	mv	s9, t0
	mv	t6, t0
	lw	t0, 148(sp)                     # 4-byte Folded Reload
	lui	a7, 1046528
	lw	s3, 212(sp)                     # 4-byte Folded Reload
	j	.LBB0_54
.LBB0_48:                               #   in Loop: Header=BB0_54 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	a6, 204(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(a6)
	lw	a6, 200(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(a6)
	lw	a6, 196(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(a6)
	lw	a6, 192(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s8, fa1, rtz
	fcvt.s.w	fa1, s8
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(t3)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t4)
	vx_join	s4
	slti	a6, s8, 128
	xori	a6, a6, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	s4, a6
	beqz	a6, .LBB0_59
# %bb.49:                               #   in Loop: Header=BB0_54 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_50:                               # %join_stub234
                                        #   in Loop: Header=BB0_54 Depth=2
	vx_join	s4
.LBB0_51:                               # %join_stub235
                                        #   in Loop: Header=BB0_54 Depth=2
	vx_join	s3
	lw	s3, 212(sp)                     # 4-byte Folded Reload
.LBB0_52:                               # %join_stub236
                                        #   in Loop: Header=BB0_54 Depth=2
	vx_join	s1
	fmv.s	fa3, fa2
.LBB0_53:                               # %join_stub248
                                        #   in Loop: Header=BB0_54 Depth=2
	vx_join	s2
	fsw	fa3, 0(t5)
	add	t6, t6, s0
	add	t5, t5, s7
	add	a4, a4, s7
	sltiu	a6, t6, 16
	xori	a6, a6, 1
	vx_pred_n	a6, a0
	bnez	a6, .LBB0_63
.LBB0_54:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa3, 0(a4)
	flw	fa2, -64(t5)
	fmax.s	fa2, fa3, fa2
	fsub.s	fa3, fa3, fa2
	feq.s	a6, fa3, fa3
	xori	a6, a6, 1
	vx_split	s2, a6
	bnez	a6, .LBB0_53
# %bb.55:                               #   in Loop: Header=BB0_54 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	a6, fa2, fa3
	vx_split	s1, a6
	fmv.s	fa2, fs5
	bnez	a6, .LBB0_52
# %bb.56:                               #   in Loop: Header=BB0_54 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	a6, fa3, fa2
	vx_split	s3, a6
	fmv.w.x	fa2, zero
	bnez	a6, .LBB0_51
# %bb.57:                               #   in Loop: Header=BB0_54 Depth=2
	lw	a6, 208(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a6)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a6, fa0, fa1
	lui	s4, 258048
	fmv.w.x	fa2, s4
	xor	a6, a6, zero
	snez	a6, a6
	vx_split	s4, a6
	fmv.s	fa0, fa2
	bnez	a6, .LBB0_48
# %bb.58:                               #   in Loop: Header=BB0_54 Depth=2
	lui	a6, 782336
	fmv.w.x	fa0, a6
	j	.LBB0_48
.LBB0_59:                               #   in Loop: Header=BB0_54 Depth=2
	slti	a7, s8, -126
	slli	a6, s8, 23
	vx_split_n	s8, a7
	beqz	a7, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_54 Depth=2
	lui	a7, 309248
	add	a6, a6, a7
	fmv.w.x	fa2, a6
	fmul.s	fa3, fa3, fa2
	lui	a6, 210944
	fmv.w.x	fa2, a6
	fmul.s	fa2, fa3, fa2
	lui	a7, 1046528
	j	.LBB0_62
.LBB0_61:                               #   in Loop: Header=BB0_54 Depth=2
	lui	a7, 260096
	add	a6, a6, a7
	fmv.w.x	fa2, a6
	fmul.s	fa2, fa3, fa2
	lui	a7, 1046528
.LBB0_62:                               # %join_stub233
                                        #   in Loop: Header=BB0_54 Depth=2
	vx_join	s8
	j	.LBB0_50
.LBB0_63:                               # %.loopexit25.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	s2, 184(sp)                     # 4-byte Folded Reload
	lw	t5, 188(sp)                     # 4-byte Folded Reload
	lw	a4, 156(sp)                     # 4-byte Folded Reload
	j	.LBB0_65
.LBB0_64:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
.LBB0_65:                               # %join_stub257
                                        #   in Loop: Header=BB0_18 Depth=1
	slli	t5, t5, 3
	sw	t5, 156(sp)                     # 4-byte Folded Spill
	lui	a0, 782336
	fmv.w.x	fa3, a0
	lui	a0, 258048
	fmv.w.x	fa2, a0
	vx_join	a4
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	sltiu	t5, s9, 128
	vx_split_n	t6, t5
	beqz	t5, .LBB0_84
# %bb.66:                               # %.preheader219
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	ra, tmask
	lw	s4, 140(sp)                     # 4-byte Folded Reload
	mv	s8, s9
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
	fcvt.w.s	s3, fa0, rtz
	fcvt.s.w	fa0, s3
	fmadd.s	fa1, fa0, ft0, fa1
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	fa1, fa0, ft1, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t2)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t3)
	fmadd.s	ft2, fa1, ft3, ft2
	fmadd.s	ft0, fa1, ft2, ft0
	fmadd.s	fa0, fa1, ft0, fa0
	fmadd.s	fa0, fa1, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t4)
	vx_join	s2
	slti	a6, s3, 128
	xori	a6, a6, 1
	fmadd.s	fa0, fa1, fa0, ft0
	fmadd.s	fa0, fa1, fa0, fa2
	fmadd.s	fa0, fa1, fa0, fa5
	fmadd.s	fa1, fa1, fa0, fa5
	vx_split_n	s2, a6
	beqz	a6, .LBB0_80
# %bb.68:                               #   in Loop: Header=BB0_73 Depth=2
	fmul.s	fa1, fa1, fa4
	fadd.s	fa0, fa1, fa1
.LBB0_69:                               # %join_stub238
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	s2
	lw	s2, 184(sp)                     # 4-byte Folded Reload
	lw	s3, 212(sp)                     # 4-byte Folded Reload
.LBB0_70:                               # %join_stub239
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	s1
.LBB0_71:                               # %join_stub240
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	a4
	fmv.s	fa1, fa0
.LBB0_72:                               # %join_stub245
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	a0
	fsw	fa1, 0(s4)
	add	s8, s8, s0
	add	s4, s4, s7
	sltiu	a0, s8, 128
	xori	a0, a0, 1
	vx_pred_n	a0, ra
	bnez	a0, .LBB0_84
.LBB0_73:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a4, s8, 7
	srli	a0, s8, 3
	or	a4, a4, a5
	or	a6, a0, s11
	slt	a4, a6, a4
	xori	a4, a4, 1
	and	a6, a1, a4
	vx_split_n	a4, a6
	fmv.w.x	fa1, a7
	beqz	a6, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_73 Depth=2
	flw	fa1, -640(s4)
	fmul.s	fa1, fa1, fs4
.LBB0_75:                               # %join_stub246
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	a4
	slli	a0, a0, 2
	add	a4, s2, a0
	add	a0, s3, a0
	flw	fa0, 0(a4)
	flw	ft0, 0(a0)
	fmax.s	fa0, fa0, ft0
	fsub.s	fa1, fa1, fa0
	feq.s	a0, fa1, fa1
	xori	a4, a0, 1
	vx_split	a0, a4
	bnez	a4, .LBB0_72
# %bb.76:                               #   in Loop: Header=BB0_73 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	a6, fa0, fa1
	vx_split	a4, a6
	lui	s1, 522240
	fmv.w.x	fa0, s1
	bnez	a6, .LBB0_71
# %bb.77:                               #   in Loop: Header=BB0_73 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	a6, fa1, fa0
	vx_split	s1, a6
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
	vx_split	s2, a6
	fmv.s	ft0, fa2
	bnez	a6, .LBB0_67
# %bb.79:                               #   in Loop: Header=BB0_73 Depth=2
	fmv.s	ft0, fa3
	j	.LBB0_67
.LBB0_80:                               #   in Loop: Header=BB0_73 Depth=2
	slti	a7, s3, -126
	slli	a6, s3, 23
	vx_split_n	s3, a7
	beqz	a7, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_73 Depth=2
	lui	a7, 309248
	add	a6, a6, a7
	fmv.w.x	fa0, a6
	fmul.s	fa1, fa1, fa0
	lui	a6, 210944
	fmv.w.x	fa0, a6
	fmul.s	fa0, fa1, fa0
	lui	a7, 1046528
	j	.LBB0_83
.LBB0_82:                               #   in Loop: Header=BB0_73 Depth=2
	lui	a7, 260096
	add	a6, a6, a7
	fmv.w.x	fa0, a6
	fmul.s	fa0, fa1, fa0
	lui	a7, 1046528
.LBB0_83:                               # %join_stub237
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	s3
	j	.LBB0_69
.LBB0_84:                               # %join_stub247
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	t6
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	a0, t0
	beqz	t0, .LBB0_87
# %bb.85:                               # %.preheader22.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	lw	a3, 136(sp)                     # 4-byte Folded Reload
	mv	a4, s9
.LBB0_86:                               # %.preheader22
                                        #   Parent Loop BB0_18 Depth=1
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
	add	a3, a3, s7
	vx_pred	a5, a1
	bnez	a5, .LBB0_86
.LBB0_87:                               # %join_stub244
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	s1, t5
	beqz	t5, .LBB0_91
# %bb.88:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	s2, tmask
	lw	s3, 140(sp)                     # 4-byte Folded Reload
	lw	s4, 76(sp)                      # 4-byte Folded Reload
	mv	s8, s9
	lw	s9, 64(sp)                      # 4-byte Folded Reload
.LBB0_89:                               # %.preheader20
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s3)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s8, s8, s0
	add	s3, s3, s7
	sh	a0, 0(s4)
	add	s4, s4, s9
	sltiu	a0, s8, 128
	vx_pred	a0, s2
	bnez	a0, .LBB0_89
# %bb.90:                               # %.loopexit21.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	s2, 184(sp)                     # 4-byte Folded Reload
	lw	s3, 212(sp)                     # 4-byte Folded Reload
	lw	s9, 60(sp)                      # 4-byte Folded Reload
.LBB0_91:                               # %join_stub243
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	s1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	add	a0, a5, a0
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	slli	a1, a3, 1
	lw	a4, 156(sp)                     # 4-byte Folded Reload
	or	a2, a4, a3
	add	a3, a4, a3
	slli	a4, a4, 1
	slli	a5, a5, 8
	lw	a6, 96(sp)                      # 4-byte Folded Reload
	lw	a7, 168(sp)                     # 4-byte Folded Reload
	add	a6, a6, a7
	lw	t3, 88(sp)                      # 4-byte Folded Reload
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
	lw	a5, 104(sp)                     # 4-byte Folded Reload
	add	a5, a5, t1
	lw	a6, 84(sp)                      # 4-byte Folded Reload
	add	a6, a6, t2
	lw	a7, 80(sp)                      # 4-byte Folded Reload
	add	a7, a7, t2
	li	t0, -16
	lw	t1, 116(sp)                     # 4-byte Folded Reload
	lui	t2, 256
	li	t3, 48
	lw	t4, 180(sp)                     # 4-byte Folded Reload
.LBB0_92:                               #   Parent Loop BB0_18 Depth=1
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
	or	a1, a0, t2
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
	bltu	t0, t3, .LBB0_92
# %bb.93:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	t0, 148(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, t0
	li	t2, 127
	lui	t3, 2048
	beqz	t0, .LBB0_98
# %bb.94:                               # %.preheader19.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	lw	a3, 144(sp)                     # 4-byte Folded Reload
	lw	a4, 132(sp)                     # 4-byte Folded Reload
	mv	a5, s9
.LBB0_95:                               # %.preheader19
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s0
	add	a3, a3, s7
	add	a2, a2, s7
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s7
	vx_pred	a6, a1
	bnez	a6, .LBB0_95
# %bb.96:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	lw	a3, 136(sp)                     # 4-byte Folded Reload
	lw	a4, 128(sp)                     # 4-byte Folded Reload
	mv	a5, s9
.LBB0_97:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -576(a3)
	flw	fa4, 0(a2)
	flw	fa3, 0(a3)
	add	a5, a5, s0
	add	a3, a3, s7
	add	a2, a2, s7
	sltiu	a6, a5, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a4)
	add	a4, a4, s7
	vx_pred	a6, a1
	bnez	a6, .LBB0_97
	j	.LBB0_99
.LBB0_98:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
.LBB0_99:                               # %join_stub242
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	vx_split_n	a0, t0
	beqz	t0, .LBB0_16
# %bb.100:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 132(sp)                     # 4-byte Folded Reload
	lw	a3, 152(sp)                     # 4-byte Folded Reload
	mv	a4, s9
.LBB0_101:                              # %.preheader
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s0
	add	a2, a2, s7
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s7
	vx_pred	a5, a1
	bnez	a5, .LBB0_101
# %bb.102:                              #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	lw	a3, 124(sp)                     # 4-byte Folded Reload
	mv	a4, s9
.LBB0_103:                              #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s0
	add	a2, a2, s7
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s7
	vx_pred	a5, a1
	bnez	a5, .LBB0_103
	j	.LBB0_17
.LBB0_104:
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_109
# %bb.105:
	#APP
	csrr	a3, 3288
	#NO_APP
	lw	a1, 0(sp)                       # 4-byte Folded Reload
	slli	a1, a1, 10
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	lw	a4, 8(sp)                       # 4-byte Folded Reload
	add	a2, a4, a2
	lw	a4, 12(sp)                      # 4-byte Folded Reload
	add	a2, a4, a2
	slli	a3, a3, 6
	csrr	a4, tmask
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	lw	t3, 4(sp)                       # 4-byte Folded Reload
	j	.LBB0_107
.LBB0_106:                              # %join_stub
                                        #   in Loop: Header=BB0_107 Depth=1
	vx_join	a6
	add	s9, s9, s0
	add	a2, a2, s7
	sltiu	a5, s9, 1024
	xori	a5, a5, 1
	vx_pred_n	a5, a4
	bnez	a5, .LBB0_109
.LBB0_107:                              # =>This Inner Loop Header: Depth=1
	srli	a7, s9, 6
	andi	a5, s9, 63
	or	a6, a7, s11
	or	a5, a5, a3
	slti	a6, a6, 128
	slti	t0, a5, 64
	and	t0, a6, t0
	vx_split_n	a6, t0
	beqz	t0, .LBB0_106
# %bb.108:                              #   in Loop: Header=BB0_107 Depth=1
	flw	fa5, 0(a2)
	slli	a7, a7, 2
	lw	t0, 24(t2)
	andi	t1, s9, 960
	add	a7, t3, a7
	or	t1, t1, a1
	flw	fa4, 0(a7)
	#APP
	csrr	a7, 3287
	#NO_APP
	slli	t1, t1, 2
	add	t0, t0, t1
	fdiv.s	fa5, fa5, fa4
	slli	a7, a7, 15
	add	a7, t0, a7
	slli	a5, a5, 2
	add	a5, a7, a5
	fsw	fa5, 0(a5)
	j	.LBB0_106
.LBB0_109:                              # %join_stub232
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
