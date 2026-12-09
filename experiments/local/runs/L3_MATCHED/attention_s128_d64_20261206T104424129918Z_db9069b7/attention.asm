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
	addi	sp, sp, -704
	sw	ra, 700(sp)                     # 4-byte Folded Spill
	sw	a0, 532(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t4, 24(a0)
	sw	a1, 528(sp)
	sw	a2, 524(sp)
	sw	a3, 520(sp)
	sw	t4, 516(sp)
	#APP
	csrr	a1, 3286
	#NO_APP
	sw	a1, 512(sp)
	#APP
	csrr	a3, 3287
	#NO_APP
	sw	a3, 508(sp)
	#APP
	csrr	a2, 3288
	#NO_APP
	sw	a2, 504(sp)
	#APP
	csrr	s11, 3283
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	#APP
	csrr	t2, 3282
	#NO_APP
	#APP
	csrr	t3, 3280
	#NO_APP
	#APP
	csrr	a4, 3281
	#NO_APP
	slli	a5, a3, 7
	sw	a5, 112(sp)                     # 4-byte Folded Spill
	addi	t5, t3, 256
	slli	t1, a1, 4
	slli	s0, t5, 4
	sw	a4, 484(sp)                     # 4-byte Folded Spill
	bnez	a4, .LBB0_2
# %bb.1:
	li	a1, 0
	lw	a4, 112(sp)                     # 4-byte Folded Reload
	add	a4, a4, t1
	lui	a5, 524288
	addi	a5, a5, 1
	#APP
	.insn r 11, 6, 0, a5, t5, a5
	#NO_APP
	mv	t6, a0
	#APP
	.insn r4 43, 0, 0, t6, s0, a1, a4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a4, 1
	#APP
	.insn r 11, 4, 0, zero, t5, t2
	#NO_APP
	slli	a1, s11, 2
	li	a5, 1023
	slli	s1, a4, 11
	sub	a4, a5, s11
	sw	s1, 360(sp)                     # 4-byte Folded Spill
	add	s1, a1, s1
	srli	a5, a4, 4
	add	a4, a0, s1
	slli	a5, a5, 6
	add	a6, s1, a0
	add	a5, a6, a5
	addi	a5, a5, 64
	csrr	a6, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	addi	a4, a4, 64
	xor	a7, a4, a5
	seqz	a7, a7
	vx_pred_n	a7, a6
	beqz	a7, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	add	a6, a0, a1
	li	a5, 3
	lui	t0, 1046528
	lui	a4, 2
	slli	a5, a5, 11
	addi	a7, a4, -1984
	add	a5, a6, a5
	add	t6, a0, a7
	sw	a5, 480(sp)                     # 4-byte Folded Spill
	sw	t0, 0(a5)
	add	a5, t6, a1
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	sw	a5, 352(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	addi	t0, t1, 16
	bgtz	t0, .LBB0_5
	j	.LBB0_94
.LBB0_5:
	sw	s1, 8(sp)                       # 4-byte Folded Spill
	sw	t6, 12(sp)                      # 4-byte Folded Spill
	sw	a3, 16(sp)                      # 4-byte Folded Spill
	sw	t4, 20(sp)                      # 4-byte Folded Spill
	sw	zero, 100(sp)                   # 4-byte Folded Spill
	sw	t1, 24(sp)                      # 4-byte Folded Spill
	slti	t1, t0, 128
	slli	a5, s11, 6
	addi	a3, a4, 132
	sw	a3, 500(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 136
	sw	a3, 496(sp)                     # 4-byte Folded Spill
	addi	t6, a4, 140
	addi	s1, a4, 144
	lui	a3, 1046528
	addi	s2, a4, 148
	addi	s3, a4, 152
	addi	s4, a4, 156
	addi	s5, a4, 160
	sw	t5, 356(sp)                     # 4-byte Folded Spill
	addi	s6, a4, 164
	addi	s7, a4, 168
	addi	s8, a4, 172
	addi	s9, a4, 176
	addi	s10, a4, 180
	sw	s11, 364(sp)                    # 4-byte Folded Spill
	addi	s11, a4, 184
	addi	ra, a4, 188
	addi	a7, a4, 1280
	addi	t4, a4, 1284
	fmv.w.x	fa4, a3
	addi	a3, a4, 1288
	li	t5, 128
	czero.nez	t5, t5, t1
	czero.eqz	t0, t0, t1
	lui	t1, 253952
	fmv.w.x	fa3, t1
	lui	t1, 797408
	fmv.w.x	fa2, t1
	addi	t1, a4, 1292
	or	t0, t0, t5
	sw	t0, 348(sp)                     # 4-byte Folded Spill
	add	t0, a0, a5
	lw	t5, 500(sp)                     # 4-byte Folded Reload
	add	t5, t0, t5
	sw	t5, 104(sp)                     # 4-byte Folded Spill
	lw	t5, 496(sp)                     # 4-byte Folded Reload
	add	t5, t0, t5
	sw	t5, 92(sp)                      # 4-byte Folded Spill
	add	t6, t0, t6
	sw	t6, 88(sp)                      # 4-byte Folded Spill
	add	s1, t0, s1
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	add	s2, t0, s2
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	add	s3, t0, s3
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	add	s4, t0, s4
	sw	s4, 72(sp)                      # 4-byte Folded Spill
	add	s5, t0, s5
	sw	s5, 68(sp)                      # 4-byte Folded Spill
	add	s6, t0, s6
	sw	s6, 64(sp)                      # 4-byte Folded Spill
	add	s7, t0, s7
	sw	s7, 60(sp)                      # 4-byte Folded Spill
	add	s8, t0, s8
	sw	s8, 56(sp)                      # 4-byte Folded Spill
	add	s9, t0, s9
	sw	s9, 52(sp)                      # 4-byte Folded Spill
	add	s10, t0, s10
	sw	s10, 48(sp)                     # 4-byte Folded Spill
	add	s11, t0, s11
	sw	s11, 44(sp)                     # 4-byte Folded Spill
	lw	s11, 364(sp)                    # 4-byte Folded Reload
	add	ra, t0, ra
	sw	ra, 40(sp)                      # 4-byte Folded Spill
	add	a7, t0, a7
	sw	a7, 344(sp)                     # 4-byte Folded Spill
	add	t4, t0, t4
	sw	t4, 340(sp)                     # 4-byte Folded Spill
	add	a3, t0, a3
	sw	a3, 336(sp)                     # 4-byte Folded Spill
	add	t1, t0, t1
	sw	t1, 332(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1296
	add	a3, t0, a3
	sw	a3, 328(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1300
	add	a3, t0, a3
	sw	a3, 324(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1304
	add	a3, t0, a3
	sw	a3, 320(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1308
	add	a3, t0, a3
	sw	a3, 316(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1312
	add	a3, t0, a3
	sw	a3, 312(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1316
	add	a3, t0, a3
	sw	a3, 308(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1320
	add	a3, t0, a3
	sw	a3, 304(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1324
	add	a3, t0, a3
	sw	a3, 300(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1328
	add	a3, t0, a3
	sw	a3, 296(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1332
	add	a3, t0, a3
	sw	a3, 292(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1336
	add	a3, t0, a3
	sw	a3, 288(sp)                     # 4-byte Folded Spill
	addi	a3, a4, 1340
	add	a3, t0, a3
	sw	a3, 284(sp)                     # 4-byte Folded Spill
	lui	a3, 3
	addi	a7, a3, -1792
	add	a7, a6, a7
	sw	a7, 476(sp)                     # 4-byte Folded Spill
	addi	a7, a3, -1216
	add	a7, a6, a7
	sw	a7, 280(sp)                     # 4-byte Folded Spill
	addi	t0, a4, 1152
	add	ra, a6, t0
	slli	a6, s11, 1
	add	a6, a6, a0
	srli	a7, s11, 4
	slli	t1, a7, 2
	add	t1, t1, a0
	add	a6, a6, t0
	add	t0, t1, t0
	sw	t0, 276(sp)                     # 4-byte Folded Spill
	slli	t0, s11, 4
	andi	t0, t0, 192
	addi	t1, a3, -1728
	addi	a3, a3, -1712
	slli	t4, t0, 1
	add	t4, a0, t4
	add	t1, t4, t1
	sw	t1, 272(sp)                     # 4-byte Folded Spill
	add	a3, t4, a3
	sw	a3, 268(sp)                     # 4-byte Folded Spill
	addi	a3, s0, 1
	sw	a3, 36(sp)                      # 4-byte Folded Spill
	addi	s0, s0, 2
	sw	s0, 32(sp)                      # 4-byte Folded Spill
	slli	a2, a2, 6
	sw	a2, 96(sp)                      # 4-byte Folded Spill
	addi	a2, a4, -1920
	addi	a3, a4, 128
	addi	t1, a4, 1216
	addi	t4, a4, -896
	addi	t5, a4, -1904
	addi	t6, a4, -1888
	addi	s0, a4, -1872
	addi	s1, a4, -1856
	addi	s2, a4, -1840
	addi	s3, a4, -1824
	addi	s4, a4, -1808
	addi	s5, a4, -880
	addi	s6, a4, -864
	addi	s7, a4, -848
	addi	s8, a4, -832
	addi	s9, a4, -816
	addi	s10, a4, -800
	addi	a4, a4, -784
	fmv.w.x	fa5, zero
	add	a2, a0, a2
	sw	a2, 376(sp)                     # 4-byte Folded Spill
	add	a3, a0, a3
	slli	t0, t0, 2
	add	t0, a3, t0
	add	a3, a3, a5
	sw	a3, 28(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 768
	add	t1, a0, t1
	add	t4, a0, t4
	sw	t4, 252(sp)                     # 4-byte Folded Spill
	add	t5, a0, t5
	sw	t5, 248(sp)                     # 4-byte Folded Spill
	add	t6, a0, t6
	sw	t6, 244(sp)                     # 4-byte Folded Spill
	add	s0, a0, s0
	sw	s0, 240(sp)                     # 4-byte Folded Spill
	add	s1, a0, s1
	sw	s1, 236(sp)                     # 4-byte Folded Spill
	add	s2, a0, s2
	sw	s2, 232(sp)                     # 4-byte Folded Spill
	add	s3, a0, s3
	sw	s3, 228(sp)                     # 4-byte Folded Spill
	add	s4, a0, s4
	sw	s4, 224(sp)                     # 4-byte Folded Spill
	add	s5, a0, s5
	sw	s5, 220(sp)                     # 4-byte Folded Spill
	add	s6, a0, s6
	sw	s6, 216(sp)                     # 4-byte Folded Spill
	lw	s6, 356(sp)                     # 4-byte Folded Reload
	add	s7, a0, s7
	sw	s7, 212(sp)                     # 4-byte Folded Spill
	add	s8, a0, s8
	sw	s8, 208(sp)                     # 4-byte Folded Spill
	add	s9, a0, s9
	sw	s9, 204(sp)                     # 4-byte Folded Spill
	add	s10, a0, s10
	sw	s10, 200(sp)                    # 4-byte Folded Spill
	add	a4, a0, a4
	sw	a4, 196(sp)                     # 4-byte Folded Spill
	lw	t4, 24(sp)                      # 4-byte Folded Reload
	add	a7, a7, t4
	sw	a7, 192(sp)                     # 4-byte Folded Spill
	li	a2, 255
	sub	a2, a2, s11
	lui	a3, 524288
	addi	a3, a3, 1
	sw	a3, 108(sp)                     # 4-byte Folded Spill
	lui	a3, 782336
	fmv.w.x	fa1, a3
	lui	a3, 258048
	fmv.w.x	fa0, a3
	lui	a3, 260096
	fmv.w.x	fa6, a3
	lui	a3, 32769
	addi	s7, a3, -1
	lui	a3, 208896
	addi	s10, a3, 1
	lui	a3, 8
	addi	a3, a3, -512
	sw	a3, 372(sp)                     # 4-byte Folded Spill
	li	a3, 31
	slli	a3, a3, 10
	sw	a3, 368(sp)                     # 4-byte Folded Spill
	sw	t1, 256(sp)                     # 4-byte Folded Spill
	add	a1, t1, a1
	sw	a1, 468(sp)                     # 4-byte Folded Spill
	andi	a1, s11, 12
	sw	a1, 180(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 8
	lw	a3, 360(sp)                     # 4-byte Folded Reload
	add	a1, a3, a1
	srli	a2, a2, 4
	sw	a5, 260(sp)                     # 4-byte Folded Spill
	slli	a3, a5, 1
	add	a4, a0, a3
	slli	a3, a2, 5
	add	a3, a6, a3
	addi	a5, a6, 1216
	sw	a5, 172(sp)                     # 4-byte Folded Spill
	addi	a5, a1, 536
	sw	a5, 168(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 512
	sw	a1, 164(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 6
	add	a2, ra, a2
	addi	a7, a2, 192
	addi	s8, a3, 1248
	or	a1, s11, t4
	sw	a1, 160(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	sw	a1, 156(sp)                     # 4-byte Folded Spill
	lui	s5, 512
	sw	ra, 472(sp)                     # 4-byte Folded Spill
	addi	a1, ra, 128
	sw	a1, 464(sp)                     # 4-byte Folded Spill
	sw	t0, 264(sp)                     # 4-byte Folded Spill
	addi	a1, t0, 32
	sw	a1, 152(sp)                     # 4-byte Folded Spill
	addi	a1, a4, 16
	sw	a1, 148(sp)                     # 4-byte Folded Spill
	addi	a1, a4, 32
	sw	a1, 144(sp)                     # 4-byte Folded Spill
	addi	a1, a4, 48
	sw	a1, 140(sp)                     # 4-byte Folded Spill
	addi	a1, a4, 64
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	addi	a1, a4, 80
	sw	a1, 128(sp)                     # 4-byte Folded Spill
	addi	a1, a4, 96
	sw	a1, 124(sp)                     # 4-byte Folded Spill
	sw	a4, 176(sp)                     # 4-byte Folded Spill
	addi	a1, a4, 112
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	lw	t0, 100(sp)                     # 4-byte Folded Reload
	sw	s7, 188(sp)                     # 4-byte Folded Spill
	sw	s10, 184(sp)                    # 4-byte Folded Spill
	sw	a7, 136(sp)                     # 4-byte Folded Spill
	sw	s8, 116(sp)                     # 4-byte Folded Spill
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_60 Depth 2
                                        #     Child Loop BB0_83 Depth 2
                                        #     Child Loop BB0_91 Depth 2
	lw	a1, 484(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	add	a1, t0, a1
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, s6, a2
	#NO_APP
	lw	t6, 376(sp)                     # 4-byte Folded Reload
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=1
	fmv.s	ft0, fa5
	fmv.s	ft1, fa5
	fmv.s	ft2, fa5
	fmv.s	ft3, fa5
	fmv.s	ft4, fa5
	fmv.s	ft5, fa5
	fmv.s	ft6, fa5
	fmv.s	ft7, fa5
	#APP
	.insn r 11, 4, 0, zero, s6, t2
	#NO_APP
	#APP
	csrr	a1, tid
	#NO_APP
	#APP
	csrr	t6, ng
	#NO_APP
	srli	s6, a1, 1
	sw	s6, 492(sp)                     # 4-byte Folded Spill
	slli	a2, a1, 1
	lw	a3, 376(sp)                     # 4-byte Folded Reload
	sub	s9, a3, t6
	lw	a3, 248(sp)                     # 4-byte Folded Reload
	sub	a3, a3, t6
	lw	a4, 244(sp)                     # 4-byte Folded Reload
	sub	a4, a4, t6
	lw	a5, 240(sp)                     # 4-byte Folded Reload
	sub	a6, a5, t6
	lw	a5, 236(sp)                     # 4-byte Folded Reload
	sub	a5, a5, t6
	sw	a5, 500(sp)                     # 4-byte Folded Spill
	lw	a5, 232(sp)                     # 4-byte Folded Reload
	sub	ra, a5, t6
	andi	s1, a1, 1
	andi	a2, a2, 2
	slli	s6, s6, 7
	lui	s11, 2048
	or	a1, s9, s11
	or	a5, a3, s11
	or	s3, a4, s11
	or	t5, a6, s11
	slli	a2, a2, 1
	lw	t1, 176(sp)                     # 4-byte Folded Reload
	sw	t0, 496(sp)                     # 4-byte Folded Spill
	add	s4, t1, s6
	lw	s2, 148(sp)                     # 4-byte Folded Reload
	add	s7, s2, s6
	lw	t0, 144(sp)                     # 4-byte Folded Reload
	add	a3, t0, s6
	lw	s10, 140(sp)                    # 4-byte Folded Reload
	add	a7, s10, s6
	or	a4, s6, a2
	add	s4, s4, a2
	addi	t4, a4, 8
	addi	s8, a4, 256
	addi	a4, a4, 264
	add	a6, t1, t4
	sw	a6, 384(sp)                     # 4-byte Folded Spill
	add	s0, t1, s8
	sw	s0, 380(sp)                     # 4-byte Folded Spill
	add	t1, t1, a4
	flw	fs8, 0(s4)
	flw	fs9, 0(a6)
	flw	fs10, 0(s0)
	flw	fs11, 0(t1)
	add	s7, s7, a2
	add	a6, s2, t4
	sw	a6, 392(sp)                     # 4-byte Folded Spill
	add	s0, s2, s8
	sw	s0, 388(sp)                     # 4-byte Folded Spill
	add	s2, s2, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	flw	fs8, 0(s7)
	flw	fs9, 0(a6)
	flw	fs10, 0(s0)
	flw	fs11, 0(s2)
	add	a3, a3, a2
	sw	a3, 408(sp)                     # 4-byte Folded Spill
	add	s0, t0, t4
	sw	s0, 404(sp)                     # 4-byte Folded Spill
	add	a6, t0, s8
	sw	a6, 400(sp)                     # 4-byte Folded Spill
	add	t0, t0, a4
	sw	t0, 396(sp)                     # 4-byte Folded Spill
	mv	a1, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	flw	fs8, 0(a3)
	flw	fs9, 0(s0)
	flw	fs10, 0(a6)
	flw	fs11, 0(t0)
	add	a7, a7, a2
	sw	a7, 424(sp)                     # 4-byte Folded Spill
	add	a3, s10, t4
	sw	a3, 420(sp)                     # 4-byte Folded Spill
	add	a5, s10, s8
	sw	a5, 416(sp)                     # 4-byte Folded Spill
	add	s10, s10, a4
	sw	s10, 412(sp)                    # 4-byte Folded Spill
	mv	a1, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	flw	fs8, 0(a7)
	flw	fs9, 0(a3)
	flw	fs10, 0(a5)
	flw	fs11, 0(s10)
	lw	a1, 500(sp)                     # 4-byte Folded Reload
	or	a5, a1, s11
	or	s3, ra, s11
	lw	ra, 132(sp)                     # 4-byte Folded Reload
	add	a1, ra, s6
	add	a3, a1, a2
	sw	a3, 436(sp)                     # 4-byte Folded Spill
	mv	a1, t5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, ra, t4
	sw	a1, 432(sp)                     # 4-byte Folded Spill
	flw	fs9, 0(a1)
	add	a1, ra, s8
	sw	a1, 428(sp)                     # 4-byte Folded Spill
	flw	fs10, 0(a1)
	add	ra, ra, a4
	flw	fs11, 0(ra)
	lw	a1, 228(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t6
	or	a3, a1, s11
	lw	a7, 128(sp)                     # 4-byte Folded Reload
	add	a1, a7, s6
	add	s10, a1, a2
	mv	a1, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	flw	fs8, 0(s10)
	add	a1, a7, t4
	sw	a1, 448(sp)                     # 4-byte Folded Spill
	flw	fs9, 0(a1)
	add	a1, a7, s8
	sw	a1, 444(sp)                     # 4-byte Folded Spill
	flw	fs10, 0(a1)
	add	a7, a7, a4
	sw	a7, 440(sp)                     # 4-byte Folded Spill
	flw	fs11, 0(a7)
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t6
	or	a5, a1, s11
	lw	a7, 124(sp)                     # 4-byte Folded Reload
	add	a1, a7, s6
	lw	t0, 120(sp)                     # 4-byte Folded Reload
	add	s6, t0, s6
	add	a6, a1, a2
	sw	a6, 500(sp)                     # 4-byte Folded Spill
	mv	a1, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	flw	fs8, 0(a6)
	add	a1, a7, t4
	sw	a1, 488(sp)                     # 4-byte Folded Spill
	flw	fs9, 0(a1)
	add	a1, a7, s8
	sw	a1, 452(sp)                     # 4-byte Folded Spill
	flw	fs10, 0(a1)
	add	s3, a7, a4
	flw	fs11, 0(s3)
	sw	a2, 456(sp)                     # 4-byte Folded Spill
	add	s6, s6, a2
	add	s0, t0, t4
	add	a6, t0, s8
	add	a4, t0, a4
	mv	a1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	flw	fs8, 0(s6)
	flw	fs9, 0(s0)
	flw	fs10, 0(a6)
	flw	fs11, 0(a4)
	lw	a3, 492(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 6
	sw	s1, 460(sp)                     # 4-byte Folded Spill
	slli	t5, s1, 2
	lw	a1, 264(sp)                     # 4-byte Folded Reload
	add	a1, a1, a3
	add	a2, a1, t5
	mv	a1, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	fsw	ft0, 0(a2)
	fsw	ft2, 8(a2)
	fsw	ft4, 16(a2)
	fsw	ft6, 24(a2)
	fsw	ft1, 128(a2)
	fsw	ft3, 136(a2)
	fsw	ft5, 144(a2)
	fsw	ft7, 152(a2)
	flw	fs8, 0(s4)
	lw	s4, 496(sp)                     # 4-byte Folded Reload
	lw	a1, 384(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 380(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	flw	fs11, 0(t1)
	lw	a1, 252(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t6
	or	a1, a1, s11
	fmv.s	ft0, fa5
	fmv.s	ft1, fa5
	fmv.s	ft2, fa5
	fmv.s	ft3, fa5
	fmv.s	ft4, fa5
	fmv.s	ft5, fa5
	fmv.s	ft6, fa5
	fmv.s	ft7, fa5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	flw	fs8, 0(s7)
	lw	a1, 392(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	flw	fs11, 0(s2)
	lw	a1, 220(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t6
	or	a1, a1, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	a1, 408(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 404(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 400(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	lw	a1, 396(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a1)
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t6
	or	a1, a1, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	a1, 424(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 420(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 416(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	lw	a1, 412(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a1)
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t6
	or	a1, a1, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	a1, 436(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 432(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 428(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	flw	fs11, 0(ra)
	lw	a1, 208(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t6
	or	a1, a1, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	flw	fs8, 0(s10)
	lw	a1, 448(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 444(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a1)
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t6
	or	a1, a1, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	a1, 500(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 488(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 452(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	flw	fs11, 0(s3)
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t6
	or	a1, a1, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	flw	fs8, 0(s6)
	flw	fs9, 0(s0)
	flw	fs10, 0(a6)
	flw	fs11, 0(a4)
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t6
	or	a1, a1, s11
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	sw	a3, 448(sp)                     # 4-byte Folded Spill
	add	a2, a2, a3
	sw	t5, 452(sp)                     # 4-byte Folded Spill
	add	a2, a2, t5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	fsw	ft0, 0(a2)
	fsw	ft2, 8(a2)
	fsw	ft4, 16(a2)
	fsw	ft6, 24(a2)
	fsw	ft1, 128(a2)
	fsw	ft3, 136(a2)
	fsw	ft5, 144(a2)
	fsw	ft7, 152(a2)
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	slt	a2, a3, s4
	vx_split	a1, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_10:                               # %join_stub121
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	slt	a2, s4, a3
	vx_split_n	a1, a2
	fmv.s	ft2, fa4
	lui	s10, 260096
	lw	s11, 364(sp)                    # 4-byte Folded Reload
	lw	a7, 136(sp)                     # 4-byte Folded Reload
	lw	s8, 116(sp)                     # 4-byte Folded Reload
	beqz	a2, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft2, ft1, fa3
.LBB0_12:                               # %join_stub120
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	addi	a1, s4, 2
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft1, fa4
	bnez	a2, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft1, ft1, fa3
.LBB0_14:                               # %join_stub119
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft0, ft2
	vx_join	a1
	addi	a1, s4, 3
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_16:                               # %join_stub118
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a1
	addi	a1, s4, 4
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft1, fa4
	bnez	a2, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft1, ft1, fa3
.LBB0_18:                               # %join_stub117
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft0
	vx_join	a1
	addi	a1, s4, 5
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_20:                               # %join_stub116
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a1
	addi	a1, s4, 6
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft1, fa4
	bnez	a2, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft1, ft1, fa3
.LBB0_22:                               # %join_stub115
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft0
	vx_join	a1
	addi	a1, s4, 7
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_24:                               # %join_stub114
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a1
	addi	a1, s4, 8
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft1, fa4
	bnez	a2, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft1, ft1, fa3
.LBB0_26:                               # %join_stub113
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft0
	vx_join	a1
	addi	a1, s4, 9
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_28:                               # %join_stub112
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a1
	addi	a1, s4, 10
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft1, fa4
	bnez	a2, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft1, ft1, fa3
.LBB0_30:                               # %join_stub111
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft0
	vx_join	a1
	addi	a1, s4, 11
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_32:                               # %join_stub110
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a1
	addi	a1, s4, 12
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft1, fa4
	bnez	a2, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft1, ft1, fa3
.LBB0_34:                               # %join_stub109
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft0
	vx_join	a1
	addi	a1, s4, 13
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_36:                               # %join_stub108
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a1
	addi	a1, s4, 14
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft1, fa4
	bnez	a2, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft1, ft1, fa3
.LBB0_38:                               # %join_stub107
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft0, ft2, ft0
	vx_join	a1
	addi	a1, s4, 15
	slt	a2, a3, a1
	vx_split	a1, a2
	fmv.s	ft2, fa4
	bnez	a2, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	ft2, 0(a2)
	fmul.s	ft2, ft2, fa3
.LBB0_40:                               # %join_stub106
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft0, ft0, ft1
	vx_join	a1
	fmax.s	ft0, ft0, ft2
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
	sw	a1, 500(sp)                     # 4-byte Folded Spill
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
	sw	a1, 488(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	t5, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	t6, %pcrel_hi(.LCPI0_3)
	lw	a3, 472(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	a1, 480(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a1)
	flw	ft1, 0(a3)
.Lpcrel_hi4:
	auipc	a2, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	s0, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	s1, %pcrel_hi(.LCPI0_6)
	fmax.s	ft0, ft0, ft1
	fsw	ft0, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	flw	ft0, 0(a1)
	flw	ft1, 0(a3)
.Lpcrel_hi7:
	auipc	a4, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	a6, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	t1, %pcrel_hi(.LCPI0_9)
	fsub.s	ft0, ft0, ft1
	fle.s	a3, fa2, ft0
	fle.s	a5, ft0, fa5
	and	a3, a3, a5
	vx_split_n	t4, a3
.Lpcrel_hi10:
	auipc	s2, %pcrel_hi(.LCPI0_10)
	beqz	a3, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_6 Depth=1
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(t5)
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(t6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(a2)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(s0)
	fmadd.s	ft1, ft0, ft1, fa1
	fcvt.w.s	a3, ft1, rtz
	fcvt.s.w	ft1, a3
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(s1)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(a4)
	flw	ft3, %pcrel_lo(.Lpcrel_hi8)(a6)
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(s2)
	fmadd.s	ft1, ft0, ft1, ft4
	slli	a3, a3, 23
	add	a3, a3, s10
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	fmv.w.x	ft1, a3
	fmul.s	ft0, ft0, ft1
	j	.LBB0_57
.LBB0_42:                               #   in Loop: Header=BB0_6 Depth=1
	feq.s	a3, ft0, ft0
	xori	a5, a3, 1
	vx_split	a3, a5
	bnez	a5, .LBB0_56
# %bb.43:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 500(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi0)(a1)
	lui	a1, 522240
	fmv.w.x	ft1, a1
	flt.s	t0, ft2, ft0
	vx_split	a5, t0
	bnez	t0, .LBB0_55
# %bb.44:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 488(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	t0, ft0, ft1
	vx_split	s3, t0
	fmv.s	ft1, fa5
	bnez	t0, .LBB0_54
# %bb.45:                               #   in Loop: Header=BB0_6 Depth=1
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(t5)
	fmul.s	ft1, ft0, ft1
	fmv.w.x	ft2, zero
	fle.s	t0, ft2, ft1
	xor	t0, t0, zero
	snez	s4, t0
	vx_split	t0, s4
	fmv.s	ft2, fa0
	bnez	s4, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_6 Depth=1
	fmv.s	ft2, fa1
.LBB0_47:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	ft1, ft1, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(t6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(a2)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(s0)
	flw	ft5, %pcrel_lo(.Lpcrel_hi6)(s1)
	fcvt.w.s	s6, ft1, rtz
	fcvt.s.w	ft1, s6
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(a4)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi8)(a6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	ft4, ft0, ft5, ft4
	fmadd.s	ft2, ft0, ft4, ft2
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(s2)
	vx_join	t0
	slti	t0, s6, 128
	xori	t0, t0, 1
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	vx_split_n	s4, t0
	beqz	t0, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a1, 520192
	fmv.w.x	ft1, a1
	fmul.s	ft0, ft0, ft1
	fadd.s	ft1, ft0, ft0
	j	.LBB0_53
.LBB0_49:                               #   in Loop: Header=BB0_6 Depth=1
	slti	s7, s6, -126
	slli	s6, s6, 23
	vx_split_n	t0, s7
	beqz	s7, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a1, 309248
	add	s6, s6, a1
	fmv.w.x	ft1, s6
	fmul.s	ft0, ft0, ft1
	lui	a1, 210944
	fmv.w.x	ft1, a1
	fmul.s	ft1, ft0, ft1
	j	.LBB0_52
.LBB0_51:                               #   in Loop: Header=BB0_6 Depth=1
	add	s6, s6, s10
	fmv.w.x	ft1, s6
	fmul.s	ft1, ft0, ft1
.LBB0_52:                               # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
.LBB0_53:                               # %join_stub90
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s4
	lw	s4, 496(sp)                     # 4-byte Folded Reload
.LBB0_54:                               # %join_stub91
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s3
.LBB0_55:                               # %join_stub92
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	fmv.s	ft0, ft1
.LBB0_56:                               # %join_stub93
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a3
.LBB0_57:                               # %join_stub105
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t4
	lw	a1, 468(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	or	t4, s4, s11
	csrr	s3, tmask
	lw	s4, 192(sp)                     # 4-byte Folded Reload
	lw	s7, 276(sp)                     # 4-byte Folded Reload
	lw	s6, 464(sp)                     # 4-byte Folded Reload
	j	.LBB0_60
.LBB0_58:                               #   in Loop: Header=BB0_60 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(t5)
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(t6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(a2)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(s0)
	fmadd.s	ft1, ft0, ft1, fa1
	fcvt.w.s	a1, ft1, rtz
	fcvt.s.w	ft1, a1
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(s1)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(a4)
	flw	ft3, %pcrel_lo(.Lpcrel_hi8)(a6)
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(s2)
	fmadd.s	ft1, ft0, ft1, ft4
	slli	a1, a1, 23
	add	a1, a1, s10
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	fmv.w.x	ft1, a1
	fmul.s	ft0, ft0, ft1
.LBB0_59:                               # %join_stub103
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	ra
	fsw	ft0, 0(s6)
	addi	s6, s6, 64
	addi	s7, s7, 4
	addi	s4, s4, 1
	xor	a1, s6, a7
	seqz	a1, a1
	vx_pred_n	a1, s3
	bnez	a1, .LBB0_78
.LBB0_60:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a5, s4, t4
	vx_split	a3, a5
	fmv.s	ft0, fa4
	bnez	a5, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_60 Depth=2
	flw	ft0, -1152(s6)
	fmul.s	ft0, ft0, fa3
.LBB0_62:                               # %join_stub104
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	a3
	flw	ft1, 0(s7)
	fsub.s	ft0, ft0, ft1
	fle.s	a3, fa2, ft0
	fle.s	a5, ft0, fa5
	and	a3, a3, a5
	vx_split	ra, a3
	bnez	a3, .LBB0_58
# %bb.63:                               #   in Loop: Header=BB0_60 Depth=2
	feq.s	a3, ft0, ft0
	xori	a5, a3, 1
	vx_split	a3, a5
	bnez	a5, .LBB0_77
# %bb.64:                               #   in Loop: Header=BB0_60 Depth=2
	lw	a1, 500(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	t0, ft1, ft0
	vx_split	a5, t0
	lui	a1, 522240
	fmv.w.x	ft1, a1
	bnez	t0, .LBB0_76
# %bb.65:                               #   in Loop: Header=BB0_60 Depth=2
	lw	a1, 488(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	t0, ft0, ft1
	vx_split	s10, t0
	fmv.w.x	ft1, zero
	bnez	t0, .LBB0_75
# %bb.66:                               #   in Loop: Header=BB0_60 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(t5)
	fmv.w.x	ft3, zero
	fmul.s	ft2, ft0, ft1
	fle.s	t0, ft3, ft2
	lui	a1, 258048
	fmv.w.x	ft1, a1
	xor	t0, t0, zero
	snez	s11, t0
	vx_split	t0, s11
	fmv.s	ft3, ft1
	bnez	s11, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_60 Depth=2
	lui	a1, 782336
	fmv.w.x	ft3, a1
.LBB0_68:                               #   in Loop: Header=BB0_60 Depth=2
	fadd.s	ft2, ft2, ft3
	flw	ft3, %pcrel_lo(.Lpcrel_hi3)(t6)
	flw	ft4, %pcrel_lo(.Lpcrel_hi4)(a2)
	flw	ft5, %pcrel_lo(.Lpcrel_hi5)(s0)
	flw	ft6, %pcrel_lo(.Lpcrel_hi6)(s1)
	fcvt.w.s	s11, ft2, rtz
	fcvt.s.w	ft2, s11
	fmadd.s	ft0, ft2, ft3, ft0
	flw	ft3, %pcrel_lo(.Lpcrel_hi7)(a4)
	fmadd.s	ft0, ft2, ft4, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi8)(a6)
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	ft5, ft0, ft6, ft5
	fmadd.s	ft3, ft0, ft5, ft3
	fmadd.s	ft2, ft0, ft3, ft2
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft3, %pcrel_lo(.Lpcrel_hi10)(s2)
	vx_join	t0
	slti	t0, s11, 128
	xori	a1, t0, 1
	fmadd.s	ft2, ft0, ft2, ft3
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	vx_split_n	t0, a1
	beqz	a1, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_60 Depth=2
	lui	a1, 520192
	fmv.w.x	ft1, a1
	fmul.s	ft0, ft0, ft1
	fadd.s	ft1, ft0, ft0
	lw	s11, 364(sp)                    # 4-byte Folded Reload
	j	.LBB0_74
.LBB0_70:                               #   in Loop: Header=BB0_60 Depth=2
	slti	a1, s11, -126
	slli	s11, s11, 23
	vx_split_n	s5, a1
	sw	s5, 444(sp)                     # 4-byte Folded Spill
	beqz	a1, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_60 Depth=2
	lui	a1, 309248
	add	s11, s11, a1
	fmv.w.x	ft1, s11
	fmul.s	ft0, ft0, ft1
	lui	a1, 210944
	fmv.w.x	ft1, a1
	fmul.s	ft1, ft0, ft1
	lui	s5, 512
	j	.LBB0_73
.LBB0_72:                               #   in Loop: Header=BB0_60 Depth=2
	lui	a1, 260096
	add	s11, s11, a1
	fmv.w.x	ft1, s11
	fmul.s	ft1, ft0, ft1
	lui	s5, 512
.LBB0_73:                               # %join_stub94
                                        #   in Loop: Header=BB0_60 Depth=2
	lw	a1, 444(sp)                     # 4-byte Folded Reload
	vx_join	a1
	lw	s11, 364(sp)                    # 4-byte Folded Reload
.LBB0_74:                               # %join_stub95
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	t0
.LBB0_75:                               # %join_stub96
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	s10
	lui	s10, 260096
.LBB0_76:                               # %join_stub97
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	a5
	fmv.s	ft0, ft1
.LBB0_77:                               # %join_stub98
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	a3
	j	.LBB0_59
.LBB0_78:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	a1, 344(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a1)
	lw	a1, 340(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a1)
	lw	a1, 336(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a1)
	lw	a1, 332(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a1)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a1)
	lw	a1, 324(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a1)
	lw	a1, 320(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a1)
	lw	a1, 316(sp)                     # 4-byte Folded Reload
	flw	ft4, 0(a1)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	fadd.s	ft0, ft0, ft4
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a1)
	lw	a1, 308(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a1)
	lw	a1, 304(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a1)
	lw	a1, 300(sp)                     # 4-byte Folded Reload
	flw	ft4, 0(a1)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	fadd.s	ft0, ft0, ft4
	lw	a1, 296(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a1)
	lw	a1, 292(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a1)
	lw	a1, 288(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a1)
	lw	a1, 284(sp)                     # 4-byte Folded Reload
	flw	ft4, 0(a1)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	fadd.s	ft0, ft0, ft4
	lw	a1, 476(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	a1, 484(sp)                     # 4-byte Folded Reload
	lw	s6, 356(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	lw	a2, 496(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, s6, a2
	#NO_APP
	lw	t6, 376(sp)                     # 4-byte Folded Reload
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	lw	a3, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_80:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, t2
	#NO_APP
	csrr	a1, tmask
	lw	a2, 464(sp)                     # 4-byte Folded Reload
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	lw	s7, 188(sp)                     # 4-byte Folded Reload
	lw	s10, 184(sp)                    # 4-byte Folded Reload
	lui	s0, 817152
	li	s1, 126
	li	s2, 125
	li	s3, -1
	j	.LBB0_83
.LBB0_81:                               #   in Loop: Header=BB0_83 Depth=2
	slli	a6, t1, 18
	srli	a6, a6, 31
	add	t1, t1, s7
	add	a6, t1, a6
	srli	a6, a6, 13
	or	a4, a6, a4
.LBB0_82:                               # %join_stub102
                                        #   in Loop: Header=BB0_83 Depth=2
	vx_join	a5
	sh	a4, 0(a3)
	addi	a3, a3, 32
	addi	a2, a2, 64
	xor	a4, a3, s8
	seqz	a4, a4
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_90
.LBB0_83:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 0(a2)
	slli	a5, a4, 1
	srli	a4, a4, 31
	srli	t1, a5, 1
	slli	a4, a4, 15
	add	a5, t1, s0
	srli	a5, a5, 24
	sltiu	a6, a5, 15
	vx_split	a5, a6
	bnez	a6, .LBB0_81
# %bb.84:                               #   in Loop: Header=BB0_83 Depth=2
	sltu	t0, t1, s10
	vx_split	a6, t0
	bnez	t0, .LBB0_89
# %bb.85:                               #   in Loop: Header=BB0_83 Depth=2
	srli	t4, t1, 23
	sltiu	t5, t4, 113
	vx_split_n	t0, t5
	beqz	t5, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_83 Depth=2
	sub	t5, s1, t4
	slli	t1, t1, 9
	sub	t4, s2, t4
	srli	t1, t1, 9
	sll	t4, s3, t4
	lui	t6, 2048
	or	t1, t1, t6
	not	t4, t4
	add	t4, t1, t4
	srl	t1, t1, t5
	andi	t1, t1, 1
	add	t1, t4, t1
	srl	t1, t1, t5
	or	a4, t1, a4
	j	.LBB0_88
.LBB0_87:                               #   in Loop: Header=BB0_83 Depth=2
	lui	t4, 522240
	sltu	t4, t4, t1
	slli	t1, t1, 10
	srli	t1, t1, 23
	lw	t5, 372(sp)                     # 4-byte Folded Reload
	or	t1, t1, t5
	czero.eqz	t1, t1, t4
	lw	t5, 368(sp)                     # 4-byte Folded Reload
	czero.nez	t4, t5, t4
	or	a4, t4, a4
	or	a4, t1, a4
.LBB0_88:                               # %join_stub99
                                        #   in Loop: Header=BB0_83 Depth=2
	vx_join	t0
.LBB0_89:                               # %join_stub100
                                        #   in Loop: Header=BB0_83 Depth=2
	vx_join	a6
	j	.LBB0_82
.LBB0_90:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	lw	a6, 492(sp)                     # 4-byte Folded Reload
	add	a1, a6, a1
	slli	a4, a6, 5
	lw	t5, 272(sp)                     # 4-byte Folded Reload
	lw	t0, 456(sp)                     # 4-byte Folded Reload
	add	a2, t5, t0
	lw	s3, 268(sp)                     # 4-byte Folded Reload
	add	a3, s3, t0
	lw	a5, 260(sp)                     # 4-byte Folded Reload
	lw	t1, 448(sp)                     # 4-byte Folded Reload
	add	a5, a5, t1
	slli	a6, a6, 8
	or	t0, a4, t0
	add	a2, a2, a4
	slli	a1, a1, 2
	add	a4, a3, a4
	lw	a3, 460(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	lw	t1, 168(sp)                     # 4-byte Folded Reload
	add	t1, t1, a6
	lw	t4, 164(sp)                     # 4-byte Folded Reload
	add	t4, t4, a6
	lw	a5, 256(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	addi	t6, t0, 8
	addi	s0, t0, 64
	addi	s1, t0, 72
	slli	s2, a3, 2
	lw	a3, 452(sp)                     # 4-byte Folded Reload
	add	a6, t1, a3
	add	a3, t4, a3
	add	t1, t5, t6
	add	t4, t5, s0
	add	t5, t5, s1
	add	t6, s3, t6
	add	s0, s3, s0
	add	s1, s3, s1
	lw	a1, 360(sp)                     # 4-byte Folded Reload
	add	s2, s2, a1
	li	s3, -8
.LBB0_91:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	a1, a0, s2
	add	t0, a0, a6
	flw	fs8, 0(a2)
	flw	ft1, 0(a5)
	flw	ft7, 8(a5)
	flw	fs9, 0(t1)
	flw	fs10, 0(t4)
	flw	fs11, 0(t5)
	flw	ft0, 0(a1)
	flw	ft2, -528(t0)
	flw	ft3, -520(t0)
	flw	ft5, -512(t0)
	fmul.s	ft0, ft0, ft1
	fmul.s	ft2, ft1, ft2
	fmul.s	ft4, ft1, ft3
	fmul.s	ft6, ft1, ft5
	flw	ft1, -24(t0)
	flw	ft3, -16(t0)
	flw	ft5, -8(t0)
	flw	fa7, 0(t0)
	fmul.s	ft1, ft1, ft7
	fmul.s	ft3, ft7, ft3
	fmul.s	ft5, ft7, ft5
	fmul.s	ft7, ft7, fa7
	or	a1, s9, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	flw	fs8, 0(a4)
	flw	fs9, 0(t6)
	flw	fs10, 0(s0)
	flw	fs11, 0(s1)
	addi	a1, s9, 16
	add	s4, a0, a3
	or	a1, a1, s5
	addi	s3, s3, 8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	fsw	ft0, -512(s4)
	fsw	ft2, -504(s4)
	fsw	ft4, -496(s4)
	fsw	ft6, -488(s4)
	fsw	ft1, 0(s4)
	fsw	ft3, 8(s4)
	fsw	ft5, 16(s4)
	fsw	ft7, 24(s4)
	li	a1, 56
	addi	s2, s2, 32
	addi	a6, a6, 32
	addi	s9, s9, 256
	addi	a3, a3, 32
	bltu	s3, a1, .LBB0_91
# %bb.92:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	a2, 352(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a2)
	lw	a1, 468(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a1)
	lw	a1, 476(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a1)
	fmadd.s	ft0, ft1, ft0, ft2
	lw	a3, 280(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	a1, 472(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a1)
	lw	a1, 480(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	flw	ft0, 0(a3)
	fsw	ft0, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	t0, 496(sp)                     # 4-byte Folded Reload
	addi	t0, t0, 16
	lw	a1, 348(sp)                     # 4-byte Folded Reload
	slt	a1, t0, a1
	xori	a1, a1, 1
	lw	a2, 156(sp)                     # 4-byte Folded Reload
	vx_pred_n	a1, a2
	beqz	a1, .LBB0_6
# %bb.93:                               # %.loopexit.loopexit
	lw	t1, 24(sp)                      # 4-byte Folded Reload
	lw	t4, 20(sp)                      # 4-byte Folded Reload
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	lw	t6, 12(sp)                      # 4-byte Folded Reload
	lw	s1, 8(sp)                       # 4-byte Folded Reload
	lw	t0, 96(sp)                      # 4-byte Folded Reload
	j	.LBB0_95
.LBB0_94:
	slli	t0, a2, 6
.LBB0_95:                               # %.loopexit
	slli	a1, a3, 15
	add	a0, a0, s1
	add	a1, t4, a1
	csrr	a2, tmask
	j	.LBB0_97
.LBB0_96:                               # %join_stub101
                                        #   in Loop: Header=BB0_97 Depth=1
	vx_join	a3
	sltiu	a3, s11, 1008
	addi	s11, s11, 16
	addi	a0, a0, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_99
.LBB0_97:                               # =>This Inner Loop Header: Depth=1
	srli	a5, s11, 6
	andi	a3, s11, 63
	or	a6, a5, t1
	or	a4, a3, t0
	slti	a3, a6, 128
	slti	a7, a4, 64
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_96
# %bb.98:                               #   in Loop: Header=BB0_97 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 8
	add	a5, t6, a5
	flw	fa5, 0(a0)
	flw	fa4, 0(a5)
	add	a6, a1, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_96
.LBB0_99:
	lw	ra, 700(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 704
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
