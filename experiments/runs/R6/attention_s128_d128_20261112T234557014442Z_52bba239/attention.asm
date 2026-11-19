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
	sw	a0, 272(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t1, 24(a0)
	sw	a1, 268(sp)
	sw	a2, 264(sp)
	sw	a3, 260(sp)
	sw	t1, 256(sp)
	#APP
	csrr	s11, 3286
	#NO_APP
	sw	s11, 252(sp)
	#APP
	csrr	t2, 3287
	#NO_APP
	sw	t2, 248(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	sw	a0, 244(sp)
	#APP
	csrr	s9, 3283
	#NO_APP
	#APP
	csrr	s4, 3289
	#NO_APP
	#APP
	csrr	t5, 3295
	#NO_APP
	#APP
	csrr	s7, 3282
	#NO_APP
	#APP
	csrr	s8, 3280
	#NO_APP
	#APP
	csrr	a1, 3281
	#NO_APP
	addi	a5, s8, 256
	slli	s11, s11, 4
	slli	a2, a5, 4
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	bnez	a1, .LBB0_2
# %bb.1:
	slli	a3, t2, 7
	lui	a4, 524288
	add	a3, a3, s11
	addi	a4, a4, 1
	#APP
	.insn r 11, 6, 0, a4, a5, a4
	#NO_APP
	mv	t6, t5
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	sw	a5, 144(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a5, s7
	#NO_APP
	sltiu	t4, s9, 1024
	vx_split_n	a1, t4
	slli	t3, s9, 2
	slli	s10, s4, 2
	beqz	t4, .LBB0_5
# %bb.3:                                # %.preheader37.preheader
	add	a3, t3, t5
	lui	a4, 1
	add	a3, a3, a4
	csrr	a4, tmask
	mv	a5, s9
.LBB0_4:                                # %.preheader37
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s4
	add	a3, a3, s10
	sltiu	a6, a5, 1024
	vx_pred	a6, a4
	bnez	a6, .LBB0_4
.LBB0_5:                                # %join_stub273
	slli	a3, t2, 7
	sw	a3, 64(sp)                      # 4-byte Folded Spill
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	lui	a1, 2
	sltiu	t6, s9, 16
	vx_split_n	a3, t6
	beqz	t6, .LBB0_8
# %bb.6:                                # %.preheader35.preheader
	add	a5, t3, t5
	csrr	a4, tmask
	add	a5, a5, a1
	lui	a6, 1046528
	mv	a7, s9
.LBB0_7:                                # %.preheader35
                                        # =>This Inner Loop Header: Depth=1
	sw	a6, 0(a5)
	add	a7, a7, s4
	add	a5, a5, s10
	sltiu	t0, a7, 16
	vx_pred	t0, a4
	bnez	t0, .LBB0_7
.LBB0_8:                                # %join_stub272
	add	t0, t5, a1
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	lui	a1, 2
	addi	a1, a1, 64
	vx_split_n	a3, t6
	beqz	t6, .LBB0_11
# %bb.9:                                # %.preheader33.preheader
	add	a4, t3, a1
	add	a4, t5, a4
	csrr	a5, tmask
	mv	a6, s9
.LBB0_10:                               # %.preheader33
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s4
	add	a4, a4, s10
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub271
	add	s0, t5, a1
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	addi	a4, s11, 16
	slli	s1, a0, 6
	blez	a4, .LBB0_101
# %bb.12:
	slti	a5, a4, 128
	li	a3, 128
	czero.nez	a3, a3, a5
	czero.eqz	a4, a4, a5
	lw	a5, 92(sp)                      # 4-byte Folded Reload
	sw	t6, 180(sp)                     # 4-byte Folded Spill
	sw	t0, 212(sp)                     # 4-byte Folded Spill
	sw	t1, 28(sp)                      # 4-byte Folded Spill
	sw	t2, 24(sp)                      # 4-byte Folded Spill
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 32(sp)                      # 4-byte Folded Spill
	sw	s1, 8(sp)                       # 4-byte Folded Spill
	beqz	a5, .LBB0_14
# %bb.13:                               # %._crit_edge
	addi	a0, a2, 1
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	addi	a2, a2, 2
	sw	a2, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	j	.LBB0_15
.LBB0_14:
	lui	a6, 524288
	lui	a7, 2
	slli	t2, t2, 7
	addi	a6, a6, 2
	addi	t6, a7, 128
	lw	a7, 144(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a6, a7, a6
	#NO_APP
	add	t6, t5, t6
	addi	a6, a2, 1
	sw	a6, 60(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a6, a5, t2
	#NO_APP
	lui	a5, 3
	slli	a6, a0, 6
	addi	a2, a2, 2
	addi	a0, a5, 1344
	add	a0, t5, a0
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a0
	sw	t2, 64(sp)                      # 4-byte Folded Spill
	sw	a2, 56(sp)                      # 4-byte Folded Spill
	sw	a6, 52(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a2, a6, t2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_15:
	or	a3, a4, a3
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	lui	a4, 2
	lui	a2, 3
	slli	a5, s9, 3
	andi	a3, s9, -4
	sw	a3, 136(sp)                     # 4-byte Folded Spill
	lui	a6, 4
	srli	a7, s9, 2
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	add	t3, t3, t5
	slli	s3, s9, 5
	slli	t0, s9, 1
	li	t1, 9
	fmv.w.x	fs2, zero
	lui	s6, 1046528
	lui	s5, 522240
	lui	ra, 782336
	lui	t2, 258048
	lui	a3, 260096
	addi	a0, a4, 128
	addi	t4, a2, 1344
	andi	a5, a5, -32
	mv	s1, t5
	addi	t5, a2, 128
	addi	t6, a2, 640
	addi	s0, a2, 704
	addi	a6, a6, -704
	slli	a7, a7, 10
	addi	a2, a2, 156
	add	a4, t3, a4
	sw	a4, 172(sp)                     # 4-byte Folded Spill
	add	t0, t0, s1
	slli	t1, t1, 9
	add	a1, t3, a1
	sw	a1, 168(sp)                     # 4-byte Folded Spill
	lui	a1, 524288
	addi	a1, a1, 2
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs3, s6
	fmv.w.x	ft8, s5
	fmv.w.x	fa5, ra
	fsw	fa5, 68(sp)                     # 4-byte Folded Spill
	fmv.w.x	fs7, t2
	fmv.w.x	fs4, a3
	add	a0, s1, a0
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	add	t4, s1, t4
	sw	t4, 36(sp)                      # 4-byte Folded Spill
	slli	a0, a5, 2
	add	t6, s1, t6
	add	s0, s1, s0
	sw	s0, 128(sp)                     # 4-byte Folded Spill
	slli	a5, a5, 1
	add	a7, a7, s1
	add	a1, t3, a2
	add	a2, s1, a2
	add	t0, t0, a6
	sw	t0, 88(sp)                      # 4-byte Folded Spill
	lw	t0, 140(sp)                     # 4-byte Folded Reload
	add	a4, t3, a6
	add	a0, s1, a0
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	add	a5, s1, a5
	addi	a3, a7, 512
	sw	a3, 124(sp)                     # 4-byte Folded Spill
	addi	a3, a1, 484
	sw	a3, 164(sp)                     # 4-byte Folded Spill
	add	a3, a2, s3
	mv	s3, t6
	add	a7, a7, t1
	addi	t1, a1, 548
	sw	t1, 160(sp)                     # 4-byte Folded Spill
	add	a0, a0, t5
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	addi	a0, a1, 612
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	addi	a0, a1, 1124
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 1188
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	add	a5, a5, a6
	sw	a5, 108(sp)                     # 4-byte Folded Spill
	addi	a0, a4, 256
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	addi	a0, a4, 320
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	addi	a0, a0, 64
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	slli	s0, s4, 5
	slli	a6, s4, 1
	csrr	a0, tmask
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	lui	t2, 4096
	li	t3, 120
	sw	a3, 84(sp)                      # 4-byte Folded Spill
	addi	a0, a3, 640
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	sw	a7, 120(sp)                     # 4-byte Folded Spill
	addi	a0, a7, 56
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	li	a7, 0
	sw	zero, 48(sp)                    # 4-byte Folded Spill
	li	a5, 0
	sw	s9, 176(sp)                     # 4-byte Folded Spill
	lw	t1, 144(sp)                     # 4-byte Folded Reload
	lw	t6, 180(sp)                     # 4-byte Folded Reload
	sw	s3, 240(sp)                     # 4-byte Folded Spill
	fsw	ft8, 132(sp)                    # 4-byte Folded Spill
	sw	a6, 76(sp)                      # 4-byte Folded Spill
	j	.LBB0_18
.LBB0_16:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
.LBB0_17:                               # %join_stub253
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	addi	a7, a7, 1
	slt	a0, t4, t0
	xori	a0, a0, 1
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	vx_pred_n	a0, a1
	mv	a5, t4
	bnez	a0, .LBB0_100
.LBB0_18:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_22 Depth 2
                                        #     Child Loop BB0_26 Depth 2
                                        #     Child Loop BB0_49 Depth 2
                                        #     Child Loop BB0_68 Depth 2
                                        #     Child Loop BB0_82 Depth 2
                                        #     Child Loop BB0_85 Depth 2
                                        #     Child Loop BB0_88 Depth 2
                                        #     Child Loop BB0_91 Depth 2
                                        #     Child Loop BB0_93 Depth 2
                                        #     Child Loop BB0_97 Depth 2
                                        #     Child Loop BB0_99 Depth 2
	#APP
	.insn r 11, 4, 0, zero, t1, s7
	#NO_APP
	addi	t4, a5, 8
	sltu	a0, t4, t0
	vx_split_n	a1, a0
	beqz	a0, .LBB0_21
# %bb.19:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, t1, a0
	#NO_APP
	andi	a0, a5, 8
	seqz	a0, a0
	slli	t6, a0, 11
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	add	t6, a2, t6
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	add	a2, t4, a2
	lw	a3, 60(sp)                      # 4-byte Folded Reload
	lw	a4, 48(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a4, a2
	#NO_APP
	slli	a0, a0, 10
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	add	a0, a3, a0
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a0
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	lw	a3, 52(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, a3, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	lw	t6, 180(sp)                     # 4-byte Folded Reload
.LBB0_21:                               # %join_stub270
                                        #   in Loop: Header=BB0_18 Depth=1
	andi	a0, a7, 1
	slli	a2, a0, 10
	sw	a2, 200(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 11
	vx_join	a1
	lw	t0, 212(sp)                     # 4-byte Folded Reload
	lui	s1, 522240
	sw	t4, 204(sp)                     # 4-byte Folded Spill
	sw	a7, 208(sp)                     # 4-byte Folded Spill
	#APP
	csrr	a1, tid
	#NO_APP
	#APP
	csrr	a3, ng
	#NO_APP
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	srli	ra, a1, 1
	slli	a2, a1, 1
	sw	a3, 192(sp)                     # 4-byte Folded Spill
	sub	a0, a0, a3
	andi	a1, a1, 1
	andi	a2, a2, 2
	sw	a2, 188(sp)                     # 4-byte Folded Spill
	slli	a3, ra, 8
	slli	a2, a1, 2
	or	a1, a3, a2
	lw	a3, 124(sp)                     # 4-byte Folded Reload
	sw	a1, 196(sp)                     # 4-byte Folded Spill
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
.LBB0_22:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -512(a3)
	flw	fs9, -504(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a0, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	addi	a4, a4, 8
	addi	a0, a0, 16
	addi	a3, a3, 16
	bltu	a4, t3, .LBB0_22
# %bb.23:                               #   in Loop: Header=BB0_18 Depth=1
	slli	a4, ra, 5
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a3, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a6, %pcrel_hi(.LCPI0_3)
	sw	a6, 236(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a6, %pcrel_hi(.LCPI0_4)
	sw	a6, 232(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a6, %pcrel_hi(.LCPI0_5)
	sw	a6, 228(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a6, %pcrel_hi(.LCPI0_6)
	sw	a6, 224(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	a6, %pcrel_hi(.LCPI0_7)
	sw	a6, 220(sp)                     # 4-byte Folded Spill
.Lpcrel_hi8:
	auipc	t1, %pcrel_hi(.LCPI0_8)
	lw	a6, 116(sp)                     # 4-byte Folded Reload
	add	a4, a6, a4
	add	a2, a4, a2
	fsw	ft0, 0(a2)
	fsw	ft2, 8(a2)
	fsw	ft4, 16(a2)
	fsw	ft6, 24(a2)
	fsw	ft1, 64(a2)
	fsw	ft3, 72(a2)
	fsw	ft5, 80(a2)
	fsw	ft7, 88(a2)
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	vx_split_n	t5, t6
.Lpcrel_hi9:
	auipc	t2, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	t4, %pcrel_hi(.LCPI0_11)
	lui	a2, 520192
	fmv.w.x	fa5, a2
	sw	ra, 216(sp)                     # 4-byte Folded Spill
	beqz	t6, .LBB0_59
# %bb.24:                               #   in Loop: Header=BB0_18 Depth=1
	addi	t6, a5, 2
	addi	s5, a5, 3
	mv	s6, s9
	addi	s9, a5, 4
	addi	ra, a5, 5
	addi	a2, a5, 6
	addi	a4, a5, 7
	csrr	a6, tmask
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	lw	s2, 164(sp)                     # 4-byte Folded Reload
	j	.LBB0_26
.LBB0_25:                               # %join_stub261
                                        #   in Loop: Header=BB0_26 Depth=2
	fmax.s	fa4, fa4, fa3
	vx_join	a7
	fmax.s	fa4, fa4, fa2
	add	s6, s6, s4
	add	s1, s1, s0
	fsw	fa4, 0(s2)
	add	s2, s2, s10
	sltiu	a7, s6, 16
	xori	a7, a7, 1
	vx_pred_n	a7, a6
	bnez	a7, .LBB0_42
.LBB0_26:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	s3, s11, s6
	slt	t0, s3, a5
	vx_split	a7, t0
	fmv.s	fa4, fs3
	bnez	t0, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa4, -28(s1)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa3
.LBB0_28:                               # %join_stub268
                                        #   in Loop: Header=BB0_26 Depth=2
	vx_join	a7
	slt	t0, a5, s3
	vx_split_n	a7, t0
	fmv.s	fa2, fs3
	beqz	t0, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa3, -24(s1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa2, fa3, fa2
.LBB0_30:                               # %join_stub267
                                        #   in Loop: Header=BB0_26 Depth=2
	vx_join	a7
	slt	t0, s3, t6
	vx_split	a7, t0
	fmv.s	fa3, fs3
	bnez	t0, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa3, -20(s1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa3, fa1
.LBB0_32:                               # %join_stub266
                                        #   in Loop: Header=BB0_26 Depth=2
	fmax.s	fa2, fa4, fa2
	vx_join	a7
	slt	t0, s3, s5
	vx_split	a7, t0
	fmv.s	fa4, fs3
	bnez	t0, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa4, -16(s1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa1
.LBB0_34:                               # %join_stub265
                                        #   in Loop: Header=BB0_26 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a7
	slt	t0, s3, s9
	vx_split	a7, t0
	fmv.s	fa3, fs3
	bnez	t0, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa3, -12(s1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa3, fa1
.LBB0_36:                               # %join_stub264
                                        #   in Loop: Header=BB0_26 Depth=2
	fmax.s	fa2, fa2, fa4
	vx_join	a7
	slt	t0, s3, ra
	vx_split	a7, t0
	fmv.s	fa4, fs3
	bnez	t0, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa4, -8(s1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa1
.LBB0_38:                               # %join_stub263
                                        #   in Loop: Header=BB0_26 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a7
	slt	t0, s3, a2
	vx_split	a7, t0
	fmv.s	fa3, fs3
	bnez	t0, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa3, -4(s1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa3, fa1
.LBB0_40:                               # %join_stub262
                                        #   in Loop: Header=BB0_26 Depth=2
	fmax.s	fa4, fa2, fa4
	vx_join	a7
	slt	t0, s3, a4
	vx_split	a7, t0
	fmv.s	fa2, fs3
	bnez	t0, .LBB0_25
# %bb.41:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa2, 0(s1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa2, fa2, fa1
	j	.LBB0_25
.LBB0_42:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	csrr	a2, tmask
	lw	a4, 172(sp)                     # 4-byte Folded Reload
	lw	a6, 160(sp)                     # 4-byte Folded Reload
	lw	s9, 176(sp)                     # 4-byte Folded Reload
	mv	t6, s9
	lw	t0, 212(sp)                     # 4-byte Folded Reload
	lui	s6, 1046528
	lw	s3, 240(sp)                     # 4-byte Folded Reload
	lw	ra, 216(sp)                     # 4-byte Folded Reload
	j	.LBB0_49
.LBB0_43:                               #   in Loop: Header=BB0_49 Depth=2
	fadd.s	fa3, fa3, fa2
	lw	a7, 232(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a7)
	lw	a7, 228(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(a7)
	lw	a7, 224(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(a7)
	lw	a7, 220(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(a7)
	fcvt.w.s	s6, fa3, rtz
	fcvt.s.w	fa3, s6
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(t1)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(t2)
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(t3)
	fmadd.s	fa0, fa4, ft0, fa0
	fmadd.s	fa2, fa4, fa0, fa2
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(t4)
	vx_join	s5
	slti	a7, s6, 128
	xori	a7, a7, 1
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fs7
	fmadd.s	fa3, fa4, fa3, fs4
	fmadd.s	fa4, fa4, fa3, fs4
	vx_split_n	s5, a7
	beqz	a7, .LBB0_54
# %bb.44:                               #   in Loop: Header=BB0_49 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_45:                               # %join_stub244
                                        #   in Loop: Header=BB0_49 Depth=2
	vx_join	s5
	lui	s6, 1046528
.LBB0_46:                               # %join_stub245
                                        #   in Loop: Header=BB0_49 Depth=2
	vx_join	s3
	lw	s3, 240(sp)                     # 4-byte Folded Reload
.LBB0_47:                               # %join_stub246
                                        #   in Loop: Header=BB0_49 Depth=2
	vx_join	s2
	fmv.s	fa4, fa3
.LBB0_48:                               # %join_stub260
                                        #   in Loop: Header=BB0_49 Depth=2
	vx_join	s1
	fsw	fa4, 0(a6)
	add	t6, t6, s4
	add	a6, a6, s10
	add	a4, a4, s10
	sltiu	a7, t6, 16
	xori	a7, a7, 1
	vx_pred_n	a7, a2
	bnez	a7, .LBB0_58
.LBB0_49:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa4, 0(a4)
	flw	fa3, -64(a6)
	fmax.s	fa3, fa4, fa3
	fsub.s	fa4, fa4, fa3
	feq.s	a7, fa4, fa4
	xori	a7, a7, 1
	vx_split	s1, a7
	bnez	a7, .LBB0_48
# %bb.50:                               #   in Loop: Header=BB0_49 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a7, fa3, fa4
	vx_split	s2, a7
	fmv.s	fa3, ft8
	bnez	a7, .LBB0_47
# %bb.51:                               #   in Loop: Header=BB0_49 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a3)
	flt.s	a7, fa4, fa3
	vx_split	s3, a7
	fmv.s	fa3, fs2
	bnez	a7, .LBB0_46
# %bb.52:                               #   in Loop: Header=BB0_49 Depth=2
	lw	a7, 236(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(a7)
	fmul.s	fa3, fa4, fa3
	fle.s	a7, fs2, fa3
	xor	a7, a7, zero
	snez	a7, a7
	vx_split	s5, a7
	fmv.s	fa2, fs7
	bnez	a7, .LBB0_43
# %bb.53:                               #   in Loop: Header=BB0_49 Depth=2
	flw	fa2, 68(sp)                     # 4-byte Folded Reload
	j	.LBB0_43
.LBB0_54:                               #   in Loop: Header=BB0_49 Depth=2
	slti	t0, s6, -126
	slli	a7, s6, 23
	vx_split_n	s6, t0
	beqz	t0, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_49 Depth=2
	lui	t0, 309248
	add	a7, a7, t0
	fmv.w.x	fa3, a7
	fmul.s	fa4, fa4, fa3
	lui	a7, 210944
	fmv.w.x	fa3, a7
	fmul.s	fa3, fa4, fa3
	lw	t0, 212(sp)                     # 4-byte Folded Reload
	j	.LBB0_57
.LBB0_56:                               #   in Loop: Header=BB0_49 Depth=2
	lui	t0, 260096
	add	a7, a7, t0
	fmv.w.x	fa3, a7
	fmul.s	fa3, fa4, fa3
	lw	t0, 212(sp)                     # 4-byte Folded Reload
.LBB0_57:                               # %join_stub
                                        #   in Loop: Header=BB0_49 Depth=2
	vx_join	s6
	j	.LBB0_45
.LBB0_58:                               # %.loopexit31.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lui	s1, 522240
	j	.LBB0_60
.LBB0_59:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
.LBB0_60:                               # %join_stub269
                                        #   in Loop: Header=BB0_18 Depth=1
	slli	a2, ra, 3
	sw	a2, 184(sp)                     # 4-byte Folded Spill
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	sltiu	t5, s9, 128
	vx_split_n	t6, t5
	beqz	t5, .LBB0_80
# %bb.61:                               # %.preheader29.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	ra, tmask
	lw	s5, 156(sp)                     # 4-byte Folded Reload
	j	.LBB0_68
.LBB0_62:                               #   in Loop: Header=BB0_68 Depth=2
	fadd.s	fa2, fa2, fa1
	lw	a7, 232(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a7)
	lw	a7, 228(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(a7)
	lw	a7, 224(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(a7)
	lw	a7, 220(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(a7)
	fcvt.w.s	s2, fa2, rtz
	fcvt.s.w	fa2, s2
	fmadd.s	fa4, fa2, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t1)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(t2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t3)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t4)
	vx_join	s1
	slti	a7, s2, 128
	xori	a7, a7, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fs4
	fmadd.s	fa4, fa4, fa3, fs4
	vx_split_n	s1, a7
	beqz	a7, .LBB0_75
# %bb.63:                               #   in Loop: Header=BB0_68 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_64:                               # %join_stub248
                                        #   in Loop: Header=BB0_68 Depth=2
	vx_join	s1
	lui	s1, 522240
.LBB0_65:                               # %join_stub249
                                        #   in Loop: Header=BB0_68 Depth=2
	vx_join	a6
.LBB0_66:                               # %join_stub250
                                        #   in Loop: Header=BB0_68 Depth=2
	vx_join	a4
	fmv.s	fa4, fa3
.LBB0_67:                               # %join_stub257
                                        #   in Loop: Header=BB0_68 Depth=2
	vx_join	a2
	fsw	fa4, 0(s5)
	add	s9, s9, s4
	add	s5, s5, s10
	sltiu	a2, s9, 128
	xori	a2, a2, 1
	vx_pred_n	a2, ra
	bnez	a2, .LBB0_79
.LBB0_68:                               # %.preheader29
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a4, s9, 7
	srli	a2, s9, 3
	or	a4, a4, a5
	or	a6, a2, s11
	slt	a6, a6, a4
	vx_split	a4, a6
	fmv.w.x	fa4, s6
	bnez	a6, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_68 Depth=2
	flw	fa4, -640(s5)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa3
.LBB0_70:                               # %join_stub258
                                        #   in Loop: Header=BB0_68 Depth=2
	vx_join	a4
	slli	a2, a2, 2
	add	a4, t0, a2
	add	a2, s3, a2
	flw	fa3, 0(a4)
	flw	fa2, 0(a2)
	fmax.s	fa3, fa3, fa2
	fsub.s	fa4, fa4, fa3
	feq.s	a2, fa4, fa4
	xori	a4, a2, 1
	vx_split	a2, a4
	bnez	a4, .LBB0_67
# %bb.71:                               #   in Loop: Header=BB0_68 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a6, fa3, fa4
	vx_split	a4, a6
	fmv.w.x	fa3, s1
	bnez	a6, .LBB0_66
# %bb.72:                               #   in Loop: Header=BB0_68 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a3)
	flt.s	a7, fa4, fa3
	vx_split	a6, a7
	fmv.w.x	fa3, zero
	bnez	a7, .LBB0_65
# %bb.73:                               #   in Loop: Header=BB0_68 Depth=2
	lw	a7, 236(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(a7)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	a7, fa1, fa2
	lui	s1, 258048
	fmv.w.x	fa3, s1
	xor	a7, a7, zero
	snez	a7, a7
	vx_split	s1, a7
	fmv.s	fa1, fa3
	bnez	a7, .LBB0_62
# %bb.74:                               #   in Loop: Header=BB0_68 Depth=2
	lui	a7, 782336
	fmv.w.x	fa1, a7
	j	.LBB0_62
.LBB0_75:                               #   in Loop: Header=BB0_68 Depth=2
	slti	t0, s2, -126
	slli	a7, s2, 23
	vx_split_n	s2, t0
	beqz	t0, .LBB0_77
# %bb.76:                               #   in Loop: Header=BB0_68 Depth=2
	lui	t0, 309248
	add	a7, a7, t0
	fmv.w.x	fa3, a7
	fmul.s	fa4, fa4, fa3
	lui	a7, 210944
	fmv.w.x	fa3, a7
	fmul.s	fa3, fa4, fa3
	lw	t0, 212(sp)                     # 4-byte Folded Reload
	j	.LBB0_78
.LBB0_77:                               #   in Loop: Header=BB0_68 Depth=2
	lui	t0, 260096
	add	a7, a7, t0
	fmv.w.x	fa3, a7
	fmul.s	fa3, fa4, fa3
	lw	t0, 212(sp)                     # 4-byte Folded Reload
.LBB0_78:                               # %join_stub247
                                        #   in Loop: Header=BB0_68 Depth=2
	vx_join	s2
	j	.LBB0_64
.LBB0_79:                               # %.loopexit30.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	s9, 176(sp)                     # 4-byte Folded Reload
	lw	ra, 216(sp)                     # 4-byte Folded Reload
.LBB0_80:                               # %join_stub259
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	t6
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	lw	t6, 180(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, t6
	beqz	t6, .LBB0_83
# %bb.81:                               # %.preheader27.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	mv	a4, s9
.LBB0_82:                               # %.preheader27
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
	add	a4, a4, s4
	add	a2, a2, s0
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s10
	vx_pred	a5, a1
	bnez	a5, .LBB0_82
.LBB0_83:                               # %join_stub256
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	vx_split_n	s1, t5
	beqz	t5, .LBB0_87
# %bb.84:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	s2, tmask
	lw	s3, 156(sp)                     # 4-byte Folded Reload
	lw	s5, 88(sp)                      # 4-byte Folded Reload
	mv	s6, s9
	lw	s9, 76(sp)                      # 4-byte Folded Reload
.LBB0_85:                               # %.preheader25
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s3)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s6, s6, s4
	add	s3, s3, s10
	sh	a0, 0(s5)
	add	s5, s5, s9
	sltiu	a0, s6, 128
	vx_pred	a0, s2
	bnez	a0, .LBB0_85
# %bb.86:                               # %.loopexit26.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	t6, 180(sp)                     # 4-byte Folded Reload
	lui	s6, 1046528
	lw	s3, 240(sp)                     # 4-byte Folded Reload
	lw	s9, 176(sp)                     # 4-byte Folded Reload
	lw	ra, 216(sp)                     # 4-byte Folded Reload
.LBB0_87:                               # %join_stub255
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	s1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	add	a1, ra, a1
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	slli	a3, a5, 1
	lw	a6, 184(sp)                     # 4-byte Folded Reload
	or	a4, a6, a5
	add	a5, a6, a5
	slli	a6, a6, 1
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	lw	a2, 200(sp)                     # 4-byte Folded Reload
	add	a0, a0, a2
	lw	a2, 192(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a2
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	lw	t0, 196(sp)                     # 4-byte Folded Reload
	add	a2, a2, t0
	lw	a7, 108(sp)                     # 4-byte Folded Reload
	add	a3, a7, a3
	slli	a4, a4, 1
	slli	a5, a5, 1
	slli	a1, a1, 2
	add	a3, a3, a6
	add	a4, a7, a4
	add	a5, a5, a7
	lw	a6, 128(sp)                     # 4-byte Folded Reload
	add	a6, a6, a1
	lw	a7, 120(sp)                     # 4-byte Folded Reload
	add	a7, a7, t0
	li	t0, -16
	lw	t1, 144(sp)                     # 4-byte Folded Reload
	lui	t2, 4096
	li	t3, 120
	lui	t4, 256
	li	t5, 48
.LBB0_88:                               #   Parent Loop BB0_18 Depth=1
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
	or	a1, a0, t4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s8, s7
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
	bltu	t0, t5, .LBB0_88
# %bb.89:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	vx_split_n	a0, t6
	beqz	t6, .LBB0_94
# %bb.90:                               # %.preheader24.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 172(sp)                     # 4-byte Folded Reload
	lw	a3, 164(sp)                     # 4-byte Folded Reload
	lw	a4, 152(sp)                     # 4-byte Folded Reload
	mv	a5, s9
	lw	t0, 140(sp)                     # 4-byte Folded Reload
	flw	ft8, 132(sp)                    # 4-byte Folded Reload
	lw	a7, 208(sp)                     # 4-byte Folded Reload
	lw	t4, 204(sp)                     # 4-byte Folded Reload
.LBB0_91:                               # %.preheader24
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s4
	add	a3, a3, s10
	add	a2, a2, s10
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s10
	vx_pred	a6, a1
	bnez	a6, .LBB0_91
# %bb.92:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	csrr	a1, tmask
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	lw	a4, 148(sp)                     # 4-byte Folded Reload
	mv	a5, s9
.LBB0_93:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a3)
	flw	fa4, 0(a2)
	flw	fa3, 576(a3)
	add	a5, a5, s4
	add	a3, a3, s10
	add	a2, a2, s10
	sltiu	a6, a5, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a4)
	add	a4, a4, s10
	vx_pred	a6, a1
	bnez	a6, .LBB0_93
	j	.LBB0_95
.LBB0_94:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	lw	t0, 140(sp)                     # 4-byte Folded Reload
	flw	ft8, 132(sp)                    # 4-byte Folded Reload
	lw	a7, 208(sp)                     # 4-byte Folded Reload
	lw	t4, 204(sp)                     # 4-byte Folded Reload
.LBB0_95:                               # %join_stub254
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	vx_split_n	a0, t6
	beqz	t6, .LBB0_16
# %bb.96:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	mv	a4, s9
.LBB0_97:                               # %.preheader
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s4
	add	a2, a2, s10
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s10
	vx_pred	a5, a1
	bnez	a5, .LBB0_97
# %bb.98:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	csrr	a1, tmask
	lw	a2, 148(sp)                     # 4-byte Folded Reload
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	mv	a4, s9
.LBB0_99:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s4
	add	a2, a2, s10
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s10
	vx_pred	a5, a1
	bnez	a5, .LBB0_99
	j	.LBB0_17
.LBB0_100:                              # %.loopexit32.loopexit
	lw	t1, 28(sp)                      # 4-byte Folded Reload
	lw	t2, 24(sp)                      # 4-byte Folded Reload
	lw	t5, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 32(sp)                      # 4-byte Folded Reload
	lw	s1, 8(sp)                       # 4-byte Folded Reload
.LBB0_101:                              # %.loopexit32
	vx_split_n	a0, t4
	beqz	t4, .LBB0_106
# %bb.102:
	slli	a1, t2, 16
	add	a2, t3, t5
	lui	a3, 1
	add	a1, t1, a1
	add	a2, a2, a3
	csrr	a3, tmask
	j	.LBB0_104
.LBB0_103:                              # %join_stub251
                                        #   in Loop: Header=BB0_104 Depth=1
	vx_join	a4
	add	s9, s9, s4
	add	a2, a2, s10
	sltiu	a4, s9, 1024
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_106
.LBB0_104:                              # =>This Inner Loop Header: Depth=1
	srli	a6, s9, 6
	andi	a4, s9, 63
	or	a7, a6, s11
	or	a5, a4, s1
	slti	a4, a7, 128
	slti	t0, a5, 128
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_103
# %bb.105:                              #   in Loop: Header=BB0_104 Depth=1
	slli	a6, a6, 2
	slli	a7, a7, 9
	add	a6, s0, a6
	flw	fa5, 0(a2)
	flw	fa4, 0(a6)
	add	a7, a1, a7
	slli	a5, a5, 2
	add	a5, a7, a5
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a5)
	j	.LBB0_103
.LBB0_106:                              # %join_stub252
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
