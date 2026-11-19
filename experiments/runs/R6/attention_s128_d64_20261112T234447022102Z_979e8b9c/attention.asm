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
	csrr	s3, 3286
	#NO_APP
	sw	s3, 252(sp)
	#APP
	csrr	t2, 3287
	#NO_APP
	sw	t2, 248(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	sw	a0, 244(sp)
	#APP
	csrr	s6, 3283
	#NO_APP
	#APP
	csrr	s0, 3289
	#NO_APP
	#APP
	csrr	s2, 3295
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
	addi	t3, s8, 256
	slli	s3, s3, 4
	slli	a2, t3, 4
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	bnez	a1, .LBB0_2
# %bb.1:
	slli	a3, t2, 7
	lui	a4, 524288
	add	a3, a3, s3
	addi	a4, a4, 1
	#APP
	.insn r 11, 6, 0, a4, t3, a4
	#NO_APP
	mv	t6, s2
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a1, 1
	#APP
	.insn r 11, 4, 0, zero, t3, s7
	#NO_APP
	sltiu	t5, s6, 1024
	slli	s4, a1, 11
	vx_split_n	a1, t5
	slli	t4, s6, 2
	slli	s9, s0, 2
	beqz	t5, .LBB0_5
# %bb.3:                                # %.preheader37.preheader
	add	a3, t4, s4
	add	a3, s2, a3
	csrr	a4, tmask
	mv	a5, s6
.LBB0_4:                                # %.preheader37
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s0
	add	a3, a3, s9
	sltiu	a6, a5, 1024
	vx_pred	a6, a4
	bnez	a6, .LBB0_4
.LBB0_5:                                # %join_stub260
	slli	a3, t2, 7
	sw	a3, 68(sp)                      # 4-byte Folded Spill
	vx_join	a1
	li	a1, 3
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	slli	a1, a1, 11
	sltiu	s10, s6, 16
	vx_split_n	a3, s10
	beqz	s10, .LBB0_8
# %bb.6:                                # %.preheader35.preheader
	add	a5, t4, a1
	csrr	a4, tmask
	add	a5, s2, a5
	lui	a6, 1046528
	mv	a7, s6
.LBB0_7:                                # %.preheader35
                                        # =>This Inner Loop Header: Depth=1
	sw	a6, 0(a5)
	add	a7, a7, s0
	add	a5, a5, s9
	sltiu	t0, a7, 16
	vx_pred	t0, a4
	bnez	t0, .LBB0_7
.LBB0_8:                                # %join_stub259
	add	a5, s2, a1
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	lui	a3, 2
	addi	a4, a3, -1984
	vx_split_n	a3, s10
	sw	a5, 212(sp)                     # 4-byte Folded Spill
	beqz	s10, .LBB0_11
# %bb.9:                                # %.preheader33.preheader
	add	a5, a1, t4
	add	a5, a5, s2
	addi	a5, a5, 64
	csrr	a6, tmask
	mv	a7, s6
.LBB0_10:                               # %.preheader33
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	add	a7, a7, s0
	add	a5, a5, s9
	sltiu	t0, a7, 16
	vx_pred	t0, a6
	bnez	t0, .LBB0_10
.LBB0_11:                               # %join_stub258
	add	t6, s2, a4
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	addi	a4, s3, 16
	slli	s1, a0, 6
	blez	a4, .LBB0_101
# %bb.12:
	slti	a5, a4, 128
	li	a3, 128
	czero.nez	a3, a3, a5
	czero.eqz	a4, a4, a5
	lw	a5, 96(sp)                      # 4-byte Folded Reload
	sw	t3, 144(sp)                     # 4-byte Folded Spill
	sw	t1, 32(sp)                      # 4-byte Folded Spill
	sw	t2, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 36(sp)                      # 4-byte Folded Spill
	sw	t5, 16(sp)                      # 4-byte Folded Spill
	sw	t6, 12(sp)                      # 4-byte Folded Spill
	sw	s1, 8(sp)                       # 4-byte Folded Spill
	beqz	a5, .LBB0_14
# %bb.13:                               # %._crit_edge
	addi	a0, a2, 1
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	addi	a2, a2, 2
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	sw	s1, 56(sp)                      # 4-byte Folded Spill
	j	.LBB0_15
.LBB0_14:
	lui	a6, 524288
	lui	a7, 2
	slli	t2, t2, 7
	addi	a6, a6, 2
	addi	t6, a7, -1920
	#APP
	.insn r 11, 6, 0, a6, t3, a6
	#NO_APP
	add	t6, s2, t6
	addi	a6, a2, 1
	sw	a6, 64(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a6, a5, t2
	#NO_APP
	slli	a5, a0, 6
	addi	a2, a2, 2
	addi	a0, a7, 1344
	add	a0, s2, a0
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a0
	sw	t2, 68(sp)                      # 4-byte Folded Spill
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	sw	a5, 56(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a2, a5, t2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_15:
	or	a3, a4, a3
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	lui	a0, 2
	slli	a4, s6, 3
	andi	a2, s6, -4
	sw	a2, 136(sp)                     # 4-byte Folded Spill
	lui	a6, 3
	srli	a5, s6, 2
	sw	t4, 20(sp)                      # 4-byte Folded Spill
	add	a3, t4, s2
	slli	a2, s6, 5
	sw	a2, 236(sp)                     # 4-byte Folded Spill
	slli	a7, s6, 1
	fmv.w.x	fs0, zero
	lui	t1, 253952
	lui	t0, 522240
	lui	s4, 782336
	lui	s11, 258048
	lui	ra, 260096
	addi	t2, a0, -1920
	addi	t3, a0, 1344
	andi	a4, a4, -32
	addi	t4, a0, 128
	addi	t5, a0, 640
	addi	t6, a0, 704
	addi	a6, a6, -704
	slli	s1, a5, 9
	addi	a0, a0, 156
	add	a2, a3, a1
	add	a7, a7, s2
	slli	a5, a5, 10
	lui	a1, 524288
	addi	a1, a1, 2
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	lui	a1, 1046528
	fmv.w.x	fs1, a1
	fmv.w.x	fs2, t1
	fmv.w.x	fs3, t0
	fmv.w.x	fs4, s4
	fmv.w.x	fs5, s11
	fmv.w.x	fs6, ra
	add	t2, s2, t2
	sw	t2, 44(sp)                      # 4-byte Folded Spill
	add	t3, s2, t3
	sw	t3, 40(sp)                      # 4-byte Folded Spill
	slli	a1, a4, 2
	add	t5, s2, t5
	sw	t5, 240(sp)                     # 4-byte Folded Spill
	add	t6, s2, t6
	sw	t6, 132(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 1
	add	s1, s1, s2
	add	t0, a3, a0
	add	a0, s2, a0
	add	a7, a7, a6
	sw	a7, 92(sp)                      # 4-byte Folded Spill
	lw	a7, 36(sp)                      # 4-byte Folded Reload
	add	a5, a7, a5
	add	a3, a3, a6
	add	a1, s2, a1
	add	a4, s2, a4
	addi	a7, s1, 256
	sw	a7, 128(sp)                     # 4-byte Folded Spill
	addi	a7, t0, 484
	sw	a7, 168(sp)                     # 4-byte Folded Spill
	lw	t1, 236(sp)                     # 4-byte Folded Reload
	add	t1, a0, t1
	addi	a7, t0, 548
	sw	a7, 84(sp)                      # 4-byte Folded Spill
	addi	a7, t0, 612
	sw	a7, 164(sp)                     # 4-byte Folded Spill
	addi	a7, t0, 1124
	sw	a7, 160(sp)                     # 4-byte Folded Spill
	lw	t0, 140(sp)                     # 4-byte Folded Reload
	sw	s2, 24(sp)                      # 4-byte Folded Spill
	add	a5, a5, s2
	addi	a0, a0, 1188
	sw	a0, 124(sp)                     # 4-byte Folded Spill
	add	a1, a1, t4
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 256
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 320
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	add	a4, a4, a6
	sw	a4, 116(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 536
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 512
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	lw	a7, 212(sp)                     # 4-byte Folded Reload
	addi	a0, a7, 128
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	slli	s11, s0, 5
	slli	a6, s0, 1
	csrr	a0, tmask
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	lui	t2, 2048
	li	s4, 56
	sw	a2, 180(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 64
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	sw	t1, 88(sp)                      # 4-byte Folded Spill
	addi	a0, t1, 640
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	li	t3, 0
	sw	zero, 52(sp)                    # 4-byte Folded Spill
	li	a4, 0
	lui	s5, 522240
	sw	s6, 176(sp)                     # 4-byte Folded Spill
	lw	t1, 144(sp)                     # 4-byte Folded Reload
	sw	s10, 172(sp)                    # 4-byte Folded Spill
	sw	a6, 80(sp)                      # 4-byte Folded Spill
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	j	.LBB0_18
.LBB0_16:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
.LBB0_17:                               # %join_stub240
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	addi	t3, t3, 1
	lw	a4, 204(sp)                     # 4-byte Folded Reload
	slt	a0, a4, t0
	xori	a0, a0, 1
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	vx_pred_n	a0, a1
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
	addi	a6, a4, 8
	sltu	a0, a6, t0
	vx_split_n	a1, a0
	beqz	a0, .LBB0_21
# %bb.19:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, t1, a0
	#NO_APP
	not	a0, a4
	slli	a0, a0, 7
	andi	a0, a0, 1024
	lw	t6, 44(sp)                      # 4-byte Folded Reload
	add	t6, t6, a0
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	add	a2, a6, a2
	lw	a3, 64(sp)                      # 4-byte Folded Reload
	lw	a5, 52(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a5, a2
	#NO_APP
	lw	a3, 40(sp)                      # 4-byte Folded Reload
	add	a0, a3, a0
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a0
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	lw	a3, 56(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, a3, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_21:                               # %join_stub257
                                        #   in Loop: Header=BB0_18 Depth=1
	sw	a6, 204(sp)                     # 4-byte Folded Spill
	slli	a0, t3, 31
	srli	a2, a0, 21
	vx_join	a1
	lw	a6, 240(sp)                     # 4-byte Folded Reload
	sw	t3, 208(sp)                     # 4-byte Folded Spill
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a5, ng
	#NO_APP
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	sw	a2, 200(sp)                     # 4-byte Folded Spill
	add	a1, a1, a2
	srli	t6, a0, 1
	slli	a3, a0, 1
	sw	a5, 196(sp)                     # 4-byte Folded Spill
	sub	a2, a1, a5
	slli	a1, a0, 2
	andi	a3, a3, 2
	sw	a3, 188(sp)                     # 4-byte Folded Spill
	slli	a3, t6, 7
	andi	a1, a1, 4
	sw	a1, 192(sp)                     # 4-byte Folded Spill
	or	a3, a3, a1
	lw	a1, 128(sp)                     # 4-byte Folded Reload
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
.LBB0_22:                               #   Parent Loop BB0_18 Depth=1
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
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	addi	a5, a5, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a5, s4, .LBB0_22
# %bb.23:                               #   in Loop: Header=BB0_18 Depth=1
	andi	a2, a0, 1
	slli	a3, t6, 5
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a5, %pcrel_hi(.LCPI0_2)
	sw	a5, 236(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a5, %pcrel_hi(.LCPI0_3)
	sw	a5, 232(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a5, %pcrel_hi(.LCPI0_4)
	sw	a5, 228(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a5, %pcrel_hi(.LCPI0_5)
	sw	a5, 224(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a5, %pcrel_hi(.LCPI0_6)
	sw	a5, 220(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	t0, %pcrel_hi(.LCPI0_7)
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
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
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	vx_split_n	t4, s10
.Lpcrel_hi8:
	auipc	t1, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	t2, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_10)
	lui	a2, 520192
	fmv.w.x	fa5, a2
	sw	t6, 216(sp)                     # 4-byte Folded Spill
	beqz	s10, .LBB0_59
# %bb.24:                               #   in Loop: Header=BB0_18 Depth=1
	addi	t5, a4, 2
	addi	t6, a4, 3
	addi	s2, a4, 4
	addi	ra, a4, 5
	addi	a2, a4, 6
	addi	a3, a4, 7
	csrr	a5, tmask
	lw	s10, 88(sp)                     # 4-byte Folded Reload
	lw	s5, 168(sp)                     # 4-byte Folded Reload
	j	.LBB0_26
.LBB0_25:                               # %join_stub248
                                        #   in Loop: Header=BB0_26 Depth=2
	fmax.s	fa4, fa4, fa3
	vx_join	a6
	fmax.s	fa4, fa4, fa2
	add	s6, s6, s0
	add	s10, s10, s11
	fsw	fa4, 0(s5)
	add	s5, s5, s9
	sltiu	a6, s6, 16
	xori	a6, a6, 1
	vx_pred_n	a6, a5
	bnez	a6, .LBB0_42
.LBB0_26:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	s1, s3, s6
	slt	a7, s1, a4
	vx_split	a6, a7
	fmv.s	fa4, fs1
	bnez	a7, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa4, -28(s10)
	fmul.s	fa4, fa4, fs2
.LBB0_28:                               # %join_stub255
                                        #   in Loop: Header=BB0_26 Depth=2
	vx_join	a6
	slt	a7, a4, s1
	vx_split_n	a6, a7
	fmv.s	fa2, fs1
	beqz	a7, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa3, -24(s10)
	fmul.s	fa2, fa3, fs2
.LBB0_30:                               # %join_stub254
                                        #   in Loop: Header=BB0_26 Depth=2
	vx_join	a6
	slt	a7, s1, t5
	vx_split	a6, a7
	fmv.s	fa3, fs1
	bnez	a7, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa3, -20(s10)
	fmul.s	fa3, fa3, fs2
.LBB0_32:                               # %join_stub253
                                        #   in Loop: Header=BB0_26 Depth=2
	fmax.s	fa2, fa4, fa2
	vx_join	a6
	slt	a7, s1, t6
	vx_split	a6, a7
	fmv.s	fa4, fs1
	bnez	a7, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa4, -16(s10)
	fmul.s	fa4, fa4, fs2
.LBB0_34:                               # %join_stub252
                                        #   in Loop: Header=BB0_26 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a6
	slt	a7, s1, s2
	vx_split	a6, a7
	fmv.s	fa3, fs1
	bnez	a7, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa3, -12(s10)
	fmul.s	fa3, fa3, fs2
.LBB0_36:                               # %join_stub251
                                        #   in Loop: Header=BB0_26 Depth=2
	fmax.s	fa2, fa2, fa4
	vx_join	a6
	slt	a7, s1, ra
	vx_split	a6, a7
	fmv.s	fa4, fs1
	bnez	a7, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa4, -8(s10)
	fmul.s	fa4, fa4, fs2
.LBB0_38:                               # %join_stub250
                                        #   in Loop: Header=BB0_26 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a6
	slt	a7, s1, a2
	vx_split	a6, a7
	fmv.s	fa3, fs1
	bnez	a7, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa3, -4(s10)
	fmul.s	fa3, fa3, fs2
.LBB0_40:                               # %join_stub249
                                        #   in Loop: Header=BB0_26 Depth=2
	fmax.s	fa4, fa2, fa4
	vx_join	a6
	slt	a7, s1, a3
	vx_split	a6, a7
	fmv.s	fa2, fs1
	bnez	a7, .LBB0_25
# %bb.41:                               #   in Loop: Header=BB0_26 Depth=2
	flw	fa2, 0(s10)
	fmul.s	fa2, fa2, fs2
	j	.LBB0_25
.LBB0_42:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	csrr	t5, tmask
	lw	t6, 180(sp)                     # 4-byte Folded Reload
	lw	s2, 84(sp)                      # 4-byte Folded Reload
	lw	s6, 176(sp)                     # 4-byte Folded Reload
	mv	ra, s6
	lw	s10, 172(sp)                    # 4-byte Folded Reload
	lw	a7, 212(sp)                     # 4-byte Folded Reload
	lui	s1, 1046528
	lui	s5, 522240
	lw	a6, 240(sp)                     # 4-byte Folded Reload
	j	.LBB0_49
.LBB0_43:                               #   in Loop: Header=BB0_49 Depth=2
	fadd.s	fa3, fa3, fa2
	lw	a6, 232(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a6)
	lw	a6, 228(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a6)
	lw	a6, 224(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(a6)
	lw	a6, 220(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s5, fa3, rtz
	fcvt.s.w	fa3, s5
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
	vx_join	s1
	slti	a6, s5, 128
	xori	a6, a6, 1
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fs5
	fmadd.s	fa3, fa4, fa3, fs6
	fmadd.s	fa4, fa4, fa3, fs6
	vx_split_n	s1, a6
	beqz	a6, .LBB0_54
# %bb.44:                               #   in Loop: Header=BB0_49 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_45:                               # %join_stub231
                                        #   in Loop: Header=BB0_49 Depth=2
	vx_join	s1
	lui	s1, 1046528
	lui	s5, 522240
.LBB0_46:                               # %join_stub232
                                        #   in Loop: Header=BB0_49 Depth=2
	vx_join	a5
	lw	a6, 240(sp)                     # 4-byte Folded Reload
.LBB0_47:                               # %join_stub233
                                        #   in Loop: Header=BB0_49 Depth=2
	vx_join	a3
	fmv.s	fa4, fa3
.LBB0_48:                               # %join_stub247
                                        #   in Loop: Header=BB0_49 Depth=2
	vx_join	a2
	fsw	fa4, 0(s2)
	add	ra, ra, s0
	add	s2, s2, s9
	add	t6, t6, s9
	sltiu	a2, ra, 16
	xori	a2, a2, 1
	vx_pred_n	a2, t5
	bnez	a2, .LBB0_58
.LBB0_49:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa4, 0(t6)
	flw	fa3, -64(s2)
	fmax.s	fa3, fa4, fa3
	fsub.s	fa4, fa4, fa3
	feq.s	a2, fa4, fa4
	xori	a3, a2, 1
	vx_split	a2, a3
	bnez	a3, .LBB0_48
# %bb.50:                               #   in Loop: Header=BB0_49 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	a5, fa3, fa4
	vx_split	a3, a5
	fmv.s	fa3, fs3
	bnez	a5, .LBB0_47
# %bb.51:                               #   in Loop: Header=BB0_49 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a6, fa4, fa3
	vx_split	a5, a6
	fmv.s	fa3, fs0
	bnez	a6, .LBB0_46
# %bb.52:                               #   in Loop: Header=BB0_49 Depth=2
	lw	a6, 236(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a6)
	fmul.s	fa3, fa4, fa3
	fle.s	a6, fs0, fa3
	xor	a6, a6, zero
	snez	a6, a6
	vx_split	s1, a6
	fmv.s	fa2, fs5
	bnez	a6, .LBB0_43
# %bb.53:                               #   in Loop: Header=BB0_49 Depth=2
	fmv.s	fa2, fs4
	j	.LBB0_43
.LBB0_54:                               #   in Loop: Header=BB0_49 Depth=2
	slti	a7, s5, -126
	slli	a6, s5, 23
	vx_split_n	s5, a7
	beqz	a7, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_49 Depth=2
	lui	a7, 309248
	add	a6, a6, a7
	fmv.w.x	fa3, a6
	fmul.s	fa4, fa4, fa3
	lui	a6, 210944
	fmv.w.x	fa3, a6
	fmul.s	fa3, fa4, fa3
	lw	a7, 212(sp)                     # 4-byte Folded Reload
	j	.LBB0_57
.LBB0_56:                               #   in Loop: Header=BB0_49 Depth=2
	lui	a7, 260096
	add	a6, a6, a7
	fmv.w.x	fa3, a6
	fmul.s	fa3, fa4, fa3
	lw	a7, 212(sp)                     # 4-byte Folded Reload
.LBB0_57:                               # %join_stub
                                        #   in Loop: Header=BB0_49 Depth=2
	vx_join	s5
	j	.LBB0_45
.LBB0_58:                               # %.loopexit31.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	t6, 216(sp)                     # 4-byte Folded Reload
	j	.LBB0_60
.LBB0_59:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	lui	s1, 1046528
.LBB0_60:                               # %join_stub256
                                        #   in Loop: Header=BB0_18 Depth=1
	slli	a2, t6, 3
	sw	a2, 184(sp)                     # 4-byte Folded Spill
	vx_join	t4
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	sltiu	t4, s6, 128
	vx_split_n	t5, t4
	beqz	t4, .LBB0_80
# %bb.61:                               # %.preheader29.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	t6, tmask
	lw	ra, 164(sp)                     # 4-byte Folded Reload
	mv	s2, s6
	j	.LBB0_68
.LBB0_62:                               #   in Loop: Header=BB0_68 Depth=2
	fadd.s	fa2, fa2, fa1
	lw	a6, 232(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a6)
	lw	a6, 228(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(a6)
	lw	a6, 224(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(a6)
	lw	a6, 220(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s5, fa2, rtz
	fcvt.s.w	fa2, s5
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
	vx_join	s1
	slti	a6, s5, 128
	xori	a6, a6, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fs6
	fmadd.s	fa4, fa4, fa3, fs6
	vx_split_n	s1, a6
	beqz	a6, .LBB0_75
# %bb.63:                               #   in Loop: Header=BB0_68 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_64:                               # %join_stub235
                                        #   in Loop: Header=BB0_68 Depth=2
	vx_join	s1
	lui	s1, 1046528
	lui	s5, 522240
.LBB0_65:                               # %join_stub236
                                        #   in Loop: Header=BB0_68 Depth=2
	vx_join	a5
	lw	a6, 240(sp)                     # 4-byte Folded Reload
.LBB0_66:                               # %join_stub237
                                        #   in Loop: Header=BB0_68 Depth=2
	vx_join	a3
	fmv.s	fa4, fa3
.LBB0_67:                               # %join_stub244
                                        #   in Loop: Header=BB0_68 Depth=2
	vx_join	a2
	fsw	fa4, 0(ra)
	add	s2, s2, s0
	add	ra, ra, s9
	sltiu	a2, s2, 128
	xori	a2, a2, 1
	vx_pred_n	a2, t6
	bnez	a2, .LBB0_79
.LBB0_68:                               # %.preheader29
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a3, s2, 7
	srli	a2, s2, 3
	or	a3, a3, a4
	or	a5, a2, s3
	slt	a5, a5, a3
	vx_split	a3, a5
	fmv.w.x	fa4, s1
	bnez	a5, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_68 Depth=2
	flw	fa4, -640(ra)
	fmul.s	fa4, fa4, fs2
.LBB0_70:                               # %join_stub245
                                        #   in Loop: Header=BB0_68 Depth=2
	vx_join	a3
	slli	a2, a2, 2
	add	a3, a7, a2
	add	a2, a6, a2
	flw	fa3, 0(a3)
	flw	fa2, 0(a2)
	fmax.s	fa3, fa3, fa2
	fsub.s	fa4, fa4, fa3
	feq.s	a2, fa4, fa4
	xori	a3, a2, 1
	vx_split	a2, a3
	bnez	a3, .LBB0_67
# %bb.71:                               #   in Loop: Header=BB0_68 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	a5, fa3, fa4
	vx_split	a3, a5
	fmv.w.x	fa3, s5
	bnez	a5, .LBB0_66
# %bb.72:                               #   in Loop: Header=BB0_68 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a6, fa4, fa3
	vx_split	a5, a6
	fmv.w.x	fa3, zero
	bnez	a6, .LBB0_65
# %bb.73:                               #   in Loop: Header=BB0_68 Depth=2
	lw	a6, 236(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a6)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	a6, fa1, fa2
	lui	s1, 258048
	fmv.w.x	fa3, s1
	xor	a6, a6, zero
	snez	a6, a6
	vx_split	s1, a6
	fmv.s	fa1, fa3
	bnez	a6, .LBB0_62
# %bb.74:                               #   in Loop: Header=BB0_68 Depth=2
	lui	a6, 782336
	fmv.w.x	fa1, a6
	j	.LBB0_62
.LBB0_75:                               #   in Loop: Header=BB0_68 Depth=2
	slti	a7, s5, -126
	slli	a6, s5, 23
	vx_split_n	s5, a7
	beqz	a7, .LBB0_77
# %bb.76:                               #   in Loop: Header=BB0_68 Depth=2
	lui	a7, 309248
	add	a6, a6, a7
	fmv.w.x	fa3, a6
	fmul.s	fa4, fa4, fa3
	lui	a6, 210944
	fmv.w.x	fa3, a6
	fmul.s	fa3, fa4, fa3
	lw	a7, 212(sp)                     # 4-byte Folded Reload
	j	.LBB0_78
.LBB0_77:                               #   in Loop: Header=BB0_68 Depth=2
	lui	a7, 260096
	add	a6, a6, a7
	fmv.w.x	fa3, a6
	fmul.s	fa3, fa4, fa3
	lw	a7, 212(sp)                     # 4-byte Folded Reload
.LBB0_78:                               # %join_stub234
                                        #   in Loop: Header=BB0_68 Depth=2
	vx_join	s5
	j	.LBB0_64
.LBB0_79:                               # %.loopexit30.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	t6, 216(sp)                     # 4-byte Folded Reload
.LBB0_80:                               # %join_stub246
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	vx_split_n	a0, s10
	beqz	s10, .LBB0_83
# %bb.81:                               # %.preheader27.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	mv	a4, s6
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
	add	a4, a4, s0
	add	a2, a2, s11
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s9
	vx_pred	a5, a1
	bnez	a5, .LBB0_82
.LBB0_83:                               # %join_stub243
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	vx_split_n	s1, t4
	beqz	t4, .LBB0_87
# %bb.84:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	s2, tmask
	lw	s5, 164(sp)                     # 4-byte Folded Reload
	mv	s10, s6
	lw	s6, 92(sp)                      # 4-byte Folded Reload
	lw	s3, 80(sp)                      # 4-byte Folded Reload
.LBB0_85:                               # %.preheader25
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s5)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s10, s10, s0
	add	s5, s5, s9
	sh	a0, 0(s6)
	add	s6, s6, s3
	sltiu	a0, s10, 128
	vx_pred	a0, s2
	bnez	a0, .LBB0_85
# %bb.86:                               # %.loopexit26.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	s6, 176(sp)                     # 4-byte Folded Reload
	lw	s10, 172(sp)                    # 4-byte Folded Reload
	lui	s5, 522240
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	lw	t6, 216(sp)                     # 4-byte Folded Reload
.LBB0_87:                               # %join_stub242
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	s1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	add	a0, t6, a0
	lw	a3, 188(sp)                     # 4-byte Folded Reload
	slli	a1, a3, 1
	lw	a4, 184(sp)                     # 4-byte Folded Reload
	or	a2, a4, a3
	add	a3, a4, a3
	slli	a4, a4, 1
	slli	a5, t6, 8
	lw	a6, 124(sp)                     # 4-byte Folded Reload
	lw	a7, 200(sp)                     # 4-byte Folded Reload
	add	a6, a6, a7
	lw	t3, 116(sp)                     # 4-byte Folded Reload
	add	a1, t3, a1
	slli	a7, a2, 1
	slli	t0, a3, 1
	slli	t1, a0, 2
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	or	t2, a5, a0
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	sub	a0, a6, a0
	add	a2, a1, a4
	add	a3, t3, a7
	add	a4, t0, t3
	lw	a5, 132(sp)                     # 4-byte Folded Reload
	add	a5, a5, t1
	lw	a6, 112(sp)                     # 4-byte Folded Reload
	add	a6, a6, t2
	lw	a7, 108(sp)                     # 4-byte Folded Reload
	add	a7, a7, t2
	li	t0, -8
	lw	t1, 144(sp)                     # 4-byte Folded Reload
	lui	t2, 256
.LBB0_88:                               #   Parent Loop BB0_18 Depth=1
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
	or	a1, a0, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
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
	addi	t0, t0, 8
	addi	a6, a6, 32
	addi	a0, a0, 128
	addi	a7, a7, 32
	bltu	t0, s4, .LBB0_88
# %bb.89:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	vx_split_n	a0, s10
	lui	t2, 2048
	lw	t3, 208(sp)                     # 4-byte Folded Reload
	beqz	s10, .LBB0_94
# %bb.90:                               # %.preheader24.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	lw	a4, 156(sp)                     # 4-byte Folded Reload
	mv	a5, s6
	lw	a7, 212(sp)                     # 4-byte Folded Reload
	lw	t0, 140(sp)                     # 4-byte Folded Reload
.LBB0_91:                               # %.preheader24
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s0
	add	a3, a3, s9
	add	a2, a2, s9
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s9
	vx_pred	a6, a1
	bnez	a6, .LBB0_91
# %bb.92:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	csrr	a1, tmask
	lw	a2, 148(sp)                     # 4-byte Folded Reload
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	lw	a4, 152(sp)                     # 4-byte Folded Reload
	mv	a5, s6
.LBB0_93:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -576(a3)
	flw	fa4, 0(a2)
	flw	fa3, 0(a3)
	add	a5, a5, s0
	add	a3, a3, s9
	add	a2, a2, s9
	sltiu	a6, a5, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a4)
	add	a4, a4, s9
	vx_pred	a6, a1
	bnez	a6, .LBB0_93
	j	.LBB0_95
.LBB0_94:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	lw	a7, 212(sp)                     # 4-byte Folded Reload
	lw	t0, 140(sp)                     # 4-byte Folded Reload
.LBB0_95:                               # %join_stub241
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	vx_split_n	a0, s10
	beqz	s10, .LBB0_16
# %bb.96:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 156(sp)                     # 4-byte Folded Reload
	lw	a3, 180(sp)                     # 4-byte Folded Reload
	mv	a4, s6
.LBB0_97:                               # %.preheader
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s0
	add	a2, a2, s9
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s9
	vx_pred	a5, a1
	bnez	a5, .LBB0_97
# %bb.98:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s8, s7
	#NO_APP
	csrr	a1, tmask
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	mv	a4, s6
.LBB0_99:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s0
	add	a2, a2, s9
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s9
	vx_pred	a5, a1
	bnez	a5, .LBB0_99
	j	.LBB0_17
.LBB0_100:                              # %.loopexit32.loopexit
	lw	t1, 32(sp)                      # 4-byte Folded Reload
	lw	t2, 28(sp)                      # 4-byte Folded Reload
	lw	s2, 24(sp)                      # 4-byte Folded Reload
	lw	s4, 36(sp)                      # 4-byte Folded Reload
	lw	t4, 20(sp)                      # 4-byte Folded Reload
	lw	t5, 16(sp)                      # 4-byte Folded Reload
	lw	t6, 12(sp)                      # 4-byte Folded Reload
	lw	s1, 8(sp)                       # 4-byte Folded Reload
.LBB0_101:                              # %.loopexit32
	vx_split_n	a0, t5
	beqz	t5, .LBB0_106
# %bb.102:
	slli	a1, t2, 15
	add	a2, t4, s4
	add	a1, t1, a1
	add	a2, s2, a2
	csrr	a3, tmask
	j	.LBB0_104
.LBB0_103:                              # %join_stub238
                                        #   in Loop: Header=BB0_104 Depth=1
	vx_join	a4
	add	s6, s6, s0
	add	a2, a2, s9
	sltiu	a4, s6, 1024
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_106
.LBB0_104:                              # =>This Inner Loop Header: Depth=1
	srli	a6, s6, 6
	andi	a4, s6, 63
	or	a7, a6, s3
	or	a5, a4, s1
	slti	a4, a7, 128
	slti	t0, a5, 64
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_103
# %bb.105:                              #   in Loop: Header=BB0_104 Depth=1
	slli	a6, a6, 2
	slli	a7, a7, 8
	add	a6, t6, a6
	flw	fa5, 0(a2)
	flw	fa4, 0(a6)
	add	a7, a1, a7
	slli	a5, a5, 2
	add	a5, a7, a5
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a5)
	j	.LBB0_103
.LBB0_106:                              # %join_stub239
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
