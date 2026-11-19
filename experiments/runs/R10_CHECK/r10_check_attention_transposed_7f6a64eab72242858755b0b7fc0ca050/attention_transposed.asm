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
	lw	a1, 0(a0)
	lw	s8, 8(a0)
	lw	a2, 16(a0)
	lw	t0, 24(a0)
	sw	a1, 452(sp)
	sw	s8, 448(sp)
	sw	a2, 108(sp)                     # 4-byte Folded Spill
	sw	a2, 444(sp)
	sw	t0, 440(sp)
	#APP
	csrr	a4, 3286
	#NO_APP
	sw	a4, 436(sp)
	#APP
	csrr	a7, 3287
	#NO_APP
	sw	a7, 432(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	sw	a0, 160(sp)                     # 4-byte Folded Spill
	sw	a0, 428(sp)
	#APP
	csrr	s0, 3283
	#NO_APP
	#APP
	csrr	s4, 3295
	#NO_APP
	li	a2, 2047
	slli	a0, s0, 2
	sub	a3, a2, s0
	add	a2, s4, a0
	srli	a3, a3, 4
	add	a5, a0, s4
	slli	a3, a3, 6
	add	a3, a3, a5
	addi	a3, a3, 64
	csrr	a5, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	addi	a2, a2, 64
	xor	a6, a2, a3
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
	add	a6, s4, a0
	lui	a2, 2
	lui	a5, 1046528
	add	t1, a6, a2
	addi	a2, a2, 64
	add	t5, s4, a2
	add	a2, t5, a0
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	sw	t1, 392(sp)                     # 4-byte Folded Spill
	sw	a5, 0(t1)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	sw	a2, 320(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	slli	t6, a4, 4
	addi	t1, t6, 16
	li	a5, 23
	bgtz	t1, .LBB0_3
	j	.LBB0_153
.LBB0_3:
	sw	t5, 4(sp)                       # 4-byte Folded Spill
	sw	a6, 8(sp)                       # 4-byte Folded Spill
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	sw	zero, 412(sp)                   # 4-byte Folded Spill
	sw	t6, 16(sp)                      # 4-byte Folded Spill
	li	s2, 0
	slti	a6, t1, 23
	mulhu	a3, a7, a5
	mul	t2, a7, a5
	lui	a2, 3
	slli	t5, a5, 8
	slli	t0, s0, 6
	czero.nez	t6, a5, a6
	czero.eqz	a6, t1, a6
	mul	a5, a7, t5
	sw	a5, 104(sp)                     # 4-byte Folded Spill
	add	a5, s4, t0
	addi	a7, a2, 132
	addi	t1, a2, 136
	addi	t5, a2, 140
	sw	s0, 396(sp)                     # 4-byte Folded Spill
	addi	s0, a2, 144
	addi	s1, a2, 148
	addi	s3, a2, 152
	addi	s5, a2, 156
	addi	s6, a2, 160
	addi	s7, a2, 164
	sw	s8, 324(sp)                     # 4-byte Folded Spill
	addi	s8, a2, 168
	addi	s9, a2, 172
	addi	s10, a2, 176
	addi	s11, a2, 180
	addi	ra, a2, 184
	or	a6, a6, t6
	sw	a6, 312(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 188
	add	a7, a5, a7
	sw	a7, 148(sp)                     # 4-byte Folded Spill
	add	t1, a5, t1
	sw	t1, 40(sp)                      # 4-byte Folded Spill
	add	t5, a5, t5
	sw	t5, 36(sp)                      # 4-byte Folded Spill
	add	s0, a5, s0
	sw	s0, 32(sp)                      # 4-byte Folded Spill
	add	s1, a5, s1
	sw	s1, 28(sp)                      # 4-byte Folded Spill
	add	s3, a5, s3
	sw	s3, 24(sp)                      # 4-byte Folded Spill
	add	s5, a5, s5
	sw	s5, 144(sp)                     # 4-byte Folded Spill
	add	s6, a5, s6
	sw	s6, 140(sp)                     # 4-byte Folded Spill
	add	s7, a5, s7
	sw	s7, 136(sp)                     # 4-byte Folded Spill
	add	s8, a5, s8
	sw	s8, 132(sp)                     # 4-byte Folded Spill
	lw	s8, 324(sp)                     # 4-byte Folded Reload
	add	s9, a5, s9
	sw	s9, 128(sp)                     # 4-byte Folded Spill
	add	s10, a5, s10
	sw	s10, 124(sp)                    # 4-byte Folded Spill
	add	s11, a5, s11
	sw	s11, 120(sp)                    # 4-byte Folded Spill
	add	ra, a5, ra
	sw	ra, 116(sp)                     # 4-byte Folded Spill
	add	a6, a5, a6
	sw	a6, 112(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1280
	add	a6, a5, a6
	sw	a6, 308(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1284
	add	a6, a5, a6
	sw	a6, 304(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1288
	add	a6, a5, a6
	sw	a6, 300(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1292
	add	a6, a5, a6
	sw	a6, 296(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1296
	add	a6, a5, a6
	sw	a6, 292(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1300
	add	a6, a5, a6
	sw	a6, 288(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1304
	add	a6, a5, a6
	sw	a6, 284(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1308
	add	a6, a5, a6
	sw	a6, 280(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1312
	add	a6, a5, a6
	sw	a6, 276(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1316
	add	a6, a5, a6
	sw	a6, 272(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1320
	add	a6, a5, a6
	sw	a6, 268(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1324
	add	a6, a5, a6
	sw	a6, 264(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1328
	add	a6, a5, a6
	sw	a6, 260(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1332
	add	a6, a5, a6
	sw	a6, 256(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1336
	add	a6, a5, a6
	sw	a6, 252(sp)                     # 4-byte Folded Spill
	addi	a6, a2, 1340
	add	a5, a5, a6
	sw	a5, 248(sp)                     # 4-byte Folded Spill
	srli	a5, a4, 28
	sw	a3, 316(sp)                     # 4-byte Folded Spill
	add	a5, a3, a5
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	add	a7, t2, s6
	sltu	t6, a7, t2
	add	t6, a5, t6
	slli	a5, a4, 12
	lw	a4, 396(sp)                     # 4-byte Folded Reload
	slli	a4, a4, 28
	srli	a4, a4, 30
	lw	ra, 104(sp)                     # 4-byte Folded Reload
	add	a6, ra, a5
	slli	t1, a4, 10
	add	a6, a6, t1
	lui	a3, 2
	addi	s9, a3, 128
	lw	a3, 396(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 4
	andi	s1, a3, 192
	lw	a3, 396(sp)                     # 4-byte Folded Reload
	addi	a3, a3, 16
	srli	a3, a3, 6
	addi	t1, a2, 128
	add	t1, s4, t1
	lw	t5, 396(sp)                     # 4-byte Folded Reload
	srli	t5, t5, 6
	slli	s0, t5, 1
	add	s0, t0, s0
	slli	s3, s1, 2
	add	s3, t1, s3
	sw	s3, 244(sp)                     # 4-byte Folded Spill
	add	t1, t1, t0
	sw	t1, 20(sp)                      # 4-byte Folded Spill
	add	t0, t0, s9
	slli	t1, a3, 1
	add	s7, t0, t1
	sltiu	t0, a7, 31
	czero.nez	t0, t0, t6
	slli	s1, s1, 1
	add	s1, s4, s1
	lui	t6, 4
	addi	s3, t6, -1728
	add	s3, s1, s3
	sw	s3, 240(sp)                     # 4-byte Folded Spill
	addi	s3, t6, -1712
	add	s1, s1, s3
	sw	s1, 236(sp)                     # 4-byte Folded Spill
	add	a5, a1, a5
	add	a5, a5, ra
	andi	a5, a5, 3
	seqz	a5, a5
	and	a5, t0, a5
	sw	a5, 232(sp)                     # 4-byte Folded Spill
	add	a6, a1, a6
	sw	a6, 96(sp)                      # 4-byte Folded Spill
	andi	s10, a1, 3
	addi	a1, a1, 520
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	fmv.w.x	fa6, zero
	addi	a1, t6, -1792
	addi	a5, t6, -1216
	lw	a6, 396(sp)                     # 4-byte Folded Reload
	addi	a6, a6, 48
	srli	t6, a6, 6
	lw	a6, 396(sp)                     # 4-byte Folded Reload
	addi	s1, a6, 32
	srli	s1, s1, 6
	add	a6, s4, a0
	add	a1, a6, a1
	sw	a1, 388(sp)                     # 4-byte Folded Spill
	add	a5, a6, a5
	sw	a5, 224(sp)                     # 4-byte Folded Spill
	addi	a5, a2, 1152
	add	t0, a6, s9
	add	s11, a6, a5
	lw	a1, 396(sp)                     # 4-byte Folded Reload
	srli	a1, a1, 4
	slli	a6, a1, 2
	add	a6, a6, s4
	add	a6, a6, a5
	sw	a6, 220(sp)                     # 4-byte Folded Spill
	lw	a6, 396(sp)                     # 4-byte Folded Reload
	slli	a6, a6, 1
	add	s3, a6, s4
	add	a5, s3, a5
	add	s3, s3, s9
	slli	s5, t6, 1
	add	s5, s5, s9
	sw	s5, 88(sp)                      # 4-byte Folded Spill
	slli	s5, s1, 1
	add	s5, s5, s9
	sw	s5, 84(sp)                      # 4-byte Folded Spill
	add	s0, s0, s9
	add	s9, s4, s9
	addi	a2, a2, 1216
	slli	t5, t5, 8
	add	a1, a1, s6
	mv	t1, s6
	sw	a1, 216(sp)                     # 4-byte Folded Spill
	li	a1, 1023
	lw	s5, 396(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s5
	srli	s5, a1, 6
	slli	a1, s5, 7
	add	a1, a1, a6
	addi	s6, a6, 96
	sw	s6, 212(sp)                     # 4-byte Folded Spill
	addi	a6, a6, 64
	sw	a6, 80(sp)                      # 4-byte Folded Spill
	li	a6, 255
	lw	s6, 396(sp)                     # 4-byte Folded Reload
	sub	a6, a6, s6
	lui	s6, 32769
	addi	s6, s6, -1
	sw	s6, 208(sp)                     # 4-byte Folded Spill
	lui	s6, 208896
	addi	s6, s6, 1
	sw	s6, 204(sp)                     # 4-byte Folded Spill
	lui	s6, 8
	addi	s6, s6, -512
	sw	s6, 340(sp)                     # 4-byte Folded Spill
	li	s6, 31
	slli	s6, s6, 10
	sw	s6, 336(sp)                     # 4-byte Folded Spill
	lw	s6, 396(sp)                     # 4-byte Folded Reload
	andi	s6, s6, 12
	sw	s6, 200(sp)                     # 4-byte Folded Spill
	add	a7, a7, s6
	sw	a7, 196(sp)                     # 4-byte Folded Spill
	add	a7, s4, a2
	add	t5, t5, a0
	slli	t6, t6, 8
	addi	s6, t0, 192
	slli	s1, s1, 8
	slli	a3, a3, 8
	slli	a4, a4, 11
	srli	a2, a6, 4
	add	a3, a3, a0
	add	a6, ra, s1
	add	a6, a6, a0
	sw	a7, 192(sp)                     # 4-byte Folded Spill
	add	a0, a7, a0
	sw	a0, 380(sp)                     # 4-byte Folded Spill
	addi	a0, s3, 96
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	add	a0, t5, ra
	lw	s3, 108(sp)                     # 4-byte Folded Reload
	add	t5, s3, t5
	sw	t5, 408(sp)                     # 4-byte Folded Spill
	add	a7, ra, t6
	mv	t5, ra
	add	t6, s3, t6
	sw	t6, 72(sp)                      # 4-byte Folded Spill
	add	s1, s3, s1
	sw	s1, 68(sp)                      # 4-byte Folded Spill
	lui	s1, 1046528
	slli	t0, a2, 5
	add	t0, a5, t0
	addi	a5, a5, 1216
	sw	a5, 184(sp)                     # 4-byte Folded Spill
	sw	s4, 100(sp)                     # 4-byte Folded Spill
	add	a4, a4, s4
	slli	s5, s5, 8
	slli	a2, a2, 6
	add	t6, s8, a0
	add	ra, s8, a7
	addi	a0, s0, 32
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	lw	s0, 396(sp)                     # 4-byte Folded Reload
	addi	a0, s7, 1024
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	add	a0, a3, t5
	add	a3, a3, s3
	addi	a4, a4, 1024
	sw	a4, 180(sp)                     # 4-byte Folded Spill
	addi	s5, s5, 256
	add	a2, s11, a2
	add	a6, a6, s8
	add	a0, a0, s8
	addi	a3, a3, 64
	sw	a3, 404(sp)                     # 4-byte Folded Spill
	addi	a2, a2, 192
	sw	a2, 424(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 224
	addi	a2, t0, 1248
	sw	a2, 172(sp)                     # 4-byte Folded Spill
	addi	a2, a6, 128
	addi	t0, a0, 64
	lw	s7, 160(sp)                     # 4-byte Folded Reload
	slli	s7, s7, 7
	andi	a0, s8, 3
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	andi	a0, s3, 3
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	or	a0, s0, t1
	sw	a0, 168(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 164(sp)                     # 4-byte Folded Spill
	li	t1, 120
	sw	s11, 384(sp)                    # 4-byte Folded Spill
	addi	a0, s11, 128
	sw	a0, 376(sp)                     # 4-byte Folded Spill
	mv	s11, a2
	sw	s10, 228(sp)                    # 4-byte Folded Spill
	sw	s6, 188(sp)                     # 4-byte Folded Spill
	sw	s9, 56(sp)                      # 4-byte Folded Spill
	sw	s5, 176(sp)                     # 4-byte Folded Spill
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	sw	s7, 48(sp)                      # 4-byte Folded Spill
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
	add	a0, t2, s2
	sltu	a1, a0, t2
	lw	a2, 316(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	sltiu	a0, a0, 31
	seqz	a1, a1
	and	a0, a1, a0
	sw	a0, 356(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_12
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_12
# %bb.6:                                # %.preheader450
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a1, tmask
	lw	a2, 212(sp)                     # 4-byte Folded Reload
.LBB0_7:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	a3, t6, a0
	lw	a3, 0(a3)
	add	a4, s6, a0
	add	a5, t0, a0
	sw	a3, -192(a4)
	lw	a3, 0(a5)
	slli	a5, a2, 1
	add	a6, s11, a0
	sw	a3, -128(a4)
	add	a3, ra, a0
	lw	a6, 0(a6)
	andi	a5, a5, 252
	add	a3, a3, a5
	addi	a0, a0, 256
	sw	a6, -64(a4)
	lw	a3, 0(a3)
	addi	a2, a2, 128
	xor	a5, a0, s5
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
	csrr	a5, tid
	#NO_APP
	#APP
	csrr	a1, ng
	#NO_APP
	srli	a4, a5, 1
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	add	a0, a0, a4
	andi	t5, a5, 1
	lw	a2, 232(sp)                     # 4-byte Folded Reload
	sw	t0, 360(sp)                     # 4-byte Folded Spill
	lui	s8, 4096
	sw	a4, 400(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_22
# %bb.9:                                #   in Loop: Header=BB0_4 Depth=1
	slli	a2, a0, 8
	sub	a0, s9, a1
	slli	a1, t5, 2
	or	a1, a2, a1
	lw	a2, 92(sp)                      # 4-byte Folded Reload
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
.LBB0_10:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -520(a2)
	flw	fs9, -512(a2)
	flw	fs10, -8(a2)
	flw	fs11, 0(a2)
	or	a1, a0, s8
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	addi	a3, a3, 8
	addi	a0, a0, 16
	addi	a2, a2, 16
	bltu	a3, t1, .LBB0_10
# %bb.11:                               # %.loopexit30.loopexit
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	a6, 782336
	j	.LBB0_53
.LBB0_12:                               # %.preheader33.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a0, tmask
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	mv	a2, s0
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
	add	a5, a5, t2
	slti	a6, a5, 46
	vx_split_n	a4, a6
	beqz	a6, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=2
	slli	a5, a5, 8
	andi	a3, a2, 127
	add	a5, s8, a5
	slli	a3, a3, 1
	add	a3, a5, a3
	lh	a3, 0(a3)
.LBB0_16:                               # %join_stub493
                                        #   in Loop: Header=BB0_14 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -96(a1)
	addi	a5, a2, 16
	srli	a3, a5, 7
	or	a6, a3, s2
	add	a6, a6, t2
	slti	a7, a6, 46
	vx_split_n	a3, a7
	beqz	a7, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=2
	slli	a6, a6, 8
	andi	a4, a5, 127
	slli	a4, a4, 1
	add	a4, s8, a4
	add	a4, a4, a6
	lh	a4, 0(a4)
.LBB0_18:                               # %join_stub492
                                        #   in Loop: Header=BB0_14 Depth=2
	vx_join	a3
	li	a3, 0
	sh	a4, -64(a1)
	addi	a5, a2, 32
	srli	a4, a5, 7
	or	a6, a4, s2
	add	a6, a6, t2
	slti	a7, a6, 46
	vx_split_n	a4, a7
	beqz	a7, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_14 Depth=2
	slli	a6, a6, 8
	andi	a3, a5, 127
	slli	a3, a3, 1
	add	a3, s8, a3
	add	a3, a3, a6
	lh	a3, 0(a3)
.LBB0_20:                               # %join_stub491
                                        #   in Loop: Header=BB0_14 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -32(a1)
	addi	a5, a2, 48
	srli	a3, a5, 7
	or	a6, a3, s2
	add	a6, a6, t2
	slti	a7, a6, 46
	vx_split_n	a3, a7
	beqz	a7, .LBB0_13
# %bb.21:                               #   in Loop: Header=BB0_14 Depth=2
	slli	a6, a6, 8
	andi	a4, a5, 127
	slli	a4, a4, 1
	add	a4, s8, a4
	add	a4, a4, a6
	lh	a4, 0(a4)
	j	.LBB0_13
.LBB0_22:                               #   in Loop: Header=BB0_4 Depth=1
	sw	a5, 420(sp)                     # 4-byte Folded Spill
	li	s0, 120
	li	a3, 0
	addi	a7, a0, 2
	sub	t1, s9, a1
	slli	a1, a4, 8
	mv	s4, t5
	slli	a2, t5, 2
	fmv.w.x	fa1, zero
	or	a1, a1, a2
	lw	t5, 96(sp)                      # 4-byte Folded Reload
	add	t5, t5, a1
	li	s3, -8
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
.LBB0_23:                               # %join_stub497
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t0
	or	a1, a6, a5
	fmv.w.x	fs11, a1
.LBB0_24:                               # %join_stub498
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a4
	add	a1, t1, a3
	or	a1, a1, s8
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	addi	s3, s3, 8
	addi	a3, a3, 16
	bgeu	s3, s0, .LBB0_52
.LBB0_25:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a4, 0
	slti	a2, a0, 46
	vx_split_n	a5, a2
	add	a1, t5, a3
	beqz	a2, .LBB0_28
# %bb.26:                               #   in Loop: Header=BB0_25 Depth=2
	beqz	s10, .LBB0_31
# %bb.27:                               #   in Loop: Header=BB0_25 Depth=2
	lhu	a4, 0(a1)
.LBB0_28:                               #   in Loop: Header=BB0_25 Depth=2
	li	a6, 0
	vx_split_n	t0, a2
	beqz	a2, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_25 Depth=2
	lh	a6, 2(a1)
	slli	a6, a6, 16
.LBB0_30:                               # %join_stub494
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t0
	or	a4, a6, a4
	fmv.w.x	fs8, a4
	j	.LBB0_32
.LBB0_31:                               #   in Loop: Header=BB0_25 Depth=2
	flw	fs8, 0(a1)
.LBB0_32:                               # %join_stub501
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a5
	li	a5, 0
	vx_split_n	a4, a2
	beqz	a2, .LBB0_35
# %bb.33:                               #   in Loop: Header=BB0_25 Depth=2
	beqz	s10, .LBB0_38
# %bb.34:                               #   in Loop: Header=BB0_25 Depth=2
	lhu	a5, 8(a1)
.LBB0_35:                               #   in Loop: Header=BB0_25 Depth=2
	li	a6, 0
	vx_split_n	t0, a2
	beqz	a2, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_25 Depth=2
	lh	a6, 10(a1)
	slli	a6, a6, 16
.LBB0_37:                               # %join_stub495
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t0
	or	a2, a6, a5
	fmv.w.x	fs9, a2
	j	.LBB0_39
.LBB0_38:                               #   in Loop: Header=BB0_25 Depth=2
	flw	fs9, 8(a1)
.LBB0_39:                               # %join_stub500
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a4
	li	a5, 0
	slti	a2, a7, 46
	vx_split_n	a4, a2
	beqz	a2, .LBB0_42
# %bb.40:                               #   in Loop: Header=BB0_25 Depth=2
	beqz	s10, .LBB0_45
# %bb.41:                               #   in Loop: Header=BB0_25 Depth=2
	lhu	a5, 512(a1)
.LBB0_42:                               #   in Loop: Header=BB0_25 Depth=2
	li	a6, 0
	vx_split_n	t0, a2
	beqz	a2, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_25 Depth=2
	lh	a6, 514(a1)
	slli	a6, a6, 16
.LBB0_44:                               # %join_stub496
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t0
	or	a5, a6, a5
	fmv.w.x	fs10, a5
	j	.LBB0_46
.LBB0_45:                               #   in Loop: Header=BB0_25 Depth=2
	flw	fs10, 512(a1)
.LBB0_46:                               # %join_stub499
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a4
	li	a5, 0
	vx_split_n	a4, a2
	beqz	a2, .LBB0_49
# %bb.47:                               #   in Loop: Header=BB0_25 Depth=2
	beqz	s10, .LBB0_51
# %bb.48:                               #   in Loop: Header=BB0_25 Depth=2
	lhu	a5, 520(a1)
.LBB0_49:                               #   in Loop: Header=BB0_25 Depth=2
	li	a6, 0
	vx_split_n	t0, a2
	beqz	a2, .LBB0_23
# %bb.50:                               #   in Loop: Header=BB0_25 Depth=2
	lh	a6, 522(a1)
	slli	a6, a6, 16
	j	.LBB0_23
.LBB0_51:                               #   in Loop: Header=BB0_25 Depth=2
	flw	fs11, 520(a1)
	j	.LBB0_24
.LBB0_52:                               # %.loopexit30.loopexit449
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	a6, 782336
	lw	s0, 396(sp)                     # 4-byte Folded Reload
	lw	a4, 400(sp)                     # 4-byte Folded Reload
	lw	a5, 420(sp)                     # 4-byte Folded Reload
	mv	t5, s4
.LBB0_53:                               # %.loopexit30
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a0, a4, 6
	slli	a2, t5, 2
	lw	a1, 244(sp)                     # 4-byte Folded Reload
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
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	slt	a2, a3, s2
	vx_split	a0, a2
	fmv.w.x	fa5, s1
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
	bnez	a2, .LBB0_55
# %bb.54:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa4
.LBB0_55:                               # %join_stub538
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a2, a5, 1
	slli	a4, a4, 4
	sw	a4, 348(sp)                     # 4-byte Folded Spill
	andi	a2, a2, 2
	sw	a2, 344(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a2, s2, a3
	vx_split_n	a0, a2
	fmv.w.x	fa3, s1
	beqz	a2, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 148(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa4, fa3
.LBB0_57:                               # %join_stub537
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	addi	a0, s2, 2
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s1
	bnez	a2, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_59:                               # %join_stub536
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, s2, 3
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s1
	bnez	a2, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_61:                               # %join_stub535
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s2, 4
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s1
	bnez	a2, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_63:                               # %join_stub534
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, s2, 5
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa3, s1
	bnez	a2, .LBB0_65
# %bb.64:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa3, fa2
.LBB0_65:                               # %join_stub533
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa4, fa5, fa4
	vx_join	a0
	addi	a0, s2, 6
	slt	a2, a3, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s1
	bnez	a2, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_67:                               # %join_stub532
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa4, fa3
	vx_join	a0
	addi	a0, s2, 7
	slt	a2, a3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa4, s1
	beqz	a2, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_69:                               # %join_stub531
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s2, 8
	slt	a2, a3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa5, s1
	beqz	a2, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 140(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_71:                               # %join_stub530
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s2, 9
	slt	a2, a3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa4, s1
	beqz	a2, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 136(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_73:                               # %join_stub529
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s2, 10
	slt	a2, a3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa5, s1
	beqz	a2, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 132(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_75:                               # %join_stub528
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s2, 11
	slt	a2, a3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa4, s1
	beqz	a2, .LBB0_77
# %bb.76:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_77:                               # %join_stub527
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s2, 12
	slt	a2, a3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa5, s1
	beqz	a2, .LBB0_79
# %bb.78:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_79:                               # %join_stub526
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s2, 13
	slt	a2, a3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa4, s1
	beqz	a2, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_81:                               # %join_stub525
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s2, 14
	slt	a2, a3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa5, s1
	beqz	a2, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_83:                               # %join_stub524
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa4, fa3, fa4
	vx_join	a0
	addi	a0, s2, 15
	slt	a2, a3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa3, s1
	beqz	a2, .LBB0_85
# %bb.84:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa3, fa2
.LBB0_85:                               # %join_stub523
                                        #   in Loop: Header=BB0_4 Depth=1
	sw	s11, 364(sp)                    # 4-byte Folded Spill
	sw	ra, 368(sp)                     # 4-byte Folded Spill
	sw	t6, 372(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa4, fa5
	vx_join	a0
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
	auipc	a3, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	s11, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	s8, %pcrel_hi(.LCPI0_5)
	lw	a4, 384(sp)                     # 4-byte Folded Reload
	fsw	fa4, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a2, 392(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa3, 0(a4)
.Lpcrel_hi6:
	auipc	t1, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	a0, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	ra, %pcrel_hi(.LCPI0_8)
	fmax.s	fa4, fa4, fa3
	fsw	fa4, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fa4, 0(a2)
	flw	fa3, 0(a4)
.Lpcrel_hi9:
	auipc	s3, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t5, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	a7, %pcrel_hi(.LCPI0_11)
	fsub.s	fa3, fa4, fa3
	fle.s	a2, fa5, fa3
	fle.s	a4, fa3, fa2
	and	a2, a2, a4
	vx_split_n	a4, a2
	lui	a5, 260096
	fmv.w.x	fa4, a5
	lw	s6, 424(sp)                     # 4-byte Folded Reload
	beqz	a2, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_4 Depth=1
	fmv.w.x	fa2, a6
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s11)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s8)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(t1)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(a0)
	fcvt.w.s	a2, fa2, rtz
	fcvt.s.w	fa2, a2
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(ra)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(s3)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t5)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(a7)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	t0, 258048
	fmv.w.x	fa1, t0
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
	xori	a5, a2, 1
	vx_split	a2, a5
	bnez	a5, .LBB0_101
# %bb.88:                               #   in Loop: Header=BB0_4 Depth=1
	lui	s4, 260096
	lw	a5, 420(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a5)
	lui	a5, 522240
	fmv.w.x	fa1, a5
	flt.s	a5, fa0, fa3
	vx_split	t6, a5
	bnez	a5, .LBB0_100
# %bb.89:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a5, 416(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a5)
	flt.s	a5, fa3, fa1
	vx_split	s0, a5
	bnez	a5, .LBB0_99
# %bb.90:                               #   in Loop: Header=BB0_4 Depth=1
	lui	t0, 782336
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a3)
	lui	a5, 258048
	fmv.w.x	fa2, a5
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	a5, fa0, fa1
	xor	a5, a5, zero
	snez	a6, a5
	vx_split	a5, a6
	fmv.s	fa0, fa2
	bnez	a6, .LBB0_92
# %bb.91:                               #   in Loop: Header=BB0_4 Depth=1
	fmv.w.x	fa0, t0
.LBB0_92:                               #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s11)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s8)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(t1)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(a0)
	fcvt.w.s	a6, fa1, rtz
	fcvt.s.w	fa1, a6
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(ra)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(s3)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t5)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(a7)
	vx_join	a5
	slti	a5, a6, 128
	xori	t0, a5, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	a5, t0
	beqz	t0, .LBB0_94
# %bb.93:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a6, 520192
	fmv.w.x	fa2, a6
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	j	.LBB0_98
.LBB0_94:                               #   in Loop: Header=BB0_4 Depth=1
	slti	s1, a6, -126
	slli	t0, a6, 23
	vx_split_n	a6, s1
	beqz	s1, .LBB0_96
# %bb.95:                               #   in Loop: Header=BB0_4 Depth=1
	lui	s1, 309248
	add	t0, t0, s1
	fmv.w.x	fa2, t0
	fmul.s	fa3, fa3, fa2
	lui	t0, 210944
	fmv.w.x	fa2, t0
	fmul.s	fa2, fa3, fa2
	lui	s1, 1046528
	j	.LBB0_97
.LBB0_96:                               #   in Loop: Header=BB0_4 Depth=1
	add	t0, t0, s4
	fmv.w.x	fa2, t0
	fmul.s	fa2, fa3, fa2
	lui	s1, 1046528
.LBB0_97:                               # %join_stub502
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a6
.LBB0_98:                               # %join_stub503
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a5
	lui	a6, 782336
.LBB0_99:                               # %join_stub504
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s0
	fmv.s	fa1, fa2
	lw	s0, 396(sp)                     # 4-byte Folded Reload
.LBB0_100:                              # %join_stub505
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t6
	fmv.s	fa3, fa1
.LBB0_101:                              # %join_stub506
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a2
.LBB0_102:                              # %join_stub522
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	s4, 260096
	vx_join	a4
	lw	a2, 380(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	or	t6, s2, s0
	csrr	s10, tmask
	lw	a4, 216(sp)                     # 4-byte Folded Reload
	lw	s5, 220(sp)                     # 4-byte Folded Reload
	lw	s0, 376(sp)                     # 4-byte Folded Reload
	j	.LBB0_105
.LBB0_103:                              #   in Loop: Header=BB0_105 Depth=2
	fmv.w.x	fa2, a6
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s11)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s8)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(t1)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(a0)
	fcvt.w.s	a5, fa2, rtz
	fcvt.s.w	fa2, a5
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(ra)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(s3)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t5)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(a7)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	t0, 258048
	fmv.w.x	fa1, t0
	slli	a5, a5, 23
	add	a5, a5, s4
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a5
	fmul.s	fa3, fa3, fa2
.LBB0_104:                              # %join_stub520
                                        #   in Loop: Header=BB0_105 Depth=2
	vx_join	a2
	fsw	fa3, 0(s0)
	addi	s0, s0, 64
	addi	s5, s5, 4
	addi	a4, a4, 1
	xor	a2, s0, s6
	seqz	a2, a2
	vx_pred_n	a2, s10
	bnez	a2, .LBB0_123
.LBB0_105:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	a2, t6, 23
	slt	a5, a4, t6
	xori	a5, a5, 1
	and	a5, a2, a5
	vx_split_n	a2, a5
	fmv.w.x	fa3, s1
	beqz	a5, .LBB0_107
# %bb.106:                              #   in Loop: Header=BB0_105 Depth=2
	flw	fa3, -1152(s0)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa3, fa2
.LBB0_107:                              # %join_stub521
                                        #   in Loop: Header=BB0_105 Depth=2
	vx_join	a2
	flw	fa2, 0(s5)
	fsub.s	fa3, fa3, fa2
	fmv.w.x	fa2, zero
	fle.s	a2, fa5, fa3
	fle.s	a5, fa3, fa2
	and	a5, a2, a5
	vx_split	a2, a5
	bnez	a5, .LBB0_103
# %bb.108:                              #   in Loop: Header=BB0_105 Depth=2
	feq.s	a5, fa3, fa3
	xori	a5, a5, 1
	vx_split	s6, a5
	bnez	a5, .LBB0_122
# %bb.109:                              #   in Loop: Header=BB0_105 Depth=2
	lw	a5, 420(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	a5, fa1, fa3
	vx_split	s1, a5
	lui	t0, 522240
	fmv.w.x	fa1, t0
	bnez	a5, .LBB0_121
# %bb.110:                              #   in Loop: Header=BB0_105 Depth=2
	lui	t0, 258048
	lw	a5, 416(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a5)
	flt.s	a6, fa3, fa1
	vx_split	a5, a6
	bnez	a6, .LBB0_120
# %bb.111:                              #   in Loop: Header=BB0_105 Depth=2
	sw	a5, 328(sp)                     # 4-byte Folded Spill
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a3)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a6, fa0, fa1
	fmv.w.x	fa2, t0
	xor	a6, a6, zero
	snez	t0, a6
	vx_split	a6, t0
	fmv.s	fa0, fa2
	bnez	t0, .LBB0_113
# %bb.112:                              #   in Loop: Header=BB0_105 Depth=2
	lui	t0, 782336
	fmv.w.x	fa0, t0
.LBB0_113:                              #   in Loop: Header=BB0_105 Depth=2
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s11)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s8)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(t1)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(a0)
	fcvt.w.s	t0, fa1, rtz
	fcvt.s.w	fa1, t0
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(ra)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(s3)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t5)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(a7)
	vx_join	a6
	slti	a6, t0, 128
	xori	a6, a6, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	a5, a6
	sw	a5, 332(sp)                     # 4-byte Folded Spill
	beqz	a6, .LBB0_115
# %bb.114:                              #   in Loop: Header=BB0_105 Depth=2
	lui	a6, 520192
	fmv.w.x	fa2, a6
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	lw	a5, 328(sp)                     # 4-byte Folded Reload
	j	.LBB0_119
.LBB0_115:                              #   in Loop: Header=BB0_105 Depth=2
	slti	a6, t0, -126
	slli	t0, t0, 23
	vx_split_n	a5, a6
	sw	a5, 44(sp)                      # 4-byte Folded Spill
	beqz	a6, .LBB0_117
# %bb.116:                              #   in Loop: Header=BB0_105 Depth=2
	lui	a6, 309248
	add	t0, t0, a6
	fmv.w.x	fa2, t0
	fmul.s	fa3, fa3, fa2
	lui	a6, 210944
	fmv.w.x	fa2, a6
	fmul.s	fa2, fa3, fa2
	lw	a5, 328(sp)                     # 4-byte Folded Reload
	j	.LBB0_118
.LBB0_117:                              #   in Loop: Header=BB0_105 Depth=2
	add	t0, t0, s4
	fmv.w.x	fa2, t0
	fmul.s	fa2, fa3, fa2
	lw	a5, 328(sp)                     # 4-byte Folded Reload
.LBB0_118:                              # %join_stub507
                                        #   in Loop: Header=BB0_105 Depth=2
	lw	a6, 44(sp)                      # 4-byte Folded Reload
	vx_join	a6
.LBB0_119:                              # %join_stub508
                                        #   in Loop: Header=BB0_105 Depth=2
	lw	a6, 332(sp)                     # 4-byte Folded Reload
	vx_join	a6
.LBB0_120:                              # %join_stub509
                                        #   in Loop: Header=BB0_105 Depth=2
	vx_join	a5
	fmv.s	fa1, fa2
	lui	a6, 782336
.LBB0_121:                              # %join_stub510
                                        #   in Loop: Header=BB0_105 Depth=2
	vx_join	s1
	fmv.s	fa3, fa1
	lui	s1, 1046528
.LBB0_122:                              # %join_stub511
                                        #   in Loop: Header=BB0_105 Depth=2
	vx_join	s6
	lw	s6, 424(sp)                     # 4-byte Folded Reload
	j	.LBB0_104
.LBB0_123:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 308(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 304(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 300(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 296(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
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
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 256(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 248(sp)                     # 4-byte Folded Reload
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
	beqz	a0, .LBB0_142
# %bb.124:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_142
# %bb.125:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_142
# %bb.126:                              #   in Loop: Header=BB0_4 Depth=1
	csrr	a1, tmask
	lw	a2, 404(sp)                     # 4-byte Folded Reload
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	lw	a4, 100(sp)                     # 4-byte Folded Reload
	lw	a5, 212(sp)                     # 4-byte Folded Reload
	lw	a7, 408(sp)                     # 4-byte Folded Reload
	lw	s5, 412(sp)                     # 4-byte Folded Reload
	lw	s6, 88(sp)                      # 4-byte Folded Reload
	lw	s8, 84(sp)                      # 4-byte Folded Reload
	lw	s10, 72(sp)                     # 4-byte Folded Reload
	lw	s11, 68(sp)                     # 4-byte Folded Reload
	lw	ra, 64(sp)                      # 4-byte Folded Reload
	lw	s4, 104(sp)                     # 4-byte Folded Reload
	lw	s9, 60(sp)                      # 4-byte Folded Reload
	lw	s7, 52(sp)                      # 4-byte Folded Reload
.LBB0_127:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slli	a6, a5, 25
	slli	t0, a3, 25
	add	t1, a7, s4
	lw	t1, 0(t1)
	add	t5, a4, ra
	add	t6, a2, s4
	add	s0, a4, s9
	srli	s1, t1, 16
	sh	t1, -32(t5)
	sh	s1, 0(t5)
	lw	t1, 0(t6)
	add	t5, s11, s4
	add	t6, a4, s8
	add	s1, s10, s4
	srli	s3, t1, 16
	sh	t1, 0(s0)
	sh	s3, 32(s0)
	add	t1, a4, s6
	addi	a7, a7, 256
	addi	a5, a5, 128
	addi	a4, a4, 2
	addi	a3, a3, 128
	addi	a2, a2, 256
	srli	a6, a6, 26
	srli	t0, t0, 26
	add	t5, t5, s5
	add	s1, s1, s5
	slli	s0, t0, 2
	add	t5, t5, a0
	add	t5, t5, s0
	xor	s0, a5, s7
	slli	t0, t0, 6
	add	t0, t6, t0
	slli	t6, a6, 6
	lw	t5, 0(t5)
	slli	a6, a6, 2
	add	s1, s1, a0
	add	a6, s1, a6
	srli	s1, t5, 16
	sh	t5, 0(t0)
	sh	s1, 32(t0)
	lw	a6, 0(a6)
	addi	a0, a0, 256
	seqz	t0, s0
	add	t1, t1, t6
	srli	t5, a6, 16
	sh	a6, 0(t1)
	sh	t5, 32(t1)
	vx_pred_n	t0, a1
	beqz	t0, .LBB0_127
# %bb.128:                              # %.loopexit.loopexit448
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	s1, 1046528
	lw	t5, 208(sp)                     # 4-byte Folded Reload
	lw	t6, 204(sp)                     # 4-byte Folded Reload
	lw	s9, 56(sp)                      # 4-byte Folded Reload
	lw	s7, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 172(sp)                     # 4-byte Folded Reload
	lui	s0, 817152
	li	s4, 126
	lui	s5, 2048
	li	s6, 125
	li	s8, -1
	lw	s10, 352(sp)                    # 4-byte Folded Reload
	lw	s11, 348(sp)                    # 4-byte Folded Reload
	lw	ra, 344(sp)                     # 4-byte Folded Reload
.LBB0_129:                              # %.loopexit
                                        #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	csrr	a0, tmask
	lw	a1, 376(sp)                     # 4-byte Folded Reload
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	j	.LBB0_132
.LBB0_130:                              #   in Loop: Header=BB0_132 Depth=2
	slli	a5, a7, 18
	srli	a5, a5, 31
	add	a7, a7, t5
	add	a5, a7, a5
	srli	a5, a5, 13
	or	a3, a5, a3
.LBB0_131:                              # %join_stub515
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	a4
	sh	a3, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a3, a2, s3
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
	sltu	a6, a7, t6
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
	sub	t0, s6, t0
	srli	a7, a7, 9
	sll	t0, s8, t0
	or	a7, a7, s5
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
	lw	t1, 340(sp)                     # 4-byte Folded Reload
	or	a7, a7, t1
	czero.eqz	a7, a7, t0
	lw	t1, 336(sp)                     # 4-byte Folded Reload
	czero.nez	t0, t1, t0
	or	a3, t0, a3
	or	a3, a7, a3
.LBB0_137:                              # %join_stub512
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	a6
.LBB0_138:                              # %join_stub513
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	a5
	j	.LBB0_131
.LBB0_139:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	lw	a3, 400(sp)                     # 4-byte Folded Reload
	add	a0, a3, a0
	or	a1, s11, ra
	add	a2, s11, ra
	slli	a3, a3, 9
	slli	a4, ra, 1
	slli	a7, s11, 1
	slli	a1, a1, 1
	slli	a2, a2, 1
	#APP
	csrr	a5, ng
	#NO_APP
	lw	s5, 240(sp)                     # 4-byte Folded Reload
	add	a6, s5, a4
	slli	t0, a0, 2
	lw	t6, 236(sp)                     # 4-byte Folded Reload
	add	a4, t6, a4
	or	t1, a3, s10
	add	a0, a6, a7
	lw	a3, 192(sp)                     # 4-byte Folded Reload
	add	a3, a3, t0
	addi	a1, a1, 8
	addi	s11, a2, 64
	addi	ra, a2, 72
	add	a7, a4, a7
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	add	t1, a2, t1
	add	t5, s5, a1
	add	s3, s5, s11
	add	s5, s5, ra
	add	s8, t6, a1
	add	s11, t6, s11
	add	ra, t6, ra
	sub	t6, s9, a5
	li	s10, -16
	lui	a2, 512
	li	a4, 112
.LBB0_140:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a0)
	flw	fa5, 0(a3)
	flw	fa4, -1024(t1)
	flw	fa3, -1016(t1)
	flw	fa2, -1008(t1)
	flw	fa1, -1000(t1)
	flw	ft1, 0(t1)
	flw	ft3, 8(t1)
	flw	ft5, 16(t1)
	flw	ft7, 24(t1)
	flw	fa0, -992(t1)
	flw	fa7, -984(t1)
	flw	ft8, -976(t1)
	flw	ft9, -968(t1)
	flw	ft10, 32(t1)
	flw	ft11, 40(t1)
	flw	fs2, 48(t1)
	flw	fs3, 56(t1)
	flw	fs4, 8(a3)
	flw	fs9, 0(t5)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, fa7
	fmul.s	fa2, fa5, ft8
	fmul.s	fa4, fa5, ft9
	flw	fs10, 0(s3)
	flw	fs11, 0(s5)
	fmul.s	ft1, ft1, fs4
	fmul.s	ft3, fs4, ft3
	fmul.s	ft5, fs4, ft5
	fmul.s	ft7, fs4, ft7
	fmul.s	fs1, fs4, ft10
	fmul.s	fa1, fs4, ft11
	fmul.s	fa3, fs4, fs2
	fmul.s	fa5, fs4, fs3
	or	a1, t6, a2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fs8, 0(a7)
	flw	fs9, 0(s8)
	flw	fs10, 0(s11)
	flw	fs11, 0(ra)
	addi	a1, t6, 16
	or	a1, a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	fsw	ft0, -1024(t1)
	fsw	ft2, -1016(t1)
	fsw	ft4, -1008(t1)
	fsw	ft6, -1000(t1)
	fsw	ft1, 0(t1)
	fsw	ft3, 8(t1)
	fsw	ft5, 16(t1)
	fsw	ft7, 24(t1)
	fsw	fs0, -992(t1)
	fsw	fa0, -984(t1)
	fsw	fa2, -976(t1)
	fsw	fa4, -968(t1)
	fsw	fs1, 32(t1)
	fsw	fa1, 40(t1)
	fsw	fa3, 48(t1)
	fsw	fa5, 56(t1)
	addi	s10, s10, 16
	addi	t6, t6, 512
	addi	t1, t1, 64
	bltu	s10, a4, .LBB0_140
# %bb.141:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a1, 320(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a0, 380(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 388(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 224(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 384(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	addi	s2, s2, 16
	lw	t6, 372(sp)                     # 4-byte Folded Reload
	lui	a3, 1
	add	t6, t6, a3
	lw	ra, 368(sp)                     # 4-byte Folded Reload
	add	ra, ra, a3
	lw	a0, 392(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fa5, 0(a2)
	lw	s11, 364(sp)                    # 4-byte Folded Reload
	add	s11, s11, a3
	lw	t0, 360(sp)                     # 4-byte Folded Reload
	add	t0, t0, a3
	lw	a0, 408(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	sw	a0, 408(sp)                     # 4-byte Folded Spill
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a0, 412(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	sw	a0, 412(sp)                     # 4-byte Folded Spill
	lw	a0, 404(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	sw	a0, 404(sp)                     # 4-byte Folded Spill
	lw	a0, 312(sp)                     # 4-byte Folded Reload
	slt	a0, s2, a0
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	lw	s8, 324(sp)                     # 4-byte Folded Reload
	lw	s10, 228(sp)                    # 4-byte Folded Reload
	lw	s6, 188(sp)                     # 4-byte Folded Reload
	lw	s5, 176(sp)                     # 4-byte Folded Reload
	li	t1, 120
	lw	s0, 396(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_152
	j	.LBB0_4
.LBB0_142:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a0, tmask
	lw	a1, 396(sp)                     # 4-byte Folded Reload
	lw	t1, 108(sp)                     # 4-byte Folded Reload
	lw	t5, 208(sp)                     # 4-byte Folded Reload
	lw	t6, 204(sp)                     # 4-byte Folded Reload
	lw	s3, 172(sp)                     # 4-byte Folded Reload
	lui	s0, 817152
	li	s4, 126
	lui	s5, 2048
	li	s6, 125
	li	s8, -1
	lw	s10, 352(sp)                    # 4-byte Folded Reload
	lw	s11, 348(sp)                    # 4-byte Folded Reload
	lw	ra, 344(sp)                     # 4-byte Folded Reload
	j	.LBB0_144
.LBB0_143:                              # %join_stub516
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
	or	a6, a5, s7
	add	a7, a7, t2
	slti	a2, a7, 46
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
.LBB0_146:                              # %join_stub519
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
	or	a6, a5, s7
	sh	a3, 0(t0)
	add	a7, a7, t2
	slti	a3, a7, 46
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
.LBB0_148:                              # %join_stub518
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
	or	a6, a5, s7
	sh	a2, 0(t0)
	add	a7, a7, t2
	slti	a2, a7, 46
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
.LBB0_150:                              # %join_stub517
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
	or	a6, a5, s7
	sh	a3, 0(t0)
	add	a7, a7, t2
	slti	a3, a7, 46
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
	lw	t0, 12(sp)                      # 4-byte Folded Reload
	lw	a6, 8(sp)                       # 4-byte Folded Reload
	lw	t5, 4(sp)                       # 4-byte Folded Reload
	lw	t6, 16(sp)                      # 4-byte Folded Reload
	j	.LBB0_154
.LBB0_153:
	lw	s7, 160(sp)                     # 4-byte Folded Reload
	slli	s7, s7, 7
	mul	t2, a7, a5
.LBB0_154:                              # %.loopexit35
	csrr	a0, tmask
	j	.LBB0_156
.LBB0_155:                              # %join_stub514
                                        #   in Loop: Header=BB0_156 Depth=1
	vx_join	a1
	sltiu	a1, s0, 2032
	addi	s0, s0, 16
	addi	a6, a6, 64
	xori	a1, a1, 1
	vx_pred_n	a1, a0
	bnez	a1, .LBB0_158
.LBB0_156:                              # =>This Inner Loop Header: Depth=1
	srli	a3, s0, 7
	andi	a1, s0, 127
	or	a4, a3, t6
	or	a2, a1, s7
	slti	a1, a4, 23
	slti	a5, a2, 128
	and	a5, a1, a5
	vx_split_n	a1, a5
	beqz	a5, .LBB0_155
# %bb.157:                              #   in Loop: Header=BB0_156 Depth=1
	slli	a3, a3, 2
	add	a4, a4, t2
	add	a3, t5, a3
	slli	a4, a4, 9
	flw	fa5, 0(a6)
	flw	fa4, 0(a3)
	add	a4, t0, a4
	slli	a2, a2, 2
	add	a2, a4, a2
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a2)
	j	.LBB0_155
.LBB0_158:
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
