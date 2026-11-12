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
	addi	sp, sp, -432
	sw	ra, 428(sp)                     # 4-byte Folded Spill
	sw	a0, 216(sp)
	#APP
	csrr	ra, 3283
	#NO_APP
	#APP
	csrr	s9, 3289
	#NO_APP
	#APP
	csrr	s0, 3295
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
	addi	s1, s5, 256
	slli	a1, s1, 4
	sw	a2, 48(sp)                      # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	lui	a3, 524288
	addi	a3, a3, 1
	#APP
	.insn r 11, 6, 0, a3, s1, a3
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
	mv	t6, s0
	#APP
	.insn r4 43, 0, 0, t6, a1, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, s1, s4
	#NO_APP
	sltiu	a4, ra, 1024
	vx_split_n	a3, a4
	slli	a2, ra, 2
	slli	s2, s9, 2
	sw	a4, 20(sp)                      # 4-byte Folded Spill
	beqz	a4, .LBB0_5
# %bb.3:                                # %.preheader32.preheader
	add	a4, a2, s0
	lui	a5, 1
	add	a4, a4, a5
	csrr	a5, tmask
	mv	a6, ra
.LBB0_4:                                # %.preheader32
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s9
	add	a4, a4, s2
	sltiu	a7, a6, 1024
	vx_pred	a7, a5
	bnez	a7, .LBB0_4
.LBB0_5:                                # %join_stub242
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lui	s8, 2
	sltiu	a4, ra, 16
	vx_split_n	a3, a4
	sw	a4, 212(sp)                     # 4-byte Folded Spill
	beqz	a4, .LBB0_8
# %bb.6:                                # %.preheader30.preheader
	add	a5, a2, s0
	csrr	a4, tmask
	add	a5, a5, s8
	lui	a6, 1046528
	mv	a7, ra
.LBB0_7:                                # %.preheader30
                                        # =>This Inner Loop Header: Depth=1
	sw	a6, 0(a5)
	add	a7, a7, s9
	add	a5, a5, s2
	sltiu	t0, a7, 16
	vx_pred	t0, a4
	bnez	t0, .LBB0_7
.LBB0_8:                                # %join_stub241
	add	s6, s0, s8
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lui	a3, 2
	addi	a3, a3, 64
	lw	a5, 212(sp)                     # 4-byte Folded Reload
	vx_split_n	a4, a5
	beqz	a5, .LBB0_11
# %bb.9:                                # %.preheader28.preheader
	add	a5, a2, a3
	add	a5, s0, a5
	csrr	a6, tmask
	mv	a7, ra
.LBB0_10:                               # %.preheader28
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	add	a7, a7, s9
	add	a5, a5, s2
	sltiu	t0, a7, 16
	vx_pred	t0, a6
	bnez	t0, .LBB0_10
