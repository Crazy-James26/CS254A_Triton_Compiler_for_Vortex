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
	addi	sp, sp, -624
	sw	ra, 620(sp)                     # 4-byte Folded Spill
	sw	a0, 452(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t2, 24(a0)
	sw	a1, 448(sp)
	sw	a2, 444(sp)
	sw	a3, 440(sp)
	sw	t2, 436(sp)
	#APP
	csrr	a1, 3286
	#NO_APP
	sw	a1, 432(sp)
	#APP
	csrr	t3, 3287
	#NO_APP
	sw	t3, 428(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	sw	a0, 424(sp)
	#APP
	csrr	s2, 3283
	#NO_APP
	#APP
	csrr	s1, 3295
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	#APP
	csrr	t0, 3280
	#NO_APP
	#APP
	csrr	a3, 3281
	#NO_APP
	slli	a2, t3, 7
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	addi	ra, t0, 256
	slli	s11, a1, 4
	slli	a2, ra, 4
	sw	a3, 364(sp)                     # 4-byte Folded Spill
	bnez	a3, .LBB0_2
# %bb.1:
	li	a1, 0
	lw	a3, 52(sp)                      # 4-byte Folded Reload
	add	a3, a3, s11
	lui	a4, 524288
	addi	a4, a4, 1
	#APP
	.insn r 11, 6, 0, a4, ra, a4
	#NO_APP
	mv	t6, s1
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a3, 1
	#APP
	.insn r 11, 4, 0, zero, ra, a7
	#NO_APP
	slli	a1, s2, 2
	li	a4, 1023
	slli	a3, a3, 11
	sub	a4, a4, s2
	add	t5, a1, a3
	srli	a5, a4, 4
	add	a4, s1, t5
	slli	a5, a5, 6
	add	a6, t5, s1
	add	a5, a6, a5
	addi	a5, a5, 64
	csrr	a6, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	addi	a4, a4, 64
	xor	t1, a4, a5
	seqz	t1, t1
	vx_pred_n	t1, a6
	beqz	t1, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	add	a5, s1, a1
	li	a6, 3
	lui	a4, 1046528
	lui	t1, 2
	slli	a6, a6, 11
	addi	t1, t1, -1984
	add	a6, a5, a6
	add	t4, s1, t1
	sw	a6, 360(sp)                     # 4-byte Folded Spill
	sw	a4, 0(a6)
	add	a4, t4, a1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	sw	a4, 304(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	addi	t1, s11, 16
	bgtz	t1, .LBB0_5
	j	.LBB0_128
.LBB0_5:
	sw	t5, 8(sp)                       # 4-byte Folded Spill
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	sw	t3, 20(sp)                      # 4-byte Folded Spill
	sw	t2, 24(sp)                      # 4-byte Folded Spill
	sw	zero, 40(sp)                    # 4-byte Folded Spill
	slti	t2, t1, 128
	li	t3, 128
	slli	t4, s2, 6
	lui	a6, 3
	slli	t5, s2, 7
	lui	t6, 4
	slli	s0, s2, 28
	slli	a4, s2, 1
	mv	s10, s2
	lui	s2, 253952
	czero.nez	t3, t3, t2
	czero.eqz	t1, t1, t2
	sw	a1, 420(sp)                     # 4-byte Folded Spill
	andi	a1, t4, 768
	add	t5, s1, t5
	addi	s3, a6, 260
	addi	s4, a6, 264
	addi	s5, a6, 268
	addi	s6, a6, 272
	addi	s7, a6, 276
	addi	s8, a6, 280
	addi	s9, a6, 284
	sw	s10, 312(sp)                    # 4-byte Folded Spill
	addi	s10, a6, 288
	sw	s11, 308(sp)                    # 4-byte Folded Spill
	addi	s11, a6, 292
	addi	t2, t6, -1728
	addi	t4, t6, -1712
	sw	ra, 368(sp)                     # 4-byte Folded Spill
	addi	ra, t6, -1696
	fmv.w.x	fa4, s2
	addi	s2, t6, -1680
	or	t1, t1, t3
	sw	t1, 296(sp)                     # 4-byte Folded Spill
	add	t3, s1, a1
	add	t1, a4, t2
	add	t2, t3, t2
	sw	t2, 292(sp)                     # 4-byte Folded Spill
	add	t4, t3, t4
	sw	t4, 288(sp)                     # 4-byte Folded Spill
	add	ra, t3, ra
	sw	ra, 284(sp)                     # 4-byte Folded Spill
	add	t3, t3, s2
	sw	t3, 280(sp)                     # 4-byte Folded Spill
	addi	t3, t6, -1792
	addi	t4, t6, -704
	srli	t2, s0, 30
	add	s3, t5, s3
	sw	s3, 276(sp)                     # 4-byte Folded Spill
	add	s4, t5, s4
	sw	s4, 272(sp)                     # 4-byte Folded Spill
	add	s5, t5, s5
	sw	s5, 268(sp)                     # 4-byte Folded Spill
	add	s6, t5, s6
	sw	s6, 264(sp)                     # 4-byte Folded Spill
	add	s7, t5, s7
	sw	s7, 260(sp)                     # 4-byte Folded Spill
	add	s8, t5, s8
	sw	s8, 256(sp)                     # 4-byte Folded Spill
	add	s9, t5, s9
	sw	s9, 252(sp)                     # 4-byte Folded Spill
	add	s10, t5, s10
	sw	s10, 248(sp)                    # 4-byte Folded Spill
	lw	s2, 312(sp)                     # 4-byte Folded Reload
	add	s11, t5, s11
	sw	s11, 244(sp)                    # 4-byte Folded Spill
	addi	t6, a6, 296
	add	t6, t5, t6
	sw	t6, 240(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 300
	add	t6, t5, t6
	sw	t6, 236(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 304
	add	t6, t5, t6
	sw	t6, 232(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 308
	add	t6, t5, t6
	sw	t6, 228(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 312
	add	t6, t5, t6
	sw	t6, 224(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 316
	add	t6, t5, t6
	sw	t6, 220(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 320
	add	t6, t5, t6
	sw	t6, 216(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 324
	add	t6, t5, t6
	sw	t6, 212(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 328
	add	t6, t5, t6
	sw	t6, 208(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 332
	add	t6, t5, t6
	sw	t6, 204(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 336
	add	t6, t5, t6
	sw	t6, 200(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 340
	add	t6, t5, t6
	sw	t6, 196(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 344
	add	t6, t5, t6
	sw	t6, 192(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 348
	add	t6, t5, t6
	sw	t6, 188(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 352
	add	t6, t5, t6
	sw	t6, 184(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 356
	add	t6, t5, t6
	sw	t6, 180(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 360
	add	t6, t5, t6
	sw	t6, 176(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 364
	add	t6, t5, t6
	sw	t6, 172(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 368
	add	t6, t5, t6
	sw	t6, 168(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 372
	add	t6, t5, t6
	sw	t6, 164(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 376
	add	t6, t5, t6
	sw	t6, 160(sp)                     # 4-byte Folded Spill
	addi	t6, a6, 380
	add	t6, t5, t6
	sw	t6, 156(sp)                     # 4-byte Folded Spill
	addi	t6, a6, -1920
	addi	s0, a6, 256
	add	a4, t5, t6
	sw	a4, 152(sp)                     # 4-byte Folded Spill
	add	t5, t5, s0
	sw	t5, 148(sp)                     # 4-byte Folded Spill
	add	t3, a5, t3
	sw	t3, 356(sp)                     # 4-byte Folded Spill
	add	t4, a5, t4
	sw	t4, 144(sp)                     # 4-byte Folded Spill
	add	s0, a5, s0
	sw	s0, 352(sp)                     # 4-byte Folded Spill
	add	a5, a5, t6
	sw	a5, 140(sp)                     # 4-byte Folded Spill
	slli	a5, t2, 9
	or	a5, a5, t6
	slli	t2, t2, 10
	add	a3, a3, t2
	addi	a4, a2, 1
	sw	a4, 32(sp)                      # 4-byte Folded Spill
	addi	a2, a2, 2
	sw	a2, 28(sp)                      # 4-byte Folded Spill
	slli	a0, a0, 6
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	lui	a2, 2
	addi	a0, a2, -1920
	addi	a2, a2, -1872
	fmv.w.x	fa5, zero
	lui	a4, 1046528
	fmv.w.x	fa3, a4
	add	a0, s1, a0
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	addi	a0, a6, 128
	addi	a4, a6, 192
	add	t2, s1, a2
	addi	a2, s1, 2047
	addi	a2, a2, 1
	sw	a2, 132(sp)                     # 4-byte Folded Spill
	li	a2, 511
	sub	a2, a2, s2
	lui	a6, 524288
	addi	a6, a6, 1
	sw	a6, 44(sp)                      # 4-byte Folded Spill
	lui	a6, 32769
	addi	a6, a6, -1
	sw	a6, 128(sp)                     # 4-byte Folded Spill
	lui	a6, 208896
	addi	a6, a6, 1
	sw	a6, 124(sp)                     # 4-byte Folded Spill
	lui	a6, 8
	addi	a6, a6, -512
	sw	a6, 324(sp)                     # 4-byte Folded Spill
	li	a6, 31
	slli	a6, a6, 10
	sw	a6, 320(sp)                     # 4-byte Folded Spill
	add	a0, s1, a0
	add	a4, s1, a4
	slli	a2, a2, 1
	sw	a0, 316(sp)                     # 4-byte Folded Spill
	lw	a6, 420(sp)                     # 4-byte Folded Reload
	add	a0, a0, a6
	sw	a0, 348(sp)                     # 4-byte Folded Spill
	sw	a4, 120(sp)                     # 4-byte Folded Spill
	add	a4, a4, a6
	sw	a4, 344(sp)                     # 4-byte Folded Spill
	sw	a1, 300(sp)                     # 4-byte Folded Spill
	slli	a0, a1, 1
	add	a1, s1, a0
	andi	a2, a2, -32
	add	a2, t1, a2
	add	t1, s1, t1
	sw	t1, 112(sp)                     # 4-byte Folded Spill
	add	a5, s1, a5
	add	a3, a3, s1
	addi	a0, a5, 280
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 536
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	sw	s1, 16(sp)                      # 4-byte Folded Spill
	add	a2, a2, s1
	addi	a0, a2, 32
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	andi	a0, s2, 12
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	lw	a0, 308(sp)                     # 4-byte Folded Reload
	or	a0, s2, a0
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	sw	t2, 136(sp)                     # 4-byte Folded Spill
	addi	a0, t2, 64
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 16
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 32
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 48
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 64
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 80
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 96
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	addi	a0, a1, 112
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	lw	a3, 40(sp)                      # 4-byte Folded Reload
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_94 Depth 2
                                        #     Child Loop BB0_117 Depth 2
                                        #     Child Loop BB0_125 Depth 2
	lw	a0, 364(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	add	a0, a3, a0
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	lw	a2, 368(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a2, a1
	#NO_APP
	lw	t6, 48(sp)                      # 4-byte Folded Reload
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=1
	sw	a3, 376(sp)                     # 4-byte Folded Spill
	lw	a0, 368(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a7
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a1, ng
	#NO_APP
	sw	a1, 372(sp)                     # 4-byte Folded Spill
	srli	a3, a0, 1
	slli	a1, a0, 1
	andi	a2, a0, 1
	andi	a1, a1, 2
	sw	a3, 336(sp)                     # 4-byte Folded Spill
	slli	a0, a3, 7
	sw	a2, 340(sp)                     # 4-byte Folded Spill
	slli	t3, a2, 2
	slli	t5, a1, 1
	lw	t6, 116(sp)                     # 4-byte Folded Reload
	add	a1, t6, a0
	lw	s9, 80(sp)                      # 4-byte Folded Reload
	add	a2, s9, a0
	lw	s1, 76(sp)                      # 4-byte Folded Reload
	add	a3, s1, a0
	lw	s6, 72(sp)                      # 4-byte Folded Reload
	add	a4, s6, a0
	lw	t4, 68(sp)                      # 4-byte Folded Reload
	add	a5, t4, a0
	lw	s4, 64(sp)                      # 4-byte Folded Reload
	add	a6, s4, a0
	lw	s8, 60(sp)                      # 4-byte Folded Reload
	add	t1, s8, a0
	lw	ra, 56(sp)                      # 4-byte Folded Reload
	add	t2, ra, a0
	sw	t3, 332(sp)                     # 4-byte Folded Spill
	or	s11, a0, t3
	or	a0, a0, t5
	add	a1, a1, t5
	sw	a1, 420(sp)                     # 4-byte Folded Spill
	add	a2, a2, t5
	sw	a2, 416(sp)                     # 4-byte Folded Spill
	add	a3, a3, t5
	sw	a3, 412(sp)                     # 4-byte Folded Spill
	add	a4, a4, t5
	sw	a4, 408(sp)                     # 4-byte Folded Spill
	add	a5, a5, t5
	sw	a5, 404(sp)                     # 4-byte Folded Spill
	add	a6, a6, t5
	sw	a6, 400(sp)                     # 4-byte Folded Spill
	add	t1, t1, t5
	sw	t1, 396(sp)                     # 4-byte Folded Spill
	sw	t5, 328(sp)                     # 4-byte Folded Spill
	add	t2, t2, t5
	sw	t2, 392(sp)                     # 4-byte Folded Spill
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	add	s11, a1, s11
	addi	s5, a0, 8
	addi	s2, a0, 256
	addi	t1, a0, 264
	add	a0, t6, s5
	sw	a0, 388(sp)                     # 4-byte Folded Spill
	add	a0, t6, s2
	sw	a0, 384(sp)                     # 4-byte Folded Spill
	add	a0, s9, s5
	sw	a0, 380(sp)                     # 4-byte Folded Spill
	add	a2, s9, s2
	add	a5, s1, s5
	add	t3, s1, s2
	add	s0, s6, s5
	add	s10, s6, s2
	add	s3, t4, s5
	add	a4, s4, s5
	add	t5, s8, s5
	add	s5, ra, s5
	add	a3, t4, s2
	add	t2, s4, s2
	add	s7, s8, s2
	add	s2, ra, s2
	add	t6, t6, t1
	add	s9, s9, t1
	add	s1, s1, t1
	add	s6, s6, t1
	add	a6, t4, t1
	add	s4, s4, t1
	add	s8, s8, t1
	add	t1, ra, t1
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	lw	a1, 372(sp)                     # 4-byte Folded Reload
	sub	ra, a0, a1
	li	a0, -8
	lui	t4, 2048
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	fmv.s	ft0, fa5
	fmv.s	ft1, fa5
	fmv.s	ft2, fa5
	fmv.s	ft3, fa5
	fmv.s	ft4, fa5
	fmv.s	ft5, fa5
	fmv.s	ft6, fa5
	fmv.s	ft7, fa5
	lw	a1, 420(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 384(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	flw	fs11, 0(t6)
	addi	a1, ra, -112
	or	a1, a1, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 416(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 380(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	flw	fs10, 0(a2)
	flw	fs11, 0(s9)
	addi	a1, ra, -96
	or	a1, a1, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 412(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(a5)
	flw	fs10, 0(t3)
	flw	fs11, 0(s1)
	addi	a1, ra, -80
	or	a1, a1, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 408(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(s0)
	flw	fs10, 0(s10)
	flw	fs11, 0(s6)
	addi	a1, ra, -64
	or	a1, a1, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 404(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(s3)
	flw	fs10, 0(a3)
	flw	fs11, 0(a6)
	addi	a1, ra, -48
	or	a1, a1, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 400(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(a4)
	flw	fs10, 0(t2)
	flw	fs11, 0(s4)
	addi	a1, ra, -32
	or	a1, a1, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 396(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(t5)
	flw	fs10, 0(s7)
	flw	fs11, 0(s8)
	addi	a1, ra, -16
	or	a1, a1, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 392(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(s5)
	flw	fs10, 0(s2)
	flw	fs11, 0(t1)
	or	a1, ra, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	fsw	ft0, -280(s11)
	fsw	ft2, -272(s11)
	fsw	ft4, -264(s11)
	fsw	ft6, -256(s11)
	fsw	ft1, -24(s11)
	fsw	ft3, -16(s11)
	fsw	ft5, -8(s11)
	fsw	ft7, 0(s11)
	addi	a0, a0, 8
	addi	ra, ra, 1024
	addi	s11, s11, 32
	li	a1, 24
	bltu	a0, a1, .LBB0_9
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	lw	s5, 376(sp)                     # 4-byte Folded Reload
	slt	a1, a3, s5
	vx_split	a0, a1
	fmv.s	fa2, fa3
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 0(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_12:                               # %join_stub170
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	lw	s2, 312(sp)                     # 4-byte Folded Reload
	lw	s11, 308(sp)                    # 4-byte Folded Reload
	lui	s9, 1046528
	lw	s7, 316(sp)                     # 4-byte Folded Reload
	lui	s8, 782336
	lui	s6, 258048
	lui	ra, 260096
	lui	s10, 522240
	slt	a1, s5, a3
	vx_split_n	a0, a1
	fmv.s	fa0, fa3
	beqz	a1, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 4(a2)
	fmul.s	fa0, fa1, fa4
.LBB0_14:                               # %join_stub169
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	addi	a0, s5, 2
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa1, fa3
	bnez	a1, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 8(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_16:                               # %join_stub168
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa2, fa0
	vx_join	a0
	addi	a0, s5, 3
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa2, fa3
	bnez	a1, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 12(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_18:                               # %join_stub167
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 4
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa1, fa3
	bnez	a1, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 16(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_20:                               # %join_stub166
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa2
	vx_join	a0
	addi	a0, s5, 5
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa2, fa3
	bnez	a1, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 20(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_22:                               # %join_stub165
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 6
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa1, fa3
	bnez	a1, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 24(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_24:                               # %join_stub164
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa2
	vx_join	a0
	addi	a0, s5, 7
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa2, fa3
	bnez	a1, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 28(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_26:                               # %join_stub163
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 8
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa1, fa3
	bnez	a1, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 32(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_28:                               # %join_stub162
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa2
	vx_join	a0
	addi	a0, s5, 9
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa2, fa3
	bnez	a1, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 36(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_30:                               # %join_stub161
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 10
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa1, fa3
	bnez	a1, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 40(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_32:                               # %join_stub160
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa2
	vx_join	a0
	addi	a0, s5, 11
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa2, fa3
	bnez	a1, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 44(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_34:                               # %join_stub159
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 12
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa1, fa3
	bnez	a1, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 48(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_36:                               # %join_stub158
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa2
	vx_join	a0
	addi	a0, s5, 13
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa2, fa3
	bnez	a1, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 52(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_38:                               # %join_stub157
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 14
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa1, fa3
	bnez	a1, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 56(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_40:                               # %join_stub156
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa2
	vx_join	a0
	addi	a0, s5, 15
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa2, fa3
	bnez	a1, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 60(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_42:                               # %join_stub155
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 16
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa1, fa3
	bnez	a1, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 64(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_44:                               # %join_stub154
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa2
	vx_join	a0
	addi	a0, s5, 17
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa2, fa3
	bnez	a1, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 68(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_46:                               # %join_stub153
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 18
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa1, fa3
	bnez	a1, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 72(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_48:                               # %join_stub152
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa2
	vx_join	a0
	addi	a0, s5, 19
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa2, fa3
	bnez	a1, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 76(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_50:                               # %join_stub151
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 20
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa1, fa3
	bnez	a1, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 80(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_52:                               # %join_stub150
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa2
	vx_join	a0
	addi	a0, s5, 21
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa2, fa3
	bnez	a1, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 84(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_54:                               # %join_stub149
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 22
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa1, fa3
	bnez	a1, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 88(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_56:                               # %join_stub148
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa2
	vx_join	a0
	addi	a0, s5, 23
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa2, fa3
	bnez	a1, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 92(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_58:                               # %join_stub147
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 24
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa1, fa3
	bnez	a1, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 96(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_60:                               # %join_stub146
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa2
	vx_join	a0
	addi	a0, s5, 25
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa2, fa3
	bnez	a1, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 100(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_62:                               # %join_stub145
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 26
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.s	fa1, fa3
	bnez	a1, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 104(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_64:                               # %join_stub144
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa2
	vx_join	a0
	addi	a0, s5, 27
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa2, s9
	bnez	a1, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 108(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_66:                               # %join_stub143
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 28
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa1, s9
	bnez	a1, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 112(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_68:                               # %join_stub142
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa2
	vx_join	a0
	addi	a0, s5, 29
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa2, s9
	bnez	a1, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 116(a2)
	fmul.s	fa2, fa2, fa4
.LBB0_70:                               # %join_stub141
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa0, fa0, fa1
	vx_join	a0
	addi	a0, s5, 30
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa1, s9
	bnez	a1, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, 120(a2)
	fmul.s	fa1, fa1, fa4
.LBB0_72:                               # %join_stub140
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa0, fa2
	vx_join	a0
	addi	a0, s5, 31
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa0, s9
	bnez	a1, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa0, 124(a2)
	fmul.s	fa0, fa0, fa4
.LBB0_74:                               # %join_stub139
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa1
	vx_join	a0
	fmax.s	fa1, fa2, fa0
	lui	a0, 797408
	fmv.w.x	fa2, a0
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a2, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a3, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a4, %pcrel_hi(.LCPI0_4)
	lw	t3, 348(sp)                     # 4-byte Folded Reload
	fsw	fa1, 0(t3)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	t2, 360(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(t2)
	flw	fa0, 0(t3)
.Lpcrel_hi5:
	auipc	a5, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	a6, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t1, %pcrel_hi(.LCPI0_7)
	fmax.s	fa1, fa1, fa0
	fsw	fa1, 0(t3)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fa1, 0(t2)
	flw	fa0, 0(t3)
.Lpcrel_hi8:
	auipc	t2, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	t3, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t4, %pcrel_hi(.LCPI0_10)
	fsub.s	fa0, fa1, fa0
	fle.s	t5, fa2, fa0
	fle.s	t6, fa0, fa5
	and	t6, t5, t6
	vx_split_n	t5, t6
	fmv.w.x	fa1, ra
	beqz	t6, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_6 Depth=1
	fmv.w.x	ft0, s8
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(a2)
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(a4)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(a5)
	fmadd.s	ft0, fa0, ft1, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	t6, ft0, rtz
	fcvt.s.w	ft0, t6
	fmadd.s	fa0, ft0, ft2, fa0
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	fa0, ft0, ft3, fa0
	flw	ft0, %pcrel_lo(.Lpcrel_hi8)(t2)
	flw	ft3, %pcrel_lo(.Lpcrel_hi9)(t3)
	fmadd.s	ft1, fa0, ft1, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi10)(t4)
	fmadd.s	ft1, fa0, ft1, ft2
	fmadd.s	ft0, fa0, ft1, ft0
	fmadd.s	ft0, fa0, ft0, ft3
	fmadd.s	ft0, fa0, ft0, ft4
	fmv.w.x	ft1, s6
	slli	t6, t6, 23
	add	t6, t6, ra
	fmadd.s	ft0, fa0, ft0, ft1
	fmadd.s	ft0, fa0, ft0, fa1
	fmadd.s	fa0, fa0, ft0, fa1
	fmv.w.x	ft0, t6
	fmul.s	fa0, fa0, ft0
	j	.LBB0_91
.LBB0_76:                               #   in Loop: Header=BB0_6 Depth=1
	feq.s	t6, fa0, fa0
	xori	s0, t6, 1
	vx_split	t6, s0
	bnez	s0, .LBB0_90
# %bb.77:                               #   in Loop: Header=BB0_6 Depth=1
	flw	ft1, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmv.w.x	ft0, s10
	flt.s	s1, ft1, fa0
	vx_split	s0, s1
	bnez	s1, .LBB0_89
# %bb.78:                               #   in Loop: Header=BB0_6 Depth=1
	flw	ft0, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	s2, fa0, ft0
	vx_split	s1, s2
	fmv.s	ft0, fa5
	bnez	s2, .LBB0_88
# %bb.79:                               #   in Loop: Header=BB0_6 Depth=1
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(a2)
	fmv.w.x	ft0, s6
	fmul.s	ft1, fa0, ft1
	fmv.w.x	ft2, zero
	fle.s	s2, ft2, ft1
	xor	s2, s2, zero
	snez	s3, s2
	vx_split	s2, s3
	fmv.s	ft2, ft0
	bnez	s3, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_6 Depth=1
	fmv.w.x	ft2, s8
.LBB0_81:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	ft1, ft1, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(a4)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	ft5, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s3, ft1, rtz
	fcvt.s.w	ft1, s3
	fmadd.s	fa0, ft1, ft2, fa0
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	fa0, ft1, ft3, fa0
	flw	ft1, %pcrel_lo(.Lpcrel_hi8)(t2)
	flw	ft3, %pcrel_lo(.Lpcrel_hi9)(t3)
	fmadd.s	ft4, fa0, ft5, ft4
	fmadd.s	ft2, fa0, ft4, ft2
	fmadd.s	ft1, fa0, ft2, ft1
	fmadd.s	ft1, fa0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(t4)
	vx_join	s2
	slti	s2, s3, 128
	xori	s4, s2, 1
	fmadd.s	ft1, fa0, ft1, ft2
	fmadd.s	ft0, fa0, ft1, ft0
	fmadd.s	ft0, fa0, ft0, fa1
	fmadd.s	fa0, fa0, ft0, fa1
	vx_split_n	s2, s4
	beqz	s4, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_6 Depth=1
	lui	s3, 520192
	fmv.w.x	ft0, s3
	fmul.s	fa0, fa0, ft0
	fadd.s	ft0, fa0, fa0
	j	.LBB0_87
.LBB0_83:                               #   in Loop: Header=BB0_6 Depth=1
	slti	s5, s3, -126
	slli	s4, s3, 23
	vx_split_n	s3, s5
	beqz	s5, .LBB0_85
# %bb.84:                               #   in Loop: Header=BB0_6 Depth=1
	lui	s5, 309248
	add	s4, s4, s5
	fmv.w.x	ft0, s4
	fmul.s	fa0, fa0, ft0
	lui	s4, 210944
	fmv.w.x	ft0, s4
	fmul.s	ft0, fa0, ft0
	lw	s5, 376(sp)                     # 4-byte Folded Reload
	j	.LBB0_86
.LBB0_85:                               #   in Loop: Header=BB0_6 Depth=1
	add	s4, s4, ra
	fmv.w.x	ft0, s4
	fmul.s	ft0, fa0, ft0
	lw	s5, 376(sp)                     # 4-byte Folded Reload
.LBB0_86:                               # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s3
.LBB0_87:                               # %join_stub123
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s2
.LBB0_88:                               # %join_stub124
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s1
	lw	s2, 312(sp)                     # 4-byte Folded Reload
.LBB0_89:                               # %join_stub125
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s0
	fmv.s	fa0, ft0
.LBB0_90:                               # %join_stub126
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t6
.LBB0_91:                               # %join_stub138
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t5
	lw	t5, 344(sp)                     # 4-byte Folded Reload
	fsw	fa0, 0(t5)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	csrr	t5, tmask
	lw	t6, 140(sp)                     # 4-byte Folded Reload
	lw	s0, 352(sp)                     # 4-byte Folded Reload
	mv	s1, s2
	j	.LBB0_94
.LBB0_92:                               #   in Loop: Header=BB0_94 Depth=2
	fmv.w.x	ft0, s8
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(a2)
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(a4)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(a5)
	fmadd.s	ft0, fa0, ft1, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s3, ft0, rtz
	fcvt.s.w	ft0, s3
	fmadd.s	fa0, ft0, ft2, fa0
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	fa0, ft0, ft3, fa0
	flw	ft0, %pcrel_lo(.Lpcrel_hi8)(t2)
	flw	ft3, %pcrel_lo(.Lpcrel_hi9)(t3)
	fmadd.s	ft1, fa0, ft1, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi10)(t4)
	fmadd.s	ft1, fa0, ft1, ft2
	fmadd.s	ft0, fa0, ft1, ft0
	fmadd.s	ft0, fa0, ft0, ft3
	fmadd.s	ft0, fa0, ft0, ft4
	fmv.w.x	ft1, s6
	slli	s3, s3, 23
	add	s3, s3, ra
	fmadd.s	ft0, fa0, ft0, ft1
	fmadd.s	ft0, fa0, ft0, fa1
	fmadd.s	fa0, fa0, ft0, fa1
	fmv.w.x	ft0, s3
	fmul.s	fa0, fa0, ft0
.LBB0_93:                               # %join_stub136
                                        #   in Loop: Header=BB0_94 Depth=2
	vx_join	s2
	fsw	fa0, 0(s0)
	sltiu	s2, s1, 496
	addi	s1, s1, 16
	addi	s0, s0, 64
	addi	t6, t6, 64
	xori	s2, s2, 1
	vx_pred_n	s2, t5
	bnez	s2, .LBB0_112
.LBB0_94:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	s3, s1, 31
	srli	s2, s1, 5
	or	s3, s3, s5
	or	s4, s2, s11
	slt	s4, s4, s3
	vx_split	s3, s4
	fmv.w.x	fa0, s9
	bnez	s4, .LBB0_96
# %bb.95:                               #   in Loop: Header=BB0_94 Depth=2
	flw	fa0, 0(t6)
	fmul.s	fa0, fa0, fa4
.LBB0_96:                               # %join_stub137
                                        #   in Loop: Header=BB0_94 Depth=2
	vx_join	s3
	slli	s2, s2, 2
	add	s2, s7, s2
	flw	ft0, 0(s2)
	fsub.s	fa0, fa0, ft0
	fmv.w.x	ft0, zero
	fle.s	s2, fa2, fa0
	fle.s	s3, fa0, ft0
	and	s3, s2, s3
	vx_split	s2, s3
	bnez	s3, .LBB0_92
# %bb.97:                               #   in Loop: Header=BB0_94 Depth=2
	feq.s	s3, fa0, fa0
	xori	s4, s3, 1
	vx_split	s3, s4
	bnez	s4, .LBB0_111
# %bb.98:                               #   in Loop: Header=BB0_94 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	s5, ft1, fa0
	vx_split	s4, s5
	fmv.w.x	ft1, s10
	bnez	s5, .LBB0_110
# %bb.99:                               #   in Loop: Header=BB0_94 Depth=2
	lui	ra, 258048
	flw	ft1, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	s6, fa0, ft1
	vx_split	s5, s6
	bnez	s6, .LBB0_109
# %bb.100:                              #   in Loop: Header=BB0_94 Depth=2
	flw	ft0, %pcrel_lo(.Lpcrel_hi2)(a2)
	fmv.w.x	ft2, zero
	fmul.s	ft1, fa0, ft0
	fle.s	s6, ft2, ft1
	fmv.w.x	ft0, ra
	xor	s6, s6, zero
	snez	s7, s6
	vx_split	s6, s7
	fmv.s	ft2, ft0
	bnez	s7, .LBB0_102
# %bb.101:                              #   in Loop: Header=BB0_94 Depth=2
	fmv.w.x	ft2, s8
.LBB0_102:                              #   in Loop: Header=BB0_94 Depth=2
	fadd.s	ft1, ft1, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(a4)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	ft5, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s7, ft1, rtz
	fcvt.s.w	ft1, s7
	fmadd.s	fa0, ft1, ft2, fa0
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	fa0, ft1, ft3, fa0
	flw	ft1, %pcrel_lo(.Lpcrel_hi8)(t2)
	flw	ft3, %pcrel_lo(.Lpcrel_hi9)(t3)
	fmadd.s	ft4, fa0, ft5, ft4
	fmadd.s	ft2, fa0, ft4, ft2
	fmadd.s	ft1, fa0, ft2, ft1
	fmadd.s	ft1, fa0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(t4)
	vx_join	s6
	slti	s6, s7, 128
	xori	s8, s6, 1
	fmadd.s	ft1, fa0, ft1, ft2
	fmadd.s	ft0, fa0, ft1, ft0
	fmadd.s	ft0, fa0, ft0, fa1
	fmadd.s	fa0, fa0, ft0, fa1
	vx_split_n	s6, s8
	lui	ra, 260096
	beqz	s8, .LBB0_104
# %bb.103:                              #   in Loop: Header=BB0_94 Depth=2
	lui	s7, 520192
	fmv.w.x	ft0, s7
	fmul.s	fa0, fa0, ft0
	fadd.s	ft0, fa0, fa0
	lui	s8, 782336
	j	.LBB0_108
.LBB0_104:                              #   in Loop: Header=BB0_94 Depth=2
	slti	s9, s7, -126
	slli	s8, s7, 23
	vx_split_n	s7, s9
	beqz	s9, .LBB0_106
# %bb.105:                              #   in Loop: Header=BB0_94 Depth=2
	lui	s9, 309248
	add	s8, s8, s9
	fmv.w.x	ft0, s8
	fmul.s	fa0, fa0, ft0
	lui	s8, 210944
	fmv.w.x	ft0, s8
	fmul.s	ft0, fa0, ft0
	lui	s9, 1046528
	j	.LBB0_107
.LBB0_106:                              #   in Loop: Header=BB0_94 Depth=2
	add	s8, s8, ra
	fmv.w.x	ft0, s8
	fmul.s	ft0, fa0, ft0
	lui	s9, 1046528
.LBB0_107:                              # %join_stub127
                                        #   in Loop: Header=BB0_94 Depth=2
	vx_join	s7
	lui	s8, 782336
.LBB0_108:                              # %join_stub128
                                        #   in Loop: Header=BB0_94 Depth=2
	vx_join	s6
	lw	s7, 316(sp)                     # 4-byte Folded Reload
.LBB0_109:                              # %join_stub129
                                        #   in Loop: Header=BB0_94 Depth=2
	vx_join	s5
	fmv.s	ft1, ft0
	lui	s6, 258048
	lui	ra, 260096
.LBB0_110:                              # %join_stub130
                                        #   in Loop: Header=BB0_94 Depth=2
	vx_join	s4
	fmv.s	fa0, ft1
	lw	s5, 376(sp)                     # 4-byte Folded Reload
.LBB0_111:                              # %join_stub131
                                        #   in Loop: Header=BB0_94 Depth=2
	vx_join	s3
	j	.LBB0_93
.LBB0_112:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 276(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	flw	fa0, 0(a0)
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	fadd.s	fa2, fa2, fa1
	fadd.s	fa2, fa2, fa0
	fadd.s	fa2, fa2, ft0
	lw	a0, 264(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	flw	fa0, 0(a0)
	lw	a0, 256(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	fadd.s	fa2, fa2, fa1
	fadd.s	fa2, fa2, fa0
	fadd.s	fa2, fa2, ft0
	fadd.s	fa2, fa2, ft1
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	flw	fa0, 0(a0)
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	fadd.s	fa2, fa2, fa1
	fadd.s	fa2, fa2, fa0
	fadd.s	fa2, fa2, ft0
	fadd.s	fa2, fa2, ft1
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	flw	fa0, 0(a0)
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	fadd.s	fa2, fa2, fa1
	fadd.s	fa2, fa2, fa0
	fadd.s	fa2, fa2, ft0
	fadd.s	fa2, fa2, ft1
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	flw	fa0, 0(a0)
	lw	a0, 208(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	fadd.s	fa2, fa2, fa1
	fadd.s	fa2, fa2, fa0
	fadd.s	fa2, fa2, ft0
	fadd.s	fa2, fa2, ft1
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	flw	fa0, 0(a0)
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	fadd.s	fa2, fa2, fa1
	fadd.s	fa2, fa2, fa0
	fadd.s	fa2, fa2, ft0
	fadd.s	fa2, fa2, ft1
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	flw	fa0, 0(a0)
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	fadd.s	fa2, fa2, fa1
	fadd.s	fa2, fa2, fa0
	fadd.s	fa2, fa2, ft0
	fadd.s	fa2, fa2, ft1
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	flw	fa0, 0(a0)
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	fadd.s	fa2, fa2, fa1
	fadd.s	fa2, fa2, fa0
	fadd.s	fa2, fa2, ft0
	fadd.s	fa2, fa2, ft1
	lw	a0, 356(sp)                     # 4-byte Folded Reload
	fsw	fa2, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a0, 364(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_114
# %bb.113:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	add	a0, s5, a0
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	lw	a2, 368(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a2, a1
	#NO_APP
	lw	t6, 48(sp)                      # 4-byte Folded Reload
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_114:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 368(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a7
	#NO_APP
	csrr	a0, tmask
	lw	a1, 352(sp)                     # 4-byte Folded Reload
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	lw	t4, 128(sp)                     # 4-byte Folded Reload
	lw	t5, 124(sp)                     # 4-byte Folded Reload
	lw	t6, 100(sp)                     # 4-byte Folded Reload
	lui	s0, 2048
	lui	s1, 817152
	lui	ra, 1024
	li	s2, 126
	li	s3, 125
	li	s4, -1
	j	.LBB0_117
.LBB0_115:                              #   in Loop: Header=BB0_117 Depth=2
	slli	a5, t1, 18
	srli	a5, a5, 31
	add	t1, t1, t4
	add	a5, t1, a5
	srli	a5, a5, 13
	or	a3, a5, a3
.LBB0_116:                              # %join_stub135
                                        #   in Loop: Header=BB0_117 Depth=2
	vx_join	a4
	sh	a3, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a3, a2, t6
	seqz	a3, a3
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_124
.LBB0_117:                              #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a3, 0(a1)
	slli	a4, a3, 1
	srli	a3, a3, 31
	srli	t1, a4, 1
	slli	a3, a3, 15
	add	a4, t1, s1
	srli	a4, a4, 24
	sltiu	a5, a4, 15
	vx_split	a4, a5
	bnez	a5, .LBB0_115
# %bb.118:                              #   in Loop: Header=BB0_117 Depth=2
	sltu	a6, t1, t5
	vx_split	a5, a6
	bnez	a6, .LBB0_123
# %bb.119:                              #   in Loop: Header=BB0_117 Depth=2
	srli	t2, t1, 23
	sltiu	t3, t2, 113
	vx_split_n	a6, t3
	beqz	t3, .LBB0_121
# %bb.120:                              #   in Loop: Header=BB0_117 Depth=2
	sub	t3, s2, t2
	slli	t1, t1, 9
	sub	t2, s3, t2
	srli	t1, t1, 9
	sll	t2, s4, t2
	or	t1, t1, s0
	not	t2, t2
	add	t2, t1, t2
	srl	t1, t1, t3
	andi	t1, t1, 1
	add	t1, t2, t1
	srl	t1, t1, t3
	or	a3, t1, a3
	j	.LBB0_122
.LBB0_121:                              #   in Loop: Header=BB0_117 Depth=2
	sltu	t2, s10, t1
	slli	t1, t1, 10
	srli	t1, t1, 23
	lw	t3, 324(sp)                     # 4-byte Folded Reload
	or	t1, t1, t3
	czero.eqz	t1, t1, t2
	lw	t3, 320(sp)                     # 4-byte Folded Reload
	czero.nez	t2, t3, t2
	or	a3, t2, a3
	or	a3, t1, a3
.LBB0_122:                              # %join_stub132
                                        #   in Loop: Header=BB0_117 Depth=2
	vx_join	a6
.LBB0_123:                              # %join_stub133
                                        #   in Loop: Header=BB0_117 Depth=2
	vx_join	a5
	j	.LBB0_116
.LBB0_124:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	lw	t1, 336(sp)                     # 4-byte Folded Reload
	add	a1, t1, a1
	slli	a6, t1, 6
	lw	t5, 292(sp)                     # 4-byte Folded Reload
	lw	t3, 328(sp)                     # 4-byte Folded Reload
	add	a2, t5, t3
	lw	s1, 288(sp)                     # 4-byte Folded Reload
	add	a3, s1, t3
	lw	s4, 284(sp)                     # 4-byte Folded Reload
	add	a4, s4, t3
	lw	s8, 280(sp)                     # 4-byte Folded Reload
	add	a5, s8, t3
	slli	t1, t1, 8
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	lw	t2, 372(sp)                     # 4-byte Folded Reload
	sub	a0, a0, t2
	or	t2, a6, t3
	add	a2, a2, a6
	slli	a1, a1, 2
	add	a3, a3, a6
	add	a4, a4, a6
	add	a5, a5, a6
	lw	t3, 300(sp)                     # 4-byte Folded Reload
	add	t3, t3, a6
	lw	a6, 332(sp)                     # 4-byte Folded Reload
	or	t4, t1, a6
	lw	a6, 120(sp)                     # 4-byte Folded Reload
	add	a6, a6, a1
	addi	s5, t2, 8
	addi	s6, t2, 128
	addi	s7, t2, 136
	lw	a1, 340(sp)                     # 4-byte Folded Reload
	add	a1, t3, a1
	lw	t2, 104(sp)                     # 4-byte Folded Reload
	add	t1, t2, t4
	add	t2, t2, t4
	add	t3, t5, s5
	add	t4, t5, s6
	add	t5, t5, s7
	add	t6, s1, s5
	add	s0, s1, s6
	add	s1, s1, s7
	add	s2, s4, s5
	add	s3, s4, s6
	add	s4, s4, s7
	add	s5, s8, s5
	add	s6, s8, s6
	add	s7, s8, s7
	slli	a1, a1, 2
	lw	s8, 132(sp)                     # 4-byte Folded Reload
	add	s8, s8, a1
	li	s9, -8
	li	s10, 56
.LBB0_125:                              #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa2, 0(s8)
	flw	fs8, 0(a2)
	flw	fa1, 0(a6)
	flw	fa0, -528(t1)
	flw	ft1, -520(t1)
	flw	ft3, -512(t1)
	flw	ft5, -24(t1)
	flw	ft7, -16(t1)
	flw	fa6, -8(t1)
	flw	fa7, 0(t1)
	flw	ft8, 8(a6)
	flw	fs9, 0(t3)
	fmul.s	ft0, fa2, fa1
	fmul.s	ft2, fa1, fa0
	fmul.s	ft4, fa1, ft1
	fmul.s	ft6, fa1, ft3
	flw	fs10, 0(t4)
	flw	fs11, 0(t5)
	fmul.s	ft1, ft5, ft8
	fmul.s	ft3, ft8, ft7
	fmul.s	ft5, ft8, fa6
	fmul.s	ft7, ft8, fa7
	addi	a1, a0, -48
	or	a1, a1, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(a3)
	flw	fs9, 0(t6)
	flw	fs10, 0(s0)
	flw	fs11, 0(s1)
	addi	a1, a0, -32
	or	a1, a1, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(a4)
	flw	fs9, 0(s2)
	flw	fs10, 0(s3)
	flw	fs11, 0(s4)
	addi	a1, a0, -16
	or	a1, a1, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(a5)
	flw	fs9, 0(s5)
	flw	fs10, 0(s6)
	flw	fs11, 0(s7)
	or	a1, a0, ra
	addi	s9, s9, 8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	fsw	ft0, -536(t2)
	fsw	ft2, -528(t2)
	fsw	ft4, -520(t2)
	fsw	ft6, -512(t2)
	fsw	ft1, -24(t2)
	fsw	ft3, -16(t2)
	fsw	ft5, -8(t2)
	fsw	ft7, 0(t2)
	addi	s8, s8, 32
	addi	t1, t1, 32
	addi	a0, a0, 512
	addi	t2, t2, 32
	bltu	s9, s10, .LBB0_125
# %bb.126:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 304(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a0, 344(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	lw	a0, 356(sp)                     # 4-byte Folded Reload
	flw	fa0, 0(a0)
	fmadd.s	fa2, fa1, fa2, fa0
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	fsw	fa2, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a0, 348(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 360(sp)                     # 4-byte Folded Reload
	fsw	fa2, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fa2, 0(a2)
	fsw	fa2, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a3, 376(sp)                     # 4-byte Folded Reload
	addi	a3, a3, 32
	lw	a0, 296(sp)                     # 4-byte Folded Reload
	slt	a0, a3, a0
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	vx_pred	a0, a1
	beqz	a0, .LBB0_127
	j	.LBB0_6
.LBB0_127:                              # %.loopexit.loopexit
	lw	t2, 24(sp)                      # 4-byte Folded Reload
	lw	t3, 20(sp)                      # 4-byte Folded Reload
	lw	s1, 16(sp)                      # 4-byte Folded Reload
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	t5, 8(sp)                       # 4-byte Folded Reload
	lw	t0, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 312(sp)                     # 4-byte Folded Reload
	j	.LBB0_129
.LBB0_128:
	slli	t0, a0, 6
.LBB0_129:                              # %.loopexit
	slli	a1, t3, 15
	add	a0, s1, t5
	add	a1, t2, a1
	csrr	a2, tmask
	j	.LBB0_131
.LBB0_130:                              # %join_stub134
                                        #   in Loop: Header=BB0_131 Depth=1
	vx_join	a3
	sltiu	a3, s2, 1008
	addi	s2, s2, 16
	addi	a0, a0, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_133
.LBB0_131:                              # =>This Inner Loop Header: Depth=1
	srli	a5, s2, 6
	andi	a3, s2, 63
	or	a6, a5, s11
	or	a4, a3, t0
	slti	a3, a6, 128
	slti	a7, a4, 64
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_130
# %bb.132:                              #   in Loop: Header=BB0_131 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 8
	add	a5, t4, a5
	flw	fa5, 0(a0)
	flw	fa4, 0(a5)
	add	a6, a1, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_130
.LBB0_133:
	lw	ra, 620(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 624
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
