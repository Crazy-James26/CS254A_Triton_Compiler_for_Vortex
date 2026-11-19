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
	addi	sp, sp, -512
	sw	ra, 508(sp)                     # 4-byte Folded Spill
	sw	a0, 344(sp)
	lw	t6, 0(a0)
	lw	a4, 8(a0)
	lw	a6, 16(a0)
	lw	t3, 24(a0)
	sw	t6, 340(sp)
	sw	a4, 336(sp)
	sw	a6, 332(sp)
	sw	t3, 328(sp)
	#APP
	csrr	s3, 3286
	#NO_APP
	sw	s3, 324(sp)
	#APP
	csrr	t5, 3287
	#NO_APP
	sw	t5, 320(sp)
	#APP
	csrr	s6, 3288
	#NO_APP
	sw	s6, 316(sp)
	#APP
	csrr	s2, 3283
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	li	a3, 2047
	slli	a1, s2, 2
	sub	a7, a3, s2
	add	a3, a0, a1
	srli	a7, a7, 4
	add	t0, a1, a0
	slli	a7, a7, 6
	add	a7, a7, t0
	addi	a7, a7, 64
	csrr	t0, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	t1, a3, a7
	seqz	t1, t1
	vx_pred_n	t1, t0
	beqz	t1, .LBB0_1
