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
	addi	sp, sp, -528
	sw	ra, 524(sp)                     # 4-byte Folded Spill
	sw	a0, 360(sp)
	lw	t6, 0(a0)
	lw	a4, 8(a0)
	lw	a6, 16(a0)
	lw	a5, 24(a0)
	sw	t6, 356(sp)
	sw	a4, 352(sp)
	sw	a6, 348(sp)
	sw	a5, 344(sp)
	#APP
	csrr	a3, 3286
	#NO_APP
	sw	a3, 340(sp)
	#APP
	csrr	s1, 3287
	#NO_APP
	sw	s1, 336(sp)
	#APP
	csrr	s8, 3288
	#NO_APP
	sw	s8, 332(sp)
	#APP
	csrr	s5, 3283
	#NO_APP
	#APP
	csrr	a1, 3295
	#NO_APP
	li	a2, 2047
	slli	s4, s5, 2
	sub	a7, a2, s5
	add	a2, a1, s4
	srli	a7, a7, 4
	add	t0, s4, a1
	slli	a7, a7, 6
	add	a7, a7, t0
	addi	a7, a7, 64
	csrr	t0, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	addi	a2, a2, 64
	xor	t1, a2, a7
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
	add	t0, a1, s4
	lui	t3, 2
	lui	a0, 1046528
	add	a7, t0, t3
	addi	a2, t3, 64
	add	t4, a1, a2
	add	a2, t4, s4
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	sw	a7, 308(sp)                     # 4-byte Folded Spill
	sw	a0, 0(a7)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	sw	a2, 260(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	slli	t5, a3, 4
	addi	a7, t5, 16
	bgtz	a7, .LBB0_3
	j	.LBB0_142
.LBB0_3:
	sw	t4, 8(sp)                       # 4-byte Folded Spill
	sw	a5, 12(sp)                      # 4-byte Folded Spill
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	sw	t5, 20(sp)                      # 4-byte Folded Spill
	li	s0, 0
	slti	t0, a7, 1024
	li	a0, 1024
	lui	a2, 3
	srli	t5, a3, 28
	sw	t6, 328(sp)                     # 4-byte Folded Spill
	srli	t6, s1, 22
	sw	s1, 24(sp)                      # 4-byte Folded Spill
	slli	s1, s1, 18
	slli	s2, a3, 12
	slli	a5, s5, 6
	sw	a5, 316(sp)                     # 4-byte Folded Spill
	czero.nez	a0, a0, t0
	sw	a0, 312(sp)                     # 4-byte Folded Spill
	czero.eqz	a7, a7, t0
	add	t5, t6, t5
	sw	t5, 304(sp)                     # 4-byte Folded Spill
	add	s1, s1, s2
	sw	s1, 324(sp)                     # 4-byte Folded Spill
	add	t0, a1, a5
	addi	t5, a2, 132
	addi	t6, a2, 136
	addi	s1, a2, 140
	addi	s2, a2, 144
	sw	s5, 264(sp)                     # 4-byte Folded Spill
	addi	s5, a2, 148
	addi	s6, a2, 152
	addi	s7, a2, 156
	addi	s9, a2, 160
	addi	s10, a2, 164
	addi	s11, a2, 168
	addi	ra, a2, 172
	sw	s8, 320(sp)                     # 4-byte Folded Spill
	addi	s8, a2, 176
	addi	a5, a2, 180
	addi	a0, a2, 184
	addi	t4, a2, 188
	addi	s3, a2, 1280
	lw	a3, 312(sp)                     # 4-byte Folded Reload
	or	a3, a7, a3
	sw	a3, 256(sp)                     # 4-byte Folded Spill
	addi	a3, a2, 1284
	add	t5, t0, t5
	sw	t5, 104(sp)                     # 4-byte Folded Spill
	add	t6, t0, t6
	sw	t6, 84(sp)                      # 4-byte Folded Spill
	add	s1, t0, s1
	sw	s1, 80(sp)                      # 4-byte Folded Spill
	add	s2, t0, s2
	sw	s2, 76(sp)                      # 4-byte Folded Spill
	add	s5, t0, s5
	sw	s5, 72(sp)                      # 4-byte Folded Spill
	lw	s5, 264(sp)                     # 4-byte Folded Reload
	add	s6, t0, s6
	sw	s6, 68(sp)                      # 4-byte Folded Spill
	add	s7, t0, s7
	sw	s7, 64(sp)                      # 4-byte Folded Spill
	add	s9, t0, s9
	sw	s9, 60(sp)                      # 4-byte Folded Spill
	add	s10, t0, s10
	sw	s10, 56(sp)                     # 4-byte Folded Spill
	add	s11, t0, s11
	sw	s11, 52(sp)                     # 4-byte Folded Spill
	add	ra, t0, ra
	sw	ra, 48(sp)                      # 4-byte Folded Spill
	add	s8, t0, s8
	sw	s8, 44(sp)                      # 4-byte Folded Spill
	add	a5, t0, a5
	sw	a5, 40(sp)                      # 4-byte Folded Spill
	add	a0, t0, a0
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	add	t4, t0, t4
	sw	t4, 32(sp)                      # 4-byte Folded Spill
	add	s3, t0, s3
	sw	s3, 252(sp)                     # 4-byte Folded Spill
	lui	s3, 1046528
	add	a3, t0, a3
	sw	a3, 248(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1288
	add	a0, t0, a0
	sw	a0, 244(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1292
	add	a0, t0, a0
	sw	a0, 240(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1296
	add	a0, t0, a0
	sw	a0, 236(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1300
	add	a0, t0, a0
	sw	a0, 232(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1304
	add	a0, t0, a0
	sw	a0, 228(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1308
	add	a0, t0, a0
	sw	a0, 224(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1312
	add	a0, t0, a0
	sw	a0, 220(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1316
	add	a0, t0, a0
	sw	a0, 216(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1320
	add	a0, t0, a0
	sw	a0, 212(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1324
	add	a0, t0, a0
	sw	a0, 208(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1328
	add	a0, t0, a0
	sw	a0, 204(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1332
	add	a0, t0, a0
	sw	a0, 200(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1336
	add	a0, t0, a0
	sw	a0, 196(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1340
	add	a0, t0, a0
	sw	a0, 192(sp)                     # 4-byte Folded Spill
	lw	s6, 24(sp)                      # 4-byte Folded Reload
	slli	s6, s6, 10
	lw	s7, 20(sp)                      # 4-byte Folded Reload
	add	t0, s6, s7
	sltu	a0, t0, s6
	lw	a7, 304(sp)                     # 4-byte Folded Reload
	add	a7, a7, a0
	slli	a0, s5, 4
	andi	a5, a0, 192
	addi	a0, a2, 128
	add	a0, a1, a0
	slli	a3, a5, 2
	add	a3, a0, a3
	sw	a3, 188(sp)                     # 4-byte Folded Spill
	lw	a3, 316(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	slli	a0, s5, 1
	add	t5, a0, a1
	add	a0, a1, s4
	lui	t4, 4
	addi	a3, t4, -1792
	add	a3, a0, a3
	sw	a3, 304(sp)                     # 4-byte Folded Spill
	addi	a3, t4, -1216
	add	a3, a0, a3
	sw	a3, 184(sp)                     # 4-byte Folded Spill
	addi	a3, a2, 1152
	add	ra, a0, a3
	srli	t6, s5, 4
	slli	a0, t6, 2
	add	a0, a0, a1
	add	a0, a0, a3
	sw	a0, 176(sp)                     # 4-byte Folded Spill
	add	a0, t5, a3
	addi	a3, t3, 128
	add	t5, t5, a3
	add	a3, a1, a3
	addi	a2, a2, 1216
	slli	s1, s5, 28
	srli	s1, s1, 30
	add	s2, a1, a2
	slli	a5, a5, 1
	add	a5, a1, a5
	slli	a2, s1, 11
	add	a1, a2, a1
	addi	a2, t3, -15
	sltu	a2, t0, a2
	czero.nez	a2, a2, a7
	addi	a7, t4, -1728
	addi	t4, t4, -1712
	add	a7, a5, a7
	sw	a7, 168(sp)                     # 4-byte Folded Spill
	add	a5, a5, t4
	sw	a5, 164(sp)                     # 4-byte Folded Spill
	slli	s1, s1, 10
	lw	a7, 324(sp)                     # 4-byte Folded Reload
	or	a5, a7, s1
	lw	t4, 328(sp)                     # 4-byte Folded Reload
	add	a7, a7, t4
	andi	a7, a7, 3
	seqz	a7, a7
	and	a2, a2, a7
	sw	a2, 160(sp)                     # 4-byte Folded Spill
	lw	s8, 320(sp)                     # 4-byte Folded Reload
	slli	s8, s8, 7
	add	a7, t4, a5
	andi	s10, t4, 3
	fmv.w.x	fa6, zero
	add	t6, t6, s7
	sw	t6, 152(sp)                     # 4-byte Folded Spill
	li	a2, 255
	sub	a2, a2, s5
	lui	a5, 32769
	addi	a5, a5, -1
	sw	a5, 148(sp)                     # 4-byte Folded Spill
	lui	a5, 208896
	addi	a5, a5, 1
	sw	a5, 144(sp)                     # 4-byte Folded Spill
	lui	a5, 8
	addi	a5, a5, -512
	sw	a5, 284(sp)                     # 4-byte Folded Spill
	li	a5, 31
	slli	a5, a5, 10
	sw	a5, 280(sp)                     # 4-byte Folded Spill
	andi	a5, s5, 12
	sw	a5, 140(sp)                     # 4-byte Folded Spill
	or	a5, t0, a5
	sw	a5, 96(sp)                      # 4-byte Folded Spill
	srli	a2, a2, 4
	sw	s2, 172(sp)                     # 4-byte Folded Spill
	add	s4, s2, s4
	addi	a5, t5, 96
	sw	a5, 136(sp)                     # 4-byte Folded Spill
	slli	a5, a2, 5
	add	a5, a0, a5
	addi	a0, a0, 1216
	sw	a0, 132(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 6
	addi	a0, a1, 1024
	sw	a0, 128(sp)                     # 4-byte Folded Spill
	add	a2, ra, a2
	addi	a0, a2, 192
	sw	a0, 324(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 1248
	sw	a0, 124(sp)                     # 4-byte Folded Spill
	or	a0, s5, s7
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	lui	t6, 4096
	li	s1, 120
	addi	a0, ra, 128
	sw	a0, 300(sp)                     # 4-byte Folded Spill
	sw	a7, 100(sp)                     # 4-byte Folded Spill
	addi	a0, a7, 520
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	sw	ra, 180(sp)                     # 4-byte Folded Spill
	sw	s10, 156(sp)                    # 4-byte Folded Spill
	sw	s4, 276(sp)                     # 4-byte Folded Spill
	sw	a4, 112(sp)                     # 4-byte Folded Spill
	sw	a6, 108(sp)                     # 4-byte Folded Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_100 Depth 2
                                        #     Child Loop BB0_120 Depth 2
                                        #     Child Loop BB0_131 Depth 2
                                        #     Child Loop BB0_139 Depth 2
	csrr	a0, tmask
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	mv	a2, s5
	j	.LBB0_6
.LBB0_5:                                # %join_stub417
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a5
	sh	a7, 0(a1)
	sltiu	a5, a2, 1984
	addi	a2, a2, 64
	addi	a1, a1, 128
	xori	a5, a5, 1
	vx_pred_n	a5, a0
	bnez	a5, .LBB0_14
.LBB0_6:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a5, 0
	srli	a7, a2, 7
	or	t0, a7, s0
	add	t0, t0, s6
	slt	t4, t0, t3
	vx_split_n	a7, t4
	beqz	t4, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	slli	t0, t0, 8
	andi	a5, a2, 127
	add	t0, a4, t0
	slli	a5, a5, 1
	add	a5, t0, a5
	lh	a5, 0(a5)
.LBB0_8:                                # %join_stub420
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a7
	li	a7, 0
	sh	a5, -96(a1)
	addi	t0, a2, 16
	srli	a5, t0, 7
	or	a5, a5, s0
	add	t4, a5, s6
	slt	t5, t4, t3
	vx_split_n	a5, t5
	beqz	t5, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=2
	slli	t4, t4, 8
	andi	a7, t0, 127
	slli	a7, a7, 1
	add	a7, a4, a7
	add	a7, a7, t4
	lh	a7, 0(a7)
.LBB0_10:                               # %join_stub419
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a5
	li	a5, 0
	sh	a7, -64(a1)
	addi	t0, a2, 32
	srli	a7, t0, 7
	or	t4, a7, s0
	add	t4, t4, s6
	slt	t5, t4, t3
	vx_split_n	a7, t5
	beqz	t5, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=2
	slli	t4, t4, 8
	andi	a5, t0, 127
	slli	a5, a5, 1
	add	a5, a4, a5
	add	a5, a5, t4
	lh	a5, 0(a5)
.LBB0_12:                               # %join_stub418
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a7
	li	a7, 0
	sh	a5, -32(a1)
	addi	t0, a2, 48
	srli	a5, t0, 7
	or	a5, a5, s0
	add	t4, a5, s6
	slt	t5, t4, t3
	vx_split_n	a5, t5
	beqz	t5, .LBB0_5
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=2
	slli	t4, t4, 8
	andi	a7, t0, 127
	slli	a7, a7, 1
	add	a7, a4, a7
	add	a7, a7, t4
	lh	a7, 0(a7)
	j	.LBB0_5
.LBB0_14:                               #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	#APP
	csrr	s11, tid
	#NO_APP
	#APP
	csrr	a5, ng
	#NO_APP
	srli	t5, s11, 1
	andi	s2, s11, 1
	slli	a1, t5, 8
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	sw	t5, 312(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_17
# %bb.15:                               #   in Loop: Header=BB0_4 Depth=1
	sub	a0, a3, a5
	slli	a5, s2, 2
	or	a1, a1, a5
	lw	a7, 92(sp)                      # 4-byte Folded Reload
	add	a7, a7, a1
	li	t4, -8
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
	lw	t0, 324(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -520(a7)
	flw	fs9, -512(a7)
	flw	fs10, -8(a7)
	flw	fs11, 0(a7)
	or	a1, a0, t6
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	t4, t4, 8
	addi	a0, a0, 16
	addi	a7, a7, 16
	bltu	t4, s1, .LBB0_16
	j	.LBB0_48
.LBB0_17:                               #   in Loop: Header=BB0_4 Depth=1
	li	a2, 120
	lui	s4, 4096
	lw	a7, 96(sp)                      # 4-byte Folded Reload
	add	a7, a7, t5
	sub	t6, a3, a5
	sw	s2, 328(sp)                     # 4-byte Folded Spill
	slli	a5, s2, 2
	fmv.w.x	fa1, zero
	addi	s2, a7, 2
	or	a1, a1, a5
	lw	s7, 100(sp)                     # 4-byte Folded Reload
	add	s7, s7, a1
	li	s9, -8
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
.LBB0_18:                               # %join_stub375
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s1
	or	a1, t5, t4
	fmv.w.x	fs11, a1
.LBB0_19:                               # %join_stub376
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t0
	add	a1, t6, a0
	or	a1, a1, s4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	s9, s9, 8
	addi	a0, a0, 16
	bgeu	s9, a2, .LBB0_47
.LBB0_20:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t0, 0
	slt	a5, a7, t3
	vx_split_n	t4, a5
	add	a1, s7, a0
	beqz	a5, .LBB0_23
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s10, .LBB0_26
# %bb.22:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t0, 0(a1)
.LBB0_23:                               #   in Loop: Header=BB0_20 Depth=2
	li	t5, 0
	vx_split_n	s1, a5
	beqz	a5, .LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t5, 2(a1)
	slli	t5, t5, 16
.LBB0_25:                               # %join_stub
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s1
	or	t0, t5, t0
	fmv.w.x	fs8, t0
	j	.LBB0_27
.LBB0_26:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs8, 0(a1)
.LBB0_27:                               # %join_stub379
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t4
	li	t4, 0
	vx_split_n	t0, a5
	beqz	a5, .LBB0_30
# %bb.28:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s10, .LBB0_33
# %bb.29:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t4, 8(a1)
.LBB0_30:                               #   in Loop: Header=BB0_20 Depth=2
	li	t5, 0
	vx_split_n	s1, a5
	beqz	a5, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t5, 10(a1)
	slli	t5, t5, 16
.LBB0_32:                               # %join_stub373
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s1
	or	a5, t5, t4
	fmv.w.x	fs9, a5
	j	.LBB0_34
.LBB0_33:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs9, 8(a1)
.LBB0_34:                               # %join_stub378
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t0
	li	t4, 0
	slt	a5, s2, t3
	vx_split_n	t0, a5
	beqz	a5, .LBB0_37
# %bb.35:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s10, .LBB0_40
# %bb.36:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t4, 512(a1)
.LBB0_37:                               #   in Loop: Header=BB0_20 Depth=2
	li	t5, 0
	vx_split_n	s1, a5
	beqz	a5, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t5, 514(a1)
	slli	t5, t5, 16
.LBB0_39:                               # %join_stub374
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s1
	or	t4, t5, t4
	fmv.w.x	fs10, t4
	j	.LBB0_41
.LBB0_40:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs10, 512(a1)
.LBB0_41:                               # %join_stub377
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t0
	li	t4, 0
	vx_split_n	t0, a5
	beqz	a5, .LBB0_44
# %bb.42:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s10, .LBB0_46
# %bb.43:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t4, 520(a1)
.LBB0_44:                               #   in Loop: Header=BB0_20 Depth=2
	li	t5, 0
	vx_split_n	s1, a5
	beqz	a5, .LBB0_18
# %bb.45:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t5, 522(a1)
	slli	t5, t5, 16
	j	.LBB0_18
.LBB0_46:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs11, 520(a1)
	j	.LBB0_19
.LBB0_47:                               # %.loopexit.loopexit335
                                        #   in Loop: Header=BB0_4 Depth=1
	lw	t0, 324(sp)                     # 4-byte Folded Reload
	lw	t5, 312(sp)                     # 4-byte Folded Reload
	lw	s4, 276(sp)                     # 4-byte Folded Reload
	lw	s2, 328(sp)                     # 4-byte Folded Reload
.LBB0_48:                               # %.loopexit
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a0, t5, 6
	slli	a2, s2, 2
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	sw	a2, 296(sp)                     # 4-byte Folded Spill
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
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	slt	a1, a2, s0
	vx_split	a0, a1
	fmv.w.x	fa5, s3
.Lpcrel_hi0:
	auipc	a5, %pcrel_hi(.LCPI0_0)
	sw	a5, 328(sp)                     # 4-byte Folded Spill
	bnez	a1, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa4
.LBB0_50:                               # %join_stub416
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	s11, s11, 1
	slli	t5, t5, 4
	sw	t5, 292(sp)                     # 4-byte Folded Spill
	andi	a1, s11, 2
	sw	a1, 288(sp)                     # 4-byte Folded Spill
	vx_join	a0
	lui	t4, 260096
	slt	a1, s0, a2
	vx_split_n	a0, a1
	fmv.w.x	fa3, s3
	beqz	a1, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa4, fa3
.LBB0_52:                               # %join_stub415
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	addi	a0, s0, 2
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s3
	bnez	a1, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_54:                               # %join_stub414
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, s0, 3
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s3
	bnez	a1, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_56:                               # %join_stub413
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 4
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s3
	bnez	a1, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_58:                               # %join_stub412
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 5
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s3
	bnez	a1, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_60:                               # %join_stub411
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 6
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s3
	bnez	a1, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_62:                               # %join_stub410
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 7
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s3
	bnez	a1, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_64:                               # %join_stub409
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 8
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s3
	bnez	a1, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_66:                               # %join_stub408
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 9
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s3
	bnez	a1, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_68:                               # %join_stub407
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 10
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s3
	bnez	a1, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_70:                               # %join_stub406
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 11
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s3
	bnez	a1, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_72:                               # %join_stub405
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 12
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s3
	bnez	a1, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_74:                               # %join_stub404
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 13
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa5, s3
	bnez	a1, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_76:                               # %join_stub403
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 14
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s3
	bnez	a1, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_78:                               # %join_stub402
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, s0, 15
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s3
	bnez	a1, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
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
	sw	a0, 320(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 316(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	s9, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	s10, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	a7, %pcrel_hi(.LCPI0_5)
	fsw	fa4, 0(ra)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a1, 308(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa3, 0(ra)
.Lpcrel_hi6:
	auipc	s7, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	a0, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	s11, %pcrel_hi(.LCPI0_8)
	fmax.s	fa4, fa4, fa3
	fsw	fa4, 0(ra)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fa4, 0(a1)
	flw	fa3, 0(ra)
.Lpcrel_hi9:
	auipc	s2, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	ra, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	t6, %pcrel_hi(.LCPI0_11)
	fsub.s	fa3, fa4, fa3
	fle.s	a1, fa5, fa3
	fle.s	a2, fa3, fa2
	and	a1, a1, a2
	vx_split_n	a2, a1
	fmv.w.x	fa4, t4
	beqz	a1, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 782336
	fmv.w.x	fa2, a1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(s9)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s10)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(a7)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s7)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(a0)
	fcvt.w.s	a1, fa2, rtz
	fcvt.s.w	fa2, a1
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s11)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(s2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(ra)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(t6)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	a5, 258048
	fmv.w.x	fa1, a5
	slli	a1, a1, 23
	add	a1, a1, t4
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a1
	fmul.s	fa3, fa3, fa2
	j	.LBB0_97
.LBB0_82:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a4, 260096
	feq.s	a1, fa3, fa3
	xori	a1, a1, 1
	vx_split	t4, a1
	bnez	a1, .LBB0_96
# %bb.83:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 320(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a1)
	lui	a1, 522240
	fmv.w.x	fa1, a1
	flt.s	a1, fa0, fa3
	vx_split	t0, a1
	bnez	a1, .LBB0_95
# %bb.84:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 316(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a1)
	flt.s	a1, fa3, fa1
	vx_split	t5, a1
	bnez	a1, .LBB0_94
# %bb.85:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(s9)
	lui	a1, 258048
	fmv.w.x	fa2, a1
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	a1, fa0, fa1
	xor	a1, a1, zero
	snez	a1, a1
	vx_split	a5, a1
	fmv.s	fa0, fa2
	bnez	a1, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 782336
	fmv.w.x	fa0, a1
.LBB0_87:                               #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s10)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(a7)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(a0)
	fcvt.w.s	s1, fa1, rtz
	fcvt.s.w	fa1, s1
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s11)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(s2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(ra)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t6)
	vx_join	a5
	slti	a1, s1, 128
	xori	a1, a1, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	a5, a1
	beqz	a1, .LBB0_89
# %bb.88:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 520192
	fmv.w.x	fa2, a1
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	j	.LBB0_93
.LBB0_89:                               #   in Loop: Header=BB0_4 Depth=1
	slti	s3, s1, -126
	slli	s1, s1, 23
	vx_split_n	a1, s3
	beqz	s3, .LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a4, 309248
	add	s1, s1, a4
	fmv.w.x	fa2, s1
	fmul.s	fa3, fa3, fa2
	lui	a4, 210944
	fmv.w.x	fa2, a4
	fmul.s	fa2, fa3, fa2
	lui	s3, 1046528
	j	.LBB0_92
.LBB0_91:                               #   in Loop: Header=BB0_4 Depth=1
	add	s1, s1, a4
	fmv.w.x	fa2, s1
	fmul.s	fa2, fa3, fa2
	lui	s3, 1046528
.LBB0_92:                               # %join_stub380
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a1
.LBB0_93:                               # %join_stub381
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a5
.LBB0_94:                               # %join_stub382
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t5
	fmv.s	fa1, fa2
.LBB0_95:                               # %join_stub383
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t0
	fmv.s	fa3, fa1
	lw	t0, 324(sp)                     # 4-byte Folded Reload
.LBB0_96:                               # %join_stub384
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t4
.LBB0_97:                               # %join_stub400
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	a4, 260096
	vx_join	a2
	fsw	fa3, 0(s4)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	or	t5, s0, s5
	csrr	s4, tmask
	lw	s5, 152(sp)                     # 4-byte Folded Reload
	lw	t4, 176(sp)                     # 4-byte Folded Reload
	lw	a2, 300(sp)                     # 4-byte Folded Reload
	j	.LBB0_100
.LBB0_98:                               #   in Loop: Header=BB0_100 Depth=2
	lui	a1, 782336
	fmv.w.x	fa2, a1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(s9)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s10)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(a7)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s7)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(a0)
	fcvt.w.s	a1, fa2, rtz
	fcvt.s.w	fa2, a1
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s11)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(s2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(ra)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(t6)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	a5, 258048
	fmv.w.x	fa1, a5
	slli	a1, a1, 23
	add	a1, a1, a4
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a1
	fmul.s	fa3, fa3, fa2
.LBB0_99:                               # %join_stub398
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	s1
	fsw	fa3, 0(a2)
	addi	a2, a2, 64
	addi	t4, t4, 4
	addi	s5, s5, 1
	xor	a1, a2, t0
	seqz	a1, a1
	vx_pred_n	a1, s4
	bnez	a1, .LBB0_118
.LBB0_100:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a5, s5, t5
	vx_split	a1, a5
	fmv.w.x	fa3, s3
	bnez	a5, .LBB0_102
# %bb.101:                              #   in Loop: Header=BB0_100 Depth=2
	flw	fa3, -1152(a2)
	lw	a5, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a5)
	fmul.s	fa3, fa3, fa2
.LBB0_102:                              # %join_stub399
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	a1
	flw	fa2, 0(t4)
	fsub.s	fa3, fa3, fa2
	fmv.w.x	fa2, zero
	fle.s	a1, fa5, fa3
	fle.s	a5, fa3, fa2
	and	a1, a1, a5
	vx_split	s1, a1
	bnez	a1, .LBB0_98
# %bb.103:                              #   in Loop: Header=BB0_100 Depth=2
	feq.s	a1, fa3, fa3
	xori	a1, a1, 1
	vx_split	t0, a1
	bnez	a1, .LBB0_117
# %bb.104:                              #   in Loop: Header=BB0_100 Depth=2
	lw	a1, 320(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a1, fa1, fa3
	vx_split	s3, a1
	lui	a5, 522240
	fmv.w.x	fa1, a5
	bnez	a1, .LBB0_116
# %bb.105:                              #   in Loop: Header=BB0_100 Depth=2
	lw	a1, 316(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a1)
	flt.s	a1, fa3, fa1
	vx_split	a5, a1
	bnez	a1, .LBB0_115
# %bb.106:                              #   in Loop: Header=BB0_100 Depth=2
	sw	a5, 272(sp)                     # 4-byte Folded Spill
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(s9)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a1, fa0, fa1
	lui	a5, 258048
	fmv.w.x	fa2, a5
	xor	a1, a1, zero
	snez	a1, a1
	vx_split	a5, a1
	fmv.s	fa0, fa2
	bnez	a1, .LBB0_108
# %bb.107:                              #   in Loop: Header=BB0_100 Depth=2
	lui	a1, 782336
	fmv.w.x	fa0, a1
.LBB0_108:                              #   in Loop: Header=BB0_100 Depth=2
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s10)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(a7)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(s7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(a0)
	fcvt.w.s	a1, fa1, rtz
	fcvt.s.w	fa1, a1
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s11)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(s2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(ra)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t6)
	vx_join	a5
	slti	a5, a1, 128
	xori	a5, a5, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	a6, a5
	sw	a6, 268(sp)                     # 4-byte Folded Spill
	beqz	a5, .LBB0_110
# %bb.109:                              #   in Loop: Header=BB0_100 Depth=2
	lui	a1, 520192
	fmv.w.x	fa2, a1
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	lw	a5, 272(sp)                     # 4-byte Folded Reload
	lw	a6, 108(sp)                     # 4-byte Folded Reload
	j	.LBB0_114
.LBB0_110:                              #   in Loop: Header=BB0_100 Depth=2
	slti	a5, a1, -126
	slli	a1, a1, 23
	vx_split_n	a6, a5
	sw	a6, 88(sp)                      # 4-byte Folded Spill
	beqz	a5, .LBB0_112
# %bb.111:                              #   in Loop: Header=BB0_100 Depth=2
	lui	a5, 309248
	add	a1, a1, a5
	fmv.w.x	fa2, a1
	fmul.s	fa3, fa3, fa2
	lui	a1, 210944
	fmv.w.x	fa2, a1
	fmul.s	fa2, fa3, fa2
	lw	a5, 272(sp)                     # 4-byte Folded Reload
	lw	a6, 108(sp)                     # 4-byte Folded Reload
	j	.LBB0_113
.LBB0_112:                              #   in Loop: Header=BB0_100 Depth=2
	add	a1, a1, a4
	fmv.w.x	fa2, a1
	fmul.s	fa2, fa3, fa2
	lw	a5, 272(sp)                     # 4-byte Folded Reload
	lw	a6, 108(sp)                     # 4-byte Folded Reload
.LBB0_113:                              # %join_stub385
                                        #   in Loop: Header=BB0_100 Depth=2
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	vx_join	a1
.LBB0_114:                              # %join_stub386
                                        #   in Loop: Header=BB0_100 Depth=2
	lw	a1, 268(sp)                     # 4-byte Folded Reload
	vx_join	a1
.LBB0_115:                              # %join_stub387
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	a5
	fmv.s	fa1, fa2
.LBB0_116:                              # %join_stub388
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	s3
	fmv.s	fa3, fa1
	lui	s3, 1046528
.LBB0_117:                              # %join_stub389
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	t0
	lw	t0, 324(sp)                     # 4-byte Folded Reload
	j	.LBB0_99
.LBB0_118:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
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
	lw	a0, 304(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	csrr	a0, tmask
	lw	s5, 264(sp)                     # 4-byte Folded Reload
	mv	a1, s5
	lw	s2, 148(sp)                     # 4-byte Folded Reload
	lw	s4, 144(sp)                     # 4-byte Folded Reload
	lw	s7, 124(sp)                     # 4-byte Folded Reload
	lw	a4, 112(sp)                     # 4-byte Folded Reload
	lui	s9, 817152
	li	s10, 126
	li	ra, 125
	j	.LBB0_120
.LBB0_119:                              # %join_stub394
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a5
	slli	t0, t0, 5
	slli	a7, a7, 1
	add	t0, a3, t0
	add	a7, t0, a7
	sltiu	a5, a1, 1984
	addi	a1, a1, 64
	xori	a5, a5, 1
	sh	a2, 0(a7)
	vx_pred_n	a5, a0
	bnez	a5, .LBB0_128
.LBB0_120:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a5, 0
	srli	a7, a1, 7
	andi	t0, a1, 127
	or	t5, a7, s0
	or	t4, t0, s8
	add	t5, t5, s6
	slt	a2, t5, t3
	slti	t6, t4, 128
	and	t6, t6, a2
	vx_split_n	a2, t6
	beqz	t6, .LBB0_122
# %bb.121:                              #   in Loop: Header=BB0_120 Depth=2
	slli	t5, t5, 8
	add	t5, a6, t5
	slli	t4, t4, 1
	add	t4, t5, t4
	lh	a5, 0(t4)
.LBB0_122:                              # %join_stub397
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a2
	li	a2, 0
	slli	t0, t0, 5
	slli	t4, a7, 1
	addi	t5, a1, 16
	add	t6, a3, t0
	srli	a7, t5, 7
	andi	t0, t5, 127
	add	t6, t6, t4
	or	t5, a7, s0
	or	t4, t0, s8
	sh	a5, 0(t6)
	add	t5, t5, s6
	slt	a5, t5, t3
	slti	t6, t4, 128
	and	t6, t6, a5
	vx_split_n	a5, t6
	beqz	t6, .LBB0_124
# %bb.123:                              #   in Loop: Header=BB0_120 Depth=2
	slli	t5, t5, 8
	slli	t4, t4, 1
	add	t4, a6, t4
	add	t4, t4, t5
	lh	a2, 0(t4)
.LBB0_124:                              # %join_stub396
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a5
	li	a5, 0
	slli	t0, t0, 5
	slli	t4, a7, 1
	addi	t5, a1, 32
	add	t6, a3, t0
	srli	a7, t5, 7
	andi	t0, t5, 127
	add	t6, t6, t4
	or	t5, a7, s0
	or	t4, t0, s8
	sh	a2, 0(t6)
	add	t5, t5, s6
	slt	a2, t5, t3
	slti	t6, t4, 128
	and	t6, t6, a2
	vx_split_n	a2, t6
	beqz	t6, .LBB0_126
# %bb.125:                              #   in Loop: Header=BB0_120 Depth=2
	slli	t5, t5, 8
	slli	t4, t4, 1
	add	t4, a6, t4
	add	t4, t4, t5
	lh	a5, 0(t4)
.LBB0_126:                              # %join_stub395
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a2
	li	a2, 0
	slli	t0, t0, 5
	slli	t4, a7, 1
	addi	t5, a1, 48
	add	t6, a3, t0
	srli	a7, t5, 7
	andi	t0, t5, 127
	add	t6, t6, t4
	or	t5, a7, s0
	or	t4, t0, s8
	sh	a5, 0(t6)
	add	t5, t5, s6
	slt	a5, t5, t3
	slti	t6, t4, 128
	and	t6, t6, a5
	vx_split_n	a5, t6
	beqz	t6, .LBB0_119
# %bb.127:                              #   in Loop: Header=BB0_120 Depth=2
	slli	t5, t5, 8
	slli	t4, t4, 1
	add	t4, a6, t4
	add	t4, t4, t5
	lh	a2, 0(t4)
	j	.LBB0_119
.LBB0_128:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	csrr	a0, tmask
	lw	a1, 300(sp)                     # 4-byte Folded Reload
	lw	a2, 132(sp)                     # 4-byte Folded Reload
	j	.LBB0_131
.LBB0_129:                              #   in Loop: Header=BB0_131 Depth=2
	slli	t0, t5, 18
	srli	t0, t0, 31
	add	t5, t5, s2
	add	t0, t5, t0
	srli	t0, t0, 13
	or	a5, t0, a5
.LBB0_130:                              # %join_stub393
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	a7
	sh	a5, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a5, a2, s7
	seqz	a5, a5
	vx_pred_n	a5, a0
	bnez	a5, .LBB0_138
.LBB0_131:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a5, 0(a1)
	slli	a7, a5, 1
	srli	a5, a5, 31
	srli	t5, a7, 1
	slli	a5, a5, 15
	add	a7, t5, s9
	srli	a7, a7, 24
	sltiu	t0, a7, 15
	vx_split	a7, t0
	bnez	t0, .LBB0_129
# %bb.132:                              #   in Loop: Header=BB0_131 Depth=2
	sltu	t4, t5, s4
	vx_split	t0, t4
	bnez	t4, .LBB0_137
# %bb.133:                              #   in Loop: Header=BB0_131 Depth=2
	srli	t6, t5, 23
	sltiu	s1, t6, 113
	vx_split_n	t4, s1
	beqz	s1, .LBB0_135
# %bb.134:                              #   in Loop: Header=BB0_131 Depth=2
	sub	s1, s10, t6
	slli	t5, t5, 9
	sub	t6, ra, t6
	srli	t5, t5, 9
	li	s11, -1
	sll	t6, s11, t6
	lui	s11, 2048
	or	t5, t5, s11
	not	t6, t6
	add	t6, t5, t6
	srl	t5, t5, s1
	andi	t5, t5, 1
	add	t5, t6, t5
	srl	t5, t5, s1
	or	a5, t5, a5
	j	.LBB0_136
.LBB0_135:                              #   in Loop: Header=BB0_131 Depth=2
	lui	t6, 522240
	sltu	t6, t6, t5
	slli	t5, t5, 10
	srli	t5, t5, 23
	lw	s1, 284(sp)                     # 4-byte Folded Reload
	or	t5, t5, s1
	czero.eqz	t5, t5, t6
	lw	s1, 280(sp)                     # 4-byte Folded Reload
	czero.nez	t6, s1, t6
	or	a5, t6, a5
	or	a5, t5, a5
.LBB0_136:                              # %join_stub390
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	t4
.LBB0_137:                              # %join_stub391
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	t0
	j	.LBB0_130
.LBB0_138:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 140(sp)                     # 4-byte Folded Reload
	lw	a5, 312(sp)                     # 4-byte Folded Reload
	add	a0, a5, a0
	lw	t0, 292(sp)                     # 4-byte Folded Reload
	lw	a7, 288(sp)                     # 4-byte Folded Reload
	or	a1, t0, a7
	add	a2, t0, a7
	slli	a5, a5, 9
	slli	a7, a7, 1
	slli	t0, t0, 1
	slli	a1, a1, 1
	slli	t4, a2, 1
	#APP
	csrr	t5, ng
	#NO_APP
	lw	s9, 168(sp)                     # 4-byte Folded Reload
	add	a2, s9, a7
	slli	t6, a0, 2
	lw	s1, 164(sp)                     # 4-byte Folded Reload
	add	a7, s1, a7
	lw	a0, 296(sp)                     # 4-byte Folded Reload
	or	a5, a5, a0
	add	a0, a2, t0
	lw	a2, 172(sp)                     # 4-byte Folded Reload
	add	a2, a2, t6
	addi	a1, a1, 8
	addi	s11, t4, 64
	addi	ra, t4, 72
	add	a7, a7, t0
	lw	t6, 128(sp)                     # 4-byte Folded Reload
	add	t6, t6, a5
	add	s2, s9, a1
	add	s7, s9, s11
	add	s9, s9, ra
	add	s10, s1, a1
	add	s11, s1, s11
	add	ra, s1, ra
	sub	t5, a3, t5
	li	s4, -16
	lui	a5, 512
	li	t0, 112
.LBB0_139:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a0)
	flw	fa5, 0(a2)
	flw	fa4, -1024(t6)
	flw	fa3, -1016(t6)
	flw	fa2, -1008(t6)
	flw	fa1, -1000(t6)
	flw	ft1, 0(t6)
	flw	ft3, 8(t6)
	flw	ft5, 16(t6)
	flw	ft7, 24(t6)
	flw	fa0, -992(t6)
	flw	fa7, -984(t6)
	flw	ft8, -976(t6)
	flw	ft9, -968(t6)
	flw	ft10, 32(t6)
	flw	ft11, 40(t6)
	flw	fs2, 48(t6)
	flw	fs3, 56(t6)
	flw	fs4, 8(a2)
	flw	fs9, 0(s2)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, fa7
	fmul.s	fa2, fa5, ft8
	fmul.s	fa4, fa5, ft9
	flw	fs10, 0(s7)
	flw	fs11, 0(s9)
	fmul.s	ft1, ft1, fs4
	fmul.s	ft3, fs4, ft3
	fmul.s	ft5, fs4, ft5
	fmul.s	ft7, fs4, ft7
	fmul.s	fs1, fs4, ft10
	fmul.s	fa1, fs4, ft11
	fmul.s	fa3, fs4, fs2
	fmul.s	fa5, fs4, fs3
	or	a1, t5, a5
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fs8, 0(a7)
	flw	fs9, 0(s10)
	flw	fs10, 0(s11)
	flw	fs11, 0(ra)
	addi	a1, t5, 16
	or	a1, a1, a5
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	fsw	ft0, -1024(t6)
	fsw	ft2, -1016(t6)
	fsw	ft4, -1008(t6)
	fsw	ft6, -1000(t6)
	fsw	ft1, 0(t6)
	fsw	ft3, 8(t6)
	fsw	ft5, 16(t6)
	fsw	ft7, 24(t6)
	fsw	fs0, -992(t6)
	fsw	fa0, -984(t6)
	fsw	fa2, -976(t6)
	fsw	fa4, -968(t6)
	fsw	fs1, 32(t6)
	fsw	fa1, 40(t6)
	fsw	fa3, 48(t6)
	fsw	fa5, 56(t6)
	addi	s4, s4, 16
	addi	t5, t5, 512
	addi	t6, t6, 64
	bltu	s4, t0, .LBB0_139
# %bb.140:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a1, 260(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	s4, 276(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(s4)
	lw	a0, 304(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	ra, 180(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(ra)
	lw	a0, 308(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	s0, s0, 16
	lw	a0, 256(sp)                     # 4-byte Folded Reload
	slt	a0, s0, a0
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	lw	s10, 156(sp)                    # 4-byte Folded Reload
	lui	t6, 4096
	li	s1, 120
	beqz	a0, .LBB0_141
	j	.LBB0_4
.LBB0_141:                              # %.loopexit30.loopexit
	lw	t0, 16(sp)                      # 4-byte Folded Reload
	lw	a5, 12(sp)                      # 4-byte Folded Reload
	lw	t4, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 24(sp)                      # 4-byte Folded Reload
	lw	t5, 20(sp)                      # 4-byte Folded Reload
	j	.LBB0_143
.LBB0_142:
	slli	s8, s8, 7
.LBB0_143:                              # %.loopexit30
	slli	a0, s1, 19
	add	a0, a5, a0
	csrr	a1, tmask
	j	.LBB0_145
.LBB0_144:                              # %join_stub392
                                        #   in Loop: Header=BB0_145 Depth=1
	vx_join	a2
	sltiu	a2, s5, 2032
	addi	s5, s5, 16
	addi	t0, t0, 64
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_147
.LBB0_145:                              # =>This Inner Loop Header: Depth=1
	srli	a4, s5, 7
	andi	a2, s5, 127
	or	a5, a4, t5
	or	a3, a2, s8
	slti	a2, a5, 1024
	slti	a6, a3, 128
	and	a6, a2, a6
	vx_split_n	a2, a6
	beqz	a6, .LBB0_144
# %bb.146:                              #   in Loop: Header=BB0_145 Depth=1
	slli	a4, a4, 2
	slli	a5, a5, 9
	add	a4, t4, a4
	flw	fa5, 0(t0)
	flw	fa4, 0(a4)
	add	a5, a0, a5
	slli	a3, a3, 2
	add	a3, a5, a3
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	j	.LBB0_144
.LBB0_147:
	lw	ra, 524(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 528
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
