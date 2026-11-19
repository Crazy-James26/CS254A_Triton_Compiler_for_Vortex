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
	lw	a1, 24(a0)
	sw	t6, 340(sp)
	sw	a4, 336(sp)
	sw	a6, 332(sp)
	sw	a1, 328(sp)
	#APP
	csrr	a7, 3286
	#NO_APP
	sw	a7, 324(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 320(sp)
	#APP
	csrr	s5, 3288
	#NO_APP
	sw	s5, 316(sp)
	#APP
	csrr	ra, 3283
	#NO_APP
	#APP
	csrr	a2, 3295
	#NO_APP
	li	a3, 2047
	slli	s3, ra, 2
	sub	a5, a3, ra
	add	a3, a2, s3
	srli	a5, a5, 4
	add	t0, s3, a2
	slli	a5, a5, 6
	add	a5, a5, t0
	addi	a5, a5, 64
	csrr	t0, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	t1, a3, a5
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
	add	t4, a2, s3
	lui	a3, 2
	lui	a5, 1046528
	add	t0, t4, a3
	addi	a3, a3, 64
	add	t5, a2, a3
	add	a3, t5, s3
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	sw	t0, 292(sp)                     # 4-byte Folded Spill
	sw	a5, 0(t0)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	sw	a3, 256(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	slli	t3, a7, 4
	addi	t0, t3, 16
	bgtz	t0, .LBB0_3
	j	.LBB0_142
.LBB0_3:
	sw	a6, 100(sp)                     # 4-byte Folded Spill
	sw	a4, 104(sp)                     # 4-byte Folded Spill
	sw	t5, 4(sp)                       # 4-byte Folded Spill
	sw	a1, 8(sp)                       # 4-byte Folded Spill
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	mv	a6, t6
	li	t6, 0
	slti	t4, t0, 128
	li	t5, 128
	lui	a3, 3
	srli	s0, a7, 28
	srli	s1, a0, 25
	slli	s2, a0, 15
	slli	a7, a7, 12
	slli	a4, ra, 6
	czero.nez	t5, t5, t4
	czero.eqz	t3, t0, t4
	add	t4, s1, s0
	add	a7, s2, a7
	sw	a7, 308(sp)                     # 4-byte Folded Spill
	add	t0, a2, a4
	mv	a7, a4
	addi	s0, a3, 132
	addi	s1, a3, 136
	addi	s2, a3, 140
	addi	s4, a3, 144
	addi	s6, a3, 148
	addi	s7, a3, 152
	addi	s8, a3, 156
	mv	a4, s3
	addi	s9, a3, 160
	addi	s10, a3, 164
	addi	s11, a3, 168
	sw	ra, 260(sp)                     # 4-byte Folded Spill
	addi	ra, a3, 172
	addi	a5, a3, 176
	sw	s5, 312(sp)                     # 4-byte Folded Spill
	addi	s5, a3, 180
	addi	a1, a3, 184
	mv	s3, a0
	addi	a0, a3, 188
	or	t3, t3, t5
	sw	t3, 248(sp)                     # 4-byte Folded Spill
	addi	t5, a3, 1280
	add	s0, t0, s0
	sw	s0, 96(sp)                      # 4-byte Folded Spill
	add	s1, t0, s1
	sw	s1, 76(sp)                      # 4-byte Folded Spill
	add	s2, t0, s2
	sw	s2, 72(sp)                      # 4-byte Folded Spill
	add	s4, t0, s4
	sw	s4, 68(sp)                      # 4-byte Folded Spill
	add	s6, t0, s6
	sw	s6, 64(sp)                      # 4-byte Folded Spill
	add	s7, t0, s7
	sw	s7, 60(sp)                      # 4-byte Folded Spill
	add	s8, t0, s8
	sw	s8, 56(sp)                      # 4-byte Folded Spill
	add	s9, t0, s9
	sw	s9, 52(sp)                      # 4-byte Folded Spill
	add	s10, t0, s10
	sw	s10, 48(sp)                     # 4-byte Folded Spill
	add	s11, t0, s11
	sw	s11, 44(sp)                     # 4-byte Folded Spill
	add	ra, t0, ra
	sw	ra, 40(sp)                      # 4-byte Folded Spill
	lw	ra, 260(sp)                     # 4-byte Folded Reload
	add	a5, t0, a5
	sw	a5, 36(sp)                      # 4-byte Folded Spill
	add	s5, t0, s5
	sw	s5, 32(sp)                      # 4-byte Folded Spill
	add	a1, t0, a1
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	add	a0, t0, a0
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	add	t5, t0, t5
	sw	t5, 244(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1284
	add	a0, t0, a0
	sw	a0, 240(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1288
	add	a0, t0, a0
	sw	a0, 236(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1292
	add	a0, t0, a0
	sw	a0, 232(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1296
	add	a0, t0, a0
	sw	a0, 228(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1300
	add	a0, t0, a0
	sw	a0, 224(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1304
	add	a0, t0, a0
	sw	a0, 220(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1308
	add	a0, t0, a0
	sw	a0, 216(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1312
	add	a0, t0, a0
	sw	a0, 212(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1316
	add	a0, t0, a0
	sw	a0, 208(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1320
	add	a0, t0, a0
	sw	a0, 204(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1324
	add	a0, t0, a0
	sw	a0, 200(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1328
	add	a0, t0, a0
	sw	a0, 196(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1332
	add	a0, t0, a0
	sw	a0, 192(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1336
	add	a0, t0, a0
	sw	a0, 188(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 1340
	add	a0, t0, a0
	sw	a0, 184(sp)                     # 4-byte Folded Spill
	sw	s3, 0(sp)                       # 4-byte Folded Spill
	slli	s3, s3, 7
	lw	s4, 16(sp)                      # 4-byte Folded Reload
	add	t0, s3, s4
	sltu	a0, t0, s3
	add	t4, t4, a0
	slli	a0, ra, 4
	andi	a1, a0, 192
	addi	a0, a3, 128
	add	a0, a2, a0
	slli	a5, a1, 2
	add	a5, a0, a5
	sw	a5, 180(sp)                     # 4-byte Folded Spill
	add	a0, a0, a7
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	lui	a0, 2
	addi	s10, a0, 128
	slli	a0, ra, 1
	add	a0, a0, a2
	add	a5, a2, a4
	lui	t5, 4
	addi	s0, t5, -1792
	add	s0, a5, s0
	sw	s0, 288(sp)                     # 4-byte Folded Spill
	addi	s0, t5, -1216
	add	s0, a5, s0
	sw	s0, 176(sp)                     # 4-byte Folded Spill
	addi	s0, a3, 1152
	add	s11, a5, s0
	srli	s1, ra, 4
	slli	a5, s1, 2
	add	a5, a5, a2
	add	a5, a5, s0
	sw	a5, 168(sp)                     # 4-byte Folded Spill
	add	a5, a0, s0
	add	a0, a0, s10
	add	s10, a2, s10
	addi	a3, a3, 1216
	slli	s0, ra, 28
	srli	s0, s0, 30
	add	t3, a2, a3
	slli	a1, a1, 1
	add	a1, a2, a1
	slli	a3, s0, 11
	add	a2, a3, a2
	sltiu	a3, t0, 1009
	czero.nez	a3, a3, t4
	addi	t4, t5, -1728
	addi	t5, t5, -1712
	add	t4, a1, t4
	sw	t4, 160(sp)                     # 4-byte Folded Spill
	add	a1, a1, t5
	sw	a1, 156(sp)                     # 4-byte Folded Spill
	slli	s0, s0, 10
	lw	a7, 308(sp)                     # 4-byte Folded Reload
	or	a1, a7, s0
	add	a7, a7, a6
	andi	a7, a7, 3
	seqz	a7, a7
	and	a3, a3, a7
	sw	a3, 152(sp)                     # 4-byte Folded Spill
	lw	s5, 312(sp)                     # 4-byte Folded Reload
	slli	s5, s5, 7
	add	a7, a6, a1
	andi	s2, a6, 3
	fmv.w.x	fa6, zero
	add	s1, s1, s4
	sw	s1, 144(sp)                     # 4-byte Folded Spill
	li	a1, 255
	sub	a1, a1, ra
	lui	a3, 32769
	addi	a3, a3, -1
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	lui	a3, 208896
	addi	a3, a3, 1
	sw	a3, 136(sp)                     # 4-byte Folded Spill
	lui	a3, 8
	addi	a3, a3, -512
	sw	a3, 268(sp)                     # 4-byte Folded Spill
	li	a3, 31
	slli	a3, a3, 10
	sw	a3, 264(sp)                     # 4-byte Folded Spill
	andi	a3, ra, 12
	sw	a3, 132(sp)                     # 4-byte Folded Spill
	or	a3, t0, a3
	sw	a3, 88(sp)                      # 4-byte Folded Spill
	srli	a1, a1, 4
	sw	t3, 164(sp)                     # 4-byte Folded Spill
	add	s9, t3, a4
	addi	a0, a0, 96
	sw	a0, 128(sp)                     # 4-byte Folded Spill
	slli	a0, a1, 5
	add	a0, a5, a0
	addi	a3, a5, 1216
	sw	a3, 124(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 6
	addi	a2, a2, 1024
	sw	a2, 120(sp)                     # 4-byte Folded Spill
	add	a1, s11, a1
	addi	a1, a1, 192
	sw	a1, 300(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 1248
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	or	s6, ra, s4
	csrr	a0, tmask
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	lui	s7, 4096
	lui	t4, 782336
	addi	a0, s11, 128
	sw	a0, 284(sp)                     # 4-byte Folded Spill
	sw	a7, 92(sp)                      # 4-byte Folded Spill
	addi	a0, a7, 520
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	sw	s11, 172(sp)                    # 4-byte Folded Spill
	sw	s2, 148(sp)                     # 4-byte Folded Spill
	sw	s9, 252(sp)                     # 4-byte Folded Spill
	sw	s6, 112(sp)                     # 4-byte Folded Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_100 Depth 2
                                        #     Child Loop BB0_120 Depth 2
                                        #     Child Loop BB0_131 Depth 2
                                        #     Child Loop BB0_139 Depth 2
	csrr	a0, tmask
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	mv	a2, ra
	lw	a4, 104(sp)                     # 4-byte Folded Reload
	j	.LBB0_6
.LBB0_5:                                # %join_stub417
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a3
	sh	a5, 0(a1)
	sltiu	a3, a2, 1984
	addi	a2, a2, 64
	addi	a1, a1, 128
	xori	a3, a3, 1
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_14
.LBB0_6:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a3, 0
	srli	a5, a2, 7
	or	a7, a5, t6
	add	a7, a7, s3
	slti	t0, a7, 1024
	vx_split_n	a5, t0
	beqz	t0, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	slli	a7, a7, 8
	andi	a3, a2, 127
	add	a7, a4, a7
	slli	a3, a3, 1
	add	a3, a7, a3
	lh	a3, 0(a3)
.LBB0_8:                                # %join_stub420
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a5
	li	a5, 0
	sh	a3, -96(a1)
	addi	a7, a2, 16
	srli	a3, a7, 7
	or	t0, a3, t6
	add	t0, t0, s3
	slti	t3, t0, 1024
	vx_split_n	a3, t3
	beqz	t3, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=2
	slli	t0, t0, 8
	andi	a5, a7, 127
	slli	a5, a5, 1
	add	a5, a4, a5
	add	a5, a5, t0
	lh	a5, 0(a5)
.LBB0_10:                               # %join_stub419
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a3
	li	a3, 0
	sh	a5, -64(a1)
	addi	a7, a2, 32
	srli	a5, a7, 7
	or	t0, a5, t6
	add	t0, t0, s3
	slti	t3, t0, 1024
	vx_split_n	a5, t3
	beqz	t3, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=2
	slli	t0, t0, 8
	andi	a3, a7, 127
	slli	a3, a3, 1
	add	a3, a4, a3
	add	a3, a3, t0
	lh	a3, 0(a3)
.LBB0_12:                               # %join_stub418
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a5
	li	a5, 0
	sh	a3, -32(a1)
	addi	a7, a2, 48
	srli	a3, a7, 7
	or	t0, a3, t6
	add	t0, t0, s3
	slti	t3, t0, 1024
	vx_split_n	a3, t3
	beqz	t3, .LBB0_5
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=2
	slli	t0, t0, 8
	andi	a5, a7, 127
	slli	a5, a5, 1
	add	a5, a4, a5
	add	a5, a5, t0
	lh	a5, 0(a5)
	j	.LBB0_5
.LBB0_14:                               #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	#APP
	csrr	a3, tid
	#NO_APP
	#APP
	csrr	a5, ng
	#NO_APP
	srli	t0, a3, 1
	andi	s8, a3, 1
	slli	a1, t0, 8
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	sw	t0, 296(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_17
# %bb.15:                               #   in Loop: Header=BB0_4 Depth=1
	sub	a0, s10, a5
	slli	a2, s8, 2
	or	a1, a1, a2
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	add	a2, a2, a1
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
	li	a7, 120
	lui	a6, 258048
	lui	a4, 260096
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
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	a5, a5, 8
	addi	a0, a0, 16
	addi	a2, a2, 16
	bltu	a5, a7, .LBB0_16
	j	.LBB0_48
.LBB0_17:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	add	a2, a2, t0
	sub	a5, s10, a5
	slli	a7, s8, 2
	fmv.w.x	fa1, zero
	addi	t0, a2, 2
	or	t5, a1, a7
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	add	t5, a1, t5
	li	s4, -8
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
	lui	a6, 258048
	lui	a4, 260096
	j	.LBB0_20
.LBB0_18:                               # %join_stub375
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s1
	or	a1, s0, t4
	fmv.w.x	fs11, a1
	li	a7, 120
.LBB0_19:                               # %join_stub376
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t3
	add	a1, a5, a0
	or	a1, a1, s7
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	s4, s4, 8
	addi	a0, a0, 16
	bgeu	s4, a7, .LBB0_47
.LBB0_20:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t3, 0
	slti	a7, a2, 1024
	vx_split_n	t4, a7
	add	a1, t5, a0
	beqz	a7, .LBB0_23
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s2, .LBB0_26
# %bb.22:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t3, 0(a1)
.LBB0_23:                               #   in Loop: Header=BB0_20 Depth=2
	li	s0, 0
	vx_split_n	s1, a7
	beqz	a7, .LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_20 Depth=2
	lh	s0, 2(a1)
	slli	s0, s0, 16
.LBB0_25:                               # %join_stub
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s1
	or	t3, s0, t3
	fmv.w.x	fs8, t3
	j	.LBB0_27
.LBB0_26:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs8, 0(a1)
.LBB0_27:                               # %join_stub379
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t4
	li	t4, 0
	vx_split_n	t3, a7
	beqz	a7, .LBB0_30
# %bb.28:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s2, .LBB0_33
# %bb.29:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t4, 8(a1)
.LBB0_30:                               #   in Loop: Header=BB0_20 Depth=2
	li	s0, 0
	vx_split_n	s1, a7
	beqz	a7, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_20 Depth=2
	lh	s0, 10(a1)
	slli	s0, s0, 16
.LBB0_32:                               # %join_stub373
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s1
	or	a7, s0, t4
	fmv.w.x	fs9, a7
	j	.LBB0_34
.LBB0_33:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs9, 8(a1)
.LBB0_34:                               # %join_stub378
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t3
	li	t4, 0
	slti	a7, t0, 1024
	vx_split_n	t3, a7
	beqz	a7, .LBB0_37
# %bb.35:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s2, .LBB0_40
# %bb.36:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t4, 512(a1)
.LBB0_37:                               #   in Loop: Header=BB0_20 Depth=2
	li	s0, 0
	vx_split_n	s1, a7
	beqz	a7, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_20 Depth=2
	lh	s0, 514(a1)
	slli	s0, s0, 16
.LBB0_39:                               # %join_stub374
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s1
	or	t4, s0, t4
	fmv.w.x	fs10, t4
	j	.LBB0_41
.LBB0_40:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs10, 512(a1)
.LBB0_41:                               # %join_stub377
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t3
	li	t4, 0
	vx_split_n	t3, a7
	beqz	a7, .LBB0_44
# %bb.42:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s2, .LBB0_46
# %bb.43:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t4, 520(a1)
.LBB0_44:                               #   in Loop: Header=BB0_20 Depth=2
	li	s0, 0
	vx_split_n	s1, a7
	beqz	a7, .LBB0_18
# %bb.45:                               #   in Loop: Header=BB0_20 Depth=2
	lh	s0, 522(a1)
	slli	s0, s0, 16
	j	.LBB0_18
.LBB0_46:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs11, 520(a1)
	li	a7, 120
	j	.LBB0_19
.LBB0_47:                               # %.loopexit.loopexit335
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	t4, 782336
	lw	t0, 296(sp)                     # 4-byte Folded Reload
.LBB0_48:                               # %.loopexit
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a0, t0, 6
	slli	s8, s8, 2
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	sw	s8, 280(sp)                     # 4-byte Folded Spill
	add	a0, a0, s8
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
	slt	a1, s6, t6
	vx_split	a0, a1
	lui	s8, 1046528
	fmv.w.x	fa5, s8
.Lpcrel_hi0:
	auipc	a2, %pcrel_hi(.LCPI0_0)
	sw	a2, 312(sp)                     # 4-byte Folded Spill
	bnez	a1, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa4
.LBB0_50:                               # %join_stub416
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a3, a3, 1
	slli	t0, t0, 4
	sw	t0, 276(sp)                     # 4-byte Folded Spill
	andi	a3, a3, 2
	sw	a3, 272(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a1, t6, s6
	vx_split_n	a0, a1
	fmv.w.x	fa3, s8
	beqz	a1, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa4, fa3
.LBB0_52:                               # %join_stub415
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	addi	a0, t6, 2
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s8
	bnez	a1, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_54:                               # %join_stub414
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, t6, 3
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s8
	bnez	a1, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_56:                               # %join_stub413
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, t6, 4
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s8
	bnez	a1, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_58:                               # %join_stub412
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, t6, 5
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s8
	bnez	a1, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_60:                               # %join_stub411
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, t6, 6
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s8
	bnez	a1, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_62:                               # %join_stub410
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, t6, 7
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s8
	bnez	a1, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_64:                               # %join_stub409
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, t6, 8
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s8
	bnez	a1, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_66:                               # %join_stub408
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, t6, 9
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s8
	bnez	a1, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_68:                               # %join_stub407
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, t6, 10
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s8
	bnez	a1, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_70:                               # %join_stub406
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, t6, 11
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s8
	bnez	a1, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_72:                               # %join_stub405
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, t6, 12
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s8
	bnez	a1, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_74:                               # %join_stub404
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, t6, 13
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s8
	bnez	a1, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_76:                               # %join_stub403
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, t6, 14
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s8
	bnez	a1, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_78:                               # %join_stub402
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, t6, 15
	slt	a1, s6, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s8
	bnez	a1, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa3, fa2
.LBB0_80:                               # %join_stub401
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa5, fa4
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
	auipc	a2, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	t5, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	s6, %pcrel_hi(.LCPI0_5)
	fsw	fa4, 0(s11)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a1, 292(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa3, 0(s11)
.Lpcrel_hi6:
	auipc	s7, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	a5, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	a0, %pcrel_hi(.LCPI0_8)
	fmax.s	fa4, fa4, fa3
	fsw	fa4, 0(s11)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fa4, 0(a1)
	flw	fa3, 0(s11)
.Lpcrel_hi9:
	auipc	a1, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	s4, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	t0, %pcrel_hi(.LCPI0_11)
	fsub.s	fa3, fa4, fa3
	fle.s	a3, fa5, fa3
	fle.s	a7, fa3, fa2
	and	a3, a3, a7
	vx_split_n	t3, a3
	fmv.w.x	fa4, a4
	lw	s2, 300(sp)                     # 4-byte Folded Reload
	beqz	a3, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_4 Depth=1
	fmv.w.x	fa2, t4
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s7)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(a5)
	fcvt.w.s	a3, fa2, rtz
	fcvt.s.w	fa2, a3
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(a0)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s4)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(t0)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	fmv.w.x	fa1, a6
	slli	a3, a3, 23
	add	a3, a3, a4
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a3
	fmul.s	fa3, fa3, fa2
	j	.LBB0_97
.LBB0_82:                               #   in Loop: Header=BB0_4 Depth=1
	feq.s	a3, fa3, fa3
	xori	a7, a3, 1
	vx_split	a3, a7
	bnez	a7, .LBB0_96
# %bb.83:                               #   in Loop: Header=BB0_4 Depth=1
	lui	s0, 782336
	lw	a7, 308(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a7)
	lui	a7, 522240
	fmv.w.x	fa1, a7
	flt.s	t4, fa0, fa3
	vx_split	a7, t4
	bnez	t4, .LBB0_95
# %bb.84:                               #   in Loop: Header=BB0_4 Depth=1
	lw	t4, 304(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(t4)
	flt.s	t4, fa3, fa1
	vx_split	s1, t4
	bnez	t4, .LBB0_94
# %bb.85:                               #   in Loop: Header=BB0_4 Depth=1
	sw	s1, 80(sp)                      # 4-byte Folded Spill
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a2)
	fmv.w.x	fa2, a6
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	t4, fa0, fa1
	xor	t4, t4, zero
	snez	s1, t4
	vx_split	t4, s1
	fmv.s	fa0, fa2
	bnez	s1, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_4 Depth=1
	fmv.w.x	fa0, s0
.LBB0_87:                               #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(a5)
	fcvt.w.s	s1, fa1, rtz
	fcvt.s.w	fa1, s1
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(a0)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(a1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s4)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t0)
	vx_join	t4
	slti	t4, s1, 128
	xori	s2, t4, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	t4, s2
	beqz	s2, .LBB0_89
# %bb.88:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a4, 520192
	fmv.w.x	fa2, a4
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	lw	s2, 300(sp)                     # 4-byte Folded Reload
	lui	a4, 260096
	j	.LBB0_93
.LBB0_89:                               #   in Loop: Header=BB0_4 Depth=1
	slti	s9, s1, -126
	slli	s2, s1, 23
	vx_split_n	s1, s9
	beqz	s9, .LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a4, 309248
	add	s2, s2, a4
	fmv.w.x	fa2, s2
	fmul.s	fa3, fa3, fa2
	lui	a4, 210944
	fmv.w.x	fa2, a4
	fmul.s	fa2, fa3, fa2
	lw	s9, 252(sp)                     # 4-byte Folded Reload
	lui	a4, 260096
	j	.LBB0_92
.LBB0_91:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a4, 260096
	add	s2, s2, a4
	fmv.w.x	fa2, s2
	fmul.s	fa2, fa3, fa2
	lw	s9, 252(sp)                     # 4-byte Folded Reload
.LBB0_92:                               # %join_stub380
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s1
	lw	s2, 300(sp)                     # 4-byte Folded Reload
.LBB0_93:                               # %join_stub381
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t4
	lw	s1, 80(sp)                      # 4-byte Folded Reload
.LBB0_94:                               # %join_stub382
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s1
	fmv.s	fa1, fa2
.LBB0_95:                               # %join_stub383
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a7
	fmv.s	fa3, fa1
	lui	t4, 782336
.LBB0_96:                               # %join_stub384
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a3
.LBB0_97:                               # %join_stub400
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t3
	fsw	fa3, 0(s9)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	or	s9, t6, ra
	csrr	s11, tmask
	lw	ra, 144(sp)                     # 4-byte Folded Reload
	lw	s0, 168(sp)                     # 4-byte Folded Reload
	lw	t3, 284(sp)                     # 4-byte Folded Reload
	j	.LBB0_100
.LBB0_98:                               #   in Loop: Header=BB0_100 Depth=2
	fmv.w.x	fa2, t4
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s7)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(a5)
	fcvt.w.s	a7, fa2, rtz
	fcvt.s.w	fa2, a7
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(a0)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s4)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(t0)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	fmv.w.x	fa1, a6
	slli	a7, a7, 23
	add	a7, a7, a4
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a7
	fmul.s	fa3, fa3, fa2
.LBB0_99:                               # %join_stub398
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	a3
	fsw	fa3, 0(t3)
	addi	t3, t3, 64
	addi	s0, s0, 4
	addi	ra, ra, 1
	xor	a3, t3, s2
	seqz	a3, a3
	vx_pred_n	a3, s11
	bnez	a3, .LBB0_118
.LBB0_100:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a7, ra, s9
	vx_split	a3, a7
	fmv.w.x	fa3, s8
	bnez	a7, .LBB0_102
# %bb.101:                              #   in Loop: Header=BB0_100 Depth=2
	flw	fa3, -1152(t3)
	lw	a7, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a7)
	fmul.s	fa3, fa3, fa2
.LBB0_102:                              # %join_stub399
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	a3
	flw	fa2, 0(s0)
	fsub.s	fa3, fa3, fa2
	fmv.w.x	fa2, zero
	fle.s	a3, fa5, fa3
	fle.s	a7, fa3, fa2
	and	a7, a3, a7
	vx_split	a3, a7
	bnez	a7, .LBB0_98
# %bb.103:                              #   in Loop: Header=BB0_100 Depth=2
	feq.s	a7, fa3, fa3
	xori	a7, a7, 1
	vx_split	s1, a7
	bnez	a7, .LBB0_117
# %bb.104:                              #   in Loop: Header=BB0_100 Depth=2
	mv	a4, t2
	mv	t2, t1
	lui	a6, 258048
	lw	a7, 308(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a7)
	flt.s	t4, fa1, fa3
	vx_split	a7, t4
	lui	t1, 522240
	fmv.w.x	fa1, t1
	bnez	t4, .LBB0_116
# %bb.105:                              #   in Loop: Header=BB0_100 Depth=2
	lw	t1, 304(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(t1)
	flt.s	s2, fa3, fa1
	vx_split	t4, s2
	bnez	s2, .LBB0_115
# %bb.106:                              #   in Loop: Header=BB0_100 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a2)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	s2, fa0, fa1
	fmv.w.x	fa2, a6
	xor	s2, s2, zero
	snez	s2, s2
	vx_split	t1, s2
	fmv.s	fa0, fa2
	bnez	s2, .LBB0_108
# %bb.107:                              #   in Loop: Header=BB0_100 Depth=2
	lui	a6, 782336
	fmv.w.x	fa0, a6
.LBB0_108:                              #   in Loop: Header=BB0_100 Depth=2
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(a5)
	fcvt.w.s	s2, fa1, rtz
	fcvt.s.w	fa1, s2
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(a0)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(a1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s4)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t0)
	vx_join	t1
	slti	s8, s2, 128
	xori	s8, s8, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	t1, s8
	beqz	s8, .LBB0_110
# %bb.109:                              #   in Loop: Header=BB0_100 Depth=2
	lui	a6, 520192
	fmv.w.x	fa2, a6
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	lui	s8, 1046528
	j	.LBB0_114
.LBB0_110:                              #   in Loop: Header=BB0_100 Depth=2
	slti	s8, s2, -126
	slli	s2, s2, 23
	vx_split_n	a6, s8
	sw	a6, 80(sp)                      # 4-byte Folded Spill
	beqz	s8, .LBB0_112
# %bb.111:                              #   in Loop: Header=BB0_100 Depth=2
	lui	a6, 309248
	add	s2, s2, a6
	fmv.w.x	fa2, s2
	fmul.s	fa3, fa3, fa2
	lui	a6, 210944
	fmv.w.x	fa2, a6
	fmul.s	fa2, fa3, fa2
	j	.LBB0_113
.LBB0_112:                              #   in Loop: Header=BB0_100 Depth=2
	lui	a6, 260096
	add	s2, s2, a6
	fmv.w.x	fa2, s2
	fmul.s	fa2, fa3, fa2
.LBB0_113:                              # %join_stub385
                                        #   in Loop: Header=BB0_100 Depth=2
	lw	a6, 80(sp)                      # 4-byte Folded Reload
	vx_join	a6
	lui	s8, 1046528
.LBB0_114:                              # %join_stub386
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	t1
.LBB0_115:                              # %join_stub387
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	t4
	fmv.s	fa1, fa2
	lw	s2, 300(sp)                     # 4-byte Folded Reload
.LBB0_116:                              # %join_stub388
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	a7
	fmv.s	fa3, fa1
	lui	t4, 782336
	lui	a6, 258048
	mv	t1, t2
	mv	t2, a4
	lui	a4, 260096
.LBB0_117:                              # %join_stub389
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	s1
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
	lw	a0, 288(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	csrr	a0, tmask
	lw	ra, 260(sp)                     # 4-byte Folded Reload
	mv	a1, ra
	lw	s0, 140(sp)                     # 4-byte Folded Reload
	lw	s1, 136(sp)                     # 4-byte Folded Reload
	lw	s2, 116(sp)                     # 4-byte Folded Reload
	lw	a4, 100(sp)                     # 4-byte Folded Reload
	li	s4, 126
	lui	s6, 2048
	li	s7, 125
	li	s8, -1
	j	.LBB0_120
.LBB0_119:                              # %join_stub394
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a3
	slli	a7, a7, 5
	slli	a5, a5, 1
	add	a7, s10, a7
	add	a5, a7, a5
	sltiu	a3, a1, 1984
	addi	a1, a1, 64
	xori	a3, a3, 1
	sh	a2, 0(a5)
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_128
.LBB0_120:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a3, 0
	srli	a5, a1, 7
	andi	a7, a1, 127
	or	t3, a5, t6
	or	t0, a7, s5
	add	t3, t3, s3
	slti	a2, t3, 1024
	slti	t4, t0, 128
	and	t4, t4, a2
	vx_split_n	a2, t4
	beqz	t4, .LBB0_122
# %bb.121:                              #   in Loop: Header=BB0_120 Depth=2
	slli	t3, t3, 8
	add	t3, a4, t3
	slli	t0, t0, 1
	add	t0, t3, t0
	lh	a3, 0(t0)
.LBB0_122:                              # %join_stub397
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a2
	li	a2, 0
	slli	a7, a7, 5
	slli	t0, a5, 1
	addi	t3, a1, 16
	add	t4, s10, a7
	srli	a5, t3, 7
	andi	a7, t3, 127
	add	t4, t4, t0
	or	t3, a5, t6
	or	t0, a7, s5
	sh	a3, 0(t4)
	add	t3, t3, s3
	slti	a3, t3, 1024
	slti	t4, t0, 128
	and	t4, t4, a3
	vx_split_n	a3, t4
	beqz	t4, .LBB0_124
# %bb.123:                              #   in Loop: Header=BB0_120 Depth=2
	slli	t3, t3, 8
	slli	t0, t0, 1
	add	t0, a4, t0
	add	t0, t0, t3
	lh	a2, 0(t0)
.LBB0_124:                              # %join_stub396
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a3
	li	a3, 0
	slli	a7, a7, 5
	slli	t0, a5, 1
	addi	t3, a1, 32
	add	t4, s10, a7
	srli	a5, t3, 7
	andi	a7, t3, 127
	add	t4, t4, t0
	or	t3, a5, t6
	or	t0, a7, s5
	sh	a2, 0(t4)
	add	t3, t3, s3
	slti	a2, t3, 1024
	slti	t4, t0, 128
	and	t4, t4, a2
	vx_split_n	a2, t4
	beqz	t4, .LBB0_126
# %bb.125:                              #   in Loop: Header=BB0_120 Depth=2
	slli	t3, t3, 8
	slli	t0, t0, 1
	add	t0, a4, t0
	add	t0, t0, t3
	lh	a3, 0(t0)
.LBB0_126:                              # %join_stub395
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a2
	li	a2, 0
	slli	a7, a7, 5
	slli	t0, a5, 1
	addi	t3, a1, 48
	add	t4, s10, a7
	srli	a5, t3, 7
	andi	a7, t3, 127
	add	t4, t4, t0
	or	t3, a5, t6
	or	t0, a7, s5
	sh	a3, 0(t4)
	add	t3, t3, s3
	slti	a3, t3, 1024
	slti	t4, t0, 128
	and	t4, t4, a3
	vx_split_n	a3, t4
	beqz	t4, .LBB0_119
# %bb.127:                              #   in Loop: Header=BB0_120 Depth=2
	slli	t3, t3, 8
	slli	t0, t0, 1
	add	t0, a4, t0
	add	t0, t0, t3
	lh	a2, 0(t0)
	j	.LBB0_119
.LBB0_128:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	csrr	a0, tmask
	lw	a1, 284(sp)                     # 4-byte Folded Reload
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	lui	a4, 817152
	j	.LBB0_131
.LBB0_129:                              #   in Loop: Header=BB0_131 Depth=2
	slli	a7, t3, 18
	srli	a7, a7, 31
	add	t3, t3, s0
	add	a7, t3, a7
	srli	a7, a7, 13
	or	a3, a7, a3
.LBB0_130:                              # %join_stub393
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	a5
	sh	a3, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a3, a2, s2
	seqz	a3, a3
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_138
.LBB0_131:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a3, 0(a1)
	slli	a5, a3, 1
	srli	a3, a3, 31
	srli	t3, a5, 1
	slli	a3, a3, 15
	add	a5, t3, a4
	srli	a5, a5, 24
	sltiu	a7, a5, 15
	vx_split	a5, a7
	bnez	a7, .LBB0_129
# %bb.132:                              #   in Loop: Header=BB0_131 Depth=2
	sltu	t0, t3, s1
	vx_split	a7, t0
	bnez	t0, .LBB0_137
# %bb.133:                              #   in Loop: Header=BB0_131 Depth=2
	srli	t4, t3, 23
	sltiu	t5, t4, 113
	vx_split_n	t0, t5
	beqz	t5, .LBB0_135
# %bb.134:                              #   in Loop: Header=BB0_131 Depth=2
	sub	t5, s4, t4
	slli	t3, t3, 9
	sub	t4, s7, t4
	srli	t3, t3, 9
	sll	t4, s8, t4
	or	t3, t3, s6
	not	t4, t4
	add	t4, t3, t4
	srl	t3, t3, t5
	andi	t3, t3, 1
	add	t3, t4, t3
	srl	t3, t3, t5
	or	a3, t3, a3
	j	.LBB0_136
.LBB0_135:                              #   in Loop: Header=BB0_131 Depth=2
	lui	t4, 522240
	sltu	t4, t4, t3
	slli	t3, t3, 10
	srli	t3, t3, 23
	lw	t5, 268(sp)                     # 4-byte Folded Reload
	or	t3, t3, t5
	czero.eqz	t3, t3, t4
	lw	t5, 264(sp)                     # 4-byte Folded Reload
	czero.nez	t4, t5, t4
	or	a3, t4, a3
	or	a3, t3, a3
.LBB0_136:                              # %join_stub390
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	t0
.LBB0_137:                              # %join_stub391
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	a7
	j	.LBB0_130
.LBB0_138:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 132(sp)                     # 4-byte Folded Reload
	lw	a3, 296(sp)                     # 4-byte Folded Reload
	add	a0, a3, a0
	lw	a7, 276(sp)                     # 4-byte Folded Reload
	lw	a5, 272(sp)                     # 4-byte Folded Reload
	or	a1, a7, a5
	add	a2, a7, a5
	slli	a3, a3, 9
	slli	a5, a5, 1
	slli	a7, a7, 1
	slli	a1, a1, 1
	slli	t0, a2, 1
	#APP
	csrr	t3, ng
	#NO_APP
	lw	s4, 160(sp)                     # 4-byte Folded Reload
	add	a2, s4, a5
	slli	t4, a0, 2
	lw	s0, 156(sp)                     # 4-byte Folded Reload
	add	a5, s0, a5
	lw	a0, 280(sp)                     # 4-byte Folded Reload
	or	t5, a3, a0
	add	a0, a2, a7
	lw	a2, 164(sp)                     # 4-byte Folded Reload
	add	a2, a2, t4
	addi	a1, a1, 8
	addi	s7, t0, 64
	addi	s8, t0, 72
	add	a3, a5, a7
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	add	a5, a5, t5
	add	t0, s4, a1
	add	t5, s4, s7
	add	s4, s4, s8
	add	s6, s0, a1
	add	s7, s0, s7
	add	s8, s0, s8
	sub	s9, s10, t3
	li	s11, -16
	lui	a4, 512
	li	a7, 112
.LBB0_139:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a0)
	flw	fa5, 0(a2)
	flw	fa4, -1024(a5)
	flw	fa3, -1016(a5)
	flw	fa2, -1008(a5)
	flw	fa1, -1000(a5)
	flw	ft1, 0(a5)
	flw	ft3, 8(a5)
	flw	ft5, 16(a5)
	flw	ft7, 24(a5)
	flw	fa0, -992(a5)
	flw	fa7, -984(a5)
	flw	ft8, -976(a5)
	flw	ft9, -968(a5)
	flw	ft10, 32(a5)
	flw	ft11, 40(a5)
	flw	fs2, 48(a5)
	flw	fs3, 56(a5)
	flw	fs4, 8(a2)
	flw	fs9, 0(t0)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, fa7
	fmul.s	fa2, fa5, ft8
	fmul.s	fa4, fa5, ft9
	flw	fs10, 0(t5)
	flw	fs11, 0(s4)
	fmul.s	ft1, ft1, fs4
	fmul.s	ft3, fs4, ft3
	fmul.s	ft5, fs4, ft5
	fmul.s	ft7, fs4, ft7
	fmul.s	fs1, fs4, ft10
	fmul.s	fa1, fs4, ft11
	fmul.s	fa3, fs4, fs2
	fmul.s	fa5, fs4, fs3
	or	a1, s9, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fs8, 0(a3)
	flw	fs9, 0(s6)
	flw	fs10, 0(s7)
	flw	fs11, 0(s8)
	addi	a1, s9, 16
	or	a1, a1, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	fsw	ft0, -1024(a5)
	fsw	ft2, -1016(a5)
	fsw	ft4, -1008(a5)
	fsw	ft6, -1000(a5)
	fsw	ft1, 0(a5)
	fsw	ft3, 8(a5)
	fsw	ft5, 16(a5)
	fsw	ft7, 24(a5)
	fsw	fs0, -992(a5)
	fsw	fa0, -984(a5)
	fsw	fa2, -976(a5)
	fsw	fa4, -968(a5)
	fsw	fs1, 32(a5)
	fsw	fa1, 40(a5)
	fsw	fa3, 48(a5)
	fsw	fa5, 56(a5)
	addi	s11, s11, 16
	addi	s9, s9, 512
	addi	a5, a5, 64
	bltu	s11, a7, .LBB0_139
# %bb.140:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a1, 256(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	s9, 252(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(s9)
	lw	a0, 288(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 176(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	s11, 172(sp)                    # 4-byte Folded Reload
	flw	fa5, 0(s11)
	lw	a0, 292(sp)                     # 4-byte Folded Reload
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
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	lw	s2, 148(sp)                     # 4-byte Folded Reload
	lw	s6, 112(sp)                     # 4-byte Folded Reload
	lui	s7, 4096
	lui	t4, 782336
	beqz	a0, .LBB0_141
	j	.LBB0_4
.LBB0_141:                              # %.loopexit30.loopexit
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	a1, 8(sp)                       # 4-byte Folded Reload
	lw	t5, 4(sp)                       # 4-byte Folded Reload
	lw	a0, 0(sp)                       # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	j	.LBB0_143
.LBB0_142:
	slli	s5, s5, 7
.LBB0_143:                              # %.loopexit30
	slli	a0, a0, 16
	add	a0, a1, a0
	csrr	a1, tmask
	j	.LBB0_145
.LBB0_144:                              # %join_stub392
                                        #   in Loop: Header=BB0_145 Depth=1
	vx_join	a2
	sltiu	a2, ra, 2032
	addi	ra, ra, 16
	addi	t4, t4, 64
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_147
.LBB0_145:                              # =>This Inner Loop Header: Depth=1
	srli	a4, ra, 7
	andi	a2, ra, 127
	or	a5, a4, t3
	or	a3, a2, s5
	slti	a2, a5, 128
	slti	a6, a3, 128
	and	a6, a2, a6
	vx_split_n	a2, a6
	beqz	a6, .LBB0_144
# %bb.146:                              #   in Loop: Header=BB0_145 Depth=1
	slli	a4, a4, 2
	slli	a5, a5, 9
	add	a4, t5, a4
	flw	fa5, 0(t4)
	flw	fa4, 0(a4)
	add	a5, a0, a5
	slli	a3, a3, 2
	add	a3, a5, a3
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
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
