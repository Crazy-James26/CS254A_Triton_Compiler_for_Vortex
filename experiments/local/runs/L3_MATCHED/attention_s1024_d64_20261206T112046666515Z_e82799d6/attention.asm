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
	addi	sp, sp, -528
	sw	ra, 524(sp)                     # 4-byte Folded Spill
	sw	a0, 348(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t1, 24(a0)
	sw	a1, 344(sp)
	sw	a2, 340(sp)
	sw	a3, 336(sp)
	sw	t1, 332(sp)
	#APP
	csrr	a1, 3286
	#NO_APP
	sw	a1, 328(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 324(sp)
	#APP
	csrr	s0, 3288
	#NO_APP
	sw	s0, 320(sp)
	#APP
	csrr	s4, 3283
	#NO_APP
	#APP
	csrr	s2, 3295
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	#APP
	csrr	t0, 3280
	#NO_APP
	#APP
	csrr	a2, 3281
	#NO_APP
	slli	a3, a0, 10
	sw	a3, 112(sp)                     # 4-byte Folded Spill
	addi	s5, t0, 256
	slli	t4, a1, 4
	slli	s1, s5, 4
	sw	a2, 300(sp)                     # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	li	a1, 0
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	add	a2, a2, t4
	lui	a3, 524288
	addi	a3, a3, 1
	#APP
	.insn r 11, 6, 0, a3, s5, a3
	#NO_APP
	mv	t6, s2
	#APP
	.insn r4 43, 0, 0, t6, s1, a1, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a3, 1
	#APP
	.insn r 11, 4, 0, zero, s5, a7
	#NO_APP
	slli	a1, s4, 2
	li	a2, 1023
	slli	a3, a3, 11
	sub	a2, a2, s4
	add	t3, a1, a3
	srli	a4, a2, 4
	add	a2, s2, t3
	slli	a4, a4, 6
	add	a5, t3, s2
	add	a4, a5, a4
	addi	a4, a4, 64
	csrr	a5, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	addi	a2, a2, 64
	xor	a6, a2, a4
	seqz	a6, a6
	vx_pred_n	a6, a5
	beqz	a6, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	add	a5, s2, a1
	li	a2, 3
	lui	t5, 1046528
	lui	a4, 2
	slli	a2, a2, 11
	addi	a6, a4, -1984
	add	a2, a5, a2
	add	t2, s2, a6
	sw	a2, 296(sp)                     # 4-byte Folded Spill
	sw	t5, 0(a2)
	add	a2, t2, a1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	sw	a2, 248(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	addi	ra, t4, 16
	bgtz	ra, .LBB0_5
	j	.LBB0_96
.LBB0_5:
	sw	t3, 4(sp)                       # 4-byte Folded Spill
	sw	t2, 8(sp)                       # 4-byte Folded Spill
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	sw	t1, 20(sp)                      # 4-byte Folded Spill
	sw	zero, 100(sp)                   # 4-byte Folded Spill
	slti	a2, ra, 1024
	li	s11, 1024
	slli	a6, s4, 6
	addi	a0, a4, 132
	sw	a0, 308(sp)                     # 4-byte Folded Spill
	addi	t2, a4, 136
	addi	t3, a4, 140
	addi	t1, a4, 144
	addi	t5, a4, 148
	addi	t6, a4, 152
	sw	s0, 316(sp)                     # 4-byte Folded Spill
	addi	s0, a4, 156
	sw	s1, 312(sp)                     # 4-byte Folded Spill
	addi	s1, a4, 160
	addi	a0, a4, 164
	addi	s3, a4, 168
	sw	s4, 256(sp)                     # 4-byte Folded Spill
	addi	s4, a4, 172
	sw	s5, 252(sp)                     # 4-byte Folded Spill
	addi	s5, a4, 176
	addi	s6, a4, 180
	addi	s7, a4, 184
	addi	s8, a4, 188
	addi	s9, a4, 1280
	addi	s10, a4, 1284
	czero.nez	s11, s11, a2
	czero.eqz	ra, ra, a2
	lui	a2, 253952
	fmv.w.x	fa6, a2
	addi	a2, a4, 1288
	or	s11, ra, s11
	sw	s11, 244(sp)                    # 4-byte Folded Spill
	add	s11, s2, a6
	lw	ra, 308(sp)                     # 4-byte Folded Reload
	add	ra, s11, ra
	sw	ra, 104(sp)                     # 4-byte Folded Spill
	add	t2, s11, t2
	sw	t2, 92(sp)                      # 4-byte Folded Spill
	add	t3, s11, t3
	sw	t3, 88(sp)                      # 4-byte Folded Spill
	add	t1, s11, t1
	sw	t1, 84(sp)                      # 4-byte Folded Spill
	add	t5, s11, t5
	sw	t5, 80(sp)                      # 4-byte Folded Spill
	add	t6, s11, t6
	sw	t6, 76(sp)                      # 4-byte Folded Spill
	lui	t6, 1046528
	add	s0, s11, s0
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	add	s1, s11, s1
	sw	s1, 68(sp)                      # 4-byte Folded Spill
	add	a0, s11, a0
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	add	s3, s11, s3
	sw	s3, 60(sp)                      # 4-byte Folded Spill
	add	s4, s11, s4
	sw	s4, 56(sp)                      # 4-byte Folded Spill
	lw	s1, 256(sp)                     # 4-byte Folded Reload
	add	s5, s11, s5
	sw	s5, 52(sp)                      # 4-byte Folded Spill
	lw	s0, 252(sp)                     # 4-byte Folded Reload
	add	s6, s11, s6
	sw	s6, 48(sp)                      # 4-byte Folded Spill
	add	s7, s11, s7
	sw	s7, 44(sp)                      # 4-byte Folded Spill
	add	s8, s11, s8
	sw	s8, 40(sp)                      # 4-byte Folded Spill
	add	s9, s11, s9
	sw	s9, 240(sp)                     # 4-byte Folded Spill
	add	s10, s11, s10
	sw	s10, 236(sp)                    # 4-byte Folded Spill
	add	a2, s11, a2
	sw	a2, 232(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 1292
	add	a2, s11, a2
	sw	a2, 228(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 1296
	add	a2, s11, a2
	sw	a2, 224(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 1300
	add	a2, s11, a2
	sw	a2, 220(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 1304
	add	a2, s11, a2
	sw	a2, 216(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 1308
	add	a2, s11, a2
	sw	a2, 212(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 1312
	add	a2, s11, a2
	sw	a2, 208(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 1316
	add	a2, s11, a2
	sw	a2, 204(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 1320
	add	a2, s11, a2
	sw	a2, 200(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 1324
	add	a2, s11, a2
	sw	a2, 196(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 1328
	add	a2, s11, a2
	sw	a2, 192(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 1332
	add	a2, s11, a2
	sw	a2, 188(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 1336
	add	a2, s11, a2
	sw	a2, 184(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 1340
	add	a2, s11, a2
	sw	a2, 180(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 128
	add	a2, s2, a2
	slli	t1, s1, 4
	andi	t1, t1, 192
	add	a6, a2, a6
	sw	a6, 36(sp)                      # 4-byte Folded Spill
	slli	a6, t1, 2
	add	a2, a2, a6
	sw	a2, 176(sp)                     # 4-byte Folded Spill
	lui	a2, 3
	addi	a6, a2, -1792
	add	s5, a5, a6
	addi	a6, a2, -1216
	add	a6, a5, a6
	sw	a6, 168(sp)                     # 4-byte Folded Spill
	addi	a6, a4, 1152
	add	t5, a5, a6
	slli	a5, s1, 1
	add	a5, a5, s2
	srli	t2, s1, 4
	slli	t3, t2, 2
	add	t3, t3, s2
	add	a5, a5, a6
	add	a6, t3, a6
	sw	a6, 160(sp)                     # 4-byte Folded Spill
	slli	a6, s1, 28
	srli	a6, a6, 30
	slli	t3, a6, 10
	add	a3, a3, t3
	addi	t3, a2, -1728
	addi	a2, a2, -1712
	slli	t1, t1, 1
	add	t1, s2, t1
	add	t3, t1, t3
	sw	t3, 156(sp)                     # 4-byte Folded Spill
	add	a2, t1, a2
	sw	a2, 152(sp)                     # 4-byte Folded Spill
	addi	a2, a4, -1920
	addi	a4, a4, 1216
	lw	t1, 312(sp)                     # 4-byte Folded Reload
	addi	a0, t1, 1
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	addi	a0, t1, 2
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	lw	a0, 316(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 6
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	fmv.w.x	fa7, zero
	fmv.w.x	ft8, t6
	add	a2, s2, a2
	sw	a2, 308(sp)                     # 4-byte Folded Spill
	add	t1, s2, a4
	add	t2, t2, t4
	sw	t2, 144(sp)                     # 4-byte Folded Spill
	li	a0, 255
	sub	a2, a0, s1
	lui	a0, 524288
	addi	a0, a0, 1
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	lui	a0, 32769
	addi	a0, a0, -1
	lui	a4, 208896
	addi	a4, a4, 1
	sw	a4, 140(sp)                     # 4-byte Folded Spill
	lui	a4, 8
	addi	a4, a4, -512
	sw	a4, 264(sp)                     # 4-byte Folded Spill
	li	a4, 31
	slli	a4, a4, 10
	sw	a4, 260(sp)                     # 4-byte Folded Spill
	sw	t1, 148(sp)                     # 4-byte Folded Spill
	add	a1, t1, a1
	sw	a1, 292(sp)                     # 4-byte Folded Spill
	slli	a6, a6, 9
	srli	a2, a2, 4
	add	a6, a6, s2
	slli	a1, a2, 5
	add	a1, a5, a1
	addi	a4, a5, 1216
	sw	a4, 136(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 6
	addi	a4, a6, 256
	sw	a4, 132(sp)                     # 4-byte Folded Spill
	sw	s2, 12(sp)                      # 4-byte Folded Spill
	add	a3, a3, s2
	add	a2, t5, a2
	addi	a3, a3, 512
	sw	a3, 128(sp)                     # 4-byte Folded Spill
	addi	s8, a2, 192
	addi	s10, a1, 1248
	andi	a1, s1, 12
	sw	a1, 124(sp)                     # 4-byte Folded Spill
	sw	t4, 24(sp)                      # 4-byte Folded Spill
	or	a5, s1, t4
	csrr	a1, tmask
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	lui	t2, 2048
	li	t3, 56
	lui	t4, 782336
	lui	s7, 258048
	lui	s4, 260096
	lui	s2, 512
	addi	a1, t5, 128
	sw	a1, 288(sp)                     # 4-byte Folded Spill
	lw	s1, 100(sp)                     # 4-byte Folded Reload
	sw	s5, 172(sp)                     # 4-byte Folded Spill
	sw	t5, 164(sp)                     # 4-byte Folded Spill
	sw	a5, 120(sp)                     # 4-byte Folded Spill
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_62 Depth 2
                                        #     Child Loop BB0_85 Depth 2
                                        #     Child Loop BB0_93 Depth 2
	lw	a1, 300(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	add	a1, s1, a1
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, s0, a2
	#NO_APP
	lw	t6, 308(sp)                     # 4-byte Folded Reload
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	lw	a3, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	lui	t6, 1046528
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s0, a7
	#NO_APP
	#APP
	csrr	a2, tid
	#NO_APP
	#APP
	csrr	a4, ng
	#NO_APP
	srli	s0, a2, 1
	slli	a1, a2, 1
	lw	a3, 308(sp)                     # 4-byte Folded Reload
	sw	a4, 284(sp)                     # 4-byte Folded Spill
	sub	a4, a3, a4
	slli	a3, a2, 2
	andi	a1, a1, 2
	sw	a1, 272(sp)                     # 4-byte Folded Spill
	slli	a1, s0, 7
	andi	a3, a3, 4
	sw	a3, 280(sp)                     # 4-byte Folded Spill
	or	a6, a1, a3
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	add	a6, a1, a6
	li	t1, -8
	fmv.s	ft0, fa7
	fmv.s	ft1, fa7
	fmv.s	ft2, fa7
	fmv.s	ft3, fa7
	fmv.s	ft4, fa7
	fmv.s	ft5, fa7
	fmv.s	ft6, fa7
	fmv.s	ft7, fa7
	fmv.s	fs0, fa7
	fmv.s	fs1, fa7
	fmv.s	fa0, fa7
	fmv.s	fa1, fa7
	fmv.s	fa2, fa7
	fmv.s	fa3, fa7
	fmv.s	fa4, fa7
	fmv.s	fa5, fa7
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a6)
	flw	fs9, -248(a6)
	flw	fs10, 0(a6)
	flw	fs11, 8(a6)
	or	a1, a4, t2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	addi	t1, t1, 8
	addi	a4, a4, 16
	addi	a6, a6, 16
	bltu	t1, t3, .LBB0_9
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	andi	a2, a2, 1
	slli	a1, s0, 6
	lw	a3, 176(sp)                     # 4-byte Folded Reload
	add	a1, a3, a1
	slli	a2, a2, 2
	add	a1, a1, a2
	fsw	ft0, 0(a1)
	fsw	ft2, 8(a1)
	fsw	ft4, 16(a1)
	fsw	ft6, 24(a1)
	fsw	ft1, 128(a1)
	fsw	ft3, 136(a1)
	fsw	ft5, 144(a1)
	fsw	ft7, 152(a1)
	fsw	fs0, 32(a1)
	fsw	fa0, 40(a1)
	fsw	fa2, 48(a1)
	fsw	fa4, 56(a1)
	fsw	fs1, 160(a1)
	fsw	fa1, 168(a1)
	fsw	fa3, 176(a1)
	fsw	fa5, 184(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	slt	a2, a5, s1
	vx_split	a1, a2
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	fmul.s	fa5, fa5, fa6
.LBB0_12:                               # %join_stub226
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a2, s0, 4
	sw	a2, 268(sp)                     # 4-byte Folded Spill
	vx_join	a1
	slt	a2, s1, a5
	vx_split_n	a1, a2
	fmv.s	fa3, ft8
	beqz	a2, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	fmul.s	fa3, fa4, fa6
.LBB0_14:                               # %join_stub225
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	addi	a1, s1, 2
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	fmul.s	fa4, fa4, fa6
.LBB0_16:                               # %join_stub224
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a1
	addi	a1, s1, 3
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	fmul.s	fa5, fa5, fa6
.LBB0_18:                               # %join_stub223
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, s1, 4
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	fmul.s	fa4, fa4, fa6
.LBB0_20:                               # %join_stub222
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a1
	addi	a1, s1, 5
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	fmul.s	fa5, fa5, fa6
.LBB0_22:                               # %join_stub221
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, s1, 6
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	fmul.s	fa4, fa4, fa6
.LBB0_24:                               # %join_stub220
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a1
	addi	a1, s1, 7
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	fmul.s	fa5, fa5, fa6
.LBB0_26:                               # %join_stub219
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, s1, 8
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	fmul.s	fa4, fa4, fa6
.LBB0_28:                               # %join_stub218
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a1
	addi	a1, s1, 9
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	fmul.s	fa5, fa5, fa6
.LBB0_30:                               # %join_stub217
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, s1, 10
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	fmul.s	fa4, fa4, fa6
.LBB0_32:                               # %join_stub216
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a1
	addi	a1, s1, 11
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa5, t6
	bnez	a2, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	fmul.s	fa5, fa5, fa6
.LBB0_34:                               # %join_stub215
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, s1, 12
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, t6
	bnez	a2, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	fmul.s	fa4, fa4, fa6
.LBB0_36:                               # %join_stub214
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a1
	addi	a1, s1, 13
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa5, t6
	bnez	a2, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	fmul.s	fa5, fa5, fa6
.LBB0_38:                               # %join_stub213
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, s1, 14
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa4, t6
	bnez	a2, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	fmul.s	fa4, fa4, fa6
.LBB0_40:                               # %join_stub212
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a1
	addi	a1, s1, 15
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.w.x	fa3, t6
	bnez	a2, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	fmul.s	fa3, fa3, fa6
.LBB0_42:                               # %join_stub211
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	s0, 276(sp)                     # 4-byte Folded Spill
	sw	s1, 312(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	vx_join	a1
	fmax.s	fa4, fa5, fa3
	lui	a1, 797408
	fmv.w.x	fa5, a1
	fmv.w.x	fa2, zero
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
	sw	a1, 316(sp)                     # 4-byte Folded Spill
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
	sw	a1, 304(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	s3, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	s6, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	ra, %pcrel_hi(.LCPI0_4)
	fsw	fa4, 0(t5)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 296(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa3, 0(t5)
.Lpcrel_hi5:
	auipc	t3, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	a6, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	a2, %pcrel_hi(.LCPI0_7)
	fmax.s	fa4, fa4, fa3
	fsw	fa4, 0(t5)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fa4, 0(a1)
	flw	fa3, 0(t5)
.Lpcrel_hi8:
	auipc	a1, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	s1, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	s11, %pcrel_hi(.LCPI0_10)
	fsub.s	fa3, fa4, fa3
	fle.s	a3, fa5, fa3
	fle.s	a4, fa3, fa2
	and	a3, a3, a4
	vx_split_n	a4, a3
	fmv.w.x	fa4, s4
	beqz	a3, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_6 Depth=1
	fmv.w.x	fa2, t4
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(s3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(s6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(ra)
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(t3)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	a3, fa2, rtz
	fcvt.s.w	fa2, a3
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(a2)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(a1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(s1)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi10)(s11)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	fmv.w.x	fa1, s7
	slli	a3, a3, 23
	add	a3, a3, s4
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a3
	fmul.s	fa3, fa3, fa2
	j	.LBB0_59
.LBB0_44:                               #   in Loop: Header=BB0_6 Depth=1
	feq.s	a3, fa3, fa3
	xori	a3, a3, 1
	vx_split	t1, a3
	bnez	a3, .LBB0_58
# %bb.45:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 316(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a3)
	lui	a3, 522240
	fmv.w.x	fa1, a3
	flt.s	a5, fa0, fa3
	vx_split	a3, a5
	bnez	a5, .LBB0_57
# %bb.46:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 304(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	a5, fa3, fa1
	vx_split	t2, a5
	bnez	a5, .LBB0_56
# %bb.47:                               #   in Loop: Header=BB0_6 Depth=1
	mv	s9, a0
	lui	a0, 782336
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(s3)
	fmv.w.x	fa2, s7
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	a5, fa0, fa1
	xor	a5, a5, zero
	snez	t4, a5
	vx_split	a5, t4
	fmv.s	fa0, fa2
	bnez	t4, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_6 Depth=1
	fmv.w.x	fa0, a0
.LBB0_49:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(s6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(ra)
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(t3)
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	t5, fa1, rtz
	fcvt.s.w	fa1, t5
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(a2)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(a1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(s1)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(s11)
	vx_join	a5
	slti	a5, t5, 128
	xori	a5, a5, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	t4, a5
	beqz	a5, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a0, 520192
	fmv.w.x	fa2, a0
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	mv	a0, s9
	j	.LBB0_55
.LBB0_51:                               #   in Loop: Header=BB0_6 Depth=1
	slti	s0, t5, -126
	slli	t5, t5, 23
	vx_split_n	a5, s0
	beqz	s0, .LBB0_53
# %bb.52:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a0, 309248
	add	t5, t5, a0
	fmv.w.x	fa2, t5
	fmul.s	fa3, fa3, fa2
	lui	a0, 210944
	fmv.w.x	fa2, a0
	fmul.s	fa2, fa3, fa2
	mv	a0, s9
	j	.LBB0_54
.LBB0_53:                               #   in Loop: Header=BB0_6 Depth=1
	add	t5, t5, s4
	fmv.w.x	fa2, t5
	fmul.s	fa2, fa3, fa2
	mv	a0, s9
.LBB0_54:                               # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_55:                               # %join_stub195
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t4
	lui	t4, 782336
.LBB0_56:                               # %join_stub196
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t2
	fmv.s	fa1, fa2
.LBB0_57:                               # %join_stub197
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a3
	fmv.s	fa3, fa1
.LBB0_58:                               # %join_stub198
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t1
.LBB0_59:                               # %join_stub210
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	lw	a3, 292(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a3, 256(sp)                     # 4-byte Folded Reload
	lw	a4, 312(sp)                     # 4-byte Folded Reload
	or	a4, a4, a3
	csrr	t1, tmask
	lw	t5, 144(sp)                     # 4-byte Folded Reload
	lw	t2, 160(sp)                     # 4-byte Folded Reload
	lw	s5, 288(sp)                     # 4-byte Folded Reload
	j	.LBB0_62
.LBB0_60:                               #   in Loop: Header=BB0_62 Depth=2
	fmv.w.x	fa2, t4
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(s3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(s6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(ra)
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(t3)
	fmadd.s	fa2, fa3, fa1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	a3, fa2, rtz
	fcvt.s.w	fa2, a3
	fmadd.s	fa3, fa2, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(a2)
	fmadd.s	fa3, fa2, ft0, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(a1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(s1)
	fmadd.s	fa1, fa3, fa1, ft1
	flw	ft1, %pcrel_lo(.Lpcrel_hi10)(s11)
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, ft0
	fmadd.s	fa2, fa3, fa2, ft1
	fmv.w.x	fa1, s7
	slli	a3, a3, 23
	add	a3, a3, s4
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	fmv.w.x	fa2, a3
	fmul.s	fa3, fa3, fa2
.LBB0_61:                               # %join_stub208
                                        #   in Loop: Header=BB0_62 Depth=2
	vx_join	s0
	fsw	fa3, 0(s5)
	addi	s5, s5, 64
	addi	t2, t2, 4
	addi	t5, t5, 1
	xor	a3, s5, s8
	seqz	a3, a3
	vx_pred_n	a3, t1
	bnez	a3, .LBB0_80
.LBB0_62:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a5, t5, a4
	vx_split	a3, a5
	fmv.w.x	fa3, t6
	bnez	a5, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_62 Depth=2
	flw	fa3, -1152(s5)
	fmul.s	fa3, fa3, fa6
.LBB0_64:                               # %join_stub209
                                        #   in Loop: Header=BB0_62 Depth=2
	vx_join	a3
	flw	fa2, 0(t2)
	fsub.s	fa3, fa3, fa2
	fmv.w.x	fa2, zero
	fle.s	a3, fa5, fa3
	fle.s	a5, fa3, fa2
	and	a3, a3, a5
	vx_split	s0, a3
	bnez	a3, .LBB0_60
# %bb.65:                               #   in Loop: Header=BB0_62 Depth=2
	feq.s	a3, fa3, fa3
	xori	a5, a3, 1
	vx_split	a3, a5
	bnez	a5, .LBB0_79
# %bb.66:                               #   in Loop: Header=BB0_62 Depth=2
	lw	a5, 316(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a5)
	flt.s	a5, fa1, fa3
	vx_split	s9, a5
	lui	s7, 522240
	fmv.w.x	fa1, s7
	lui	s7, 258048
	bnez	a5, .LBB0_78
# %bb.67:                               #   in Loop: Header=BB0_62 Depth=2
	lui	s4, 258048
	lui	s7, 782336
	lw	a5, 304(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	a5, fa3, fa1
	vx_split	t4, a5
	bnez	a5, .LBB0_77
# %bb.68:                               #   in Loop: Header=BB0_62 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(s3)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a5, fa0, fa1
	fmv.w.x	fa2, s4
	xor	a5, a5, zero
	snez	s4, a5
	vx_split	a5, s4
	fmv.s	fa0, fa2
	bnez	s4, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_62 Depth=2
	fmv.w.x	fa0, s7
.LBB0_70:                               #   in Loop: Header=BB0_62 Depth=2
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(s6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(ra)
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(t3)
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s4, fa1, rtz
	fcvt.s.w	fa1, s4
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(a2)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(a1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(s1)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(s11)
	vx_join	a5
	slti	a5, s4, 128
	xori	t6, a5, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa4
	fmadd.s	fa3, fa3, fa2, fa4
	vx_split_n	a5, t6
	beqz	t6, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_62 Depth=2
	lui	t6, 520192
	fmv.w.x	fa2, t6
	fmul.s	fa3, fa3, fa2
	fadd.s	fa2, fa3, fa3
	lui	t6, 1046528
	j	.LBB0_76
.LBB0_72:                               #   in Loop: Header=BB0_62 Depth=2
	slti	t6, s4, -126
	slli	s4, s4, 23
	vx_split_n	s7, t6
	beqz	t6, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_62 Depth=2
	lui	t6, 309248
	add	s4, s4, t6
	fmv.w.x	fa2, s4
	fmul.s	fa3, fa3, fa2
	lui	t6, 210944
	fmv.w.x	fa2, t6
	fmul.s	fa2, fa3, fa2
	j	.LBB0_75
.LBB0_74:                               #   in Loop: Header=BB0_62 Depth=2
	lui	t6, 260096
	add	s4, s4, t6
	fmv.w.x	fa2, s4
	fmul.s	fa2, fa3, fa2
.LBB0_75:                               # %join_stub199
                                        #   in Loop: Header=BB0_62 Depth=2
	vx_join	s7
	lui	t6, 1046528
.LBB0_76:                               # %join_stub200
                                        #   in Loop: Header=BB0_62 Depth=2
	vx_join	a5
.LBB0_77:                               # %join_stub201
                                        #   in Loop: Header=BB0_62 Depth=2
	vx_join	t4
	fmv.s	fa1, fa2
	lui	t4, 782336
	lui	s7, 258048
	lui	s4, 260096
.LBB0_78:                               # %join_stub202
                                        #   in Loop: Header=BB0_62 Depth=2
	vx_join	s9
	fmv.s	fa3, fa1
.LBB0_79:                               # %join_stub203
                                        #   in Loop: Header=BB0_62 Depth=2
	vx_join	a3
	j	.LBB0_61
.LBB0_80:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 232(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 228(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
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
	lw	s5, 172(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(s5)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 300(sp)                     # 4-byte Folded Reload
	lw	s0, 252(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	lw	a2, 312(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, s0, a2
	#NO_APP
	lw	t6, 308(sp)                     # 4-byte Folded Reload
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_82:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s0, a7
	#NO_APP
	csrr	a1, tmask
	lw	a2, 288(sp)                     # 4-byte Folded Reload
	lw	a3, 136(sp)                     # 4-byte Folded Reload
	lw	t5, 140(sp)                     # 4-byte Folded Reload
	lui	t6, 2048
	lui	s1, 817152
	lw	s6, 276(sp)                     # 4-byte Folded Reload
	j	.LBB0_85
.LBB0_83:                               #   in Loop: Header=BB0_85 Depth=2
	slli	a5, t2, 18
	srli	a5, a5, 31
	add	t2, t2, a0
	add	a5, t2, a5
	srli	a5, a5, 13
	or	a4, a5, a4
.LBB0_84:                               # %join_stub207
                                        #   in Loop: Header=BB0_85 Depth=2
	vx_join	a6
	sh	a4, 0(a3)
	addi	a3, a3, 32
	addi	a2, a2, 64
	xor	a4, a3, s10
	seqz	a4, a4
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_92
.LBB0_85:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 0(a2)
	slli	a5, a4, 1
	srli	a4, a4, 31
	srli	t2, a5, 1
	slli	a4, a4, 15
	add	a5, t2, s1
	srli	a5, a5, 24
	sltiu	a5, a5, 15
	vx_split	a6, a5
	bnez	a5, .LBB0_83
# %bb.86:                               #   in Loop: Header=BB0_85 Depth=2
	sltu	a5, t2, t5
	vx_split	t1, a5
	bnez	a5, .LBB0_91
# %bb.87:                               #   in Loop: Header=BB0_85 Depth=2
	srli	t3, t2, 23
	sltiu	t4, t3, 113
	vx_split_n	a5, t4
	beqz	t4, .LBB0_89
# %bb.88:                               #   in Loop: Header=BB0_85 Depth=2
	li	t4, 126
	sub	t4, t4, t3
	slli	t2, t2, 9
	li	s3, 125
	sub	t3, s3, t3
	srli	t2, t2, 9
	li	s3, -1
	sll	t3, s3, t3
	or	t2, t2, t6
	not	t3, t3
	add	t3, t2, t3
	srl	t2, t2, t4
	andi	t2, t2, 1
	add	t2, t3, t2
	srl	t2, t2, t4
	or	a4, t2, a4
	j	.LBB0_90
.LBB0_89:                               #   in Loop: Header=BB0_85 Depth=2
	lui	t3, 522240
	sltu	t3, t3, t2
	slli	t2, t2, 10
	srli	t2, t2, 23
	lw	t4, 264(sp)                     # 4-byte Folded Reload
	or	t2, t2, t4
	czero.eqz	t2, t2, t3
	lw	t4, 260(sp)                     # 4-byte Folded Reload
	czero.nez	t3, t4, t3
	or	a4, t3, a4
	or	a4, t2, a4
.LBB0_90:                               # %join_stub204
                                        #   in Loop: Header=BB0_85 Depth=2
	vx_join	a5
.LBB0_91:                               # %join_stub205
                                        #   in Loop: Header=BB0_85 Depth=2
	vx_join	t1
	j	.LBB0_84
.LBB0_92:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	add	a1, s6, a1
	lw	a6, 272(sp)                     # 4-byte Folded Reload
	lw	t6, 268(sp)                     # 4-byte Folded Reload
	or	a3, t6, a6
	add	a4, t6, a6
	slli	a5, s6, 8
	slli	a6, a6, 1
	slli	t6, t6, 1
	lw	a2, 308(sp)                     # 4-byte Folded Reload
	lw	t1, 284(sp)                     # 4-byte Folded Reload
	sub	a2, a2, t1
	slli	a3, a3, 1
	slli	a4, a4, 1
	lw	s11, 156(sp)                    # 4-byte Folded Reload
	add	t1, s11, a6
	slli	a1, a1, 2
	lw	t4, 152(sp)                     # 4-byte Folded Reload
	add	t2, t4, a6
	lw	s1, 280(sp)                     # 4-byte Folded Reload
	or	s1, a5, s1
	add	a6, t1, t6
	lw	t3, 148(sp)                     # 4-byte Folded Reload
	add	t3, t3, a1
	addi	a3, a3, 8
	addi	t5, a4, 64
	addi	a4, a4, 72
	add	t6, t2, t6
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	add	s1, a1, s1
	add	s3, s11, a3
	add	s6, s11, t5
	add	s11, s11, a4
	add	ra, t4, a3
	add	t5, t4, t5
	add	a4, t4, a4
	li	t1, -16
	li	a3, 48
.LBB0_93:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a6)
	flw	fa5, 0(t3)
	flw	fa4, -512(s1)
	flw	fa3, -504(s1)
	flw	fa2, -496(s1)
	flw	fa1, -488(s1)
	flw	ft1, 0(s1)
	flw	ft3, 8(s1)
	flw	ft5, 16(s1)
	flw	ft7, 24(s1)
	flw	fa0, -480(s1)
	flw	ft9, -472(s1)
	flw	ft10, -464(s1)
	flw	ft11, -456(s1)
	flw	fs1, 32(s1)
	flw	fs2, 40(s1)
	flw	fs3, 48(s1)
	flw	fs4, 56(s1)
	flw	fs5, 8(t3)
	flw	fs9, 0(s3)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, ft9
	fmul.s	fa2, fa5, ft10
	fmul.s	fa4, fa5, ft11
	flw	fs10, 0(s6)
	flw	fs11, 0(s11)
	fmul.s	ft1, ft1, fs5
	fmul.s	ft3, fs5, ft3
	fmul.s	ft5, fs5, ft5
	fmul.s	ft7, fs5, ft7
	fmul.s	fs1, fs5, fs1
	fmul.s	fa1, fs5, fs2
	fmul.s	fa3, fs5, fs3
	fmul.s	fa5, fs5, fs4
	or	a1, a2, s2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(t6)
	flw	fs9, 0(ra)
	flw	fs10, 0(t5)
	flw	fs11, 0(a4)
	addi	a1, a2, 16
	or	a1, a1, s2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	fsw	ft0, -512(s1)
	fsw	ft2, -504(s1)
	fsw	ft4, -496(s1)
	fsw	ft6, -488(s1)
	fsw	ft1, 0(s1)
	fsw	ft3, 8(s1)
	fsw	ft5, 16(s1)
	fsw	ft7, 24(s1)
	fsw	fs0, -480(s1)
	fsw	fa0, -472(s1)
	fsw	fa2, -464(s1)
	fsw	fa4, -456(s1)
	fsw	fs1, 32(s1)
	fsw	fa1, 40(s1)
	fsw	fa3, 48(s1)
	fsw	fa5, 56(s1)
	addi	t1, t1, 16
	addi	a2, a2, 512
	addi	s1, s1, 64
	bltu	t1, a3, .LBB0_93
# %bb.94:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a2, 248(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 292(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa3, 0(s5)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	t5, 164(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(t5)
	lw	a1, 296(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fa5, 0(a3)
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	s1, 312(sp)                     # 4-byte Folded Reload
	addi	s1, s1, 16
	lw	a1, 244(sp)                     # 4-byte Folded Reload
	slt	a1, s1, a1
	xori	a1, a1, 1
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	vx_pred_n	a1, a2
	lui	t6, 1046528
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	lui	t2, 2048
	li	t3, 56
	lui	t4, 782336
	beqz	a1, .LBB0_6
# %bb.95:                               # %.loopexit.loopexit
	lw	t4, 24(sp)                      # 4-byte Folded Reload
	lw	t1, 20(sp)                      # 4-byte Folded Reload
	lw	a0, 16(sp)                      # 4-byte Folded Reload
	lw	s2, 12(sp)                      # 4-byte Folded Reload
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	lw	t3, 4(sp)                       # 4-byte Folded Reload
	lw	t0, 96(sp)                      # 4-byte Folded Reload
	lw	s4, 256(sp)                     # 4-byte Folded Reload
	j	.LBB0_97
.LBB0_96:
	slli	t0, s0, 6
.LBB0_97:                               # %.loopexit
	slli	a1, a0, 18
	add	a0, s2, t3
	add	a1, t1, a1
	csrr	a2, tmask
	j	.LBB0_99
.LBB0_98:                               # %join_stub206
                                        #   in Loop: Header=BB0_99 Depth=1
	vx_join	a3
	sltiu	a3, s4, 1008
	addi	s4, s4, 16
	addi	a0, a0, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_101
.LBB0_99:                               # =>This Inner Loop Header: Depth=1
	srli	a5, s4, 6
	andi	a3, s4, 63
	or	a6, a5, t4
	or	a4, a3, t0
	slti	a3, a6, 1024
	slti	a7, a4, 64
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_98
# %bb.100:                              #   in Loop: Header=BB0_99 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 8
	add	a5, t2, a5
	flw	fa5, 0(a0)
	flw	fa4, 0(a5)
	add	a6, a1, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_98
.LBB0_101:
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
