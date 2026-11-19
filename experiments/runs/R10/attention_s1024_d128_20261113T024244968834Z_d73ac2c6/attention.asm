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
	addi	sp, sp, -624
	sw	ra, 620(sp)                     # 4-byte Folded Spill
	sw	a0, 456(sp)
	lw	t6, 0(a0)
	lw	a2, 8(a0)
	lw	s7, 16(a0)
	lw	a1, 24(a0)
	sw	t6, 452(sp)
	sw	a2, 448(sp)
	sw	s7, 444(sp)
	sw	a1, 440(sp)
	#APP
	csrr	s0, 3286
	#NO_APP
	sw	s0, 436(sp)
	#APP
	csrr	a7, 3287
	#NO_APP
	sw	a7, 432(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	sw	a0, 176(sp)                     # 4-byte Folded Spill
	sw	a0, 428(sp)
	#APP
	csrr	s9, 3283
	#NO_APP
	#APP
	csrr	s1, 3295
	#NO_APP
	li	a3, 2047
	slli	a0, s9, 2
	sub	a4, a3, s9
	add	a3, s1, a0
	srli	a4, a4, 4
	add	a5, a0, s1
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
	add	t0, s1, a0
	lui	t5, 2
	lui	a4, 1046528
	add	a5, t0, t5
	addi	a3, t5, 64
	add	t1, s1, a3
	add	a3, t1, a0
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	sw	a5, 392(sp)                     # 4-byte Folded Spill
	sw	a4, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	sw	a3, 324(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	slli	t2, s0, 4
	addi	a4, t2, 16
	bgtz	a4, .LBB0_3
	j	.LBB0_152
.LBB0_3:
	sw	t1, 0(sp)                       # 4-byte Folded Spill
	sw	a1, 4(sp)                       # 4-byte Folded Spill
	sw	t0, 8(sp)                       # 4-byte Folded Spill
	sw	zero, 412(sp)                   # 4-byte Folded Spill
	sw	t2, 16(sp)                      # 4-byte Folded Spill
	li	s3, 0
	slti	a5, a4, 1024
	li	a6, 1024
	lui	a3, 3
	slli	t0, s9, 6
	czero.nez	a6, a6, a5
	czero.eqz	a5, a4, a5
	add	a4, s1, t0
	sw	a7, 12(sp)                      # 4-byte Folded Spill
	addi	a7, a3, 132
	addi	t1, a3, 136
	addi	t2, a3, 140
	sw	t6, 424(sp)                     # 4-byte Folded Spill
	addi	t6, a3, 144
	sw	s0, 416(sp)                     # 4-byte Folded Spill
	addi	s0, a3, 148
	sw	s1, 152(sp)                     # 4-byte Folded Spill
	addi	s1, a3, 152
	addi	s2, a3, 156
	addi	s4, a3, 160
	addi	s5, a3, 164
	addi	s6, a3, 168
	sw	s7, 156(sp)                     # 4-byte Folded Spill
	addi	s7, a3, 172
	addi	s8, a3, 176
	sw	s9, 396(sp)                     # 4-byte Folded Spill
	addi	s9, a3, 180
	addi	s10, a3, 184
	sw	a2, 160(sp)                     # 4-byte Folded Spill
	addi	s11, a3, 188
	addi	ra, a3, 1280
	addi	a1, a3, 1284
	addi	a2, a3, 1288
	or	a5, a5, a6
	sw	a5, 320(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1292
	add	a7, a4, a7
	sw	a7, 164(sp)                     # 4-byte Folded Spill
	add	t1, a4, t1
	sw	t1, 76(sp)                      # 4-byte Folded Spill
	add	t2, a4, t2
	sw	t2, 72(sp)                      # 4-byte Folded Spill
	add	t6, a4, t6
	sw	t6, 68(sp)                      # 4-byte Folded Spill
	add	s0, a4, s0
	sw	s0, 64(sp)                      # 4-byte Folded Spill
	add	s1, a4, s1
	sw	s1, 60(sp)                      # 4-byte Folded Spill
	add	s2, a4, s2
	sw	s2, 56(sp)                      # 4-byte Folded Spill
	add	s4, a4, s4
	sw	s4, 52(sp)                      # 4-byte Folded Spill
	add	s5, a4, s5
	sw	s5, 48(sp)                      # 4-byte Folded Spill
	add	s6, a4, s6
	sw	s6, 44(sp)                      # 4-byte Folded Spill
	add	s7, a4, s7
	sw	s7, 40(sp)                      # 4-byte Folded Spill
	add	s8, a4, s8
	sw	s8, 36(sp)                      # 4-byte Folded Spill
	add	s9, a4, s9
	sw	s9, 32(sp)                      # 4-byte Folded Spill
	lw	s9, 396(sp)                     # 4-byte Folded Reload
	add	s10, a4, s10
	sw	s10, 28(sp)                     # 4-byte Folded Spill
	add	s11, a4, s11
	sw	s11, 24(sp)                     # 4-byte Folded Spill
	lw	s10, 160(sp)                    # 4-byte Folded Reload
	add	ra, a4, ra
	sw	ra, 316(sp)                     # 4-byte Folded Spill
	add	a1, a4, a1
	sw	a1, 312(sp)                     # 4-byte Folded Spill
	add	a2, a4, a2
	sw	a2, 308(sp)                     # 4-byte Folded Spill
	add	a5, a4, a5
	sw	a5, 304(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1296
	add	a1, a4, a1
	sw	a1, 300(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1300
	add	a1, a4, a1
	sw	a1, 296(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1304
	add	a1, a4, a1
	sw	a1, 292(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1308
	add	a1, a4, a1
	sw	a1, 288(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1312
	add	a1, a4, a1
	sw	a1, 284(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1316
	add	a1, a4, a1
	sw	a1, 280(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1320
	add	a1, a4, a1
	sw	a1, 276(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1324
	add	a1, a4, a1
	sw	a1, 272(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1328
	add	a1, a4, a1
	sw	a1, 268(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1332
	add	a1, a4, a1
	sw	a1, 264(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1336
	add	a1, a4, a1
	sw	a1, 260(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1340
	add	a1, a4, a1
	sw	a1, 256(sp)                     # 4-byte Folded Spill
	lw	s8, 12(sp)                      # 4-byte Folded Reload
	srli	a2, s8, 22
	lw	s1, 416(sp)                     # 4-byte Folded Reload
	srli	a1, s1, 28
	sw	a2, 252(sp)                     # 4-byte Folded Spill
	add	a1, a2, a1
	slli	a7, s8, 10
	lw	s11, 16(sp)                     # 4-byte Folded Reload
	add	a6, a7, s11
	sltu	a5, a6, a7
	add	a5, a1, a5
	slli	a1, s9, 4
	andi	t6, a1, 192
	addi	a1, s9, 16
	srli	t1, a1, 6
	addi	a1, a3, 128
	lw	s0, 152(sp)                     # 4-byte Folded Reload
	add	a1, s0, a1
	srli	t2, s9, 6
	slli	a4, t2, 1
	add	s7, t0, a4
	slli	a2, t6, 2
	add	a2, a1, a2
	sw	a2, 248(sp)                     # 4-byte Folded Spill
	add	a1, a1, t0
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	addi	s6, t5, 128
	add	t0, t0, s6
	slli	a1, t1, 1
	add	a1, t0, a1
	sw	a1, 420(sp)                     # 4-byte Folded Spill
	addi	a1, t5, -15
	sltu	a1, a6, a1
	czero.nez	a1, a1, a5
	slli	t6, t6, 1
	add	t6, s0, t6
	mv	a4, s0
	lui	a5, 4
	addi	a2, a5, -1728
	add	a2, t6, a2
	sw	a2, 244(sp)                     # 4-byte Folded Spill
	addi	a2, a5, -1712
	add	a2, t6, a2
	sw	a2, 240(sp)                     # 4-byte Folded Spill
	slli	a2, s1, 12
	slli	s8, s8, 18
	add	t6, s8, a2
	slli	a2, s9, 28
	srli	a2, a2, 30
	slli	s0, a2, 10
	or	s0, t6, s0
	lw	t0, 424(sp)                     # 4-byte Folded Reload
	add	t6, t6, t0
	andi	t6, t6, 3
	seqz	t6, t6
	and	a1, a1, t6
	sw	a1, 236(sp)                     # 4-byte Folded Spill
	add	s0, t0, s0
	sw	s0, 148(sp)                     # 4-byte Folded Spill
	andi	ra, t0, 3
	fmv.w.x	fa6, zero
	addi	a1, a5, -1792
	addi	a5, a5, -1216
	addi	t6, s9, 48
	srli	t6, t6, 6
	addi	s0, s9, 32
	srli	s0, s0, 6
	add	s1, a4, a0
	add	a1, s1, a1
	sw	a1, 388(sp)                     # 4-byte Folded Spill
	add	a5, s1, a5
	sw	a5, 228(sp)                     # 4-byte Folded Spill
	addi	a5, a3, 1152
	add	s2, s1, s6
	add	t0, s1, a5
	srli	a1, s9, 4
	slli	s1, a1, 2
	add	s1, s1, a4
	add	s1, s1, a5
	sw	s1, 224(sp)                     # 4-byte Folded Spill
	slli	s1, s9, 1
	add	s4, s1, a4
	add	a5, s4, a5
	add	s4, s4, s6
	slli	s5, t6, 1
	add	s5, s5, s6
	sw	s5, 140(sp)                     # 4-byte Folded Spill
	slli	s5, s0, 1
	add	s5, s5, s6
	sw	s5, 136(sp)                     # 4-byte Folded Spill
	add	s7, s7, s6
	sw	s7, 424(sp)                     # 4-byte Folded Spill
	add	s6, a4, s6
	addi	a3, a3, 1216
	slli	t2, t2, 8
	add	a1, a1, s11
	sw	a1, 220(sp)                     # 4-byte Folded Spill
	li	a1, 1023
	sub	a1, a1, s9
	srli	s5, a1, 6
	slli	a1, s5, 7
	add	a1, a1, s1
	addi	s7, s1, 96
	sw	s7, 216(sp)                     # 4-byte Folded Spill
	addi	s1, s1, 64
	sw	s1, 132(sp)                     # 4-byte Folded Spill
	li	s1, 255
	sub	s1, s1, s9
	lui	s7, 32769
	addi	s7, s7, -1
	sw	s7, 212(sp)                     # 4-byte Folded Spill
	lui	s7, 208896
	addi	s7, s7, 1
	sw	s7, 208(sp)                     # 4-byte Folded Spill
	lui	s7, 8
	addi	s7, s7, -512
	sw	s7, 340(sp)                     # 4-byte Folded Spill
	li	s7, 31
	slli	s7, s7, 10
	sw	s7, 336(sp)                     # 4-byte Folded Spill
	lw	s7, 156(sp)                     # 4-byte Folded Reload
	mv	s11, a0
	andi	a0, s9, 12
	sw	a0, 204(sp)                     # 4-byte Folded Spill
	or	a0, a6, a0
	sw	a0, 128(sp)                     # 4-byte Folded Spill
	add	a0, a4, a3
	add	t2, t2, s11
	slli	t6, t6, 8
	addi	a3, s2, 192
	sw	a3, 124(sp)                     # 4-byte Folded Spill
	slli	s0, s0, 8
	slli	t1, t1, 8
	slli	a2, a2, 11
	srli	s1, s1, 4
	add	t1, t1, s11
	add	a3, s8, s11
	sw	a0, 200(sp)                     # 4-byte Folded Spill
	add	a0, a0, s11
	sw	a0, 380(sp)                     # 4-byte Folded Spill
	addi	a0, s4, 96
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	add	a3, a3, s0
	add	a0, t2, s8
	add	t2, s7, t2
	sw	t2, 408(sp)                     # 4-byte Folded Spill
	add	a6, s8, t6
	add	t6, s7, t6
	sw	t6, 116(sp)                     # 4-byte Folded Spill
	add	s0, s7, s0
	sw	s0, 112(sp)                     # 4-byte Folded Spill
	slli	t2, s1, 5
	add	t2, a5, t2
	addi	a5, a5, 1216
	sw	a5, 196(sp)                     # 4-byte Folded Spill
	add	a2, a2, a4
	slli	s5, s5, 8
	slli	s1, s1, 6
	add	s4, s10, a0
	add	a6, s10, a6
	add	a3, a3, s10
	lw	a0, 424(sp)                     # 4-byte Folded Reload
	addi	a5, a0, 32
	lw	a0, 420(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 1024
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	add	a0, t1, s8
	add	t1, t1, s7
	addi	a2, a2, 1024
	sw	a2, 192(sp)                     # 4-byte Folded Spill
	addi	a2, s5, 256
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	lui	s5, 1046528
	add	s1, t0, s1
	addi	a2, a3, 128
	add	a0, a0, s10
	addi	a3, t1, 64
	sw	a3, 404(sp)                     # 4-byte Folded Spill
	addi	a3, s1, 192
	sw	a3, 424(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 224
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	addi	s11, t2, 1248
	addi	t6, a0, 64
	lw	a3, 176(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 7
	andi	a0, s10, 3
	sw	a0, 172(sp)                     # 4-byte Folded Spill
	andi	a0, s7, 3
	sw	a0, 168(sp)                     # 4-byte Folded Spill
	mv	s7, a6
	lw	s2, 412(sp)                     # 4-byte Folded Reload
	lw	a0, 16(sp)                      # 4-byte Folded Reload
	or	a0, s9, a0
	sw	a0, 184(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 180(sp)                     # 4-byte Folded Spill
	sw	t0, 384(sp)                     # 4-byte Folded Spill
	addi	a0, t0, 128
	sw	a0, 376(sp)                     # 4-byte Folded Spill
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 520
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	mv	s10, a2
	sw	s8, 144(sp)                     # 4-byte Folded Spill
	sw	ra, 232(sp)                     # 4-byte Folded Spill
	sw	s6, 108(sp)                     # 4-byte Folded Spill
	sw	a5, 104(sp)                     # 4-byte Folded Spill
	sw	a3, 100(sp)                     # 4-byte Folded Spill
	sw	s11, 188(sp)                    # 4-byte Folded Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_13 Depth 2
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #     Child Loop BB0_10 Depth 2
                                        #     Child Loop BB0_104 Depth 2
                                        #     Child Loop BB0_126 Depth 2
                                        #     Child Loop BB0_143 Depth 2
                                        #     Child Loop BB0_131 Depth 2
                                        #     Child Loop BB0_139 Depth 2
	add	a0, a7, s3
	addi	a1, t5, -16
	sltu	a2, a0, a7
	lw	a4, 252(sp)                     # 4-byte Folded Reload
	add	a2, a4, a2
	sltu	a0, a1, a0
	snez	a1, a2
	or	a0, a0, a1
	sw	a0, 356(sp)                     # 4-byte Folded Spill
	bnez	a0, .LBB0_11
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_11
# %bb.6:                                # %.preheader449
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a1, tmask
	lw	a2, 216(sp)                     # 4-byte Folded Reload
	lw	t1, 124(sp)                     # 4-byte Folded Reload
	lw	t2, 92(sp)                      # 4-byte Folded Reload
.LBB0_7:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	a4, s4, a0
	lw	a4, 0(a4)
	add	a5, t1, a0
	add	a6, t6, a0
	sw	a4, -192(a5)
	lw	a4, 0(a6)
	slli	a6, a2, 1
	add	t0, s10, a0
	sw	a4, -128(a5)
	add	a4, s7, a0
	lw	t0, 0(t0)
	andi	a6, a6, 252
	add	a4, a4, a6
	addi	a0, a0, 256
	sw	t0, -64(a5)
	lw	a4, 0(a4)
	addi	a2, a2, 128
	xor	a6, a0, t2
	seqz	a6, a6
	sw	a4, 0(a5)
	vx_pred_n	a6, a1
	beqz	a6, .LBB0_7
.LBB0_8:                                # %.loopexit32
                                        #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	#APP
	csrr	t2, tid
	#NO_APP
	#APP
	csrr	a0, ng
	#NO_APP
	srli	t1, t2, 1
	andi	s0, t2, 1
	slli	a1, t1, 8
	lw	a2, 236(sp)                     # 4-byte Folded Reload
	sw	t6, 360(sp)                     # 4-byte Folded Spill
	sw	t1, 400(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_21
# %bb.9:                                #   in Loop: Header=BB0_4 Depth=1
	sub	a0, s6, a0
	slli	a2, s0, 2
	or	a1, a1, a2
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	add	a2, a2, a1
	li	a6, -8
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
	lw	a4, 184(sp)                     # 4-byte Folded Reload
	lui	a5, 4096
	li	t0, 120
.LBB0_10:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -520(a2)
	flw	fs9, -512(a2)
	flw	fs10, -8(a2)
	flw	fs11, 0(a2)
	or	a1, a0, a5
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	addi	a6, a6, 8
	addi	a0, a0, 16
	addi	a2, a2, 16
	bltu	a6, t0, .LBB0_10
	j	.LBB0_52
.LBB0_11:                               # %.preheader33.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a0, tmask
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	lw	a2, 396(sp)                     # 4-byte Folded Reload
	lw	t2, 160(sp)                     # 4-byte Folded Reload
	j	.LBB0_13
.LBB0_12:                               # %join_stub
                                        #   in Loop: Header=BB0_13 Depth=2
	vx_join	a4
	sh	a5, 0(a1)
	sltiu	a4, a2, 1984
	addi	a2, a2, 64
	addi	a1, a1, 128
	xori	a4, a4, 1
	vx_pred_n	a4, a0
	bnez	a4, .LBB0_8
.LBB0_13:                               # %.preheader33
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a4, 0
	srli	a5, a2, 7
	or	a6, a5, s3
	add	a6, a6, a7
	slt	t0, a6, t5
	vx_split_n	a5, t0
	beqz	t0, .LBB0_15
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=2
	slli	a6, a6, 8
	andi	a4, a2, 127
	add	a6, t2, a6
	slli	a4, a4, 1
	add	a4, a6, a4
	lh	a4, 0(a4)
.LBB0_15:                               # %join_stub492
                                        #   in Loop: Header=BB0_13 Depth=2
	vx_join	a5
	li	a5, 0
	sh	a4, -96(a1)
	addi	a6, a2, 16
	srli	a4, a6, 7
	or	t0, a4, s3
	add	t0, t0, a7
	slt	t1, t0, t5
	vx_split_n	a4, t1
	beqz	t1, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_13 Depth=2
	slli	t0, t0, 8
	andi	a5, a6, 127
	slli	a5, a5, 1
	add	a5, t2, a5
	add	a5, a5, t0
	lh	a5, 0(a5)
.LBB0_17:                               # %join_stub491
                                        #   in Loop: Header=BB0_13 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a5, -64(a1)
	addi	a6, a2, 32
	srli	a5, a6, 7
	or	t0, a5, s3
	add	t0, t0, a7
	slt	t1, t0, t5
	vx_split_n	a5, t1
	beqz	t1, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_13 Depth=2
	slli	t0, t0, 8
	andi	a4, a6, 127
	slli	a4, a4, 1
	add	a4, t2, a4
	add	a4, a4, t0
	lh	a4, 0(a4)
.LBB0_19:                               # %join_stub490
                                        #   in Loop: Header=BB0_13 Depth=2
	vx_join	a5
	li	a5, 0
	sh	a4, -32(a1)
	addi	a6, a2, 48
	srli	a4, a6, 7
	or	t0, a4, s3
	add	t0, t0, a7
	slt	t1, t0, t5
	vx_split_n	a4, t1
	beqz	t1, .LBB0_12
# %bb.20:                               #   in Loop: Header=BB0_13 Depth=2
	slli	t0, t0, 8
	andi	a5, a6, 127
	slli	a5, a5, 1
	add	a5, t2, a5
	add	a5, a5, t0
	lh	a5, 0(a5)
	j	.LBB0_12
.LBB0_21:                               #   in Loop: Header=BB0_4 Depth=1
	sw	t2, 420(sp)                     # 4-byte Folded Spill
	li	a6, 0
	lw	t0, 128(sp)                     # 4-byte Folded Reload
	add	t0, t0, t1
	sub	t1, s6, a0
	mv	s9, s0
	slli	a0, s0, 2
	fmv.w.x	fa1, zero
	addi	t2, t0, 2
	or	a0, a1, a0
	lw	t6, 148(sp)                     # 4-byte Folded Reload
	add	t6, t6, a0
	li	s0, -8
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
	j	.LBB0_24
.LBB0_22:                               # %join_stub496
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	s1
	or	a4, a5, a4
	fmv.w.x	fs11, a4
.LBB0_23:                               # %join_stub497
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a2
	add	a0, t1, a6
	lui	a1, 4096
	or	a1, a0, a1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	addi	s0, s0, 8
	addi	a6, a6, 16
	li	a0, 120
	bgeu	s0, a0, .LBB0_51
.LBB0_24:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a2, 0
	slt	a1, t0, t5
	vx_split_n	a4, a1
	add	a0, t6, a6
	beqz	a1, .LBB0_27
# %bb.25:                               #   in Loop: Header=BB0_24 Depth=2
	beqz	ra, .LBB0_30
# %bb.26:                               #   in Loop: Header=BB0_24 Depth=2
	lhu	a2, 0(a0)
.LBB0_27:                               #   in Loop: Header=BB0_24 Depth=2
	li	a5, 0
	vx_split_n	s1, a1
	beqz	a1, .LBB0_29
# %bb.28:                               #   in Loop: Header=BB0_24 Depth=2
	lh	a5, 2(a0)
	slli	a5, a5, 16
.LBB0_29:                               # %join_stub493
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	s1
	or	a2, a5, a2
	fmv.w.x	fs8, a2
	j	.LBB0_31
.LBB0_30:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fs8, 0(a0)
.LBB0_31:                               # %join_stub500
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a4
	li	a4, 0
	vx_split_n	a2, a1
	beqz	a1, .LBB0_34
# %bb.32:                               #   in Loop: Header=BB0_24 Depth=2
	beqz	ra, .LBB0_37
# %bb.33:                               #   in Loop: Header=BB0_24 Depth=2
	lhu	a4, 8(a0)
.LBB0_34:                               #   in Loop: Header=BB0_24 Depth=2
	li	a5, 0
	vx_split_n	s1, a1
	beqz	a1, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_24 Depth=2
	lh	a5, 10(a0)
	slli	a5, a5, 16
.LBB0_36:                               # %join_stub494
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	s1
	or	a4, a5, a4
	fmv.w.x	fs9, a4
	j	.LBB0_38
.LBB0_37:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fs9, 8(a0)
.LBB0_38:                               # %join_stub499
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a2
	li	a4, 0
	slt	a1, t2, t5
	vx_split_n	a2, a1
	beqz	a1, .LBB0_41
# %bb.39:                               #   in Loop: Header=BB0_24 Depth=2
	beqz	ra, .LBB0_44
# %bb.40:                               #   in Loop: Header=BB0_24 Depth=2
	lhu	a4, 512(a0)
.LBB0_41:                               #   in Loop: Header=BB0_24 Depth=2
	li	a5, 0
	vx_split_n	s1, a1
	beqz	a1, .LBB0_43
# %bb.42:                               #   in Loop: Header=BB0_24 Depth=2
	lh	a5, 514(a0)
	slli	a5, a5, 16
.LBB0_43:                               # %join_stub495
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	s1
	or	a4, a5, a4
	fmv.w.x	fs10, a4
	j	.LBB0_45
.LBB0_44:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fs10, 512(a0)
.LBB0_45:                               # %join_stub498
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	a2
	li	a4, 0
	vx_split_n	a2, a1
	beqz	a1, .LBB0_48
# %bb.46:                               #   in Loop: Header=BB0_24 Depth=2
	beqz	ra, .LBB0_50
# %bb.47:                               #   in Loop: Header=BB0_24 Depth=2
	lhu	a4, 520(a0)
.LBB0_48:                               #   in Loop: Header=BB0_24 Depth=2
	li	a5, 0
	vx_split_n	s1, a1
	beqz	a1, .LBB0_22
# %bb.49:                               #   in Loop: Header=BB0_24 Depth=2
	lh	a5, 522(a0)
	slli	a5, a5, 16
	j	.LBB0_22
.LBB0_50:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fs11, 520(a0)
	j	.LBB0_23
.LBB0_51:                               # %.loopexit30.loopexit448
                                        #   in Loop: Header=BB0_4 Depth=1
	lw	a4, 184(sp)                     # 4-byte Folded Reload
	lw	t1, 400(sp)                     # 4-byte Folded Reload
	lw	t2, 420(sp)                     # 4-byte Folded Reload
	mv	s0, s9
.LBB0_52:                               # %.loopexit30
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a0, t1, 6
	slli	a2, s0, 2
	lw	a1, 248(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	sw	a2, 352(sp)                     # 4-byte Folded Spill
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
	slt	a2, a4, s3
	vx_split	a0, a2
	fmv.w.x	fa5, s5
.Lpcrel_hi0:
	auipc	s9, %pcrel_hi(.LCPI0_0)
	bnez	a2, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa4
.LBB0_54:                               # %join_stub537
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a2, t2, 1
	slli	t1, t1, 4
	sw	t1, 348(sp)                     # 4-byte Folded Spill
	andi	a2, a2, 2
	sw	a2, 344(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a2, s3, a4
	vx_split_n	a0, a2
	fmv.w.x	fa3, s5
	beqz	a2, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 164(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa3, fa4, fa3
.LBB0_56:                               # %join_stub536
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	addi	a0, s3, 2
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s5
	bnez	a2, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa4, fa4, fa2
.LBB0_58:                               # %join_stub535
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, s3, 3
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s5
	bnez	a2, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa2
.LBB0_60:                               # %join_stub534
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s3, 4
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s5
	bnez	a2, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa4, fa4, fa2
.LBB0_62:                               # %join_stub533
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s3, 5
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s5
	bnez	a2, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa2
.LBB0_64:                               # %join_stub532
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s3, 6
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s5
	bnez	a2, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa4, fa4, fa2
.LBB0_66:                               # %join_stub531
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s3, 7
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s5
	bnez	a2, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa2
.LBB0_68:                               # %join_stub530
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s3, 8
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s5
	bnez	a2, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa4, fa4, fa2
.LBB0_70:                               # %join_stub529
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s3, 9
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s5
	bnez	a2, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa2
.LBB0_72:                               # %join_stub528
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s3, 10
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s5
	bnez	a2, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa4, fa4, fa2
.LBB0_74:                               # %join_stub527
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s3, 11
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s5
	bnez	a2, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa2
.LBB0_76:                               # %join_stub526
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s3, 12
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s5
	bnez	a2, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa4, fa4, fa2
.LBB0_78:                               # %join_stub525
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s3, 13
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s5
	bnez	a2, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa2
.LBB0_80:                               # %join_stub524
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s3, 14
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s5
	bnez	a2, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa4, fa4, fa2
.LBB0_82:                               # %join_stub523
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, s3, 15
	slt	a2, a4, a0
	vx_split	a0, a2
	fmv.w.x	fa3, s5
	bnez	a2, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa3, fa3, fa2
.LBB0_84:                               # %join_stub522
                                        #   in Loop: Header=BB0_4 Depth=1
	sw	s7, 368(sp)                     # 4-byte Folded Spill
	sw	s4, 372(sp)                     # 4-byte Folded Spill
	sw	s2, 412(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	vx_join	a0
	lui	a1, 260096
	fmax.s	fa4, fa5, fa3
	lui	a0, 797408
	fmv.w.x	fa5, a0
	fmv.w.x	fa2, zero
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 420(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 416(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	t2, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	t0, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	s1, %pcrel_hi(.LCPI0_5)
	lw	a2, 384(sp)                     # 4-byte Folded Reload
	fsw	fa4, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 392(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	flw	fa3, 0(a2)
.Lpcrel_hi6:
	auipc	s8, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t1, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	a6, %pcrel_hi(.LCPI0_8)
	fmax.s	fa4, fa4, fa3
	fsw	fa4, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fa4, 0(a0)
	flw	fa3, 0(a2)
.Lpcrel_hi9:
	auipc	t6, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	s0, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	s7, %pcrel_hi(.LCPI0_11)
	fsub.s	fa3, fa4, fa3
	fle.s	a0, fa5, fa3
	fle.s	a2, fa3, fa2
	and	a2, a0, a2
	vx_split_n	a0, a2
	fmv.w.x	fa4, a1
	lw	s2, 424(sp)                     # 4-byte Folded Reload
	beqz	a2, .LBB0_86
# %bb.85:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a2, 782336
	fmv.w.x	fa2, a2
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(t2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s1)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s8)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(t1)
	fcvt.w.s	a2, fa2, rtz
	fcvt.s.w	fa2, a2
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(a6)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(t6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s0)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(s7)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	a4, 258048
	fmv.w.x	fa1, a4
	slli	a2, a2, 23
	add	a2, a2, a1
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a2
	fmul.s	fa3, fa3, fa2
	j	.LBB0_101
.LBB0_86:                               #   in Loop: Header=BB0_4 Depth=1
	feq.s	a2, fa3, fa3
	xori	a4, a2, 1
	vx_split	a2, a4
	bnez	a4, .LBB0_100
# %bb.87:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a4, 420(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a4)
	lui	a4, 522240
	fmv.w.x	fa1, a4
	flt.s	a5, fa0, fa3
	vx_split	a4, a5
	bnez	a5, .LBB0_99
# %bb.88:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a5, 416(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a5)
	flt.s	a5, fa3, fa1
	vx_split	s2, a5
	bnez	a5, .LBB0_98
# %bb.89:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(t2)
	lui	a5, 258048
	fmv.w.x	fa2, a5
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	a5, fa0, fa1
	xor	a5, a5, zero
	snez	s4, a5
	vx_split	a5, s4
	fmv.s	fa0, fa2
	bnez	s4, .LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_4 Depth=1
	lui	s4, 782336
	fmv.w.x	fa0, s4
.LBB0_91:                               #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s1)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s8)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t1)
	fcvt.w.s	s4, fa1, rtz
	fcvt.s.w	fa1, s4
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(a6)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s0)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(s7)
	vx_join	a5
	slti	a5, s4, 128
	xori	s5, a5, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	a5, s5
	beqz	s5, .LBB0_93
# %bb.92:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 520192
	fmv.w.x	fa2, a1
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	lui	s5, 1046528
	j	.LBB0_97
.LBB0_93:                               #   in Loop: Header=BB0_4 Depth=1
	mv	s11, s10
	slti	s10, s4, -126
	slli	s5, s4, 23
	vx_split_n	s4, s10
	beqz	s10, .LBB0_95
# %bb.94:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 309248
	add	s5, s5, a1
	fmv.w.x	fa2, s5
	fmul.s	fa3, fa3, fa2
	lui	a1, 210944
	fmv.w.x	fa2, a1
	fmul.s	fa2, fa3, fa2
	mv	s10, s11
	j	.LBB0_96
.LBB0_95:                               #   in Loop: Header=BB0_4 Depth=1
	add	s5, s5, a1
	fmv.w.x	fa2, s5
	fmul.s	fa2, fa3, fa2
	mv	s10, s11
.LBB0_96:                               # %join_stub501
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s4
	lui	s5, 1046528
.LBB0_97:                               # %join_stub502
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a5
.LBB0_98:                               # %join_stub503
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s2
	fmv.s	fa1, fa2
	lw	s2, 424(sp)                     # 4-byte Folded Reload
.LBB0_99:                               # %join_stub504
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a4
	fmv.s	fa3, fa1
.LBB0_100:                              # %join_stub505
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a2
.LBB0_101:                              # %join_stub521
                                        #   in Loop: Header=BB0_4 Depth=1
	sw	s10, 364(sp)                    # 4-byte Folded Spill
	vx_join	a0
	lw	a0, 380(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 396(sp)                     # 4-byte Folded Reload
	or	a2, s3, a0
	csrr	ra, tmask
	lw	s10, 220(sp)                    # 4-byte Folded Reload
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	lw	s11, 376(sp)                    # 4-byte Folded Reload
	j	.LBB0_104
.LBB0_102:                              #   in Loop: Header=BB0_104 Depth=2
	lui	a4, 782336
	fmv.w.x	fa2, a4
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(t2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s1)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s8)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(t1)
	fcvt.w.s	a4, fa2, rtz
	fcvt.s.w	fa2, a4
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(a6)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(t6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s0)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(s7)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	a5, 258048
	fmv.w.x	fa1, a5
	slli	a4, a4, 23
	lui	a1, 260096
	add	a4, a4, a1
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a4
	fmul.s	fa3, fa3, fa2
.LBB0_103:                              # %join_stub519
                                        #   in Loop: Header=BB0_104 Depth=2
	vx_join	s4
	fsw	fa3, 0(s11)
	addi	s11, s11, 64
	addi	a0, a0, 4
	addi	s10, s10, 1
	xor	a4, s11, s2
	seqz	a4, a4
	vx_pred_n	a4, ra
	bnez	a4, .LBB0_122
.LBB0_104:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a5, s10, a2
	vx_split	a4, a5
	fmv.w.x	fa3, s5
	bnez	a5, .LBB0_106
# %bb.105:                              #   in Loop: Header=BB0_104 Depth=2
	flw	fa3, -1152(s11)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa3, fa3, fa2
.LBB0_106:                              # %join_stub520
                                        #   in Loop: Header=BB0_104 Depth=2
	vx_join	a4
	flw	fa2, 0(a0)
	fsub.s	fa3, fa3, fa2
	fmv.w.x	fa2, zero
	fle.s	a4, fa5, fa3
	fle.s	a5, fa3, fa2
	and	a4, a4, a5
	vx_split	s4, a4
	bnez	a4, .LBB0_102
# %bb.107:                              #   in Loop: Header=BB0_104 Depth=2
	feq.s	a4, fa3, fa3
	xori	a4, a4, 1
	vx_split	s2, a4
	bnez	a4, .LBB0_121
# %bb.108:                              #   in Loop: Header=BB0_104 Depth=2
	mv	a1, t4
	mv	t4, t3
	mv	t3, a3
	mv	a3, s6
	mv	s6, s9
	lw	a4, 420(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a4)
	flt.s	a5, fa1, fa3
	vx_split	a4, a5
	lui	s9, 522240
	fmv.w.x	fa1, s9
	bnez	a5, .LBB0_120
# %bb.109:                              #   in Loop: Header=BB0_104 Depth=2
	lw	a5, 416(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a5)
	flt.s	s5, fa3, fa1
	vx_split	a5, s5
	bnez	s5, .LBB0_119
# %bb.110:                              #   in Loop: Header=BB0_104 Depth=2
	sw	a5, 328(sp)                     # 4-byte Folded Spill
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(t2)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	s5, fa0, fa1
	lui	s9, 258048
	fmv.w.x	fa2, s9
	xor	s5, s5, zero
	snez	s5, s5
	vx_split	a5, s5
	fmv.s	fa0, fa2
	bnez	s5, .LBB0_112
# %bb.111:                              #   in Loop: Header=BB0_104 Depth=2
	lui	s5, 782336
	fmv.w.x	fa0, s5
.LBB0_112:                              #   in Loop: Header=BB0_104 Depth=2
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s1)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s8)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t1)
	fcvt.w.s	s5, fa1, rtz
	fcvt.s.w	fa1, s5
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(a6)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s0)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(s7)
	vx_join	a5
	slti	s9, s5, 128
	xori	s9, s9, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	a5, s9
	sw	a5, 332(sp)                     # 4-byte Folded Spill
	beqz	s9, .LBB0_114
# %bb.113:                              #   in Loop: Header=BB0_104 Depth=2
	lui	s5, 520192
	fmv.w.x	fa2, s5
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	lw	a5, 328(sp)                     # 4-byte Folded Reload
	j	.LBB0_118
.LBB0_114:                              #   in Loop: Header=BB0_104 Depth=2
	slti	s9, s5, -126
	slli	s5, s5, 23
	vx_split_n	a5, s9
	sw	a5, 80(sp)                      # 4-byte Folded Spill
	beqz	s9, .LBB0_116
# %bb.115:                              #   in Loop: Header=BB0_104 Depth=2
	lui	s9, 309248
	add	s5, s5, s9
	fmv.w.x	fa2, s5
	fmul.s	fa3, fa3, fa2
	lui	s5, 210944
	fmv.w.x	fa2, s5
	fmul.s	fa2, fa3, fa2
	lw	a5, 328(sp)                     # 4-byte Folded Reload
	j	.LBB0_117
.LBB0_116:                              #   in Loop: Header=BB0_104 Depth=2
	lui	s9, 260096
	add	s5, s5, s9
	fmv.w.x	fa2, s5
	fmul.s	fa2, fa3, fa2
	lw	a5, 328(sp)                     # 4-byte Folded Reload
.LBB0_117:                              # %join_stub506
                                        #   in Loop: Header=BB0_104 Depth=2
	lw	s5, 80(sp)                      # 4-byte Folded Reload
	vx_join	s5
.LBB0_118:                              # %join_stub507
                                        #   in Loop: Header=BB0_104 Depth=2
	lw	s5, 332(sp)                     # 4-byte Folded Reload
	vx_join	s5
.LBB0_119:                              # %join_stub508
                                        #   in Loop: Header=BB0_104 Depth=2
	vx_join	a5
	fmv.s	fa1, fa2
	lui	s5, 1046528
.LBB0_120:                              # %join_stub509
                                        #   in Loop: Header=BB0_104 Depth=2
	vx_join	a4
	fmv.s	fa3, fa1
	mv	s9, s6
	mv	s6, a3
	mv	a3, t3
	mv	t3, t4
	mv	t4, a1
.LBB0_121:                              # %join_stub510
                                        #   in Loop: Header=BB0_104 Depth=2
	vx_join	s2
	lw	s2, 424(sp)                     # 4-byte Folded Reload
	j	.LBB0_103
.LBB0_122:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 316(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 312(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 308(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 304(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 300(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 296(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 292(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 288(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 284(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 280(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 276(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 264(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 256(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 388(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 356(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_141
# %bb.123:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_141
# %bb.124:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_141
# %bb.125:                              #   in Loop: Header=BB0_4 Depth=1
	csrr	a1, tmask
	lw	a2, 404(sp)                     # 4-byte Folded Reload
	lw	a4, 132(sp)                     # 4-byte Folded Reload
	lw	a6, 152(sp)                     # 4-byte Folded Reload
	lw	a5, 216(sp)                     # 4-byte Folded Reload
	lw	t0, 408(sp)                     # 4-byte Folded Reload
	lw	s7, 412(sp)                     # 4-byte Folded Reload
	lw	s8, 144(sp)                     # 4-byte Folded Reload
	lw	s10, 140(sp)                    # 4-byte Folded Reload
	lw	ra, 136(sp)                     # 4-byte Folded Reload
	lw	s9, 116(sp)                     # 4-byte Folded Reload
	lw	s6, 112(sp)                     # 4-byte Folded Reload
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	lw	t5, 96(sp)                      # 4-byte Folded Reload
	lw	s11, 88(sp)                     # 4-byte Folded Reload
.LBB0_126:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slli	t1, a5, 25
	slli	t2, a4, 25
	add	t6, t0, s8
	lw	t6, 0(t6)
	add	s0, a6, a3
	add	s1, a2, s8
	add	s2, a6, t5
	srli	s4, t6, 16
	sh	t6, -32(s0)
	sh	s4, 0(s0)
	lw	t6, 0(s1)
	add	s0, s6, s8
	add	s1, a6, ra
	add	s4, s9, s8
	srli	s5, t6, 16
	sh	t6, 0(s2)
	sh	s5, 32(s2)
	add	t6, a6, s10
	addi	t0, t0, 256
	addi	a5, a5, 128
	addi	a6, a6, 2
	addi	a4, a4, 128
	addi	a2, a2, 256
	srli	t1, t1, 26
	srli	t2, t2, 26
	add	s0, s0, s7
	add	s4, s4, s7
	slli	s2, t2, 2
	add	s0, s0, a0
	add	s0, s0, s2
	xor	s2, a5, s11
	slli	t2, t2, 6
	add	t2, s1, t2
	slli	s1, t1, 6
	lw	s0, 0(s0)
	slli	t1, t1, 2
	add	s4, s4, a0
	add	t1, s4, t1
	srli	s4, s0, 16
	sh	s0, 0(t2)
	sh	s4, 32(t2)
	lw	t1, 0(t1)
	addi	a0, a0, 256
	seqz	t2, s2
	add	t6, t6, s1
	srli	s0, t1, 16
	sh	t1, 0(t6)
	sh	s0, 32(t6)
	vx_pred_n	t2, a1
	beqz	t2, .LBB0_126
# %bb.127:                              # %.loopexit.loopexit447
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	s5, 1046528
	lw	s0, 212(sp)                     # 4-byte Folded Reload
	lw	s1, 208(sp)                     # 4-byte Folded Reload
	lw	s6, 108(sp)                     # 4-byte Folded Reload
	lw	a3, 100(sp)                     # 4-byte Folded Reload
	lui	t5, 2
	lw	s11, 188(sp)                    # 4-byte Folded Reload
	lui	s2, 817152
	li	s4, 126
	lui	s7, 2048
	li	s8, 125
	li	s10, -1
	lw	s9, 352(sp)                     # 4-byte Folded Reload
	lw	ra, 348(sp)                     # 4-byte Folded Reload
.LBB0_128:                              # %.loopexit
                                        #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	csrr	a0, tmask
	lw	a1, 376(sp)                     # 4-byte Folded Reload
	lw	a2, 196(sp)                     # 4-byte Folded Reload
	j	.LBB0_131
.LBB0_129:                              #   in Loop: Header=BB0_131 Depth=2
	slli	a6, t1, 18
	srli	a6, a6, 31
	add	t1, t1, s0
	add	a6, t1, a6
	srli	a6, a6, 13
	or	a4, a6, a4
.LBB0_130:                              # %join_stub514
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	a5
	sh	a4, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a4, a2, s11
	seqz	a4, a4
	vx_pred_n	a4, a0
	bnez	a4, .LBB0_138
.LBB0_131:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 0(a1)
	slli	a5, a4, 1
	srli	a4, a4, 31
	srli	t1, a5, 1
	slli	a4, a4, 15
	add	a5, t1, s2
	srli	a5, a5, 24
	sltiu	a6, a5, 15
	vx_split	a5, a6
	bnez	a6, .LBB0_129
# %bb.132:                              #   in Loop: Header=BB0_131 Depth=2
	sltu	t0, t1, s1
	vx_split	a6, t0
	bnez	t0, .LBB0_137
# %bb.133:                              #   in Loop: Header=BB0_131 Depth=2
	srli	t2, t1, 23
	sltiu	t6, t2, 113
	vx_split_n	t0, t6
	beqz	t6, .LBB0_135
# %bb.134:                              #   in Loop: Header=BB0_131 Depth=2
	sub	t6, s4, t2
	slli	t1, t1, 9
	sub	t2, s8, t2
	srli	t1, t1, 9
	sll	t2, s10, t2
	or	t1, t1, s7
	not	t2, t2
	add	t2, t1, t2
	srl	t1, t1, t6
	andi	t1, t1, 1
	add	t1, t2, t1
	srl	t1, t1, t6
	or	a4, t1, a4
	j	.LBB0_136
.LBB0_135:                              #   in Loop: Header=BB0_131 Depth=2
	lui	t2, 522240
	sltu	t2, t2, t1
	slli	t1, t1, 10
	srli	t1, t1, 23
	lw	t6, 340(sp)                     # 4-byte Folded Reload
	or	t1, t1, t6
	czero.eqz	t1, t1, t2
	lw	t6, 336(sp)                     # 4-byte Folded Reload
	czero.nez	t2, t6, t2
	or	a4, t2, a4
	or	a4, t1, a4
.LBB0_136:                              # %join_stub511
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	t0
.LBB0_137:                              # %join_stub512
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	a6
	j	.LBB0_130
.LBB0_138:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	lw	a4, 400(sp)                     # 4-byte Folded Reload
	add	a0, a4, a0
	lw	a5, 344(sp)                     # 4-byte Folded Reload
	or	a1, ra, a5
	add	a2, ra, a5
	slli	a4, a4, 9
	slli	a5, a5, 1
	slli	t1, ra, 1
	slli	a1, a1, 1
	slli	a2, a2, 1
	#APP
	csrr	s2, ng
	#NO_APP
	lw	s1, 244(sp)                     # 4-byte Folded Reload
	add	a6, s1, a5
	slli	a0, a0, 2
	lw	s4, 240(sp)                     # 4-byte Folded Reload
	add	a5, s4, a5
	or	t2, a4, s9
	add	a6, a6, t1
	lw	t0, 200(sp)                     # 4-byte Folded Reload
	add	t0, t0, a0
	addi	a1, a1, 8
	addi	s8, a2, 64
	addi	s10, a2, 72
	add	t1, a5, t1
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	add	t2, a0, t2
	add	t6, s1, a1
	add	s0, s1, s8
	add	s1, s1, s10
	add	s7, s4, a1
	add	s8, s4, s8
	add	s10, s4, s10
	sub	a2, s6, s2
	li	ra, -16
	lui	a4, 512
	li	a5, 112
.LBB0_139:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a6)
	flw	fa5, 0(t0)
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
	flw	fs4, 8(t0)
	flw	fs9, 0(t6)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, fa7
	fmul.s	fa2, fa5, ft8
	fmul.s	fa4, fa5, ft9
	flw	fs10, 0(s0)
	flw	fs11, 0(s1)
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
	flw	fs8, 0(t1)
	flw	fs9, 0(s7)
	flw	fs10, 0(s8)
	flw	fs11, 0(s10)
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
	addi	ra, ra, 16
	addi	a2, a2, 512
	addi	t2, t2, 64
	bltu	ra, a5, .LBB0_139
# %bb.140:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a1, 324(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a0, 380(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 388(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 228(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 384(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	addi	s3, s3, 16
	lw	s4, 372(sp)                     # 4-byte Folded Reload
	lui	a4, 1
	add	s4, s4, a4
	lw	s7, 368(sp)                     # 4-byte Folded Reload
	add	s7, s7, a4
	lw	a0, 392(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fa5, 0(a2)
	lw	s10, 364(sp)                    # 4-byte Folded Reload
	add	s10, s10, a4
	lw	t6, 360(sp)                     # 4-byte Folded Reload
	add	t6, t6, a4
	lw	a0, 408(sp)                     # 4-byte Folded Reload
	add	a0, a0, a4
	sw	a0, 408(sp)                     # 4-byte Folded Spill
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	s2, 412(sp)                     # 4-byte Folded Reload
	add	s2, s2, a4
	lw	a0, 404(sp)                     # 4-byte Folded Reload
	add	a0, a0, a4
	sw	a0, 404(sp)                     # 4-byte Folded Spill
	lw	a0, 320(sp)                     # 4-byte Folded Reload
	slt	a0, s3, a0
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	lw	ra, 232(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_151
	j	.LBB0_4
.LBB0_141:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a0, tmask
	lw	a1, 396(sp)                     # 4-byte Folded Reload
	lw	t6, 156(sp)                     # 4-byte Folded Reload
	lw	s0, 212(sp)                     # 4-byte Folded Reload
	lw	s1, 208(sp)                     # 4-byte Folded Reload
	lw	s11, 188(sp)                    # 4-byte Folded Reload
	lui	s2, 817152
	li	s4, 126
	lui	s7, 2048
	li	s8, 125
	li	s10, -1
	lw	s9, 352(sp)                     # 4-byte Folded Reload
	lw	ra, 348(sp)                     # 4-byte Folded Reload
	j	.LBB0_143
.LBB0_142:                              # %join_stub515
                                        #   in Loop: Header=BB0_143 Depth=2
	vx_join	a4
	slli	a6, a6, 5
	slli	a5, a5, 1
	add	a6, s6, a6
	add	a5, a6, a5
	sltiu	a4, a1, 1984
	addi	a1, a1, 64
	xori	a4, a4, 1
	sh	a2, 0(a5)
	vx_pred_n	a4, a0
	bnez	a4, .LBB0_128
.LBB0_143:                              # %.preheader
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a4, 0
	srli	a5, a1, 7
	andi	a6, a1, 127
	or	t1, a5, s3
	or	t0, a6, a3
	add	t1, t1, a7
	slt	a2, t1, t5
	slti	t2, t0, 128
	and	t2, t2, a2
	vx_split_n	a2, t2
	beqz	t2, .LBB0_145
# %bb.144:                              #   in Loop: Header=BB0_143 Depth=2
	slli	t1, t1, 8
	add	t1, t6, t1
	slli	t0, t0, 1
	add	t0, t1, t0
	lh	a4, 0(t0)
.LBB0_145:                              # %join_stub518
                                        #   in Loop: Header=BB0_143 Depth=2
	vx_join	a2
	li	a2, 0
	slli	a6, a6, 5
	slli	t0, a5, 1
	addi	t1, a1, 16
	add	t2, s6, a6
	srli	a5, t1, 7
	andi	a6, t1, 127
	add	t2, t2, t0
	or	t1, a5, s3
	or	t0, a6, a3
	sh	a4, 0(t2)
	add	t1, t1, a7
	slt	a4, t1, t5
	slti	t2, t0, 128
	and	t2, t2, a4
	vx_split_n	a4, t2
	beqz	t2, .LBB0_147
# %bb.146:                              #   in Loop: Header=BB0_143 Depth=2
	slli	t1, t1, 8
	slli	t0, t0, 1
	add	t0, t6, t0
	add	t0, t0, t1
	lh	a2, 0(t0)
.LBB0_147:                              # %join_stub517
                                        #   in Loop: Header=BB0_143 Depth=2
	vx_join	a4
	li	a4, 0
	slli	a6, a6, 5
	slli	t0, a5, 1
	addi	t1, a1, 32
	add	t2, s6, a6
	srli	a5, t1, 7
	andi	a6, t1, 127
	add	t2, t2, t0
	or	t1, a5, s3
	or	t0, a6, a3
	sh	a2, 0(t2)
	add	t1, t1, a7
	slt	a2, t1, t5
	slti	t2, t0, 128
	and	t2, t2, a2
	vx_split_n	a2, t2
	beqz	t2, .LBB0_149
# %bb.148:                              #   in Loop: Header=BB0_143 Depth=2
	slli	t1, t1, 8
	slli	t0, t0, 1
	add	t0, t6, t0
	add	t0, t0, t1
	lh	a4, 0(t0)
.LBB0_149:                              # %join_stub516
                                        #   in Loop: Header=BB0_143 Depth=2
	vx_join	a2
	li	a2, 0
	slli	a6, a6, 5
	slli	t0, a5, 1
	addi	t1, a1, 48
	add	t2, s6, a6
	srli	a5, t1, 7
	andi	a6, t1, 127
	add	t2, t2, t0
	or	t1, a5, s3
	or	t0, a6, a3
	sh	a4, 0(t2)
	add	t1, t1, a7
	slt	a4, t1, t5
	slti	t2, t0, 128
	and	t2, t2, a4
	vx_split_n	a4, t2
	beqz	t2, .LBB0_142
# %bb.150:                              #   in Loop: Header=BB0_143 Depth=2
	slli	t1, t1, 8
	slli	t0, t0, 1
	add	t0, t6, t0
	add	t0, t0, t1
	lh	a2, 0(t0)
	j	.LBB0_142
.LBB0_151:                              # %.loopexit35.loopexit
	lw	t0, 8(sp)                       # 4-byte Folded Reload
	lw	a1, 4(sp)                       # 4-byte Folded Reload
	lw	t1, 0(sp)                       # 4-byte Folded Reload
	lw	a7, 12(sp)                      # 4-byte Folded Reload
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	lw	s9, 396(sp)                     # 4-byte Folded Reload
	j	.LBB0_153
.LBB0_152:
	lw	a3, 176(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 7
.LBB0_153:                              # %.loopexit35
	slli	a0, a7, 19
	add	a0, a1, a0
	csrr	a1, tmask
	j	.LBB0_155
.LBB0_154:                              # %join_stub513
                                        #   in Loop: Header=BB0_155 Depth=1
	vx_join	a2
	sltiu	a2, s9, 2032
	addi	s9, s9, 16
	addi	t0, t0, 64
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_157
.LBB0_155:                              # =>This Inner Loop Header: Depth=1
	srli	a5, s9, 7
	andi	a4, s9, 127
	or	a6, a5, t2
	or	a4, a4, a3
	slti	a2, a6, 1024
	slti	a7, a4, 128
	and	a7, a2, a7
	vx_split_n	a2, a7
	beqz	a7, .LBB0_154
# %bb.156:                              #   in Loop: Header=BB0_155 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 9
	add	a5, t1, a5
	flw	fa5, 0(t0)
	flw	fa4, 0(a5)
	add	a6, a0, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_154
.LBB0_157:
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
