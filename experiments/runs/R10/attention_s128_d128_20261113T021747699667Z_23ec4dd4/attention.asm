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
	lw	t1, 8(a0)
	lw	t3, 16(a0)
	lw	t0, 24(a0)
	sw	a1, 436(sp)
	sw	t1, 432(sp)
	sw	t3, 428(sp)
	sw	t0, 424(sp)
	#APP
	csrr	a5, 3286
	#NO_APP
	sw	a5, 420(sp)
	#APP
	csrr	s7, 3287
	#NO_APP
	sw	s7, 416(sp)
	#APP
	csrr	a2, 3288
	#NO_APP
	sw	a2, 412(sp)
	#APP
	csrr	ra, 3283
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	li	a3, 2047
	slli	t6, ra, 2
	sub	a4, a3, ra
	add	a3, a0, t6
	srli	a4, a4, 4
	add	a6, t6, a0
	slli	a4, a4, 6
	add	a4, a4, a6
	addi	a4, a4, 64
	csrr	a6, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	a7, a3, a4
	seqz	a7, a7
	vx_pred_n	a7, a6
	beqz	a7, .LBB0_1
# %bb.2:
	#APP
	csrr	s11, 3280
	#NO_APP
	#APP
	csrr	a4, 3282
	#NO_APP
	add	a7, a0, t6
	lui	a3, 2
	lui	a6, 1046528
	add	t4, a7, a3
	addi	a3, a3, 64
	add	t2, a0, a3
	add	a3, t2, t6
	#APP
	.insn r 11, 4, 0, zero, s11, a4
	#NO_APP
	sw	t4, 296(sp)                     # 4-byte Folded Spill
	sw	a6, 0(t4)
	#APP
	.insn r 11, 4, 0, zero, s11, a4
	#NO_APP
	sw	a3, 256(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a3)
	sw	a4, 400(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, s11, a4
	#NO_APP
	slli	t5, a5, 4
	addi	a6, t5, 16
	bgtz	a6, .LBB0_3
	j	.LBB0_146
.LBB0_3:
	sw	t3, 248(sp)                     # 4-byte Folded Spill
	sw	t2, 8(sp)                       # 4-byte Folded Spill
	sw	t1, 252(sp)                     # 4-byte Folded Spill
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	sw	a7, 16(sp)                      # 4-byte Folded Spill
	li	s0, 0
	slti	t0, a6, 128
	li	t1, 128
	lui	a3, 3
	srli	t2, a5, 28
	srli	t3, s7, 25
	slli	t4, s7, 15
	slli	a5, a5, 12
	slli	a7, ra, 6
	czero.nez	t1, t1, t0
	sw	t5, 20(sp)                      # 4-byte Folded Spill
	czero.eqz	t5, a6, t0
	add	t0, t3, t2
	add	a6, t4, a5
	add	a5, a0, a7
	addi	t2, a3, 132
	addi	t3, a3, 136
	addi	t4, a3, 140
	sw	t6, 408(sp)                     # 4-byte Folded Spill
	addi	t6, a3, 144
	addi	s1, a3, 148
	addi	s2, a3, 152
	addi	s3, a3, 156
	addi	s4, a3, 160
	addi	s5, a3, 164
	addi	s6, a3, 168
	mv	a4, s7
	addi	s7, a3, 172
	addi	s8, a3, 176
	addi	s9, a3, 180
	addi	s10, a3, 184
	sw	s11, 396(sp)                    # 4-byte Folded Spill
	addi	s11, a3, 188
	sw	ra, 264(sp)                     # 4-byte Folded Spill
	addi	ra, a3, 1280
	or	t1, t5, t1
	sw	t1, 240(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1284
	add	t2, a5, t2
	sw	t2, 96(sp)                      # 4-byte Folded Spill
	add	t3, a5, t3
	sw	t3, 80(sp)                      # 4-byte Folded Spill
	add	t4, a5, t4
	sw	t4, 76(sp)                      # 4-byte Folded Spill
	add	t6, a5, t6
	sw	t6, 72(sp)                      # 4-byte Folded Spill
	add	s1, a5, s1
	sw	s1, 68(sp)                      # 4-byte Folded Spill
	add	s2, a5, s2
	sw	s2, 64(sp)                      # 4-byte Folded Spill
	add	s3, a5, s3
	sw	s3, 60(sp)                      # 4-byte Folded Spill
	add	s4, a5, s4
	sw	s4, 56(sp)                      # 4-byte Folded Spill
	add	s5, a5, s5
	sw	s5, 52(sp)                      # 4-byte Folded Spill
	add	s6, a5, s6
	sw	s6, 48(sp)                      # 4-byte Folded Spill
	add	s7, a5, s7
	sw	s7, 44(sp)                      # 4-byte Folded Spill
	add	s8, a5, s8
	sw	s8, 40(sp)                      # 4-byte Folded Spill
	add	s9, a5, s9
	sw	s9, 36(sp)                      # 4-byte Folded Spill
	add	s10, a5, s10
	sw	s10, 32(sp)                     # 4-byte Folded Spill
	add	s11, a5, s11
	sw	s11, 28(sp)                     # 4-byte Folded Spill
	lw	s11, 396(sp)                    # 4-byte Folded Reload
	add	ra, a5, ra
	sw	ra, 236(sp)                     # 4-byte Folded Spill
	lw	ra, 264(sp)                     # 4-byte Folded Reload
	add	t1, a5, t1
	sw	t1, 232(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1288
	add	t1, a5, t1
	sw	t1, 228(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1292
	add	t1, a5, t1
	sw	t1, 224(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1296
	add	t1, a5, t1
	sw	t1, 220(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1300
	add	t1, a5, t1
	sw	t1, 216(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1304
	add	t1, a5, t1
	sw	t1, 212(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1308
	add	t1, a5, t1
	sw	t1, 208(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1312
	add	t1, a5, t1
	sw	t1, 204(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1316
	add	t1, a5, t1
	sw	t1, 200(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1320
	add	t1, a5, t1
	sw	t1, 196(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1324
	add	t1, a5, t1
	sw	t1, 192(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1328
	add	t1, a5, t1
	sw	t1, 188(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1332
	add	t1, a5, t1
	sw	t1, 184(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1336
	add	t1, a5, t1
	sw	t1, 180(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 1340
	add	a5, a5, t1
	sw	a5, 176(sp)                     # 4-byte Folded Spill
	sw	a4, 4(sp)                       # 4-byte Folded Spill
	slli	s7, a4, 7
	lw	t5, 20(sp)                      # 4-byte Folded Reload
	add	a5, s7, t5
	sltu	t1, a5, s7
	add	t0, t0, t1
	slli	t1, ra, 4
	andi	t1, t1, 192
	addi	t2, a3, 128
	add	t2, a0, t2
	slli	t3, t1, 2
	add	t3, t2, t3
	sw	t3, 172(sp)                     # 4-byte Folded Spill
	add	a7, t2, a7
	sw	a7, 24(sp)                      # 4-byte Folded Spill
	sltiu	a7, a5, 1009
	czero.nez	t0, a7, t0
	slli	t1, t1, 1
	add	t1, a0, t1
	lui	a7, 4
	addi	t2, a7, -1728
	add	t2, t1, t2
	sw	t2, 168(sp)                     # 4-byte Folded Spill
	addi	t2, a7, -1712
	add	t1, t1, t2
	sw	t1, 164(sp)                     # 4-byte Folded Spill
	andi	t3, ra, 12
	slli	t1, t3, 8
	or	t1, a6, t1
	add	a6, a6, a1
	andi	a6, a6, 3
	seqz	a6, a6
	and	a4, t0, a6
	sw	a4, 156(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 7
	sw	a2, 260(sp)                     # 4-byte Folded Spill
	add	t4, a1, t1
	andi	s1, a1, 3
	lui	a1, 2
	addi	a1, a1, 128
	fmv.w.x	fa6, zero
	slli	a2, ra, 7
	andi	a2, a2, 1536
	sw	a2, 304(sp)                     # 4-byte Folded Spill
	addi	t1, a7, -1216
	addi	a2, a7, -1792
	addi	a4, a7, -960
	slli	a6, ra, 1
	add	a6, a6, a0
	addi	a7, a3, 1216
	addi	t0, a3, 1152
	addi	a3, a3, -1920
	lw	t6, 408(sp)                     # 4-byte Folded Reload
	add	t2, a0, t6
	add	a2, t2, a2
	sw	a2, 292(sp)                     # 4-byte Folded Spill
	add	a4, t2, a4
	sw	a4, 148(sp)                     # 4-byte Folded Spill
	add	t2, t2, t0
	srli	a4, ra, 4
	slli	a2, a4, 2
	add	a2, a2, a0
	add	a2, a2, t0
	sw	a2, 144(sp)                     # 4-byte Folded Spill
	add	t0, a6, t0
	slli	a2, a4, 8
	add	a2, a6, a2
	add	a6, a6, a1
	add	a3, a2, a3
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	add	a2, a2, a1
	sw	a2, 136(sp)                     # 4-byte Folded Spill
	add	a1, a0, a1
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	li	a1, 255
	sub	a1, a1, ra
	li	a2, 127
	sub	a2, a2, ra
	lui	a3, 32769
	addi	a3, a3, -1
	sw	a3, 128(sp)                     # 4-byte Folded Spill
	lui	a3, 208896
	addi	a3, a3, 1
	sw	a3, 124(sp)                     # 4-byte Folded Spill
	lui	a3, 8
	addi	a3, a3, -512
	sw	a3, 272(sp)                     # 4-byte Folded Spill
	li	a3, 31
	slli	a3, a3, 10
	sw	a3, 268(sp)                     # 4-byte Folded Spill
	sw	t3, 160(sp)                     # 4-byte Folded Spill
	or	a3, a5, t3
	sw	a3, 88(sp)                      # 4-byte Folded Spill
	add	a7, a0, a7
	sw	a0, 244(sp)                     # 4-byte Folded Spill
	add	t1, a0, t1
	srli	a1, a1, 4
	srli	a2, a2, 3
	andi	s6, t6, 4
	sw	a7, 120(sp)                     # 4-byte Folded Spill
	add	a7, a7, t6
	sw	a7, 284(sp)                     # 4-byte Folded Spill
	addi	a0, a6, 96
	sw	a0, 280(sp)                     # 4-byte Folded Spill
	slli	a0, a1, 5
	add	a0, t0, a0
	addi	a3, t0, 1216
	sw	a3, 116(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 6
	andi	a2, a2, -2
	add	a1, t2, a1
	slli	a3, a4, 1
	sw	a3, 404(sp)                     # 4-byte Folded Spill
	add	a2, a3, a2
	addi	s9, a1, 192
	addi	a0, a0, 1248
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	addi	t6, a2, 2
	mv	a1, t5
	or	s2, ra, t5
	srli	t5, ra, 1
	csrr	a0, tmask
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	lui	s3, 4096
	li	s4, 120
	lui	s8, 260096
	sw	a4, 408(sp)                     # 4-byte Folded Spill
	add	a4, a4, a1
	sw	a4, 100(sp)                     # 4-byte Folded Spill
	sw	t2, 288(sp)                     # 4-byte Folded Spill
	addi	a0, t2, 128
	sw	a0, 276(sp)                     # 4-byte Folded Spill
	sw	t4, 92(sp)                      # 4-byte Folded Spill
	addi	a0, t4, 520
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	lw	t2, 400(sp)                     # 4-byte Folded Reload
	sw	s9, 300(sp)                     # 4-byte Folded Spill
	sw	s1, 152(sp)                     # 4-byte Folded Spill
	sw	s2, 108(sp)                     # 4-byte Folded Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_100 Depth 2
                                        #     Child Loop BB0_120 Depth 2
                                        #     Child Loop BB0_131 Depth 2
                                        #     Child Loop BB0_139 Depth 2
                                        #       Child Loop BB0_140 Depth 3
                                        #       Child Loop BB0_142 Depth 3
	csrr	a0, tmask
	lw	a1, 280(sp)                     # 4-byte Folded Reload
	mv	a2, ra
	lw	t0, 252(sp)                     # 4-byte Folded Reload
	lui	s10, 1046528
	j	.LBB0_6
.LBB0_5:                                # %join_stub410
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
	add	a5, a4, s7
	slti	a6, a5, 1024
	vx_split_n	a4, a6
	beqz	a6, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	slli	a5, a5, 8
	andi	a3, a2, 127
	add	a5, t0, a5
	slli	a3, a3, 1
	add	a3, a5, a3
	lh	a3, 0(a3)
.LBB0_8:                                # %join_stub413
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -96(a1)
	addi	a5, a2, 16
	srli	a3, a5, 7
	or	a3, a3, s0
	add	a6, a3, s7
	slti	a7, a6, 1024
	vx_split_n	a3, a7
	beqz	a7, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=2
	slli	a6, a6, 8
	andi	a4, a5, 127
	slli	a4, a4, 1
	add	a4, t0, a4
	add	a4, a4, a6
	lh	a4, 0(a4)
.LBB0_10:                               # %join_stub412
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a3
	li	a3, 0
	sh	a4, -64(a1)
	addi	a5, a2, 32
	srli	a4, a5, 7
	or	a4, a4, s0
	add	a6, a4, s7
	slti	a7, a6, 1024
	vx_split_n	a4, a7
	beqz	a7, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=2
	slli	a6, a6, 8
	andi	a3, a5, 127
	slli	a3, a3, 1
	add	a3, t0, a3
	add	a3, a3, a6
	lh	a3, 0(a3)
.LBB0_12:                               # %join_stub411
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -32(a1)
	addi	a5, a2, 48
	srli	a3, a5, 7
	or	a3, a3, s0
	add	a6, a3, s7
	slti	a7, a6, 1024
	vx_split_n	a3, a7
	beqz	a7, .LBB0_5
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=2
	slli	a6, a6, 8
	andi	a4, a5, 127
	slli	a4, a4, 1
	add	a4, t0, a4
	add	a4, a4, a6
	lh	a4, 0(a4)
	j	.LBB0_5
.LBB0_14:                               #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s11, t2
	#NO_APP
	#APP
	csrr	s5, tid
	#NO_APP
	#APP
	csrr	a3, ng
	#NO_APP
	srli	a4, s5, 1
	andi	a5, s5, 1
	slli	a1, a4, 8
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	sw	a5, 392(sp)                     # 4-byte Folded Spill
	sw	a4, 376(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_17
# %bb.15:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 132(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a3
	slli	a2, a5, 2
	or	a1, a1, a2
	lw	a2, 84(sp)                      # 4-byte Folded Reload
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
	or	a1, a0, s3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s11, t2
	#NO_APP
	addi	a3, a3, 8
	addi	a0, a0, 16
	addi	a2, a2, 16
	bltu	a3, s4, .LBB0_16
	j	.LBB0_48
.LBB0_17:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	add	a2, a2, a4
	lw	a4, 132(sp)                     # 4-byte Folded Reload
	sub	a3, a4, a3
	slli	a5, a5, 2
	fmv.w.x	fa1, zero
	addi	a4, a2, 2
	or	a1, a1, a5
	lw	a5, 92(sp)                      # 4-byte Folded Reload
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
	j	.LBB0_20
.LBB0_18:                               # %join_stub368
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t4
	or	a1, t3, t2
	fmv.w.x	fs11, a1
.LBB0_19:                               # %join_stub369
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t0
	lw	t2, 400(sp)                     # 4-byte Folded Reload
	add	a1, a3, a0
	or	a1, a1, s3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s11, t2
	#NO_APP
	addi	a6, a6, 8
	addi	a0, a0, 16
	bgeu	a6, s4, .LBB0_47
.LBB0_20:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t0, 0
	slti	a7, a2, 1024
	vx_split_n	t2, a7
	add	a1, a5, a0
	beqz	a7, .LBB0_23
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s1, .LBB0_26
# %bb.22:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t0, 0(a1)
.LBB0_23:                               #   in Loop: Header=BB0_20 Depth=2
	li	t3, 0
	vx_split_n	t4, a7
	beqz	a7, .LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t3, 2(a1)
	slli	t3, t3, 16
.LBB0_25:                               # %join_stub
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t4
	or	t0, t3, t0
	fmv.w.x	fs8, t0
	j	.LBB0_27
.LBB0_26:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs8, 0(a1)
.LBB0_27:                               # %join_stub372
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t2
	li	t2, 0
	vx_split_n	t0, a7
	beqz	a7, .LBB0_30
# %bb.28:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s1, .LBB0_33
# %bb.29:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t2, 8(a1)
.LBB0_30:                               #   in Loop: Header=BB0_20 Depth=2
	li	t3, 0
	vx_split_n	t4, a7
	beqz	a7, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t3, 10(a1)
	slli	t3, t3, 16
.LBB0_32:                               # %join_stub366
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t4
	or	a7, t3, t2
	fmv.w.x	fs9, a7
	j	.LBB0_34
.LBB0_33:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs9, 8(a1)
.LBB0_34:                               # %join_stub371
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t0
	li	t2, 0
	slti	a7, a4, 1024
	vx_split_n	t0, a7
	beqz	a7, .LBB0_37
# %bb.35:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s1, .LBB0_40
# %bb.36:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t2, 512(a1)
.LBB0_37:                               #   in Loop: Header=BB0_20 Depth=2
	li	t3, 0
	vx_split_n	t4, a7
	beqz	a7, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t3, 514(a1)
	slli	t3, t3, 16
.LBB0_39:                               # %join_stub367
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t4
	or	t2, t3, t2
	fmv.w.x	fs10, t2
	j	.LBB0_41
.LBB0_40:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs10, 512(a1)
.LBB0_41:                               # %join_stub370
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t0
	li	t2, 0
	vx_split_n	t0, a7
	beqz	a7, .LBB0_44
# %bb.42:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s1, .LBB0_46
# %bb.43:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t2, 520(a1)
.LBB0_44:                               #   in Loop: Header=BB0_20 Depth=2
	li	t3, 0
	vx_split_n	t4, a7
	beqz	a7, .LBB0_18
# %bb.45:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t3, 522(a1)
	slli	t3, t3, 16
	j	.LBB0_18
.LBB0_46:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs11, 520(a1)
	j	.LBB0_19
.LBB0_47:                               # %.loopexit.loopexit326
                                        #   in Loop: Header=BB0_4 Depth=1
	lw	a5, 392(sp)                     # 4-byte Folded Reload
	lw	a4, 376(sp)                     # 4-byte Folded Reload
.LBB0_48:                               # %.loopexit
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a0, a4, 6
	slli	a5, a5, 2
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	sw	a5, 372(sp)                     # 4-byte Folded Spill
	add	a0, a0, a5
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
	.insn r 11, 4, 0, zero, s11, t2
	#NO_APP
	slt	a2, s2, s0
	vx_split	a0, a2
	fmv.w.x	fa5, s10
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
	sw	a1, 388(sp)                     # 4-byte Folded Spill
	bnez	a2, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa4
.LBB0_50:                               # %join_stub409
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	s5, s5, 1
	slli	a4, a4, 4
	sw	a4, 368(sp)                     # 4-byte Folded Spill
	andi	a1, s5, 2
	sw	a1, 364(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a2, s0, s2
	vx_split_n	a0, a2
	fmv.w.x	fa3, s10
	beqz	a2, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa4, fa3
.LBB0_52:                               # %join_stub408
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	addi	a0, s0, 2
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s10
	bnez	a2, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_54:                               # %join_stub407
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, s0, 3
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s10
	bnez	a2, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_56:                               # %join_stub406
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 4
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s10
	bnez	a2, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_58:                               # %join_stub405
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 5
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s10
	bnez	a2, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_60:                               # %join_stub404
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 6
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s10
	bnez	a2, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_62:                               # %join_stub403
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 7
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s10
	bnez	a2, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_64:                               # %join_stub402
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 8
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s10
	bnez	a2, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_66:                               # %join_stub401
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 9
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s10
	bnez	a2, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_68:                               # %join_stub400
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 10
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s10
	bnez	a2, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_70:                               # %join_stub399
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 11
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s10
	bnez	a2, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_72:                               # %join_stub398
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 12
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s10
	bnez	a2, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_74:                               # %join_stub397
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 13
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa5, s10
	bnez	a2, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_76:                               # %join_stub396
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 14
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa4, s10
	bnez	a2, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_78:                               # %join_stub395
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, s0, 15
	slt	a2, s2, a0
	vx_split	a0, a2
	fmv.w.x	fa3, s10
	bnez	a2, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa3, fa2
.LBB0_80:                               # %join_stub394
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa5, fa4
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
	auipc	s5, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	s11, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	s4, %pcrel_hi(.LCPI0_5)
	lw	a4, 288(sp)                     # 4-byte Folded Reload
	fsw	fa4, 0(a4)
	lw	a0, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, t2
	#NO_APP
	lw	a2, 296(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa3, 0(a4)
.Lpcrel_hi6:
	auipc	a3, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t4, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	s1, %pcrel_hi(.LCPI0_8)
	fmax.s	fa4, fa4, fa3
	fsw	fa4, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, a0, t2
	#NO_APP
	flw	fa4, 0(a2)
	flw	fa3, 0(a4)
.Lpcrel_hi9:
	auipc	a0, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	a2, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	a4, %pcrel_hi(.LCPI0_11)
	fsub.s	fa3, fa4, fa3
	fle.s	a5, fa5, fa3
	fle.s	a6, fa3, fa2
	and	a6, a5, a6
	vx_split_n	a5, a6
	fmv.w.x	fa4, s8
	beqz	a6, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a6, 782336
	fmv.w.x	fa2, a6
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(s5)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s11)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a3)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(t4)
	fcvt.w.s	a6, fa2, rtz
	fcvt.s.w	fa2, a6
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s1)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(a4)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	a7, 258048
	fmv.w.x	fa1, a7
	slli	a6, a6, 23
	add	a6, a6, s8
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a6
	fmul.s	fa3, fa3, fa2
	j	.LBB0_97
.LBB0_82:                               #   in Loop: Header=BB0_4 Depth=1
	feq.s	a6, fa3, fa3
	xori	a7, a6, 1
	vx_split	a6, a7
	bnez	a7, .LBB0_96
# %bb.83:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 384(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a1)
	lui	a1, 522240
	fmv.w.x	fa1, a1
	flt.s	t2, fa0, fa3
	vx_split	a7, t2
	bnez	t2, .LBB0_95
# %bb.84:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 380(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a1)
	flt.s	t3, fa3, fa1
	vx_split	t2, t3
	bnez	t3, .LBB0_94
# %bb.85:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(s5)
	lui	t0, 258048
	fmv.w.x	fa2, t0
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	t3, fa0, fa1
	xor	t3, t3, zero
	snez	s2, t3
	vx_split	t3, s2
	fmv.s	fa0, fa2
	bnez	s2, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_4 Depth=1
	lui	t0, 782336
	fmv.w.x	fa0, t0
.LBB0_87:                               #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s11)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a3)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t4)
	fcvt.w.s	s2, fa1, rtz
	fcvt.s.w	fa1, s2
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s1)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(a0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(a4)
	vx_join	t3
	slti	t3, s2, 128
	xori	s3, t3, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	t3, s3
	beqz	s3, .LBB0_89
# %bb.88:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 520192
	fmv.w.x	fa2, a1
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	j	.LBB0_93
.LBB0_89:                               #   in Loop: Header=BB0_4 Depth=1
	slti	s8, s2, -126
	slli	s3, s2, 23
	vx_split_n	s2, s8
	beqz	s8, .LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 309248
	add	s3, s3, a1
	fmv.w.x	fa2, s3
	fmul.s	fa3, fa3, fa2
	lui	a1, 210944
	fmv.w.x	fa2, a1
	fmul.s	fa2, fa3, fa2
	lui	s8, 260096
	j	.LBB0_92
.LBB0_91:                               #   in Loop: Header=BB0_4 Depth=1
	lui	s8, 260096
	add	s3, s3, s8
	fmv.w.x	fa2, s3
	fmul.s	fa2, fa3, fa2
.LBB0_92:                               # %join_stub373
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s2
.LBB0_93:                               # %join_stub374
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t3
.LBB0_94:                               # %join_stub375
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t2
	fmv.s	fa1, fa2
.LBB0_95:                               # %join_stub376
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a7
	fmv.s	fa3, fa1
	lw	t2, 400(sp)                     # 4-byte Folded Reload
.LBB0_96:                               # %join_stub377
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a6
.LBB0_97:                               # %join_stub393
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a5
	lw	a5, 284(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(a5)
	lw	a5, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a5, t2
	#NO_APP
	or	a5, s0, ra
	csrr	a6, tmask
	lw	a7, 100(sp)                     # 4-byte Folded Reload
	lw	t2, 144(sp)                     # 4-byte Folded Reload
	lw	t3, 276(sp)                     # 4-byte Folded Reload
	j	.LBB0_100
.LBB0_98:                               #   in Loop: Header=BB0_100 Depth=2
	lui	t0, 782336
	fmv.w.x	fa2, t0
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(s5)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s11)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a3)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(t4)
	fcvt.w.s	t0, fa2, rtz
	fcvt.s.w	fa2, t0
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s1)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi11)(a4)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	lui	s3, 258048
	fmv.w.x	fa1, s3
	slli	t0, t0, 23
	add	t0, t0, s8
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, t0
	fmul.s	fa3, fa3, fa2
.LBB0_99:                               # %join_stub391
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	s2
	fsw	fa3, 0(t3)
	addi	t3, t3, 64
	addi	t2, t2, 4
	addi	a7, a7, 1
	xor	t0, t3, s9
	seqz	t0, t0
	vx_pred_n	t0, a6
	bnez	t0, .LBB0_118
.LBB0_100:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	s3, a7, a5
	vx_split	s2, s3
	fmv.w.x	fa3, s10
	bnez	s3, .LBB0_102
# %bb.101:                              #   in Loop: Header=BB0_100 Depth=2
	flw	fa3, -1152(t3)
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa3, fa2
.LBB0_102:                              # %join_stub392
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	s2
	flw	fa2, 0(t2)
	fsub.s	fa3, fa3, fa2
	fmv.w.x	fa2, zero
	fle.s	s2, fa5, fa3
	fle.s	s3, fa3, fa2
	and	s3, s2, s3
	vx_split	s2, s3
	bnez	s3, .LBB0_98
# %bb.103:                              #   in Loop: Header=BB0_100 Depth=2
	lui	a1, 260096
	feq.s	s3, fa3, fa3
	xori	s8, s3, 1
	vx_split	s3, s8
	bnez	s8, .LBB0_117
# %bb.104:                              #   in Loop: Header=BB0_100 Depth=2
	lw	t0, 384(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(t0)
	flt.s	s9, fa1, fa3
	vx_split	s8, s9
	lui	t0, 522240
	fmv.w.x	fa1, t0
	bnez	s9, .LBB0_116
# %bb.105:                              #   in Loop: Header=BB0_100 Depth=2
	lw	t0, 380(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(t0)
	flt.s	s10, fa3, fa1
	vx_split	s9, s10
	bnez	s10, .LBB0_115
# %bb.106:                              #   in Loop: Header=BB0_100 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(s5)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	s10, fa0, fa1
	lui	t0, 258048
	fmv.w.x	fa2, t0
	xor	s10, s10, zero
	snez	ra, s10
	vx_split	s10, ra
	fmv.s	fa0, fa2
	bnez	ra, .LBB0_108
# %bb.107:                              #   in Loop: Header=BB0_100 Depth=2
	lui	t0, 782336
	fmv.w.x	fa0, t0
.LBB0_108:                              #   in Loop: Header=BB0_100 Depth=2
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s11)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(s4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a3)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t4)
	fcvt.w.s	ra, fa1, rtz
	fcvt.s.w	fa1, ra
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s1)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(a0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(a4)
	vx_join	s10
	slti	s10, ra, 128
	xori	t0, s10, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	s10, t0
	beqz	t0, .LBB0_110
# %bb.109:                              #   in Loop: Header=BB0_100 Depth=2
	lui	a1, 520192
	fmv.w.x	fa2, a1
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	lw	ra, 264(sp)                     # 4-byte Folded Reload
	j	.LBB0_114
.LBB0_110:                              #   in Loop: Header=BB0_100 Depth=2
	slti	t0, ra, -126
	slli	ra, ra, 23
	sw	ra, 356(sp)                     # 4-byte Folded Spill
	vx_split_n	ra, t0
	sw	ra, 360(sp)                     # 4-byte Folded Spill
	beqz	t0, .LBB0_112
# %bb.111:                              #   in Loop: Header=BB0_100 Depth=2
	lui	a1, 309248
	lw	ra, 356(sp)                     # 4-byte Folded Reload
	add	ra, ra, a1
	fmv.w.x	fa2, ra
	fmul.s	fa3, fa3, fa2
	lui	a1, 210944
	fmv.w.x	fa2, a1
	fmul.s	fa2, fa3, fa2
	j	.LBB0_113
.LBB0_112:                              #   in Loop: Header=BB0_100 Depth=2
	lw	ra, 356(sp)                     # 4-byte Folded Reload
	add	ra, ra, a1
	fmv.w.x	fa2, ra
	fmul.s	fa2, fa3, fa2
.LBB0_113:                              # %join_stub378
                                        #   in Loop: Header=BB0_100 Depth=2
	lw	a1, 360(sp)                     # 4-byte Folded Reload
	vx_join	a1
	lw	ra, 264(sp)                     # 4-byte Folded Reload
.LBB0_114:                              # %join_stub379
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	s10
.LBB0_115:                              # %join_stub380
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	s9
	fmv.s	fa1, fa2
	lui	s10, 1046528
.LBB0_116:                              # %join_stub381
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	s8
	fmv.s	fa3, fa1
	lw	s9, 300(sp)                     # 4-byte Folded Reload
.LBB0_117:                              # %join_stub382
                                        #   in Loop: Header=BB0_100 Depth=2
	vx_join	s3
	lui	s8, 260096
	j	.LBB0_99
.LBB0_118:                              #   in Loop: Header=BB0_4 Depth=1
	lw	t3, 396(sp)                     # 4-byte Folded Reload
	lw	t2, 400(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t3, t2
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
	lw	a0, 292(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	csrr	a0, tmask
	lw	a1, 280(sp)                     # 4-byte Folded Reload
	mv	a2, ra
	lw	t0, 248(sp)                     # 4-byte Folded Reload
	lw	t4, 260(sp)                     # 4-byte Folded Reload
	lw	s1, 124(sp)                     # 4-byte Folded Reload
	lw	s2, 112(sp)                     # 4-byte Folded Reload
	lui	s3, 817152
	li	s4, 126
	lui	s5, 2048
	li	s8, 125
	li	s9, -1
	j	.LBB0_120
.LBB0_119:                              # %join_stub387
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a3
	sh	a4, 0(a1)
	sltiu	a3, a2, 1984
	addi	a2, a2, 64
	addi	a1, a1, 128
	xori	a3, a3, 1
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_128
.LBB0_120:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a3, 0
	srli	a4, a2, 7
	andi	a5, a2, 127
	or	a4, a4, s0
	or	a5, a5, t4
	add	a6, a4, s7
	slti	a4, a6, 1024
	slti	a7, a5, 128
	and	a7, a7, a4
	vx_split_n	a4, a7
	beqz	a7, .LBB0_122
# %bb.121:                              #   in Loop: Header=BB0_120 Depth=2
	slli	a6, a6, 8
	add	a6, t0, a6
	slli	a5, a5, 1
	add	a5, a6, a5
	lh	a3, 0(a5)
.LBB0_122:                              # %join_stub390
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -96(a1)
	addi	a3, a2, 16
	srli	a5, a3, 7
	andi	a3, a3, 127
	or	a6, a5, s0
	or	a5, a3, t4
	add	a6, a6, s7
	slti	a3, a6, 1024
	slti	a7, a5, 128
	and	a7, a7, a3
	vx_split_n	a3, a7
	beqz	a7, .LBB0_124
# %bb.123:                              #   in Loop: Header=BB0_120 Depth=2
	slli	a6, a6, 8
	slli	a5, a5, 1
	add	a5, t0, a5
	add	a5, a5, a6
	lh	a4, 0(a5)
.LBB0_124:                              # %join_stub389
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a3
	li	a3, 0
	sh	a4, -64(a1)
	addi	a4, a2, 32
	srli	a5, a4, 7
	andi	a4, a4, 127
	or	a6, a5, s0
	or	a5, a4, t4
	add	a6, a6, s7
	slti	a4, a6, 1024
	slti	a7, a5, 128
	and	a7, a7, a4
	vx_split_n	a4, a7
	beqz	a7, .LBB0_126
# %bb.125:                              #   in Loop: Header=BB0_120 Depth=2
	slli	a6, a6, 8
	slli	a5, a5, 1
	add	a5, t0, a5
	add	a5, a5, a6
	lh	a3, 0(a5)
.LBB0_126:                              # %join_stub388
                                        #   in Loop: Header=BB0_120 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -32(a1)
	addi	a3, a2, 48
	srli	a5, a3, 7
	andi	a3, a3, 127
	or	a6, a5, s0
	or	a5, a3, t4
	add	a6, a6, s7
	slti	a3, a6, 1024
	slti	a7, a5, 128
	and	a7, a7, a3
	vx_split_n	a3, a7
	beqz	a7, .LBB0_119
# %bb.127:                              #   in Loop: Header=BB0_120 Depth=2
	slli	a6, a6, 8
	slli	a5, a5, 1
	add	a5, t0, a5
	add	a5, a5, a6
	lh	a4, 0(a5)
	j	.LBB0_119
.LBB0_128:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	csrr	a0, tmask
	lw	a1, 276(sp)                     # 4-byte Folded Reload
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	lw	t4, 128(sp)                     # 4-byte Folded Reload
	j	.LBB0_131
.LBB0_129:                              #   in Loop: Header=BB0_131 Depth=2
	slli	a5, a7, 18
	srli	a5, a5, 31
	add	a7, a7, t4
	add	a5, a7, a5
	srli	a5, a5, 13
	or	a3, a5, a3
.LBB0_130:                              # %join_stub386
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	a4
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
	slli	a4, a3, 1
	srli	a3, a3, 31
	srli	a7, a4, 1
	slli	a3, a3, 15
	add	a4, a7, s3
	srli	a4, a4, 24
	sltiu	a5, a4, 15
	vx_split	a4, a5
	bnez	a5, .LBB0_129
# %bb.132:                              #   in Loop: Header=BB0_131 Depth=2
	sltu	a6, a7, s1
	vx_split	a5, a6
	bnez	a6, .LBB0_137
# %bb.133:                              #   in Loop: Header=BB0_131 Depth=2
	srli	t0, a7, 23
	sltiu	t2, t0, 113
	vx_split_n	a6, t2
	beqz	t2, .LBB0_135
# %bb.134:                              #   in Loop: Header=BB0_131 Depth=2
	sub	t2, s4, t0
	slli	a7, a7, 9
	sub	t0, s8, t0
	srli	a7, a7, 9
	sll	t0, s9, t0
	or	a7, a7, s5
	not	t0, t0
	add	t0, a7, t0
	srl	a7, a7, t2
	andi	a7, a7, 1
	add	a7, t0, a7
	srl	a7, a7, t2
	or	a3, a7, a3
	j	.LBB0_136
.LBB0_135:                              #   in Loop: Header=BB0_131 Depth=2
	lui	t0, 522240
	sltu	t0, t0, a7
	slli	a7, a7, 10
	srli	a7, a7, 23
	lw	t2, 272(sp)                     # 4-byte Folded Reload
	or	a7, a7, t2
	czero.eqz	a7, a7, t0
	lw	t2, 268(sp)                     # 4-byte Folded Reload
	czero.nez	t0, t2, t0
	or	a3, t0, a3
	or	a3, a7, a3
.LBB0_136:                              # %join_stub383
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	a6
	lw	t2, 400(sp)                     # 4-byte Folded Reload
.LBB0_137:                              # %join_stub384
                                        #   in Loop: Header=BB0_131 Depth=2
	vx_join	a5
	j	.LBB0_130
.LBB0_138:                              #   in Loop: Header=BB0_4 Depth=1
	li	a1, 0
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	a0, 160(sp)                     # 4-byte Folded Reload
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
	lw	t2, 244(sp)                     # 4-byte Folded Reload
	add	a4, t2, a4
	slli	s4, a0, 9
	slli	a7, a0, 2
	addi	a0, a0, 2
	lw	t3, 168(sp)                     # 4-byte Folded Reload
	add	t0, t3, a5
	lw	t4, 164(sp)                     # 4-byte Folded Reload
	add	a5, t4, a5
	lw	s1, 372(sp)                     # 4-byte Folded Reload
	add	a4, a4, s1
	sw	a4, 388(sp)                     # 4-byte Folded Spill
	add	s4, t2, s4
	lw	a4, 120(sp)                     # 4-byte Folded Reload
	add	a7, a4, a7
	sw	a7, 384(sp)                     # 4-byte Folded Spill
	slli	s10, a0, 9
	slli	a0, a0, 2
	add	t0, t0, a6
	sw	t0, 380(sp)                     # 4-byte Folded Spill
	addi	a2, a2, 8
	addi	ra, a3, 64
	addi	a3, a3, 72
	add	a5, a5, a6
	sw	a5, 376(sp)                     # 4-byte Folded Spill
	add	s10, t2, s10
	add	a0, a4, a0
	sw	a0, 372(sp)                     # 4-byte Folded Spill
	addi	a0, s4, 8
	sw	a0, 368(sp)                     # 4-byte Folded Spill
	addi	a0, s4, 16
	sw	a0, 364(sp)                     # 4-byte Folded Spill
	addi	a0, s4, 24
	sw	a0, 360(sp)                     # 4-byte Folded Spill
	addi	a0, s4, 32
	sw	a0, 356(sp)                     # 4-byte Folded Spill
	addi	a0, s4, 40
	sw	a0, 352(sp)                     # 4-byte Folded Spill
	addi	a0, s4, 48
	sw	a0, 348(sp)                     # 4-byte Folded Spill
	addi	a0, s4, 56
	sw	a0, 344(sp)                     # 4-byte Folded Spill
	add	a0, t3, a2
	sw	a0, 340(sp)                     # 4-byte Folded Spill
	add	a0, t3, ra
	sw	a0, 336(sp)                     # 4-byte Folded Spill
	add	t3, t3, a3
	sw	t3, 332(sp)                     # 4-byte Folded Spill
	add	a2, t4, a2
	sw	a2, 328(sp)                     # 4-byte Folded Spill
	add	ra, t4, ra
	sw	ra, 324(sp)                     # 4-byte Folded Spill
	addi	a0, s10, 8
	sw	a0, 320(sp)                     # 4-byte Folded Spill
	addi	a0, s10, 16
	sw	a0, 316(sp)                     # 4-byte Folded Spill
	addi	a0, s10, 24
	sw	a0, 312(sp)                     # 4-byte Folded Spill
	addi	a0, s10, 32
	sw	a0, 308(sp)                     # 4-byte Folded Spill
	addi	a4, s10, 40
	addi	s9, s10, 48
	addi	s1, s10, 56
	add	a3, t4, a3
	lw	a5, 140(sp)                     # 4-byte Folded Reload
	lw	s3, 136(sp)                     # 4-byte Folded Reload
.LBB0_139:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_140 Depth 3
                                        #       Child Loop BB0_142 Depth 3
	mv	s2, a1
	lw	a0, 392(sp)                     # 4-byte Folded Reload
	or	a1, a1, a0
	lw	a0, 384(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 372(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	slli	a1, a1, 2
	add	a2, s4, a1
	add	a7, s10, a1
	lw	t4, 368(sp)                     # 4-byte Folded Reload
	add	t4, t4, a1
	lw	s8, 320(sp)                     # 4-byte Folded Reload
	add	s8, s8, a1
	lw	a0, 364(sp)                     # 4-byte Folded Reload
	add	a0, a0, a1
	lw	t3, 316(sp)                     # 4-byte Folded Reload
	add	t3, t3, a1
	lw	a6, 360(sp)                     # 4-byte Folded Reload
	add	a6, a6, a1
	lw	s5, 312(sp)                     # 4-byte Folded Reload
	add	s5, s5, a1
	lw	t2, 356(sp)                     # 4-byte Folded Reload
	add	t2, t2, a1
	lw	t0, 308(sp)                     # 4-byte Folded Reload
	add	t0, t0, a1
	lw	ra, 352(sp)                     # 4-byte Folded Reload
	add	ra, ra, a1
	add	s11, a4, a1
	flw	fa2, 0(a2)
	flw	fa1, 0(a7)
	flw	fa0, 0(t4)
	flw	ft3, 0(s8)
	lw	a2, 348(sp)                     # 4-byte Folded Reload
	add	a2, a2, a1
	flw	ft4, 0(a0)
	flw	ft5, 0(t3)
	flw	ft6, 0(a6)
	flw	ft7, 0(s5)
	add	a0, s9, a1
	flw	ft9, 0(t2)
	flw	ft10, 0(t0)
	flw	ft11, 0(ra)
	flw	fa3, 0(s11)
	lw	a6, 344(sp)                     # 4-byte Folded Reload
	add	a6, a6, a1
	add	a1, s1, a1
	flw	fs2, 0(a2)
	flw	fa7, 0(a0)
	flw	fs3, 0(a6)
	flw	ft8, 0(a1)
	csrr	a1, tmask
	mv	a2, s3
	lw	a7, 408(sp)                     # 4-byte Folded Reload
	lw	t4, 404(sp)                     # 4-byte Folded Reload
.LBB0_140:                              #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_139 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a0, 0(a2)
	andi	a6, a7, 3
	andi	t0, t4, 8
	addi	t4, t4, 2
	addi	a7, a7, 1
	addi	a2, a2, 256
	or	t0, t0, t5
	or	a6, a6, s6
	slli	t0, t0, 3
	or	a6, t0, a6
	xor	t0, t4, t6
	seqz	t0, t0
	slli	a6, a6, 1
	add	a6, t1, a6
	sh	a0, 0(a6)
	vx_pred_n	t0, a1
	beqz	t0, .LBB0_140
# %bb.141:                              #   in Loop: Header=BB0_139 Depth=2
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
	lw	s11, 396(sp)                    # 4-byte Folded Reload
	lw	t2, 400(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s11, t2
	#NO_APP
	lw	a0, 380(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 340(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a0)
	lw	a0, 336(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a0)
	lw	a0, 332(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a0)
	#APP
	csrr	a0, ng
	#NO_APP
	fmul.s	fa1, fa5, fa3
	fmul.s	fa3, fa5, fa7
	fmul.s	fa5, fa5, ft8
	sub	a1, t1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s11, t2
	#NO_APP
	csrr	s8, tmask
	lw	a2, 408(sp)                     # 4-byte Folded Reload
	lw	a7, 404(sp)                     # 4-byte Folded Reload
	mv	t4, a5
.LBB0_142:                              #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_139 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a0, 0(t4)
	andi	a6, a2, 3
	andi	t0, a7, 8
	addi	t4, t4, 256
	addi	a7, a7, 2
	addi	a2, a2, 1
	or	t0, t0, t5
	or	a6, a6, s6
	slli	t0, t0, 3
	or	a6, t0, a6
	xor	t0, a7, t6
	seqz	t0, t0
	slli	a6, a6, 1
	add	a6, t1, a6
	sh	a0, 0(a6)
	vx_pred_n	t0, s8
	beqz	t0, .LBB0_142
# %bb.143:                              #   in Loop: Header=BB0_139 Depth=2
	#APP
	.insn r 11, 4, 0, zero, s11, t2
	#NO_APP
	lw	a0, 376(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 328(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a0)
	lw	a0, 324(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a0)
	flw	fs11, 0(a3)
	lw	a0, 304(sp)                     # 4-byte Folded Reload
	or	a0, s2, a0
	slli	a0, a0, 2
	lw	s8, 388(sp)                     # 4-byte Folded Reload
	add	s8, s8, a0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s11, t2
	#NO_APP
	fsw	ft0, 0(s8)
	fsw	ft2, 8(s8)
	fsw	ft4, 16(s8)
	fsw	ft6, 24(s8)
	fsw	ft1, 1024(s8)
	fsw	ft3, 1032(s8)
	fsw	ft5, 1040(s8)
	fsw	ft7, 1048(s8)
	fsw	fs0, 32(s8)
	fsw	fa0, 40(s8)
	fsw	fa2, 48(s8)
	fsw	fa4, 56(s8)
	fsw	fs1, 1056(s8)
	fsw	fa1, 1064(s8)
	fsw	fa3, 1072(s8)
	fsw	fa5, 1080(s8)
	addi	a1, s2, 16
	addi	s3, s3, 32
	addi	a5, a5, 32
	li	a0, 112
	bltu	s2, a0, .LBB0_139
# %bb.144:                              #   in Loop: Header=BB0_4 Depth=1
	lw	t2, 400(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s11, t2
	#NO_APP
	lw	a1, 256(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a0, 284(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 292(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 148(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, s11, t2
	#NO_APP
	lw	a0, 288(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 296(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s11, t2
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s11, t2
	#NO_APP
	addi	s0, s0, 16
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	slt	a0, s0, a0
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	lw	ra, 264(sp)                     # 4-byte Folded Reload
	lw	s1, 152(sp)                     # 4-byte Folded Reload
	lw	s9, 300(sp)                     # 4-byte Folded Reload
	lw	s2, 108(sp)                     # 4-byte Folded Reload
	lui	s3, 4096
	li	s4, 120
	lui	s8, 260096
	beqz	a0, .LBB0_145
	j	.LBB0_4
.LBB0_145:                              # %.loopexit30.loopexit
	lw	a7, 16(sp)                      # 4-byte Folded Reload
	lw	t0, 12(sp)                      # 4-byte Folded Reload
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	lw	s7, 4(sp)                       # 4-byte Folded Reload
	lw	t5, 20(sp)                      # 4-byte Folded Reload
	lw	t1, 260(sp)                     # 4-byte Folded Reload
	j	.LBB0_147
.LBB0_146:
	slli	t1, a2, 7
.LBB0_147:                              # %.loopexit30
	slli	a0, s7, 16
	add	a0, t0, a0
	csrr	a1, tmask
	j	.LBB0_149
.LBB0_148:                              # %join_stub385
                                        #   in Loop: Header=BB0_149 Depth=1
	vx_join	a2
	sltiu	a2, ra, 2032
	addi	ra, ra, 16
	addi	a7, a7, 64
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_151
.LBB0_149:                              # =>This Inner Loop Header: Depth=1
	srli	a4, ra, 7
	andi	a2, ra, 127
	or	a5, a4, t5
	or	a3, a2, t1
	slti	a2, a5, 128
	slti	a6, a3, 128
	and	a6, a2, a6
	vx_split_n	a2, a6
	beqz	a6, .LBB0_148
# %bb.150:                              #   in Loop: Header=BB0_149 Depth=1
	slli	a4, a4, 2
	slli	a5, a5, 9
	add	a4, t2, a4
	flw	fa5, 0(a7)
	flw	fa4, 0(a4)
	add	a5, a0, a5
	slli	a3, a3, 2
	add	a3, a5, a3
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	j	.LBB0_148
.LBB0_151:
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
