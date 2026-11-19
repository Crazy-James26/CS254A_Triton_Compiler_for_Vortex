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
	lw	t1, 24(a0)
	sw	a1, 368(sp)
	sw	a2, 364(sp)
	sw	a3, 360(sp)
	sw	t1, 356(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 352(sp)
	#APP
	csrr	t2, 3287
	#NO_APP
	sw	t2, 348(sp)
	#APP
	csrr	a1, 3288
	#NO_APP
	sw	a1, 344(sp)
	#APP
	csrr	ra, 3283
	#NO_APP
	#APP
	csrr	s2, 3295
	#NO_APP
	#APP
	csrr	s6, 3282
	#NO_APP
	#APP
	csrr	s7, 3280
	#NO_APP
	#APP
	csrr	a2, 3281
	#NO_APP
	slli	a3, t2, 7
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	addi	t3, s7, 256
	slli	s11, a0, 4
	slli	t5, t3, 4
	sw	a2, 332(sp)                     # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	li	a0, 0
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	add	a3, a3, s11
	lui	a4, 524288
	addi	a4, a4, 1
	#APP
	.insn r 11, 6, 0, a4, t3, a4
	#NO_APP
	mv	t6, s2
	#APP
	.insn r4 43, 0, 0, t6, t5, a0, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a3, 1
	#APP
	.insn r 11, 4, 0, zero, t3, s6
	#NO_APP
	slli	a0, ra, 2
	li	a4, 1023
	slli	a3, a3, 11
	sub	a4, a4, ra
	add	a2, a0, a3
	srli	a5, a4, 4
	add	a4, s2, a2
	slli	a5, a5, 6
	add	a6, a2, s2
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
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	add	a7, s2, a0
	li	a4, 3
	lui	a6, 1046528
	lui	a5, 2
	slli	a4, a4, 11
	addi	a5, a5, -1984
	add	a4, a7, a4
	add	t4, s2, a5
	sw	a4, 328(sp)                     # 4-byte Folded Spill
	sw	a6, 0(a4)
	add	a4, t4, a0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	sw	a4, 276(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	addi	t0, s11, 16
	bgtz	t0, .LBB0_5
	j	.LBB0_121
.LBB0_5:
	sw	a2, 4(sp)                       # 4-byte Folded Spill
	sw	t4, 8(sp)                       # 4-byte Folded Spill
	sw	t3, 324(sp)                     # 4-byte Folded Spill
	sw	t2, 16(sp)                      # 4-byte Folded Spill
	sw	t1, 20(sp)                      # 4-byte Folded Spill
	sw	zero, 36(sp)                    # 4-byte Folded Spill
	slti	t1, t0, 128
	li	t2, 128
	lui	a5, 3
	slli	a4, ra, 7
	czero.nez	t2, t2, t1
	czero.eqz	t1, t0, t1
	add	t0, s2, a4
	addi	t3, a5, 260
	addi	t4, a5, 264
	sw	a1, 340(sp)                     # 4-byte Folded Spill
	mv	a1, t5
	addi	t5, a5, 268
	addi	t6, a5, 272
	addi	s0, a5, 276
	addi	s1, a5, 280
	addi	a2, a5, 284
	addi	s3, a5, 288
	addi	s4, a5, 292
	addi	s5, a5, 296
	addi	s8, a5, 300
	addi	s9, a5, 304
	addi	s10, a5, 308
	sw	s11, 284(sp)                    # 4-byte Folded Spill
	addi	s11, a5, 312
	sw	ra, 280(sp)                     # 4-byte Folded Spill
	addi	ra, a5, 316
	addi	a6, a5, 320
	or	t1, t1, t2
	sw	t1, 272(sp)                     # 4-byte Folded Spill
	addi	t1, a5, 324
	add	t3, t0, t3
	sw	t3, 268(sp)                     # 4-byte Folded Spill
	add	t4, t0, t4
	sw	t4, 264(sp)                     # 4-byte Folded Spill
	add	t5, t0, t5
	sw	t5, 260(sp)                     # 4-byte Folded Spill
	add	t6, t0, t6
	sw	t6, 256(sp)                     # 4-byte Folded Spill
	add	s0, t0, s0
	sw	s0, 252(sp)                     # 4-byte Folded Spill
	add	s1, t0, s1
	sw	s1, 248(sp)                     # 4-byte Folded Spill
	add	a2, t0, a2
	sw	a2, 244(sp)                     # 4-byte Folded Spill
	add	s3, t0, s3
	sw	s3, 240(sp)                     # 4-byte Folded Spill
	add	s4, t0, s4
	sw	s4, 236(sp)                     # 4-byte Folded Spill
	add	s5, t0, s5
	sw	s5, 232(sp)                     # 4-byte Folded Spill
	add	s8, t0, s8
	sw	s8, 228(sp)                     # 4-byte Folded Spill
	add	s9, t0, s9
	sw	s9, 224(sp)                     # 4-byte Folded Spill
	add	s10, t0, s10
	sw	s10, 220(sp)                    # 4-byte Folded Spill
	add	s11, t0, s11
	sw	s11, 216(sp)                    # 4-byte Folded Spill
	lw	s11, 284(sp)                    # 4-byte Folded Reload
	add	ra, t0, ra
	sw	ra, 212(sp)                     # 4-byte Folded Spill
	lw	ra, 280(sp)                     # 4-byte Folded Reload
	add	a6, t0, a6
	sw	a6, 208(sp)                     # 4-byte Folded Spill
	add	t1, t0, t1
	sw	t1, 204(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 328
	add	a6, t0, a6
	sw	a6, 200(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 332
	add	a6, t0, a6
	sw	a6, 196(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 336
	add	a6, t0, a6
	sw	a6, 192(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 340
	add	a6, t0, a6
	sw	a6, 188(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 344
	add	a6, t0, a6
	sw	a6, 184(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 348
	add	a6, t0, a6
	sw	a6, 180(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 352
	add	a6, t0, a6
	sw	a6, 176(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 356
	add	a6, t0, a6
	sw	a6, 172(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 360
	add	a6, t0, a6
	sw	a6, 168(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 364
	add	a6, t0, a6
	sw	a6, 164(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 368
	add	a6, t0, a6
	sw	a6, 160(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 372
	add	a6, t0, a6
	sw	a6, 156(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 376
	add	a6, t0, a6
	sw	a6, 152(sp)                     # 4-byte Folded Spill
	addi	a6, a5, 380
	add	a6, t0, a6
	sw	a6, 148(sp)                     # 4-byte Folded Spill
	lui	a6, 4
	addi	t0, a6, -1792
	add	t0, a7, t0
	sw	t0, 320(sp)                     # 4-byte Folded Spill
	addi	t0, a6, -704
	add	a7, a7, t0
	sw	a7, 144(sp)                     # 4-byte Folded Spill
	slli	a7, ra, 28
	srli	a7, a7, 30
	slli	t0, a7, 10
	add	a3, a3, t0
	slli	t0, ra, 5
	andi	t1, t0, 384
	addi	t2, a6, -1728
	addi	t3, a6, -1712
	addi	t4, a6, -1696
	addi	a6, a6, -1680
	slli	t0, ra, 1
	add	t0, t0, t2
	slli	t5, t1, 1
	add	t5, s2, t5
	add	t2, t5, t2
	sw	t2, 140(sp)                     # 4-byte Folded Spill
	add	t3, t5, t3
	sw	t3, 136(sp)                     # 4-byte Folded Spill
	add	t4, t5, t4
	sw	t4, 132(sp)                     # 4-byte Folded Spill
	add	a6, t5, a6
	sw	a6, 128(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 1
	sw	a2, 28(sp)                      # 4-byte Folded Spill
	addi	a2, a1, 2
	sw	a2, 24(sp)                      # 4-byte Folded Spill
	lw	a1, 340(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 6
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	lui	a2, 2
	addi	a1, a2, -1920
	addi	a2, a2, 128
	fmv.w.x	fs2, zero
	add	t4, s2, a1
	slli	a1, ra, 6
	andi	a1, a1, 768
	sw	a1, 124(sp)                     # 4-byte Folded Spill
	addi	a1, a5, -1920
	addi	a6, a5, 128
	addi	t2, a5, 192
	addi	a5, a5, 256
	add	a2, s2, a2
	sw	a2, 120(sp)                     # 4-byte Folded Spill
	addi	a2, s2, 2047
	addi	a2, a2, 1
	sw	a2, 116(sp)                     # 4-byte Folded Spill
	li	a2, 511
	sub	a2, a2, ra
	lui	t3, 524288
	addi	t3, t3, 1
	sw	t3, 40(sp)                      # 4-byte Folded Spill
	lui	t3, 32769
	addi	t3, t3, -1
	sw	t3, 112(sp)                     # 4-byte Folded Spill
	lui	t3, 208896
	addi	t3, t3, 1
	sw	t3, 108(sp)                     # 4-byte Folded Spill
	add	a1, s2, a1
	add	s9, s2, a6
	add	t2, s2, t2
	add	a5, s2, a5
	slli	t1, t1, 2
	slli	a7, a7, 9
	slli	a2, a2, 1
	add	t1, a1, t1
	add	a6, a1, a4
	add	a4, a5, a4
	sw	a4, 92(sp)                      # 4-byte Folded Spill
	add	a5, a5, a0
	sw	a5, 316(sp)                     # 4-byte Folded Spill
	add	a1, a1, a0
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	add	t3, s9, a0
	sw	t2, 104(sp)                     # 4-byte Folded Spill
	add	a0, t2, a0
	sw	a0, 312(sp)                     # 4-byte Folded Spill
	add	a7, a7, s2
	andi	a2, a2, -32
	add	a2, t0, a2
	add	t0, s2, t0
	sw	t0, 80(sp)                      # 4-byte Folded Spill
	addi	a7, a7, 256
	add	a3, a3, s2
	addi	a0, a3, 568
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	addi	a0, a3, 512
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	sw	s2, 12(sp)                      # 4-byte Folded Spill
	add	a2, a2, s2
	addi	a0, a2, 32
	sw	a0, 340(sp)                     # 4-byte Folded Spill
	andi	a0, ra, 12
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	or	t0, ra, s11
	csrr	a0, tmask
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	lui	t2, 2048
	li	t5, 56
	lui	s8, 1024
	lui	s2, 522240
	sw	t4, 288(sp)                     # 4-byte Folded Spill
	addi	a0, t4, 48
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	sw	t1, 100(sp)                     # 4-byte Folded Spill
	addi	a0, t1, 64
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	lw	s10, 36(sp)                     # 4-byte Folded Reload
	sw	s9, 336(sp)                     # 4-byte Folded Spill
	sw	a6, 96(sp)                      # 4-byte Folded Spill
	sw	t3, 84(sp)                      # 4-byte Folded Spill
	sw	a7, 76(sp)                      # 4-byte Folded Spill
	sw	t0, 60(sp)                      # 4-byte Folded Spill
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_11 Depth 2
                                        #     Child Loop BB0_97 Depth 2
                                        #     Child Loop BB0_113 Depth 2
                                        #     Child Loop BB0_118 Depth 2
	lw	a0, 332(sp)                     # 4-byte Folded Reload
	lw	a2, 324(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	add	a0, s10, a0
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a2, a1
	#NO_APP
	lw	t6, 288(sp)                     # 4-byte Folded Reload
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a2, s6
	#NO_APP
	#APP
	csrr	a2, tid
	#NO_APP
	#APP
	csrr	s0, ng
	#NO_APP
	srli	a4, a2, 1
	slli	a0, a2, 1
	lw	a1, 288(sp)                     # 4-byte Folded Reload
	sub	a3, a1, s0
	slli	a1, a2, 2
	andi	a0, a0, 2
	sw	a0, 296(sp)                     # 4-byte Folded Spill
	sw	a4, 300(sp)                     # 4-byte Folded Spill
	slli	a0, a4, 7
	andi	a1, a1, 4
	sw	a1, 304(sp)                     # 4-byte Folded Spill
	or	a0, a0, a1
	add	a4, a7, a0
	li	a5, -8
	fmv.s	ft0, fs2
	fmv.s	ft1, fs2
	fmv.s	ft2, fs2
	fmv.s	ft3, fs2
	fmv.s	ft4, fs2
	fmv.s	ft5, fs2
	fmv.s	ft6, fs2
	fmv.s	ft7, fs2
	fmv.s	fs0, fs2
	fmv.s	fs1, fs2
	fmv.s	fa0, fs2
	fmv.s	fa1, fs2
	fmv.s	fa2, fs2
	fmv.s	fa3, fs2
	fmv.s	fa4, fs2
	fmv.s	fa5, fs2
	lui	s5, 1046528
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a4)
	flw	fs9, -248(a4)
	flw	fs10, 0(a4)
	flw	fs11, 8(a4)
	or	a1, a3, t2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	addi	a5, a5, 8
	addi	a3, a3, 16
	addi	a4, a4, 16
	bltu	a5, t5, .LBB0_9
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	andi	a4, a2, 1
	slli	a1, a2, 4
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	sub	a2, a2, s0
	add	a3, a7, a0
	andi	a1, a1, -32
	sw	a4, 292(sp)                     # 4-byte Folded Spill
	slli	a0, a4, 2
	slli	a4, a1, 2
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	add	a1, a1, a4
	add	a1, a1, a0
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
	li	a5, -8
	fmv.s	ft0, fs2
	fmv.s	ft1, fs2
	fmv.s	ft2, fs2
	fmv.s	ft3, fs2
	fmv.s	ft4, fs2
	fmv.s	ft5, fs2
	fmv.s	ft6, fs2
	fmv.s	ft7, fs2
	fmv.s	fs0, fs2
	fmv.s	fs1, fs2
	fmv.s	fa0, fs2
	fmv.s	fa1, fs2
	fmv.s	fa2, fs2
	fmv.s	fa3, fs2
	fmv.s	fa4, fs2
	fmv.s	fa5, fs2
.LBB0_11:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a3)
	flw	fs9, -248(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a2, t2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	addi	a5, a5, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a5, t5, .LBB0_11
# %bb.12:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	add	a4, a1, a4
	add	a0, a4, a0
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 256(a0)
	fsw	ft3, 264(a0)
	fsw	ft5, 272(a0)
	fsw	ft7, 280(a0)
	fsw	fs0, 32(a0)
	fsw	fa0, 40(a0)
	fsw	fa2, 48(a0)
	fsw	fa4, 56(a0)
	fsw	fs1, 288(a0)
	fsw	fa1, 296(a0)
	fsw	fa3, 304(a0)
	fsw	fa5, 312(a0)
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	slt	a1, t0, s10
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	lui	a2, 253952
	fmv.w.x	fa5, a2
	bnez	a1, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 0(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_14:                               # %join_stub373
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	slt	a1, s10, t0
	vx_split_n	a0, a1
	fmv.w.x	fa2, s5
	beqz	a1, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 4(a6)
	fmul.s	fa2, fa3, fa5
.LBB0_16:                               # %join_stub372
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	addi	a0, s10, 2
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 8(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_18:                               # %join_stub371
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa4, fa2
	vx_join	a0
	addi	a0, s10, 3
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 12(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_20:                               # %join_stub370
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 4
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 16(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_22:                               # %join_stub369
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s10, 5
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 20(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_24:                               # %join_stub368
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 6
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 24(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_26:                               # %join_stub367
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s10, 7
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 28(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_28:                               # %join_stub366
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 8
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 32(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_30:                               # %join_stub365
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s10, 9
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 36(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_32:                               # %join_stub364
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 10
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 40(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_34:                               # %join_stub363
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s10, 11
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 44(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_36:                               # %join_stub362
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 12
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 48(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_38:                               # %join_stub361
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s10, 13
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 52(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_40:                               # %join_stub360
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 14
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 56(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_42:                               # %join_stub359
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s10, 15
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 60(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_44:                               # %join_stub358
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 16
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 64(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_46:                               # %join_stub357
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s10, 17
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 68(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_48:                               # %join_stub356
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 18
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 72(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_50:                               # %join_stub355
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s10, 19
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 76(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_52:                               # %join_stub354
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 20
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 80(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_54:                               # %join_stub353
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s10, 21
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 84(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_56:                               # %join_stub352
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 22
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 88(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_58:                               # %join_stub351
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s10, 23
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 92(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_60:                               # %join_stub350
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 24
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 96(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_62:                               # %join_stub349
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s10, 25
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 100(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_64:                               # %join_stub348
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 26
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 104(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_66:                               # %join_stub347
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s10, 27
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 108(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_68:                               # %join_stub346
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 28
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 112(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_70:                               # %join_stub345
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s10, 29
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, 116(a6)
	fmul.s	fa4, fa4, fa5
.LBB0_72:                               # %join_stub344
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s10, 30
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 120(a6)
	fmul.s	fa3, fa3, fa5
.LBB0_74:                               # %join_stub343
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa4, fa2, fa4
	vx_join	a0
	addi	a0, s10, 31
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.w.x	fa2, s5
	bnez	a1, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, 124(a6)
	fmul.s	fa2, fa2, fa5
.LBB0_76:                               # %join_stub342
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa4, fa4, fa3
	vx_join	a0
	fmax.s	fa4, fa4, fa2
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
.Lpcrel_hi5:
	auipc	a5, %pcrel_hi(.LCPI0_5)
	fsw	fa4, 0(t3)
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	t1, 328(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(t1)
	flw	fa3, 0(t3)
.Lpcrel_hi6:
	auipc	a6, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	a7, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	t0, %pcrel_hi(.LCPI0_8)
	fmax.s	fa4, fa4, fa3
	fsw	fa4, 0(t3)
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fa3, 0(t1)
	flw	fa2, 0(t3)
.Lpcrel_hi9:
	auipc	t1, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t2, %pcrel_hi(.LCPI0_10)
	lui	t3, 260096
	fmv.w.x	fa4, t3
	fsub.s	fa2, fa3, fa2
	feq.s	t3, fa2, fa2
	xori	t4, t3, 1
	vx_split	t3, t4
	lui	t5, 520192
	fmv.w.x	fa3, t5
	bnez	t4, .LBB0_90
# %bb.77:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmv.w.x	fa1, s2
	flt.s	t5, fa0, fa2
	vx_split	t4, t5
	bnez	t5, .LBB0_89
# %bb.78:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	t6, fa2, fa1
	vx_split	t5, t6
	fmv.w.x	fa1, zero
	bnez	t6, .LBB0_88
# %bb.79:                               #   in Loop: Header=BB0_6 Depth=1
	mv	s4, s0
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a2)
	lui	t6, 258048
	fmv.w.x	fa1, t6
	fmul.s	fa0, fa2, fa0
	fmv.w.x	ft0, zero
	fle.s	t6, ft0, fa0
	xor	t6, t6, zero
	snez	s0, t6
	vx_split	t6, s0
	fmv.s	ft0, fa1
	bnez	s0, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_6 Depth=1
	lui	s0, 782336
	fmv.w.x	ft0, s0
.LBB0_81:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a4)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s0, fa0, rtz
	fcvt.s.w	fa0, s0
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(a7)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t2)
	vx_join	t6
	slti	t6, s0, 128
	xori	s1, t6, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa4
	fmadd.s	fa2, fa2, fa1, fa4
	vx_split_n	t6, s1
	beqz	s1, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_6 Depth=1
	fmul.s	fa2, fa2, fa3
	fadd.s	fa1, fa2, fa2
	j	.LBB0_87
.LBB0_83:                               #   in Loop: Header=BB0_6 Depth=1
	slti	s3, s0, -126
	slli	s1, s0, 23
	vx_split_n	s0, s3
	beqz	s3, .LBB0_85
# %bb.84:                               #   in Loop: Header=BB0_6 Depth=1
	lui	s3, 309248
	add	s1, s1, s3
	fmv.w.x	fa1, s1
	fmul.s	fa2, fa2, fa1
	lui	s1, 210944
	fmv.w.x	fa1, s1
	fmul.s	fa1, fa2, fa1
	j	.LBB0_86
.LBB0_85:                               #   in Loop: Header=BB0_6 Depth=1
	lui	s3, 260096
	add	s1, s1, s3
	fmv.w.x	fa1, s1
	fmul.s	fa1, fa2, fa1
.LBB0_86:                               # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s0
.LBB0_87:                               # %join_stub329
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t6
	mv	s0, s4
.LBB0_88:                               # %join_stub330
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t5
.LBB0_89:                               # %join_stub331
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t4
	fmv.s	fa2, fa1
.LBB0_90:                               # %join_stub341
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	s0, 308(sp)                     # 4-byte Folded Spill
	vx_join	t3
	lw	t3, 312(sp)                     # 4-byte Folded Reload
	fsw	fa2, 0(t3)
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	csrr	t3, tmask
	lw	t4, 88(sp)                      # 4-byte Folded Reload
	lw	t5, 316(sp)                     # 4-byte Folded Reload
	mv	t6, ra
	j	.LBB0_97
.LBB0_91:                               #   in Loop: Header=BB0_97 Depth=2
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a4)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s5, fa0, rtz
	fcvt.s.w	fa0, s5
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(a7)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t2)
	vx_join	s4
	slti	s4, s5, 128
	xori	s9, s4, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa4
	fmadd.s	fa2, fa2, fa1, fa4
	vx_split_n	s4, s9
	beqz	s9, .LBB0_104
# %bb.92:                               #   in Loop: Header=BB0_97 Depth=2
	fmul.s	fa2, fa2, fa3
	fadd.s	fa1, fa2, fa2
	lui	s5, 1046528
	lw	s9, 336(sp)                     # 4-byte Folded Reload
.LBB0_93:                               # %join_stub333
                                        #   in Loop: Header=BB0_97 Depth=2
	vx_join	s4
.LBB0_94:                               # %join_stub334
                                        #   in Loop: Header=BB0_97 Depth=2
	vx_join	s3
.LBB0_95:                               # %join_stub335
                                        #   in Loop: Header=BB0_97 Depth=2
	vx_join	s1
	fmv.s	fa2, fa1
.LBB0_96:                               # %join_stub339
                                        #   in Loop: Header=BB0_97 Depth=2
	vx_join	s0
	fsw	fa2, 0(t5)
	sltiu	s0, t6, 496
	addi	t6, t6, 16
	addi	t5, t5, 64
	addi	t4, t4, 64
	xori	s0, s0, 1
	vx_pred_n	s0, t3
	bnez	s0, .LBB0_108
.LBB0_97:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	s1, t6, 31
	srli	s0, t6, 5
	or	s1, s1, s10
	or	s3, s0, s11
	slt	s3, s3, s1
	vx_split	s1, s3
	fmv.w.x	fa2, s5
	bnez	s3, .LBB0_99
# %bb.98:                               #   in Loop: Header=BB0_97 Depth=2
	flw	fa2, 0(t4)
	fmul.s	fa2, fa2, fa5
.LBB0_99:                               # %join_stub340
                                        #   in Loop: Header=BB0_97 Depth=2
	vx_join	s1
	slli	s0, s0, 2
	add	s0, s9, s0
	flw	fa1, 0(s0)
	fsub.s	fa2, fa2, fa1
	feq.s	s0, fa2, fa2
	xori	s1, s0, 1
	vx_split	s0, s1
	bnez	s1, .LBB0_96
# %bb.100:                              #   in Loop: Header=BB0_97 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	s3, fa1, fa2
	vx_split	s1, s3
	fmv.w.x	fa1, s2
	bnez	s3, .LBB0_95
# %bb.101:                              #   in Loop: Header=BB0_97 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	s4, fa2, fa1
	vx_split	s3, s4
	fmv.w.x	fa1, zero
	bnez	s4, .LBB0_94
# %bb.102:                              #   in Loop: Header=BB0_97 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a2)
	fmv.w.x	ft0, zero
	fmul.s	fa0, fa2, fa1
	fle.s	s4, ft0, fa0
	lui	s5, 258048
	fmv.w.x	fa1, s5
	xor	s4, s4, zero
	snez	s5, s4
	vx_split	s4, s5
	fmv.s	ft0, fa1
	bnez	s5, .LBB0_91
# %bb.103:                              #   in Loop: Header=BB0_97 Depth=2
	lui	s5, 782336
	fmv.w.x	ft0, s5
	j	.LBB0_91
.LBB0_104:                              #   in Loop: Header=BB0_97 Depth=2
	slti	s11, s5, -126
	slli	s9, s5, 23
	vx_split_n	s5, s11
	beqz	s11, .LBB0_106
# %bb.105:                              #   in Loop: Header=BB0_97 Depth=2
	lui	s11, 309248
	add	s9, s9, s11
	fmv.w.x	fa1, s9
	fmul.s	fa2, fa2, fa1
	lui	s9, 210944
	fmv.w.x	fa1, s9
	fmul.s	fa1, fa2, fa1
	lw	s11, 284(sp)                    # 4-byte Folded Reload
	j	.LBB0_107
.LBB0_106:                              #   in Loop: Header=BB0_97 Depth=2
	lui	s11, 260096
	add	s9, s9, s11
	fmv.w.x	fa1, s9
	fmul.s	fa1, fa2, fa1
	lw	s11, 284(sp)                    # 4-byte Folded Reload
.LBB0_107:                              # %join_stub332
                                        #   in Loop: Header=BB0_97 Depth=2
	vx_join	s5
	lui	s5, 1046528
	lw	s9, 336(sp)                     # 4-byte Folded Reload
	j	.LBB0_93
.LBB0_108:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 264(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 256(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 208(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 320(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a0, 332(sp)                     # 4-byte Folded Reload
	lw	a2, 324(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_110
# %bb.109:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	add	a0, s10, a0
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a2, a1
	#NO_APP
	lw	t6, 288(sp)                     # 4-byte Folded Reload
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_110:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a2, s6
	#NO_APP
	csrr	s0, tmask
	lw	s1, 316(sp)                     # 4-byte Folded Reload
	lw	s3, 80(sp)                      # 4-byte Folded Reload
	lw	s9, 112(sp)                     # 4-byte Folded Reload
	lw	s11, 108(sp)                    # 4-byte Folded Reload
	lw	a3, 340(sp)                     # 4-byte Folded Reload
	lui	a4, 817152
	j	.LBB0_113
.LBB0_111:                              #   in Loop: Header=BB0_113 Depth=2
	slli	a2, a1, 18
	srli	a2, a2, 31
	add	a1, a1, s9
	add	a1, a1, a2
	srli	a1, a1, 13
	or	a0, a1, a0
.LBB0_112:                              # %join_stub338
                                        #   in Loop: Header=BB0_113 Depth=2
	vx_join	s4
	sh	a0, 0(s3)
	addi	s3, s3, 32
	addi	s1, s1, 64
	xor	a0, s3, a3
	seqz	a0, a0
	vx_pred_n	a0, s0
	bnez	a0, .LBB0_117
.LBB0_113:                              #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s1)
	fmv.x.w	a0, fa0
	slli	a1, a0, 1
	srli	a0, a0, 31
	srli	a1, a1, 1
	slli	a0, a0, 15
	add	a2, a1, a4
	srli	a2, a2, 24
	sltiu	a2, a2, 15
	vx_split	s4, a2
	bnez	a2, .LBB0_111
# %bb.114:                              #   in Loop: Header=BB0_113 Depth=2
	sltu	a1, a1, s11
	vx_split	s5, a1
	bnez	a1, .LBB0_116
# %bb.115:                              #   in Loop: Header=BB0_113 Depth=2
	call	__truncsfhf2
	lui	a4, 817152
	lw	a3, 340(sp)                     # 4-byte Folded Reload
	fmv.x.w	a0, fa0
.LBB0_116:                              # %join_stub336
                                        #   in Loop: Header=BB0_113 Depth=2
	vx_join	s5
	j	.LBB0_112
.LBB0_117:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	lw	a3, 300(sp)                     # 4-byte Folded Reload
	add	a1, a3, a1
	lw	a2, 296(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 1
	slli	a6, a3, 6
	slli	a3, a3, 8
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	lw	a4, 308(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a4
	or	a4, a6, a2
	lw	t4, 140(sp)                     # 4-byte Folded Reload
	add	a5, t4, a2
	slli	a1, a1, 2
	lw	t6, 136(sp)                     # 4-byte Folded Reload
	add	a7, t6, a2
	lw	s3, 132(sp)                     # 4-byte Folded Reload
	add	t0, s3, a2
	lw	s0, 128(sp)                     # 4-byte Folded Reload
	add	t1, s0, a2
	lw	t2, 124(sp)                     # 4-byte Folded Reload
	add	t2, t2, a6
	lw	a2, 304(sp)                     # 4-byte Folded Reload
	or	t3, a3, a2
	add	a2, a5, a6
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	add	a3, a3, a1
	addi	s5, a4, 8
	addi	s4, a4, 128
	addi	s9, a4, 136
	add	a4, a7, a6
	add	a5, t0, a6
	add	a6, t1, a6
	lw	a1, 292(sp)                     # 4-byte Folded Reload
	add	a1, t2, a1
	lw	a7, 72(sp)                      # 4-byte Folded Reload
	add	a7, a7, t3
	lw	t0, 68(sp)                      # 4-byte Folded Reload
	add	t0, t0, t3
	add	t1, t4, s5
	add	t2, t4, s4
	add	t3, t4, s9
	add	t4, t6, s5
	add	t5, t6, s4
	add	t6, t6, s9
	add	ra, s3, s5
	add	s1, s3, s4
	add	s3, s3, s9
	add	s5, s0, s5
	add	s4, s0, s4
	add	s9, s0, s9
	slli	a1, a1, 2
	lw	s0, 116(sp)                     # 4-byte Folded Reload
	add	s0, s0, a1
	li	s11, -16
	li	s2, 48
.LBB0_118:                              #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(s0)
	flw	fs8, 0(a2)
	flw	fa4, 0(a3)
	flw	fa3, -56(a7)
	flw	fa1, -48(a7)
	flw	ft5, -40(a7)
	flw	ft7, -32(a7)
	flw	fa2, -560(a7)
	flw	fa0, -552(a7)
	flw	ft1, -544(a7)
	flw	ft3, -536(a7)
	flw	fa6, -528(a7)
	flw	fa7, -520(a7)
	flw	ft8, -512(a7)
	flw	ft9, -24(a7)
	flw	ft10, -16(a7)
	flw	ft11, -8(a7)
	flw	fs3, 0(a7)
	flw	fs4, 8(a3)
	flw	fs9, 0(t1)
	fmul.s	ft0, fa5, fa4
	fmul.s	ft2, fa4, fa2
	fmul.s	ft4, fa4, fa0
	fmul.s	ft6, fa4, ft1
	fmul.s	fs0, fa4, ft3
	fmul.s	fa0, fa4, fa6
	fmul.s	fa2, fa4, fa7
	fmul.s	fa4, fa4, ft8
	flw	fs10, 0(t2)
	flw	fs11, 0(t3)
	fmul.s	ft1, fa3, fs4
	fmul.s	ft3, fs4, fa1
	fmul.s	ft5, fs4, ft5
	fmul.s	ft7, fs4, ft7
	fmul.s	fs1, fs4, ft9
	fmul.s	fa1, fs4, ft10
	fmul.s	fa3, fs4, ft11
	fmul.s	fa5, fs4, fs3
	addi	a1, a0, -48
	or	a1, a1, s8
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a4)
	flw	fs9, 0(t4)
	flw	fs10, 0(t5)
	flw	fs11, 0(t6)
	addi	a1, a0, -32
	or	a1, a1, s8
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a5)
	flw	fs9, 0(ra)
	flw	fs10, 0(s1)
	flw	fs11, 0(s3)
	addi	a1, a0, -16
	or	a1, a1, s8
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a6)
	flw	fs9, 0(s5)
	flw	fs10, 0(s4)
	flw	fs11, 0(s9)
	or	a1, a0, s8
	addi	s11, s11, 16
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	fsw	ft0, -512(t0)
	fsw	ft2, -504(t0)
	fsw	ft4, -496(t0)
	fsw	ft6, -488(t0)
	fsw	ft1, 0(t0)
	fsw	ft3, 8(t0)
	fsw	ft5, 16(t0)
	fsw	ft7, 24(t0)
	fsw	fs0, -480(t0)
	fsw	fa0, -472(t0)
	fsw	fa2, -464(t0)
	fsw	fa4, -456(t0)
	fsw	fs1, 32(t0)
	fsw	fa1, 40(t0)
	fsw	fa3, 48(t0)
	fsw	fa5, 56(t0)
	addi	s0, s0, 64
	addi	a7, a7, 64
	addi	a0, a0, 1024
	addi	t0, t0, 64
	bltu	s11, s2, .LBB0_118
# %bb.119:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 276(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a0, 312(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 320(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	t3, 84(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(t3)
	lw	a0, 328(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	addi	s10, s10, 32
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	slt	a0, s10, a0
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	vx_pred	a0, a1
	lw	ra, 280(sp)                     # 4-byte Folded Reload
	lw	s11, 284(sp)                    # 4-byte Folded Reload
	lw	s9, 336(sp)                     # 4-byte Folded Reload
	lw	a6, 96(sp)                      # 4-byte Folded Reload
	lw	a7, 76(sp)                      # 4-byte Folded Reload
	lw	t0, 60(sp)                      # 4-byte Folded Reload
	lui	t2, 2048
	li	t5, 56
	lui	s2, 522240
	bnez	a0, .LBB0_6
# %bb.120:                              # %.loopexit.loopexit
	lw	t1, 20(sp)                      # 4-byte Folded Reload
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	lw	s2, 12(sp)                      # 4-byte Folded Reload
	lw	t4, 8(sp)                       # 4-byte Folded Reload
	lw	a2, 4(sp)                       # 4-byte Folded Reload
	lw	t0, 32(sp)                      # 4-byte Folded Reload
	j	.LBB0_122
.LBB0_121:
	slli	t0, a1, 6
.LBB0_122:                              # %.loopexit
	slli	a1, t2, 15
	add	a0, s2, a2
	add	a1, t1, a1
	csrr	a2, tmask
	j	.LBB0_124
.LBB0_123:                              # %join_stub337
                                        #   in Loop: Header=BB0_124 Depth=1
	vx_join	a3
	sltiu	a3, ra, 1008
	addi	ra, ra, 16
	addi	a0, a0, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_126
.LBB0_124:                              # =>This Inner Loop Header: Depth=1
	srli	a5, ra, 6
	andi	a3, ra, 63
	or	a6, a5, s11
	or	a4, a3, t0
	slti	a3, a6, 128
	slti	a7, a4, 64
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_123
# %bb.125:                              #   in Loop: Header=BB0_124 Depth=1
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
	j	.LBB0_123
.LBB0_126:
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
