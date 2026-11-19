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
	addi	sp, sp, -640
	sw	ra, 636(sp)                     # 4-byte Folded Spill
	sw	a0, 472(sp)
	lw	t5, 0(a0)
	lw	s0, 8(a0)
	lw	t6, 16(a0)
	lw	t0, 24(a0)
	sw	t5, 468(sp)
	sw	s0, 464(sp)
	sw	t6, 460(sp)
	sw	t0, 456(sp)
	#APP
	csrr	a2, 3286
	#NO_APP
	sw	a2, 452(sp)
	#APP
	csrr	a1, 3287
	#NO_APP
	sw	a1, 448(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	sw	a0, 180(sp)                     # 4-byte Folded Spill
	sw	a0, 444(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	s9, 3295
	#NO_APP
	li	a3, 2047
	slli	a0, a4, 2
	sw	a4, 432(sp)                     # 4-byte Folded Spill
	sub	a4, a3, a4
	add	a3, s9, a0
	srli	a4, a4, 4
	add	a5, a0, s9
	slli	a4, a4, 6
	add	a4, a4, a5
	addi	a4, a4, 64
	csrr	a5, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	a6, a3, a4
	seqz	a6, a6
	vx_pred_n	a6, a5
	beqz	a6, .LBB0_1
# %bb.2:
	#APP
	csrr	t3, 3280
	#NO_APP
	#APP
	csrr	t4, 3282
	#NO_APP
	add	a7, s9, a0
	lui	a3, 2
	lui	a4, 1046528
	add	a5, a7, a3
	addi	a3, a3, 64
	add	t1, s9, a3
	add	a3, t1, a0
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	sw	a5, 404(sp)                     # 4-byte Folded Spill
	sw	a4, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	sw	a3, 332(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	slli	t2, a2, 4
	addi	a4, t2, 16
	bgtz	a4, .LBB0_3
	j	.LBB0_153
.LBB0_3:
	sw	t1, 12(sp)                      # 4-byte Folded Spill
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	sw	a7, 20(sp)                      # 4-byte Folded Spill
	sw	zero, 408(sp)                   # 4-byte Folded Spill
	sw	t2, 24(sp)                      # 4-byte Folded Spill
	li	s2, 0
	slti	a5, a4, 256
	li	a6, 256
	lui	a3, 3
	lw	a7, 432(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 6
	czero.nez	a6, a6, a5
	czero.eqz	a5, a4, a5
	add	a4, s9, a7
	addi	t1, a3, 132
	addi	t2, a3, 136
	sw	t5, 440(sp)                     # 4-byte Folded Spill
	addi	t5, a3, 140
	sw	t6, 164(sp)                     # 4-byte Folded Spill
	addi	t6, a3, 144
	sw	s0, 336(sp)                     # 4-byte Folded Spill
	addi	s0, a3, 148
	addi	s1, a3, 152
	addi	s3, a3, 156
	addi	s4, a3, 160
	addi	s5, a3, 164
	addi	s6, a3, 168
	addi	s7, a3, 172
	addi	s8, a3, 176
	sw	s9, 160(sp)                     # 4-byte Folded Spill
	addi	s9, a3, 180
	addi	s10, a3, 184
	addi	s11, a3, 188
	addi	ra, a3, 1280
	addi	t0, a3, 1284
	or	a5, a5, a6
	sw	a5, 328(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1288
	add	t1, a4, t1
	sw	t1, 168(sp)                     # 4-byte Folded Spill
	add	t2, a4, t2
	sw	t2, 84(sp)                      # 4-byte Folded Spill
	add	t5, a4, t5
	sw	t5, 80(sp)                      # 4-byte Folded Spill
	add	t6, a4, t6
	sw	t6, 76(sp)                      # 4-byte Folded Spill
	add	s0, a4, s0
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	add	s1, a4, s1
	sw	s1, 68(sp)                      # 4-byte Folded Spill
	add	s3, a4, s3
	sw	s3, 64(sp)                      # 4-byte Folded Spill
	add	s4, a4, s4
	sw	s4, 60(sp)                      # 4-byte Folded Spill
	add	s5, a4, s5
	sw	s5, 56(sp)                      # 4-byte Folded Spill
	lw	s5, 432(sp)                     # 4-byte Folded Reload
	add	s6, a4, s6
	sw	s6, 52(sp)                      # 4-byte Folded Spill
	add	s7, a4, s7
	sw	s7, 48(sp)                      # 4-byte Folded Spill
	lui	s7, 1046528
	add	s8, a4, s8
	sw	s8, 44(sp)                      # 4-byte Folded Spill
	add	s9, a4, s9
	sw	s9, 40(sp)                      # 4-byte Folded Spill
	add	s10, a4, s10
	sw	s10, 36(sp)                     # 4-byte Folded Spill
	add	s11, a4, s11
	sw	s11, 32(sp)                     # 4-byte Folded Spill
	add	ra, a4, ra
	sw	ra, 324(sp)                     # 4-byte Folded Spill
	add	t0, a4, t0
	sw	t0, 320(sp)                     # 4-byte Folded Spill
	add	a5, a4, a5
	sw	a5, 316(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1292
	add	a5, a4, a5
	sw	a5, 312(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1296
	add	a5, a4, a5
	sw	a5, 308(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1300
	add	a5, a4, a5
	sw	a5, 304(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1304
	add	a5, a4, a5
	sw	a5, 300(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1308
	add	a5, a4, a5
	sw	a5, 296(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1312
	add	a5, a4, a5
	sw	a5, 292(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1316
	add	a5, a4, a5
	sw	a5, 288(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1320
	add	a5, a4, a5
	sw	a5, 284(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1324
	add	a5, a4, a5
	sw	a5, 280(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1328
	add	a5, a4, a5
	sw	a5, 276(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1332
	add	a5, a4, a5
	sw	a5, 272(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1336
	add	a5, a4, a5
	sw	a5, 268(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1340
	add	a4, a4, a5
	sw	a4, 264(sp)                     # 4-byte Folded Spill
	srli	a5, a1, 24
	srli	a4, a2, 28
	sw	a5, 260(sp)                     # 4-byte Folded Spill
	add	a4, a5, a4
	slli	s11, a1, 8
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	add	a6, s11, s4
	sltu	a5, a6, s11
	add	a5, a4, a5
	lui	a4, 2
	addi	s9, a4, 128
	slli	a4, s5, 4
	andi	t2, a4, 192
	addi	a4, s5, 16
	srli	t0, a4, 6
	addi	a4, a3, 128
	lw	s6, 160(sp)                     # 4-byte Folded Reload
	add	t5, s6, a4
	srli	t1, s5, 6
	slli	a4, t1, 1
	add	a4, a7, a4
	slli	t6, t2, 2
	add	t6, t5, t6
	sw	t6, 256(sp)                     # 4-byte Folded Spill
	add	t5, t5, a7
	sw	t5, 28(sp)                      # 4-byte Folded Spill
	add	a7, a7, s9
	slli	t5, t0, 1
	add	a7, a7, t5
	sw	a7, 436(sp)                     # 4-byte Folded Spill
	sltiu	t5, a6, 2033
	czero.nez	a5, t5, a5
	slli	t2, t2, 1
	add	t2, s6, t2
	lui	t5, 4
	addi	t6, t5, -1728
	add	t6, t2, t6
	sw	t6, 252(sp)                     # 4-byte Folded Spill
	addi	t6, t5, -1712
	add	t2, t2, t6
	sw	t2, 248(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 12
	sw	a1, 8(sp)                       # 4-byte Folded Spill
	slli	a7, a1, 16
	add	t2, a7, a2
	slli	a2, s5, 28
	srli	a2, a2, 30
	slli	t6, a2, 10
	or	t6, t2, t6
	lw	s0, 440(sp)                     # 4-byte Folded Reload
	add	t2, t2, s0
	andi	t2, t2, 3
	seqz	t2, t2
	and	a1, a5, t2
	sw	a1, 244(sp)                     # 4-byte Folded Spill
	add	t6, s0, t6
	sw	t6, 156(sp)                     # 4-byte Folded Spill
	andi	a1, s0, 3
	sw	a1, 240(sp)                     # 4-byte Folded Spill
	fmv.w.x	fa6, zero
	addi	a1, t5, -1792
	addi	a5, t5, -1216
	addi	t2, s5, 48
	srli	t2, t2, 6
	addi	t5, s5, 32
	srli	t5, t5, 6
	add	s0, s6, a0
	add	a1, s0, a1
	sw	a1, 400(sp)                     # 4-byte Folded Spill
	add	a5, s0, a5
	sw	a5, 236(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1152
	add	t6, s0, s9
	add	ra, s0, a5
	srli	a1, s5, 4
	slli	s0, a1, 2
	add	s0, s0, s6
	add	s0, s0, a5
	sw	s0, 232(sp)                     # 4-byte Folded Spill
	slli	s1, s5, 1
	add	s0, s1, s6
	add	a5, s0, a5
	add	s0, s0, s9
	slli	s3, t2, 1
	add	s3, s3, s9
	sw	s3, 148(sp)                     # 4-byte Folded Spill
	slli	s3, t5, 1
	add	s3, s3, s9
	sw	s3, 144(sp)                     # 4-byte Folded Spill
	add	s10, a4, s9
	add	s9, s6, s9
	mv	a4, s6
	addi	a3, a3, 1216
	slli	t1, t1, 8
	add	a1, a1, s4
	sw	a1, 228(sp)                     # 4-byte Folded Spill
	li	a1, 1023
	sub	a1, a1, s5
	srli	s3, a1, 6
	slli	a1, s3, 7
	add	a1, a1, s1
	addi	s4, s1, 96
	sw	s4, 224(sp)                     # 4-byte Folded Spill
	addi	s1, s1, 64
	sw	s1, 140(sp)                     # 4-byte Folded Spill
	li	s1, 255
	sub	s1, s1, s5
	li	s6, 1
	slli	s6, s6, 11
	lui	s4, 32769
	addi	s4, s4, -1
	sw	s4, 220(sp)                     # 4-byte Folded Spill
	lui	s4, 208896
	addi	s4, s4, 1
	sw	s4, 216(sp)                     # 4-byte Folded Spill
	lui	s4, 8
	addi	s4, s4, -512
	sw	s4, 352(sp)                     # 4-byte Folded Spill
	li	s4, 31
	slli	s4, s4, 10
	sw	s4, 348(sp)                     # 4-byte Folded Spill
	andi	s4, s5, 12
	sw	s4, 212(sp)                     # 4-byte Folded Spill
	or	a6, a6, s4
	sw	a6, 136(sp)                     # 4-byte Folded Spill
	add	a6, a4, a3
	add	t1, t1, a0
	slli	t2, t2, 8
	addi	s4, t6, 192
	slli	t5, t5, 8
	slli	t0, t0, 8
	slli	a2, a2, 11
	srli	s1, s1, 4
	add	t0, t0, a0
	add	a3, a7, a0
	sw	a6, 208(sp)                     # 4-byte Folded Spill
	add	a0, a6, a0
	sw	a0, 392(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 96
	sw	a0, 132(sp)                     # 4-byte Folded Spill
	lw	t6, 336(sp)                     # 4-byte Folded Reload
	add	a3, a3, t5
	add	a0, t1, a7
	lw	s0, 164(sp)                     # 4-byte Folded Reload
	add	t1, s0, t1
	sw	t1, 420(sp)                     # 4-byte Folded Spill
	add	a6, a7, t2
	add	s8, s0, t2
	add	t5, s0, t5
	sw	t5, 124(sp)                     # 4-byte Folded Spill
	slli	t1, s1, 5
	add	t1, a5, t1
	addi	a5, a5, 1216
	sw	a5, 200(sp)                     # 4-byte Folded Spill
	add	a2, a2, a4
	slli	s3, s3, 8
	slli	s1, s1, 6
	add	a5, t6, a0
	add	t2, t6, a6
	add	a3, a3, t6
	addi	a4, s10, 32
	lw	a0, 436(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 1024
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	add	a0, t0, a7
	add	t0, t0, s0
	addi	a2, a2, 1024
	sw	a2, 196(sp)                     # 4-byte Folded Spill
	addi	a2, s3, 256
	sw	a2, 108(sp)                     # 4-byte Folded Spill
	add	s1, ra, s1
	addi	t5, a3, 128
	add	a0, a0, t6
	addi	a2, t0, 64
	sw	a2, 416(sp)                     # 4-byte Folded Spill
	addi	s1, s1, 192
	addi	a1, a1, 224
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	addi	a1, t1, 1248
	sw	a1, 192(sp)                     # 4-byte Folded Spill
	addi	t0, a0, 64
	lw	s10, 180(sp)                    # 4-byte Folded Reload
	slli	s10, s10, 7
	andi	a0, t6, 3
	sw	a0, 176(sp)                     # 4-byte Folded Spill
	andi	a0, s0, 3
	sw	a0, 172(sp)                     # 4-byte Folded Spill
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	or	a0, s5, a0
	sw	a0, 188(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 184(sp)                     # 4-byte Folded Spill
	sw	ra, 396(sp)                     # 4-byte Folded Spill
	addi	a0, ra, 128
	sw	a0, 388(sp)                     # 4-byte Folded Spill
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 520
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	mv	ra, a5
	lw	s3, 408(sp)                     # 4-byte Folded Reload
	sw	s1, 436(sp)                     # 4-byte Folded Spill
	sw	a7, 152(sp)                     # 4-byte Folded Spill
	sw	s4, 204(sp)                     # 4-byte Folded Spill
	sw	s8, 128(sp)                     # 4-byte Folded Spill
	sw	a4, 120(sp)                     # 4-byte Folded Spill
	sw	s9, 112(sp)                     # 4-byte Folded Spill
	sw	s10, 100(sp)                    # 4-byte Folded Spill
	sw	t3, 92(sp)                      # 4-byte Folded Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_14 Depth 2
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_25 Depth 2
                                        #     Child Loop BB0_10 Depth 2
                                        #     Child Loop BB0_105 Depth 2
                                        #     Child Loop BB0_127 Depth 2
                                        #     Child Loop BB0_144 Depth 2
                                        #     Child Loop BB0_132 Depth 2
                                        #     Child Loop BB0_140 Depth 2
	add	a0, s11, s2
	sltu	a1, a0, s11
	lw	a2, 260(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	sltiu	a0, a0, 2033
	seqz	a1, a1
	and	a0, a1, a0
	sw	a0, 368(sp)                     # 4-byte Folded Spill
	sw	s3, 408(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_12
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_12
# %bb.6:                                # %.preheader449
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a1, tmask
	lw	a2, 224(sp)                     # 4-byte Folded Reload
	lw	t1, 240(sp)                     # 4-byte Folded Reload
	lw	s3, 108(sp)                     # 4-byte Folded Reload
.LBB0_7:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	a3, ra, a0
	lw	a3, 0(a3)
	add	a4, s4, a0
	add	a5, t0, a0
	sw	a3, -192(a4)
	lw	a3, 0(a5)
	slli	a5, a2, 1
	add	a6, t5, a0
	sw	a3, -128(a4)
	add	a3, t2, a0
	lw	a6, 0(a6)
	andi	a5, a5, 252
	add	a3, a3, a5
	addi	a0, a0, 256
	sw	a6, -64(a4)
	lw	a3, 0(a3)
	addi	a2, a2, 128
	xor	a5, a0, s3
	seqz	a5, a5
	sw	a3, 0(a4)
	vx_pred_n	a5, a1
	beqz	a5, .LBB0_7
.LBB0_8:                                # %.loopexit32
                                        #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	#APP
	csrr	s5, tid
	#NO_APP
	#APP
	csrr	a0, ng
	#NO_APP
	srli	a6, s5, 1
	andi	t6, s5, 1
	slli	a1, a6, 8
	lw	a2, 244(sp)                     # 4-byte Folded Reload
	sw	t2, 380(sp)                     # 4-byte Folded Spill
	sw	t5, 376(sp)                     # 4-byte Folded Spill
	sw	t0, 372(sp)                     # 4-byte Folded Spill
	sw	a6, 412(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_22
# %bb.9:                                #   in Loop: Header=BB0_4 Depth=1
	sub	a0, s9, a0
	slli	a2, t6, 2
	or	a1, a1, a2
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	add	a2, a2, a1
	li	a3, -8
	fmv.s	fa1, fa6
	fmv.s	fa0, fa6
	fmv.s	fs1, fa6
	fmv.s	fs0, fa6
	fmv.s	ft7, fa6
	fmv.s	ft6, fa6
	fmv.s	ft5, fa6
	fmv.s	ft4, fa6
	fmv.s	ft3, fa6
	fmv.s	ft2, fa6
	fmv.s	ft1, fa6
	fmv.s	ft0, fa6
	fmv.s	fa2, fa6
	fmv.s	fa3, fa6
	fmv.s	fa4, fa6
	fmv.s	fa5, fa6
	lui	a4, 4096
	li	a5, 120
.LBB0_10:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -520(a2)
	flw	fs9, -512(a2)
	flw	fs10, -8(a2)
	flw	fs11, 0(a2)
	or	a1, a0, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	addi	a3, a3, 8
	addi	a0, a0, 16
	addi	a2, a2, 16
	bltu	a3, a5, .LBB0_10
# %bb.11:                               # %.loopexit30.loopexit
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	a5, 260096
	j	.LBB0_53
.LBB0_12:                               # %.preheader33.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a0, tmask
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	lw	a2, 432(sp)                     # 4-byte Folded Reload
	lw	t1, 240(sp)                     # 4-byte Folded Reload
	j	.LBB0_14
.LBB0_13:                               # %join_stub
                                        #   in Loop: Header=BB0_14 Depth=2
	vx_join	a3
	sh	a4, 0(a1)
	sltiu	a3, a2, 1984
	addi	a2, a2, 64
	addi	a1, a1, 128
	xori	a3, a3, 1
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_8
.LBB0_14:                               # %.preheader33
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a3, 0
	srli	a4, a2, 7
	or	a5, a4, s2
	add	a5, a5, s11
	slt	a6, a5, s6
	vx_split_n	a4, a6
	beqz	a6, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=2
	slli	a5, a5, 8
	andi	a3, a2, 127
	add	a5, t6, a5
	slli	a3, a3, 1
	add	a3, a5, a3
	lh	a3, 0(a3)
.LBB0_16:                               # %join_stub492
                                        #   in Loop: Header=BB0_14 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -96(a1)
	addi	a5, a2, 16
	srli	a3, a5, 7
	or	a6, a3, s2
	add	a6, a6, s11
	slt	a7, a6, s6
	vx_split_n	a3, a7
	beqz	a7, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=2
	slli	a6, a6, 8
	andi	a4, a5, 127
	slli	a4, a4, 1
	add	a4, t6, a4
	add	a4, a4, a6
	lh	a4, 0(a4)
.LBB0_18:                               # %join_stub491
                                        #   in Loop: Header=BB0_14 Depth=2
	vx_join	a3
	li	a3, 0
	sh	a4, -64(a1)
	addi	a5, a2, 32
	srli	a4, a5, 7
	or	a6, a4, s2
	add	a6, a6, s11
	slt	a7, a6, s6
	vx_split_n	a4, a7
	beqz	a7, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_14 Depth=2
	slli	a6, a6, 8
	andi	a3, a5, 127
	slli	a3, a3, 1
	add	a3, t6, a3
	add	a3, a3, a6
	lh	a3, 0(a3)
.LBB0_20:                               # %join_stub490
                                        #   in Loop: Header=BB0_14 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -32(a1)
	addi	a5, a2, 48
	srli	a3, a5, 7
	or	a6, a3, s2
	add	a6, a6, s11
	slt	a7, a6, s6
	vx_split_n	a3, a7
	beqz	a7, .LBB0_13
# %bb.21:                               #   in Loop: Header=BB0_14 Depth=2
	slli	a6, a6, 8
	andi	a4, a5, 127
	slli	a4, a4, 1
	add	a4, t6, a4
	add	a4, a4, a6
	lh	a4, 0(a4)
	j	.LBB0_13
.LBB0_22:                               #   in Loop: Header=BB0_4 Depth=1
	li	a3, 0
	lw	a7, 136(sp)                     # 4-byte Folded Reload
	add	a7, a7, a6
	sub	t0, s9, a0
	sw	t6, 440(sp)                     # 4-byte Folded Spill
	slli	a0, t6, 2
	fmv.w.x	fa1, zero
	addi	t2, a7, 2
	or	a0, a1, a0
	lw	t5, 156(sp)                     # 4-byte Folded Reload
	add	t5, t5, a0
	li	t6, -8
	fmv.s	fa0, fa1
	fmv.s	fs1, fa1
	fmv.s	fs0, fa1
	fmv.s	ft7, fa1
	fmv.s	ft6, fa1
	fmv.s	ft5, fa1
	fmv.s	ft4, fa1
	fmv.s	ft3, fa1
	fmv.s	ft2, fa1
	fmv.s	ft1, fa1
	fmv.s	ft0, fa1
	fmv.s	fa2, fa1
	fmv.s	fa3, fa1
	fmv.s	fa4, fa1
	fmv.s	fa5, fa1
	j	.LBB0_25
.LBB0_23:                               # %join_stub496
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a6
	or	a4, a5, a4
	fmv.w.x	fs11, a4
.LBB0_24:                               # %join_stub497
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a2
	add	a0, t0, a3
	lui	a1, 4096
	or	a1, a0, a1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	addi	t6, t6, 8
	addi	a3, a3, 16
	li	a0, 120
	bgeu	t6, a0, .LBB0_52
.LBB0_25:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a2, 0
	slt	a1, a7, s6
	vx_split_n	a4, a1
	add	a0, t5, a3
	beqz	a1, .LBB0_28
# %bb.26:                               #   in Loop: Header=BB0_25 Depth=2
	beqz	t1, .LBB0_31
# %bb.27:                               #   in Loop: Header=BB0_25 Depth=2
	lhu	a2, 0(a0)
.LBB0_28:                               #   in Loop: Header=BB0_25 Depth=2
	li	a5, 0
	vx_split_n	a6, a1
	beqz	a1, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_25 Depth=2
	lh	a5, 2(a0)
	slli	a5, a5, 16
.LBB0_30:                               # %join_stub493
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a6
	or	a2, a5, a2
	fmv.w.x	fs8, a2
	j	.LBB0_32
.LBB0_31:                               #   in Loop: Header=BB0_25 Depth=2
	flw	fs8, 0(a0)
.LBB0_32:                               # %join_stub500
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a4
	li	a4, 0
	vx_split_n	a2, a1
	beqz	a1, .LBB0_35
# %bb.33:                               #   in Loop: Header=BB0_25 Depth=2
	beqz	t1, .LBB0_38
# %bb.34:                               #   in Loop: Header=BB0_25 Depth=2
	lhu	a4, 8(a0)
.LBB0_35:                               #   in Loop: Header=BB0_25 Depth=2
	li	a5, 0
	vx_split_n	a6, a1
	beqz	a1, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_25 Depth=2
	lh	a5, 10(a0)
	slli	a5, a5, 16
.LBB0_37:                               # %join_stub494
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a6
	or	a4, a5, a4
	fmv.w.x	fs9, a4
	j	.LBB0_39
.LBB0_38:                               #   in Loop: Header=BB0_25 Depth=2
	flw	fs9, 8(a0)
.LBB0_39:                               # %join_stub499
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a2
	li	a4, 0
	slt	a1, t2, s6
	vx_split_n	a2, a1
	beqz	a1, .LBB0_42
# %bb.40:                               #   in Loop: Header=BB0_25 Depth=2
	beqz	t1, .LBB0_45
# %bb.41:                               #   in Loop: Header=BB0_25 Depth=2
	lhu	a4, 512(a0)
.LBB0_42:                               #   in Loop: Header=BB0_25 Depth=2
	li	a5, 0
	vx_split_n	a6, a1
	beqz	a1, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_25 Depth=2
	lh	a5, 514(a0)
	slli	a5, a5, 16
.LBB0_44:                               # %join_stub495
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a6
	or	a4, a5, a4
	fmv.w.x	fs10, a4
	j	.LBB0_46
.LBB0_45:                               #   in Loop: Header=BB0_25 Depth=2
	flw	fs10, 512(a0)
.LBB0_46:                               # %join_stub498
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a2
	li	a4, 0
	vx_split_n	a2, a1
	beqz	a1, .LBB0_49
# %bb.47:                               #   in Loop: Header=BB0_25 Depth=2
	beqz	t1, .LBB0_51
# %bb.48:                               #   in Loop: Header=BB0_25 Depth=2
	lhu	a4, 520(a0)
.LBB0_49:                               #   in Loop: Header=BB0_25 Depth=2
	li	a5, 0
	vx_split_n	a6, a1
	beqz	a1, .LBB0_23
# %bb.50:                               #   in Loop: Header=BB0_25 Depth=2
	lh	a5, 522(a0)
	slli	a5, a5, 16
	j	.LBB0_23
.LBB0_51:                               #   in Loop: Header=BB0_25 Depth=2
	flw	fs11, 520(a0)
	j	.LBB0_24
.LBB0_52:                               # %.loopexit30.loopexit448
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	a5, 260096
	lw	a6, 412(sp)                     # 4-byte Folded Reload
	lw	t6, 440(sp)                     # 4-byte Folded Reload
.LBB0_53:                               # %.loopexit30
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a0, a6, 6
	slli	a2, t6, 2
	lw	a1, 256(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	sw	a2, 364(sp)                     # 4-byte Folded Spill
	add	a0, a0, a2
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 128(a0)
	fsw	ft3, 136(a0)
	fsw	ft5, 144(a0)
	fsw	ft7, 152(a0)
	fsw	fs0, 32(a0)
	fsw	fa0, 40(a0)
	fsw	fa2, 48(a0)
	fsw	fa4, 56(a0)
	fsw	fs1, 160(a0)
	fsw	fa1, 168(a0)
	fsw	fa3, 176(a0)
	fsw	fa5, 184(a0)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a3, 188(sp)                     # 4-byte Folded Reload
	slt	a2, a3, s2
	vx_split	a0, a2
	fmv.w.x	fa5, s7
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
	sw	a1, 440(sp)                     # 4-byte Folded Spill
	bnez	a2, .LBB0_55
# %bb.54:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa4
.LBB0_55:                               # %join_stub537
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a2, s5, 1
	slli	a6, a6, 4
	sw	a6, 360(sp)                     # 4-byte Folded Spill
	andi	a2, a2, 2
	sw	a2, 356(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a2, s2, a3
	vx_split_n	a0, a2
	fmv.w.x	fa3, s7
	beqz	a2, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa4, fa3
.LBB0_57:                               # %join_stub536
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	addi	a0, s2, 2
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s7
	bnez	a2, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_59:                               # %join_stub535
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, s2, 3
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s7
	bnez	a2, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_61:                               # %join_stub534
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s2, 4
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s7
	bnez	a2, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_63:                               # %join_stub533
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s2, 5
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s7
	bnez	a2, .LBB0_65
# %bb.64:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_65:                               # %join_stub532
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s2, 6
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s7
	bnez	a2, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_67:                               # %join_stub531
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s2, 7
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s7
	bnez	a2, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_69:                               # %join_stub530
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s2, 8
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s7
	bnez	a2, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_71:                               # %join_stub529
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s2, 9
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s7
	bnez	a2, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_73:                               # %join_stub528
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s2, 10
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s7
	bnez	a2, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_75:                               # %join_stub527
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s2, 11
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s7
	bnez	a2, .LBB0_77
# %bb.76:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_77:                               # %join_stub526
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s2, 12
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s7
	bnez	a2, .LBB0_79
# %bb.78:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_79:                               # %join_stub525
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s2, 13
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s7
	bnez	a2, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_81:                               # %join_stub524
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s2, 14
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s7
	bnez	a2, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_83:                               # %join_stub523
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, s2, 15
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa3, s7
	bnez	a2, .LBB0_85
# %bb.84:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa3, fa2
.LBB0_85:                               # %join_stub522
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa5, fa4
	vx_join	a0
	fmax.s	fa4, fa5, fa3
	lui	a0, 797408
	fmv.w.x	fa5, a0
	fmv.w.x	fa2, zero
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 428(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 424(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	s4, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	t0, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	s0, %pcrel_hi(.LCPI0_5)
	lw	a2, 396(sp)                     # 4-byte Folded Reload
	fsw	fa4, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 404(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	flw	fa3, 0(a2)
.Lpcrel_hi6:
	auipc	a7, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	s8, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	t2, %pcrel_hi(.LCPI0_8)
	fmax.s	fa4, fa4, fa3
	fsw	fa4, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fa4, 0(a0)
	flw	fa3, 0(a2)
.Lpcrel_hi9:
	auipc	t5, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t6, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	a3, %pcrel_hi(.LCPI0_11)
	fsub.s	fa3, fa4, fa3
	fle.s	a0, fa5, fa3
	fle.s	a2, fa3, fa2
	and	a2, a0, a2
	vx_split_n	a0, a2
	fmv.w.x	fa4, a5
	sw	ra, 384(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a2, 782336
	fmv.w.x	fa2, a2
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(s4)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a7)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(s8)
	fcvt.w.s	a2, fa2, rtz
	fcvt.s.w	fa2, a2
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t2)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(t5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t6)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(a3)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	a4, 258048
	fmv.w.x	fa1, a4
	slli	a2, a2, 23
	add	a2, a2, a5
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a2
	fmul.s	fa3, fa3, fa2
	j	.LBB0_102
.LBB0_87:                               #   in Loop: Header=BB0_4 Depth=1
	feq.s	a2, fa3, fa3
	xori	a4, a2, 1
	vx_split	a2, a4
	bnez	a4, .LBB0_101
# %bb.88:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 428(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a1)
	lui	a1, 522240
	fmv.w.x	fa1, a1
	flt.s	a5, fa0, fa3
	vx_split	a4, a5
	bnez	a5, .LBB0_100
# %bb.89:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 260096
	lw	a5, 424(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a5)
	flt.s	a5, fa3, fa1
	vx_split	a6, a5
	bnez	a5, .LBB0_99
# %bb.90:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(s4)
	lui	a5, 258048
	fmv.w.x	fa2, a5
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	a5, fa0, fa1
	xor	a5, a5, zero
	snez	t1, a5
	vx_split	a5, t1
	fmv.s	fa0, fa2
	bnez	t1, .LBB0_92
# %bb.91:                               #   in Loop: Header=BB0_4 Depth=1
	lui	t1, 782336
	fmv.w.x	fa0, t1
.LBB0_92:                               #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(s8)
	fcvt.w.s	t1, fa1, rtz
	fcvt.s.w	fa1, t1
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t2)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t6)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(a3)
	vx_join	a5
	slti	a5, t1, 128
	xori	s1, a5, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	a5, s1
	beqz	s1, .LBB0_94
# %bb.93:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 520192
	fmv.w.x	fa2, a1
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	lw	s1, 436(sp)                     # 4-byte Folded Reload
	j	.LBB0_98
.LBB0_94:                               #   in Loop: Header=BB0_4 Depth=1
	slti	s3, t1, -126
	slli	s1, t1, 23
	vx_split_n	t1, s3
	beqz	s3, .LBB0_96
# %bb.95:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 309248
	add	s1, s1, a1
	fmv.w.x	fa2, s1
	fmul.s	fa3, fa3, fa2
	lui	a1, 210944
	fmv.w.x	fa2, a1
	fmul.s	fa2, fa3, fa2
	j	.LBB0_97
.LBB0_96:                               #   in Loop: Header=BB0_4 Depth=1
	add	s1, s1, a1
	fmv.w.x	fa2, s1
	fmul.s	fa2, fa3, fa2
.LBB0_97:                               # %join_stub501
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t1
	lw	s1, 436(sp)                     # 4-byte Folded Reload
.LBB0_98:                               # %join_stub502
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a5
.LBB0_99:                               # %join_stub503
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a6
	fmv.s	fa1, fa2
.LBB0_100:                              # %join_stub504
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a4
	fmv.s	fa3, fa1
.LBB0_101:                              # %join_stub505
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a2
.LBB0_102:                              # %join_stub521
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 260096
	vx_join	a0
	lw	a0, 392(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 432(sp)                     # 4-byte Folded Reload
	or	a2, s2, a0
	csrr	a6, tmask
	lw	ra, 228(sp)                     # 4-byte Folded Reload
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	lw	s3, 388(sp)                     # 4-byte Folded Reload
	j	.LBB0_105
.LBB0_103:                              #   in Loop: Header=BB0_105 Depth=2
	lui	a4, 782336
	fmv.w.x	fa2, a4
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(s4)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a7)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(s8)
	fcvt.w.s	a4, fa2, rtz
	fcvt.s.w	fa2, a4
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t2)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(t5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t6)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(a3)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	a5, 258048
	fmv.w.x	fa1, a5
	slli	a4, a4, 23
	add	a4, a4, a1
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a4
	fmul.s	fa3, fa3, fa2
.LBB0_104:                              # %join_stub519
                                        #   in Loop: Header=BB0_105 Depth=2
	vx_join	t1
	fsw	fa3, 0(s3)
	addi	s3, s3, 64
	addi	a0, a0, 4
	addi	ra, ra, 1
	xor	a4, s3, s1
	seqz	a4, a4
	vx_pred_n	a4, a6
	bnez	a4, .LBB0_123
.LBB0_105:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a5, ra, a2
	vx_split	a4, a5
	fmv.w.x	fa3, s7
	bnez	a5, .LBB0_107
# %bb.106:                              #   in Loop: Header=BB0_105 Depth=2
	flw	fa3, -1152(s3)
	lw	a5, 440(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a5)
	fmul.s	fa3, fa3, fa2
.LBB0_107:                              # %join_stub520
                                        #   in Loop: Header=BB0_105 Depth=2
	vx_join	a4
	flw	fa2, 0(a0)
	fsub.s	fa3, fa3, fa2
	fmv.w.x	fa2, zero
	fle.s	a4, fa5, fa3
	fle.s	a5, fa3, fa2
	and	a4, a4, a5
	vx_split	t1, a4
	bnez	a4, .LBB0_103
# %bb.108:                              #   in Loop: Header=BB0_105 Depth=2
	feq.s	a4, fa3, fa3
	xori	a4, a4, 1
	vx_split	s1, a4
	bnez	a4, .LBB0_122
# %bb.109:                              #   in Loop: Header=BB0_105 Depth=2
	lw	a4, 428(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a4)
	flt.s	a5, fa1, fa3
	vx_split	a4, a5
	lui	s5, 522240
	fmv.w.x	fa1, s5
	bnez	a5, .LBB0_121
# %bb.110:                              #   in Loop: Header=BB0_105 Depth=2
	lw	a5, 424(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a5)
	flt.s	s7, fa3, fa1
	vx_split	a5, s7
	bnez	s7, .LBB0_120
# %bb.111:                              #   in Loop: Header=BB0_105 Depth=2
	sw	a5, 340(sp)                     # 4-byte Folded Spill
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(s4)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	s7, fa0, fa1
	lui	s5, 258048
	fmv.w.x	fa2, s5
	xor	s7, s7, zero
	snez	s7, s7
	vx_split	a5, s7
	fmv.s	fa0, fa2
	bnez	s7, .LBB0_113
# %bb.112:                              #   in Loop: Header=BB0_105 Depth=2
	lui	s5, 782336
	fmv.w.x	fa0, s5
.LBB0_113:                              #   in Loop: Header=BB0_105 Depth=2
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(s8)
	fcvt.w.s	s7, fa1, rtz
	fcvt.s.w	fa1, s7
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t2)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t6)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(a3)
	vx_join	a5
	slti	s5, s7, 128
	xori	s5, s5, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	a5, s5
	sw	a5, 344(sp)                     # 4-byte Folded Spill
	beqz	s5, .LBB0_115
# %bb.114:                              #   in Loop: Header=BB0_105 Depth=2
	lui	s5, 520192
	fmv.w.x	fa2, s5
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	lw	a5, 340(sp)                     # 4-byte Folded Reload
	j	.LBB0_119
.LBB0_115:                              #   in Loop: Header=BB0_105 Depth=2
	slti	s5, s7, -126
	slli	s7, s7, 23
	vx_split_n	a5, s5
	sw	a5, 88(sp)                      # 4-byte Folded Spill
	beqz	s5, .LBB0_117
# %bb.116:                              #   in Loop: Header=BB0_105 Depth=2
	lui	s5, 309248
	add	s7, s7, s5
	fmv.w.x	fa2, s7
	fmul.s	fa3, fa3, fa2
	lui	s5, 210944
	fmv.w.x	fa2, s5
	fmul.s	fa2, fa3, fa2
	lw	a5, 340(sp)                     # 4-byte Folded Reload
	j	.LBB0_118
.LBB0_117:                              #   in Loop: Header=BB0_105 Depth=2
	add	s7, s7, a1
	fmv.w.x	fa2, s7
	fmul.s	fa2, fa3, fa2
	lw	a5, 340(sp)                     # 4-byte Folded Reload
.LBB0_118:                              # %join_stub506
                                        #   in Loop: Header=BB0_105 Depth=2
	lw	s5, 88(sp)                      # 4-byte Folded Reload
	vx_join	s5
.LBB0_119:                              # %join_stub507
                                        #   in Loop: Header=BB0_105 Depth=2
	lw	s5, 344(sp)                     # 4-byte Folded Reload
	vx_join	s5
.LBB0_120:                              # %join_stub508
                                        #   in Loop: Header=BB0_105 Depth=2
	vx_join	a5
	fmv.s	fa1, fa2
	lui	s7, 1046528
.LBB0_121:                              # %join_stub509
                                        #   in Loop: Header=BB0_105 Depth=2
	vx_join	a4
	fmv.s	fa3, fa1
.LBB0_122:                              # %join_stub510
                                        #   in Loop: Header=BB0_105 Depth=2
	vx_join	s1
	lw	s1, 436(sp)                     # 4-byte Folded Reload
	j	.LBB0_104
.LBB0_123:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 324(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 320(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 316(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 308(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 304(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 300(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 296(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 292(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 288(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 284(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 280(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 276(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 264(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 400(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 368(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_142
# %bb.124:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_142
# %bb.125:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_142
# %bb.126:                              #   in Loop: Header=BB0_4 Depth=1
	csrr	a1, tmask
	lw	a2, 416(sp)                     # 4-byte Folded Reload
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	lw	a4, 160(sp)                     # 4-byte Folded Reload
	lw	a5, 224(sp)                     # 4-byte Folded Reload
	lw	a6, 420(sp)                     # 4-byte Folded Reload
	lw	s3, 408(sp)                     # 4-byte Folded Reload
	lw	s4, 152(sp)                     # 4-byte Folded Reload
	lw	s8, 148(sp)                     # 4-byte Folded Reload
	lw	ra, 144(sp)                     # 4-byte Folded Reload
	lw	s5, 128(sp)                     # 4-byte Folded Reload
	lw	s7, 124(sp)                     # 4-byte Folded Reload
	lw	t3, 120(sp)                     # 4-byte Folded Reload
	lw	s9, 116(sp)                     # 4-byte Folded Reload
	lw	s10, 104(sp)                    # 4-byte Folded Reload
.LBB0_127:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slli	a7, a5, 25
	slli	t0, a3, 25
	add	t1, a6, s4
	lw	t1, 0(t1)
	add	t2, a4, t3
	add	t5, a2, s4
	add	t6, a4, s9
	srli	s0, t1, 16
	sh	t1, -32(t2)
	sh	s0, 0(t2)
	lw	t1, 0(t5)
	add	t2, s7, s4
	add	t5, a4, ra
	add	s0, s5, s4
	srli	s1, t1, 16
	sh	t1, 0(t6)
	sh	s1, 32(t6)
	add	t1, a4, s8
	addi	a6, a6, 256
	addi	a5, a5, 128
	addi	a4, a4, 2
	addi	a3, a3, 128
	addi	a2, a2, 256
	srli	a7, a7, 26
	srli	t0, t0, 26
	add	t2, t2, s3
	add	s0, s0, s3
	slli	t6, t0, 2
	add	t2, t2, a0
	add	t2, t2, t6
	xor	t6, a5, s10
	slli	t0, t0, 6
	add	t0, t5, t0
	slli	t5, a7, 6
	lw	t2, 0(t2)
	slli	a7, a7, 2
	add	s0, s0, a0
	add	a7, s0, a7
	srli	s0, t2, 16
	sh	t2, 0(t0)
	sh	s0, 32(t0)
	lw	a7, 0(a7)
	addi	a0, a0, 256
	seqz	t0, t6
	add	t1, t1, t5
	srli	t2, a7, 16
	sh	a7, 0(t1)
	sh	t2, 32(t1)
	vx_pred_n	t0, a1
	beqz	t0, .LBB0_127
# %bb.128:                              # %.loopexit.loopexit447
                                        #   in Loop: Header=BB0_4 Depth=1
	lw	t2, 220(sp)                     # 4-byte Folded Reload
	lw	t5, 216(sp)                     # 4-byte Folded Reload
	lui	s7, 1046528
	lw	s9, 112(sp)                     # 4-byte Folded Reload
	lw	s1, 436(sp)                     # 4-byte Folded Reload
	lw	s10, 100(sp)                    # 4-byte Folded Reload
	lw	t6, 192(sp)                     # 4-byte Folded Reload
	lui	s0, 817152
	li	s4, 126
	lui	s8, 2048
	li	ra, 125
	lw	t3, 92(sp)                      # 4-byte Folded Reload
.LBB0_129:                              # %.loopexit
                                        #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	csrr	a0, tmask
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	lw	a2, 200(sp)                     # 4-byte Folded Reload
	j	.LBB0_132
.LBB0_130:                              #   in Loop: Header=BB0_132 Depth=2
	slli	a5, a7, 18
	srli	a5, a5, 31
	add	a7, a7, t2
	add	a5, a7, a5
	srli	a5, a5, 13
	or	a3, a5, a3
.LBB0_131:                              # %join_stub514
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	a4
	sh	a3, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a3, a2, t6
	seqz	a3, a3
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_139
.LBB0_132:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a3, 0(a1)
	slli	a4, a3, 1
	srli	a3, a3, 31
	srli	a7, a4, 1
	slli	a3, a3, 15
	add	a4, a7, s0
	srli	a4, a4, 24
	sltiu	a5, a4, 15
	vx_split	a4, a5
	bnez	a5, .LBB0_130
# %bb.133:                              #   in Loop: Header=BB0_132 Depth=2
	sltu	a6, a7, t5
	vx_split	a5, a6
	bnez	a6, .LBB0_138
# %bb.134:                              #   in Loop: Header=BB0_132 Depth=2
	srli	t0, a7, 23
	sltiu	t1, t0, 113
	vx_split_n	a6, t1
	beqz	t1, .LBB0_136
# %bb.135:                              #   in Loop: Header=BB0_132 Depth=2
	sub	t1, s4, t0
	slli	a7, a7, 9
	sub	t0, ra, t0
	srli	a7, a7, 9
	li	s5, -1
	sll	t0, s5, t0
	or	a7, a7, s8
	not	t0, t0
	add	t0, a7, t0
	srl	a7, a7, t1
	andi	a7, a7, 1
	add	a7, t0, a7
	srl	a7, a7, t1
	or	a3, a7, a3
	j	.LBB0_137
.LBB0_136:                              #   in Loop: Header=BB0_132 Depth=2
	lui	t0, 522240
	sltu	t0, t0, a7
	slli	a7, a7, 10
	srli	a7, a7, 23
	lw	t1, 352(sp)                     # 4-byte Folded Reload
	or	a7, a7, t1
	czero.eqz	a7, a7, t0
	lw	t1, 348(sp)                     # 4-byte Folded Reload
	czero.nez	t0, t1, t0
	or	a3, t0, a3
	or	a3, a7, a3
.LBB0_137:                              # %join_stub511
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	a6
.LBB0_138:                              # %join_stub512
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	a5
	j	.LBB0_131
.LBB0_139:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	lw	a3, 412(sp)                     # 4-byte Folded Reload
	add	a0, a3, a0
	lw	t0, 360(sp)                     # 4-byte Folded Reload
	lw	a4, 356(sp)                     # 4-byte Folded Reload
	or	a1, t0, a4
	add	a2, t0, a4
	slli	a3, a3, 9
	slli	a4, a4, 1
	slli	t0, t0, 1
	slli	a1, a1, 1
	slli	a2, a2, 1
	#APP
	csrr	a5, ng
	#NO_APP
	lw	s0, 252(sp)                     # 4-byte Folded Reload
	add	a6, s0, a4
	slli	a0, a0, 2
	lw	t1, 248(sp)                     # 4-byte Folded Reload
	add	a4, t1, a4
	lw	a7, 364(sp)                     # 4-byte Folded Reload
	or	t2, a3, a7
	add	a3, a6, t0
	lw	a7, 208(sp)                     # 4-byte Folded Reload
	add	a7, a7, a0
	addi	a1, a1, 8
	addi	s8, a2, 64
	addi	ra, a2, 72
	add	t0, a4, t0
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	add	t2, a0, t2
	add	t5, s0, a1
	add	t6, s0, s8
	add	s0, s0, ra
	add	s4, t1, a1
	add	s8, t1, s8
	add	ra, t1, ra
	sub	a2, s9, a5
	li	a6, -16
	lui	a4, 512
	li	a5, 112
.LBB0_140:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a3)
	flw	fa5, 0(a7)
	flw	fa4, -1024(t2)
	flw	fa3, -1016(t2)
	flw	fa2, -1008(t2)
	flw	fa1, -1000(t2)
	flw	ft1, 0(t2)
	flw	ft3, 8(t2)
	flw	ft5, 16(t2)
	flw	ft7, 24(t2)
	flw	fa0, -992(t2)
	flw	fa7, -984(t2)
	flw	ft8, -976(t2)
	flw	ft9, -968(t2)
	flw	ft10, 32(t2)
	flw	ft11, 40(t2)
	flw	fs2, 48(t2)
	flw	fs3, 56(t2)
	flw	fs4, 8(a7)
	flw	fs9, 0(t5)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, fa7
	fmul.s	fa2, fa5, ft8
	fmul.s	fa4, fa5, ft9
	flw	fs10, 0(t6)
	flw	fs11, 0(s0)
	fmul.s	ft1, ft1, fs4
	fmul.s	ft3, fs4, ft3
	fmul.s	ft5, fs4, ft5
	fmul.s	ft7, fs4, ft7
	fmul.s	fs1, fs4, ft10
	fmul.s	fa1, fs4, ft11
	fmul.s	fa3, fs4, fs2
	fmul.s	fa5, fs4, fs3
	or	a1, a2, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fs8, 0(t0)
	flw	fs9, 0(s4)
	flw	fs10, 0(s8)
	flw	fs11, 0(ra)
	addi	a0, a2, 16
	or	a1, a0, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	fsw	ft0, -1024(t2)
	fsw	ft2, -1016(t2)
	fsw	ft4, -1008(t2)
	fsw	ft6, -1000(t2)
	fsw	ft1, 0(t2)
	fsw	ft3, 8(t2)
	fsw	ft5, 16(t2)
	fsw	ft7, 24(t2)
	fsw	fs0, -992(t2)
	fsw	fa0, -984(t2)
	fsw	fa2, -976(t2)
	fsw	fa4, -968(t2)
	fsw	fs1, 32(t2)
	fsw	fa1, 40(t2)
	fsw	fa3, 48(t2)
	fsw	fa5, 56(t2)
	addi	a6, a6, 16
	addi	a2, a2, 512
	addi	t2, t2, 64
	bltu	a6, a5, .LBB0_140
# %bb.141:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a1, 332(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a0, 392(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 400(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 236(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 396(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	addi	s2, s2, 16
	lw	ra, 384(sp)                     # 4-byte Folded Reload
	lui	a3, 1
	add	ra, ra, a3
	lw	t2, 380(sp)                     # 4-byte Folded Reload
	add	t2, t2, a3
	lw	a0, 404(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fa5, 0(a2)
	lw	t5, 376(sp)                     # 4-byte Folded Reload
	add	t5, t5, a3
	lw	t0, 372(sp)                     # 4-byte Folded Reload
	add	t0, t0, a3
	lw	a0, 420(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	sw	a0, 420(sp)                     # 4-byte Folded Spill
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	add	s3, s3, a3
	lw	a0, 416(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	sw	a0, 416(sp)                     # 4-byte Folded Spill
	lw	a0, 328(sp)                     # 4-byte Folded Reload
	slt	a0, s2, a0
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	lw	t6, 336(sp)                     # 4-byte Folded Reload
	lw	s4, 204(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_152
	j	.LBB0_4
.LBB0_142:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a0, tmask
	lw	a1, 432(sp)                     # 4-byte Folded Reload
	lw	t1, 164(sp)                     # 4-byte Folded Reload
	lw	s3, 408(sp)                     # 4-byte Folded Reload
	lw	t2, 220(sp)                     # 4-byte Folded Reload
	lw	t5, 216(sp)                     # 4-byte Folded Reload
	lw	t6, 192(sp)                     # 4-byte Folded Reload
	lui	s0, 817152
	li	s4, 126
	lui	s8, 2048
	li	ra, 125
	j	.LBB0_144
.LBB0_143:                              # %join_stub515
                                        #   in Loop: Header=BB0_144 Depth=2
	vx_join	a3
	slli	a5, a5, 5
	slli	a4, a4, 1
	add	a5, s9, a5
	add	a4, a5, a4
	sltiu	a3, a1, 1984
	addi	a1, a1, 64
	xori	a3, a3, 1
	sh	a2, 0(a4)
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_129
.LBB0_144:                              # %.preheader
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a3, 0
	srli	a4, a1, 7
	andi	a5, a1, 127
	or	a7, a4, s2
	or	a6, a5, s10
	add	a7, a7, s11
	slt	a2, a7, s6
	slti	t0, a6, 128
	and	t0, t0, a2
	vx_split_n	a2, t0
	beqz	t0, .LBB0_146
# %bb.145:                              #   in Loop: Header=BB0_144 Depth=2
	slli	a7, a7, 8
	add	a7, t1, a7
	slli	a6, a6, 1
	add	a6, a7, a6
	lh	a3, 0(a6)
.LBB0_146:                              # %join_stub518
                                        #   in Loop: Header=BB0_144 Depth=2
	vx_join	a2
	li	a2, 0
	slli	a5, a5, 5
	slli	a6, a4, 1
	addi	a7, a1, 16
	add	t0, s9, a5
	srli	a4, a7, 7
	andi	a5, a7, 127
	add	t0, t0, a6
	or	a7, a4, s2
	or	a6, a5, s10
	sh	a3, 0(t0)
	add	a7, a7, s11
	slt	a3, a7, s6
	slti	t0, a6, 128
	and	t0, t0, a3
	vx_split_n	a3, t0
	beqz	t0, .LBB0_148
# %bb.147:                              #   in Loop: Header=BB0_144 Depth=2
	slli	a7, a7, 8
	slli	a6, a6, 1
	add	a6, t1, a6
	add	a6, a6, a7
	lh	a2, 0(a6)
.LBB0_148:                              # %join_stub517
                                        #   in Loop: Header=BB0_144 Depth=2
	vx_join	a3
	li	a3, 0
	slli	a5, a5, 5
	slli	a6, a4, 1
	addi	a7, a1, 32
	add	t0, s9, a5
	srli	a4, a7, 7
	andi	a5, a7, 127
	add	t0, t0, a6
	or	a7, a4, s2
	or	a6, a5, s10
	sh	a2, 0(t0)
	add	a7, a7, s11
	slt	a2, a7, s6
	slti	t0, a6, 128
	and	t0, t0, a2
	vx_split_n	a2, t0
	beqz	t0, .LBB0_150
# %bb.149:                              #   in Loop: Header=BB0_144 Depth=2
	slli	a7, a7, 8
	slli	a6, a6, 1
	add	a6, t1, a6
	add	a6, a6, a7
	lh	a3, 0(a6)
.LBB0_150:                              # %join_stub516
                                        #   in Loop: Header=BB0_144 Depth=2
	vx_join	a2
	li	a2, 0
	slli	a5, a5, 5
	slli	a6, a4, 1
	addi	a7, a1, 48
	add	t0, s9, a5
	srli	a4, a7, 7
	andi	a5, a7, 127
	add	t0, t0, a6
	or	a7, a4, s2
	or	a6, a5, s10
	sh	a3, 0(t0)
	add	a7, a7, s11
	slt	a3, a7, s6
	slti	t0, a6, 128
	and	t0, t0, a3
	vx_split_n	a3, t0
	beqz	t0, .LBB0_143
# %bb.151:                              #   in Loop: Header=BB0_144 Depth=2
	slli	a7, a7, 8
	slli	a6, a6, 1
	add	a6, t1, a6
	add	a6, a6, a7
	lh	a2, 0(a6)
	j	.LBB0_143
.LBB0_152:                              # %.loopexit35.loopexit
	lw	a7, 20(sp)                      # 4-byte Folded Reload
	lw	t0, 16(sp)                      # 4-byte Folded Reload
	lw	t1, 12(sp)                      # 4-byte Folded Reload
	lw	a1, 8(sp)                       # 4-byte Folded Reload
	lw	t2, 24(sp)                      # 4-byte Folded Reload
	j	.LBB0_154
.LBB0_153:
	lw	s10, 180(sp)                    # 4-byte Folded Reload
	slli	s10, s10, 7
.LBB0_154:                              # %.loopexit35
	slli	a0, a1, 17
	add	a0, t0, a0
	csrr	a1, tmask
	j	.LBB0_156
.LBB0_155:                              # %join_stub513
                                        #   in Loop: Header=BB0_156 Depth=1
	vx_join	a2
	lw	a3, 432(sp)                     # 4-byte Folded Reload
	sltiu	a2, a3, 2032
	addi	a3, a3, 16
	addi	a7, a7, 64
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	sw	a3, 432(sp)                     # 4-byte Folded Spill
	bnez	a2, .LBB0_158
.LBB0_156:                              # =>This Inner Loop Header: Depth=1
	lw	a2, 432(sp)                     # 4-byte Folded Reload
	srli	a4, a2, 7
	andi	a2, a2, 127
	or	a5, a4, t2
	or	a3, a2, s10
	slti	a2, a5, 256
	slti	a6, a3, 128
	and	a6, a2, a6
	vx_split_n	a2, a6
	beqz	a6, .LBB0_155
# %bb.157:                              #   in Loop: Header=BB0_156 Depth=1
	slli	a4, a4, 2
	slli	a5, a5, 9
	add	a4, t1, a4
	flw	fa5, 0(a7)
	flw	fa4, 0(a4)
	add	a5, a0, a5
	slli	a3, a3, 2
	add	a3, a5, a3
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	j	.LBB0_155
.LBB0_158:
	lw	ra, 636(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 640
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