# %bb.2:
	#APP
	csrr	t1, 3280
	#NO_APP
	#APP
	csrr	t2, 3282
	#NO_APP
	add	a7, a0, a1
	lui	a3, 2
	lui	a2, 1046528
	add	a5, a7, a3
	addi	a3, a3, 64
	add	t4, a0, a3
	add	a3, t4, a1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	sw	a5, 296(sp)                     # 4-byte Folded Spill
	sw	a2, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	sw	a3, 252(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	slli	s11, s3, 4
	addi	s0, s11, 16
	li	s1, 23
	mul	t0, t5, s1
	bgtz	s0, .LBB0_3
	j	.LBB0_142
.LBB0_3:
	sw	t4, 0(sp)                       # 4-byte Folded Spill
	sw	a7, 4(sp)                       # 4-byte Folded Spill
	sw	t3, 8(sp)                       # 4-byte Folded Spill
	sw	t6, 308(sp)                     # 4-byte Folded Spill
	li	t6, 0
	sw	s2, 256(sp)                     # 4-byte Folded Spill
	slti	s2, s0, 23
	lui	t3, 3
	sw	s3, 304(sp)                     # 4-byte Folded Spill
	srli	s3, s3, 28
	mulhu	s4, t5, s1
	add	a2, t0, s11
	sw	a2, 300(sp)                     # 4-byte Folded Spill
	slli	s5, s1, 8
	lw	a3, 256(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 6
	czero.nez	s1, s1, s2
	czero.eqz	s2, s0, s2
	sltu	s7, a2, t0
	add	s3, s4, s3
	mul	t5, t5, s5
	add	s0, a0, a3
	addi	s4, t3, 132
	addi	s5, t3, 136
	addi	s8, t3, 140
	addi	s9, t3, 144
	addi	s10, t3, 148
	sw	s11, 12(sp)                     # 4-byte Folded Spill
	addi	s11, t3, 152
	addi	ra, t3, 156
	addi	a7, t3, 160
	sw	s6, 312(sp)                     # 4-byte Folded Spill
	addi	s6, t3, 164
	addi	a2, t3, 168
	addi	t4, t3, 172
	addi	a5, t3, 176
	or	s1, s2, s1
	sw	s1, 248(sp)                     # 4-byte Folded Spill
	addi	s2, t3, 180
	add	s1, s3, s7
	addi	s3, t3, 184
	add	s4, s0, s4
	sw	s4, 88(sp)                      # 4-byte Folded Spill
	add	s5, s0, s5
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	lui	s5, 1046528
	add	s8, s0, s8
	sw	s8, 32(sp)                      # 4-byte Folded Spill
	add	s9, s0, s9
	sw	s9, 28(sp)                      # 4-byte Folded Spill
	add	s10, s0, s10
	sw	s10, 24(sp)                     # 4-byte Folded Spill
	add	s11, s0, s11
	sw	s11, 20(sp)                     # 4-byte Folded Spill
	add	ra, s0, ra
	sw	ra, 84(sp)                      # 4-byte Folded Spill
	add	a7, s0, a7
	sw	a7, 80(sp)                      # 4-byte Folded Spill
	add	s6, s0, s6
	sw	s6, 76(sp)                      # 4-byte Folded Spill
	add	a2, s0, a2
	sw	a2, 72(sp)                      # 4-byte Folded Spill
	add	t4, s0, t4
	sw	t4, 68(sp)                      # 4-byte Folded Spill
	add	a5, s0, a5
	sw	a5, 64(sp)                      # 4-byte Folded Spill
	add	s2, s0, s2
	sw	s2, 60(sp)                      # 4-byte Folded Spill
	add	s3, s0, s3
	sw	s3, 56(sp)                      # 4-byte Folded Spill
	addi	a2, t3, 188
	add	a2, s0, a2
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	addi	a2, t3, 1280
	add	a2, s0, a2
	sw	a2, 244(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1284
	add	a2, s0, a2
	sw	a2, 240(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1288
	add	a2, s0, a2
	sw	a2, 236(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1292
	add	a2, s0, a2
	sw	a2, 232(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1296
	add	a2, s0, a2
	sw	a2, 228(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1300
	add	a2, s0, a2
	sw	a2, 224(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1304
	add	a2, s0, a2
	sw	a2, 220(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1308
	add	a2, s0, a2
	sw	a2, 216(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1312
	add	a2, s0, a2
	sw	a2, 212(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1316
	add	a2, s0, a2
	sw	a2, 208(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1320
	add	a2, s0, a2
	sw	a2, 204(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1324
	add	a2, s0, a2
	sw	a2, 200(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1328
	add	a2, s0, a2
	sw	a2, 196(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1332
	add	a2, s0, a2
	sw	a2, 192(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1336
	add	a2, s0, a2
	sw	a2, 188(sp)                     # 4-byte Folded Spill
	addi	a2, t3, 1340
	add	a2, s0, a2
	sw	a2, 184(sp)                     # 4-byte Folded Spill
	lw	a2, 304(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 12
	lw	s7, 308(sp)                     # 4-byte Folded Reload
	add	s0, s7, a2
	add	s0, s0, t5
	add	a2, t5, a2
	lw	s8, 300(sp)                     # 4-byte Folded Reload
	sltiu	a5, s8, 31
	czero.nez	t4, a5, s1
	lw	a5, 256(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 4
	andi	t5, a5, 192
	addi	a5, t3, 128
	add	a5, a0, a5
	slli	a7, t5, 2
	add	a7, a5, a7
	sw	a7, 180(sp)                     # 4-byte Folded Spill
	add	a3, a5, a3
	sw	a3, 16(sp)                      # 4-byte Folded Spill
	lw	a3, 256(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 28
	srli	a3, a3, 30
	slli	a5, a3, 10
	add	a2, a2, a5
	lui	a5, 2
	addi	s11, a5, 128
	lw	a5, 256(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 1
	add	a7, a5, a0
	add	a5, a0, a1
	lui	s1, 4
	addi	s2, s1, -1792
	add	s2, a5, s2
	sw	s2, 292(sp)                     # 4-byte Folded Spill
	addi	s2, s1, -1216
	add	s2, a5, s2
	sw	s2, 176(sp)                     # 4-byte Folded Spill
	addi	s2, t3, 1152
	add	s10, a5, s2
	lw	a5, 256(sp)                     # 4-byte Folded Reload
	srli	s3, a5, 4
	slli	a5, s3, 2
	add	a5, a5, a0
	add	a5, a5, s2
	sw	a5, 168(sp)                     # 4-byte Folded Spill
	add	a5, a7, s2
	lw	s2, 256(sp)                     # 4-byte Folded Reload
	add	a7, a7, s11
	add	s11, a0, s11
	addi	t3, t3, 1216
	add	s4, a0, t3
	slli	t5, t5, 1
	slli	a3, a3, 11
	add	t5, a0, t5
	add	t3, a3, a0
	addi	a0, s1, -1728
	addi	a3, s1, -1712
	add	a0, t5, a0
	sw	a0, 160(sp)                     # 4-byte Folded Spill
	add	a3, t5, a3
	sw	a3, 156(sp)                     # 4-byte Folded Spill
	andi	s0, s0, 3
	seqz	a0, s0
	and	a0, t4, a0
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	lw	s6, 312(sp)                     # 4-byte Folded Reload
	slli	s6, s6, 7
	add	a2, s7, a2
	sw	a2, 48(sp)                      # 4-byte Folded Spill
	andi	s1, s7, 3
	addi	a0, s7, 520
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	fmv.w.x	fa6, zero
	andi	a0, s2, 12
	sw	a0, 144(sp)                     # 4-byte Folded Spill
	add	a0, s8, a0
	sw	a0, 140(sp)                     # 4-byte Folded Spill
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	add	s3, s3, a3
	sw	s3, 136(sp)                     # 4-byte Folded Spill
	li	a0, 255
	sub	a0, a0, s2
	lui	a2, 32769
	addi	a2, a2, -1
	sw	a2, 132(sp)                     # 4-byte Folded Spill
	lui	a2, 208896
	addi	a2, a2, 1
	sw	a2, 128(sp)                     # 4-byte Folded Spill
	lui	a2, 8
	addi	a2, a2, -512
	sw	a2, 272(sp)                     # 4-byte Folded Spill
	li	a2, 31
	slli	a2, a2, 10
	sw	a2, 268(sp)                     # 4-byte Folded Spill
	srli	a0, a0, 4
	sw	s4, 164(sp)                     # 4-byte Folded Spill
	add	ra, s4, a1
	addi	a1, a7, 96
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	slli	a1, a0, 5
	add	a1, a5, a1
	addi	a2, a5, 1216
	sw	a2, 116(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 6
	addi	a2, t3, 1024
	sw	a2, 112(sp)                     # 4-byte Folded Spill
	add	a0, s10, a0
	addi	a0, a0, 192
	sw	a0, 312(sp)                     # 4-byte Folded Spill
	addi	a0, a1, 1248
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	or	s8, s2, a3
	csrr	a0, tmask
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	addi	a0, s10, 128
	sw	a0, 288(sp)                     # 4-byte Folded Spill
	sw	s10, 172(sp)                    # 4-byte Folded Spill
	sw	s1, 148(sp)                     # 4-byte Folded Spill
	sw	ra, 124(sp)                     # 4-byte Folded Spill
	sw	s8, 104(sp)                     # 4-byte Folded Spill
	sw	a4, 96(sp)                      # 4-byte Folded Spill
	sw	a6, 92(sp)                      # 4-byte Folded Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_100 Depth 2
                                        #     Child Loop BB0_120 Depth 2
                                        #     Child Loop BB0_131 Depth 2
                                        #     Child Loop BB0_139 Depth 2
	csrr	a1, tmask
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	mv	a3, s2
	j	.LBB0_6
.LBB0_5:                                # %join_stub418
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a0
	sh	a5, 0(a2)
	sltiu	a0, a3, 1984
	addi	a3, a3, 64
	addi	a2, a2, 128
	xori	a0, a0, 1
	vx_pred_n	a0, a1
	bnez	a0, .LBB0_14
.LBB0_6:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a0, 0
	srli	a5, a3, 7
	or	a7, a5, t6
	add	a7, a7, t0
	slti	t3, a7, 46
	vx_split_n	a5, t3
	beqz	t3, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	slli	a7, a7, 8
	andi	a0, a3, 127
	add	a7, a4, a7
	slli	a0, a0, 1
	add	a0, a7, a0
	lh	a0, 0(a0)
.LBB0_8:                                # %join_stub421
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a5
	li	a5, 0
	sh	a0, -96(a2)
	addi	a7, a3, 16
	srli	a0, a7, 7
	or	t3, a0, t6
	add	t3, t3, t0
	slti	t4, t3, 46
	vx_split_n	a0, t4
	beqz	t4, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=2
	slli	t3, t3, 8
	andi	a5, a7, 127
	slli	a5, a5, 1
	add	a5, a4, a5
	add	a5, a5, t3
	lh	a5, 0(a5)
.LBB0_10:                               # %join_stub420
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a0
	li	a0, 0
	sh	a5, -64(a2)
	addi	a7, a3, 32
	srli	a5, a7, 7
	or	t3, a5, t6
	add	t3, t3, t0
	slti	t4, t3, 46
	vx_split_n	a5, t4
	beqz	t4, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=2
	slli	t3, t3, 8
	andi	a0, a7, 127
	slli	a0, a0, 1
	add	a0, a4, a0
	add	a0, a0, t3
	lh	a0, 0(a0)
.LBB0_12:                               # %join_stub419
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a5
	li	a5, 0
	sh	a0, -32(a2)
	addi	a7, a3, 48
	srli	a0, a7, 7
	or	t3, a0, t6
	add	t3, t3, t0
	slti	t4, t3, 46
	vx_split_n	a0, t4
	beqz	t4, .LBB0_5
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=2
	slli	t3, t3, 8
	andi	a5, a7, 127
	slli	a5, a5, 1
	add	a5, a4, a5
	add	a5, a5, t3
	lh	a5, 0(a5)
	j	.LBB0_5
.LBB0_14:                               #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	#APP
	csrr	s3, tid
	#NO_APP
	#APP
	csrr	a0, ng
	#NO_APP
	srli	t3, s3, 1
	lw	a2, 140(sp)                     # 4-byte Folded Reload
	add	a2, a2, t3
	andi	s9, s3, 1
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	sw	t3, 300(sp)                     # 4-byte Folded Spill
	beqz	a1, .LBB0_17
# %bb.15:                               #   in Loop: Header=BB0_4 Depth=1
	slli	a1, a2, 8
	sub	a2, s11, a0
	slli	a0, s9, 2
	or	a0, a1, a0
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	add	a3, a3, a0
	li	a5, -8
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
	lui	a0, 4096
	li	a7, 120
.LBB0_16:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -520(a3)
	flw	fs9, -512(a3)
	flw	fs10, -8(a3)
	flw	fs11, 0(a3)
	or	a1, a2, a0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	a5, a5, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a5, a7, .LBB0_16
	j	.LBB0_48
.LBB0_17:                               #   in Loop: Header=BB0_4 Depth=1
	li	a3, 0
	addi	a7, a2, 2
	sub	t5, s11, a0
	slli	a0, t3, 8
	slli	a1, s9, 2
	fmv.w.x	fa1, zero
	or	a0, a0, a1
	lw	s4, 48(sp)                      # 4-byte Folded Reload
	add	s4, s4, a0
	li	s7, -8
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
	j	.LBB0_20
.LBB0_18:                               # %join_stub376
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s0
	or	a0, t4, a0
	fmv.w.x	fs11, a0
.LBB0_19:                               # %join_stub377
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t3
	add	a0, t5, a3
	lui	a1, 4096
	or	a1, a0, a1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	s7, s7, 8
	addi	a3, a3, 16
	li	a0, 120
	bgeu	s7, a0, .LBB0_47
.LBB0_20:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t3, 0
	slti	a5, a2, 46
	vx_split_n	t4, a5
	add	a1, s4, a3
	beqz	a5, .LBB0_23
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s1, .LBB0_26
# %bb.22:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t3, 0(a1)
.LBB0_23:                               #   in Loop: Header=BB0_20 Depth=2
	li	a0, 0
	vx_split_n	s0, a5
	beqz	a5, .LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_20 Depth=2
	lh	a0, 2(a1)
	slli	a0, a0, 16
.LBB0_25:                               # %join_stub
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s0
	or	a0, a0, t3
	fmv.w.x	fs8, a0
	j	.LBB0_27
.LBB0_26:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs8, 0(a1)
.LBB0_27:                               # %join_stub380
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t4
	li	a0, 0
	vx_split_n	t3, a5
	beqz	a5, .LBB0_30
# %bb.28:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s1, .LBB0_33
# %bb.29:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	a0, 8(a1)
.LBB0_30:                               #   in Loop: Header=BB0_20 Depth=2
	li	t4, 0
	vx_split_n	s0, a5
	beqz	a5, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t4, 10(a1)
	slli	t4, t4, 16
.LBB0_32:                               # %join_stub374
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s0
	or	a0, t4, a0
	fmv.w.x	fs9, a0
	j	.LBB0_34
.LBB0_33:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs9, 8(a1)
.LBB0_34:                               # %join_stub379
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t3
	li	a0, 0
	slti	a5, a7, 46
	vx_split_n	t3, a5
	beqz	a5, .LBB0_37
# %bb.35:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s1, .LBB0_40
# %bb.36:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	a0, 512(a1)
.LBB0_37:                               #   in Loop: Header=BB0_20 Depth=2
	li	t4, 0
	vx_split_n	s0, a5
	beqz	a5, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t4, 514(a1)
	slli	t4, t4, 16
.LBB0_39:                               # %join_stub375
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s0
	or	a0, t4, a0
	fmv.w.x	fs10, a0
	j	.LBB0_41
.LBB0_40:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs10, 512(a1)
.LBB0_41:                               # %join_stub378
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t3
	li	a0, 0
	vx_split_n	t3, a5
	beqz	a5, .LBB0_44
# %bb.42:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s1, .LBB0_46
# %bb.43:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	a0, 520(a1)
.LBB0_44:                               #   in Loop: Header=BB0_20 Depth=2
	li	t4, 0
	vx_split_n	s0, a5
	beqz	a5, .LBB0_18
# %bb.45:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t4, 522(a1)
	slli	t4, t4, 16
	j	.LBB0_18
.LBB0_46:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs11, 520(a1)
	j	.LBB0_19
.LBB0_47:                               # %.loopexit.loopexit336
                                        #   in Loop: Header=BB0_4 Depth=1
	lw	t3, 300(sp)                     # 4-byte Folded Reload
.LBB0_48:                               # %.loopexit
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a0, t3, 6
	slli	s9, s9, 2
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	sw	s9, 284(sp)                     # 4-byte Folded Spill
	add	a0, a0, s9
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
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	slt	a1, s8, t6
	vx_split	a0, a1
	fmv.w.x	fa5, s5
.Lpcrel_hi0:
	auipc	s9, %pcrel_hi(.LCPI0_0)
	bnez	a1, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa4
.LBB0_50:                               # %join_stub417
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	s3, s3, 1
	slli	t3, t3, 4
	sw	t3, 280(sp)                     # 4-byte Folded Spill
	andi	a1, s3, 2
	sw	a1, 276(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a1, t6, s8
	vx_split_n	a0, a1
	fmv.w.x	fa3, s5
	beqz	a1, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa3, fa4, fa3
.LBB0_52:                               # %join_stub416
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	addi	a0, t6, 2
	slt	a1, s8, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa4, fa4, fa2
.LBB0_54:                               # %join_stub415
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, t6, 3
	slt	a1, s8, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s5
	bnez	a1, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa2
.LBB0_56:                               # %join_stub414
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, t6, 4
	slt	a1, s8, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s5
	bnez	a1, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa4, fa4, fa2
.LBB0_58:                               # %join_stub413
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, t6, 5
	slt	a1, s8, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s5
	bnez	a1, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa3, fa3, fa2
.LBB0_60:                               # %join_stub412
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa4, fa5, fa4
	vx_join	a0
	addi	a0, t6, 6
	slt	a1, s8, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s5
	bnez	a1, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa2
.LBB0_62:                               # %join_stub411
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa4, fa3
	vx_join	a0
	addi	a0, t6, 7
	slt	a1, s8, a0
	sltiu	a0, a0, 23
	not	a1, a1
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.w.x	fa4, s5
	beqz	a1, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa4, fa4, fa2
.LBB0_64:                               # %join_stub410
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, t6, 8
	slt	a1, s8, a0
	sltiu	a0, a0, 23
	not	a1, a1
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.w.x	fa5, s5
	beqz	a1, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa2
.LBB0_66:                               # %join_stub409
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, t6, 9
	slt	a1, s8, a0
	sltiu	a0, a0, 23
	not	a1, a1
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.w.x	fa4, s5
	beqz	a1, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa4, fa4, fa2
.LBB0_68:                               # %join_stub408
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, t6, 10
	slt	a1, s8, a0
	sltiu	a0, a0, 23
	not	a1, a1
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.w.x	fa5, s5
	beqz	a1, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa2
.LBB0_70:                               # %join_stub407
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, t6, 11
	slt	a1, s8, a0
	sltiu	a0, a0, 23
	not	a1, a1
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.w.x	fa4, s5
	beqz	a1, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa4, fa4, fa2
.LBB0_72:                               # %join_stub406
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, t6, 12
	slt	a1, s8, a0
	sltiu	a0, a0, 23
	not	a1, a1
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.w.x	fa5, s5
	beqz	a1, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa2
.LBB0_74:                               # %join_stub405
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, t6, 13
	slt	a1, s8, a0
	sltiu	a0, a0, 23
	not	a1, a1
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.w.x	fa4, s5
	beqz	a1, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa4, fa4, fa2
.LBB0_76:                               # %join_stub404
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, t6, 14
	slt	a1, s8, a0
	sltiu	a0, a0, 23
	not	a1, a1
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.w.x	fa5, s5
	beqz	a1, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa5, fa5, fa2
.LBB0_78:                               # %join_stub403
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa4, fa3, fa4
	vx_join	a0
	addi	a0, t6, 15
	slt	a1, s8, a0
	sltiu	a0, a0, 23
	not	a1, a1
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.w.x	fa3, s5
	beqz	a1, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa3, fa3, fa2
.LBB0_80:                               # %join_stub402
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa4, fa5
	vx_join	a0
	fmax.s	fa4, fa5, fa3
	lui	a0, 797408
	fmv.w.x	fa5, a0
	fmv.w.x	fa2, zero
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 308(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 304(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a3, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	t5, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	s7, %pcrel_hi(.LCPI0_5)
	fsw	fa4, 0(s10)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 296(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	flw	fa3, 0(s10)
.Lpcrel_hi6:
	auipc	s8, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	s4, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	a2, %pcrel_hi(.LCPI0_8)
	fmax.s	fa4, fa4, fa3
	fsw	fa4, 0(s10)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fa4, 0(a0)
	flw	fa3, 0(s10)
.Lpcrel_hi9:
	auipc	a1, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	s10, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	a7, %pcrel_hi(.LCPI0_11)
	fsub.s	fa3, fa4, fa3
	fle.s	a0, fa5, fa3
	fle.s	a5, fa3, fa2
	and	a0, a0, a5
	vx_split_n	a5, a0
	lui	a4, 260096
	fmv.w.x	fa4, a4
	beqz	a0, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a0, 782336
	fmv.w.x	fa2, a0
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s7)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s8)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(s4)
	fcvt.w.s	a0, fa2, rtz
	fcvt.s.w	fa2, a0
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(a2)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s10)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(a7)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	t3, 258048
	fmv.w.x	fa1, t3
	slli	a0, a0, 23
	add	a0, a0, a4
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a0
	fmul.s	fa3, fa3, fa2
	j	.LBB0_97
.LBB0_82:                               #   in Loop: Header=BB0_4 Depth=1
	feq.s	a0, fa3, fa3
	xori	a0, a0, 1
	vx_split	t3, a0
	bnez	a0, .LBB0_96
# %bb.83:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 308(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a0)
	lui	a0, 522240
	fmv.w.x	fa1, a0
	flt.s	a0, fa0, fa3
	vx_split	s0, a0
	bnez	a0, .LBB0_95
# %bb.84:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 304(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a0)
	flt.s	a0, fa3, fa1
	vx_split	s1, a0
	bnez	a0, .LBB0_94
# %bb.85:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a3)
	lui	a0, 258048
	fmv.w.x	fa2, a0
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	a0, fa0, fa1
	xor	a0, a0, zero
	snez	t4, a0
	vx_split	a0, t4
	fmv.s	fa0, fa2
	bnez	t4, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_4 Depth=1
	lui	t4, 782336
	fmv.w.x	fa0, t4
.LBB0_87:                               #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s7)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s8)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(s4)
	fcvt.w.s	s2, fa1, rtz
	fcvt.s.w	fa1, s2
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(a2)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(a1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s10)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(a7)
	vx_join	a0
	slti	a0, s2, 128
	xori	a0, a0, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	t4, a0
	beqz	a0, .LBB0_89
# %bb.88:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a0, 520192
	fmv.w.x	fa2, a0
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	lw	s2, 256(sp)                     # 4-byte Folded Reload
	j	.LBB0_93
.LBB0_89:                               #   in Loop: Header=BB0_4 Depth=1
	slti	s3, s2, -126
	slli	s2, s2, 23
	vx_split_n	a0, s3
	beqz	s3, .LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a4, 309248
	add	s2, s2, a4
	fmv.w.x	fa2, s2
	fmul.s	fa3, fa3, fa2
	lui	a4, 210944
	fmv.w.x	fa2, a4
	fmul.s	fa2, fa3, fa2
	j	.LBB0_92
.LBB0_91:                               #   in Loop: Header=BB0_4 Depth=1
	add	s2, s2, a4
	fmv.w.x	fa2, s2
	fmul.s	fa2, fa3, fa2
.LBB0_92:                               # %join_stub381
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	lw	s2, 256(sp)                     # 4-byte Folded Reload
.LBB0_93:                               # %join_stub382
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t4
.LBB0_94:                               # %join_stub383
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s1
	fmv.s	fa1, fa2
.LBB0_95:                               # %join_stub384
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s0
	fmv.s	fa3, fa1
.LBB0_96:                               # %join_stub385
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t3
.LBB0_97:                               # %join_stub401
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	a4, 260096
	vx_join	a5
	fsw	fa3, 0(ra)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	or	a5, t6, s2
	csrr	ra, tmask
	lw	s2, 136(sp)                     # 4-byte Folded Reload
	lw	s1, 168(sp)                     # 4-byte Folded Reload
	lw	t3, 288(sp)                     # 4-byte Folded Reload
	j	.LBB0_100
.LBB0_98:                               #   in Loop: Header=BB0_100 Depth=2
	lui	a0, 782336
	fmv.w.x	fa2, a0
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s7)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s8)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(s4)
	fcvt.w.s	a0, fa2, rtz
	fcvt.s.w	fa2, a0
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(a2)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s10)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(a7)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	t4, 258048
	fmv.w.x	fa1, t4
	slli	a0, a0, 23
	add	a0, a0, a4
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a0
	fmul.s	fa3, fa3, fa2
.LBB0_99:                               # %join_stub399
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	s3
	fsw	fa3, 0(t3)
	addi	t3, t3, 64
	addi	s1, s1, 4
	addi	s2, s2, 1
	lw	a0, 312(sp)                     # 4-byte Folded Reload
	xor	a0, t3, a0
	seqz	a0, a0
	vx_pred_n	a0, ra
	bnez	a0, .LBB0_118
.LBB0_100:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	a0, a5, 23
	slt	t4, s2, a5
	xori	t4, t4, 1
	and	t4, a0, t4
	vx_split_n	a0, t4
	fmv.w.x	fa3, s5
	beqz	t4, .LBB0_102
# %bb.101:                              #   in Loop: Header=BB0_100 Depth=2
	flw	fa3, -1152(t3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s9)
	fmul.s	fa3, fa3, fa2
.LBB0_102:                              # %join_stub400
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	a0
	flw	fa2, 0(s1)
	fsub.s	fa3, fa3, fa2
	fmv.w.x	fa2, zero
	fle.s	a0, fa5, fa3
	fle.s	t4, fa3, fa2
	and	a0, a0, t4
	vx_split	s3, a0
	bnez	a0, .LBB0_98
# %bb.103:                              #   in Loop: Header=BB0_100 Depth=2
	feq.s	a0, fa3, fa3
	xori	a0, a0, 1
	vx_split	s5, a0
	bnez	a0, .LBB0_117
# %bb.104:                              #   in Loop: Header=BB0_100 Depth=2
	lw	a0, 308(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a0)
	flt.s	a0, fa1, fa3
	vx_split	s0, a0
	lui	t4, 522240
	fmv.w.x	fa1, t4
	bnez	a0, .LBB0_116
# %bb.105:                              #   in Loop: Header=BB0_100 Depth=2
	lw	a0, 304(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a0)
	flt.s	a0, fa3, fa1
	vx_split	t4, a0
	bnez	a0, .LBB0_115
# %bb.106:                              #   in Loop: Header=BB0_100 Depth=2
	sw	t4, 264(sp)                     # 4-byte Folded Spill
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a3)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a0, fa0, fa1
	lui	t4, 258048
	fmv.w.x	fa2, t4
	xor	a0, a0, zero
	snez	a0, a0
	vx_split	a6, a0
	fmv.s	fa0, fa2
	bnez	a0, .LBB0_108
# %bb.107:                              #   in Loop: Header=BB0_100 Depth=2
	lui	a0, 782336
	fmv.w.x	fa0, a0
.LBB0_108:                              #   in Loop: Header=BB0_100 Depth=2
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s7)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s8)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(s4)
	fcvt.w.s	a0, fa1, rtz
	fcvt.s.w	fa1, a0
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(a2)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(a1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s10)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(a7)
	vx_join	a6
	slti	t4, a0, 128
	xori	t4, t4, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	a6, t4
	sw	a6, 260(sp)                     # 4-byte Folded Spill
	beqz	t4, .LBB0_110
# %bb.109:                              #   in Loop: Header=BB0_100 Depth=2
	lui	a0, 520192
	fmv.w.x	fa2, a0
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	lw	t4, 264(sp)                     # 4-byte Folded Reload
	lw	a6, 92(sp)                      # 4-byte Folded Reload
	j	.LBB0_114
.LBB0_110:                              #   in Loop: Header=BB0_100 Depth=2
	slti	t4, a0, -126
	slli	a0, a0, 23
	vx_split_n	a6, t4
	sw	a6, 40(sp)                      # 4-byte Folded Spill
	beqz	t4, .LBB0_112
# %bb.111:                              #   in Loop: Header=BB0_100 Depth=2
	lui	t4, 309248
	add	a0, a0, t4
	fmv.w.x	fa2, a0
	fmul.s	fa3, fa3, fa2
	lui	a0, 210944
	fmv.w.x	fa2, a0
	fmul.s	fa2, fa3, fa2
	lw	t4, 264(sp)                     # 4-byte Folded Reload
	lw	a6, 92(sp)                      # 4-byte Folded Reload
	j	.LBB0_113
.LBB0_112:                              #   in Loop: Header=BB0_100 Depth=2
	add	a0, a0, a4
	fmv.w.x	fa2, a0
	fmul.s	fa2, fa3, fa2
	lw	t4, 264(sp)                     # 4-byte Folded Reload
	lw	a6, 92(sp)                      # 4-byte Folded Reload
.LBB0_113:                              # %join_stub386
                                        #   in Loop: Header=BB0_100 Depth=2
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	vx_join	a0
.LBB0_114:                              # %join_stub387
                                        #   in Loop: Header=BB0_100 Depth=2
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	vx_join	a0
.LBB0_115:                              # %join_stub388
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	t4
	fmv.s	fa1, fa2
.LBB0_116:                              # %join_stub389
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	s0
	fmv.s	fa3, fa1
.LBB0_117:                              # %join_stub390
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	s5
	lui	s5, 1046528
	j	.LBB0_99
.LBB0_118:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 208(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 292(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	csrr	a1, tmask
	lw	s2, 256(sp)                     # 4-byte Folded Reload
	mv	a2, s2
	lw	s1, 132(sp)                     # 4-byte Folded Reload
	lw	s3, 128(sp)                     # 4-byte Folded Reload
	lw	s4, 108(sp)                     # 4-byte Folded Reload
	lw	a4, 96(sp)                      # 4-byte Folded Reload
	lui	s7, 817152
	li	s8, 126
	lui	s9, 2048
	li	s10, 125
	li	ra, -1
	j	.LBB0_120
.LBB0_119:                              # %join_stub395
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a5
	slli	a7, a7, 5
	slli	a0, a0, 1
	add	a7, s11, a7
	add	a0, a7, a0
	sltiu	a5, a2, 1984
	addi	a2, a2, 64
	xori	a5, a5, 1
	sh	a3, 0(a0)
	vx_pred_n	a5, a1
	bnez	a5, .LBB0_128
.LBB0_120:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a5, 0
	srli	a0, a2, 7
	andi	a7, a2, 127
	or	t4, a0, t6
	or	t3, a7, s6
	add	t4, t4, t0
	slti	a3, t4, 46
	slti	t5, t3, 128
	and	t5, t5, a3
	vx_split_n	a3, t5
	beqz	t5, .LBB0_122
# %bb.121:                              #   in Loop: Header=BB0_120 Depth=2
	slli	t4, t4, 8
	add	t4, a6, t4
	slli	t3, t3, 1
	add	t3, t4, t3
	lh	a5, 0(t3)
.LBB0_122:                              # %join_stub398
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a3
	li	a3, 0
	slli	a7, a7, 5
	slli	t3, a0, 1
	addi	t4, a2, 16
	add	t5, s11, a7
	srli	a0, t4, 7
	andi	a7, t4, 127
	add	t5, t5, t3
	or	t4, a0, t6
	or	t3, a7, s6
	sh	a5, 0(t5)
	add	t4, t4, t0
	slti	a5, t4, 46
	slti	t5, t3, 128
	and	t5, t5, a5
	vx_split_n	a5, t5
	beqz	t5, .LBB0_124
# %bb.123:                              #   in Loop: Header=BB0_120 Depth=2
	slli	t4, t4, 8
	slli	t3, t3, 1
	add	t3, a6, t3
	add	t3, t3, t4
	lh	a3, 0(t3)
.LBB0_124:                              # %join_stub397
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a5
	li	a5, 0
	slli	a7, a7, 5
	slli	t3, a0, 1
	addi	t4, a2, 32
	add	t5, s11, a7
	srli	a0, t4, 7
	andi	a7, t4, 127
	add	t5, t5, t3
	or	t4, a0, t6
	or	t3, a7, s6
	sh	a3, 0(t5)
	add	t4, t4, t0
	slti	a3, t4, 46
	slti	t5, t3, 128
	and	t5, t5, a3
	vx_split_n	a3, t5
	beqz	t5, .LBB0_126
# %bb.125:                              #   in Loop: Header=BB0_120 Depth=2
	slli	t4, t4, 8
	slli	t3, t3, 1
	add	t3, a6, t3
	add	t3, t3, t4
	lh	a5, 0(t3)
.LBB0_126:                              # %join_stub396
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a3
	li	a3, 0
	slli	a7, a7, 5
	slli	t3, a0, 1
	addi	t4, a2, 48
	add	t5, s11, a7
	srli	a0, t4, 7
	andi	a7, t4, 127
	add	t5, t5, t3
	or	t4, a0, t6
	or	t3, a7, s6
	sh	a5, 0(t5)
	add	t4, t4, t0
	slti	a5, t4, 46
	slti	t5, t3, 128
	and	t5, t5, a5
	vx_split_n	a5, t5
	beqz	t5, .LBB0_119
# %bb.127:                              #   in Loop: Header=BB0_120 Depth=2
	slli	t4, t4, 8
	slli	t3, t3, 1
	add	t3, a6, t3
	add	t3, t3, t4
	lh	a3, 0(t3)
	j	.LBB0_119
.LBB0_128:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	csrr	a1, tmask
	lw	a2, 288(sp)                     # 4-byte Folded Reload
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	j	.LBB0_131
.LBB0_129:                              #   in Loop: Header=BB0_131 Depth=2
	slli	a0, t4, 18
	srli	a0, a0, 31
	add	t4, t4, s1
	add	a0, t4, a0
	srli	a0, a0, 13
	or	a5, a0, a5
.LBB0_130:                              # %join_stub394
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	a7
	sh	a5, 0(a3)
	addi	a3, a3, 32
	addi	a2, a2, 64
	xor	a0, a3, s4
	seqz	a0, a0
	vx_pred_n	a0, a1
	bnez	a0, .LBB0_138
.LBB0_131:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a0, 0(a2)
	slli	a5, a0, 1
	srli	a0, a0, 31
	srli	t4, a5, 1
	slli	a5, a0, 15
	add	a0, t4, s7
	srli	a0, a0, 24
	sltiu	a0, a0, 15
	vx_split	a7, a0
	bnez	a0, .LBB0_129
# %bb.132:                              #   in Loop: Header=BB0_131 Depth=2
	sltu	a0, t4, s3
	vx_split	t3, a0
	bnez	a0, .LBB0_137
# %bb.133:                              #   in Loop: Header=BB0_131 Depth=2
	srli	t5, t4, 23
	sltiu	s0, t5, 113
	vx_split_n	a0, s0
	beqz	s0, .LBB0_135
# %bb.134:                              #   in Loop: Header=BB0_131 Depth=2
	sub	s0, s8, t5
	slli	t4, t4, 9
	sub	t5, s10, t5
	srli	t4, t4, 9
	sll	t5, ra, t5
	or	t4, t4, s9
	not	t5, t5
	add	t5, t4, t5
	srl	t4, t4, s0
	andi	t4, t4, 1
	add	t4, t5, t4
	srl	t4, t4, s0
	or	a5, t4, a5
	j	.LBB0_136
.LBB0_135:                              #   in Loop: Header=BB0_131 Depth=2
	lui	t5, 522240
	sltu	t5, t5, t4
	slli	t4, t4, 10
	srli	t4, t4, 23
	lw	s0, 272(sp)                     # 4-byte Folded Reload
	or	t4, t4, s0
	czero.eqz	t4, t4, t5
	lw	s0, 268(sp)                     # 4-byte Folded Reload
	czero.nez	t5, s0, t5
	or	a5, t5, a5
	or	a5, t4, a5
.LBB0_136:                              # %join_stub391
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	a0
.LBB0_137:                              # %join_stub392
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	t3
	j	.LBB0_130
.LBB0_138:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 144(sp)                     # 4-byte Folded Reload
	lw	a3, 300(sp)                     # 4-byte Folded Reload
	add	a0, a3, a0
	lw	a7, 280(sp)                     # 4-byte Folded Reload
	lw	a5, 276(sp)                     # 4-byte Folded Reload
	or	a1, a7, a5
	add	a2, a7, a5
	slli	a3, a3, 9
	slli	a5, a5, 1
	slli	a7, a7, 1
	slli	a1, a1, 1
	slli	t3, a2, 1
	#APP
	csrr	t4, ng
	#NO_APP
	lw	s7, 160(sp)                     # 4-byte Folded Reload
	add	a2, s7, a5
	slli	a0, a0, 2
	lw	s0, 156(sp)                     # 4-byte Folded Reload
	add	a5, s0, a5
	lw	t5, 284(sp)                     # 4-byte Folded Reload
	or	t5, a3, t5
	add	a2, a2, a7
	lw	a3, 164(sp)                     # 4-byte Folded Reload
	add	a3, a3, a0
	addi	a1, a1, 8
	addi	s9, t3, 64
	addi	s10, t3, 72
	add	a7, a5, a7
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	add	t5, a0, t5
	add	s3, s7, a1
	add	s4, s7, s9
	add	s7, s7, s10
	add	s8, s0, a1
	add	s9, s0, s9
	add	s10, s0, s10
	sub	a5, s11, t4
	li	ra, -16
	lui	t3, 512
	li	t4, 112
.LBB0_139:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(a3)
	flw	fa4, -1024(t5)
	flw	fa3, -1016(t5)
	flw	fa2, -1008(t5)
	flw	fa1, -1000(t5)
	flw	ft1, 0(t5)
	flw	ft3, 8(t5)
	flw	ft5, 16(t5)
	flw	ft7, 24(t5)
	flw	fa0, -992(t5)
	flw	fa7, -984(t5)
	flw	ft8, -976(t5)
	flw	ft9, -968(t5)
	flw	ft10, 32(t5)
	flw	ft11, 40(t5)
	flw	fs2, 48(t5)
	flw	fs3, 56(t5)
	flw	fs4, 8(a3)
	flw	fs9, 0(s3)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, fa7
	fmul.s	fa2, fa5, ft8
	fmul.s	fa4, fa5, ft9
	flw	fs10, 0(s4)
	flw	fs11, 0(s7)
	fmul.s	ft1, ft1, fs4
	fmul.s	ft3, fs4, ft3
	fmul.s	ft5, fs4, ft5
	fmul.s	ft7, fs4, ft7
	fmul.s	fs1, fs4, ft10
	fmul.s	fa1, fs4, ft11
	fmul.s	fa3, fs4, fs2
	fmul.s	fa5, fs4, fs3
	or	a1, a5, t3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fs8, 0(a7)
	flw	fs9, 0(s8)
	flw	fs10, 0(s9)
	flw	fs11, 0(s10)
	addi	a0, a5, 16
	or	a1, a0, t3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	fsw	ft0, -1024(t5)
	fsw	ft2, -1016(t5)
	fsw	ft4, -1008(t5)
	fsw	ft6, -1000(t5)
	fsw	ft1, 0(t5)
	fsw	ft3, 8(t5)
	fsw	ft5, 16(t5)
	fsw	ft7, 24(t5)
	fsw	fs0, -992(t5)
	fsw	fa0, -984(t5)
	fsw	fa2, -976(t5)
	fsw	fa4, -968(t5)
	fsw	fs1, 32(t5)
	fsw	fa1, 40(t5)
	fsw	fa3, 48(t5)
	fsw	fa5, 56(t5)
	addi	ra, ra, 16
	addi	a5, a5, 512
	addi	t5, t5, 64
	bltu	ra, t4, .LBB0_139
# %bb.140:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a1, 252(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	ra, 124(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(ra)
	lw	a0, 292(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 176(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	s10, 172(sp)                    # 4-byte Folded Reload
	flw	fa5, 0(s10)
	lw	a0, 296(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	t6, t6, 16
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	slt	a0, t6, a0
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	lw	s1, 148(sp)                     # 4-byte Folded Reload
	lw	s8, 104(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_141
	j	.LBB0_4
.LBB0_141:                              # %.loopexit30.loopexit
	lw	t3, 8(sp)                       # 4-byte Folded Reload
	lw	a7, 4(sp)                       # 4-byte Folded Reload
	lw	t4, 0(sp)                       # 4-byte Folded Reload
	lw	s11, 12(sp)                     # 4-byte Folded Reload
	j	.LBB0_143
.LBB0_142:
	slli	s6, s6, 7
.LBB0_143:                              # %.loopexit30
	csrr	a0, tmask
	j	.LBB0_145
.LBB0_144:                              # %join_stub393
                                        #   in Loop: Header=BB0_145 Depth=1
	vx_join	a1
	sltiu	a1, s2, 2032
	addi	s2, s2, 16
	addi	a7, a7, 64
	xori	a1, a1, 1
	vx_pred_n	a1, a0
	bnez	a1, .LBB0_147
.LBB0_145:                              # =>This Inner Loop Header: Depth=1
	srli	a3, s2, 7
	andi	a1, s2, 127
	or	a4, a3, s11
	or	a2, a1, s6
	slti	a1, a4, 23
	slti	a5, a2, 128
	and	a5, a1, a5
	vx_split_n	a1, a5
	beqz	a5, .LBB0_144
# %bb.146:                              #   in Loop: Header=BB0_145 Depth=1
	slli	a3, a3, 2
	add	a4, a4, t0
	add	a3, t4, a3
	slli	a4, a4, 9
	flw	fa5, 0(a7)
	flw	fa4, 0(a3)
	add	a4, t3, a4
	slli	a2, a2, 2
	add	a2, a4, a2
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a2)
	j	.LBB0_144
.LBB0_147:
	lw	ra, 508(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 512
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
