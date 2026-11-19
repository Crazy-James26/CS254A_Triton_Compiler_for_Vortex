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
	addi	sp, sp, -608
	sw	ra, 604(sp)                     # 4-byte Folded Spill
	sw	a0, 440(sp)
	lw	a1, 0(a0)
	lw	t4, 8(a0)
	lw	t6, 16(a0)
	lw	t1, 24(a0)
	sw	a1, 436(sp)
	sw	t4, 432(sp)
	sw	t6, 428(sp)
	sw	t1, 424(sp)
	#APP
	csrr	a4, 3286
	#NO_APP
	sw	a4, 420(sp)
	#APP
	csrr	a7, 3287
	#NO_APP
	sw	a7, 416(sp)
	#APP
	csrr	a2, 3288
	#NO_APP
	sw	a2, 412(sp)
	#APP
	csrr	a5, 3283
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	li	a3, 2047
	slli	s0, a5, 2
	mv	s2, a5
	sub	a5, a3, a5
	add	a3, a0, s0
	srli	a5, a5, 4
	add	a6, s0, a0
	slli	a5, a5, 6
	add	a5, a5, a6
	addi	a5, a5, 64
	csrr	a6, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	t0, a3, a5
	seqz	t0, t0
	vx_pred_n	t0, a6
	beqz	t0, .LBB0_1
