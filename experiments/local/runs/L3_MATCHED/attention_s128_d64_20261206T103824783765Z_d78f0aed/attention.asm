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
	lw	t6, 0(a0)
	lw	a2, 8(a0)
	lw	s9, 16(a0)
	lw	s8, 24(a0)
	sw	t6, 556(sp)
	sw	a2, 552(sp)
	sw	s9, 548(sp)
	sw	s8, 544(sp)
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
	li	a4, 1023
	sw	a0, 532(sp)
	#APP
	csrr	s11, 3283
	#NO_APP
	slli	ra, a3, 4
	slli	t1, a1, 7
	#APP
	csrr	a3, 3295
	#NO_APP
	srli	s10, s11, 6
	slli	a6, s11, 1
	addi	a5, s11, 48
	addi	a7, s11, 32
	addi	t2, s11, 16
	sub	t3, a4, s11
	add	a4, s10, t1
	srli	t5, a5, 6
	srli	a5, a7, 6
	srli	t0, t2, 6
	srli	t4, t3, 6
	sw	a4, 372(sp)                     # 4-byte Folded Spill
	add	a7, a4, ra
	sw	t5, 520(sp)                     # 4-byte Folded Spill
	add	a4, t5, t1
	sw	a5, 528(sp)                     # 4-byte Folded Spill
	add	t2, a5, t1
	add	a5, t0, t1
	sw	a4, 368(sp)                     # 4-byte Folded Spill
	add	t1, a4, ra
	slli	t5, a7, 7
	sw	t2, 364(sp)                     # 4-byte Folded Spill
	add	t2, t2, ra
	add	t3, a5, ra
	add	s0, a7, t4
	slli	s1, t1, 7
	add	t4, t6, t5
	slli	s2, t2, 7
	slli	s3, t3, 7
	addi	t5, s0, 1
	add	s1, s1, t6
	add	s2, s2, t6
	add	s3, s3, t6
	addi	t6, s1, 96
	addi	s0, s2, 64
	addi	s1, s3, 32
	csrr	s2, tmask
	mv	s3, a3
	j	.LBB0_2
.LBB0_1:                                # %join_stub551
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s5
	sh	s6, 96(s4)
	addi	a7, a7, 1
	addi	t6, t6, 128
	addi	t1, t1, 1
	addi	t4, t4, 128
	addi	s0, s0, 128
	addi	t2, t2, 1
	addi	s3, s3, 128
	addi	s1, s1, 128
	addi	t3, t3, 1
	xor	s4, a7, t5
	seqz	s4, s4
	vx_pred_n	s4, s2
	bnez	s4, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	s5, 0
	slti	s6, a7, 1024
	vx_split_n	s4, s6
	beqz	s6, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	s5, t4, a6
	lh	s5, 0(s5)
.LBB0_4:                                # %join_stub554
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s4
	li	s6, 0
	add	s4, s3, a6
	slti	s7, t3, 1024
	sh	s5, 0(s4)
	vx_split_n	s5, s7
	beqz	s7, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	s6, s1, a6
	lh	s6, 0(s6)
.LBB0_6:                                # %join_stub553
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s5
	li	s5, 0
	sh	s6, 32(s4)
	slti	s7, t2, 1024
	vx_split_n	s6, s7
	beqz	s7, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	s5, s0, a6
	lh	s5, 0(s5)
.LBB0_8:                                # %join_stub552
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s6
	li	s6, 0
	sh	s5, 64(s4)
	slti	s7, t1, 1024
	vx_split_n	s5, s7
	beqz	s7, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	s6, t6, a6
	lh	s6, 0(s6)
	j	.LBB0_1
.LBB0_10:
	li	t1, 1
	#APP
	csrr	t4, 3280
	#NO_APP
	#APP
	csrr	t5, 3282
	#NO_APP
	addi	t2, a3, 2047
	slli	a7, s11, 2
	li	t3, 1023
	slli	t1, t1, 11
	addi	t2, t2, 1
	sw	t2, 276(sp)                     # 4-byte Folded Spill
	sub	t2, t3, s11
	add	a4, a7, t1
	srli	t2, t2, 4
	add	t1, a3, a4
	slli	t2, t2, 6
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	add	t2, a4, t2
	add	t2, t2, a3
	addi	t2, t2, 64
	csrr	t3, tmask
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	sw	zero, 0(t1)
	addi	t1, t1, 64
	xor	t6, t1, t2
	seqz	t6, t6
	vx_pred_n	t6, t3
	beqz	t6, .LBB0_11
# %bb.12:
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	add	t6, a3, a7
	li	t1, 3
	lui	s0, 1046528
	lui	t2, 2
	slli	t1, t1, 11
	addi	t2, t2, -1984
	add	t1, t6, t1
	add	t2, a3, t2
	sw	t1, 336(sp)                     # 4-byte Folded Spill
	sw	s0, 0(t1)
	add	t1, t2, a7
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	sw	t1, 272(sp)                     # 4-byte Folded Spill
	sw	zero, 0(t1)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	addi	s0, ra, 16
	bgtz	s0, .LBB0_13
	j	.LBB0_162
