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
	addi	sp, sp, -608
	sw	ra, 604(sp)                     # 4-byte Folded Spill
	sw	a0, 432(sp)
	lw	t2, 0(a0)
	lw	a2, 8(a0)
	lw	s11, 16(a0)
	lw	s2, 24(a0)
	sw	t2, 428(sp)
	sw	a2, 424(sp)
	sw	s11, 420(sp)
	sw	s2, 416(sp)
	#APP
	csrr	a3, 3286
	#NO_APP
	sw	a3, 412(sp)
	#APP
	csrr	s10, 3287
	#NO_APP
	sw	s10, 408(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	li	t5, 1023
	li	s3, 1
	slli	s9, a3, 4
	sw	a0, 404(sp)
	#APP
	csrr	s4, 3283
	#NO_APP
	slli	a3, s10, 8
	#APP
	csrr	s5, 3295
	#NO_APP
	csrr	a7, tmask
	srli	a1, s4, 6
	addi	a4, s4, 48
	addi	a5, s4, 32
	addi	t0, s4, 16
	sw	a1, 392(sp)                     # 4-byte Folded Spill
	add	a1, a1, a3
	srli	a6, a4, 6
	srli	a5, a5, 6
	srli	ra, t0, 6
	sw	a1, 368(sp)                     # 4-byte Folded Spill
	add	t0, a1, s9
	add	t1, a6, a3
	sw	a5, 388(sp)                     # 4-byte Folded Spill
	add	t3, a5, a3
	sw	ra, 384(sp)                     # 4-byte Folded Spill
	add	ra, ra, a3
	sw	t1, 364(sp)                     # 4-byte Folded Spill
	add	t1, t1, s9
	slli	a3, t0, 7
	sw	t3, 328(sp)                     # 4-byte Folded Spill
	add	t3, t3, s9
	add	t4, ra, s9
	slli	t6, t1, 7
	add	a3, t2, a3
	slli	s0, t3, 7
	slli	s1, t4, 7
	add	t6, t6, t2
	add	s0, s0, t2
	add	s1, s1, t2
	mv	t2, s4
	slli	a1, s4, 1
	sub	t5, t5, s4
	srli	t5, t5, 6
	add	t5, t0, t5
	addi	t5, t5, 1
	addi	t6, t6, 96
	addi	s0, s0, 64
	addi	s1, s1, 32
	slli	s3, s3, 11
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	mv	s4, s5
	sw	a1, 376(sp)                     # 4-byte Folded Spill
	j	.LBB0_2
.LBB0_1:                                # %join_stub244
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s6
	sh	s7, 96(s5)
	addi	t0, t0, 1
	addi	t6, t6, 128
	addi	t1, t1, 1
	addi	a3, a3, 128
	addi	s0, s0, 128
	addi	t3, t3, 1
	addi	s4, s4, 128
	addi	s1, s1, 128
	addi	t4, t4, 1
	xor	s5, t0, t5
	seqz	s5, s5
	vx_pred_n	s5, a7
	lw	a1, 376(sp)                     # 4-byte Folded Reload
	bnez	s5, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	s6, 0
	slt	s7, t0, s3
	vx_split_n	s5, s7
	beqz	s7, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	s6, a3, a1
	lh	s6, 0(s6)
.LBB0_4:                                # %join_stub247
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s5
	li	s7, 0
	add	s5, s4, a1
	slt	s8, t4, s3
	sh	s6, 0(s5)
	vx_split_n	s6, s8
	beqz	s8, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	s7, s1, a1
	lh	s7, 0(s7)
.LBB0_6:                                # %join_stub246
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s6
	li	s6, 0
	sh	s7, 32(s5)
	slt	s8, t3, s3
	vx_split_n	s7, s8
	beqz	s8, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	lw	s6, 376(sp)                     # 4-byte Folded Reload
	add	s6, s0, s6
	lh	s6, 0(s6)
.LBB0_8:                                # %join_stub245
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s7
	li	s7, 0
	sh	s6, 64(s5)
	slt	s8, t1, s3
	vx_split_n	s6, s8
	beqz	s8, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	lw	s7, 376(sp)                     # 4-byte Folded Reload
	add	s7, t6, s7
	lh	s7, 0(s7)
	j	.LBB0_1
.LBB0_10:
	li	a3, 1
	#APP
	csrr	a1, 3280
	#NO_APP
	#APP
	csrr	a5, 3282
	#NO_APP
	lw	a4, 36(sp)                      # 4-byte Folded Reload
	addi	t0, a4, 2047
	slli	a7, t2, 2
	li	t1, 1023
	slli	a3, a3, 11
	addi	t0, t0, 1
	sw	t0, 256(sp)                     # 4-byte Folded Spill
	sub	t0, t1, t2
	add	t4, a7, a3
	srli	t0, t0, 4
	add	a3, a4, t4
	slli	t0, t0, 6
	sw	a1, 400(sp)                     # 4-byte Folded Spill
	sw	a5, 396(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a1, a5
	#NO_APP
	add	t0, t4, t0
	add	t0, t0, a4
	addi	t0, t0, 64
	csrr	t1, tmask
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	t3, a3, t0
	seqz	t3, t3
	vx_pred_n	t3, t1
	beqz	t3, .LBB0_11
# %bb.12:
	lw	a1, 400(sp)                     # 4-byte Folded Reload
	lw	a5, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a5
	#NO_APP
	add	t0, a4, a7
	li	a3, 3
	lui	t6, 1046528
	lui	t1, 2
	slli	a3, a3, 11
	addi	t3, t1, -1984
	add	a3, t0, a3
	add	t3, a4, t3
	sw	a3, 316(sp)                     # 4-byte Folded Spill
	sw	t6, 0(a3)
	add	a3, t3, a7
	#APP
	.insn r 11, 4, 0, zero, a1, a5
	#NO_APP
	sw	a3, 252(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, a1, a5
	#NO_APP
	addi	s0, s9, 16
	bgtz	s0, .LBB0_13
	j	.LBB0_104
.LBB0_13:
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	sw	s2, 28(sp)                      # 4-byte Folded Spill
	sw	zero, 324(sp)                   # 4-byte Folded Spill
	slti	s1, s0, 256
	li	s2, 256
	slli	t3, t2, 5
	addi	s3, t1, -892
	addi	s4, t1, -888
	addi	s5, t1, -884
	addi	s6, t1, -880
	addi	s7, t1, -876
	addi	s8, t1, -872
	mv	a1, a4
	mv	t4, t2
	sw	s9, 32(sp)                      # 4-byte Folded Spill
	addi	s9, t1, -868
	mv	t5, s10
	addi	s10, t1, -252
	addi	a4, t1, -248
	mv	a5, ra
	addi	ra, t1, -244
	addi	a3, t1, -240
	fmv.w.x	fa4, t6
	addi	t6, t1, -236
	czero.nez	s2, s2, s1
	czero.eqz	s0, s0, s1
	lui	s1, 253952
	fmv.w.x	fa3, s1
	lui	s1, 797408
	fmv.w.x	fa2, s1
	add	s1, a1, t3
	or	t2, s0, s2
	sw	t2, 248(sp)                     # 4-byte Folded Spill
	li	s0, 31
	slli	s0, s0, 8
	add	s3, s1, s3
	sw	s3, 72(sp)                      # 4-byte Folded Spill
	add	s4, s1, s4
	sw	s4, 64(sp)                      # 4-byte Folded Spill
	add	s5, s1, s5
	sw	s5, 60(sp)                      # 4-byte Folded Spill
	add	s6, s1, s6
	sw	s6, 56(sp)                      # 4-byte Folded Spill
	add	s7, s1, s7
	sw	s7, 52(sp)                      # 4-byte Folded Spill
	add	s8, s1, s8
	sw	s8, 48(sp)                      # 4-byte Folded Spill
	add	s9, s1, s9
	sw	s9, 44(sp)                      # 4-byte Folded Spill
	add	s0, s1, s0
	sw	s0, 244(sp)                     # 4-byte Folded Spill
	add	s10, s1, s10
	sw	s10, 240(sp)                    # 4-byte Folded Spill
	add	a4, s1, a4
	sw	a4, 236(sp)                     # 4-byte Folded Spill
	add	ra, s1, ra
	sw	ra, 232(sp)                     # 4-byte Folded Spill
	mv	ra, a5
	add	a3, s1, a3
	sw	a3, 228(sp)                     # 4-byte Folded Spill
	add	t6, s1, t6
	sw	t6, 224(sp)                     # 4-byte Folded Spill
	addi	a3, t1, -232
	add	a3, s1, a3
	sw	a3, 220(sp)                     # 4-byte Folded Spill
	addi	a3, t1, -228
	add	a3, s1, a3
	sw	a3, 216(sp)                     # 4-byte Folded Spill
	slli	a6, a6, 7
	lw	t6, 392(sp)                     # 4-byte Folded Reload
	slli	t6, t6, 7
	lw	s0, 388(sp)                     # 4-byte Folded Reload
	slli	s0, s0, 7
	lw	a5, 384(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 7
	sw	t5, 20(sp)                      # 4-byte Folded Spill
	slli	a3, t5, 15
	slli	a4, a0, 7
	add	s1, a3, a4
	add	a4, a3, a6
	add	s2, a3, t6
	add	s3, a3, s0
	add	s4, a3, a5
	add	a4, a4, a2
	sw	a4, 392(sp)                     # 4-byte Folded Spill
	add	s2, a2, s2
	sw	s2, 320(sp)                     # 4-byte Folded Spill
	add	s3, s3, a2
	sw	s3, 388(sp)                     # 4-byte Folded Spill
	add	a3, s4, a2
	add	a6, s1, a6
	add	t6, s1, t6
	add	s0, s1, s0
	add	s1, s1, a5
	andi	t2, t4, 7
	srli	a4, t4, 3
	slli	a5, a4, 7
	slli	s2, t2, 1
	or	s2, a5, s2
	addi	a5, t1, -896
	add	a5, a1, a5
	slli	s3, t4, 3
	andi	s3, s3, 96
	add	t3, a5, t3
	sw	t3, 40(sp)                      # 4-byte Folded Spill
	slli	t3, s3, 2
	add	a5, a5, t3
	sw	a5, 208(sp)                     # 4-byte Folded Spill
	add	a5, a6, s11
	add	t6, s11, t6
	sw	t6, 360(sp)                     # 4-byte Folded Spill
	add	a6, s0, s11
	add	t5, s1, s11
	slli	a2, a0, 6
	addi	a0, t1, -1920
	addi	t3, t1, -320
	addi	t6, t1, 576
	addi	s0, t1, 320
	addi	s1, t1, -384
	addi	s4, t1, 256
	addi	s5, t1, 704
	addi	s6, t1, -1904
	addi	s7, t1, -1888
	addi	s8, t1, -1872
	addi	s9, t1, -1856
	addi	s10, t1, -1840
	addi	s11, t1, -1824
	addi	t1, t1, -1808
	fmv.w.x	fa5, zero
	add	s1, t0, s1
	sw	s1, 312(sp)                     # 4-byte Folded Spill
	add	s4, t0, s4
	sw	s4, 308(sp)                     # 4-byte Folded Spill
	add	s5, t0, s5
	sw	s5, 204(sp)                     # 4-byte Folded Spill
	add	s1, t0, a0
	slli	t0, a4, 2
	add	t0, t0, a1
	add	t0, t0, a0
	add	s2, s2, a1
	add	s2, s2, a0
	sw	s2, 200(sp)                     # 4-byte Folded Spill
	add	a0, a1, a0
	sw	a0, 356(sp)                     # 4-byte Folded Spill
	slli	a0, t4, 6
	andi	s4, a0, 768
	add	s5, a1, t3
	add	a0, a1, t6
	add	s6, a1, s6
	sw	s6, 192(sp)                     # 4-byte Folded Spill
	add	s7, a1, s7
	sw	s7, 188(sp)                     # 4-byte Folded Spill
	add	s8, a1, s8
	sw	s8, 184(sp)                     # 4-byte Folded Spill
	lw	s6, 376(sp)                     # 4-byte Folded Reload
	add	s9, a1, s9
	sw	s9, 180(sp)                     # 4-byte Folded Spill
	add	s10, a1, s10
	sw	s10, 176(sp)                    # 4-byte Folded Spill
	lw	s10, 324(sp)                    # 4-byte Folded Reload
	add	s11, a1, s11
	sw	s11, 172(sp)                    # 4-byte Folded Spill
	add	t1, a1, t1
	sw	t1, 168(sp)                     # 4-byte Folded Spill
	slli	s3, s3, 1
	add	s3, a1, s3
	add	s3, s3, s0
	sw	s3, 164(sp)                     # 4-byte Folded Spill
	add	s0, s6, s0
	li	t1, 511
	sub	t1, t1, t4
	li	t3, 127
	sub	t3, t3, t4
	li	s9, 1
	slli	s9, s9, 11
	lui	t6, 782336
	fmv.w.x	fa1, t6
	lui	t6, 258048
	fmv.w.x	fa0, t6
	lui	t6, 260096
	fmv.w.x	fa6, t6
	lui	t6, 32769
	addi	t6, t6, -1
	sw	t6, 160(sp)                     # 4-byte Folded Spill
	lui	t6, 208896
	addi	t6, t6, 1
	sw	t6, 156(sp)                     # 4-byte Folded Spill
	lui	t6, 8
	addi	t6, t6, -512
	sw	t6, 260(sp)                     # 4-byte Folded Spill
	andi	s2, a7, 4
	sw	s5, 196(sp)                     # 4-byte Folded Spill
	add	s5, s5, a7
	srli	a7, t3, 4
	slli	t3, a7, 6
	add	t3, s1, t3
	addi	t6, s1, 1664
	sw	t6, 300(sp)                     # 4-byte Folded Spill
	slli	a7, a7, 5
	add	a7, s0, a7
	add	s0, a1, s0
	sw	s0, 152(sp)                     # 4-byte Folded Spill
	srli	t1, t1, 6
	sw	s4, 384(sp)                     # 4-byte Folded Spill
	slli	t6, s4, 1
	add	t6, a1, t6
	lw	s0, 392(sp)                     # 4-byte Folded Reload
	addi	s1, s0, 96
	lw	s0, 388(sp)                     # 4-byte Folded Reload
	addi	s4, s0, 64
	addi	s7, a3, 32
	lw	a3, 368(sp)                     # 4-byte Folded Reload
	add	t1, a3, t1
	sw	a2, 8(sp)                       # 4-byte Folded Spill
	or	s0, t4, a2
	addi	a2, s0, 16
	slti	a2, a2, 64
	sw	a2, 140(sp)                     # 4-byte Folded Spill
	addi	a2, s0, 32
	slti	a2, a2, 64
	sw	a2, 136(sp)                     # 4-byte Folded Spill
	sw	s0, 144(sp)                     # 4-byte Folded Spill
	addi	a2, s0, 48
	slti	a2, a2, 64
	sw	a2, 132(sp)                     # 4-byte Folded Spill
	addi	a2, t0, 1536
	sw	a2, 128(sp)                     # 4-byte Folded Spill
	addi	a2, a5, 96
	sw	a2, 352(sp)                     # 4-byte Folded Spill
	addi	a2, a6, 64
	sw	a2, 348(sp)                     # 4-byte Folded Spill
	addi	a2, t5, 32
	sw	a2, 344(sp)                     # 4-byte Folded Spill
	addi	t1, t1, 1
	sw	t1, 124(sp)                     # 4-byte Folded Spill
	lw	t1, 320(sp)                     # 4-byte Folded Reload
	addi	a2, t3, 1728
	sw	a2, 336(sp)                     # 4-byte Folded Spill
	add	a7, a7, a1
	addi	a1, a7, 32
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	andi	a1, t4, 12
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	or	s8, t4, a2
	sw	t4, 24(sp)                      # 4-byte Folded Spill
	addi	t4, t4, -16
	sw	t4, 380(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	sw	a1, 108(sp)                     # 4-byte Folded Spill
	sw	t2, 212(sp)                     # 4-byte Folded Spill
	srli	s0, t2, 1
	sw	a4, 388(sp)                     # 4-byte Folded Spill
	add	a4, a4, a2
	sw	a4, 104(sp)                     # 4-byte Folded Spill
	mv	a6, a3
	addi	a1, t6, 16
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	addi	a1, t6, 32
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	addi	a1, t6, 48
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	addi	a1, t6, 64
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	addi	a1, t6, 80
	sw	a1, 84(sp)                      # 4-byte Folded Spill
	addi	a1, t6, 96
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	sw	t6, 148(sp)                     # 4-byte Folded Spill
	addi	a1, t6, 112
	sw	a1, 76(sp)                      # 4-byte Folded Spill
	lw	t2, 364(sp)                     # 4-byte Folded Reload
	lw	t5, 328(sp)                     # 4-byte Folded Reload
	sw	s5, 304(sp)                     # 4-byte Folded Spill
	sw	s8, 112(sp)                     # 4-byte Folded Spill
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_60 Depth 2
                                        #     Child Loop BB0_80 Depth 2
                                        #     Child Loop BB0_91 Depth 2
                                        #     Child Loop BB0_99 Depth 2
                                        #       Child Loop BB0_100 Depth 3
	lw	s3, 124(sp)                     # 4-byte Folded Reload
	add	s3, s3, s10
	csrr	a1, tmask
	mv	a2, ra
	mv	a3, s7
	lw	a4, 356(sp)                     # 4-byte Folded Reload
	mv	a7, t5
	sw	s4, 292(sp)                     # 4-byte Folded Spill
	mv	t0, s4
	sw	t1, 320(sp)                     # 4-byte Folded Spill
	mv	t3, t2
	sw	s1, 296(sp)                     # 4-byte Folded Spill
	mv	t6, s1
	sw	a6, 368(sp)                     # 4-byte Folded Spill
	mv	s1, a6
	j	.LBB0_16
.LBB0_15:                               # %join_stub240
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a5
	sh	s4, 96(a6)
	addi	s1, s1, 1
	addi	t6, t6, 128
	addi	t3, t3, 1
	addi	t1, t1, 128
	addi	t0, t0, 128
	addi	a7, a7, 1
	addi	a4, a4, 128
	addi	a3, a3, 128
	addi	a2, a2, 1
	xor	a5, s1, s3
	seqz	a5, a5
	vx_pred_n	a5, a1
	bnez	a5, .LBB0_24
.LBB0_16:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a5, 0
	slt	s4, s1, s9
	vx_split_n	a6, s4
	beqz	s4, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=2
	add	a5, t1, s6
	lh	a5, 0(a5)
.LBB0_18:                               # %join_stub243
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a6
	li	s4, 0
	add	a6, a4, s6
	slt	s5, a2, s9
	sh	a5, 0(a6)
	vx_split_n	a5, s5
	beqz	s5, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_16 Depth=2
	add	s4, a3, s6
	lh	s4, 0(s4)
.LBB0_20:                               # %join_stub242
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a5
	li	a5, 0
	sh	s4, 32(a6)
	slt	s5, a7, s9
	vx_split_n	s4, s5
	beqz	s5, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_16 Depth=2
	add	a5, t0, s6
	lh	a5, 0(a5)
.LBB0_22:                               # %join_stub241
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s4
	li	s4, 0
	sh	a5, 64(a6)
	slt	s5, t3, s9
	vx_split_n	a5, s5
	beqz	s5, .LBB0_15
# %bb.23:                               #   in Loop: Header=BB0_16 Depth=2
	add	s4, t6, s6
	lh	s4, 0(s4)
	j	.LBB0_15
.LBB0_24:                               #   in Loop: Header=BB0_14 Depth=1
	sw	t2, 364(sp)                     # 4-byte Folded Spill
	sw	s7, 288(sp)                     # 4-byte Folded Spill
	fmv.s	ft0, fa5
	fmv.s	ft1, fa5
	fmv.s	ft2, fa5
	fmv.s	ft3, fa5
	fmv.s	ft4, fa5
	fmv.s	ft5, fa5
	fmv.s	ft6, fa5
	fmv.s	ft7, fa5
	lw	a6, 400(sp)                     # 4-byte Folded Reload
	lw	t1, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a6, t1
	#NO_APP
	#APP
	csrr	s7, tid
	#NO_APP
	#APP
	csrr	s6, ng
	#NO_APP
	srli	s11, s7, 1
	slli	a1, s7, 1
	lw	a2, 356(sp)                     # 4-byte Folded Reload
	sub	a4, a2, s6
	lw	a2, 192(sp)                     # 4-byte Folded Reload
	sub	s4, a2, s6
	lw	a2, 188(sp)                     # 4-byte Folded Reload
	sub	s1, a2, s6
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	sub	t3, a2, s6
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	sub	a3, a2, s6
	andi	a1, a1, 2
	slli	t6, s11, 7
	sw	a1, 276(sp)                     # 4-byte Folded Spill
	slli	t4, a1, 1
	lw	s5, 148(sp)                     # 4-byte Folded Reload
	add	a1, s5, t6
	or	a5, t6, t4
	add	a1, a1, t4
	addi	t0, a5, 8
	addi	a2, a5, 256
	addi	a7, a5, 264
	add	a5, s5, t0
	flw	fs8, 0(a1)
	add	a1, s5, a2
	flw	fs9, 0(a5)
	add	a5, s5, a7
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	lui	s5, 2048
	or	a1, a4, s5
	lw	t2, 100(sp)                     # 4-byte Folded Reload
	add	a4, t2, t6
	add	a4, a4, t4
	add	a5, t2, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, t1
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, t2, a2
	flw	fs9, 0(a5)
	add	a4, t2, a7
	flw	fs10, 0(a1)
	flw	fs11, 0(a4)
	or	a1, s4, s5
	lw	t2, 96(sp)                      # 4-byte Folded Reload
	add	a4, t2, t6
	add	a4, a4, t4
	add	a5, t2, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, t1
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, t2, a2
	flw	fs9, 0(a5)
	add	a4, t2, a7
	flw	fs10, 0(a1)
	flw	fs11, 0(a4)
	or	a1, s1, s5
	lw	t2, 92(sp)                      # 4-byte Folded Reload
	add	a4, t2, t6
	add	a4, a4, t4
	add	a5, t2, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, t1
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, t2, a2
	flw	fs9, 0(a5)
	add	a4, t2, a7
	flw	fs10, 0(a1)
	flw	fs11, 0(a4)
	or	a1, t3, s5
	lw	t2, 88(sp)                      # 4-byte Folded Reload
	add	a4, t2, t6
	add	a4, a4, t4
	add	a5, t2, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, t1
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, t2, a2
	flw	fs9, 0(a5)
	add	a4, t2, a7
	flw	fs10, 0(a1)
	flw	fs11, 0(a4)
	or	a1, a3, s5
	lw	a5, 84(sp)                      # 4-byte Folded Reload
	add	a3, a5, t6
	add	a3, a3, t4
	add	a4, a5, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, t1
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, a5, a2
	flw	fs9, 0(a4)
	add	a3, a5, a7
	flw	fs10, 0(a1)
	flw	fs11, 0(a3)
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s6
	or	a1, a1, s5
	lw	a4, 80(sp)                      # 4-byte Folded Reload
	add	a3, a4, t6
	add	a3, a3, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, t1
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, a4, t0
	flw	fs9, 0(a1)
	add	a1, a4, a2
	flw	fs10, 0(a1)
	add	a1, a4, a7
	flw	fs11, 0(a1)
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s6
	or	a1, a1, s5
	lw	a3, 76(sp)                      # 4-byte Folded Reload
	add	t6, a3, t6
	sw	t4, 272(sp)                     # 4-byte Folded Spill
	add	t6, t6, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, t1
	#NO_APP
	flw	fs8, 0(t6)
	add	t0, a3, t0
	flw	fs9, 0(t0)
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	sw	s6, 284(sp)                     # 4-byte Folded Spill
	sub	a1, a1, s6
	andi	a4, s7, 1
	or	a1, a1, s5
	add	a2, a3, a2
	add	a7, a3, a7
	flw	fs10, 0(a2)
	flw	fs11, 0(a7)
	slli	a2, s11, 5
	sw	a4, 392(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 2
	lw	a3, 208(sp)                     # 4-byte Folded Reload
	add	a2, a3, a2
	sw	a4, 268(sp)                     # 4-byte Folded Spill
	add	a2, a2, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, t1
	#NO_APP
	fsw	ft0, 0(a2)
	fsw	ft2, 8(a2)
	fsw	ft4, 16(a2)
	fsw	ft6, 24(a2)
	fsw	ft1, 64(a2)
	fsw	ft3, 72(a2)
	fsw	ft5, 80(a2)
	fsw	ft7, 88(a2)
	#APP
	.insn r 11, 4, 0, zero, a6, t1
	#NO_APP
	slt	a2, s8, s10
	vx_split	a1, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_26:                               # %join_stub239
                                        #   in Loop: Header=BB0_14 Depth=1
	slli	a2, s11, 3
	sw	a2, 264(sp)                     # 4-byte Folded Spill
	vx_join	a1
	slt	a2, s10, s8
	vx_split_n	a1, a2
	fmv.s	ft2, fa4
	lui	s7, 260096
	lw	a6, 336(sp)                     # 4-byte Folded Reload
	lw	t4, 364(sp)                     # 4-byte Folded Reload
	beqz	a2, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft2, ft1, fa3
.LBB0_28:                               # %join_stub238
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a1
	addi	a1, s10, 2
	slt	a2, s8, a1
	vx_split	a1, a2
	fmv.s	ft1, fa4
	bnez	a2, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft1, ft1, fa3
.LBB0_30:                               # %join_stub237
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	ft2, ft0, ft2
	vx_join	a1
	addi	a1, s10, 3
	slt	a2, s8, a1
	vx_split	a1, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_32:                               # %join_stub236
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a1
	addi	a1, s10, 4
	slt	a2, s8, a1
	vx_split	a1, a2
	fmv.s	ft1, fa4
	bnez	a2, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft1, ft1, fa3
.LBB0_34:                               # %join_stub235
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	ft2, ft2, ft0
	vx_join	a1
	addi	a1, s10, 5
	slt	a2, s8, a1
	vx_split	a1, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_36:                               # %join_stub234
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a1
	addi	a1, s10, 6
	slt	a2, s8, a1
	vx_split	a1, a2
	fmv.s	ft1, fa4
	bnez	a2, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft1, ft1, fa3
.LBB0_38:                               # %join_stub233
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	ft0, ft2, ft0
	vx_join	a1
	addi	a1, s10, 7
	slt	a2, s8, a1
	vx_split	a1, a2
	fmv.s	ft2, fa4
	bnez	a2, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	ft2, 0(a2)
	fmul.s	ft2, ft2, fa3
.LBB0_40:                               # %join_stub232
                                        #   in Loop: Header=BB0_14 Depth=1
	sw	s11, 280(sp)                    # 4-byte Folded Spill
	sw	ra, 340(sp)                     # 4-byte Folded Spill
	fmax.s	ft0, ft0, ft1
	vx_join	a1
	fmax.s	ft0, ft0, ft2
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
	sw	a1, 372(sp)                     # 4-byte Folded Spill
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
	sw	a1, 332(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	s4, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	s6, %pcrel_hi(.LCPI0_3)
	lw	a4, 312(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a4)
	lw	a1, 400(sp)                     # 4-byte Folded Reload
	lw	a2, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a2
	#NO_APP
	lw	a3, 316(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a3)
	flw	ft1, 0(a4)
.Lpcrel_hi4:
	auipc	s5, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	t6, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	a7, %pcrel_hi(.LCPI0_6)
	fmax.s	ft0, ft0, ft1
	fsw	ft0, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, a1, a2
	#NO_APP
	flw	ft0, 0(a3)
	flw	ft1, 0(a4)
.Lpcrel_hi7:
	auipc	ra, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	s8, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	t0, %pcrel_hi(.LCPI0_9)
	fsub.s	ft0, ft0, ft1
	fle.s	a1, fa2, ft0
	fle.s	a2, ft0, fa5
	and	a3, a1, a2
	vx_split_n	a1, a3
.Lpcrel_hi10:
	auipc	a2, %pcrel_hi(.LCPI0_10)
	beqz	a3, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_14 Depth=1
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s4)
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(s6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(s5)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(t6)
	fmadd.s	ft1, ft0, ft1, fa1
	fcvt.w.s	a3, ft1, rtz
	fcvt.s.w	ft1, a3
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(a7)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(ra)
	flw	ft3, %pcrel_lo(.Lpcrel_hi8)(s8)
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(t0)
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	ft1, ft0, ft1, ft4
	slli	a3, a3, 23
	add	a3, a3, s7
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	fmv.w.x	ft1, a3
	fmul.s	ft0, ft0, ft1
	j	.LBB0_57
.LBB0_42:                               #   in Loop: Header=BB0_14 Depth=1
	feq.s	a3, ft0, ft0
	xori	a4, a3, 1
	vx_split	a3, a4
	bnez	a4, .LBB0_56
# %bb.43:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a4, 372(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi0)(a4)
	lui	a4, 522240
	fmv.w.x	ft1, a4
	flt.s	a5, ft2, ft0
	vx_split	a4, a5
	bnez	a5, .LBB0_55
# %bb.44:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a5, 332(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	a5, ft0, ft1
	vx_split	a6, a5
	fmv.s	ft1, fa5
	bnez	a5, .LBB0_54
# %bb.45:                               #   in Loop: Header=BB0_14 Depth=1
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s4)
	fmul.s	ft1, ft0, ft1
	fmv.w.x	ft2, zero
	fle.s	a5, ft2, ft1
	xor	a5, a5, zero
	snez	t1, a5
	vx_split	a5, t1
	fmv.s	ft2, fa0
	bnez	t1, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_14 Depth=1
	fmv.s	ft2, fa1
.LBB0_47:                               #   in Loop: Header=BB0_14 Depth=1
	fadd.s	ft1, ft1, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(s6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(s5)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(t6)
	flw	ft5, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	t3, ft1, rtz
	fcvt.s.w	ft1, t3
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(ra)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi8)(s8)
	flw	ft3, %pcrel_lo(.Lpcrel_hi9)(t0)
	fmadd.s	ft4, ft0, ft5, ft4
	fmadd.s	ft2, ft0, ft4, ft2
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(a2)
	vx_join	a5
	slti	a5, t3, 128
	xori	a5, a5, 1
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	vx_split_n	t1, a5
	beqz	a5, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_14 Depth=1
	lui	a5, 520192
	fmv.w.x	ft1, a5
	fmul.s	ft0, ft0, ft1
	fadd.s	ft1, ft0, ft0
	j	.LBB0_53
.LBB0_49:                               #   in Loop: Header=BB0_14 Depth=1
	slti	s1, t3, -126
	slli	t3, t3, 23
	vx_split_n	a5, s1
	beqz	s1, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_14 Depth=1
	lui	t2, 309248
	add	t3, t3, t2
	fmv.w.x	ft1, t3
	fmul.s	ft0, ft0, ft1
	lui	t2, 210944
	fmv.w.x	ft1, t2
	fmul.s	ft1, ft0, ft1
	j	.LBB0_52
.LBB0_51:                               #   in Loop: Header=BB0_14 Depth=1
	add	t3, t3, s7
	fmv.w.x	ft1, t3
	fmul.s	ft1, ft0, ft1
.LBB0_52:                               # %join_stub
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a5
.LBB0_53:                               # %join_stub212
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t1
.LBB0_54:                               # %join_stub213
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a6
	lw	a6, 336(sp)                     # 4-byte Folded Reload
.LBB0_55:                               # %join_stub214
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a4
	fmv.s	ft0, ft1
.LBB0_56:                               # %join_stub215
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a3
.LBB0_57:                               # %join_stub231
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a1
	lw	a1, 304(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a1)
	lw	a1, 400(sp)                     # 4-byte Folded Reload
	lw	a3, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a3
	#NO_APP
	sw	s10, 324(sp)                    # 4-byte Folded Spill
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	or	a1, s10, a1
	csrr	a3, tmask
	lw	s11, 104(sp)                    # 4-byte Folded Reload
	lw	t3, 128(sp)                     # 4-byte Folded Reload
	lw	s10, 300(sp)                    # 4-byte Folded Reload
	sw	t5, 328(sp)                     # 4-byte Folded Spill
	j	.LBB0_60
.LBB0_58:                               #   in Loop: Header=BB0_60 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s4)
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(s6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(s5)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(t6)
	fmadd.s	ft1, ft0, ft1, fa1
	fcvt.w.s	a4, ft1, rtz
	fcvt.s.w	ft1, a4
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(a7)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(ra)
	flw	ft3, %pcrel_lo(.Lpcrel_hi8)(s8)
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(t0)
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	ft1, ft0, ft1, ft4
	slli	a4, a4, 23
	add	a4, a4, s7
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	fmv.w.x	ft1, a4
	fmul.s	ft0, ft0, ft1
.LBB0_59:                               # %join_stub229
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	s1
	fsw	ft0, 0(s10)
	addi	s10, s10, 64
	addi	t3, t3, 8
	addi	s11, s11, 2
	xor	a4, s10, a6
	seqz	a4, a4
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_78
.LBB0_60:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a5, s11, a1
	vx_split	a4, a5
	fmv.s	ft0, fa4
	bnez	a5, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_60 Depth=2
	flw	ft0, -640(s10)
	fmul.s	ft0, ft0, fa3
.LBB0_62:                               # %join_stub230
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	a4
	flw	ft1, 0(t3)
	fsub.s	ft0, ft0, ft1
	fle.s	a4, fa2, ft0
	fle.s	a5, ft0, fa5
	and	a4, a4, a5
	vx_split	s1, a4
	bnez	a4, .LBB0_58
# %bb.63:                               #   in Loop: Header=BB0_60 Depth=2
	feq.s	a4, ft0, ft0
	xori	a5, a4, 1
	vx_split	a4, a5
	bnez	a5, .LBB0_77
# %bb.64:                               #   in Loop: Header=BB0_60 Depth=2
	lw	a5, 372(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi0)(a5)
	flt.s	a5, ft1, ft0
	vx_split	t1, a5
	lui	t2, 522240
	fmv.w.x	ft1, t2
	bnez	a5, .LBB0_76
# %bb.65:                               #   in Loop: Header=BB0_60 Depth=2
	lw	a5, 332(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	a5, ft0, ft1
	vx_split	a6, a5
	fmv.w.x	ft1, zero
	bnez	a5, .LBB0_75
# %bb.66:                               #   in Loop: Header=BB0_60 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s4)
	fmv.w.x	ft3, zero
	fmul.s	ft2, ft0, ft1
	fle.s	a5, ft3, ft2
	lui	s7, 258048
	fmv.w.x	ft1, s7
	xor	a5, a5, zero
	snez	s7, a5
	vx_split	a5, s7
	fmv.s	ft3, ft1
	bnez	s7, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_60 Depth=2
	lui	s7, 782336
	fmv.w.x	ft3, s7
.LBB0_68:                               #   in Loop: Header=BB0_60 Depth=2
	fadd.s	ft2, ft2, ft3
	flw	ft3, %pcrel_lo(.Lpcrel_hi3)(s6)
	flw	ft4, %pcrel_lo(.Lpcrel_hi4)(s5)
	flw	ft5, %pcrel_lo(.Lpcrel_hi5)(t6)
	flw	ft6, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s7, ft2, rtz
	fcvt.s.w	ft2, s7
	fmadd.s	ft0, ft2, ft3, ft0
	flw	ft3, %pcrel_lo(.Lpcrel_hi7)(ra)
	fmadd.s	ft0, ft2, ft4, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi8)(s8)
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(t0)
	fmadd.s	ft5, ft0, ft6, ft5
	fmadd.s	ft3, ft0, ft5, ft3
	fmadd.s	ft2, ft0, ft3, ft2
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft3, %pcrel_lo(.Lpcrel_hi10)(a2)
	vx_join	a5
	slti	a5, s7, 128
	xori	a5, a5, 1
	fmadd.s	ft2, ft0, ft2, ft3
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	vx_split_n	t2, a5
	beqz	a5, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_60 Depth=2
	lui	a5, 520192
	fmv.w.x	ft1, a5
	fmul.s	ft0, ft0, ft1
	fadd.s	ft1, ft0, ft0
	lui	s7, 260096
	j	.LBB0_74
.LBB0_70:                               #   in Loop: Header=BB0_60 Depth=2
	mv	t5, t4
	slti	a5, s7, -126
	slli	s7, s7, 23
	vx_split_n	t4, a5
	sw	t4, 68(sp)                      # 4-byte Folded Spill
	beqz	a5, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_60 Depth=2
	lui	a5, 309248
	add	s7, s7, a5
	fmv.w.x	ft1, s7
	fmul.s	ft0, ft0, ft1
	lui	a5, 210944
	fmv.w.x	ft1, a5
	fmul.s	ft1, ft0, ft1
	mv	t4, t5
	j	.LBB0_73
.LBB0_72:                               #   in Loop: Header=BB0_60 Depth=2
	lui	a5, 260096
	add	s7, s7, a5
	fmv.w.x	ft1, s7
	fmul.s	ft1, ft0, ft1
	mv	t4, t5
.LBB0_73:                               # %join_stub216
                                        #   in Loop: Header=BB0_60 Depth=2
	lw	a5, 68(sp)                      # 4-byte Folded Reload
	vx_join	a5
	lui	s7, 260096
	lw	t5, 328(sp)                     # 4-byte Folded Reload
.LBB0_74:                               # %join_stub217
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	t2
.LBB0_75:                               # %join_stub218
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	a6
	lw	a6, 336(sp)                     # 4-byte Folded Reload
.LBB0_76:                               # %join_stub219
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	t1
	fmv.s	ft0, ft1
.LBB0_77:                               # %join_stub220
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	a4
	j	.LBB0_59
.LBB0_78:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 400(sp)                     # 4-byte Folded Reload
	lw	a2, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a2
	#NO_APP
	lw	a3, 244(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a3)
	lw	a3, 240(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a3)
	lw	a3, 236(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a3)
	lw	a3, 232(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a3)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	lw	a3, 228(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a3)
	lw	a3, 224(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a3)
	lw	a3, 220(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a3)
	lw	a3, 216(sp)                     # 4-byte Folded Reload
	flw	ft4, 0(a3)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	fadd.s	ft0, ft0, ft4
	lw	a3, 308(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, a1, a2
	#NO_APP
	csrr	a1, tmask
	lw	a2, 340(sp)                     # 4-byte Folded Reload
	lw	a3, 344(sp)                     # 4-byte Folded Reload
	lw	a4, 356(sp)                     # 4-byte Folded Reload
	mv	a7, t5
	lw	t0, 348(sp)                     # 4-byte Folded Reload
	lw	t3, 360(sp)                     # 4-byte Folded Reload
	mv	t6, t4
	lw	s1, 352(sp)                     # 4-byte Folded Reload
	lw	s4, 368(sp)                     # 4-byte Folded Reload
	lw	s6, 376(sp)                     # 4-byte Folded Reload
	lw	s7, 144(sp)                     # 4-byte Folded Reload
	lw	s8, 140(sp)                     # 4-byte Folded Reload
	lw	s10, 136(sp)                    # 4-byte Folded Reload
	lw	s11, 132(sp)                    # 4-byte Folded Reload
	j	.LBB0_80
.LBB0_79:                               # %join_stub225
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	a5
	sh	t1, 96(a6)
	addi	s4, s4, 1
	addi	s1, s1, 128
	addi	t6, t6, 1
	addi	t3, t3, 128
	addi	t0, t0, 128
	addi	a7, a7, 1
	addi	a4, a4, 128
	addi	a3, a3, 128
	addi	a2, a2, 1
	xor	a5, s4, s3
	seqz	a5, a5
	vx_pred_n	a5, a1
	bnez	a5, .LBB0_88
.LBB0_80:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a5, 0
	slti	a6, s7, 64
	slt	t1, s4, s9
	and	t1, a6, t1
	vx_split_n	a6, t1
	beqz	t1, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_80 Depth=2
	add	a5, t3, s6
	lh	a5, 0(a5)
.LBB0_82:                               # %join_stub228
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	a6
	li	t1, 0
	add	a6, a4, s6
	slt	s5, a2, s9
	sh	a5, 0(a6)
	and	s5, s8, s5
	vx_split_n	a5, s5
	beqz	s5, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_80 Depth=2
	add	t1, a3, s6
	lh	t1, 0(t1)
.LBB0_84:                               # %join_stub227
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	a5
	li	a5, 0
	sh	t1, 32(a6)
	slt	t1, a7, s9
	and	s5, s10, t1
	vx_split_n	t1, s5
	beqz	s5, .LBB0_86
# %bb.85:                               #   in Loop: Header=BB0_80 Depth=2
	add	a5, t0, s6
	lh	a5, 0(a5)
.LBB0_86:                               # %join_stub226
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	t1
	li	t1, 0
	sh	a5, 64(a6)
	slt	a5, t6, s9
	and	s5, s11, a5
	vx_split_n	a5, s5
	beqz	s5, .LBB0_79
# %bb.87:                               #   in Loop: Header=BB0_80 Depth=2
	add	t1, s1, s6
	lh	t1, 0(t1)
	j	.LBB0_79
.LBB0_88:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 400(sp)                     # 4-byte Folded Reload
	lw	a2, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a2
	#NO_APP
	csrr	a1, tmask
	lw	a2, 300(sp)                     # 4-byte Folded Reload
	lw	a3, 152(sp)                     # 4-byte Folded Reload
	lw	t2, 160(sp)                     # 4-byte Folded Reload
	lw	t4, 156(sp)                     # 4-byte Folded Reload
	lw	t6, 120(sp)                     # 4-byte Folded Reload
	lui	s1, 817152
	li	s3, 126
	li	s4, 125
	li	s5, -1
	j	.LBB0_91
.LBB0_89:                               #   in Loop: Header=BB0_91 Depth=2
	slli	a7, a5, 18
	srli	a7, a7, 31
	add	a5, a5, t2
	add	a5, a5, a7
	srli	a5, a5, 13
	or	a4, a5, a4
.LBB0_90:                               # %join_stub224
                                        #   in Loop: Header=BB0_91 Depth=2
	vx_join	a6
	sh	a4, 0(a3)
	addi	a3, a3, 32
	addi	a2, a2, 64
	xor	a4, a3, t6
	seqz	a4, a4
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_98
.LBB0_91:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 0(a2)
	slli	a5, a4, 1
	srli	a4, a4, 31
	srli	a5, a5, 1
	slli	a4, a4, 15
	add	a6, a5, s1
	srli	a6, a6, 24
	sltiu	a7, a6, 15
	vx_split	a6, a7
	bnez	a7, .LBB0_89
# %bb.92:                               #   in Loop: Header=BB0_91 Depth=2
	sltu	t0, a5, t4
	vx_split	a7, t0
	bnez	t0, .LBB0_97
# %bb.93:                               #   in Loop: Header=BB0_91 Depth=2
	srli	t1, a5, 23
	sltiu	t3, t1, 113
	vx_split_n	t0, t3
	beqz	t3, .LBB0_95
# %bb.94:                               #   in Loop: Header=BB0_91 Depth=2
	sub	t3, s3, t1
	slli	a5, a5, 9
	sub	t1, s4, t1
	srli	a5, a5, 9
	sll	t1, s5, t1
	lui	t5, 2048
	or	a5, a5, t5
	not	t1, t1
	add	t1, a5, t1
	srl	a5, a5, t3
	andi	a5, a5, 1
	add	a5, t1, a5
	srl	a5, a5, t3
	or	a4, a5, a4
	j	.LBB0_96
.LBB0_95:                               #   in Loop: Header=BB0_91 Depth=2
	lui	t1, 522240
	sltu	t1, t1, a5
	slli	a5, a5, 10
	li	t3, 31
	slli	t3, t3, 10
	srli	a5, a5, 23
	czero.nez	t3, t3, t1
	lw	t5, 260(sp)                     # 4-byte Folded Reload
	or	a5, a5, t5
	czero.eqz	a5, a5, t1
	or	a4, t3, a4
	or	a4, a5, a4
.LBB0_96:                               # %join_stub221
                                        #   in Loop: Header=BB0_91 Depth=2
	vx_join	t0
.LBB0_97:                               # %join_stub222
                                        #   in Loop: Header=BB0_91 Depth=2
	vx_join	a7
	j	.LBB0_90
.LBB0_98:                               #   in Loop: Header=BB0_14 Depth=1
	li	a6, 0
	lw	a1, 400(sp)                     # 4-byte Folded Reload
	lw	a2, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a2
	#NO_APP
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	lw	a7, 280(sp)                     # 4-byte Folded Reload
	add	a1, a7, a1
	lw	t1, 164(sp)                     # 4-byte Folded Reload
	lw	a2, 272(sp)                     # 4-byte Folded Reload
	add	a2, t1, a2
	lw	t0, 264(sp)                     # 4-byte Folded Reload
	slli	a3, t0, 1
	lw	a5, 276(sp)                     # 4-byte Folded Reload
	or	a4, a5, t0
	add	a5, t0, a5
	slli	a7, a7, 8
	add	a2, a2, a3
	slli	a3, a4, 1
	slli	a5, a5, 1
	lw	a4, 256(sp)                     # 4-byte Folded Reload
	add	t0, a4, a7
	slli	t3, a1, 8
	slli	t6, a1, 2
	addi	a1, a1, 2
	add	a3, t1, a3
	add	a7, a5, t1
	lw	a5, 268(sp)                     # 4-byte Folded Reload
	add	t0, t0, a5
	add	t3, a4, t3
	lw	s4, 196(sp)                     # 4-byte Folded Reload
	add	t6, s4, t6
	slli	s3, a1, 8
	slli	a1, a1, 2
	add	s3, a4, s3
	add	s4, s4, a1
	addi	s5, t3, 8
	addi	t5, t3, 16
	addi	s6, t3, 24
	addi	t4, s3, 8
	addi	t2, s3, 16
	addi	s11, s3, 24
	lw	a1, 284(sp)                     # 4-byte Folded Reload
	sub	a1, a0, a1
	lw	ra, 200(sp)                     # 4-byte Folded Reload
.LBB0_99:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_100 Depth 3
	mv	a4, a6
	lw	a5, 392(sp)                     # 4-byte Folded Reload
	or	a5, a6, a5
	flw	ft6, 0(t6)
	flw	ft7, 0(s4)
	slli	a5, a5, 2
	add	a6, t3, a5
	add	t1, s3, a5
	add	s7, s5, a5
	add	s8, t4, a5
	add	s1, t5, a5
	add	s10, t2, a5
	flw	ft0, 0(a6)
	flw	ft1, 0(t1)
	flw	ft2, 0(s7)
	flw	ft3, 0(s8)
	add	a6, s6, a5
	add	a5, s11, a5
	flw	ft4, 0(s1)
	flw	ft5, 0(s10)
	flw	ft8, 0(a6)
	flw	fa7, 0(a5)
	csrr	a6, tmask
	mv	a5, ra
	lw	t1, 388(sp)                     # 4-byte Folded Reload
	lw	s7, 380(sp)                     # 4-byte Folded Reload
.LBB0_100:                              #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_99 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	s1, 0(a5)
	andi	s8, t1, 4
	andi	s10, t1, 3
	addi	s7, s7, 16
	addi	t1, t1, 2
	addi	a5, a5, 256
	or	s8, s8, s0
	or	s10, s2, s10
	slli	s8, s8, 3
	or	s8, s8, s10
	sltiu	s10, s7, 48
	slli	s8, s8, 1
	add	s8, a0, s8
	sh	s1, 0(s8)
	vx_pred	s10, a6
	bnez	s10, .LBB0_100
# %bb.101:                              #   in Loop: Header=BB0_99 Depth=2
	fmul.s	ft0, ft0, ft6
	fmul.s	ft1, ft1, ft7
	fmul.s	ft2, ft6, ft2
	fmul.s	ft3, ft7, ft3
	fmul.s	ft4, ft6, ft4
	fmul.s	ft5, ft7, ft5
	fmul.s	ft6, ft6, ft8
	lw	a6, 400(sp)                     # 4-byte Folded Reload
	lw	t1, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a6, t1
	#NO_APP
	flw	fs8, 0(a2)
	flw	fs9, 8(a3)
	flw	fs10, 32(a7)
	flw	fs11, 40(a7)
	fmul.s	ft7, ft7, fa7
	lw	a5, 384(sp)                     # 4-byte Folded Reload
	or	a5, a4, a5
	slli	a5, a5, 2
	add	a5, t0, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, t1
	#NO_APP
	fsw	ft0, 0(a5)
	fsw	ft2, 8(a5)
	fsw	ft4, 16(a5)
	fsw	ft6, 24(a5)
	fsw	ft1, 512(a5)
	fsw	ft3, 520(a5)
	fsw	ft5, 528(a5)
	fsw	ft7, 536(a5)
	addi	a6, a4, 8
	addi	ra, ra, 16
	li	a5, 56
	bltu	a4, a5, .LBB0_99
# %bb.102:                              #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 400(sp)                     # 4-byte Folded Reload
	lw	a2, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a2
	#NO_APP
	lw	s10, 324(sp)                    # 4-byte Folded Reload
	addi	s10, s10, 8
	lw	a6, 368(sp)                     # 4-byte Folded Reload
	addi	a6, a6, 8
	lw	s1, 296(sp)                     # 4-byte Folded Reload
	addi	s1, s1, 1024
	lw	a4, 252(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a4)
	lw	s5, 304(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(s5)
	lw	a3, 308(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a3)
	lw	t2, 364(sp)                     # 4-byte Folded Reload
	addi	t2, t2, 8
	lw	t1, 320(sp)                     # 4-byte Folded Reload
	addi	t1, t1, 1024
	lw	s4, 292(sp)                     # 4-byte Folded Reload
	addi	s4, s4, 1024
	fmadd.s	ft0, ft1, ft0, ft2
	lw	a5, 204(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, a1, a2
	#NO_APP
	lw	a3, 312(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a3)
	lw	t5, 328(sp)                     # 4-byte Folded Reload
	addi	t5, t5, 8
	lw	s7, 288(sp)                     # 4-byte Folded Reload
	addi	s7, s7, 1024
	lw	ra, 340(sp)                     # 4-byte Folded Reload
	addi	ra, ra, 8
	lw	a3, 316(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, a1, a2
	#NO_APP
	flw	ft0, 0(a5)
	lw	a3, 352(sp)                     # 4-byte Folded Reload
	addi	a3, a3, 1024
	sw	a3, 352(sp)                     # 4-byte Folded Spill
	lw	a3, 360(sp)                     # 4-byte Folded Reload
	addi	a3, a3, 1024
	sw	a3, 360(sp)                     # 4-byte Folded Spill
	lw	a3, 348(sp)                     # 4-byte Folded Reload
	addi	a3, a3, 1024
	sw	a3, 348(sp)                     # 4-byte Folded Spill
	fsw	ft0, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, a1, a2
	#NO_APP
	lw	a1, 344(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 1024
	sw	a1, 344(sp)                     # 4-byte Folded Spill
	lw	a1, 248(sp)                     # 4-byte Folded Reload
	slt	a1, s10, a1
	xori	a1, a1, 1
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	vx_pred_n	a1, a2
	lw	s6, 376(sp)                     # 4-byte Folded Reload
	lw	s8, 112(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_14
# %bb.103:                              # %.loopexit.loopexit
	lw	s2, 28(sp)                      # 4-byte Folded Reload
	lw	s9, 32(sp)                      # 4-byte Folded Reload
	lw	t2, 24(sp)                      # 4-byte Folded Reload
	lw	s10, 20(sp)                     # 4-byte Folded Reload
	lw	a4, 36(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	t0, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_105
.LBB0_104:
	slli	t0, a0, 6
.LBB0_105:                              # %.loopexit
	slli	a1, s10, 16
	add	a0, a4, t4
	add	a1, s2, a1
	csrr	a2, tmask
	j	.LBB0_107
.LBB0_106:                              # %join_stub223
                                        #   in Loop: Header=BB0_107 Depth=1
	vx_join	a3
	sltiu	a3, t2, 1008
	addi	t2, t2, 16
	addi	a0, a0, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_109
.LBB0_107:                              # =>This Inner Loop Header: Depth=1
	srli	a5, t2, 6
	andi	a3, t2, 63
	or	a6, a5, s9
	or	a4, a3, t0
	slti	a3, a6, 256
	slti	a7, a4, 64
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_106
# %bb.108:                              #   in Loop: Header=BB0_107 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 8
	add	a5, t3, a5
	flw	fa5, 0(a0)
	flw	fa4, 0(a5)
	add	a6, a1, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_106
.LBB0_109:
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