# %bb.2:
	#APP
	csrr	s5, 3280
	#NO_APP
	#APP
	csrr	s10, 3282
	#NO_APP
	add	a6, a0, s0
	lui	a3, 2
	lui	a5, 1046528
	add	t0, a6, a3
	addi	a3, a3, 64
	add	t5, a0, a3
	add	a3, t5, s0
	#APP
	.insn r 11, 4, 0, zero, s5, s10
	#NO_APP
	sw	t0, 292(sp)                     # 4-byte Folded Spill
	sw	a5, 0(t0)
	#APP
	.insn r 11, 4, 0, zero, s5, s10
	#NO_APP
	sw	a3, 256(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, s5, s10
	#NO_APP
	slli	s9, a4, 4
	addi	t2, s9, 16
	li	t3, 23
	mul	t0, a7, t3
	bgtz	t2, .LBB0_3
	j	.LBB0_147
.LBB0_3:
	sw	t6, 248(sp)                     # 4-byte Folded Spill
	sw	t5, 8(sp)                       # 4-byte Folded Spill
	sw	t4, 252(sp)                     # 4-byte Folded Spill
	sw	a6, 12(sp)                      # 4-byte Folded Spill
	sw	t1, 16(sp)                      # 4-byte Folded Spill
	sw	s0, 408(sp)                     # 4-byte Folded Spill
	li	s0, 0
	slti	t4, t2, 23
	lui	a3, 3
	srli	t5, a4, 28
	mulhu	t6, a7, t3
	add	a5, t0, s9
	slli	s1, t3, 8
	mv	a6, s2
	slli	t1, s2, 6
	czero.nez	t3, t3, t4
	czero.eqz	t4, t2, t4
	sltu	s2, a5, t0
	add	t5, t6, t5
	mul	a7, a7, s1
	add	t2, a0, t1
	addi	t6, a3, 132
	addi	s1, a3, 136
	addi	s3, a3, 140
	addi	s4, a3, 144
	sw	s5, 396(sp)                     # 4-byte Folded Spill
	addi	s5, a3, 148
	sw	a6, 296(sp)                     # 4-byte Folded Spill
	addi	s6, a3, 152
	addi	s7, a3, 156
	addi	s8, a3, 160
	sw	s9, 20(sp)                      # 4-byte Folded Spill
	addi	s9, a3, 164
	sw	s10, 400(sp)                    # 4-byte Folded Spill
	addi	s10, a3, 168
	addi	s11, a3, 172
	addi	ra, a3, 176
	addi	a6, a3, 180
	or	t3, t4, t3
	sw	t3, 240(sp)                     # 4-byte Folded Spill
	addi	t3, a3, 184
	add	t5, t5, s2
	addi	t4, a3, 188
	add	t6, t2, t6
	sw	t6, 92(sp)                      # 4-byte Folded Spill
	add	s1, t2, s1
	sw	s1, 44(sp)                      # 4-byte Folded Spill
	add	s3, t2, s3
	sw	s3, 40(sp)                      # 4-byte Folded Spill
	add	s4, t2, s4
	sw	s4, 36(sp)                      # 4-byte Folded Spill
	add	s5, t2, s5
	sw	s5, 32(sp)                      # 4-byte Folded Spill
	lw	s5, 396(sp)                     # 4-byte Folded Reload
	add	s6, t2, s6
	sw	s6, 28(sp)                      # 4-byte Folded Spill
	lw	s1, 296(sp)                     # 4-byte Folded Reload
	add	s7, t2, s7
	sw	s7, 88(sp)                      # 4-byte Folded Spill
	add	s8, t2, s8
	sw	s8, 84(sp)                      # 4-byte Folded Spill
	add	s9, t2, s9
	sw	s9, 80(sp)                      # 4-byte Folded Spill
	add	s10, t2, s10
	sw	s10, 76(sp)                     # 4-byte Folded Spill
	lw	s10, 400(sp)                    # 4-byte Folded Reload
	add	s11, t2, s11
	sw	s11, 72(sp)                     # 4-byte Folded Spill
	add	ra, t2, ra
	sw	ra, 68(sp)                      # 4-byte Folded Spill
	add	a6, t2, a6
	sw	a6, 64(sp)                      # 4-byte Folded Spill
	add	t3, t2, t3
	sw	t3, 60(sp)                      # 4-byte Folded Spill
	add	t4, t2, t4
	sw	t4, 56(sp)                      # 4-byte Folded Spill
	addi	a6, a3, 1280
	add	a6, t2, a6
	sw	a6, 236(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1284
	add	a6, t2, a6
	sw	a6, 232(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1288
	add	a6, t2, a6
	sw	a6, 228(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1292
	add	a6, t2, a6
	sw	a6, 224(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1296
	add	a6, t2, a6
	sw	a6, 220(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1300
	add	a6, t2, a6
	sw	a6, 216(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1304
	add	a6, t2, a6
	sw	a6, 212(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1308
	add	a6, t2, a6
	sw	a6, 208(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1312
	add	a6, t2, a6
	sw	a6, 204(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1316
	add	a6, t2, a6
	sw	a6, 200(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1320
	add	a6, t2, a6
	sw	a6, 196(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1324
	add	a6, t2, a6
	sw	a6, 192(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1328
	add	a6, t2, a6
	sw	a6, 188(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1332
	add	a6, t2, a6
	sw	a6, 184(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1336
	add	a6, t2, a6
	sw	a6, 180(sp)                     # 4-byte Folded Spill
	addi	a6, a3, 1340
	add	a6, t2, a6
	sw	a6, 176(sp)                     # 4-byte Folded Spill
	sltiu	a6, a5, 31
	czero.nez	a6, a6, t5
	slli	t2, s1, 4
	andi	t2, t2, 192
	addi	t3, a3, 128
	add	t3, a0, t3
	slli	t4, t2, 2
	add	t4, t3, t4
	sw	t4, 172(sp)                     # 4-byte Folded Spill
	add	t1, t3, t1
	sw	t1, 24(sp)                      # 4-byte Folded Spill
	slli	a4, a4, 12
	andi	t4, s1, 12
	slli	t1, t4, 8
	add	t1, a4, t1
	add	a4, a1, a4
	add	a4, a4, a7
	add	a7, a7, t1
	slli	t2, t2, 1
	add	t2, a0, t2
	lui	t1, 4
	addi	t3, t1, -1728
	add	t3, t2, t3
	sw	t3, 164(sp)                     # 4-byte Folded Spill
	addi	t3, t1, -1712
	add	t2, t2, t3
	sw	t2, 160(sp)                     # 4-byte Folded Spill
	andi	a4, a4, 3
	seqz	a4, a4
	and	a4, a6, a4
	sw	a4, 156(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 7
	sw	a2, 260(sp)                     # 4-byte Folded Spill
	lui	a2, 2
	addi	a2, a2, 128
	add	a7, a1, a7
	sw	a7, 52(sp)                      # 4-byte Folded Spill
	andi	s2, a1, 3
	addi	a1, a1, 520
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	fmv.w.x	fa6, zero
	sw	t4, 168(sp)                     # 4-byte Folded Spill
	add	a5, a5, t4
	sw	a5, 148(sp)                     # 4-byte Folded Spill
	slli	a1, s1, 7
	andi	a1, a1, 1536
	sw	a1, 304(sp)                     # 4-byte Folded Spill
	addi	a1, t1, -1216
	addi	a4, t1, -1792
	addi	a5, t1, -960
	slli	a6, s1, 1
	add	a6, a6, a0
	addi	a7, a3, 1216
	addi	t1, a3, 1152
	addi	a3, a3, -1920
	lw	t4, 408(sp)                     # 4-byte Folded Reload
	add	t2, a0, t4
	add	a4, t2, a4
	sw	a4, 288(sp)                     # 4-byte Folded Spill
	add	a5, t2, a5
	sw	a5, 144(sp)                     # 4-byte Folded Spill
	add	t2, t2, t1
	srli	t3, s1, 4
	slli	a4, t3, 2
	add	a4, a4, a0
	add	a4, a4, t1
	sw	a4, 140(sp)                     # 4-byte Folded Spill
	add	a4, a6, t1
	slli	a5, t3, 8
	add	a5, a6, a5
	add	a6, a6, a2
	add	a3, a5, a3
	sw	a3, 136(sp)                     # 4-byte Folded Spill
	add	a5, a5, a2
	sw	a5, 132(sp)                     # 4-byte Folded Spill
	add	a2, a0, a2
	sw	a2, 128(sp)                     # 4-byte Folded Spill
	li	a2, 255
	sub	a2, a2, s1
	li	a3, 127
	sub	a3, a3, s1
	lui	a5, 32769
	addi	a5, a5, -1
	sw	a5, 124(sp)                     # 4-byte Folded Spill
	lui	a5, 208896
	addi	a5, a5, 1
	sw	a5, 120(sp)                     # 4-byte Folded Spill
	lui	a5, 8
	addi	a5, a5, -512
	sw	a5, 268(sp)                     # 4-byte Folded Spill
	li	a5, 31
	slli	a5, a5, 10
	sw	a5, 264(sp)                     # 4-byte Folded Spill
	add	a7, a0, a7
	sw	a0, 244(sp)                     # 4-byte Folded Spill
	add	t1, a0, a1
	srli	a2, a2, 4
	srli	a3, a3, 3
	andi	s9, t4, 4
	sw	a7, 116(sp)                     # 4-byte Folded Spill
	add	a7, a7, t4
	sw	a7, 280(sp)                     # 4-byte Folded Spill
	addi	a0, a6, 96
	sw	a0, 276(sp)                     # 4-byte Folded Spill
	slli	a0, a2, 5
	add	a0, a4, a0
	addi	a1, a4, 1216
	sw	a1, 112(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 6
	andi	a3, a3, -2
	add	a2, t2, a2
	slli	a1, t3, 1
	sw	a1, 404(sp)                     # 4-byte Folded Spill
	add	a3, a1, a3
	addi	s4, a2, 192
	addi	a0, a0, 1248
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	addi	t6, a3, 2
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	or	s3, s1, a1
	srli	t5, s1, 1
	csrr	a0, tmask
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	lui	s7, 4096
	li	s11, 120
	sw	t3, 408(sp)                     # 4-byte Folded Spill
	add	t3, t3, a1
	sw	t3, 96(sp)                      # 4-byte Folded Spill
	mv	t3, s1
	sw	t2, 284(sp)                     # 4-byte Folded Spill
	addi	a0, t2, 128
	sw	a0, 272(sp)                     # 4-byte Folded Spill
	sw	s4, 300(sp)                     # 4-byte Folded Spill
	sw	s2, 152(sp)                     # 4-byte Folded Spill
	sw	s3, 104(sp)                     # 4-byte Folded Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #     Child Loop BB0_21 Depth 2
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_101 Depth 2
                                        #     Child Loop BB0_121 Depth 2
                                        #     Child Loop BB0_132 Depth 2
                                        #     Child Loop BB0_140 Depth 2
                                        #       Child Loop BB0_141 Depth 3
                                        #       Child Loop BB0_143 Depth 3
	csrr	a0, tmask
	lw	a1, 276(sp)                     # 4-byte Folded Reload
	mv	a2, t3
	lw	t2, 252(sp)                     # 4-byte Folded Reload
	j	.LBB0_6
.LBB0_5:                                # %join_stub411
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a3
	sh	a4, 0(a1)
	sltiu	a3, a2, 1984
	addi	a2, a2, 64
	addi	a1, a1, 128
	xori	a3, a3, 1
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_14
.LBB0_6:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a3, 0
	srli	a4, a2, 7
	or	a4, a4, s0
	add	a5, a4, t0
	slti	a6, a5, 46
	vx_split_n	a4, a6
	beqz	a6, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	slli	a5, a5, 8
	andi	a3, a2, 127
	add	a5, t2, a5
	slli	a3, a3, 1
	add	a3, a5, a3
	lh	a3, 0(a3)
.LBB0_8:                                # %join_stub414
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -96(a1)
	addi	a5, a2, 16
	srli	a3, a5, 7
	or	a3, a3, s0
	add	a6, a3, t0
	slti	a7, a6, 46
	vx_split_n	a3, a7
	beqz	a7, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=2
	slli	a6, a6, 8
	andi	a4, a5, 127
	slli	a4, a4, 1
	add	a4, t2, a4
	add	a4, a4, a6
	lh	a4, 0(a4)
.LBB0_10:                               # %join_stub413
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a3
	li	a3, 0
	sh	a4, -64(a1)
	addi	a5, a2, 32
	srli	a4, a5, 7
	or	a4, a4, s0
	add	a6, a4, t0
	slti	a7, a6, 46
	vx_split_n	a4, a7
	beqz	a7, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=2
	slli	a6, a6, 8
	andi	a3, a5, 127
	slli	a3, a3, 1
	add	a3, t2, a3
	add	a3, a3, a6
	lh	a3, 0(a3)
.LBB0_12:                               # %join_stub412
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -32(a1)
	addi	a5, a2, 48
	srli	a3, a5, 7
	or	a3, a3, s0
	add	a6, a3, t0
	slti	a7, a6, 46
	vx_split_n	a3, a7
	beqz	a7, .LBB0_5
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=2
	slli	a6, a6, 8
	andi	a4, a5, 127
	slli	a4, a4, 1
	add	a4, t2, a4
	add	a4, a4, a6
	lh	a4, 0(a4)
	j	.LBB0_5
.LBB0_14:                               #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s10
	#NO_APP
	#APP
	csrr	s8, tid
	#NO_APP
	#APP
	csrr	a1, ng
	#NO_APP
	srli	a4, s8, 1
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	add	a0, a0, a4
	andi	s6, s8, 1
	lw	a2, 156(sp)                     # 4-byte Folded Reload
	sw	a4, 376(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_18
# %bb.15:                               #   in Loop: Header=BB0_4 Depth=1
	slli	a2, a0, 8
	lw	a0, 128(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a1
	slli	a1, s6, 2
	or	a1, a2, a1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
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
.LBB0_16:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -520(a2)
	flw	fs9, -512(a2)
	flw	fs10, -8(a2)
	flw	fs11, 0(a2)
	or	a1, a0, s7
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s5, s10
	#NO_APP
	addi	a3, a3, 8
	addi	a0, a0, 16
	addi	a2, a2, 16
	bltu	a3, s11, .LBB0_16
# %bb.17:                               # %.loopexit.loopexit
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	t2, 260096
	j	.LBB0_49
.LBB0_18:                               #   in Loop: Header=BB0_4 Depth=1
	mv	ra, t3
	addi	a3, a0, 2
	mv	a5, a4
	lw	a4, 128(sp)                     # 4-byte Folded Reload
	sub	a4, a4, a1
	slli	a1, a5, 8
	slli	a5, s6, 2
	fmv.w.x	fa1, zero
	or	a1, a1, a5
	lw	a5, 52(sp)                      # 4-byte Folded Reload
	add	a5, a5, a1
	li	a6, -8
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
	j	.LBB0_21
.LBB0_19:                               # %join_stub369
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	s1
	or	a1, t4, t3
	fmv.w.x	fs11, a1
.LBB0_20:                               # %join_stub370
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t2
	add	a1, a4, a2
	or	a1, a1, s7
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s5, s10
	#NO_APP
	addi	a6, a6, 8
	addi	a2, a2, 16
	bgeu	a6, s11, .LBB0_48
.LBB0_21:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t2, 0
	slti	a7, a0, 46
	vx_split_n	t3, a7
	add	a1, a5, a2
	beqz	a7, .LBB0_24
# %bb.22:                               #   in Loop: Header=BB0_21 Depth=2
	beqz	s2, .LBB0_27
# %bb.23:                               #   in Loop: Header=BB0_21 Depth=2
	lhu	t2, 0(a1)
.LBB0_24:                               #   in Loop: Header=BB0_21 Depth=2
	li	t4, 0
	vx_split_n	s1, a7
	beqz	a7, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_21 Depth=2
	lh	t4, 2(a1)
	slli	t4, t4, 16
.LBB0_26:                               # %join_stub
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	s1
	or	t2, t4, t2
	fmv.w.x	fs8, t2
	j	.LBB0_28
.LBB0_27:                               #   in Loop: Header=BB0_21 Depth=2
	flw	fs8, 0(a1)
.LBB0_28:                               # %join_stub373
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t3
	li	t3, 0
	vx_split_n	t2, a7
	beqz	a7, .LBB0_31
# %bb.29:                               #   in Loop: Header=BB0_21 Depth=2
	beqz	s2, .LBB0_34
# %bb.30:                               #   in Loop: Header=BB0_21 Depth=2
	lhu	t3, 8(a1)
.LBB0_31:                               #   in Loop: Header=BB0_21 Depth=2
	li	t4, 0
	vx_split_n	s1, a7
	beqz	a7, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_21 Depth=2
	lh	t4, 10(a1)
	slli	t4, t4, 16
.LBB0_33:                               # %join_stub367
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	s1
	or	a7, t4, t3
	fmv.w.x	fs9, a7
	j	.LBB0_35
.LBB0_34:                               #   in Loop: Header=BB0_21 Depth=2
	flw	fs9, 8(a1)
.LBB0_35:                               # %join_stub372
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t2
	li	t3, 0
	slti	a7, a3, 46
	vx_split_n	t2, a7
	beqz	a7, .LBB0_38
# %bb.36:                               #   in Loop: Header=BB0_21 Depth=2
	beqz	s2, .LBB0_41
# %bb.37:                               #   in Loop: Header=BB0_21 Depth=2
	lhu	t3, 512(a1)
.LBB0_38:                               #   in Loop: Header=BB0_21 Depth=2
	li	t4, 0
	vx_split_n	s1, a7
	beqz	a7, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_21 Depth=2
	lh	t4, 514(a1)
	slli	t4, t4, 16
.LBB0_40:                               # %join_stub368
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	s1
	or	t3, t4, t3
	fmv.w.x	fs10, t3
	j	.LBB0_42
.LBB0_41:                               #   in Loop: Header=BB0_21 Depth=2
	flw	fs10, 512(a1)
.LBB0_42:                               # %join_stub371
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t2
	li	t3, 0
	vx_split_n	t2, a7
	beqz	a7, .LBB0_45
# %bb.43:                               #   in Loop: Header=BB0_21 Depth=2
	beqz	s2, .LBB0_47
# %bb.44:                               #   in Loop: Header=BB0_21 Depth=2
	lhu	t3, 520(a1)
.LBB0_45:                               #   in Loop: Header=BB0_21 Depth=2
	li	t4, 0
	vx_split_n	s1, a7
	beqz	a7, .LBB0_19
# %bb.46:                               #   in Loop: Header=BB0_21 Depth=2
	lh	t4, 522(a1)
	slli	t4, t4, 16
	j	.LBB0_19
.LBB0_47:                               #   in Loop: Header=BB0_21 Depth=2
	flw	fs11, 520(a1)
	j	.LBB0_20
.LBB0_48:                               # %.loopexit.loopexit327
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	t2, 260096
	mv	t3, ra
	lw	a4, 376(sp)                     # 4-byte Folded Reload
.LBB0_49:                               # %.loopexit
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a0, a4, 6
	slli	a2, s6, 2
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	sw	a2, 372(sp)                     # 4-byte Folded Spill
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
	.insn r 11, 4, 0, zero, s5, s10
	#NO_APP
	slt	a2, s3, s0
	vx_split	a0, a2
	lui	a1, 1046528
	fmv.w.x	fa5, a1
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
	sw	a1, 388(sp)                     # 4-byte Folded Spill
	bnez	a2, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa4
.LBB0_51:                               # %join_stub410
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	s8, s8, 1
	slli	a4, a4, 4
	sw	a4, 368(sp)                     # 4-byte Folded Spill
	andi	a1, s8, 2
	sw	a1, 364(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a2, s0, s3
	vx_split_n	a0, a2
	lui	s8, 1046528
	fmv.w.x	fa3, s8
	beqz	a2, .LBB0_53
# %bb.52:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa4, fa3
.LBB0_53:                               # %join_stub409
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	addi	a0, s0, 2
	slt	a2, s3, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s8
	bnez	a2, .LBB0_55
# %bb.54:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_55:                               # %join_stub408
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, s0, 3
	slt	a2, s3, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s8
	bnez	a2, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_57:                               # %join_stub407
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 4
	slt	a2, s3, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s8
	bnez	a2, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_59:                               # %join_stub406
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, s0, 5
	slt	a2, s3, a0
	vx_split	a0, a2
	fmv.w.x	fa3, s8
	bnez	a2, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa3, fa2
.LBB0_61:                               # %join_stub405
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa4, fa5, fa4
	vx_join	a0
	addi	a0, s0, 6
	slt	a2, s3, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s8
	bnez	a2, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_63:                               # %join_stub404
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa4, fa3
	vx_join	a0
	addi	a0, s0, 7
	slt	a2, s3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa4, s8
	beqz	a2, .LBB0_65
# %bb.64:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_65:                               # %join_stub403
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 8
	slt	a2, s3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa5, s8
	beqz	a2, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_67:                               # %join_stub402
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 9
	slt	a2, s3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa4, s8
	beqz	a2, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_69:                               # %join_stub401
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 10
	slt	a2, s3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa5, s8
	beqz	a2, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_71:                               # %join_stub400
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 11
	slt	a2, s3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa4, s8
	beqz	a2, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_73:                               # %join_stub399
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 12
	slt	a2, s3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa5, s8
	beqz	a2, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_75:                               # %join_stub398
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 13
	slt	a2, s3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa4, s8
	beqz	a2, .LBB0_77
# %bb.76:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_77:                               # %join_stub397
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 14
	slt	a2, s3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa5, s8
	beqz	a2, .LBB0_79
# %bb.78:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_79:                               # %join_stub396
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa4, fa3, fa4
	vx_join	a0
	addi	a0, s0, 15
	slt	a2, s3, a0
	sltiu	a0, a0, 23
	not	a2, a2
	and	a2, a2, a0
	vx_split_n	a0, a2
	fmv.w.x	fa3, s8
	beqz	a2, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa3, fa2
.LBB0_81:                               # %join_stub395
                                        #   in Loop: Header=BB0_4 Depth=1
	sw	s6, 392(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa4, fa5
	vx_join	a0
	fmax.s	fa4, fa5, fa3
	lui	a0, 797408
	fmv.w.x	fa5, a0
	fmv.w.x	fa2, zero
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 384(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 380(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a7, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	s2, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	s10, %pcrel_hi(.LCPI0_5)
	lw	a3, 284(sp)                     # 4-byte Folded Reload
	fsw	fa4, 0(a3)
	lw	a0, 400(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s5, a0
	#NO_APP
	lw	a2, 292(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa3, 0(a3)
.Lpcrel_hi6:
	auipc	s11, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	ra, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	s7, %pcrel_hi(.LCPI0_8)
	fmax.s	fa4, fa4, fa3
	fsw	fa4, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, s5, a0
	#NO_APP
	flw	fa4, 0(a2)
	flw	fa3, 0(a3)
.Lpcrel_hi9:
	auipc	a0, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	a3, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	a5, %pcrel_hi(.LCPI0_11)
	fsub.s	fa3, fa4, fa3
	fle.s	a2, fa5, fa3
	fle.s	a4, fa3, fa2
	and	a4, a2, a4
	vx_split_n	a2, a4
	fmv.w.x	fa4, t2
	lw	s6, 388(sp)                     # 4-byte Folded Reload
	beqz	a4, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a4, 782336
	fmv.w.x	fa2, a4
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a7)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s10)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s11)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(ra)
	fcvt.w.s	a4, fa2, rtz
	fcvt.s.w	fa2, a4
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s7)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(a3)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(a5)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	a6, 258048
	fmv.w.x	fa1, a6
	slli	a4, a4, 23
	add	a4, a4, t2
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a4
	fmul.s	fa3, fa3, fa2
	j	.LBB0_98
.LBB0_83:                               #   in Loop: Header=BB0_4 Depth=1
	feq.s	a4, fa3, fa3
	xori	a6, a4, 1
	vx_split	a4, a6
	bnez	a6, .LBB0_97
# %bb.84:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 260096
	lw	a6, 384(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a6)
	lui	a6, 522240
	fmv.w.x	fa1, a6
	flt.s	t2, fa0, fa3
	vx_split	a6, t2
	bnez	t2, .LBB0_96
# %bb.85:                               #   in Loop: Header=BB0_4 Depth=1
	mv	s6, t3
	lw	t2, 380(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(t2)
	flt.s	t3, fa3, fa1
	vx_split	t2, t3
	bnez	t3, .LBB0_95
# %bb.86:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a7)
	lui	t3, 258048
	fmv.w.x	fa2, t3
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	t3, fa0, fa1
	xor	t3, t3, zero
	snez	t4, t3
	vx_split	t3, t4
	fmv.s	fa0, fa2
	bnez	t4, .LBB0_88
# %bb.87:                               #   in Loop: Header=BB0_4 Depth=1
	lui	t4, 782336
	fmv.w.x	fa0, t4
.LBB0_88:                               #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s10)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s11)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(ra)
	fcvt.w.s	t4, fa1, rtz
	fcvt.s.w	fa1, t4
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s7)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(a0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(a3)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(a5)
	vx_join	t3
	slti	t3, t4, 128
	xori	s1, t3, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	t3, s1
	beqz	s1, .LBB0_90
# %bb.89:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 520192
	fmv.w.x	fa2, a1
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	j	.LBB0_94
.LBB0_90:                               #   in Loop: Header=BB0_4 Depth=1
	slti	s3, t4, -126
	slli	s1, t4, 23
	vx_split_n	t4, s3
	beqz	s3, .LBB0_92
# %bb.91:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 309248
	add	s1, s1, a1
	fmv.w.x	fa2, s1
	fmul.s	fa3, fa3, fa2
	lui	a1, 210944
	fmv.w.x	fa2, a1
	fmul.s	fa2, fa3, fa2
	j	.LBB0_93
.LBB0_92:                               #   in Loop: Header=BB0_4 Depth=1
	add	s1, s1, a1
	fmv.w.x	fa2, s1
	fmul.s	fa2, fa3, fa2
.LBB0_93:                               # %join_stub374
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t4
.LBB0_94:                               # %join_stub375
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t3
.LBB0_95:                               # %join_stub376
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t2
	fmv.s	fa1, fa2
	mv	t3, s6
	lw	s6, 388(sp)                     # 4-byte Folded Reload
.LBB0_96:                               # %join_stub377
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a6
	fmv.s	fa3, fa1
.LBB0_97:                               # %join_stub378
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a4
.LBB0_98:                               # %join_stub394
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 260096
	vx_join	a2
	lw	a2, 280(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(a2)
	lw	a2, 400(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s5, a2
	#NO_APP
	or	a2, s0, t3
	csrr	a4, tmask
	lw	a6, 96(sp)                      # 4-byte Folded Reload
	lw	t2, 140(sp)                     # 4-byte Folded Reload
	lw	t3, 272(sp)                     # 4-byte Folded Reload
	j	.LBB0_101
.LBB0_99:                               #   in Loop: Header=BB0_101 Depth=2
	lui	s1, 782336
	fmv.w.x	fa2, s1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a7)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s10)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s11)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(ra)
	fcvt.w.s	s1, fa2, rtz
	fcvt.s.w	fa2, s1
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s7)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(a3)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(a5)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	s3, 258048
	fmv.w.x	fa1, s3
	slli	s1, s1, 23
	add	s1, s1, a1
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, s1
	fmul.s	fa3, fa3, fa2
.LBB0_100:                              # %join_stub392
                                        #   in Loop: Header=BB0_101 Depth=2
	vx_join	t4
	fsw	fa3, 0(t3)
	addi	t3, t3, 64
	addi	t2, t2, 4
	addi	a6, a6, 1
	xor	t4, t3, s4
	seqz	t4, t4
	vx_pred_n	t4, a4
	bnez	t4, .LBB0_119
.LBB0_101:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	t4, a2, 23
	slt	s1, a6, a2
	xori	s1, s1, 1
	and	s1, t4, s1
	vx_split_n	t4, s1
	fmv.w.x	fa3, s8
	beqz	s1, .LBB0_103
# %bb.102:                              #   in Loop: Header=BB0_101 Depth=2
	flw	fa3, -1152(t3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s6)
	fmul.s	fa3, fa3, fa2
.LBB0_103:                              # %join_stub393
                                        #   in Loop: Header=BB0_101 Depth=2
	vx_join	t4
	flw	fa2, 0(t2)
	fsub.s	fa3, fa3, fa2
	fmv.w.x	fa2, zero
	fle.s	t4, fa5, fa3
	fle.s	s1, fa3, fa2
	and	s1, t4, s1
	vx_split	t4, s1
	bnez	s1, .LBB0_99
# %bb.104:                              #   in Loop: Header=BB0_101 Depth=2
	feq.s	s1, fa3, fa3
	xori	s3, s1, 1
	vx_split	s1, s3
	bnez	s3, .LBB0_118
# %bb.105:                              #   in Loop: Header=BB0_101 Depth=2
	lw	s3, 384(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(s3)
	flt.s	s4, fa1, fa3
	vx_split	s3, s4
	lui	s6, 522240
	fmv.w.x	fa1, s6
	bnez	s4, .LBB0_117
# %bb.106:                              #   in Loop: Header=BB0_101 Depth=2
	lw	s4, 380(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(s4)
	flt.s	s5, fa3, fa1
	vx_split	s4, s5
	bnez	s5, .LBB0_116
# %bb.107:                              #   in Loop: Header=BB0_101 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a7)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	s5, fa0, fa1
	lui	s6, 258048
	fmv.w.x	fa2, s6
	xor	s5, s5, zero
	snez	s6, s5
	vx_split	s5, s6
	fmv.s	fa0, fa2
	bnez	s6, .LBB0_109
# %bb.108:                              #   in Loop: Header=BB0_101 Depth=2
	lui	s6, 782336
	fmv.w.x	fa0, s6
.LBB0_109:                              #   in Loop: Header=BB0_101 Depth=2
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s10)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s11)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(ra)
	fcvt.w.s	s6, fa1, rtz
	fcvt.s.w	fa1, s6
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s7)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(a0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(a3)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(a5)
	vx_join	s5
	slti	s5, s6, 128
	xori	s8, s5, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	s5, s8
	beqz	s8, .LBB0_111
# %bb.110:                              #   in Loop: Header=BB0_101 Depth=2
	lui	s6, 520192
	fmv.w.x	fa2, s6
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	lui	s8, 1046528
	j	.LBB0_115
.LBB0_111:                              #   in Loop: Header=BB0_101 Depth=2
	slti	s8, s6, -126
	slli	s6, s6, 23
	sw	s6, 356(sp)                     # 4-byte Folded Spill
	vx_split_n	s6, s8
	sw	s6, 360(sp)                     # 4-byte Folded Spill
	beqz	s8, .LBB0_113
# %bb.112:                              #   in Loop: Header=BB0_101 Depth=2
	lui	s8, 309248
	lw	s6, 356(sp)                     # 4-byte Folded Reload
	add	s6, s6, s8
	fmv.w.x	fa2, s6
	fmul.s	fa3, fa3, fa2
	lui	s6, 210944
	fmv.w.x	fa2, s6
	fmul.s	fa2, fa3, fa2
	j	.LBB0_114
.LBB0_113:                              #   in Loop: Header=BB0_101 Depth=2
	lw	s6, 356(sp)                     # 4-byte Folded Reload
	add	s6, s6, a1
	fmv.w.x	fa2, s6
	fmul.s	fa2, fa3, fa2
.LBB0_114:                              # %join_stub379
                                        #   in Loop: Header=BB0_101 Depth=2
	lw	s6, 360(sp)                     # 4-byte Folded Reload
	vx_join	s6
	lui	s8, 1046528
.LBB0_115:                              # %join_stub380
                                        #   in Loop: Header=BB0_101 Depth=2
	vx_join	s5
.LBB0_116:                              # %join_stub381
                                        #   in Loop: Header=BB0_101 Depth=2
	vx_join	s4
	fmv.s	fa1, fa2
	lw	s5, 396(sp)                     # 4-byte Folded Reload
.LBB0_117:                              # %join_stub382
                                        #   in Loop: Header=BB0_101 Depth=2
	vx_join	s3
	fmv.s	fa3, fa1
	lw	s4, 300(sp)                     # 4-byte Folded Reload
	lw	s6, 388(sp)                     # 4-byte Folded Reload
.LBB0_118:                              # %join_stub383
                                        #   in Loop: Header=BB0_101 Depth=2
	vx_join	s1
	j	.LBB0_100
.LBB0_119:                              #   in Loop: Header=BB0_4 Depth=1
	lw	t4, 400(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s5, t4
	#NO_APP
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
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
	lw	a0, 288(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s5, t4
	#NO_APP
	csrr	a0, tmask
	lw	a1, 276(sp)                     # 4-byte Folded Reload
	lw	a2, 296(sp)                     # 4-byte Folded Reload
	lw	t2, 248(sp)                     # 4-byte Folded Reload
	lw	t3, 260(sp)                     # 4-byte Folded Reload
	lw	s1, 124(sp)                     # 4-byte Folded Reload
	lw	s2, 120(sp)                     # 4-byte Folded Reload
	lw	s3, 108(sp)                     # 4-byte Folded Reload
	lui	s4, 817152
	li	s6, 126
	lui	s7, 2048
	li	s8, 125
	li	s10, -1
	j	.LBB0_121
.LBB0_120:                              # %join_stub388
                                        #   in Loop: Header=BB0_121 Depth=2
	vx_join	a3
	sh	a4, 0(a1)
	sltiu	a3, a2, 1984
	addi	a2, a2, 64
	addi	a1, a1, 128
	xori	a3, a3, 1
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_129
.LBB0_121:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a3, 0
	srli	a4, a2, 7
	andi	a5, a2, 127
	or	a4, a4, s0
	or	a5, a5, t3
	add	a6, a4, t0
	slti	a4, a6, 46
	slti	a7, a5, 128
	and	a7, a7, a4
	vx_split_n	a4, a7
	beqz	a7, .LBB0_123
# %bb.122:                              #   in Loop: Header=BB0_121 Depth=2
	slli	a6, a6, 8
	add	a6, t2, a6
	slli	a5, a5, 1
	add	a5, a6, a5
	lh	a3, 0(a5)
.LBB0_123:                              # %join_stub391
                                        #   in Loop: Header=BB0_121 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -96(a1)
	addi	a3, a2, 16
	srli	a5, a3, 7
	andi	a3, a3, 127
	or	a6, a5, s0
	or	a5, a3, t3
	add	a6, a6, t0
	slti	a3, a6, 46
	slti	a7, a5, 128
	and	a7, a7, a3
	vx_split_n	a3, a7
	beqz	a7, .LBB0_125
# %bb.124:                              #   in Loop: Header=BB0_121 Depth=2
	slli	a6, a6, 8
	slli	a5, a5, 1
	add	a5, t2, a5
	add	a5, a5, a6
	lh	a4, 0(a5)
.LBB0_125:                              # %join_stub390
                                        #   in Loop: Header=BB0_121 Depth=2
	vx_join	a3
	li	a3, 0
	sh	a4, -64(a1)
	addi	a4, a2, 32
	srli	a5, a4, 7
	andi	a4, a4, 127
	or	a6, a5, s0
	or	a5, a4, t3
	add	a6, a6, t0
	slti	a4, a6, 46
	slti	a7, a5, 128
	and	a7, a7, a4
	vx_split_n	a4, a7
	beqz	a7, .LBB0_127
# %bb.126:                              #   in Loop: Header=BB0_121 Depth=2
	slli	a6, a6, 8
	slli	a5, a5, 1
	add	a5, t2, a5
	add	a5, a5, a6
	lh	a3, 0(a5)
.LBB0_127:                              # %join_stub389
                                        #   in Loop: Header=BB0_121 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -32(a1)
	addi	a3, a2, 48
	srli	a5, a3, 7
	andi	a3, a3, 127
	or	a6, a5, s0
	or	a5, a3, t3
	add	a6, a6, t0
	slti	a3, a6, 46
	slti	a7, a5, 128
	and	a7, a7, a3
	vx_split_n	a3, a7
	beqz	a7, .LBB0_120
# %bb.128:                              #   in Loop: Header=BB0_121 Depth=2
	slli	a6, a6, 8
	slli	a5, a5, 1
	add	a5, t2, a5
	add	a5, a5, a6
	lh	a4, 0(a5)
	j	.LBB0_120
.LBB0_129:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, t4
	#NO_APP
	csrr	a0, tmask
	lw	a1, 272(sp)                     # 4-byte Folded Reload
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	j	.LBB0_132
.LBB0_130:                              #   in Loop: Header=BB0_132 Depth=2
	slli	a5, a7, 18
	srli	a5, a5, 31
	add	a7, a7, s1
	add	a5, a7, a5
	srli	a5, a5, 13
	or	a3, a5, a3
.LBB0_131:                              # %join_stub387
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
	add	a4, a7, s4
	srli	a4, a4, 24
	sltiu	a5, a4, 15
	vx_split	a4, a5
	bnez	a5, .LBB0_130
# %bb.133:                              #   in Loop: Header=BB0_132 Depth=2
	sltu	a6, a7, s2
	vx_split	a5, a6
	bnez	a6, .LBB0_138
# %bb.134:                              #   in Loop: Header=BB0_132 Depth=2
	srli	t2, a7, 23
	sltiu	t3, t2, 113
	vx_split_n	a6, t3
	beqz	t3, .LBB0_136
# %bb.135:                              #   in Loop: Header=BB0_132 Depth=2
	sub	t3, s6, t2
	slli	a7, a7, 9
	sub	t2, s8, t2
	srli	a7, a7, 9
	sll	t2, s10, t2
	or	a7, a7, s7
	not	t2, t2
	add	t2, a7, t2
	srl	a7, a7, t3
	andi	a7, a7, 1
	add	a7, t2, a7
	srl	a7, a7, t3
	or	a3, a7, a3
	j	.LBB0_137
.LBB0_136:                              #   in Loop: Header=BB0_132 Depth=2
	lui	t2, 522240
	sltu	t2, t2, a7
	slli	a7, a7, 10
	srli	a7, a7, 23
	lw	t3, 268(sp)                     # 4-byte Folded Reload
	or	a7, a7, t3
	czero.eqz	a7, a7, t2
	lw	t3, 264(sp)                     # 4-byte Folded Reload
	czero.nez	t2, t3, t2
	or	a3, t2, a3
	or	a3, a7, a3
.LBB0_137:                              # %join_stub384
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	a6
.LBB0_138:                              # %join_stub385
                                        #   in Loop: Header=BB0_132 Depth=2
	vx_join	a5
	j	.LBB0_131
.LBB0_139:                              #   in Loop: Header=BB0_4 Depth=1
	li	a1, 0
	#APP
	.insn r 11, 4, 0, zero, s5, t4
	#NO_APP
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	lw	a4, 376(sp)                     # 4-byte Folded Reload
	add	a0, a4, a0
	lw	a6, 368(sp)                     # 4-byte Folded Reload
	lw	a5, 364(sp)                     # 4-byte Folded Reload
	or	a2, a6, a5
	add	a3, a6, a5
	slli	a4, a4, 9
	slli	a5, a5, 1
	slli	a6, a6, 1
	slli	a2, a2, 1
	slli	a3, a3, 1
	lw	t3, 244(sp)                     # 4-byte Folded Reload
	add	a4, t3, a4
	slli	s2, a0, 9
	slli	a7, a0, 2
	addi	a0, a0, 2
	lw	t4, 164(sp)                     # 4-byte Folded Reload
	add	t2, t4, a5
	lw	s1, 160(sp)                     # 4-byte Folded Reload
	add	a5, s1, a5
	lw	s3, 372(sp)                     # 4-byte Folded Reload
	add	a4, a4, s3
	sw	a4, 388(sp)                     # 4-byte Folded Spill
	add	s2, t3, s2
	lw	a4, 116(sp)                     # 4-byte Folded Reload
	add	a7, a4, a7
	sw	a7, 384(sp)                     # 4-byte Folded Spill
	slli	ra, a0, 9
	slli	a0, a0, 2
	add	t2, t2, a6
	sw	t2, 380(sp)                     # 4-byte Folded Spill
	addi	a7, a2, 8
	addi	s5, a3, 64
	addi	s6, a3, 72
	add	a5, a5, a6
	sw	a5, 376(sp)                     # 4-byte Folded Spill
	add	ra, t3, ra
	add	a0, a4, a0
	sw	a0, 372(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 8
	sw	a0, 368(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 16
	sw	a0, 364(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 24
	sw	a0, 360(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 32
	sw	a0, 356(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 40
	sw	a0, 352(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 48
	sw	a0, 348(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 56
	sw	a0, 344(sp)                     # 4-byte Folded Spill
	add	a0, t4, a7
	sw	a0, 340(sp)                     # 4-byte Folded Spill
	add	a0, t4, s5
	sw	a0, 336(sp)                     # 4-byte Folded Spill
	add	t4, t4, s6
	sw	t4, 332(sp)                     # 4-byte Folded Spill
	add	a7, s1, a7
	sw	a7, 328(sp)                     # 4-byte Folded Spill
	add	s5, s1, s5
	sw	s5, 324(sp)                     # 4-byte Folded Spill
	addi	a0, ra, 8
	sw	a0, 320(sp)                     # 4-byte Folded Spill
	addi	a0, ra, 16
	sw	a0, 316(sp)                     # 4-byte Folded Spill
	addi	a0, ra, 24
	sw	a0, 312(sp)                     # 4-byte Folded Spill
	addi	a0, ra, 32
	sw	a0, 308(sp)                     # 4-byte Folded Spill
	addi	a4, ra, 40
	addi	s11, ra, 48
	addi	s7, ra, 56
	add	s6, s1, s6
	lw	s1, 136(sp)                     # 4-byte Folded Reload
	lw	a0, 132(sp)                     # 4-byte Folded Reload
.LBB0_140:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_141 Depth 3
                                        #       Child Loop BB0_143 Depth 3
	mv	a5, a1
	lw	a1, 392(sp)                     # 4-byte Folded Reload
	or	a1, a5, a1
	lw	a2, 384(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a2, 372(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	slli	a1, a1, 2
	add	a3, s2, a1
	add	t4, ra, a1
	lw	s3, 368(sp)                     # 4-byte Folded Reload
	add	s3, s3, a1
	lw	s4, 320(sp)                     # 4-byte Folded Reload
	add	s4, s4, a1
	lw	a2, 364(sp)                     # 4-byte Folded Reload
	add	a2, a2, a1
	lw	t3, 316(sp)                     # 4-byte Folded Reload
	add	t3, t3, a1
	lw	a6, 360(sp)                     # 4-byte Folded Reload
	add	a6, a6, a1
	lw	s8, 312(sp)                     # 4-byte Folded Reload
	add	s8, s8, a1
	lw	t2, 356(sp)                     # 4-byte Folded Reload
	add	t2, t2, a1
	lw	a7, 308(sp)                     # 4-byte Folded Reload
	add	a7, a7, a1
	lw	s5, 352(sp)                     # 4-byte Folded Reload
	add	s5, s5, a1
	add	s10, a4, a1
	flw	fa2, 0(a3)
	flw	fa1, 0(t4)
	flw	fa0, 0(s3)
	flw	ft3, 0(s4)
	lw	a3, 348(sp)                     # 4-byte Folded Reload
	add	a3, a3, a1
	flw	ft4, 0(a2)
	flw	ft5, 0(t3)
	flw	ft6, 0(a6)
	flw	ft7, 0(s8)
	add	a2, s11, a1
	flw	ft9, 0(t2)
	flw	ft10, 0(a7)
	flw	ft11, 0(s5)
	flw	fa3, 0(s10)
	lw	a6, 344(sp)                     # 4-byte Folded Reload
	add	a6, a6, a1
	add	a1, s7, a1
	flw	fs2, 0(a3)
	flw	fa7, 0(a2)
	flw	fs3, 0(a6)
	flw	ft8, 0(a1)
	csrr	a1, tmask
	mv	a3, a0
	lw	t4, 408(sp)                     # 4-byte Folded Reload
	lw	s3, 404(sp)                     # 4-byte Folded Reload
.LBB0_141:                              #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_140 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a2, 0(a3)
	andi	a6, t4, 3
	andi	a7, s3, 8
	addi	s3, s3, 2
	addi	t4, t4, 1
	addi	a3, a3, 256
	or	a7, a7, t5
	or	a6, a6, s9
	slli	a7, a7, 3
	or	a6, a7, a6
	xor	a7, s3, t6
	seqz	a7, a7
	slli	a6, a6, 1
	add	a6, t1, a6
	sh	a2, 0(a6)
	vx_pred_n	a7, a1
	beqz	a7, .LBB0_141
# %bb.142:                              #   in Loop: Header=BB0_140 Depth=2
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
	lw	t2, 396(sp)                     # 4-byte Folded Reload
	lw	s10, 400(sp)                    # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t2, s10
	#NO_APP
	lw	a1, 380(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 340(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 336(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	lw	a1, 332(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a1)
	#APP
	csrr	a1, ng
	#NO_APP
	fmul.s	fa1, fa5, fa3
	fmul.s	fa3, fa5, fa7
	fmul.s	fa5, fa5, ft8
	sub	a1, t1, a1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, s10
	#NO_APP
	csrr	s3, tmask
	lw	a3, 408(sp)                     # 4-byte Folded Reload
	lw	s4, 404(sp)                     # 4-byte Folded Reload
	mv	t4, s1
.LBB0_143:                              #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_140 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a2, 0(t4)
	andi	a6, a3, 3
	andi	a7, s4, 8
	addi	t4, t4, 256
	addi	s4, s4, 2
	addi	a3, a3, 1
	or	a7, a7, t5
	or	a6, a6, s9
	slli	a7, a7, 3
	or	a6, a7, a6
	xor	a7, s4, t6
	seqz	a7, a7
	slli	a6, a6, 1
	add	a6, t1, a6
	sh	a2, 0(a6)
	vx_pred_n	a7, s3
	beqz	a7, .LBB0_143
# %bb.144:                              #   in Loop: Header=BB0_140 Depth=2
	#APP
	.insn r 11, 4, 0, zero, t2, s10
	#NO_APP
	lw	a2, 376(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a2)
	lw	a2, 328(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a2)
	lw	a2, 324(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a2)
	flw	fs11, 0(s6)
	lw	a2, 304(sp)                     # 4-byte Folded Reload
	or	a2, a5, a2
	slli	a2, a2, 2
	lw	s3, 388(sp)                     # 4-byte Folded Reload
	add	s3, s3, a2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, s10
	#NO_APP
	fsw	ft0, 0(s3)
	fsw	ft2, 8(s3)
	fsw	ft4, 16(s3)
	fsw	ft6, 24(s3)
	fsw	ft1, 1024(s3)
	fsw	ft3, 1032(s3)
	fsw	ft5, 1040(s3)
	fsw	ft7, 1048(s3)
	fsw	fs0, 32(s3)
	fsw	fa0, 40(s3)
	fsw	fa2, 48(s3)
	fsw	fa4, 56(s3)
	fsw	fs1, 1056(s3)
	fsw	fa1, 1064(s3)
	fsw	fa3, 1072(s3)
	fsw	fa5, 1080(s3)
	addi	a1, a5, 16
	addi	a0, a0, 32
	addi	s1, s1, 32
	li	a2, 112
	bltu	a5, a2, .LBB0_140
# %bb.145:                              #   in Loop: Header=BB0_4 Depth=1
	lw	s5, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s5, s10
	#NO_APP
	lw	a1, 256(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a0, 280(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 288(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, s5, s10
	#NO_APP
	lw	a0, 284(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 292(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s5, s10
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s5, s10
	#NO_APP
	addi	s0, s0, 16
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	slt	a0, s0, a0
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	lw	t3, 296(sp)                     # 4-byte Folded Reload
	lw	s2, 152(sp)                     # 4-byte Folded Reload
	lw	s4, 300(sp)                     # 4-byte Folded Reload
	lw	s3, 104(sp)                     # 4-byte Folded Reload
	lui	s7, 4096
	li	s11, 120
	beqz	a0, .LBB0_146
	j	.LBB0_4
.LBB0_146:                              # %.loopexit30.loopexit
	lw	t1, 16(sp)                      # 4-byte Folded Reload
	lw	a6, 12(sp)                      # 4-byte Folded Reload
	lw	t5, 8(sp)                       # 4-byte Folded Reload
	lw	s9, 20(sp)                      # 4-byte Folded Reload
	lw	a7, 260(sp)                     # 4-byte Folded Reload
	j	.LBB0_148
.LBB0_147:
	slli	a7, a2, 7
	mv	t3, s2
.LBB0_148:                              # %.loopexit30
	csrr	a0, tmask
	j	.LBB0_150
.LBB0_149:                              # %join_stub386
                                        #   in Loop: Header=BB0_150 Depth=1
	vx_join	a1
	sltiu	a1, t3, 2032
	addi	t3, t3, 16
	addi	a6, a6, 64
	xori	a1, a1, 1
	vx_pred_n	a1, a0
	bnez	a1, .LBB0_152
.LBB0_150:                              # =>This Inner Loop Header: Depth=1
	srli	a3, t3, 7
	andi	a1, t3, 127
	or	a4, a3, s9
	or	a2, a1, a7
	slti	a1, a4, 23
	slti	a5, a2, 128
	and	a5, a1, a5
	vx_split_n	a1, a5
	beqz	a5, .LBB0_149
# %bb.151:                              #   in Loop: Header=BB0_150 Depth=1
	slli	a3, a3, 2
	add	a4, a4, t0
	add	a3, t5, a3
	slli	a4, a4, 9
	flw	fa5, 0(a6)
	flw	fa4, 0(a3)
	add	a4, t1, a4
	slli	a2, a2, 2
	add	a2, a4, a2
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a2)
	j	.LBB0_149
.LBB0_152:
	lw	ra, 604(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 608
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