.LBB0_11:                               # %join_stub240
	add	t0, s0, a3
	vx_join	a4
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	#APP
	csrr	s11, 3286
	#NO_APP
	slli	s11, s11, 4
	addi	a0, s11, 16
	li	a4, 17
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	bge	a0, a4, .LBB0_13
# %bb.12:
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	blez	a0, .LBB0_15
.LBB0_13:
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_15
# %bb.14:
	li	a4, 0
	lui	a5, 524288
	addi	a5, a5, 2
	#APP
	.insn r 11, 6, 0, a5, s1, a5
	#NO_APP
	#APP
	csrr	a5, 3287
	#NO_APP
	lui	a6, 2
	addi	t6, a6, 128
	add	t6, s0, t6
	slli	a6, a5, 4
	add	a5, a6, a5
	addi	a6, a1, 1
	#APP
	.insn r4 43, 0, 0, t6, a6, a4, a5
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
	add	t6, s0, t6
	slli	a6, a6, 6
	#APP
	.insn r4 43, 0, 0, t6, a7, a6, a5
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_15:
	lui	a4, 2
	addi	a0, a1, 1
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	lui	a5, 3
	addi	a1, a1, 2
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	slli	a6, ra, 3
	andi	a0, ra, -4
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	lui	a7, 4
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	addi	a0, t0, 64
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	srli	t0, ra, 2
	add	a0, a2, s0
	slli	a1, ra, 5
	slli	a2, ra, 1
	li	t1, 9
	lui	t2, 524288
	fmv.w.x	fs0, zero
	lui	s8, 1046528
	lui	s10, 522240
	addi	t3, a4, 128
	addi	t4, a5, 1344
	andi	a6, a6, -32
	addi	t5, a5, 128
	addi	s7, a5, 640
	addi	t6, a5, 704
	addi	a7, a7, -704
	slli	t0, t0, 10
	addi	a5, a5, 156
	add	a4, a0, a4
	sw	a4, 144(sp)                     # 4-byte Folded Spill
	add	a2, a2, s0
	slli	t1, t1, 9
	add	a3, a0, a3
	sw	a3, 136(sp)                     # 4-byte Folded Spill
	addi	t2, t2, 2
	sw	t2, 32(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs1, s8
	fmv.w.x	fs2, s10
	add	t3, s0, t3
	sw	t3, 28(sp)                      # 4-byte Folded Spill
	add	t4, s0, t4
	sw	t4, 24(sp)                      # 4-byte Folded Spill
	slli	a3, a6, 2
	add	s7, s0, s7
	add	t6, s0, t6
	sw	t6, 92(sp)                      # 4-byte Folded Spill
	slli	a6, a6, 1
	add	t0, t0, s0
	add	a4, a0, a5
	add	a5, s0, a5
	add	a2, a2, a7
	sw	a2, 64(sp)                      # 4-byte Folded Spill
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	add	a2, a0, a7
	add	a3, s0, a3
	add	a0, s0, a6
	addi	a6, t0, 512
	sw	a6, 88(sp)                      # 4-byte Folded Spill
	addi	a6, a4, 484
	sw	a6, 132(sp)                     # 4-byte Folded Spill
	add	a1, a5, a1
	add	t0, t0, t1
	addi	a6, a4, 548
	sw	a6, 128(sp)                     # 4-byte Folded Spill
	add	a3, a3, t5
	sw	a3, 80(sp)                      # 4-byte Folded Spill
	addi	a3, a4, 612
	sw	a3, 124(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1124
	sw	a3, 56(sp)                      # 4-byte Folded Spill
	addi	a3, a5, 1188
	sw	a3, 76(sp)                      # 4-byte Folded Spill
	add	a0, a0, a7
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 256
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 320
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	slli	s10, s9, 5
	slli	s8, s9, 1
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 640
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	sw	t0, 84(sp)                      # 4-byte Folded Spill
	addi	t0, t0, 24
	sw	t0, 68(sp)                      # 4-byte Folded Spill
	li	a6, 0
	sw	zero, 44(sp)                    # 4-byte Folded Spill
	li	a5, 0
	lui	s3, 1046528
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	s4, 172(sp)                     # 4-byte Folded Spill
	sw	s5, 180(sp)                     # 4-byte Folded Spill
	sw	s1, 104(sp)                     # 4-byte Folded Spill
	sw	s6, 176(sp)                     # 4-byte Folded Spill
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	j	.LBB0_18
.LBB0_16:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
.LBB0_17:                               # %join_stub223
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	addi	a6, a6, 1
	mv	a5, a7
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
	li	a0, 17
	li	a2, 16
	blt	a2, a1, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_18 Depth=1
	mv	a0, a1
.LBB0_20:                               #   in Loop: Header=BB0_18 Depth=1
	bge	a5, a0, .LBB0_104
# %bb.21:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s1, s4
	#NO_APP
	li	a0, 17
	li	a2, 16
	blt	a2, a1, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_18 Depth=1
	mv	a0, a1
.LBB0_23:                               #   in Loop: Header=BB0_18 Depth=1
	addi	a4, a5, 8
	bge	a4, a0, .LBB0_26
# %bb.24:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, s1, a0
	#NO_APP
	andi	a0, a5, 8
	#APP
	csrr	a1, 3287
	#NO_APP
	seqz	a0, a0
	slli	t6, a0, 11
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	add	t6, a2, t6
	slli	a2, a1, 4
	add	a1, a1, a4
	add	a1, a2, a1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	lw	a3, 40(sp)                      # 4-byte Folded Reload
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
	lw	t6, 24(sp)                      # 4-byte Folded Reload
	add	t6, t6, a0
	slli	a2, a2, 6
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_26:                               #   in Loop: Header=BB0_18 Depth=1
	sw	a4, 164(sp)                     # 4-byte Folded Spill
	sw	a6, 168(sp)                     # 4-byte Folded Spill
	andi	a0, a6, 1
	#APP
	csrr	a1, tid
	#NO_APP
	#APP
	csrr	a4, ng
	#NO_APP
	slli	a2, a0, 10
	sw	a2, 156(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 11
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	add	a0, a2, a0
	srli	s1, a1, 1
	slli	a3, a1, 1
	sw	a4, 160(sp)                     # 4-byte Folded Spill
	sub	a2, a0, a4
	andi	a0, a1, 1
	andi	a3, a3, 2
	sw	a3, 148(sp)                     # 4-byte Folded Spill
	slli	a1, s1, 8
	slli	a0, a0, 2
	or	a1, a1, a0
	lw	a3, 88(sp)                      # 4-byte Folded Reload
	sw	a1, 152(sp)                     # 4-byte Folded Spill
	add	a3, a3, a1
	li	a4, -8
	fmv.s	ft0, fs0
	fmv.s	ft1, fs0
	fmv.s	ft2, fs0
	fmv.s	ft3, fs0
	fmv.s	ft4, fs0
	fmv.s	ft5, fs0
	fmv.s	ft6, fs0
	fmv.s	ft7, fs0
	lui	a6, 4096
	li	a7, 120
.LBB0_27:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -512(a3)
	flw	fs9, -504(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a2, a6
	addi	a4, a4, 8
	addi	a2, a2, 16
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	addi	a3, a3, 16
	bltu	a4, a7, .LBB0_27
# %bb.28:                               #   in Loop: Header=BB0_18 Depth=1
	slli	a3, s1, 5
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi1:
	auipc	a2, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi2:
	auipc	a4, %pcrel_hi(.LCPI0_3)
	sw	a4, 208(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a4, %pcrel_hi(.LCPI0_4)
	sw	a4, 204(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a4, %pcrel_hi(.LCPI0_5)
	sw	a4, 200(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a4, %pcrel_hi(.LCPI0_6)
	sw	a4, 196(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a4, %pcrel_hi(.LCPI0_7)
	sw	a4, 192(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	a4, %pcrel_hi(.LCPI0_8)
	sw	a4, 188(sp)                     # 4-byte Folded Spill
.Lpcrel_hi8:
	auipc	t1, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi9:
	auipc	t2, %pcrel_hi(.LCPI0_10)
	lw	a4, 80(sp)                      # 4-byte Folded Reload
	add	a3, a4, a3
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
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	vx_split_n	a4, a0
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_11)
	lui	a3, 260096
	fmv.w.x	fa5, a3
	lui	a3, 520192
	fmv.w.x	fa4, a3
.Lpcrel_hi11:
	auipc	t4, %pcrel_hi(.LCPI0_0)
	sw	s1, 184(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_64
# %bb.29:                               #   in Loop: Header=BB0_18 Depth=1
	sw	a4, 112(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 1
	addi	t6, a5, 2
	addi	s1, a5, 3
	mv	s5, ra
	addi	ra, a5, 4
	addi	a0, a5, 5
	addi	a3, a5, 6
	addi	a4, a5, 7
	csrr	t5, tmask
	sltiu	a6, a6, 17
	lw	s0, 60(sp)                      # 4-byte Folded Reload
	lw	s3, 132(sp)                     # 4-byte Folded Reload
	j	.LBB0_31
.LBB0_30:                               # %join_stub231
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa3, fa3, fa2
	vx_join	s4
	fmax.s	fa3, fa3, fa1
	add	s5, s5, s9
	add	s0, s0, s10
	fsw	fa3, 0(s3)
	add	s3, s3, s2
	sltiu	a7, s5, 16
	xori	a7, a7, 1
	vx_pred_n	a7, t5
	bnez	a7, .LBB0_47
.LBB0_31:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	s4, a5, 17
	add	s6, s11, s5
	slt	a7, s6, a5
	xori	a7, a7, 1
	and	a7, s4, a7
	vx_split_n	s4, a7
	fmv.s	fa3, fs1
	beqz	a7, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa3, -28(s0)
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa3, fa3, fa2
.LBB0_33:                               # %join_stub238
                                        #   in Loop: Header=BB0_31 Depth=2
	vx_join	s4
	slt	a7, a5, s6
	and	a7, a6, a7
	vx_split_n	s4, a7
	fmv.s	fa1, fs1
	beqz	a7, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa2, -24(s0)
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa1, fa2, fa1
.LBB0_35:                               # %join_stub237
                                        #   in Loop: Header=BB0_31 Depth=2
	vx_join	s4
	sltiu	a7, t6, 17
	slt	s4, s6, t6
	xori	s4, s4, 1
	and	a7, a7, s4
	vx_split_n	s4, a7
	fmv.s	fa2, fs1
	beqz	a7, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa2, -20(s0)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa2, fa2, fa0
.LBB0_37:                               # %join_stub236
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	s4
	sltiu	a7, s1, 17
	slt	s4, s6, s1
	xori	s4, s4, 1
	and	a7, a7, s4
	vx_split_n	s4, a7
	fmv.s	fa3, fs1
	beqz	a7, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa3, -16(s0)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa3, fa3, fa0
.LBB0_39:                               # %join_stub235
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	s4
	sltiu	a7, ra, 17
	slt	s4, s6, ra
	xori	s4, s4, 1
	and	a7, a7, s4
	vx_split_n	s4, a7
	fmv.s	fa2, fs1
	beqz	a7, .LBB0_41
# %bb.40:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa2, -12(s0)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa2, fa2, fa0
.LBB0_41:                               # %join_stub234
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	s4
	sltiu	a7, a0, 17
	slt	s4, s6, a0
	xori	s4, s4, 1
	and	a7, a7, s4
	vx_split_n	s4, a7
	fmv.s	fa3, fs1
	beqz	a7, .LBB0_43
# %bb.42:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa3, -8(s0)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa3, fa3, fa0
.LBB0_43:                               # %join_stub233
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	s4
	sltiu	a7, a3, 17
	slt	s4, s6, a3
	xori	s4, s4, 1
	and	a7, a7, s4
	vx_split_n	s4, a7
	fmv.s	fa2, fs1
	beqz	a7, .LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa2, -4(s0)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa2, fa2, fa0
.LBB0_45:                               # %join_stub232
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa3, fa1, fa3
	vx_join	s4
	sltiu	a7, a4, 17
	slt	s4, s6, a4
	xori	s4, s4, 1
	and	a7, a7, s4
	vx_split_n	s4, a7
	fmv.s	fa1, fs1
	beqz	a7, .LBB0_30
# %bb.46:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa1, 0(s0)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa1, fa1, fa0
	j	.LBB0_30
.LBB0_47:                               #   in Loop: Header=BB0_18 Depth=1
	lw	s4, 172(sp)                     # 4-byte Folded Reload
	lw	s5, 180(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	csrr	a0, tmask
	lw	a3, 144(sp)                     # 4-byte Folded Reload
	lw	a4, 128(sp)                     # 4-byte Folded Reload
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	mv	a6, ra
	lw	s6, 176(sp)                     # 4-byte Folded Reload
	lui	s3, 1046528
	j	.LBB0_54
.LBB0_48:                               #   in Loop: Header=BB0_54 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	a7, 204(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(a7)
	lw	a7, 200(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(a7)
	lw	a7, 196(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(a7)
	lw	a7, 192(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s3, fa1, rtz
	fcvt.s.w	fa1, s3
	fmadd.s	fa3, fa1, fa0, fa3
	lw	a7, 188(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(a7)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(t2)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	s1
	slti	a7, s3, 128
	xori	a7, a7, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	s1, a7
	beqz	a7, .LBB0_59
# %bb.49:                               #   in Loop: Header=BB0_54 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_50:                               # %join_stub216
                                        #   in Loop: Header=BB0_54 Depth=2
	vx_join	s1
	lui	s3, 1046528
.LBB0_51:                               # %join_stub217
                                        #   in Loop: Header=BB0_54 Depth=2
	vx_join	s0
.LBB0_52:                               # %join_stub218
                                        #   in Loop: Header=BB0_54 Depth=2
	vx_join	t6
	fmv.s	fa3, fa2
.LBB0_53:                               # %join_stub230
                                        #   in Loop: Header=BB0_54 Depth=2
	vx_join	t5
	fsw	fa3, 0(a4)
	add	a6, a6, s9
	add	a4, a4, s2
	add	a3, a3, s2
	sltiu	a7, a6, 16
	xori	a7, a7, 1
	vx_pred_n	a7, a0
	bnez	a7, .LBB0_63
.LBB0_54:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa3, 0(a3)
	flw	fa2, -64(a4)
	fmax.s	fa2, fa3, fa2
	fsub.s	fa3, fa3, fa2
	feq.s	a7, fa3, fa3
	xori	a7, a7, 1
	vx_split	t5, a7
	bnez	a7, .LBB0_53
# %bb.55:                               #   in Loop: Header=BB0_54 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a7, fa2, fa3
	vx_split	t6, a7
	fmv.s	fa2, fs2
	bnez	a7, .LBB0_52
# %bb.56:                               #   in Loop: Header=BB0_54 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a7, fa3, fa2
	vx_split	s0, a7
	fmv.w.x	fa2, zero
	bnez	a7, .LBB0_51
# %bb.57:                               #   in Loop: Header=BB0_54 Depth=2
	lw	a7, 208(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a7)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a7, fa0, fa1
	lui	t0, 258048
	fmv.w.x	fa2, t0
	xor	a7, a7, zero
	snez	a7, a7
	vx_split	s1, a7
	fmv.s	fa0, fa2
	bnez	a7, .LBB0_48
# %bb.58:                               #   in Loop: Header=BB0_54 Depth=2
	lui	a7, 782336
	fmv.w.x	fa0, a7
	j	.LBB0_48
.LBB0_59:                               #   in Loop: Header=BB0_54 Depth=2
	slti	a7, s3, -126
	slli	s4, s3, 23
	vx_split_n	s3, a7
	beqz	a7, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_54 Depth=2
	lui	a7, 309248
	add	s4, s4, a7
	fmv.w.x	fa2, s4
	fmul.s	fa3, fa3, fa2
	lui	a7, 210944
	fmv.w.x	fa2, a7
	fmul.s	fa2, fa3, fa2
	j	.LBB0_62
.LBB0_61:                               #   in Loop: Header=BB0_54 Depth=2
	lui	a7, 260096
	add	s4, s4, a7
	fmv.w.x	fa2, s4
	fmul.s	fa2, fa3, fa2
.LBB0_62:                               # %join_stub215
                                        #   in Loop: Header=BB0_54 Depth=2
	vx_join	s3
	lw	s4, 172(sp)                     # 4-byte Folded Reload
	j	.LBB0_50
.LBB0_63:                               # %.loopexit27.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	s1, 184(sp)                     # 4-byte Folded Reload
	lw	a4, 112(sp)                     # 4-byte Folded Reload
	j	.LBB0_65
.LBB0_64:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
.LBB0_65:                               # %join_stub239
                                        #   in Loop: Header=BB0_18 Depth=1
	slli	s1, s1, 3
	lui	a0, 782336
	fmv.w.x	fa3, a0
	lui	a0, 258048
	fmv.w.x	fa2, a0
	vx_join	a4
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	sltiu	t5, ra, 128
	vx_split_n	t6, t5
	beqz	t5, .LBB0_84
# %bb.66:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a0, tmask
	lw	a3, 124(sp)                     # 4-byte Folded Reload
	mv	a4, ra
	j	.LBB0_73
.LBB0_67:                               #   in Loop: Header=BB0_73 Depth=2
	fadd.s	fa0, fa0, ft0
	lw	a7, 204(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a7)
	lw	a7, 200(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a7)
	lw	a7, 196(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a7)
	lw	a7, 192(sp)                     # 4-byte Folded Reload
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s6, fa0, rtz
	fcvt.s.w	fa0, s6
	fmadd.s	fa1, fa0, ft0, fa1
	lw	a7, 188(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(a7)
	fmadd.s	fa1, fa0, ft1, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t1)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t2)
	fmadd.s	ft2, fa1, ft3, ft2
	fmadd.s	ft0, fa1, ft2, ft0
	fmadd.s	fa0, fa1, ft0, fa0
	fmadd.s	fa0, fa1, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	s5
	slti	a7, s6, 128
	xori	a7, a7, 1
	fmadd.s	fa0, fa1, fa0, ft0
	fmadd.s	fa0, fa1, fa0, fa2
	fmadd.s	fa0, fa1, fa0, fa5
	fmadd.s	fa1, fa1, fa0, fa5
	vx_split_n	s5, a7
	beqz	a7, .LBB0_80
# %bb.68:                               #   in Loop: Header=BB0_73 Depth=2
	fmul.s	fa1, fa1, fa4
	fadd.s	fa0, fa1, fa1
	lw	s6, 176(sp)                     # 4-byte Folded Reload
.LBB0_69:                               # %join_stub220
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	s5
	lw	s5, 180(sp)                     # 4-byte Folded Reload
.LBB0_70:                               # %join_stub221
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	s3
	lui	s3, 1046528
.LBB0_71:                               # %join_stub222
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	s0
	fmv.s	fa1, fa0
.LBB0_72:                               # %join_stub227
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	a6
	fsw	fa1, 0(a3)
	add	a4, a4, s9
	add	a3, a3, s2
	sltiu	a6, a4, 128
	xori	a6, a6, 1
	vx_pred_n	a6, a0
	bnez	a6, .LBB0_84
.LBB0_73:                               # %.preheader25
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a7, a4, 7
	srli	a6, a4, 3
	or	a7, a7, a5
	or	s0, a6, s11
	slt	s0, s0, a7
	sltiu	a7, a7, 17
	not	s0, s0
	and	a7, s0, a7
	vx_split_n	s0, a7
	fmv.w.x	fa1, s3
	beqz	a7, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_73 Depth=2
	flw	fa1, -640(a3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	fmul.s	fa1, fa1, fa0
.LBB0_75:                               # %join_stub228
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	s0
	slli	a6, a6, 2
	add	a7, s6, a6
	add	a6, s7, a6
	flw	fa0, 0(a7)
	flw	ft0, 0(a6)
	fmax.s	fa0, fa0, ft0
	fsub.s	fa1, fa1, fa0
	feq.s	a6, fa1, fa1
	xori	a7, a6, 1
	vx_split	a6, a7
	bnez	a7, .LBB0_72
# %bb.76:                               #   in Loop: Header=BB0_73 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a7, fa0, fa1
	vx_split	s0, a7
	lui	t0, 522240
	fmv.w.x	fa0, t0
	bnez	a7, .LBB0_71
# %bb.77:                               #   in Loop: Header=BB0_73 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a7, fa1, fa0
	vx_split	s3, a7
	fmv.w.x	fa0, zero
	bnez	a7, .LBB0_70
# %bb.78:                               #   in Loop: Header=BB0_73 Depth=2
	lw	a7, 208(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a7)
	fmul.s	fa0, fa1, fa0
	fmv.w.x	ft0, zero
	fle.s	a7, ft0, fa0
	xor	a7, a7, zero
	snez	a7, a7
	vx_split	s5, a7
	fmv.s	ft0, fa2
	bnez	a7, .LBB0_67
# %bb.79:                               #   in Loop: Header=BB0_73 Depth=2
	fmv.s	ft0, fa3
	j	.LBB0_67
.LBB0_80:                               #   in Loop: Header=BB0_73 Depth=2
	slti	a7, s6, -126
	slli	s6, s6, 23
	vx_split_n	s4, a7
	beqz	a7, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_73 Depth=2
	lui	a7, 309248
	add	s6, s6, a7
	fmv.w.x	fa0, s6
	fmul.s	fa1, fa1, fa0
	lui	a7, 210944
	fmv.w.x	fa0, a7
	fmul.s	fa0, fa1, fa0
	j	.LBB0_83
.LBB0_82:                               #   in Loop: Header=BB0_73 Depth=2
	lui	a7, 260096
	add	s6, s6, a7
	fmv.w.x	fa0, s6
	fmul.s	fa0, fa1, fa0
.LBB0_83:                               # %join_stub219
                                        #   in Loop: Header=BB0_73 Depth=2
	vx_join	s4
	lw	s4, 172(sp)                     # 4-byte Folded Reload
	lw	s6, 176(sp)                     # 4-byte Folded Reload
	j	.LBB0_69
.LBB0_84:                               # %join_stub229
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	t6
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_87
# %bb.85:                               # %.preheader23.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	lw	a3, 56(sp)                      # 4-byte Folded Reload
	mv	a4, ra
.LBB0_86:                               # %.preheader23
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
	add	a4, a4, s9
	add	a2, a2, s10
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_86
.LBB0_87:                               # %join_stub226
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	vx_split_n	s0, t5
	beqz	t5, .LBB0_91
# %bb.88:                               # %.preheader21.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	s3, tmask
	lw	s5, 124(sp)                     # 4-byte Folded Reload
	lw	s6, 64(sp)                      # 4-byte Folded Reload
	mv	s4, ra
.LBB0_89:                               # %.preheader21
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s5)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s4, s4, s9
	add	s5, s5, s2
	sh	a0, 0(s6)
	add	s6, s6, s8
	sltiu	a0, s4, 128
	vx_pred	a0, s3
	bnez	a0, .LBB0_89
# %bb.90:                               # %.loopexit22.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s4, 172(sp)                     # 4-byte Folded Reload
	lw	s5, 180(sp)                     # 4-byte Folded Reload
	lw	s6, 176(sp)                     # 4-byte Folded Reload
	lui	s3, 1046528
.LBB0_91:                               # %join_stub225
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	add	a1, a0, a1
	lw	a5, 148(sp)                     # 4-byte Folded Reload
	slli	a3, a5, 1
	or	a4, s1, a5
	add	a5, s1, a5
	slli	s1, s1, 1
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	lw	a2, 156(sp)                     # 4-byte Folded Reload
	add	a0, a0, a2
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a2
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	lw	t0, 152(sp)                     # 4-byte Folded Reload
	add	a2, a2, t0
	lw	a6, 72(sp)                      # 4-byte Folded Reload
	add	a3, a6, a3
	slli	a4, a4, 1
	slli	a5, a5, 1
	slli	a1, a1, 2
	add	a3, a3, s1
	add	a4, a6, a4
	add	a5, a5, a6
	lw	a6, 92(sp)                      # 4-byte Folded Reload
	add	a6, a6, a1
	lw	a7, 84(sp)                      # 4-byte Folded Reload
	add	a7, a7, t0
	li	t0, -8
	lui	t1, 256
	li	t2, 56
.LBB0_92:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a3)
	flw	fa5, 0(a6)
	flw	fa4, 8(a6)
	flw	fa3, -536(a2)
	flw	fa2, -528(a2)
	flw	fa1, -520(a2)
	flw	fa0, -512(a2)
	flw	ft1, -24(a2)
	flw	ft3, -16(a2)
	flw	ft5, -8(a2)
	flw	ft7, 0(a2)
	flw	fs9, 8(a4)
	fmul.s	ft0, fa3, fa5
	fmul.s	ft1, ft1, fa4
	fmul.s	ft2, fa5, fa2
	fmul.s	ft3, fa4, ft3
	fmul.s	ft4, fa5, fa1
	fmul.s	ft5, fa4, ft5
	fmul.s	ft6, fa5, fa0
	fmul.s	ft7, fa4, ft7
	flw	fs10, 32(a5)
	flw	fs11, 40(a5)
	or	a1, a0, t1
	addi	t0, t0, 8
	addi	a2, a2, 32
	addi	a0, a0, 128
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	fsw	ft0, -512(a7)
	fsw	ft2, -504(a7)
	fsw	ft4, -496(a7)
	fsw	ft6, -488(a7)
	fsw	ft1, 0(a7)
	fsw	ft3, 8(a7)
	fsw	ft5, 16(a7)
	fsw	ft7, 24(a7)
	addi	a7, a7, 32
	bltu	t0, t2, .LBB0_92
# %bb.93:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	s1, 104(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_98
# %bb.94:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	lw	a4, 120(sp)                     # 4-byte Folded Reload
	mv	a5, ra
	lw	a7, 164(sp)                     # 4-byte Folded Reload
.LBB0_95:                               # %.preheader20
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s9
	add	a3, a3, s2
	add	a2, a2, s2
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s2
	vx_pred	a6, a1
	bnez	a6, .LBB0_95
# %bb.96:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	csrr	a1, tmask
	lw	a2, 136(sp)                     # 4-byte Folded Reload
	lw	a3, 128(sp)                     # 4-byte Folded Reload
	lw	a4, 116(sp)                     # 4-byte Folded Reload
	mv	a5, ra
.LBB0_97:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a3)
	flw	fa4, 0(a2)
	flw	fa3, 576(a3)
	add	a5, a5, s9
	add	a3, a3, s2
	add	a2, a2, s2
	sltiu	a6, a5, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a4)
	add	a4, a4, s2
	vx_pred	a6, a1
	bnez	a6, .LBB0_97
	j	.LBB0_99
.LBB0_98:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	a7, 164(sp)                     # 4-byte Folded Reload
.LBB0_99:                               # %join_stub224
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	lw	a6, 168(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_16
# %bb.100:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	lw	a3, 144(sp)                     # 4-byte Folded Reload
	mv	a4, ra
.LBB0_101:                              # %.preheader
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s9
	add	a2, a2, s2
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_101
# %bb.102:                              #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	csrr	a1, tmask
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	lw	a3, 136(sp)                     # 4-byte Folded Reload
	mv	a4, ra
.LBB0_103:                              #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s9
	add	a2, a2, s2
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_103
	j	.LBB0_17
.LBB0_104:
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_109
# %bb.105:
	#APP
	csrr	a2, 3288
	#NO_APP
	lui	a1, 1
	lw	a3, 8(sp)                       # 4-byte Folded Reload
	add	a1, a3, a1
	slli	a2, a2, 6
	csrr	a3, tmask
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	lw	t3, 12(sp)                      # 4-byte Folded Reload
	j	.LBB0_107
.LBB0_106:                              # %join_stub
                                        #   in Loop: Header=BB0_107 Depth=1
	vx_join	a4
	add	ra, ra, s9
	add	a1, a1, s2
	sltiu	a4, ra, 1024
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_109
.LBB0_107:                              # =>This Inner Loop Header: Depth=1
	srli	a7, ra, 6
	andi	a4, ra, 63
	or	a5, a7, s11
	or	a6, a4, a2
	slti	a4, a5, 17
	slti	t0, a6, 128
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_106
# %bb.108:                              #   in Loop: Header=BB0_107 Depth=1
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
	slli	a5, a5, 9
	add	a6, t0, a6
	add	a5, a6, a5
	fsw	fa5, 0(a5)
	j	.LBB0_106
.LBB0_109:                              # %join_stub214
	vx_join	a0
	lw	ra, 428(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 432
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
