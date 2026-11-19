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
	addi	sp, sp, -544
	sw	ra, 540(sp)                     # 4-byte Folded Spill
	sw	a0, 372(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t3, 24(a0)
	sw	a1, 368(sp)
	sw	a2, 364(sp)
	sw	a3, 360(sp)
	sw	t3, 356(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 352(sp)
	#APP
	csrr	a2, 3287
	#NO_APP
	sw	a2, 348(sp)
	#APP
	csrr	s0, 3288
	#NO_APP
	sw	s0, 344(sp)
	#APP
	csrr	s6, 3283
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
	csrr	a1, 3281
	#NO_APP
	slli	a3, a2, 7
	sw	a3, 40(sp)                      # 4-byte Folded Spill
	addi	t4, t0, 256
	slli	ra, a0, 4
	slli	s2, t4, 4
	sw	a1, 332(sp)                     # 4-byte Folded Spill
	bnez	a1, .LBB0_2
# %bb.1:
	li	a0, 0
	lw	a3, 40(sp)                      # 4-byte Folded Reload
	add	a3, a3, ra
	lui	a4, 524288
	addi	a4, a4, 1
	#APP
	.insn r 11, 6, 0, a4, t4, a4
	#NO_APP
	mv	t6, s1
	#APP
	.insn r4 43, 0, 0, t6, s2, a0, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a4, 1
	#APP
	.insn r 11, 4, 0, zero, t4, a7
	#NO_APP
	slli	a0, s6, 2
	li	a3, 1023
	slli	a4, a4, 11
	sub	a3, a3, s6
	add	a6, a0, a4
	srli	a5, a3, 4
	add	a3, s1, a6
	slli	a5, a5, 6
	sw	a6, 16(sp)                      # 4-byte Folded Spill
	add	a6, a6, s1
	add	a5, a6, a5
	addi	a5, a5, 64
	csrr	a6, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	t1, a3, a5
	seqz	t1, t1
	vx_pred_n	t1, a6
	beqz	t1, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	add	t1, s1, a0
	li	a3, 3
	lui	a1, 1046528
	lui	a5, 2
	slli	a3, a3, 11
	addi	a5, a5, -1984
	add	a3, t1, a3
	add	t5, s1, a5
	sw	a3, 328(sp)                     # 4-byte Folded Spill
	sw	a1, 0(a3)
	add	a1, t5, a0
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	sw	a1, 276(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	addi	t2, ra, 16
	bgtz	t2, .LBB0_5
	j	.LBB0_124
.LBB0_5:
	sw	t5, 0(sp)                       # 4-byte Folded Spill
	sw	t4, 324(sp)                     # 4-byte Folded Spill
	sw	a2, 8(sp)                       # 4-byte Folded Spill
	sw	t3, 12(sp)                      # 4-byte Folded Spill
	sw	zero, 32(sp)                    # 4-byte Folded Spill
	slti	t3, t2, 128
	li	t4, 128
	lui	a5, 3
	slli	a1, s6, 7
	sw	a1, 340(sp)                     # 4-byte Folded Spill
	czero.nez	t4, t4, t3
	czero.eqz	t3, t2, t3
	add	t2, s1, a1
	addi	t5, a5, 260
	addi	t6, a5, 264
	sw	s0, 316(sp)                     # 4-byte Folded Spill
	addi	s0, a5, 268
	addi	a1, a5, 272
	mv	a3, s2
	addi	s2, a5, 276
	addi	s3, a5, 280
	addi	s4, a5, 284
	addi	s5, a5, 288
	addi	a2, a5, 292
	addi	s7, a5, 296
	addi	s8, a5, 300
	addi	s9, a5, 304
	addi	s10, a5, 308
	addi	s11, a5, 312
	sw	ra, 336(sp)                     # 4-byte Folded Spill
	addi	ra, a5, 316
	addi	a6, a5, 320
	or	t3, t3, t4
	sw	t3, 272(sp)                     # 4-byte Folded Spill
	addi	t3, a5, 324
	add	t5, t2, t5
	sw	t5, 268(sp)                     # 4-byte Folded Spill
	add	t6, t2, t6
	sw	t6, 264(sp)                     # 4-byte Folded Spill
	add	s0, t2, s0
	sw	s0, 260(sp)                     # 4-byte Folded Spill
	add	a1, t2, a1
	sw	a1, 256(sp)                     # 4-byte Folded Spill
	add	s2, t2, s2
	sw	s2, 252(sp)                     # 4-byte Folded Spill
	add	s3, t2, s3
	sw	s3, 248(sp)                     # 4-byte Folded Spill
	add	s4, t2, s4
	sw	s4, 244(sp)                     # 4-byte Folded Spill
	add	s5, t2, s5
	sw	s5, 240(sp)                     # 4-byte Folded Spill
	add	a2, t2, a2
	sw	a2, 236(sp)                     # 4-byte Folded Spill
	add	s7, t2, s7
	sw	s7, 232(sp)                     # 4-byte Folded Spill
	add	s8, t2, s8
	sw	s8, 228(sp)                     # 4-byte Folded Spill
	add	s9, t2, s9
	sw	s9, 224(sp)                     # 4-byte Folded Spill
	add	s10, t2, s10
	sw	s10, 220(sp)                    # 4-byte Folded Spill
	add	s11, t2, s11
	sw	s11, 216(sp)                    # 4-byte Folded Spill
	add	ra, t2, ra
	sw	ra, 212(sp)                     # 4-byte Folded Spill
	lw	ra, 336(sp)                     # 4-byte Folded Reload
	add	a6, t2, a6
	sw	a6, 208(sp)                     # 4-byte Folded Spill
	add	t3, t2, t3
	sw	t3, 204(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 328
	add	a6, t2, a6
	sw	a6, 200(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 332
	add	a6, t2, a6
	sw	a6, 196(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 336
	add	a6, t2, a6
	sw	a6, 192(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 340
	add	a6, t2, a6
	sw	a6, 188(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 344
	add	a6, t2, a6
	sw	a6, 184(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 348
	add	a6, t2, a6
	sw	a6, 180(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 352
	add	a6, t2, a6
	sw	a6, 176(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 356
	add	a6, t2, a6
	sw	a6, 172(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 360
	add	a6, t2, a6
	sw	a6, 168(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 364
	add	a6, t2, a6
	sw	a6, 164(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 368
	add	a6, t2, a6
	sw	a6, 160(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 372
	add	a6, t2, a6
	sw	a6, 156(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 376
	add	a6, t2, a6
	sw	a6, 152(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 380
	add	a6, t2, a6
	sw	a6, 148(sp)                     # 4-byte Folded Spill
	lui	a6, 4
	addi	t2, a6, -1792
	add	t2, t1, t2
	sw	t2, 320(sp)                     # 4-byte Folded Spill
	addi	t2, a6, -704
	add	t1, t1, t2
	sw	t1, 144(sp)                     # 4-byte Folded Spill
	slli	t1, s6, 28
	srli	t1, t1, 30
	slli	t2, t1, 10
	add	a4, a4, t2
	slli	t2, s6, 5
	andi	t3, t2, 384
	addi	t4, a6, -1728
	addi	t5, a6, -1712
	addi	t6, a6, -1696
	addi	a6, a6, -1680
	slli	t2, s6, 1
	add	t2, t2, t4
	slli	s0, t3, 1
	add	s0, s1, s0
	add	t4, s0, t4
	sw	t4, 140(sp)                     # 4-byte Folded Spill
	add	t5, s0, t5
	sw	t5, 136(sp)                     # 4-byte Folded Spill
	add	t6, s0, t6
	sw	t6, 132(sp)                     # 4-byte Folded Spill
	add	a6, s0, a6
	sw	a6, 128(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	addi	a1, a3, 2
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	lw	a1, 316(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 6
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	lui	a2, 2
	addi	a1, a2, -1920
	addi	a2, a2, 128
	fmv.w.x	fa6, zero
	add	t6, s1, a1
	slli	a1, s6, 6
	andi	a1, a1, 768
	sw	a1, 124(sp)                     # 4-byte Folded Spill
	addi	a1, a5, -1920
	addi	a6, a5, 128
	addi	t4, a5, 192
	addi	a5, a5, 256
	add	a2, s1, a2
	sw	a2, 120(sp)                     # 4-byte Folded Spill
	addi	a2, s1, 2047
	addi	a2, a2, 1
	sw	a2, 116(sp)                     # 4-byte Folded Spill
	li	a2, 511
	sub	a2, a2, s6
	lui	t5, 524288
	addi	t5, t5, 1
	sw	t5, 36(sp)                      # 4-byte Folded Spill
	lui	t5, 32769
	addi	t5, t5, -1
	sw	t5, 112(sp)                     # 4-byte Folded Spill
	lui	t5, 208896
	addi	t5, t5, 1
	sw	t5, 108(sp)                     # 4-byte Folded Spill
	lui	t5, 8
	addi	t5, t5, -512
	sw	t5, 288(sp)                     # 4-byte Folded Spill
	li	t5, 31
	slli	t5, t5, 10
	sw	t5, 284(sp)                     # 4-byte Folded Spill
	add	a1, s1, a1
	add	s10, s1, a6
	add	t4, s1, t4
	add	a5, s1, a5
	slli	t3, t3, 2
	slli	t1, t1, 9
	slli	a2, a2, 1
	add	t3, a1, t3
	lw	a3, 340(sp)                     # 4-byte Folded Reload
	add	a6, a1, a3
	add	a3, a5, a3
	sw	a3, 92(sp)                      # 4-byte Folded Spill
	add	a5, a5, a0
	sw	a5, 316(sp)                     # 4-byte Folded Spill
	add	a1, a1, a0
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	add	s0, s10, a0
	sw	t4, 104(sp)                     # 4-byte Folded Spill
	add	a0, t4, a0
	sw	a0, 312(sp)                     # 4-byte Folded Spill
	add	t1, t1, s1
	andi	a2, a2, -32
	add	a2, t2, a2
	add	t2, s1, t2
	sw	t2, 80(sp)                      # 4-byte Folded Spill
	addi	t4, t1, 256
	add	a4, a4, s1
	addi	a0, a4, 568
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	addi	a0, a4, 512
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	add	a2, a2, s1
	addi	a0, a2, 32
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	andi	a0, s6, 12
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	sw	s6, 280(sp)                     # 4-byte Folded Spill
	or	t5, s6, ra
	csrr	a0, tmask
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	lui	s2, 2048
	li	s3, 56
	lui	s6, 1024
	sw	t6, 292(sp)                     # 4-byte Folded Spill
	addi	a0, t6, 48
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	sw	t3, 100(sp)                     # 4-byte Folded Spill
	addi	a0, t3, 64
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	sw	s10, 340(sp)                    # 4-byte Folded Spill
	sw	a6, 96(sp)                      # 4-byte Folded Spill
	sw	s0, 84(sp)                      # 4-byte Folded Spill
	sw	t4, 76(sp)                      # 4-byte Folded Spill
	sw	t5, 56(sp)                      # 4-byte Folded Spill
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_11 Depth 2
                                        #     Child Loop BB0_97 Depth 2
                                        #     Child Loop BB0_113 Depth 2
                                        #     Child Loop BB0_121 Depth 2
	lw	a1, 332(sp)                     # 4-byte Folded Reload
	lw	a3, 324(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	add	a1, a0, a1
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, a3, a2
	#NO_APP
	lw	t6, 292(sp)                     # 4-byte Folded Reload
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	lw	a4, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a4, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a3, a7
	#NO_APP
	#APP
	csrr	a3, tid
	#NO_APP
	#APP
	csrr	t3, ng
	#NO_APP
	srli	s1, a3, 1
	slli	a1, a3, 1
	lw	a2, 292(sp)                     # 4-byte Folded Reload
	sub	a4, a2, t3
	slli	a2, a3, 2
	andi	a1, a1, 2
	sw	a1, 300(sp)                     # 4-byte Folded Spill
	slli	a1, s1, 7
	andi	a2, a2, 4
	sw	a2, 304(sp)                     # 4-byte Folded Spill
	or	a2, a1, a2
	add	a5, t4, a2
	li	t2, -8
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
	lui	s11, 1046528
	lw	t1, 112(sp)                     # 4-byte Folded Reload
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a5)
	flw	fs9, -248(a5)
	flw	fs10, 0(a5)
	flw	fs11, 8(a5)
	or	a1, a4, s2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	addi	t2, t2, 8
	addi	a4, a4, 16
	addi	a5, a5, 16
	bltu	t2, s3, .LBB0_9
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	andi	a5, a3, 1
	slli	a1, a3, 4
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	sub	a3, a3, t3
	add	a4, t4, a2
	andi	a1, a1, -32
	sw	a5, 296(sp)                     # 4-byte Folded Spill
	slli	a2, a5, 2
	slli	a5, a1, 2
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	add	a1, a1, a5
	add	a1, a1, a2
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
	li	t2, -8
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
.LBB0_11:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a4)
	flw	fs9, -248(a4)
	flw	fs10, 0(a4)
	flw	fs11, 8(a4)
	or	a1, a3, s2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	addi	t2, t2, 8
	addi	a3, a3, 16
	addi	a4, a4, 16
	bltu	t2, s3, .LBB0_11
# %bb.12:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	add	a5, a1, a5
	add	a2, a5, a2
	fsw	ft0, 0(a2)
	fsw	ft2, 8(a2)
	fsw	ft4, 16(a2)
	fsw	ft6, 24(a2)
	fsw	ft1, 256(a2)
	fsw	ft3, 264(a2)
	fsw	ft5, 272(a2)
	fsw	ft7, 280(a2)
	fsw	fs0, 32(a2)
	fsw	fa0, 40(a2)
	fsw	fa2, 48(a2)
	fsw	fa4, 56(a2)
	fsw	fs1, 288(a2)
	fsw	fa1, 296(a2)
	fsw	fa3, 304(a2)
	fsw	fa5, 312(a2)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	slt	a2, t5, a0
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	lui	a3, 253952
	fmv.w.x	fa5, a3
	bnez	a2, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 0(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_14:                               # %join_stub375
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	slt	a2, a0, t5
	vx_split_n	a1, a2
	fmv.w.x	fa2, s11
	beqz	a2, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 4(a6)
	fmul.s	fa2, fa3, fa5
.LBB0_16:                               # %join_stub374
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	addi	a1, a0, 2
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 8(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_18:                               # %join_stub373
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa4, fa2
	vx_join	a1
	addi	a1, a0, 3
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 12(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_20:                               # %join_stub372
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 4
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 16(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_22:                               # %join_stub371
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, a0, 5
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 20(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_24:                               # %join_stub370
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 6
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 24(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_26:                               # %join_stub369
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, a0, 7
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 28(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_28:                               # %join_stub368
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 8
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 32(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_30:                               # %join_stub367
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, a0, 9
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 36(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_32:                               # %join_stub366
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 10
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 40(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_34:                               # %join_stub365
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, a0, 11
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 44(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_36:                               # %join_stub364
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 12
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 48(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_38:                               # %join_stub363
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, a0, 13
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 52(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_40:                               # %join_stub362
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 14
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 56(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_42:                               # %join_stub361
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, a0, 15
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 60(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_44:                               # %join_stub360
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 16
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 64(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_46:                               # %join_stub359
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, a0, 17
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 68(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_48:                               # %join_stub358
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 18
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 72(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_50:                               # %join_stub357
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, a0, 19
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 76(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_52:                               # %join_stub356
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 20
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 80(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_54:                               # %join_stub355
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, a0, 21
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 84(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_56:                               # %join_stub354
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 22
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 88(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_58:                               # %join_stub353
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, a0, 23
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 92(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_60:                               # %join_stub352
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 24
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 96(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_62:                               # %join_stub351
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, a0, 25
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 100(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_64:                               # %join_stub350
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 26
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 104(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_66:                               # %join_stub349
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, a0, 27
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 108(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_68:                               # %join_stub348
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 28
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 112(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_70:                               # %join_stub347
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, a0, 29
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, s11
	bnez	a2, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 116(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_72:                               # %join_stub346
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, a0, 30
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, s11
	bnez	a2, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 120(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_74:                               # %join_stub345
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa4, fa2, fa4
	vx_join	a1
	addi	a1, a0, 31
	slt	a2, t5, a1
	vx_split	a1, a2
	fmv.w.x	fa2, s11
	bnez	a2, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 124(a6)
	fmul.s	fa2, fa2, fa5
.LBB0_76:                               # %join_stub344
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	t3, 308(sp)                     # 4-byte Folded Spill
	fmax.s	fa4, fa4, fa3
	vx_join	a1
	fmax.s	fa4, fa4, fa2
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a2, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a3, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a4, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a5, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	t2, %pcrel_hi(.LCPI0_5)
	fsw	fa4, 0(s0)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a6, 328(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a6)
	flw	fa3, 0(s0)
.Lpcrel_hi6:
	auipc	t4, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t5, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	t6, %pcrel_hi(.LCPI0_8)
	fmax.s	fa4, fa4, fa3
	fsw	fa4, 0(s0)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fa3, 0(a6)
	flw	fa2, 0(s0)
.Lpcrel_hi9:
	auipc	s0, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	s2, %pcrel_hi(.LCPI0_10)
	lui	a6, 260096
	fmv.w.x	fa4, a6
	fsub.s	fa2, fa3, fa2
	feq.s	t3, fa2, fa2
	xori	t3, t3, 1
	vx_split	s3, t3
	lui	a6, 520192
	fmv.w.x	fa3, a6
	bnez	t3, .LBB0_90
# %bb.77:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a1)
	lui	a6, 522240
	fmv.w.x	fa1, a6
	flt.s	t3, fa0, fa2
	vx_split	s4, t3
	bnez	t3, .LBB0_89
# %bb.78:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	t3, fa2, fa1
	vx_split	s5, t3
	fmv.w.x	fa1, zero
	bnez	t3, .LBB0_88
# %bb.79:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a3)
	lui	a6, 258048
	fmv.w.x	fa1, a6
	fmul.s	fa0, fa2, fa0
	fmv.w.x	ft0, zero
	fle.s	t3, ft0, fa0
	xor	t3, t3, zero
	snez	t3, t3
	vx_split	s7, t3
	fmv.s	ft0, fa1
	bnez	t3, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a6, 782336
	fmv.w.x	ft0, a6
.LBB0_81:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(t2)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(t4)
	fcvt.w.s	s9, fa0, rtz
	fcvt.s.w	fa0, s9
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t5)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(s0)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s2)
	vx_join	s7
	slti	t3, s9, 128
	xori	t3, t3, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa4
	fmadd.s	fa2, fa2, fa1, fa4
	vx_split_n	s7, t3
	beqz	t3, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_6 Depth=1
	fmul.s	fa2, fa2, fa3
	fadd.s	fa1, fa2, fa2
	j	.LBB0_87
.LBB0_83:                               #   in Loop: Header=BB0_6 Depth=1
	slti	s8, s9, -126
	slli	s9, s9, 23
	vx_split_n	t3, s8
	beqz	s8, .LBB0_85
# %bb.84:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a6, 309248
	add	s9, s9, a6
	fmv.w.x	fa1, s9
	fmul.s	fa2, fa2, fa1
	lui	a6, 210944
	fmv.w.x	fa1, a6
	fmul.s	fa1, fa2, fa1
	j	.LBB0_86
.LBB0_85:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a6, 260096
	add	s9, s9, a6
	fmv.w.x	fa1, s9
	fmul.s	fa1, fa2, fa1
.LBB0_86:                               # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t3
.LBB0_87:                               # %join_stub330
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s7
.LBB0_88:                               # %join_stub331
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s5
.LBB0_89:                               # %join_stub332
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s4
	fmv.s	fa2, fa1
.LBB0_90:                               # %join_stub343
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s3
	lw	a6, 312(sp)                     # 4-byte Folded Reload
	fsw	fa2, 0(a6)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	csrr	s3, tmask
	lw	s4, 88(sp)                      # 4-byte Folded Reload
	lw	s5, 316(sp)                     # 4-byte Folded Reload
	lw	s7, 280(sp)                     # 4-byte Folded Reload
	j	.LBB0_97
.LBB0_91:                               #   in Loop: Header=BB0_97 Depth=2
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(t2)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(t4)
	fcvt.w.s	t3, fa0, rtz
	fcvt.s.w	fa0, t3
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t5)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(s0)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s2)
	vx_join	ra
	slti	s8, t3, 128
	xori	s8, s8, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa4
	fmadd.s	fa2, fa2, fa1, fa4
	vx_split_n	ra, s8
	beqz	s8, .LBB0_104
# %bb.92:                               #   in Loop: Header=BB0_97 Depth=2
	fmul.s	fa2, fa2, fa3
	fadd.s	fa1, fa2, fa2
.LBB0_93:                               # %join_stub334
                                        #   in Loop: Header=BB0_97 Depth=2
	vx_join	ra
	lw	ra, 336(sp)                     # 4-byte Folded Reload
.LBB0_94:                               # %join_stub335
                                        #   in Loop: Header=BB0_97 Depth=2
	vx_join	s11
	lui	s11, 1046528
.LBB0_95:                               # %join_stub336
                                        #   in Loop: Header=BB0_97 Depth=2
	vx_join	s10
	fmv.s	fa2, fa1
	lw	s10, 340(sp)                    # 4-byte Folded Reload
.LBB0_96:                               # %join_stub341
                                        #   in Loop: Header=BB0_97 Depth=2
	vx_join	s9
	fsw	fa2, 0(s5)
	sltiu	a6, s7, 496
	addi	s7, s7, 16
	addi	s5, s5, 64
	addi	s4, s4, 64
	xori	a6, a6, 1
	vx_pred_n	a6, s3
	bnez	a6, .LBB0_108
.LBB0_97:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	s8, s7, 31
	srli	t3, s7, 5
	or	s8, s8, a0
	or	s9, t3, ra
	slt	s8, s9, s8
	vx_split	s9, s8
	fmv.w.x	fa2, s11
	bnez	s8, .LBB0_99
# %bb.98:                               #   in Loop: Header=BB0_97 Depth=2
	flw	fa2, 0(s4)
	fmul.s	fa2, fa2, fa5
.LBB0_99:                               # %join_stub342
                                        #   in Loop: Header=BB0_97 Depth=2
	vx_join	s9
	slli	t3, t3, 2
	add	t3, s10, t3
	flw	fa1, 0(t3)
	fsub.s	fa2, fa2, fa1
	feq.s	t3, fa2, fa2
	xori	t3, t3, 1
	vx_split	s9, t3
	bnez	t3, .LBB0_96
# %bb.100:                              #   in Loop: Header=BB0_97 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	t3, fa1, fa2
	vx_split	s10, t3
	lui	a6, 522240
	fmv.w.x	fa1, a6
	bnez	t3, .LBB0_95
# %bb.101:                              #   in Loop: Header=BB0_97 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	t3, fa2, fa1
	vx_split	s11, t3
	fmv.w.x	fa1, zero
	bnez	t3, .LBB0_94
# %bb.102:                              #   in Loop: Header=BB0_97 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a3)
	fmv.w.x	ft0, zero
	fmul.s	fa0, fa2, fa1
	fle.s	t3, ft0, fa0
	lui	a6, 258048
	fmv.w.x	fa1, a6
	xor	t3, t3, zero
	snez	t3, t3
	vx_split	ra, t3
	fmv.s	ft0, fa1
	bnez	t3, .LBB0_91
# %bb.103:                              #   in Loop: Header=BB0_97 Depth=2
	lui	a6, 782336
	fmv.w.x	ft0, a6
	j	.LBB0_91
.LBB0_104:                              #   in Loop: Header=BB0_97 Depth=2
	slti	a6, t3, -126
	slli	t3, t3, 23
	vx_split_n	s8, a6
	beqz	a6, .LBB0_106
# %bb.105:                              #   in Loop: Header=BB0_97 Depth=2
	lui	a6, 309248
	add	t3, t3, a6
	fmv.w.x	fa1, t3
	fmul.s	fa2, fa2, fa1
	lui	a6, 210944
	fmv.w.x	fa1, a6
	fmul.s	fa1, fa2, fa1
	j	.LBB0_107
.LBB0_106:                              #   in Loop: Header=BB0_97 Depth=2
	lui	a6, 260096
	add	t3, t3, a6
	fmv.w.x	fa1, t3
	fmul.s	fa1, fa2, fa1
.LBB0_107:                              # %join_stub333
                                        #   in Loop: Header=BB0_97 Depth=2
	vx_join	s8
	j	.LBB0_93
.LBB0_108:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 268(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 264(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 260(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a1, 256(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 252(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 248(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 244(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 232(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 228(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 220(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 208(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 320(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 332(sp)                     # 4-byte Folded Reload
	lw	a3, 324(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_110
# %bb.109:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	add	a1, a0, a1
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, a3, a2
	#NO_APP
	lw	t6, 292(sp)                     # 4-byte Folded Reload
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	lw	a4, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a4, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_110:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a3, a7
	#NO_APP
	csrr	a1, tmask
	lw	a2, 316(sp)                     # 4-byte Folded Reload
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	lw	t6, 108(sp)                     # 4-byte Folded Reload
	lw	s0, 64(sp)                      # 4-byte Folded Reload
	lui	s2, 2048
	lui	s3, 817152
	li	s4, 126
	li	s5, 125
	li	s7, -1
	j	.LBB0_113
.LBB0_111:                              #   in Loop: Header=BB0_113 Depth=2
	slli	a6, t3, 18
	srli	a6, a6, 31
	add	t3, t3, t1
	add	a6, t3, a6
	srli	a6, a6, 13
	or	a4, a6, a4
.LBB0_112:                              # %join_stub340
                                        #   in Loop: Header=BB0_113 Depth=2
	vx_join	a5
	sh	a4, 0(a3)
	addi	a3, a3, 32
	addi	a2, a2, 64
	xor	a4, a3, s0
	seqz	a4, a4
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_120
.LBB0_113:                              #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 0(a2)
	slli	a5, a4, 1
	srli	a4, a4, 31
	srli	t3, a5, 1
	slli	a4, a4, 15
	add	a5, t3, s3
	srli	a5, a5, 24
	sltiu	a6, a5, 15
	vx_split	a5, a6
	bnez	a6, .LBB0_111
# %bb.114:                              #   in Loop: Header=BB0_113 Depth=2
	sltu	a6, t3, t6
	vx_split	t2, a6
	bnez	a6, .LBB0_119
# %bb.115:                              #   in Loop: Header=BB0_113 Depth=2
	srli	t5, t3, 23
	sltiu	a6, t5, 113
	vx_split_n	t4, a6
	beqz	a6, .LBB0_117
# %bb.116:                              #   in Loop: Header=BB0_113 Depth=2
	sub	a6, s4, t5
	slli	t3, t3, 9
	sub	t5, s5, t5
	srli	t3, t3, 9
	sll	t5, s7, t5
	or	t3, t3, s2
	not	t5, t5
	add	t5, t3, t5
	srl	t3, t3, a6
	andi	t3, t3, 1
	add	t3, t5, t3
	srl	a6, t3, a6
	or	a4, a6, a4
	j	.LBB0_118
.LBB0_117:                              #   in Loop: Header=BB0_113 Depth=2
	lui	a6, 522240
	sltu	a6, a6, t3
	slli	t3, t3, 10
	srli	t3, t3, 23
	lw	t5, 288(sp)                     # 4-byte Folded Reload
	or	t3, t3, t5
	czero.eqz	t3, t3, a6
	lw	t5, 284(sp)                     # 4-byte Folded Reload
	czero.nez	a6, t5, a6
	or	a4, a6, a4
	or	a4, t3, a4
.LBB0_118:                              # %join_stub337
                                        #   in Loop: Header=BB0_113 Depth=2
	vx_join	t4
.LBB0_119:                              # %join_stub338
                                        #   in Loop: Header=BB0_113 Depth=2
	vx_join	t2
	j	.LBB0_112
.LBB0_120:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	add	a1, s1, a1
	lw	a5, 300(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 1
	slli	s10, s1, 6
	slli	s1, s1, 8
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	lw	a3, 308(sp)                     # 4-byte Folded Reload
	sub	a6, a2, a3
	or	a3, s10, a5
	lw	t5, 140(sp)                     # 4-byte Folded Reload
	add	t3, t5, a5
	slli	a1, a1, 2
	lw	s2, 136(sp)                     # 4-byte Folded Reload
	add	t4, s2, a5
	lw	a4, 132(sp)                     # 4-byte Folded Reload
	add	s9, a4, a5
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	add	t1, a2, a5
	lw	a5, 124(sp)                     # 4-byte Folded Reload
	add	a5, a5, s10
	lw	t2, 304(sp)                     # 4-byte Folded Reload
	or	s11, s1, t2
	add	t3, t3, s10
	lw	t6, 104(sp)                     # 4-byte Folded Reload
	add	t6, t6, a1
	addi	s0, a3, 8
	addi	s4, a3, 128
	addi	t2, a3, 136
	add	s1, t4, s10
	add	s9, s9, s10
	add	s10, t1, s10
	lw	a1, 296(sp)                     # 4-byte Folded Reload
	add	a1, a5, a1
	lw	s8, 72(sp)                      # 4-byte Folded Reload
	add	s8, s8, s11
	lw	a3, 68(sp)                      # 4-byte Folded Reload
	add	s11, a3, s11
	add	s5, t5, s0
	add	t4, t5, s4
	add	t1, t5, t2
	add	s3, s2, s0
	add	ra, s2, s4
	add	a5, s2, t2
	add	s7, a4, s0
	add	t5, a4, s4
	add	a4, a4, t2
	add	s0, a2, s0
	add	s4, a2, s4
	add	t2, a2, t2
	slli	a1, a1, 2
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	add	a3, a3, a1
	li	s2, -16
	li	a2, 48
.LBB0_121:                              #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a3)
	flw	fs8, 0(t3)
	flw	fa4, 0(t6)
	flw	fa3, -56(s8)
	flw	fa1, -48(s8)
	flw	ft5, -40(s8)
	flw	ft7, -32(s8)
	flw	fa2, -560(s8)
	flw	fa0, -552(s8)
	flw	ft1, -544(s8)
	flw	ft3, -536(s8)
	flw	fa7, -528(s8)
	flw	ft8, -520(s8)
	flw	ft9, -512(s8)
	flw	ft10, -24(s8)
	flw	ft11, -16(s8)
	flw	fs2, -8(s8)
	flw	fs3, 0(s8)
	flw	fs4, 8(t6)
	flw	fs9, 0(s5)
	fmul.s	ft0, fa5, fa4
	fmul.s	ft2, fa4, fa2
	fmul.s	ft4, fa4, fa0
	fmul.s	ft6, fa4, ft1
	fmul.s	fs0, fa4, ft3
	fmul.s	fa0, fa4, fa7
	fmul.s	fa2, fa4, ft8
	fmul.s	fa4, fa4, ft9
	flw	fs10, 0(t4)
	flw	fs11, 0(t1)
	fmul.s	ft1, fa3, fs4
	fmul.s	ft3, fs4, fa1
	fmul.s	ft5, fs4, ft5
	fmul.s	ft7, fs4, ft7
	fmul.s	fs1, fs4, ft10
	fmul.s	fa1, fs4, ft11
	fmul.s	fa3, fs4, fs2
	fmul.s	fa5, fs4, fs3
	addi	a1, a6, -48
	or	a1, a1, s6
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(s1)
	flw	fs9, 0(s3)
	flw	fs10, 0(ra)
	flw	fs11, 0(a5)
	addi	a1, a6, -32
	or	a1, a1, s6
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(s9)
	flw	fs9, 0(s7)
	flw	fs10, 0(t5)
	flw	fs11, 0(a4)
	addi	a1, a6, -16
	or	a1, a1, s6
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(s10)
	flw	fs9, 0(s0)
	flw	fs10, 0(s4)
	flw	fs11, 0(t2)
	or	a1, a6, s6
	addi	s2, s2, 16
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	fsw	ft0, -512(s11)
	fsw	ft2, -504(s11)
	fsw	ft4, -496(s11)
	fsw	ft6, -488(s11)
	fsw	ft1, 0(s11)
	fsw	ft3, 8(s11)
	fsw	ft5, 16(s11)
	fsw	ft7, 24(s11)
	fsw	fs0, -480(s11)
	fsw	fa0, -472(s11)
	fsw	fa2, -464(s11)
	fsw	fa4, -456(s11)
	fsw	fs1, 32(s11)
	fsw	fa1, 40(s11)
	fsw	fa3, 48(s11)
	fsw	fa5, 56(s11)
	addi	a3, a3, 64
	addi	s8, s8, 64
	addi	a6, a6, 1024
	addi	s11, s11, 64
	bltu	s2, a2, .LBB0_121
# %bb.122:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a2, 276(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 320(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a3, 144(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	s0, 84(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(s0)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fa5, 0(a3)
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	addi	a0, a0, 32
	lw	a1, 272(sp)                     # 4-byte Folded Reload
	slt	a1, a0, a1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	vx_pred	a1, a2
	lw	ra, 336(sp)                     # 4-byte Folded Reload
	lw	s10, 340(sp)                    # 4-byte Folded Reload
	lw	a6, 96(sp)                      # 4-byte Folded Reload
	lw	t4, 76(sp)                      # 4-byte Folded Reload
	lw	t5, 56(sp)                      # 4-byte Folded Reload
	lui	s2, 2048
	li	s3, 56
	bnez	a1, .LBB0_6
# %bb.123:                              # %.loopexit.loopexit
	lw	s6, 280(sp)                     # 4-byte Folded Reload
	lw	t3, 12(sp)                      # 4-byte Folded Reload
	lw	a2, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	t5, 0(sp)                       # 4-byte Folded Reload
	lw	t0, 28(sp)                      # 4-byte Folded Reload
	j	.LBB0_125
.LBB0_124:
	slli	t0, s0, 6
.LBB0_125:                              # %.loopexit
	slli	a1, a2, 15
	lw	a0, 16(sp)                      # 4-byte Folded Reload
	add	a0, s1, a0
	add	a1, t3, a1
	csrr	a2, tmask
	j	.LBB0_127
.LBB0_126:                              # %join_stub339
                                        #   in Loop: Header=BB0_127 Depth=1
	vx_join	a3
	sltiu	a3, s6, 1008
	addi	s6, s6, 16
	addi	a0, a0, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_129
.LBB0_127:                              # =>This Inner Loop Header: Depth=1
	srli	a5, s6, 6
	andi	a3, s6, 63
	or	a6, a5, ra
	or	a4, a3, t0
	slti	a3, a6, 128
	slti	a7, a4, 64
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_126
# %bb.128:                              #   in Loop: Header=BB0_127 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 8
	add	a5, t5, a5
	flw	fa5, 0(a0)
	flw	fa4, 0(a5)
	add	a6, a1, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_126
.LBB0_129:
	lw	ra, 540(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 544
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
