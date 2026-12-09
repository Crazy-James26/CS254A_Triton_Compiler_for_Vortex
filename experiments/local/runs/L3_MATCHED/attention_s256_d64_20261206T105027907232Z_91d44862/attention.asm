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
	addi	sp, sp, -720
	sw	ra, 716(sp)                     # 4-byte Folded Spill
	sw	a0, 560(sp)
	lw	t2, 0(a0)
	lw	a2, 8(a0)
	lw	s10, 16(a0)
	lw	s9, 24(a0)
	sw	t2, 556(sp)
	sw	a2, 552(sp)
	sw	s10, 548(sp)
	sw	s9, 544(sp)
	#APP
	csrr	a3, 3286
	#NO_APP
	sw	a3, 540(sp)
	#APP
	csrr	a1, 3287
	#NO_APP
	sw	a1, 536(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	li	t6, 1023
	li	s3, 1
	slli	s11, a3, 4
	sw	a0, 532(sp)
	#APP
	csrr	ra, 3283
	#NO_APP
	slli	t1, a1, 8
	#APP
	csrr	a3, 3295
	#NO_APP
	csrr	a5, tmask
	srli	t3, ra, 6
	addi	a4, ra, 48
	addi	a6, ra, 32
	addi	t0, ra, 16
	sw	t3, 524(sp)                     # 4-byte Folded Spill
	add	t3, t3, t1
	srli	a7, a4, 6
	srli	a6, a6, 6
	srli	t4, t0, 6
	sw	t3, 360(sp)                     # 4-byte Folded Spill
	add	t0, t3, s11
	add	a4, a7, t1
	sw	a6, 516(sp)                     # 4-byte Folded Spill
	add	a6, a6, t1
	sw	t4, 520(sp)                     # 4-byte Folded Spill
	add	t4, t4, t1
	sw	a4, 356(sp)                     # 4-byte Folded Spill
	add	t1, a4, s11
	slli	t5, t0, 7
	add	t3, a6, s11
	sw	t4, 352(sp)                     # 4-byte Folded Spill
	add	t4, t4, s11
	slli	s0, t1, 7
	add	t5, t2, t5
	slli	s1, t3, 7
	slli	s2, t4, 7
	add	s0, s0, t2
	add	s1, s1, t2
	add	s2, s2, t2
	slli	t2, ra, 1
	sub	t6, t6, ra
	srli	t6, t6, 6
	add	t6, t0, t6
	addi	t6, t6, 1
	addi	s0, s0, 96
	addi	s1, s1, 64
	addi	s2, s2, 32
	slli	s3, s3, 11
	mv	s4, a3
	j	.LBB0_2
.LBB0_1:                                # %join_stub551
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s6
	sh	s7, 96(s5)
	addi	t0, t0, 1
	addi	s0, s0, 128
	addi	t1, t1, 1
	addi	t5, t5, 128
	addi	s1, s1, 128
	addi	t3, t3, 1
	addi	s4, s4, 128
	addi	s2, s2, 128
	addi	t4, t4, 1
	xor	s5, t0, t6
	seqz	s5, s5
	vx_pred_n	s5, a5
	bnez	s5, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	s6, 0
	slt	s7, t0, s3
	vx_split_n	s5, s7
	beqz	s7, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	s6, t5, t2
	lh	s6, 0(s6)
.LBB0_4:                                # %join_stub554
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s5
	li	s7, 0
	add	s5, s4, t2
	slt	s8, t4, s3
	sh	s6, 0(s5)
	vx_split_n	s6, s8
	beqz	s8, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	s7, s2, t2
	lh	s7, 0(s7)
.LBB0_6:                                # %join_stub553
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s6
	li	s6, 0
	sh	s7, 32(s5)
	slt	s8, t3, s3
	vx_split_n	s7, s8
	beqz	s8, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	s6, s1, t2
	lh	s6, 0(s6)
.LBB0_8:                                # %join_stub552
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s7
	li	s7, 0
	sh	s6, 64(s5)
	slt	s8, t1, s3
	vx_split_n	s6, s8
	beqz	s8, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	s7, s0, t2
	lh	s7, 0(s7)
	j	.LBB0_1
.LBB0_10:
	li	t0, 1
	#APP
	csrr	t4, 3280
	#NO_APP
	#APP
	csrr	t5, 3282
	#NO_APP
	addi	t1, a3, 2047
	slli	s8, ra, 2
	li	t3, 1023
	slli	t0, t0, 11
	addi	t1, t1, 1
	sw	t1, 260(sp)                     # 4-byte Folded Spill
	sub	t1, t3, ra
	add	a4, s8, t0
	srli	t1, t1, 4
	add	t0, a3, a4
	slli	t1, t1, 6
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	add	t1, a4, t1
	add	t1, t1, a3
	addi	t1, t1, 64
	csrr	t3, tmask
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	sw	zero, 0(t0)
	addi	t0, t0, 64
	xor	t6, t0, t1
	seqz	t6, t6
	vx_pred_n	t6, t3
	beqz	t6, .LBB0_11
# %bb.12:
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	add	t6, a3, s8
	li	t0, 3
	lui	a5, 1046528
	lui	t3, 2
	slli	t0, t0, 11
	addi	t1, t3, -1984
	add	t0, t6, t0
	add	t1, a3, t1
	sw	t0, 324(sp)                     # 4-byte Folded Spill
	sw	a5, 0(t0)
	add	a5, t1, s8
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	sw	a5, 256(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	addi	s0, s11, 16
	bgtz	s0, .LBB0_13
	j	.LBB0_162
.LBB0_13:
	sw	a4, 8(sp)                       # 4-byte Folded Spill
	sw	t1, 12(sp)                      # 4-byte Folded Spill
	sw	s9, 24(sp)                      # 4-byte Folded Spill
	sw	zero, 528(sp)                   # 4-byte Folded Spill
	slti	s1, s0, 256
	li	s2, 256
	lui	t1, 3
	slli	t0, ra, 7
	czero.nez	s2, s2, s1
	czero.eqz	s1, s0, s1
	add	s0, a3, t0
	addi	s3, t1, 260
	addi	s4, t1, 264
	addi	s5, t1, 268
	addi	s6, t1, 272
	addi	s7, t1, 276
	sw	s8, 512(sp)                     # 4-byte Folded Spill
	addi	s8, t1, 280
	addi	s9, t1, 284
	mv	a5, s10
	addi	s10, t1, 288
	sw	s11, 364(sp)                    # 4-byte Folded Spill
	addi	s11, t1, 292
	sw	a6, 348(sp)                     # 4-byte Folded Spill
	mv	a6, a1
	sw	ra, 264(sp)                     # 4-byte Folded Spill
	addi	ra, t1, 296
	mv	a1, a3
	addi	a3, t1, 300
	addi	a4, t1, 304
	or	s1, s1, s2
	sw	s1, 252(sp)                     # 4-byte Folded Spill
	addi	s1, t1, 308
	add	s3, s0, s3
	sw	s3, 248(sp)                     # 4-byte Folded Spill
	add	s4, s0, s4
	sw	s4, 244(sp)                     # 4-byte Folded Spill
	add	s5, s0, s5
	sw	s5, 240(sp)                     # 4-byte Folded Spill
	add	s6, s0, s6
	sw	s6, 236(sp)                     # 4-byte Folded Spill
	add	s7, s0, s7
	sw	s7, 232(sp)                     # 4-byte Folded Spill
	add	s8, s0, s8
	sw	s8, 228(sp)                     # 4-byte Folded Spill
	add	s9, s0, s9
	sw	s9, 224(sp)                     # 4-byte Folded Spill
	add	s10, s0, s10
	sw	s10, 220(sp)                    # 4-byte Folded Spill
	add	s11, s0, s11
	sw	s11, 216(sp)                    # 4-byte Folded Spill
	lw	s11, 364(sp)                    # 4-byte Folded Reload
	add	ra, s0, ra
	sw	ra, 212(sp)                     # 4-byte Folded Spill
	add	a3, s0, a3
	sw	a3, 208(sp)                     # 4-byte Folded Spill
	add	a4, s0, a4
	sw	a4, 204(sp)                     # 4-byte Folded Spill
	add	s1, s0, s1
	sw	s1, 200(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 312
	add	a3, s0, a3
	sw	a3, 196(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 316
	add	a3, s0, a3
	sw	a3, 192(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 320
	add	a3, s0, a3
	sw	a3, 188(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 324
	add	a3, s0, a3
	sw	a3, 184(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 328
	add	a3, s0, a3
	sw	a3, 180(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 332
	add	a3, s0, a3
	sw	a3, 176(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 336
	add	a3, s0, a3
	sw	a3, 172(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 340
	add	a3, s0, a3
	sw	a3, 168(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 344
	add	a3, s0, a3
	sw	a3, 164(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 348
	add	a3, s0, a3
	sw	a3, 160(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 352
	add	a3, s0, a3
	sw	a3, 156(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 356
	add	a3, s0, a3
	sw	a3, 152(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 360
	add	a3, s0, a3
	sw	a3, 148(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 364
	add	a3, s0, a3
	sw	a3, 144(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 368
	add	a3, s0, a3
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 372
	add	a3, s0, a3
	sw	a3, 136(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 376
	add	a3, s0, a3
	sw	a3, 132(sp)                     # 4-byte Folded Spill
	addi	a3, t1, 380
	add	a3, s0, a3
	sw	a3, 128(sp)                     # 4-byte Folded Spill
	lui	s0, 4
	addi	a3, s0, -1792
	add	a3, t6, a3
	sw	a3, 320(sp)                     # 4-byte Folded Spill
	addi	a3, s0, -448
	add	a3, t6, a3
	sw	a3, 124(sp)                     # 4-byte Folded Spill
	slli	a3, a7, 7
	lw	t6, 524(sp)                     # 4-byte Folded Reload
	slli	t6, t6, 7
	lw	s1, 516(sp)                     # 4-byte Folded Reload
	slli	s1, s1, 7
	lw	s2, 520(sp)                     # 4-byte Folded Reload
	slli	s2, s2, 7
	sw	a6, 20(sp)                      # 4-byte Folded Spill
	slli	a4, a6, 15
	slli	a6, a0, 7
	add	s3, a4, a6
	add	a6, a4, a3
	add	a7, a4, t6
	add	s4, a4, s1
	add	s5, a4, s2
	add	a6, a6, a2
	sw	a6, 508(sp)                     # 4-byte Folded Spill
	add	a7, a2, a7
	add	a6, s4, a2
	add	a2, s5, a2
	sw	a2, 504(sp)                     # 4-byte Folded Spill
	add	a2, s3, a3
	add	t6, s3, t6
	add	a3, s3, s1
	add	s2, s3, s2
	add	a2, a2, a5
	sw	a2, 524(sp)                     # 4-byte Folded Spill
	add	t6, a5, t6
	sw	t6, 344(sp)                     # 4-byte Folded Spill
	add	a3, a3, a5
	sw	a3, 520(sp)                     # 4-byte Folded Spill
	add	a5, s2, a5
	sw	a5, 516(sp)                     # 4-byte Folded Spill
	slli	s10, a0, 6
	addi	a0, t3, -1920
	addi	t3, t3, 128
	fmv.w.x	fa6, zero
	add	a3, a1, a0
	lw	a4, 264(sp)                     # 4-byte Folded Reload
	slli	a0, a4, 6
	andi	a0, a0, 768
	sw	a0, 384(sp)                     # 4-byte Folded Spill
	slli	a0, a4, 5
	andi	a0, a0, 384
	addi	t6, t1, -1920
	addi	s1, t1, 128
	addi	s2, t1, 192
	addi	t1, t1, 256
	addi	ra, s0, -704
	addi	s3, s0, -1728
	addi	s4, s0, -1712
	addi	s5, s0, -1696
	addi	s0, s0, -1680
	add	a2, a1, t3
	li	t3, 2047
	sub	t3, t3, a4
	li	s6, 511
	sub	s6, s6, a4
	li	s7, 127
	sub	s7, s7, a4
	li	s9, 1
	slli	s9, s9, 11
	lui	s8, 32769
	addi	s8, s8, -1
	sw	s8, 116(sp)                     # 4-byte Folded Spill
	lui	s8, 208896
	addi	s8, s8, 1
	sw	s8, 112(sp)                     # 4-byte Folded Spill
	lui	s8, 8
	addi	s8, s8, -512
	sw	s8, 272(sp)                     # 4-byte Folded Spill
	li	s8, 31
	slli	s8, s8, 10
	sw	s8, 268(sp)                     # 4-byte Folded Spill
	add	t6, a1, t6
	add	s8, a1, s1
	add	a5, a1, s2
	add	t1, a1, t1
	add	ra, a1, ra
	slli	s1, a0, 1
	slli	a0, a0, 2
	andi	s2, t0, 1536
	add	s2, s2, a1
	add	s1, a1, s1
	add	s4, s1, s4
	sw	s4, 104(sp)                     # 4-byte Folded Spill
	add	s5, s1, s5
	sw	s5, 316(sp)                     # 4-byte Folded Spill
	add	s0, s1, s0
	sw	s0, 312(sp)                     # 4-byte Folded Spill
	add	s1, s1, s3
	sw	s1, 308(sp)                     # 4-byte Folded Spill
	add	s3, t2, s3
	srli	s5, a4, 4
	slli	s0, s5, 7
	add	s0, s0, t2
	srli	t3, t3, 6
	slli	s1, s6, 1
	srli	s4, s7, 3
	add	s7, t6, a0
	add	a0, t6, t0
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	add	t0, t1, t0
	sw	t0, 88(sp)                      # 4-byte Folded Spill
	mv	t0, a7
	lw	a0, 512(sp)                     # 4-byte Folded Reload
	add	t1, t1, a0
	sw	t1, 304(sp)                     # 4-byte Folded Spill
	add	t6, t6, a0
	sw	t6, 84(sp)                      # 4-byte Folded Spill
	andi	s6, a0, 4
	sw	s8, 380(sp)                     # 4-byte Folded Spill
	add	s8, s8, a0
	sw	s8, 300(sp)                     # 4-byte Folded Spill
	sw	a5, 108(sp)                     # 4-byte Folded Spill
	add	a5, a5, a0
	sw	a5, 296(sp)                     # 4-byte Folded Spill
	lw	a0, 508(sp)                     # 4-byte Folded Reload
	addi	t6, a0, 96
	addi	a7, a6, 64
	lw	a6, 348(sp)                     # 4-byte Folded Reload
	lw	a0, 504(sp)                     # 4-byte Folded Reload
	addi	a5, a0, 32
	addi	a0, s2, 256
	sw	a0, 292(sp)                     # 4-byte Folded Spill
	andi	s1, s1, -32
	add	s1, s3, s1
	add	s3, a1, s3
	sw	s3, 80(sp)                      # 4-byte Folded Spill
	sw	a3, 340(sp)                     # 4-byte Folded Spill
	add	a3, a3, s0
	sw	a2, 120(sp)                     # 4-byte Folded Spill
	add	a2, a2, s0
	lw	s0, 360(sp)                     # 4-byte Folded Reload
	add	t3, s0, t3
	andi	a0, s4, -2
	sw	s10, 4(sp)                      # 4-byte Folded Spill
	mv	s2, a4
	or	t1, a4, s10
	addi	a4, t1, 16
	slti	a4, a4, 64
	sw	a4, 64(sp)                      # 4-byte Folded Spill
	addi	a4, t1, 32
	slti	a4, a4, 64
	sw	a4, 376(sp)                     # 4-byte Folded Spill
	sw	t1, 68(sp)                      # 4-byte Folded Spill
	addi	a4, t1, 48
	slti	a4, a4, 64
	sw	a4, 372(sp)                     # 4-byte Folded Spill
	lw	a4, 524(sp)                     # 4-byte Folded Reload
	addi	a4, a4, 96
	sw	a4, 336(sp)                     # 4-byte Folded Spill
	lw	a4, 520(sp)                     # 4-byte Folded Reload
	addi	a4, a4, 64
	sw	a4, 332(sp)                     # 4-byte Folded Spill
	lw	a4, 516(sp)                     # 4-byte Folded Reload
	addi	a4, a4, 32
	sw	a4, 328(sp)                     # 4-byte Folded Spill
	lw	s10, 528(sp)                    # 4-byte Folded Reload
	addi	t3, t3, 1
	sw	t3, 60(sp)                      # 4-byte Folded Spill
	slli	a4, s5, 1
	sw	a4, 368(sp)                     # 4-byte Folded Spill
	add	a0, a4, a0
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	add	s1, s1, a1
	addi	a0, a0, 2
	addi	a1, s1, 32
	sw	a1, 56(sp)                      # 4-byte Folded Spill
	andi	a1, s2, 12
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	or	a1, s2, s11
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	srli	t1, s2, 1
	csrr	a1, tmask
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	lui	s8, 260096
	sw	s7, 96(sp)                      # 4-byte Folded Spill
	addi	a1, s7, 64
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	sw	a3, 76(sp)                      # 4-byte Folded Spill
	addi	a1, a3, 1024
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	sw	a2, 72(sp)                      # 4-byte Folded Spill
	addi	a1, a2, 1024
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	lw	t3, 356(sp)                     # 4-byte Folded Reload
	lw	a2, 352(sp)                     # 4-byte Folded Reload
	sw	s5, 100(sp)                     # 4-byte Folded Spill
	sw	t2, 28(sp)                      # 4-byte Folded Spill
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_25 Depth 2
                                        #     Child Loop BB0_27 Depth 2
                                        #     Child Loop BB0_112 Depth 2
                                        #     Child Loop BB0_132 Depth 2
                                        #     Child Loop BB0_143 Depth 2
                                        #     Child Loop BB0_151 Depth 2
                                        #       Child Loop BB0_152 Depth 3
                                        #       Child Loop BB0_154 Depth 3
                                        #       Child Loop BB0_156 Depth 3
                                        #       Child Loop BB0_158 Depth 3
	lw	a3, 60(sp)                      # 4-byte Folded Reload
	add	a3, a3, s10
	csrr	a1, tmask
	sw	a2, 352(sp)                     # 4-byte Folded Spill
	sw	a5, 276(sp)                     # 4-byte Folded Spill
	mv	a4, a5
	lw	a5, 340(sp)                     # 4-byte Folded Reload
	sw	a6, 348(sp)                     # 4-byte Folded Spill
	sw	a7, 280(sp)                     # 4-byte Folded Spill
	sw	t0, 288(sp)                     # 4-byte Folded Spill
	sw	t3, 356(sp)                     # 4-byte Folded Spill
	sw	t6, 284(sp)                     # 4-byte Folded Spill
	sw	s0, 360(sp)                     # 4-byte Folded Spill
	j	.LBB0_16
.LBB0_15:                               # %join_stub547
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s2
	sh	s3, 96(s1)
	addi	s0, s0, 1
	addi	t6, t6, 128
	addi	t3, t3, 1
	addi	t0, t0, 128
	addi	a7, a7, 128
	addi	a6, a6, 1
	addi	a5, a5, 128
	addi	a4, a4, 128
	addi	a2, a2, 1
	xor	s1, s0, a3
	seqz	s1, s1
	vx_pred_n	s1, a1
	bnez	s1, .LBB0_24
.LBB0_16:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s2, 0
	slt	s3, s0, s9
	vx_split_n	s1, s3
	beqz	s3, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=2
	add	s2, t0, t2
	lh	s2, 0(s2)
.LBB0_18:                               # %join_stub550
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s1
	li	s3, 0
	add	s1, a5, t2
	slt	s5, a2, s9
	sh	s2, 0(s1)
	vx_split_n	s2, s5
	beqz	s5, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_16 Depth=2
	add	s3, a4, t2
	lh	s3, 0(s3)
.LBB0_20:                               # %join_stub549
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s2
	li	s2, 0
	sh	s3, 32(s1)
	slt	s5, a6, s9
	vx_split_n	s3, s5
	beqz	s5, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_16 Depth=2
	add	s2, a7, t2
	lh	s2, 0(s2)
.LBB0_22:                               # %join_stub548
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s3
	li	s3, 0
	sh	s2, 64(s1)
	slt	s5, t3, s9
	vx_split_n	s2, s5
	beqz	s5, .LBB0_15
# %bb.23:                               #   in Loop: Header=BB0_16 Depth=2
	add	s3, t6, t2
	lh	s3, 0(s3)
	j	.LBB0_15
.LBB0_24:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a3, 508(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	#APP
	csrr	a4, tid
	#NO_APP
	#APP
	csrr	t6, ng
	#NO_APP
	srli	a3, a4, 1
	slli	a1, a4, 1
	lw	a2, 340(sp)                     # 4-byte Folded Reload
	sub	a5, a2, t6
	andi	a2, a4, 1
	andi	a1, a1, 2
	sw	a1, 496(sp)                     # 4-byte Folded Spill
	sw	a3, 504(sp)                     # 4-byte Folded Spill
	slli	a1, a3, 7
	sw	a2, 500(sp)                     # 4-byte Folded Spill
	slli	a3, a2, 2
	or	a2, a1, a3
	lw	a6, 292(sp)                     # 4-byte Folded Reload
	add	a6, a6, a2
	li	a7, -8
	fmv.s	ft0, fa6
	fmv.s	ft1, fa6
	fmv.s	ft2, fa6
	fmv.s	ft3, fa6
	fmv.s	ft4, fa6
	fmv.s	ft5, fa6
	fmv.s	ft6, fa6
	fmv.s	ft7, fa6
	fmv.s	fs0, fa6
	fmv.s	fs1, fa6
	fmv.s	fa0, fa6
	fmv.s	fa1, fa6
	fmv.s	fa2, fa6
	fmv.s	fa3, fa6
	fmv.s	fa4, fa6
	fmv.s	fa5, fa6
	lui	t0, 2048
	li	t3, 56
.LBB0_25:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a6)
	flw	fs9, -248(a6)
	flw	fs10, 0(a6)
	flw	fs11, 8(a6)
	or	a1, a5, t0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	addi	a7, a7, 8
	addi	a5, a5, 16
	addi	a6, a6, 16
	bltu	a7, t3, .LBB0_25
# %bb.26:                               #   in Loop: Header=BB0_14 Depth=1
	slli	a1, a4, 4
	lw	a4, 120(sp)                     # 4-byte Folded Reload
	sub	a4, a4, t6
	lw	a5, 292(sp)                     # 4-byte Folded Reload
	add	a2, a5, a2
	andi	a1, a1, -32
	slli	a5, a1, 2
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	add	a1, a1, a5
	add	a1, a1, a3
	fsw	ft0, 0(a1)
	fsw	ft2, 8(a1)
	fsw	ft4, 16(a1)
	fsw	ft6, 24(a1)
	fsw	ft1, 256(a1)
	fsw	ft3, 264(a1)
	fsw	ft5, 272(a1)
	fsw	ft7, 280(a1)
	fsw	fs0, 32(a1)
	fsw	fa0, 40(a1)
	fsw	fa2, 48(a1)
	fsw	fa4, 56(a1)
	fsw	fs1, 288(a1)
	fsw	fa1, 296(a1)
	fsw	fa3, 304(a1)
	fsw	fa5, 312(a1)
	li	a6, -8
	fmv.s	ft0, fa6
	fmv.s	ft1, fa6
	fmv.s	ft2, fa6
	fmv.s	ft3, fa6
	fmv.s	ft4, fa6
	fmv.s	ft5, fa6
	fmv.s	ft6, fa6
	fmv.s	ft7, fa6
	fmv.s	fs0, fa6
	fmv.s	fs1, fa6
	fmv.s	fa0, fa6
	fmv.s	fa1, fa6
	fmv.s	fa2, fa6
	fmv.s	fa3, fa6
	fmv.s	fa4, fa6
	fmv.s	fa5, fa6
	lw	a7, 92(sp)                      # 4-byte Folded Reload
.LBB0_27:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a2)
	flw	fs9, -248(a2)
	flw	fs10, 0(a2)
	flw	fs11, 8(a2)
	or	a1, a4, t0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	addi	a6, a6, 8
	addi	a4, a4, 16
	addi	a2, a2, 16
	bltu	a6, t3, .LBB0_27
# %bb.28:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	add	a5, a1, a5
	add	a5, a5, a3
	fsw	ft0, 0(a5)
	fsw	ft2, 8(a5)
	fsw	ft4, 16(a5)
	fsw	ft6, 24(a5)
	fsw	ft1, 256(a5)
	fsw	ft3, 264(a5)
	fsw	ft5, 272(a5)
	fsw	ft7, 280(a5)
	fsw	fs0, 32(a5)
	fsw	fa0, 40(a5)
	fsw	fa2, 48(a5)
	fsw	fa4, 56(a5)
	fsw	fs1, 288(a5)
	fsw	fa1, 296(a5)
	fsw	fa3, 304(a5)
	fsw	fa5, 312(a5)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	slt	a2, a5, s10
	vx_split	a1, a2
	lui	a4, 1046528
	fmv.w.x	fa4, a4
	lui	a4, 253952
	fmv.w.x	fa5, a4
	bnez	a2, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 0(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_30:                               # %join_stub546
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a1
	slt	a2, s10, a5
	vx_split_n	a1, a2
	lui	a4, 1046528
	fmv.w.x	fa2, a4
	beqz	a2, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 4(a7)
	fmul.s	fa2, fa3, fa5
.LBB0_32:                               # %join_stub545
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a1
	addi	a1, s10, 2
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 8(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_34:                               # %join_stub544
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa4, fa2
	vx_join	a1
	addi	a1, s10, 3
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 12(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_36:                               # %join_stub543
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 4
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 16(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_38:                               # %join_stub542
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s10, 5
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 20(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_40:                               # %join_stub541
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 6
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 24(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_42:                               # %join_stub540
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s10, 7
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 28(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_44:                               # %join_stub539
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 8
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 32(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_46:                               # %join_stub538
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s10, 9
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 36(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_48:                               # %join_stub537
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 10
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 40(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_50:                               # %join_stub536
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s10, 11
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 44(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_52:                               # %join_stub535
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 12
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 48(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_54:                               # %join_stub534
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s10, 13
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 52(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_56:                               # %join_stub533
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 14
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 56(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_58:                               # %join_stub532
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s10, 15
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 60(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_60:                               # %join_stub531
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 16
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 64(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_62:                               # %join_stub530
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s10, 17
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 68(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_64:                               # %join_stub529
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 18
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 72(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_66:                               # %join_stub528
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s10, 19
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 76(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_68:                               # %join_stub527
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 20
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 80(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_70:                               # %join_stub526
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s10, 21
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 84(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_72:                               # %join_stub525
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 22
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 88(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_74:                               # %join_stub524
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s10, 23
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 92(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_76:                               # %join_stub523
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 24
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 96(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_78:                               # %join_stub522
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s10, 25
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 100(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_80:                               # %join_stub521
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 26
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 104(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_82:                               # %join_stub520
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s10, 27
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 108(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_84:                               # %join_stub519
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 28
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_86
# %bb.85:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 112(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_86:                               # %join_stub518
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s10, 29
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, a4
	bnez	a2, .LBB0_88
# %bb.87:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 116(a7)
	fmul.s	fa4, fa4, fa5
.LBB0_88:                               # %join_stub517
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s10, 30
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, a4
	bnez	a2, .LBB0_90
# %bb.89:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 120(a7)
	fmul.s	fa3, fa3, fa5
.LBB0_90:                               # %join_stub516
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa4, fa2, fa4
	vx_join	a1
	addi	a1, s10, 31
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa2, a4
	bnez	a2, .LBB0_92
# %bb.91:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa2, 124(a7)
	fmul.s	fa2, fa2, fa5
.LBB0_92:                               # %join_stub515
                                        #   in Loop: Header=BB0_14 Depth=1
	sw	t6, 512(sp)                     # 4-byte Folded Spill
	sw	a3, 516(sp)                     # 4-byte Folded Spill
	fmax.s	fa4, fa4, fa3
	vx_join	a1
	fmax.s	fa3, fa4, fa2
	lui	a1, 797408
	fmv.w.x	fa4, a1
	fmv.w.x	fa1, zero
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
	sw	a1, 524(sp)                     # 4-byte Folded Spill
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
	sw	a1, 520(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a4, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a5, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a6, %pcrel_hi(.LCPI0_4)
	lw	a2, 300(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a1, 324(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	flw	fa2, 0(a2)
.Lpcrel_hi5:
	auipc	a7, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	t0, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t3, %pcrel_hi(.LCPI0_7)
	fmax.s	fa3, fa3, fa2
	fsw	fa3, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	flw	fa3, 0(a1)
	flw	fa2, 0(a2)
.Lpcrel_hi8:
	auipc	t6, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	s0, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	s1, %pcrel_hi(.LCPI0_10)
	fsub.s	fa2, fa3, fa2
	fle.s	a1, fa4, fa2
	fle.s	a2, fa2, fa1
	and	a1, a1, a2
	vx_split_n	s2, a1
	fmv.w.x	fa3, s8
	sw	s10, 528(sp)                    # 4-byte Folded Spill
	beqz	a1, .LBB0_94
# %bb.93:                               #   in Loop: Header=BB0_14 Depth=1
	lui	a1, 782336
	fmv.w.x	fa1, a1
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a4)
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a5)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a6)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a7)
	fmadd.s	fa1, fa2, fa0, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(t0)
	fcvt.w.s	a1, fa1, rtz
	fcvt.s.w	fa1, a1
	fmadd.s	fa2, fa1, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t3)
	fmadd.s	fa2, fa1, ft1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(s0)
	fmadd.s	fa0, fa2, fa0, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(s1)
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, ft1
	fmadd.s	fa1, fa2, fa1, ft2
	lui	a2, 258048
	fmv.w.x	fa0, a2
	slli	a1, a1, 23
	add	a1, a1, s8
	fmadd.s	fa1, fa2, fa1, fa0
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	fmv.w.x	fa1, a1
	fmul.s	fa2, fa2, fa1
	j	.LBB0_109
.LBB0_94:                               #   in Loop: Header=BB0_14 Depth=1
	feq.s	a1, fa2, fa2
	xori	a1, a1, 1
	vx_split	s5, a1
	bnez	a1, .LBB0_108
# %bb.95:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 524(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi0)(a1)
	lui	a1, 522240
	fmv.w.x	fa0, a1
	flt.s	a1, ft0, fa2
	vx_split	a2, a1
	bnez	a1, .LBB0_107
# %bb.96:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 520(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a1, fa2, fa0
	vx_split	s7, a1
	bnez	a1, .LBB0_106
# %bb.97:                               #   in Loop: Header=BB0_14 Depth=1
	lui	a3, 260096
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a4)
	lui	a1, 258048
	fmv.w.x	fa1, a1
	fmul.s	fa0, fa2, fa0
	fmv.w.x	ft0, zero
	fle.s	a1, ft0, fa0
	xor	a1, a1, zero
	snez	s3, a1
	vx_split	a1, s3
	fmv.s	ft0, fa1
	bnez	s3, .LBB0_99
# %bb.98:                               #   in Loop: Header=BB0_14 Depth=1
	lui	s3, 782336
	fmv.w.x	ft0, s3
.LBB0_99:                               #   in Loop: Header=BB0_14 Depth=1
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a5)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a6)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a7)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(t0)
	fcvt.w.s	s3, fa0, rtz
	fcvt.s.w	fa0, s3
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t3)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(s0)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s1)
	vx_join	a1
	slti	a1, s3, 128
	xori	s8, a1, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	vx_split_n	a1, s8
	beqz	s8, .LBB0_101
# %bb.100:                              #   in Loop: Header=BB0_14 Depth=1
	lui	a3, 520192
	fmv.w.x	fa1, a3
	fmul.s	fa2, fa2, fa1
	fadd.s	fa1, fa2, fa2
	j	.LBB0_105
.LBB0_101:                              #   in Loop: Header=BB0_14 Depth=1
	slti	s10, s3, -126
	slli	s8, s3, 23
	vx_split_n	s3, s10
	beqz	s10, .LBB0_103
# %bb.102:                              #   in Loop: Header=BB0_14 Depth=1
	lui	a3, 309248
	add	s8, s8, a3
	fmv.w.x	fa1, s8
	fmul.s	fa2, fa2, fa1
	lui	a3, 210944
	fmv.w.x	fa1, a3
	fmul.s	fa1, fa2, fa1
	lw	s10, 528(sp)                    # 4-byte Folded Reload
	j	.LBB0_104
.LBB0_103:                              #   in Loop: Header=BB0_14 Depth=1
	add	s8, s8, a3
	fmv.w.x	fa1, s8
	fmul.s	fa1, fa2, fa1
	lw	s10, 528(sp)                    # 4-byte Folded Reload
.LBB0_104:                              # %join_stub
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s3
.LBB0_105:                              # %join_stub495
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a1
.LBB0_106:                              # %join_stub496
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s7
	fmv.s	fa0, fa1
.LBB0_107:                              # %join_stub497
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a2
	fmv.s	fa2, fa0
.LBB0_108:                              # %join_stub498
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s5
.LBB0_109:                              # %join_stub514
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s2
	lw	a1, 296(sp)                     # 4-byte Folded Reload
	fsw	fa2, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	csrr	s2, tmask
	lw	s5, 84(sp)                      # 4-byte Folded Reload
	lw	s7, 304(sp)                     # 4-byte Folded Reload
	lw	s8, 264(sp)                     # 4-byte Folded Reload
	j	.LBB0_112
.LBB0_110:                              #   in Loop: Header=BB0_112 Depth=2
	lui	a1, 782336
	fmv.w.x	fa1, a1
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a4)
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a5)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a6)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a7)
	fmadd.s	fa1, fa2, fa0, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(t0)
	fcvt.w.s	a1, fa1, rtz
	fcvt.s.w	fa1, a1
	fmadd.s	fa2, fa1, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t3)
	fmadd.s	fa2, fa1, ft1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(s0)
	fmadd.s	fa0, fa2, fa0, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(s1)
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, ft1
	fmadd.s	fa1, fa2, fa1, ft2
	lui	a2, 258048
	fmv.w.x	fa0, a2
	slli	a1, a1, 23
	lui	a2, 260096
	add	a1, a1, a2
	fmadd.s	fa1, fa2, fa1, fa0
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	fmv.w.x	fa1, a1
	fmul.s	fa2, fa2, fa1
.LBB0_111:                              # %join_stub512
                                        #   in Loop: Header=BB0_112 Depth=2
	vx_join	s10
	fsw	fa2, 0(s7)
	sltiu	a1, s8, 496
	addi	s8, s8, 16
	addi	s7, s7, 64
	addi	s5, s5, 64
	xori	a1, a1, 1
	vx_pred_n	a1, s2
	lw	s10, 528(sp)                    # 4-byte Folded Reload
	bnez	a1, .LBB0_130
.LBB0_112:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a2, s8, 31
	srli	a1, s8, 5
	or	a2, a2, s10
	or	s3, a1, s11
	slt	s3, s3, a2
	vx_split	a2, s3
	lui	s10, 1046528
	fmv.w.x	fa2, s10
	bnez	s3, .LBB0_114
# %bb.113:                              #   in Loop: Header=BB0_112 Depth=2
	flw	fa2, 0(s5)
	fmul.s	fa2, fa2, fa5
.LBB0_114:                              # %join_stub513
                                        #   in Loop: Header=BB0_112 Depth=2
	vx_join	a2
	slli	a1, a1, 2
	lw	a2, 380(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	flw	fa1, 0(a1)
	fsub.s	fa2, fa2, fa1
	fmv.w.x	fa1, zero
	fle.s	a1, fa4, fa2
	fle.s	a2, fa2, fa1
	and	a1, a1, a2
	vx_split	s10, a1
	bnez	a1, .LBB0_110
# %bb.115:                              #   in Loop: Header=BB0_112 Depth=2
	feq.s	a1, fa2, fa2
	xori	a1, a1, 1
	vx_split	s11, a1
	bnez	a1, .LBB0_129
# %bb.116:                              #   in Loop: Header=BB0_112 Depth=2
	lw	a1, 524(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a1, fa0, fa2
	vx_split	a2, a1
	lui	s3, 522240
	fmv.w.x	fa0, s3
	bnez	a1, .LBB0_128
# %bb.117:                              #   in Loop: Header=BB0_112 Depth=2
	lw	a1, 520(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	s3, fa2, fa0
	vx_split	a1, s3
	bnez	s3, .LBB0_127
# %bb.118:                              #   in Loop: Header=BB0_112 Depth=2
	sw	a1, 492(sp)                     # 4-byte Folded Spill
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a4)
	fmv.w.x	ft0, zero
	fmul.s	fa0, fa2, fa1
	fle.s	s3, ft0, fa0
	lui	a1, 258048
	fmv.w.x	fa1, a1
	xor	s3, s3, zero
	snez	s3, s3
	vx_split	a3, s3
	fmv.s	ft0, fa1
	bnez	s3, .LBB0_120
# %bb.119:                              #   in Loop: Header=BB0_112 Depth=2
	lui	a1, 782336
	fmv.w.x	ft0, a1
.LBB0_120:                              #   in Loop: Header=BB0_112 Depth=2
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a5)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a6)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a7)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(t0)
	fcvt.w.s	s3, fa0, rtz
	fcvt.s.w	fa0, s3
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t3)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(s0)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s1)
	vx_join	a3
	slti	a1, s3, 128
	xori	a1, a1, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	vx_split_n	a3, a1
	sw	a3, 488(sp)                     # 4-byte Folded Spill
	beqz	a1, .LBB0_122
# %bb.121:                              #   in Loop: Header=BB0_112 Depth=2
	lui	a1, 520192
	fmv.w.x	fa1, a1
	fmul.s	fa2, fa2, fa1
	fadd.s	fa1, fa2, fa2
	lw	a1, 492(sp)                     # 4-byte Folded Reload
	j	.LBB0_126
.LBB0_122:                              #   in Loop: Header=BB0_112 Depth=2
	slti	a1, s3, -126
	slli	s3, s3, 23
	vx_split_n	a3, a1
	beqz	a1, .LBB0_124
# %bb.123:                              #   in Loop: Header=BB0_112 Depth=2
	lui	a1, 309248
	add	s3, s3, a1
	fmv.w.x	fa1, s3
	fmul.s	fa2, fa2, fa1
	lui	a1, 210944
	fmv.w.x	fa1, a1
	fmul.s	fa1, fa2, fa1
	lw	a1, 492(sp)                     # 4-byte Folded Reload
	j	.LBB0_125
.LBB0_124:                              #   in Loop: Header=BB0_112 Depth=2
	lui	a1, 260096
	add	s3, s3, a1
	fmv.w.x	fa1, s3
	fmul.s	fa1, fa2, fa1
	lw	a1, 492(sp)                     # 4-byte Folded Reload
.LBB0_125:                              # %join_stub499
                                        #   in Loop: Header=BB0_112 Depth=2
	vx_join	a3
.LBB0_126:                              # %join_stub500
                                        #   in Loop: Header=BB0_112 Depth=2
	lw	s3, 488(sp)                     # 4-byte Folded Reload
	vx_join	s3
.LBB0_127:                              # %join_stub501
                                        #   in Loop: Header=BB0_112 Depth=2
	vx_join	a1
	fmv.s	fa0, fa1
.LBB0_128:                              # %join_stub502
                                        #   in Loop: Header=BB0_112 Depth=2
	vx_join	a2
	fmv.s	fa2, fa0
.LBB0_129:                              # %join_stub503
                                        #   in Loop: Header=BB0_112 Depth=2
	vx_join	s11
	lw	s11, 364(sp)                    # 4-byte Folded Reload
	j	.LBB0_111
.LBB0_130:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 248(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 244(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 232(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 228(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 220(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 208(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 320(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 352(sp)                     # 4-byte Folded Reload
	lw	a4, 328(sp)                     # 4-byte Folded Reload
	lw	a5, 340(sp)                     # 4-byte Folded Reload
	lw	a6, 348(sp)                     # 4-byte Folded Reload
	lw	a7, 332(sp)                     # 4-byte Folded Reload
	lw	t0, 344(sp)                     # 4-byte Folded Reload
	lw	t3, 356(sp)                     # 4-byte Folded Reload
	lw	t6, 336(sp)                     # 4-byte Folded Reload
	lw	s0, 360(sp)                     # 4-byte Folded Reload
	lw	s7, 116(sp)                     # 4-byte Folded Reload
	lw	s8, 112(sp)                     # 4-byte Folded Reload
	lw	s10, 68(sp)                     # 4-byte Folded Reload
	lw	s11, 64(sp)                     # 4-byte Folded Reload
	lw	a3, 508(sp)                     # 4-byte Folded Reload
	j	.LBB0_132
.LBB0_131:                              # %join_stub508
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	s2
	sh	s3, 96(s1)
	addi	s0, s0, 1
	addi	t6, t6, 128
	addi	t3, t3, 1
	addi	t0, t0, 128
	addi	a7, a7, 128
	addi	a6, a6, 1
	addi	a5, a5, 128
	addi	a4, a4, 128
	addi	a2, a2, 1
	xor	s1, s0, a3
	seqz	s1, s1
	vx_pred_n	s1, a1
	bnez	s1, .LBB0_140
.LBB0_132:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s2, 0
	slti	s1, s10, 64
	slt	s3, s0, s9
	and	s3, s1, s3
	vx_split_n	s1, s3
	beqz	s3, .LBB0_134
# %bb.133:                              #   in Loop: Header=BB0_132 Depth=2
	add	s2, t0, t2
	lh	s2, 0(s2)
.LBB0_134:                              # %join_stub511
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	s1
	li	s3, 0
	add	s1, a5, t2
	slt	s5, a2, s9
	sh	s2, 0(s1)
	and	s5, s11, s5
	vx_split_n	s2, s5
	beqz	s5, .LBB0_136
# %bb.135:                              #   in Loop: Header=BB0_132 Depth=2
	add	s3, a4, t2
	lh	s3, 0(s3)
.LBB0_136:                              # %join_stub510
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	s2
	li	s2, 0
	sh	s3, 32(s1)
	slt	s3, a6, s9
	lw	s5, 376(sp)                     # 4-byte Folded Reload
	and	s5, s5, s3
	vx_split_n	s3, s5
	beqz	s5, .LBB0_138
# %bb.137:                              #   in Loop: Header=BB0_132 Depth=2
	add	s2, a7, t2
	lh	s2, 0(s2)
.LBB0_138:                              # %join_stub509
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	s3
	li	s3, 0
	sh	s2, 64(s1)
	slt	s2, t3, s9
	lw	s5, 372(sp)                     # 4-byte Folded Reload
	and	s5, s5, s2
	vx_split_n	s2, s5
	beqz	s5, .LBB0_131
# %bb.139:                              #   in Loop: Header=BB0_132 Depth=2
	add	s3, t6, t2
	lh	s3, 0(s3)
	j	.LBB0_131
.LBB0_140:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 304(sp)                     # 4-byte Folded Reload
	lw	a4, 80(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lui	s1, 2048
	lui	s2, 817152
	li	s3, 126
	li	s4, 125
	li	s5, -1
	j	.LBB0_143
.LBB0_141:                              #   in Loop: Header=BB0_143 Depth=2
	slli	a3, t0, 18
	srli	a3, a3, 31
	add	t0, t0, s7
	add	a3, t0, a3
	srli	a3, a3, 13
	or	a5, a3, a5
.LBB0_142:                              # %join_stub507
                                        #   in Loop: Header=BB0_143 Depth=2
	vx_join	a6
	sh	a5, 0(a4)
	addi	a4, a4, 32
	addi	a2, a2, 64
	xor	a3, a4, s0
	seqz	a3, a3
	vx_pred_n	a3, a1
	bnez	a3, .LBB0_150
.LBB0_143:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a3, 0(a2)
	slli	a5, a3, 1
	srli	a3, a3, 31
	srli	t0, a5, 1
	slli	a5, a3, 15
	add	a3, t0, s2
	srli	a3, a3, 24
	sltiu	a3, a3, 15
	vx_split	a6, a3
	bnez	a3, .LBB0_141
# %bb.144:                              #   in Loop: Header=BB0_143 Depth=2
	sltu	a7, t0, s8
	vx_split	a3, a7
	bnez	a7, .LBB0_149
# %bb.145:                              #   in Loop: Header=BB0_143 Depth=2
	srli	t3, t0, 23
	sltiu	t6, t3, 113
	vx_split_n	a7, t6
	beqz	t6, .LBB0_147
# %bb.146:                              #   in Loop: Header=BB0_143 Depth=2
	sub	t6, s3, t3
	slli	t0, t0, 9
	sub	t3, s4, t3
	srli	t0, t0, 9
	sll	t3, s5, t3
	or	t0, t0, s1
	not	t3, t3
	add	t3, t0, t3
	srl	t0, t0, t6
	andi	t0, t0, 1
	add	t0, t3, t0
	srl	t0, t0, t6
	or	a5, t0, a5
	j	.LBB0_148
.LBB0_147:                              #   in Loop: Header=BB0_143 Depth=2
	lui	t3, 522240
	sltu	t3, t3, t0
	slli	t0, t0, 10
	srli	t0, t0, 23
	lw	t6, 272(sp)                     # 4-byte Folded Reload
	or	t0, t0, t6
	czero.eqz	t0, t0, t3
	lw	t6, 268(sp)                     # 4-byte Folded Reload
	czero.nez	t3, t6, t3
	or	a5, t3, a5
	or	a5, t0, a5
.LBB0_148:                              # %join_stub504
                                        #   in Loop: Header=BB0_143 Depth=2
	vx_join	a7
.LBB0_149:                              # %join_stub505
                                        #   in Loop: Header=BB0_143 Depth=2
	vx_join	a3
	j	.LBB0_142
.LBB0_150:                              #   in Loop: Header=BB0_14 Depth=1
	li	s1, 0
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a7, 52(sp)                      # 4-byte Folded Reload
	lw	a4, 504(sp)                     # 4-byte Folded Reload
	add	a7, a4, a7
	lw	s0, 496(sp)                     # 4-byte Folded Reload
	slli	s2, s0, 1
	slli	a2, a4, 6
	slli	a4, a4, 8
	lw	a3, 500(sp)                     # 4-byte Folded Reload
	addi	a1, a3, 2
	sw	a1, 496(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 4
	addi	a1, a3, 6
	sw	a1, 492(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 8
	sw	a1, 488(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 10
	addi	a1, a3, 12
	sw	a1, 484(sp)                     # 4-byte Folded Spill
	addi	t2, a3, 14
	lw	a1, 512(sp)                     # 4-byte Folded Reload
	sub	a1, ra, a1
	or	s0, a2, s2
	lw	t3, 260(sp)                     # 4-byte Folded Reload
	add	t0, t3, a4
	slli	s5, a7, 6
	slli	s7, a7, 2
	addi	a7, a7, 2
	lw	s8, 308(sp)                     # 4-byte Folded Reload
	add	s8, s8, s2
	sw	s8, 512(sp)                     # 4-byte Folded Spill
	lw	s4, 104(sp)                     # 4-byte Folded Reload
	add	s10, s4, s2
	lw	s11, 316(sp)                    # 4-byte Folded Reload
	add	s11, s11, s2
	lw	s3, 312(sp)                     # 4-byte Folded Reload
	add	s3, s3, s2
	lw	a4, 516(sp)                     # 4-byte Folded Reload
	add	a4, t0, a4
	sw	a4, 524(sp)                     # 4-byte Folded Spill
	or	a4, s5, a3
	sw	a4, 480(sp)                     # 4-byte Folded Spill
	lw	t6, 108(sp)                     # 4-byte Folded Reload
	add	s7, t6, s7
	sw	s7, 520(sp)                     # 4-byte Folded Spill
	slli	s7, a7, 6
	slli	a7, a7, 2
	sw	a7, 476(sp)                     # 4-byte Folded Spill
	lw	t0, 496(sp)                     # 4-byte Folded Reload
	or	a4, s5, t0
	sw	a4, 472(sp)                     # 4-byte Folded Spill
	mv	s2, a5
	or	a4, s5, a5
	sw	a4, 468(sp)                     # 4-byte Folded Spill
	lw	a4, 492(sp)                     # 4-byte Folded Reload
	or	a5, s5, a4
	sw	a5, 464(sp)                     # 4-byte Folded Spill
	lw	a5, 488(sp)                     # 4-byte Folded Reload
	or	a7, s5, a5
	sw	a7, 460(sp)                     # 4-byte Folded Spill
	or	a7, s5, a6
	sw	a7, 456(sp)                     # 4-byte Folded Spill
	lw	a7, 484(sp)                     # 4-byte Folded Reload
	or	s8, s5, a7
	sw	s8, 452(sp)                     # 4-byte Folded Spill
	or	s5, s5, t2
	sw	s5, 432(sp)                     # 4-byte Folded Spill
	lw	s8, 512(sp)                     # 4-byte Folded Reload
	add	s8, s8, a2
	sw	s8, 516(sp)                     # 4-byte Folded Spill
	add	s10, s10, a2
	sw	s10, 512(sp)                    # 4-byte Folded Spill
	add	s11, s11, a2
	sw	s11, 508(sp)                    # 4-byte Folded Spill
	add	a2, s3, a2
	sw	a2, 504(sp)                     # 4-byte Folded Spill
	addi	s3, s0, 8
	or	s8, s7, a3
	or	s10, s7, t0
	or	s11, s7, s2
	or	a2, s7, a4
	sw	a2, 448(sp)                     # 4-byte Folded Spill
	or	a2, s7, a5
	sw	a2, 444(sp)                     # 4-byte Folded Spill
	or	a2, s7, a6
	sw	a2, 440(sp)                     # 4-byte Folded Spill
	or	a2, s7, a7
	sw	a2, 436(sp)                     # 4-byte Folded Spill
	or	t2, s7, t2
	addi	s7, s0, 128
	addi	a3, s0, 136
	lw	s0, 480(sp)                     # 4-byte Folded Reload
	slli	s0, s0, 2
	lw	a4, 476(sp)                     # 4-byte Folded Reload
	add	a4, t6, a4
	sw	a4, 500(sp)                     # 4-byte Folded Spill
	lw	a4, 472(sp)                     # 4-byte Folded Reload
	slli	a4, a4, 2
	lw	a7, 468(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 2
	lw	t0, 464(sp)                     # 4-byte Folded Reload
	slli	t0, t0, 2
	lw	s2, 460(sp)                     # 4-byte Folded Reload
	slli	s2, s2, 2
	lw	s5, 456(sp)                     # 4-byte Folded Reload
	slli	s5, s5, 2
	lw	a2, 452(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 2
	sw	a2, 428(sp)                     # 4-byte Folded Spill
	lw	a2, 432(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 2
	sw	a2, 432(sp)                     # 4-byte Folded Spill
	lw	t6, 308(sp)                     # 4-byte Folded Reload
	add	a2, t6, s3
	sw	a2, 496(sp)                     # 4-byte Folded Spill
	add	a2, s4, s3
	sw	a2, 492(sp)                     # 4-byte Folded Spill
	lw	a5, 316(sp)                     # 4-byte Folded Reload
	add	a2, a5, s3
	sw	a2, 488(sp)                     # 4-byte Folded Spill
	lw	a6, 312(sp)                     # 4-byte Folded Reload
	add	s3, a6, s3
	sw	s3, 484(sp)                     # 4-byte Folded Spill
	add	a2, t6, s7
	sw	a2, 480(sp)                     # 4-byte Folded Spill
	add	a2, s4, s7
	sw	a2, 476(sp)                     # 4-byte Folded Spill
	add	a2, a5, s7
	sw	a2, 472(sp)                     # 4-byte Folded Spill
	add	s7, a6, s7
	sw	s7, 468(sp)                     # 4-byte Folded Spill
	add	s0, t3, s0
	sw	s0, 464(sp)                     # 4-byte Folded Spill
	slli	s0, s8, 2
	add	a4, t3, a4
	sw	a4, 460(sp)                     # 4-byte Folded Spill
	slli	s8, s10, 2
	add	a7, t3, a7
	sw	a7, 456(sp)                     # 4-byte Folded Spill
	slli	s10, s11, 2
	add	t0, t3, t0
	sw	t0, 452(sp)                     # 4-byte Folded Spill
	lw	s11, 448(sp)                    # 4-byte Folded Reload
	slli	s11, s11, 2
	add	s2, t3, s2
	sw	s2, 448(sp)                     # 4-byte Folded Spill
	lw	a7, 444(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 2
	add	s5, t3, s5
	sw	s5, 444(sp)                     # 4-byte Folded Spill
	lw	a4, 440(sp)                     # 4-byte Folded Reload
	slli	a4, a4, 2
	lw	a2, 428(sp)                     # 4-byte Folded Reload
	add	a2, t3, a2
	sw	a2, 440(sp)                     # 4-byte Folded Spill
	lw	a2, 436(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 2
	lw	t0, 432(sp)                     # 4-byte Folded Reload
	add	t0, t3, t0
	sw	t0, 436(sp)                     # 4-byte Folded Spill
	slli	t0, t2, 2
	add	s0, t3, s0
	sw	s0, 432(sp)                     # 4-byte Folded Spill
	add	s8, t3, s8
	sw	s8, 428(sp)                     # 4-byte Folded Spill
	add	s10, t3, s10
	sw	s10, 424(sp)                    # 4-byte Folded Spill
	add	s11, t3, s11
	sw	s11, 420(sp)                    # 4-byte Folded Spill
	add	a7, t3, a7
	sw	a7, 416(sp)                     # 4-byte Folded Spill
	add	a4, t3, a4
	sw	a4, 412(sp)                     # 4-byte Folded Spill
	add	a2, t3, a2
	sw	a2, 408(sp)                     # 4-byte Folded Spill
	add	t0, t3, t0
	sw	t0, 404(sp)                     # 4-byte Folded Spill
	add	t6, t6, a3
	sw	t6, 400(sp)                     # 4-byte Folded Spill
	add	s4, s4, a3
	sw	s4, 396(sp)                     # 4-byte Folded Spill
	add	a5, a5, a3
	sw	a5, 392(sp)                     # 4-byte Folded Spill
	add	a3, a6, a3
	sw	a3, 388(sp)                     # 4-byte Folded Spill
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	a5, 36(sp)                      # 4-byte Folded Reload
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	lw	s4, 100(sp)                     # 4-byte Folded Reload
	lw	t2, 28(sp)                      # 4-byte Folded Reload
.LBB0_151:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_152 Depth 3
                                        #       Child Loop BB0_154 Depth 3
                                        #       Child Loop BB0_156 Depth 3
                                        #       Child Loop BB0_158 Depth 3
	mv	s7, s1
	slli	a3, s1, 2
	lw	a4, 520(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a4)
	lw	a4, 500(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a4)
	lw	s1, 464(sp)                     # 4-byte Folded Reload
	add	s1, s1, a3
	lw	s3, 432(sp)                     # 4-byte Folded Reload
	add	s3, s3, a3
	lw	s10, 460(sp)                    # 4-byte Folded Reload
	add	s10, s10, a3
	lw	s5, 428(sp)                     # 4-byte Folded Reload
	add	s5, s5, a3
	lw	a7, 456(sp)                     # 4-byte Folded Reload
	add	a7, a7, a3
	lw	t3, 424(sp)                     # 4-byte Folded Reload
	add	t3, t3, a3
	lw	a4, 452(sp)                     # 4-byte Folded Reload
	add	a4, a4, a3
	lw	t0, 420(sp)                     # 4-byte Folded Reload
	add	t0, t0, a3
	lw	t6, 448(sp)                     # 4-byte Folded Reload
	add	t6, t6, a3
	lw	a6, 416(sp)                     # 4-byte Folded Reload
	add	a6, a6, a3
	lw	s11, 444(sp)                    # 4-byte Folded Reload
	add	s11, s11, a3
	lw	s8, 412(sp)                     # 4-byte Folded Reload
	add	s8, s8, a3
	flw	fa2, 0(s1)
	flw	fa1, 0(s3)
	flw	fa0, 0(s10)
	flw	ft3, 0(s5)
	lw	s1, 440(sp)                     # 4-byte Folded Reload
	add	s1, s1, a3
	flw	ft4, 0(a7)
	flw	ft5, 0(t3)
	flw	ft6, 0(a4)
	flw	ft7, 0(t0)
	lw	a4, 408(sp)                     # 4-byte Folded Reload
	add	a4, a4, a3
	flw	ft9, 0(t6)
	flw	ft10, 0(a6)
	flw	ft11, 0(s11)
	flw	fa3, 0(s8)
	lw	a6, 436(sp)                     # 4-byte Folded Reload
	add	a6, a6, a3
	lw	a7, 404(sp)                     # 4-byte Folded Reload
	add	a3, a7, a3
	flw	fs2, 0(s1)
	flw	fa7, 0(a4)
	flw	fs3, 0(a6)
	flw	ft8, 0(a3)
	csrr	a3, tmask
	mv	s1, a2
	mv	s3, s4
	lw	t0, 368(sp)                     # 4-byte Folded Reload
	mv	s10, t0
.LBB0_152:                              #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_151 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a4, 0(s1)
	andi	a6, s3, 3
	andi	a7, s10, 8
	addi	s10, s10, 2
	addi	s3, s3, 1
	addi	s1, s1, 128
	or	a7, a7, t1
	or	a6, a6, s6
	slli	a7, a7, 3
	or	a6, a7, a6
	xor	a7, s10, a0
	seqz	a7, a7
	slli	a6, a6, 1
	add	a6, ra, a6
	sh	a4, 0(a6)
	vx_pred_n	a7, a3
	beqz	a7, .LBB0_152
# %bb.153:                              #   in Loop: Header=BB0_151 Depth=2
	fmul.s	ft0, fa2, fa4
	fmul.s	ft1, fa1, fa5
	fmul.s	ft2, fa4, fa0
	fmul.s	ft3, fa5, ft3
	fmul.s	ft4, fa4, ft4
	fmul.s	ft5, fa5, ft5
	fmul.s	ft6, fa4, ft6
	fmul.s	ft7, fa5, ft7
	fmul.s	fs0, fa4, ft9
	fmul.s	fs1, fa5, ft10
	fmul.s	fa0, fa4, ft11
	fmul.s	fa2, fa4, fs2
	fmul.s	fa4, fa4, fs3
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a3, 516(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a3)
	lw	a3, 496(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a3)
	lw	a3, 480(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a3)
	lw	a3, 400(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a3)
	fmul.s	fa1, fa5, fa3
	fmul.s	fa3, fa5, fa7
	fmul.s	fa5, fa5, ft8
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	csrr	s1, tmask
	mv	s3, s4
	mv	a3, t0
	mv	s10, a5
.LBB0_154:                              #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_151 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a4, 0(s10)
	andi	a6, s3, 3
	andi	a7, a3, 8
	addi	s10, s10, 128
	addi	a3, a3, 2
	addi	s3, s3, 1
	or	a7, a7, t1
	or	a6, a6, s6
	slli	a7, a7, 3
	or	a6, a7, a6
	xor	a7, a3, a0
	seqz	a7, a7
	slli	a6, a6, 1
	add	a6, ra, a6
	sh	a4, 0(a6)
	vx_pred_n	a7, s1
	beqz	a7, .LBB0_154
# %bb.155:                              #   in Loop: Header=BB0_151 Depth=2
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a3, 512(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a3)
	lw	a3, 492(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a3)
	lw	a3, 476(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a3)
	lw	a3, 396(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a3)
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	csrr	s1, tmask
	mv	s3, s4
	mv	a3, t0
	mv	s10, s0
.LBB0_156:                              #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_151 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a4, 0(s10)
	andi	a6, s3, 3
	andi	a7, a3, 8
	addi	s10, s10, 128
	addi	a3, a3, 2
	addi	s3, s3, 1
	or	a7, a7, t1
	or	a6, a6, s6
	slli	a7, a7, 3
	or	a6, a7, a6
	xor	a7, a3, a0
	seqz	a7, a7
	slli	a6, a6, 1
	add	a6, ra, a6
	sh	a4, 0(a6)
	vx_pred_n	a7, s1
	beqz	a7, .LBB0_156
# %bb.157:                              #   in Loop: Header=BB0_151 Depth=2
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a3, 508(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a3)
	lw	a3, 488(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a3)
	lw	a3, 472(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a3)
	lw	a3, 392(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a3)
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	csrr	s1, tmask
	mv	s3, s4
	mv	a3, t0
	mv	s10, s2
.LBB0_158:                              #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_151 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a4, 0(s10)
	andi	a6, s3, 3
	andi	a7, a3, 8
	addi	s10, s10, 128
	addi	a3, a3, 2
	addi	s3, s3, 1
	or	a7, a7, t1
	or	a6, a6, s6
	slli	a7, a7, 3
	or	a6, a7, a6
	xor	a7, a3, a0
	seqz	a7, a7
	slli	a6, a6, 1
	add	a6, ra, a6
	sh	a4, 0(a6)
	vx_pred_n	a7, s1
	beqz	a7, .LBB0_158
# %bb.159:                              #   in Loop: Header=BB0_151 Depth=2
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a3, 504(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a3)
	lw	a3, 484(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a3)
	lw	a3, 468(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a3)
	lw	a3, 388(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a3)
	lw	a3, 384(sp)                     # 4-byte Folded Reload
	or	a3, s7, a3
	slli	a3, a3, 2
	lw	s1, 524(sp)                     # 4-byte Folded Reload
	add	s1, s1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	fsw	ft0, 0(s1)
	fsw	ft2, 8(s1)
	fsw	ft4, 16(s1)
	fsw	ft6, 24(s1)
	fsw	ft1, 512(s1)
	fsw	ft3, 520(s1)
	fsw	ft5, 528(s1)
	fsw	ft7, 536(s1)
	fsw	fs0, 32(s1)
	fsw	fa0, 40(s1)
	fsw	fa2, 48(s1)
	fsw	fa4, 56(s1)
	fsw	fs1, 544(s1)
	fsw	fa1, 552(s1)
	fsw	fa3, 560(s1)
	fsw	fa5, 568(s1)
	addi	s1, s7, 16
	addi	a2, a2, 32
	addi	a5, a5, 32
	addi	s0, s0, 32
	addi	s2, s2, 32
	li	a3, 48
	bltu	s7, a3, .LBB0_151
# %bb.160:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	s10, 528(sp)                    # 4-byte Folded Reload
	addi	s10, s10, 32
	lw	s0, 360(sp)                     # 4-byte Folded Reload
	addi	s0, s0, 32
	lw	a3, 256(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a3)
	lw	a1, 296(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 320(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	t6, 284(sp)                     # 4-byte Folded Reload
	lui	a4, 1
	add	t6, t6, a4
	lw	t3, 356(sp)                     # 4-byte Folded Reload
	addi	t3, t3, 32
	lw	t0, 288(sp)                     # 4-byte Folded Reload
	add	t0, t0, a4
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a1, 300(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a7, 280(sp)                     # 4-byte Folded Reload
	add	a7, a7, a4
	lw	a6, 348(sp)                     # 4-byte Folded Reload
	addi	a6, a6, 32
	lw	a5, 276(sp)                     # 4-byte Folded Reload
	add	a5, a5, a4
	lw	a1, 324(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	flw	fa5, 0(a2)
	lw	a2, 352(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 32
	lw	a1, 336(sp)                     # 4-byte Folded Reload
	add	a1, a1, a4
	sw	a1, 336(sp)                     # 4-byte Folded Spill
	lw	a1, 344(sp)                     # 4-byte Folded Reload
	add	a1, a1, a4
	sw	a1, 344(sp)                     # 4-byte Folded Spill
	fsw	fa5, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a1, 332(sp)                     # 4-byte Folded Reload
	add	a1, a1, a4
	sw	a1, 332(sp)                     # 4-byte Folded Spill
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	add	a1, a1, a4
	sw	a1, 328(sp)                     # 4-byte Folded Spill
	lw	a1, 252(sp)                     # 4-byte Folded Reload
	slt	a1, s10, a1
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	vx_pred	a1, a3
	lw	s11, 364(sp)                    # 4-byte Folded Reload
	lui	s8, 260096
	beqz	a1, .LBB0_161
	j	.LBB0_14
.LBB0_161:                              # %.loopexit.loopexit
	lw	s9, 24(sp)                      # 4-byte Folded Reload
	lw	ra, 264(sp)                     # 4-byte Folded Reload
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	lw	t1, 12(sp)                      # 4-byte Folded Reload
	lw	a4, 8(sp)                       # 4-byte Folded Reload
	lw	t0, 4(sp)                       # 4-byte Folded Reload
	j	.LBB0_163
.LBB0_162:
	slli	t0, a0, 6
.LBB0_163:                              # %.loopexit
	slli	a1, a1, 16
	add	a0, a3, a4
	add	a1, s9, a1
	csrr	a2, tmask
	j	.LBB0_165
.LBB0_164:                              # %join_stub506
                                        #   in Loop: Header=BB0_165 Depth=1
	vx_join	a3
	sltiu	a3, ra, 1008
	addi	ra, ra, 16
	addi	a0, a0, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_167
.LBB0_165:                              # =>This Inner Loop Header: Depth=1
	srli	a5, ra, 6
	andi	a3, ra, 63
	or	a6, a5, s11
	or	a4, a3, t0
	slti	a3, a6, 256
	slti	a7, a4, 64
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_164
# %bb.166:                              #   in Loop: Header=BB0_165 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 8
	add	a5, t1, a5
	flw	fa5, 0(a0)
	flw	fa4, 0(a5)
	add	a6, a1, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_164
.LBB0_167:
	lw	ra, 716(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 720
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