.LBB0_13:
	sw	a4, 12(sp)                      # 4-byte Folded Spill
	sw	t2, 16(sp)                      # 4-byte Folded Spill
	sw	s8, 28(sp)                      # 4-byte Folded Spill
	sw	zero, 524(sp)                   # 4-byte Folded Spill
	slti	s1, s0, 128
	li	s2, 128
	lui	t2, 3
	slli	a4, s11, 7
	sw	a4, 516(sp)                     # 4-byte Folded Spill
	czero.nez	s2, s2, s1
	czero.eqz	s1, s0, s1
	add	s0, a3, a4
	addi	s3, t2, 260
	addi	s4, t2, 264
	addi	s5, t2, 268
	addi	s6, t2, 272
	addi	s7, t2, 276
	addi	s8, t2, 280
	mv	t1, s9
	addi	s9, t2, 284
	mv	t3, t0
	mv	t0, s10
	addi	s10, t2, 288
	sw	a5, 360(sp)                     # 4-byte Folded Spill
	mv	a5, a1
	sw	s11, 280(sp)                    # 4-byte Folded Spill
	addi	s11, t2, 292
	sw	ra, 376(sp)                     # 4-byte Folded Spill
	addi	ra, t2, 296
	mv	a1, a3
	addi	a3, t2, 300
	addi	a4, t2, 304
	or	s1, s1, s2
	sw	s1, 268(sp)                     # 4-byte Folded Spill
	addi	s1, t2, 308
	add	s3, s0, s3
	sw	s3, 264(sp)                     # 4-byte Folded Spill
	add	s4, s0, s4
	sw	s4, 260(sp)                     # 4-byte Folded Spill
	add	s5, s0, s5
	sw	s5, 256(sp)                     # 4-byte Folded Spill
	add	s6, s0, s6
	sw	s6, 252(sp)                     # 4-byte Folded Spill
	add	s7, s0, s7
	sw	s7, 248(sp)                     # 4-byte Folded Spill
	add	s8, s0, s8
	sw	s8, 244(sp)                     # 4-byte Folded Spill
	add	s9, s0, s9
	sw	s9, 240(sp)                     # 4-byte Folded Spill
	add	s10, s0, s10
	sw	s10, 236(sp)                    # 4-byte Folded Spill
	add	s11, s0, s11
	sw	s11, 232(sp)                    # 4-byte Folded Spill
	add	ra, s0, ra
	sw	ra, 228(sp)                     # 4-byte Folded Spill
	lw	ra, 376(sp)                     # 4-byte Folded Reload
	add	a3, s0, a3
	sw	a3, 224(sp)                     # 4-byte Folded Spill
	add	a4, s0, a4
	sw	a4, 220(sp)                     # 4-byte Folded Spill
	add	s1, s0, s1
	sw	s1, 216(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 312
	add	a3, s0, a3
	sw	a3, 212(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 316
	add	a3, s0, a3
	sw	a3, 208(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 320
	add	a3, s0, a3
	sw	a3, 204(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 324
	add	a3, s0, a3
	sw	a3, 200(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 328
	add	a3, s0, a3
	sw	a3, 196(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 332
	add	a3, s0, a3
	sw	a3, 192(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 336
	add	a3, s0, a3
	sw	a3, 188(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 340
	add	a3, s0, a3
	sw	a3, 184(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 344
	add	a3, s0, a3
	sw	a3, 180(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 348
	add	a3, s0, a3
	sw	a3, 176(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 352
	add	a3, s0, a3
	sw	a3, 172(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 356
	add	a3, s0, a3
	sw	a3, 168(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 360
	add	a3, s0, a3
	sw	a3, 164(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 364
	add	a3, s0, a3
	sw	a3, 160(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 368
	add	a3, s0, a3
	sw	a3, 156(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 372
	add	a3, s0, a3
	sw	a3, 152(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 376
	add	a3, s0, a3
	sw	a3, 148(sp)                     # 4-byte Folded Spill
	addi	a3, t2, 380
	add	a3, s0, a3
	sw	a3, 144(sp)                     # 4-byte Folded Spill
	lui	s1, 4
	addi	a3, s1, -1792
	add	a3, t6, a3
	sw	a3, 332(sp)                     # 4-byte Folded Spill
	addi	a3, s1, -448
	add	a3, t6, a3
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	lw	a3, 520(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 7
	slli	a4, t0, 7
	lw	t6, 528(sp)                     # 4-byte Folded Reload
	slli	t6, t6, 7
	slli	s2, t3, 7
	sw	a5, 24(sp)                      # 4-byte Folded Spill
	slli	a5, a5, 14
	slli	t0, a0, 7
	add	s3, a5, t0
	add	t0, a5, a3
	add	s0, a5, a4
	add	s4, a5, t6
	add	s5, a5, s2
	add	t0, t0, a2
	sw	t0, 508(sp)                     # 4-byte Folded Spill
	add	s10, a2, s0
	add	s4, s4, a2
	sw	s4, 504(sp)                     # 4-byte Folded Spill
	add	a2, s5, a2
	sw	a2, 500(sp)                     # 4-byte Folded Spill
	add	a2, s3, a3
	add	a4, s3, a4
	add	a3, s3, t6
	add	s2, s3, s2
	add	a2, a2, t1
	sw	a2, 528(sp)                     # 4-byte Folded Spill
	add	a4, t1, a4
	sw	a4, 356(sp)                     # 4-byte Folded Spill
	add	a3, a3, t1
	sw	a3, 520(sp)                     # 4-byte Folded Spill
	add	t1, s2, t1
	sw	t1, 512(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 6
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	lui	a2, 2
	addi	a0, a2, -1920
	addi	a4, a2, 128
	fmv.w.x	fa6, zero
	add	s11, a1, a0
	lw	t0, 280(sp)                     # 4-byte Folded Reload
	slli	a0, t0, 6
	andi	a0, a0, 768
	sw	a0, 392(sp)                     # 4-byte Folded Spill
	slli	a0, t0, 5
	andi	a0, a0, 384
	addi	t3, t2, -1920
	addi	t6, t2, 128
	addi	s2, t2, 192
	addi	t2, t2, 256
	addi	s3, s1, -704
	addi	s4, s1, -1728
	addi	s5, s1, -1712
	addi	s6, s1, -1696
	addi	s1, s1, -1680
	add	a5, a1, a4
	li	a4, 2047
	sub	a4, a4, t0
	li	s7, 511
	sub	s7, s7, t0
	li	s8, 127
	sub	s0, s8, t0
	lui	s9, 32769
	addi	s9, s9, -1
	sw	s9, 132(sp)                     # 4-byte Folded Spill
	lui	s9, 208896
	addi	s9, s9, 1
	sw	s9, 128(sp)                     # 4-byte Folded Spill
	lui	s9, 8
	addi	s9, s9, -512
	sw	s9, 288(sp)                     # 4-byte Folded Spill
	li	s9, 31
	slli	s9, s9, 10
	sw	s9, 284(sp)                     # 4-byte Folded Spill
	lw	s9, 524(sp)                     # 4-byte Folded Reload
	add	t3, a1, t3
	add	a2, a1, t6
	add	t1, a1, s2
	add	t2, a1, t2
	add	t6, a1, s3
	slli	s2, a0, 1
	slli	s8, a0, 2
	lw	a0, 516(sp)                     # 4-byte Folded Reload
	andi	s3, a0, 1536
	add	s3, s3, a1
	add	s2, a1, s2
	mv	a3, a1
	add	s5, s2, s5
	sw	s5, 328(sp)                     # 4-byte Folded Spill
	add	s6, s2, s6
	sw	s6, 324(sp)                     # 4-byte Folded Spill
	add	s1, s2, s1
	sw	s1, 120(sp)                     # 4-byte Folded Spill
	add	s2, s2, s4
	sw	s2, 116(sp)                     # 4-byte Folded Spill
	add	s4, a6, s4
	srli	s6, t0, 4
	slli	s1, s6, 7
	add	s1, s1, a6
	srli	a4, a4, 6
	slli	s7, s7, 1
	srli	s5, s0, 3
	add	s8, t3, s8
	mv	a1, a0
	add	a0, t3, a0
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	add	a0, t2, a1
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	add	t2, t2, a7
	sw	t2, 320(sp)                     # 4-byte Folded Spill
	mv	t2, s10
	add	t3, t3, a7
	sw	t3, 100(sp)                     # 4-byte Folded Spill
	andi	s2, a7, 4
	sw	a2, 388(sp)                     # 4-byte Folded Spill
	add	a1, a2, a7
	sw	a1, 316(sp)                     # 4-byte Folded Spill
	sw	t1, 124(sp)                     # 4-byte Folded Spill
	add	a7, t1, a7
	sw	a7, 312(sp)                     # 4-byte Folded Spill
	lw	a0, 508(sp)                     # 4-byte Folded Reload
	addi	s0, a0, 96
	lw	a0, 504(sp)                     # 4-byte Folded Reload
	addi	t1, a0, 64
	lw	a0, 500(sp)                     # 4-byte Folded Reload
	addi	s10, a0, 32
	addi	a0, s3, 256
	sw	a0, 308(sp)                     # 4-byte Folded Spill
	andi	a0, s7, -32
	add	a0, s4, a0
	add	s4, a3, s4
	sw	s4, 96(sp)                      # 4-byte Folded Spill
	sw	s11, 352(sp)                    # 4-byte Folded Spill
	add	a2, s11, s1
	sw	a5, 136(sp)                     # 4-byte Folded Spill
	add	t3, a5, s1
	lw	s1, 372(sp)                     # 4-byte Folded Reload
	add	a4, s1, a4
	andi	a5, s5, -2
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	or	a1, t0, a1
	addi	a7, a1, 16
	slti	a7, a7, 64
	sw	a7, 80(sp)                      # 4-byte Folded Spill
	addi	a7, a1, 32
	slti	a7, a7, 64
	sw	a7, 76(sp)                      # 4-byte Folded Spill
	sw	a1, 84(sp)                      # 4-byte Folded Spill
	addi	a7, a1, 48
	slti	a1, a7, 64
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	lw	a1, 528(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 96
	sw	a1, 348(sp)                     # 4-byte Folded Spill
	lw	a1, 520(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 64
	sw	a1, 344(sp)                     # 4-byte Folded Spill
	lw	a1, 512(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 32
	sw	a1, 340(sp)                     # 4-byte Folded Spill
	addi	a4, a4, 1
	sw	a4, 68(sp)                      # 4-byte Folded Spill
	sw	s6, 384(sp)                     # 4-byte Folded Spill
	slli	s6, s6, 1
	sw	s6, 380(sp)                     # 4-byte Folded Spill
	add	a5, s6, a5
	sw	a3, 20(sp)                      # 4-byte Folded Spill
	add	a0, a0, a3
	addi	s11, a5, 2
	lw	a1, 360(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 32
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	andi	a0, t0, 12
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	or	a0, t0, ra
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	srli	t0, t0, 1
	csrr	a0, tmask
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	sw	s8, 112(sp)                     # 4-byte Folded Spill
	addi	a0, s8, 64
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 1024
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	sw	t3, 88(sp)                      # 4-byte Folded Spill
	addi	a0, t3, 1024
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	lw	t3, 368(sp)                     # 4-byte Folded Reload
	lw	a7, 364(sp)                     # 4-byte Folded Reload
	sw	a6, 36(sp)                      # 4-byte Folded Spill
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
	lw	s4, 68(sp)                      # 4-byte Folded Reload
	add	s4, s4, s9
	sw	s4, 528(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a1, 360(sp)                     # 4-byte Folded Spill
	sw	s10, 292(sp)                    # 4-byte Folded Spill
	mv	a2, s10
	lw	a5, 352(sp)                     # 4-byte Folded Reload
	sw	a7, 364(sp)                     # 4-byte Folded Spill
	sw	t1, 296(sp)                     # 4-byte Folded Spill
	sw	t2, 304(sp)                     # 4-byte Folded Spill
	sw	t3, 368(sp)                     # 4-byte Folded Spill
	sw	s0, 300(sp)                     # 4-byte Folded Spill
	sw	s1, 372(sp)                     # 4-byte Folded Spill
	lui	s10, 1046528
	lui	s6, 260096
	j	.LBB0_16
.LBB0_15:                               # %join_stub547
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a3
	sh	a4, 96(s3)
	addi	s1, s1, 1
	addi	s0, s0, 128
	addi	t3, t3, 1
	addi	t2, t2, 128
	addi	t1, t1, 128
	addi	a7, a7, 1
	addi	a5, a5, 128
	addi	a2, a2, 128
	addi	a1, a1, 1
	lw	a3, 528(sp)                     # 4-byte Folded Reload
	xor	a3, s1, a3
	seqz	a3, a3
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_24
.LBB0_16:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a3, 0
	slti	s3, s1, 1024
	vx_split_n	a4, s3
	beqz	s3, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=2
	add	a3, t2, a6
	lh	a3, 0(a3)
.LBB0_18:                               # %join_stub550
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a4
	li	a4, 0
	add	s3, a5, a6
	slti	s5, a1, 1024
	sh	a3, 0(s3)
	vx_split_n	a3, s5
	beqz	s5, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_16 Depth=2
	add	a4, a2, a6
	lh	a4, 0(a4)
.LBB0_20:                               # %join_stub549
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a3
	li	a3, 0
	sh	a4, 32(s3)
	slti	s5, a7, 1024
	vx_split_n	a4, s5
	beqz	s5, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_16 Depth=2
	add	a3, t1, a6
	lh	a3, 0(a3)
.LBB0_22:                               # %join_stub548
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, 64(s3)
	slti	s5, t3, 1024
	vx_split_n	a3, s5
	beqz	s5, .LBB0_15
# %bb.23:                               #   in Loop: Header=BB0_16 Depth=2
	add	a4, s0, a6
	lh	a4, 0(a4)
	j	.LBB0_15
.LBB0_24:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	#APP
	csrr	a2, tid
	#NO_APP
	#APP
	csrr	a3, ng
	#NO_APP
	srli	a4, a2, 1
	slli	a0, a2, 1
	lw	a1, 352(sp)                     # 4-byte Folded Reload
	sub	a5, a1, a3
	andi	a1, a2, 1
	andi	a0, a0, 2
	sw	a0, 496(sp)                     # 4-byte Folded Spill
	sw	a4, 504(sp)                     # 4-byte Folded Spill
	slli	a0, a4, 7
	sw	a1, 500(sp)                     # 4-byte Folded Spill
	slli	t3, a1, 2
	or	a0, a0, t3
	lw	a7, 308(sp)                     # 4-byte Folded Reload
	add	a7, a7, a0
	li	t1, -8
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
	lui	a4, 2048
	li	t2, 56
.LBB0_25:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a7)
	flw	fs9, -248(a7)
	flw	fs10, 0(a7)
	flw	fs11, 8(a7)
	or	a1, a5, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	addi	t1, t1, 8
	addi	a5, a5, 16
	addi	a7, a7, 16
	bltu	t1, t2, .LBB0_25
# %bb.26:                               #   in Loop: Header=BB0_14 Depth=1
	slli	a1, a2, 4
	lw	a2, 136(sp)                     # 4-byte Folded Reload
	sw	a3, 508(sp)                     # 4-byte Folded Spill
	sub	a2, a2, a3
	lw	a3, 308(sp)                     # 4-byte Folded Reload
	add	a0, a3, a0
	andi	a1, a1, -32
	slli	a5, a1, 2
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	add	a1, a1, a5
	add	a1, a1, t3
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
	lw	a3, 108(sp)                     # 4-byte Folded Reload
.LBB0_27:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a0)
	flw	fs9, -248(a0)
	flw	fs10, 0(a0)
	flw	fs11, 8(a0)
	or	a1, a2, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	addi	a7, a7, 8
	addi	a2, a2, 16
	addi	a0, a0, 16
	bltu	a7, t2, .LBB0_27
# %bb.28:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	add	a5, a0, a5
	add	a5, a5, t3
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
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	slt	a1, a2, s9
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	lui	a4, 253952
	fmv.w.x	fa5, a4
	bnez	a1, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 0(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_30:                               # %join_stub546
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	slt	a1, s9, a2
	vx_split_n	a0, a1
	fmv.w.x	fa2, s10
	beqz	a1, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 4(a3)
	fmul.s	fa2, fa3, fa5
.LBB0_32:                               # %join_stub545
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	addi	a0, s9, 2
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 8(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_34:                               # %join_stub544
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa4, fa2
	vx_join	a0
	addi	a0, s9, 3
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 12(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_36:                               # %join_stub543
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 4
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 16(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_38:                               # %join_stub542
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 5
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 20(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_40:                               # %join_stub541
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 6
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 24(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_42:                               # %join_stub540
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 7
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 28(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_44:                               # %join_stub539
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 8
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 32(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_46:                               # %join_stub538
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 9
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 36(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_48:                               # %join_stub537
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 10
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 40(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_50:                               # %join_stub536
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 11
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 44(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_52:                               # %join_stub535
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 12
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 48(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_54:                               # %join_stub534
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 13
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 52(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_56:                               # %join_stub533
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 14
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 56(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_58:                               # %join_stub532
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 15
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 60(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_60:                               # %join_stub531
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 16
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 64(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_62:                               # %join_stub530
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 17
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 68(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_64:                               # %join_stub529
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 18
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 72(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_66:                               # %join_stub528
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 19
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 76(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_68:                               # %join_stub527
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 20
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 80(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_70:                               # %join_stub526
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 21
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 84(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_72:                               # %join_stub525
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 22
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 88(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_74:                               # %join_stub524
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 23
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 92(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_76:                               # %join_stub523
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 24
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 96(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_78:                               # %join_stub522
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 25
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 100(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_80:                               # %join_stub521
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 26
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 104(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_82:                               # %join_stub520
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 27
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 108(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_84:                               # %join_stub519
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 28
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_86
# %bb.85:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 112(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_86:                               # %join_stub518
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 29
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s10
	bnez	a1, .LBB0_88
# %bb.87:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, 116(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_88:                               # %join_stub517
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 30
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s10
	bnez	a1, .LBB0_90
# %bb.89:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa3, 120(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_90:                               # %join_stub516
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa4, fa2, fa4
	vx_join	a0
	addi	a0, s9, 31
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa2, s10
	bnez	a1, .LBB0_92
# %bb.91:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa2, 124(a3)
	fmul.s	fa2, fa2, fa5
.LBB0_92:                               # %join_stub515
                                        #   in Loop: Header=BB0_14 Depth=1
	sw	t3, 512(sp)                     # 4-byte Folded Spill
	fmax.s	fa4, fa4, fa3
	vx_join	a0
	fmax.s	fa3, fa4, fa2
	lui	a0, 797408
	fmv.w.x	fa4, a0
	fmv.w.x	fa1, zero
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_0)
	sw	a0, 520(sp)                     # 4-byte Folded Spill
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 516(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a2, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a5, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a7, %pcrel_hi(.LCPI0_4)
	lw	a1, 316(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a0, 336(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	flw	fa2, 0(a1)
.Lpcrel_hi5:
	auipc	t1, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	t2, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t3, %pcrel_hi(.LCPI0_7)
	fmax.s	fa3, fa3, fa2
	fsw	fa3, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	flw	fa3, 0(a0)
	flw	fa2, 0(a1)
.Lpcrel_hi8:
	auipc	s0, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	s1, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	s3, %pcrel_hi(.LCPI0_10)
	fsub.s	fa2, fa3, fa2
	fle.s	a1, fa4, fa2
	fle.s	a3, fa2, fa1
	and	a1, a1, a3
	vx_split_n	s5, a1
	fmv.w.x	fa3, s6
	sw	s9, 524(sp)                     # 4-byte Folded Spill
	beqz	a1, .LBB0_94
# %bb.93:                               #   in Loop: Header=BB0_14 Depth=1
	lui	a0, 782336
	fmv.w.x	fa1, a0
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a5)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(t1)
	fmadd.s	fa1, fa2, fa0, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(t2)
	fcvt.w.s	a1, fa1, rtz
	fcvt.s.w	fa1, a1
	fmadd.s	fa2, fa1, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t3)
	fmadd.s	fa2, fa1, ft1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(s0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(s1)
	fmadd.s	fa0, fa2, fa0, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(s3)
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, ft1
	fmadd.s	fa1, fa2, fa1, ft2
	lui	a0, 258048
	fmv.w.x	fa0, a0
	slli	a1, a1, 23
	add	a1, a1, s6
	fmadd.s	fa1, fa2, fa1, fa0
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	fmv.w.x	fa1, a1
	fmul.s	fa2, fa2, fa1
	j	.LBB0_109
.LBB0_94:                               #   in Loop: Header=BB0_14 Depth=1
	feq.s	a1, fa2, fa2
	xori	a1, a1, 1
	vx_split	s6, a1
	bnez	a1, .LBB0_108
# %bb.95:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 520(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi0)(a0)
	lui	a0, 522240
	fmv.w.x	fa0, a0
	flt.s	a1, ft0, fa2
	vx_split	s7, a1
	bnez	a1, .LBB0_107
# %bb.96:                               #   in Loop: Header=BB0_14 Depth=1
	lui	s4, 260096
	lw	a0, 516(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a0)
	flt.s	a1, fa2, fa0
	vx_split	s8, a1
	bnez	a1, .LBB0_106
# %bb.97:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a2)
	lui	a0, 258048
	fmv.w.x	fa1, a0
	fmul.s	fa0, fa2, fa0
	fmv.w.x	ft0, zero
	fle.s	a1, ft0, fa0
	xor	a1, a1, zero
	snez	a3, a1
	vx_split	a1, a3
	fmv.s	ft0, fa1
	bnez	a3, .LBB0_99
# %bb.98:                               #   in Loop: Header=BB0_14 Depth=1
	lui	a0, 782336
	fmv.w.x	ft0, a0
.LBB0_99:                               #   in Loop: Header=BB0_14 Depth=1
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a5)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(t1)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(t2)
	fcvt.w.s	a3, fa0, rtz
	fcvt.s.w	fa0, a3
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t3)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(s1)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s3)
	vx_join	a1
	slti	a1, a3, 128
	xori	a4, a1, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	vx_split_n	a1, a4
	beqz	a4, .LBB0_101
# %bb.100:                              #   in Loop: Header=BB0_14 Depth=1
	lui	a0, 520192
	fmv.w.x	fa1, a0
	fmul.s	fa2, fa2, fa1
	fadd.s	fa1, fa2, fa2
	j	.LBB0_105
.LBB0_101:                              #   in Loop: Header=BB0_14 Depth=1
	slti	s9, a3, -126
	slli	a4, a3, 23
	vx_split_n	a3, s9
	beqz	s9, .LBB0_103
# %bb.102:                              #   in Loop: Header=BB0_14 Depth=1
	lui	a0, 309248
	add	a4, a4, a0
	fmv.w.x	fa1, a4
	fmul.s	fa2, fa2, fa1
	lui	a0, 210944
	fmv.w.x	fa1, a0
	fmul.s	fa1, fa2, fa1
	lw	s9, 524(sp)                     # 4-byte Folded Reload
	j	.LBB0_104
.LBB0_103:                              #   in Loop: Header=BB0_14 Depth=1
	add	a4, a4, s4
	fmv.w.x	fa1, a4
	fmul.s	fa1, fa2, fa1
	lw	s9, 524(sp)                     # 4-byte Folded Reload
.LBB0_104:                              # %join_stub
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a3
.LBB0_105:                              # %join_stub495
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a1
.LBB0_106:                              # %join_stub496
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s8
	fmv.s	fa0, fa1
.LBB0_107:                              # %join_stub497
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s7
	fmv.s	fa2, fa0
.LBB0_108:                              # %join_stub498
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s6
.LBB0_109:                              # %join_stub514
                                        #   in Loop: Header=BB0_14 Depth=1
	lui	s4, 260096
	vx_join	s5
	lw	a0, 312(sp)                     # 4-byte Folded Reload
	fsw	fa2, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	csrr	s5, tmask
	lw	s6, 100(sp)                     # 4-byte Folded Reload
	lw	s7, 320(sp)                     # 4-byte Folded Reload
	lw	s8, 280(sp)                     # 4-byte Folded Reload
	j	.LBB0_112
.LBB0_110:                              #   in Loop: Header=BB0_112 Depth=2
	lui	a0, 782336
	fmv.w.x	fa1, a0
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a5)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(t1)
	fmadd.s	fa1, fa2, fa0, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(t2)
	fcvt.w.s	a0, fa1, rtz
	fcvt.s.w	fa1, a0
	fmadd.s	fa2, fa1, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t3)
	fmadd.s	fa2, fa1, ft1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(s0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(s1)
	fmadd.s	fa0, fa2, fa0, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(s3)
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, ft1
	fmadd.s	fa1, fa2, fa1, ft2
	lui	a1, 258048
	fmv.w.x	fa0, a1
	slli	a0, a0, 23
	add	a0, a0, s4
	fmadd.s	fa1, fa2, fa1, fa0
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	fmv.w.x	fa1, a0
	fmul.s	fa2, fa2, fa1
.LBB0_111:                              # %join_stub512
                                        #   in Loop: Header=BB0_112 Depth=2
	vx_join	s9
	fsw	fa2, 0(s7)
	sltiu	a0, s8, 496
	addi	s8, s8, 16
	addi	s7, s7, 64
	addi	s6, s6, 64
	xori	a0, a0, 1
	vx_pred_n	a0, s5
	lw	s9, 524(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_130
.LBB0_112:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a3, s8, 31
	srli	a1, s8, 5
	or	a3, a3, s9
	or	a4, a1, ra
	slt	a4, a4, a3
	vx_split	a3, a4
	fmv.w.x	fa2, s10
	bnez	a4, .LBB0_114
# %bb.113:                              #   in Loop: Header=BB0_112 Depth=2
	flw	fa2, 0(s6)
	fmul.s	fa2, fa2, fa5
.LBB0_114:                              # %join_stub513
                                        #   in Loop: Header=BB0_112 Depth=2
	vx_join	a3
	slli	a1, a1, 2
	lw	a0, 388(sp)                     # 4-byte Folded Reload
	add	a1, a0, a1
	flw	fa1, 0(a1)
	fsub.s	fa2, fa2, fa1
	fmv.w.x	fa1, zero
	fle.s	a1, fa4, fa2
	fle.s	a3, fa2, fa1
	and	a1, a1, a3
	vx_split	s9, a1
	bnez	a1, .LBB0_110
# %bb.115:                              #   in Loop: Header=BB0_112 Depth=2
	feq.s	a1, fa2, fa2
	xori	a1, a1, 1
	vx_split	s10, a1
	bnez	a1, .LBB0_129
# %bb.116:                              #   in Loop: Header=BB0_112 Depth=2
	lw	a0, 520(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	a1, fa0, fa2
	vx_split	ra, a1
	lui	a0, 522240
	fmv.w.x	fa0, a0
	bnez	a1, .LBB0_128
# %bb.117:                              #   in Loop: Header=BB0_112 Depth=2
	lw	a0, 516(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a0)
	flt.s	a3, fa2, fa0
	vx_split	a1, a3
	bnez	a3, .LBB0_127
# %bb.118:                              #   in Loop: Header=BB0_112 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a2)
	fmv.w.x	ft0, zero
	fmul.s	fa0, fa2, fa1
	fle.s	a3, ft0, fa0
	lui	a0, 258048
	fmv.w.x	fa1, a0
	xor	a3, a3, zero
	snez	a4, a3
	vx_split	a3, a4
	fmv.s	ft0, fa1
	bnez	a4, .LBB0_120
# %bb.119:                              #   in Loop: Header=BB0_112 Depth=2
	lui	a0, 782336
	fmv.w.x	ft0, a0
.LBB0_120:                              #   in Loop: Header=BB0_112 Depth=2
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a5)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(t1)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(t2)
	fcvt.w.s	a4, fa0, rtz
	fcvt.s.w	fa0, a4
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t3)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(s1)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s3)
	vx_join	a3
	slti	a3, a4, 128
	xori	a0, a3, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	vx_split_n	a3, a0
	beqz	a0, .LBB0_122
# %bb.121:                              #   in Loop: Header=BB0_112 Depth=2
	lui	a0, 520192
	fmv.w.x	fa1, a0
	fmul.s	fa2, fa2, fa1
	fadd.s	fa1, fa2, fa2
	j	.LBB0_126
.LBB0_122:                              #   in Loop: Header=BB0_112 Depth=2
	slti	a0, a4, -126
	slli	a4, a4, 23
	sw	a4, 488(sp)                     # 4-byte Folded Spill
	vx_split_n	a4, a0
	sw	a4, 492(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_124
# %bb.123:                              #   in Loop: Header=BB0_112 Depth=2
	lui	a0, 309248
	lw	a4, 488(sp)                     # 4-byte Folded Reload
	add	a4, a4, a0
	fmv.w.x	fa1, a4
	fmul.s	fa2, fa2, fa1
	lui	a0, 210944
	fmv.w.x	fa1, a0
	fmul.s	fa1, fa2, fa1
	j	.LBB0_125
.LBB0_124:                              #   in Loop: Header=BB0_112 Depth=2
	lw	a4, 488(sp)                     # 4-byte Folded Reload
	add	a4, a4, s4
	fmv.w.x	fa1, a4
	fmul.s	fa1, fa2, fa1
.LBB0_125:                              # %join_stub499
                                        #   in Loop: Header=BB0_112 Depth=2
	lw	a0, 492(sp)                     # 4-byte Folded Reload
	vx_join	a0
.LBB0_126:                              # %join_stub500
                                        #   in Loop: Header=BB0_112 Depth=2
	vx_join	a3
.LBB0_127:                              # %join_stub501
                                        #   in Loop: Header=BB0_112 Depth=2
	vx_join	a1
	fmv.s	fa0, fa1
.LBB0_128:                              # %join_stub502
                                        #   in Loop: Header=BB0_112 Depth=2
	vx_join	ra
	fmv.s	fa2, fa0
	lw	ra, 376(sp)                     # 4-byte Folded Reload
.LBB0_129:                              # %join_stub503
                                        #   in Loop: Header=BB0_112 Depth=2
	vx_join	s10
	lui	s10, 1046528
	j	.LBB0_111
.LBB0_130:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a0, 104(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 264(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 256(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 208(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 144(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 332(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	csrr	a0, tmask
	lw	a1, 360(sp)                     # 4-byte Folded Reload
	lw	a2, 340(sp)                     # 4-byte Folded Reload
	lw	a5, 352(sp)                     # 4-byte Folded Reload
	lw	a7, 364(sp)                     # 4-byte Folded Reload
	lw	t1, 344(sp)                     # 4-byte Folded Reload
	lw	t2, 356(sp)                     # 4-byte Folded Reload
	lw	t3, 368(sp)                     # 4-byte Folded Reload
	lw	s0, 348(sp)                     # 4-byte Folded Reload
	lw	s1, 372(sp)                     # 4-byte Folded Reload
	lw	s6, 132(sp)                     # 4-byte Folded Reload
	lw	s7, 128(sp)                     # 4-byte Folded Reload
	lw	s8, 84(sp)                      # 4-byte Folded Reload
	lw	s9, 80(sp)                      # 4-byte Folded Reload
	lw	s10, 76(sp)                     # 4-byte Folded Reload
	lw	ra, 72(sp)                      # 4-byte Folded Reload
	li	s4, 126
	j	.LBB0_132
.LBB0_131:                              # %join_stub508
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	a3
	sh	a4, 96(s3)
	addi	s1, s1, 1
	addi	s0, s0, 128
	addi	t3, t3, 1
	addi	t2, t2, 128
	addi	t1, t1, 128
	addi	a7, a7, 1
	addi	a5, a5, 128
	addi	a2, a2, 128
	addi	a1, a1, 1
	lw	a3, 528(sp)                     # 4-byte Folded Reload
	xor	a3, s1, a3
	seqz	a3, a3
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_140
.LBB0_132:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a3, 0
	slti	a4, s8, 64
	slti	s3, s1, 1024
	and	s3, a4, s3
	vx_split_n	a4, s3
	beqz	s3, .LBB0_134
# %bb.133:                              #   in Loop: Header=BB0_132 Depth=2
	add	a3, t2, a6
	lh	a3, 0(a3)
.LBB0_134:                              # %join_stub511
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	a4
	li	a4, 0
	add	s3, a5, a6
	slti	s5, a1, 1024
	sh	a3, 0(s3)
	and	s5, s9, s5
	vx_split_n	a3, s5
	beqz	s5, .LBB0_136
# %bb.135:                              #   in Loop: Header=BB0_132 Depth=2
	add	a4, a2, a6
	lh	a4, 0(a4)
.LBB0_136:                              # %join_stub510
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	a3
	li	a3, 0
	sh	a4, 32(s3)
	slti	a4, a7, 1024
	and	s5, s10, a4
	vx_split_n	a4, s5
	beqz	s5, .LBB0_138
# %bb.137:                              #   in Loop: Header=BB0_132 Depth=2
	add	a3, t1, a6
	lh	a3, 0(a3)
.LBB0_138:                              # %join_stub509
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, 64(s3)
	slti	a3, t3, 1024
	and	s5, ra, a3
	vx_split_n	a3, s5
	beqz	s5, .LBB0_131
# %bb.139:                              #   in Loop: Header=BB0_132 Depth=2
	add	a4, s0, a6
	lh	a4, 0(a4)
	j	.LBB0_131
.LBB0_140:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	csrr	a0, tmask
	lw	a1, 320(sp)                     # 4-byte Folded Reload
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	lw	s0, 64(sp)                      # 4-byte Folded Reload
	lui	s1, 2048
	lui	s3, 817152
	li	s5, 125
	li	s8, -1
	j	.LBB0_143
.LBB0_141:                              #   in Loop: Header=BB0_143 Depth=2
	slli	a3, t1, 18
	srli	a3, a3, 31
	add	t1, t1, s6
	add	a3, t1, a3
	srli	a3, a3, 13
	or	a5, a3, a5
.LBB0_142:                              # %join_stub507
                                        #   in Loop: Header=BB0_143 Depth=2
	vx_join	a7
	sh	a5, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a3, a2, s0
	seqz	a3, a3
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_150
.LBB0_143:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a3, 0(a1)
	slli	a4, a3, 1
	srli	a3, a3, 31
	srli	t1, a4, 1
	slli	a5, a3, 15
	add	a3, t1, s3
	srli	a3, a3, 24
	sltiu	a3, a3, 15
	vx_split	a7, a3
	bnez	a3, .LBB0_141
# %bb.144:                              #   in Loop: Header=BB0_143 Depth=2
	sltu	a4, t1, s7
	vx_split	a3, a4
	bnez	a4, .LBB0_149
# %bb.145:                              #   in Loop: Header=BB0_143 Depth=2
	srli	t2, t1, 23
	sltiu	t3, t2, 113
	vx_split_n	a4, t3
	beqz	t3, .LBB0_147
# %bb.146:                              #   in Loop: Header=BB0_143 Depth=2
	sub	t3, s4, t2
	slli	t1, t1, 9
	sub	t2, s5, t2
	srli	t1, t1, 9
	sll	t2, s8, t2
	or	t1, t1, s1
	not	t2, t2
	add	t2, t1, t2
	srl	t1, t1, t3
	andi	t1, t1, 1
	add	t1, t2, t1
	srl	t1, t1, t3
	or	a5, t1, a5
	j	.LBB0_148
.LBB0_147:                              #   in Loop: Header=BB0_143 Depth=2
	lui	t2, 522240
	sltu	t2, t2, t1
	slli	t1, t1, 10
	srli	t1, t1, 23
	lw	t3, 288(sp)                     # 4-byte Folded Reload
	or	t1, t1, t3
	czero.eqz	t1, t1, t2
	lw	t3, 284(sp)                     # 4-byte Folded Reload
	czero.nez	t2, t3, t2
	or	a5, t2, a5
	or	a5, t1, a5
.LBB0_148:                              # %join_stub504
                                        #   in Loop: Header=BB0_143 Depth=2
	vx_join	a4
.LBB0_149:                              # %join_stub505
                                        #   in Loop: Header=BB0_143 Depth=2
	vx_join	a3
	j	.LBB0_142
.LBB0_150:                              #   in Loop: Header=BB0_14 Depth=1
	li	s8, 0
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	t1, 60(sp)                      # 4-byte Folded Reload
	lw	a4, 504(sp)                     # 4-byte Folded Reload
	add	t1, a4, t1
	lw	a0, 496(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 1
	slli	s0, a4, 6
	sw	s0, 484(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 8
	lw	a2, 500(sp)                     # 4-byte Folded Reload
	addi	s10, a2, 2
	addi	ra, a2, 4
	addi	a1, a2, 6
	sw	a1, 496(sp)                     # 4-byte Folded Spill
	addi	a1, a2, 8
	sw	a1, 492(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 10
	addi	a7, a2, 12
	addi	a1, a2, 14
	sw	a1, 488(sp)                     # 4-byte Folded Spill
	lw	a1, 508(sp)                     # 4-byte Folded Reload
	sub	a1, t6, a1
	or	s0, s0, a0
	lw	t3, 276(sp)                     # 4-byte Folded Reload
	add	a5, t3, a4
	slli	a4, t1, 6
	slli	s5, t1, 2
	addi	t1, t1, 2
	lw	s1, 116(sp)                     # 4-byte Folded Reload
	add	s6, s1, a0
	lw	s7, 328(sp)                     # 4-byte Folded Reload
	add	s7, s7, a0
	lw	s9, 324(sp)                     # 4-byte Folded Reload
	add	s9, s9, a0
	lw	s3, 120(sp)                     # 4-byte Folded Reload
	add	a0, s3, a0
	lw	s4, 512(sp)                     # 4-byte Folded Reload
	add	a5, a5, s4
	sw	a5, 528(sp)                     # 4-byte Folded Spill
	or	a3, a4, a2
	sw	a3, 480(sp)                     # 4-byte Folded Spill
	lw	t2, 124(sp)                     # 4-byte Folded Reload
	add	s5, t2, s5
	sw	s5, 520(sp)                     # 4-byte Folded Spill
	slli	s5, t1, 6
	slli	t1, t1, 2
	sw	t1, 476(sp)                     # 4-byte Folded Spill
	or	a3, a4, s10
	sw	a3, 472(sp)                     # 4-byte Folded Spill
	or	a3, a4, ra
	sw	a3, 468(sp)                     # 4-byte Folded Spill
	lw	a3, 496(sp)                     # 4-byte Folded Reload
	or	a5, a4, a3
	sw	a5, 464(sp)                     # 4-byte Folded Spill
	lw	a5, 492(sp)                     # 4-byte Folded Reload
	or	t1, a4, a5
	sw	t1, 460(sp)                     # 4-byte Folded Spill
	or	t1, a4, a6
	sw	t1, 456(sp)                     # 4-byte Folded Spill
	or	s4, a4, a7
	lw	t1, 488(sp)                     # 4-byte Folded Reload
	or	a4, a4, t1
	sw	a4, 452(sp)                     # 4-byte Folded Spill
	lw	a4, 484(sp)                     # 4-byte Folded Reload
	add	s6, s6, a4
	sw	s6, 516(sp)                     # 4-byte Folded Spill
	add	s7, s7, a4
	sw	s7, 512(sp)                     # 4-byte Folded Spill
	add	s9, s9, a4
	sw	s9, 508(sp)                     # 4-byte Folded Spill
	add	a0, a0, a4
	sw	a0, 504(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 8
	or	s6, s5, a2
	or	s7, s5, s10
	or	s9, s5, ra
	or	a2, s5, a3
	sw	a2, 448(sp)                     # 4-byte Folded Spill
	or	a2, s5, a5
	sw	a2, 444(sp)                     # 4-byte Folded Spill
	or	a2, s5, a6
	sw	a2, 440(sp)                     # 4-byte Folded Spill
	or	a2, s5, a7
	sw	a2, 436(sp)                     # 4-byte Folded Spill
	or	a2, s5, t1
	sw	a2, 432(sp)                     # 4-byte Folded Spill
	addi	s5, s0, 128
	addi	a3, s0, 136
	lw	a6, 480(sp)                     # 4-byte Folded Reload
	slli	a6, a6, 2
	lw	a5, 476(sp)                     # 4-byte Folded Reload
	add	a5, t2, a5
	sw	a5, 500(sp)                     # 4-byte Folded Spill
	lw	s10, 472(sp)                    # 4-byte Folded Reload
	slli	s10, s10, 2
	lw	ra, 468(sp)                     # 4-byte Folded Reload
	slli	ra, ra, 2
	lw	a5, 464(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 2
	lw	t1, 460(sp)                     # 4-byte Folded Reload
	slli	t1, t1, 2
	lw	a4, 456(sp)                     # 4-byte Folded Reload
	slli	a4, a4, 2
	slli	s4, s4, 2
	lw	a2, 452(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 2
	sw	a2, 428(sp)                     # 4-byte Folded Spill
	add	a2, s1, a0
	sw	a2, 496(sp)                     # 4-byte Folded Spill
	lw	s0, 328(sp)                     # 4-byte Folded Reload
	add	a2, s0, a0
	sw	a2, 492(sp)                     # 4-byte Folded Spill
	lw	a7, 324(sp)                     # 4-byte Folded Reload
	add	a2, a7, a0
	sw	a2, 488(sp)                     # 4-byte Folded Spill
	add	a0, s3, a0
	sw	a0, 484(sp)                     # 4-byte Folded Spill
	add	a0, s1, s5
	sw	a0, 480(sp)                     # 4-byte Folded Spill
	add	a0, s0, s5
	sw	a0, 476(sp)                     # 4-byte Folded Spill
	add	a0, a7, s5
	sw	a0, 472(sp)                     # 4-byte Folded Spill
	add	s5, s3, s5
	sw	s5, 468(sp)                     # 4-byte Folded Spill
	add	t2, t3, a6
	sw	t2, 464(sp)                     # 4-byte Folded Spill
	slli	a2, s6, 2
	add	s10, t3, s10
	sw	s10, 460(sp)                    # 4-byte Folded Spill
	slli	s6, s7, 2
	add	ra, t3, ra
	sw	ra, 456(sp)                     # 4-byte Folded Spill
	slli	s7, s9, 2
	add	a5, t3, a5
	sw	a5, 452(sp)                     # 4-byte Folded Spill
	lw	s9, 448(sp)                     # 4-byte Folded Reload
	slli	s9, s9, 2
	add	t1, t3, t1
	sw	t1, 448(sp)                     # 4-byte Folded Spill
	lw	t2, 444(sp)                     # 4-byte Folded Reload
	slli	t2, t2, 2
	add	a4, t3, a4
	sw	a4, 444(sp)                     # 4-byte Folded Spill
	lw	a5, 440(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 2
	add	s4, t3, s4
	sw	s4, 440(sp)                     # 4-byte Folded Spill
	lw	s5, 436(sp)                     # 4-byte Folded Reload
	slli	s5, s5, 2
	lw	a0, 428(sp)                     # 4-byte Folded Reload
	add	a0, t3, a0
	sw	a0, 436(sp)                     # 4-byte Folded Spill
	lw	s4, 432(sp)                     # 4-byte Folded Reload
	slli	s4, s4, 2
	add	a2, t3, a2
	sw	a2, 432(sp)                     # 4-byte Folded Spill
	add	s6, t3, s6
	sw	s6, 428(sp)                     # 4-byte Folded Spill
	add	s7, t3, s7
	sw	s7, 424(sp)                     # 4-byte Folded Spill
	add	s9, t3, s9
	sw	s9, 420(sp)                     # 4-byte Folded Spill
	add	t2, t3, t2
	sw	t2, 416(sp)                     # 4-byte Folded Spill
	add	a5, t3, a5
	sw	a5, 412(sp)                     # 4-byte Folded Spill
	add	s5, t3, s5
	sw	s5, 408(sp)                     # 4-byte Folded Spill
	add	t3, t3, s4
	sw	t3, 404(sp)                     # 4-byte Folded Spill
	add	s1, s1, a3
	sw	s1, 400(sp)                     # 4-byte Folded Spill
	add	s0, s0, a3
	sw	s0, 396(sp)                     # 4-byte Folded Spill
	add	t2, a7, a3
	add	t1, s3, a3
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s4, 88(sp)                      # 4-byte Folded Reload
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	lw	s10, 92(sp)                     # 4-byte Folded Reload
	lw	a6, 36(sp)                      # 4-byte Folded Reload
.LBB0_151:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_152 Depth 3
                                        #       Child Loop BB0_154 Depth 3
                                        #       Child Loop BB0_156 Depth 3
                                        #       Child Loop BB0_158 Depth 3
	mv	s9, s8
	slli	a3, s8, 2
	lw	a2, 520(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a2, 500(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a4, 464(sp)                     # 4-byte Folded Reload
	add	a4, a4, a3
	lw	a7, 432(sp)                     # 4-byte Folded Reload
	add	a7, a7, a3
	lw	s8, 460(sp)                     # 4-byte Folded Reload
	add	s8, s8, a3
	lw	s1, 428(sp)                     # 4-byte Folded Reload
	add	s1, s1, a3
	lw	s7, 456(sp)                     # 4-byte Folded Reload
	add	s7, s7, a3
	lw	t3, 424(sp)                     # 4-byte Folded Reload
	add	t3, t3, a3
	lw	s6, 452(sp)                     # 4-byte Folded Reload
	add	s6, s6, a3
	lw	a5, 420(sp)                     # 4-byte Folded Reload
	add	a5, a5, a3
	lw	s5, 448(sp)                     # 4-byte Folded Reload
	add	s5, s5, a3
	lw	a2, 416(sp)                     # 4-byte Folded Reload
	add	a2, a2, a3
	lw	ra, 444(sp)                     # 4-byte Folded Reload
	add	ra, ra, a3
	lw	s3, 412(sp)                     # 4-byte Folded Reload
	add	s3, s3, a3
	flw	fa2, 0(a4)
	flw	fa1, 0(a7)
	flw	fa0, 0(s8)
	flw	ft3, 0(s1)
	lw	a4, 440(sp)                     # 4-byte Folded Reload
	add	a4, a4, a3
	flw	ft4, 0(s7)
	flw	ft5, 0(t3)
	flw	ft6, 0(s6)
	flw	ft7, 0(a5)
	lw	a5, 408(sp)                     # 4-byte Folded Reload
	add	a5, a5, a3
	flw	ft9, 0(s5)
	flw	ft10, 0(a2)
	flw	ft11, 0(ra)
	flw	fa3, 0(s3)
	lw	a2, 436(sp)                     # 4-byte Folded Reload
	add	a2, a2, a3
	lw	a7, 404(sp)                     # 4-byte Folded Reload
	add	a3, a7, a3
	flw	fs2, 0(a4)
	flw	fa7, 0(a5)
	flw	fs3, 0(a2)
	flw	ft8, 0(a3)
	csrr	a3, tmask
	mv	a4, s10
	lw	s1, 384(sp)                     # 4-byte Folded Reload
	mv	a7, s1
	lw	s3, 380(sp)                     # 4-byte Folded Reload
	mv	s8, s3
.LBB0_152:                              #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_151 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a2, 0(a4)
	andi	a5, a7, 3
	andi	t3, s8, 8
	addi	s8, s8, 2
	addi	a7, a7, 1
	addi	a4, a4, 128
	or	t3, t3, t0
	or	a5, a5, s2
	slli	t3, t3, 3
	or	a5, t3, a5
	xor	t3, s8, s11
	seqz	t3, t3
	slli	a5, a5, 1
	add	a5, t6, a5
	sh	a2, 0(a5)
	vx_pred_n	t3, a3
	beqz	t3, .LBB0_152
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
	lw	a2, 516(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a2)
	lw	a2, 496(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a2)
	lw	a2, 480(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a2)
	lw	a2, 400(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a2)
	fmul.s	fa1, fa5, fa3
	fmul.s	fa3, fa5, fa7
	fmul.s	fa5, fa5, ft8
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	csrr	s8, tmask
	mv	a4, s1
	mv	a3, s3
	mv	a7, a0
.LBB0_154:                              #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_151 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a2, 0(a7)
	andi	a5, a4, 3
	andi	t3, a3, 8
	addi	a7, a7, 128
	addi	a3, a3, 2
	addi	a4, a4, 1
	or	t3, t3, t0
	or	a5, a5, s2
	slli	t3, t3, 3
	or	a5, t3, a5
	xor	t3, a3, s11
	seqz	t3, t3
	slli	a5, a5, 1
	add	a5, t6, a5
	sh	a2, 0(a5)
	vx_pred_n	t3, s8
	beqz	t3, .LBB0_154
# %bb.155:                              #   in Loop: Header=BB0_151 Depth=2
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a2, 512(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a2)
	lw	a2, 492(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a2)
	lw	a2, 476(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a2)
	lw	a2, 396(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a2)
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	csrr	s8, tmask
	mv	a4, s1
	mv	a3, s3
	mv	a7, s4
.LBB0_156:                              #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_151 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a2, 0(a7)
	andi	a5, a4, 3
	andi	t3, a3, 8
	addi	a7, a7, 128
	addi	a3, a3, 2
	addi	a4, a4, 1
	or	t3, t3, t0
	or	a5, a5, s2
	slli	t3, t3, 3
	or	a5, t3, a5
	xor	t3, a3, s11
	seqz	t3, t3
	slli	a5, a5, 1
	add	a5, t6, a5
	sh	a2, 0(a5)
	vx_pred_n	t3, s8
	beqz	t3, .LBB0_156
# %bb.157:                              #   in Loop: Header=BB0_151 Depth=2
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a2, 508(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a2)
	lw	a2, 488(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a2)
	lw	a2, 472(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a2)
	flw	fs11, 0(t2)
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	csrr	s8, tmask
	mv	a4, s1
	mv	a3, s3
	mv	a7, s0
.LBB0_158:                              #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_151 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a2, 0(a7)
	andi	a5, a4, 3
	andi	t3, a3, 8
	addi	a7, a7, 128
	addi	a3, a3, 2
	addi	a4, a4, 1
	or	t3, t3, t0
	or	a5, a5, s2
	slli	t3, t3, 3
	or	a5, t3, a5
	xor	t3, a3, s11
	seqz	t3, t3
	slli	a5, a5, 1
	add	a5, t6, a5
	sh	a2, 0(a5)
	vx_pred_n	t3, s8
	beqz	t3, .LBB0_158
# %bb.159:                              #   in Loop: Header=BB0_151 Depth=2
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a2, 504(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a2)
	lw	a2, 484(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a2)
	lw	a2, 468(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a2)
	flw	fs11, 0(t1)
	lw	a2, 392(sp)                     # 4-byte Folded Reload
	or	a2, s9, a2
	slli	a2, a2, 2
	lw	s8, 528(sp)                     # 4-byte Folded Reload
	add	s8, s8, a2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	fsw	ft0, 0(s8)
	fsw	ft2, 8(s8)
	fsw	ft4, 16(s8)
	fsw	ft6, 24(s8)
	fsw	ft1, 512(s8)
	fsw	ft3, 520(s8)
	fsw	ft5, 528(s8)
	fsw	ft7, 536(s8)
	fsw	fs0, 32(s8)
	fsw	fa0, 40(s8)
	fsw	fa2, 48(s8)
	fsw	fa4, 56(s8)
	fsw	fs1, 544(s8)
	fsw	fa1, 552(s8)
	fsw	fa3, 560(s8)
	fsw	fa5, 568(s8)
	addi	s8, s9, 16
	addi	s10, s10, 32
	addi	a0, a0, 32
	addi	s4, s4, 32
	addi	s0, s0, 32
	li	a2, 48
	bltu	s9, a2, .LBB0_151
# %bb.160:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	s9, 524(sp)                     # 4-byte Folded Reload
	addi	s9, s9, 32
	lw	s1, 372(sp)                     # 4-byte Folded Reload
	addi	s1, s1, 32
	lw	a2, 272(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a0, 312(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 332(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	s0, 300(sp)                     # 4-byte Folded Reload
	lui	a3, 1
	add	s0, s0, a3
	lw	t3, 368(sp)                     # 4-byte Folded Reload
	addi	t3, t3, 32
	lw	t2, 304(sp)                     # 4-byte Folded Reload
	add	t2, t2, a3
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a0, 316(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	t1, 296(sp)                     # 4-byte Folded Reload
	add	t1, t1, a3
	lw	a7, 364(sp)                     # 4-byte Folded Reload
	addi	a7, a7, 32
	lw	s10, 292(sp)                    # 4-byte Folded Reload
	add	s10, s10, a3
	lw	a0, 336(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	flw	fa5, 0(a1)
	lw	a1, 360(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 32
	lw	a0, 348(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	sw	a0, 348(sp)                     # 4-byte Folded Spill
	lw	a0, 356(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	sw	a0, 356(sp)                     # 4-byte Folded Spill
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	lw	a0, 344(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	sw	a0, 344(sp)                     # 4-byte Folded Spill
	lw	a0, 340(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	sw	a0, 340(sp)                     # 4-byte Folded Spill
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	slt	a0, s9, a0
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	vx_pred	a0, a2
	lw	ra, 376(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_161
	j	.LBB0_14
.LBB0_161:                              # %.loopexit.loopexit
	lw	s8, 28(sp)                      # 4-byte Folded Reload
	lw	s11, 280(sp)                    # 4-byte Folded Reload
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	lw	a3, 20(sp)                      # 4-byte Folded Reload
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	lw	a4, 12(sp)                      # 4-byte Folded Reload
	lw	t0, 32(sp)                      # 4-byte Folded Reload
	j	.LBB0_163
.LBB0_162:
	slli	t0, a0, 6
.LBB0_163:                              # %.loopexit
	slli	a1, a1, 15
	add	a0, a3, a4
	add	a1, s8, a1
	csrr	a2, tmask
	j	.LBB0_165
.LBB0_164:                              # %join_stub506
                                        #   in Loop: Header=BB0_165 Depth=1
	vx_join	a3
	sltiu	a3, s11, 1008
	addi	s11, s11, 16
	addi	a0, a0, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_167
.LBB0_165:                              # =>This Inner Loop Header: Depth=1
	srli	a5, s11, 6
	andi	a3, s11, 63
	or	a6, a5, ra
	or	a4, a3, t0
	slti	a3, a6, 128
	slti	a7, a4, 64
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_164
# %bb.166:                              #   in Loop: Header=BB0_165 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 8
	add	a5, t2, a5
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
