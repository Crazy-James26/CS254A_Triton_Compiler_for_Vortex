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
	lw	t5, 0(a0)
	lw	a2, 8(a0)
	lw	s10, 16(a0)
	lw	s8, 24(a0)
	sw	t5, 428(sp)
	sw	a2, 424(sp)
	sw	s10, 420(sp)
	sw	s8, 416(sp)
	#APP
	csrr	a3, 3286
	#NO_APP
	sw	a3, 412(sp)
	#APP
	csrr	s9, 3287
	#NO_APP
	sw	s9, 408(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	li	a4, 1023
	sw	a0, 404(sp)
	#APP
	csrr	ra, 3283
	#NO_APP
	slli	s2, a3, 4
	slli	a3, s9, 7
	#APP
	csrr	a1, 3295
	#NO_APP
	srli	s11, ra, 6
	slli	a6, ra, 1
	addi	a5, ra, 48
	addi	t0, ra, 32
	addi	t1, ra, 16
	sub	t2, a4, ra
	mv	a4, a1
	add	a1, s11, a3
	srli	a7, a5, 6
	srli	a5, t0, 6
	srli	t4, t1, 6
	srli	t3, t2, 6
	sw	a1, 376(sp)                     # 4-byte Folded Spill
	add	t0, a1, s2
	add	t1, a7, a3
	sw	a5, 392(sp)                     # 4-byte Folded Spill
	add	a5, a5, a3
	sw	t4, 388(sp)                     # 4-byte Folded Spill
	add	a1, t4, a3
	sw	t1, 340(sp)                     # 4-byte Folded Spill
	add	t1, t1, s2
	slli	t4, t0, 7
	add	t2, a5, s2
	add	a3, a1, s2
	add	t6, t0, t3
	slli	s0, t1, 7
	add	t3, t5, t4
	slli	s1, t2, 7
	slli	s3, a3, 7
	addi	t4, t6, 1
	add	s0, s0, t5
	add	s1, s1, t5
	add	s3, s3, t5
	addi	t5, s0, 96
	addi	t6, s1, 64
	addi	s0, s3, 32
	csrr	s1, tmask
	mv	s3, a4
	j	.LBB0_2
.LBB0_1:                                # %join_stub244
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s5
	sh	s6, 96(s4)
	addi	t0, t0, 1
	addi	t5, t5, 128
	addi	t1, t1, 1
	addi	t3, t3, 128
	addi	t6, t6, 128
	addi	t2, t2, 1
	addi	s3, s3, 128
	addi	s0, s0, 128
	addi	a3, a3, 1
	xor	s4, t0, t4
	seqz	s4, s4
	vx_pred_n	s4, s1
	bnez	s4, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	s5, 0
	slti	s6, t0, 1024
	vx_split_n	s4, s6
	beqz	s6, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	s5, t3, a6
	lh	s5, 0(s5)
.LBB0_4:                                # %join_stub247
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s4
	li	s6, 0
	add	s4, s3, a6
	slti	s7, a3, 1024
	sh	s5, 0(s4)
	vx_split_n	s5, s7
	beqz	s7, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	s6, s0, a6
	lh	s6, 0(s6)
.LBB0_6:                                # %join_stub246
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s5
	li	s5, 0
	sh	s6, 32(s4)
	slti	s7, t2, 1024
	vx_split_n	s6, s7
	beqz	s7, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	s5, t6, a6
	lh	s5, 0(s5)
.LBB0_8:                                # %join_stub245
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s6
	li	s6, 0
	sh	s5, 64(s4)
	slti	s7, t1, 1024
	vx_split_n	s5, s7
	beqz	s7, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	s6, t5, a6
	lh	s6, 0(s6)
	j	.LBB0_1
.LBB0_10:
	li	a3, 1
	#APP
	csrr	t3, 3280
	#NO_APP
	#APP
	csrr	t4, 3282
	#NO_APP
	addi	t1, a4, 2047
	slli	t0, ra, 2
	li	t2, 1023
	slli	a3, a3, 11
	addi	t1, t1, 1
	sw	t1, 260(sp)                     # 4-byte Folded Spill
	sub	t1, t2, ra
	add	s1, t0, a3
	srli	t1, t1, 4
	add	a3, a4, s1
	slli	t1, t1, 6
	sw	t3, 400(sp)                     # 4-byte Folded Spill
	sw	t4, 396(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	add	t1, s1, t1
	add	t1, t1, a4
	addi	t1, t1, 64
	csrr	t2, tmask
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	t3, a3, t1
	seqz	t3, t3
	vx_pred_n	t3, t2
	beqz	t3, .LBB0_11
# %bb.12:
	lw	t4, 400(sp)                     # 4-byte Folded Reload
	lw	t5, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	add	t1, a4, t0
	li	a3, 3
	lui	t6, 1046528
	lui	t2, 2
	slli	a3, a3, 11
	addi	t3, t2, -1984
	add	a3, t1, a3
	add	t3, a4, t3
	sw	a3, 328(sp)                     # 4-byte Folded Spill
	sw	t6, 0(a3)
	add	a3, t3, t0
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	sw	a3, 256(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	addi	s0, s2, 16
	bgtz	s0, .LBB0_13
	j	.LBB0_104
.LBB0_13:
	sw	s1, 16(sp)                      # 4-byte Folded Spill
	sw	t3, 20(sp)                      # 4-byte Folded Spill
	sw	s8, 36(sp)                      # 4-byte Folded Spill
	sw	zero, 336(sp)                   # 4-byte Folded Spill
	slti	s1, s0, 128
	li	t4, 128
	slli	t3, ra, 5
	sw	t0, 384(sp)                     # 4-byte Folded Spill
	addi	s3, t2, -892
	addi	s4, t2, -888
	addi	s5, t2, -884
	addi	s6, t2, -880
	addi	s7, t2, -876
	addi	s8, t2, -872
	sw	a1, 368(sp)                     # 4-byte Folded Spill
	mv	a1, a4
	addi	a4, t2, -868
	sw	a5, 372(sp)                     # 4-byte Folded Spill
	addi	a5, t2, -252
	mv	t0, s11
	addi	s11, t2, -248
	sw	s2, 40(sp)                      # 4-byte Folded Spill
	mv	t5, ra
	addi	ra, t2, -244
	addi	a3, t2, -240
	fmv.w.x	fa4, t6
	addi	t6, t2, -236
	czero.nez	s2, t4, s1
	czero.eqz	s0, s0, s1
	lui	s1, 253952
	fmv.w.x	fa3, s1
	lui	s1, 797408
	fmv.w.x	fa2, s1
	add	s1, a1, t3
	or	t4, s0, s2
	sw	t4, 252(sp)                     # 4-byte Folded Spill
	li	s0, 31
	slli	s0, s0, 8
	add	s3, s1, s3
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	add	s4, s1, s4
	sw	s4, 68(sp)                      # 4-byte Folded Spill
	add	s5, s1, s5
	sw	s5, 64(sp)                      # 4-byte Folded Spill
	add	s6, s1, s6
	sw	s6, 60(sp)                      # 4-byte Folded Spill
	add	s7, s1, s7
	sw	s7, 56(sp)                      # 4-byte Folded Spill
	add	s8, s1, s8
	sw	s8, 52(sp)                      # 4-byte Folded Spill
	add	a4, s1, a4
	sw	a4, 48(sp)                      # 4-byte Folded Spill
	add	s0, s1, s0
	sw	s0, 248(sp)                     # 4-byte Folded Spill
	add	a5, s1, a5
	sw	a5, 244(sp)                     # 4-byte Folded Spill
	add	s11, s1, s11
	sw	s11, 240(sp)                    # 4-byte Folded Spill
	add	ra, s1, ra
	sw	ra, 236(sp)                     # 4-byte Folded Spill
	add	a3, s1, a3
	sw	a3, 232(sp)                     # 4-byte Folded Spill
	add	t6, s1, t6
	sw	t6, 228(sp)                     # 4-byte Folded Spill
	addi	a3, t2, -232
	add	a3, s1, a3
	sw	a3, 224(sp)                     # 4-byte Folded Spill
	addi	a3, t2, -228
	add	a3, s1, a3
	sw	a3, 220(sp)                     # 4-byte Folded Spill
	slli	a7, a7, 7
	slli	t6, t0, 7
	lw	s0, 392(sp)                     # 4-byte Folded Reload
	slli	s0, s0, 7
	lw	s1, 388(sp)                     # 4-byte Folded Reload
	slli	s1, s1, 7
	sw	s9, 28(sp)                      # 4-byte Folded Spill
	slli	a3, s9, 14
	slli	a4, a0, 7
	add	s2, a3, a4
	add	a4, a3, a7
	add	a5, a3, t6
	add	s3, a3, s0
	add	s4, a3, s1
	add	a4, a4, a2
	sw	a4, 392(sp)                     # 4-byte Folded Spill
	add	a5, a2, a5
	sw	a5, 332(sp)                     # 4-byte Folded Spill
	add	a4, s3, a2
	add	a5, s4, a2
	add	a7, s2, a7
	add	t6, s2, t6
	add	s0, s2, s0
	add	s1, s2, s1
	andi	ra, t5, 7
	srli	t4, t5, 3
	slli	a2, t4, 7
	slli	s2, ra, 1
	or	a2, a2, s2
	addi	s2, t2, -896
	add	s2, a1, s2
	slli	s3, t5, 3
	andi	s3, s3, 96
	add	t3, s2, t3
	sw	t3, 44(sp)                      # 4-byte Folded Spill
	slli	t3, s3, 2
	add	t3, s2, t3
	sw	t3, 212(sp)                     # 4-byte Folded Spill
	add	a7, a7, s10
	sw	a7, 388(sp)                     # 4-byte Folded Spill
	add	t6, s10, t6
	sw	t6, 364(sp)                     # 4-byte Folded Spill
	add	t3, s0, s10
	add	s1, s1, s10
	sw	s1, 380(sp)                     # 4-byte Folded Spill
	slli	a3, a0, 6
	addi	t6, t2, -1920
	addi	s0, t2, -320
	addi	s1, t2, 576
	addi	s2, t2, 320
	addi	a0, t2, -384
	addi	s4, t2, 256
	addi	s5, t2, 704
	addi	s6, t2, -1904
	addi	s7, t2, -1888
	addi	s8, t2, -1872
	addi	s9, t2, -1856
	addi	s10, t2, -1840
	addi	s11, t2, -1824
	addi	t2, t2, -1808
	fmv.w.x	fa5, zero
	add	a0, t1, a0
	sw	a0, 324(sp)                     # 4-byte Folded Spill
	add	s4, t1, s4
	sw	s4, 320(sp)                     # 4-byte Folded Spill
	lw	s4, 336(sp)                     # 4-byte Folded Reload
	add	s5, t1, s5
	sw	s5, 208(sp)                     # 4-byte Folded Spill
	add	t1, t1, t6
	slli	a0, t4, 2
	add	a0, a0, a1
	add	a7, a0, t6
	add	a2, a2, a1
	add	a2, a2, t6
	sw	a2, 204(sp)                     # 4-byte Folded Spill
	add	t6, a1, t6
	sw	t6, 360(sp)                     # 4-byte Folded Spill
	slli	a2, t5, 6
	andi	a0, a2, 768
	add	t0, a1, s0
	add	a2, a1, s1
	add	s6, a1, s6
	sw	s6, 196(sp)                     # 4-byte Folded Spill
	add	s7, a1, s7
	sw	s7, 192(sp)                     # 4-byte Folded Spill
	add	s8, a1, s8
	sw	s8, 188(sp)                     # 4-byte Folded Spill
	add	s9, a1, s9
	sw	s9, 184(sp)                     # 4-byte Folded Spill
	add	s10, a1, s10
	sw	s10, 180(sp)                    # 4-byte Folded Spill
	add	s11, a1, s11
	sw	s11, 176(sp)                    # 4-byte Folded Spill
	add	t2, a1, t2
	sw	t2, 172(sp)                     # 4-byte Folded Spill
	slli	s3, s3, 1
	add	s3, a1, s3
	add	s3, s3, s2
	sw	s3, 168(sp)                     # 4-byte Folded Spill
	add	s2, a6, s2
	li	t2, 511
	sub	t2, t2, t5
	li	t6, 127
	sub	t6, t6, t5
	lui	s0, 782336
	fmv.w.x	fa1, s0
	lui	s0, 258048
	fmv.w.x	fa0, s0
	lui	s0, 260096
	fmv.w.x	fa6, s0
	lui	s0, 32769
	addi	s0, s0, -1
	sw	s0, 164(sp)                     # 4-byte Folded Spill
	lui	s0, 208896
	addi	s0, s0, 1
	sw	s0, 160(sp)                     # 4-byte Folded Spill
	lui	s0, 8
	addi	s0, s0, -512
	sw	s0, 272(sp)                     # 4-byte Folded Spill
	lw	s3, 384(sp)                     # 4-byte Folded Reload
	andi	s5, s3, 4
	sw	t0, 200(sp)                     # 4-byte Folded Spill
	add	s3, t0, s3
	srli	t0, t6, 4
	slli	t6, t0, 6
	add	t6, t1, t6
	addi	t1, t1, 1664
	sw	t1, 312(sp)                     # 4-byte Folded Spill
	slli	t0, t0, 5
	add	t0, s2, t0
	add	s2, a1, s2
	sw	s2, 156(sp)                     # 4-byte Folded Spill
	srli	t1, t2, 6
	sw	a0, 384(sp)                     # 4-byte Folded Spill
	slli	t2, a0, 1
	add	t2, a1, t2
	lw	a0, 392(sp)                     # 4-byte Folded Reload
	addi	s0, a0, 96
	addi	s1, a4, 64
	addi	s6, a5, 32
	lw	a5, 372(sp)                     # 4-byte Folded Reload
	lw	a4, 376(sp)                     # 4-byte Folded Reload
	add	t1, a4, t1
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	or	a0, t5, a3
	addi	a3, a0, 16
	slti	a3, a3, 64
	sw	a3, 144(sp)                     # 4-byte Folded Spill
	addi	a3, a0, 32
	slti	s7, a3, 64
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	addi	a3, a0, 48
	slti	a3, a3, 64
	addi	a0, a7, 1536
	sw	a0, 132(sp)                     # 4-byte Folded Spill
	lw	a0, 388(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 96
	sw	a0, 356(sp)                     # 4-byte Folded Spill
	addi	a0, t3, 64
	sw	a0, 352(sp)                     # 4-byte Folded Spill
	lw	t3, 332(sp)                     # 4-byte Folded Reload
	lw	a0, 380(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 32
	sw	a0, 348(sp)                     # 4-byte Folded Spill
	addi	t1, t1, 1
	sw	t1, 128(sp)                     # 4-byte Folded Spill
	addi	a0, t6, 1728
	sw	a0, 268(sp)                     # 4-byte Folded Spill
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	add	t0, t0, a1
	lw	a1, 368(sp)                     # 4-byte Folded Reload
	addi	a0, t0, 32
	sw	a0, 124(sp)                     # 4-byte Folded Spill
	andi	a0, t5, 12
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	lw	a7, 40(sp)                      # 4-byte Folded Reload
	or	s9, t5, a7
	sw	t5, 32(sp)                      # 4-byte Folded Spill
	addi	t5, t5, -16
	sw	t5, 380(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	sw	ra, 216(sp)                     # 4-byte Folded Spill
	srli	ra, ra, 1
	sw	t4, 388(sp)                     # 4-byte Folded Spill
	add	t4, t4, a7
	sw	t4, 108(sp)                     # 4-byte Folded Spill
	mv	t4, a4
	addi	a0, t2, 16
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	addi	a0, t2, 32
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	addi	a0, t2, 48
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	addi	a0, t2, 64
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	addi	a0, t2, 80
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	addi	a0, t2, 96
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	sw	t2, 152(sp)                     # 4-byte Folded Spill
	addi	a0, t2, 112
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	lw	t5, 340(sp)                     # 4-byte Folded Reload
	sw	s3, 316(sp)                     # 4-byte Folded Spill
	sw	s7, 140(sp)                     # 4-byte Folded Spill
	sw	a3, 136(sp)                     # 4-byte Folded Spill
	sw	s9, 116(sp)                     # 4-byte Folded Spill
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_60 Depth 2
                                        #     Child Loop BB0_80 Depth 2
                                        #     Child Loop BB0_91 Depth 2
                                        #     Child Loop BB0_99 Depth 2
                                        #       Child Loop BB0_100 Depth 3
	lw	s3, 128(sp)                     # 4-byte Folded Reload
	add	s3, s3, s4
	csrr	a0, tmask
	sw	a1, 368(sp)                     # 4-byte Folded Spill
	mv	a3, s6
	lw	a4, 360(sp)                     # 4-byte Folded Reload
	sw	a5, 372(sp)                     # 4-byte Folded Spill
	mv	a7, a5
	sw	s1, 304(sp)                     # 4-byte Folded Spill
	mv	t0, s1
	sw	t3, 332(sp)                     # 4-byte Folded Spill
	mv	t6, t5
	sw	s0, 308(sp)                     # 4-byte Folded Spill
	mv	s1, t4
	j	.LBB0_16
.LBB0_15:                               # %join_stub240
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a5
	sh	t2, 96(t1)
	addi	s1, s1, 1
	addi	s0, s0, 128
	addi	t6, t6, 1
	addi	t3, t3, 128
	addi	t0, t0, 128
	addi	a7, a7, 1
	addi	a4, a4, 128
	addi	a3, a3, 128
	addi	a1, a1, 1
	xor	a5, s1, s3
	seqz	a5, a5
	vx_pred_n	a5, a0
	bnez	a5, .LBB0_24
.LBB0_16:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a5, 0
	slti	t2, s1, 1024
	vx_split_n	t1, t2
	beqz	t2, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=2
	add	a5, t3, a6
	lh	a5, 0(a5)
.LBB0_18:                               # %join_stub243
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t1
	li	t2, 0
	add	t1, a4, a6
	slti	s2, a1, 1024
	sh	a5, 0(t1)
	vx_split_n	a5, s2
	beqz	s2, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_16 Depth=2
	add	t2, a3, a6
	lh	t2, 0(t2)
.LBB0_20:                               # %join_stub242
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a5
	li	a5, 0
	sh	t2, 32(t1)
	slti	s2, a7, 1024
	vx_split_n	t2, s2
	beqz	s2, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_16 Depth=2
	add	a5, t0, a6
	lh	a5, 0(a5)
.LBB0_22:                               # %join_stub241
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t2
	li	t2, 0
	sh	a5, 64(t1)
	slti	s2, t6, 1024
	vx_split_n	a5, s2
	beqz	s2, .LBB0_15
# %bb.23:                               #   in Loop: Header=BB0_16 Depth=2
	add	t2, s0, a6
	lh	t2, 0(t2)
	j	.LBB0_15
.LBB0_24:                               #   in Loop: Header=BB0_14 Depth=1
	sw	s6, 300(sp)                     # 4-byte Folded Spill
	fmv.s	ft0, fa5
	fmv.s	ft1, fa5
	fmv.s	ft2, fa5
	fmv.s	ft3, fa5
	fmv.s	ft4, fa5
	fmv.s	ft5, fa5
	fmv.s	ft6, fa5
	fmv.s	ft7, fa5
	lw	t2, 400(sp)                     # 4-byte Folded Reload
	lw	s2, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t2, s2
	#NO_APP
	#APP
	csrr	t6, tid
	#NO_APP
	#APP
	csrr	s7, ng
	#NO_APP
	srli	s8, t6, 1
	slli	a0, t6, 1
	lw	a1, 360(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s7
	lw	a3, 196(sp)                     # 4-byte Folded Reload
	sub	s1, a3, s7
	lw	a3, 192(sp)                     # 4-byte Folded Reload
	sub	s0, a3, s7
	lw	a3, 188(sp)                     # 4-byte Folded Reload
	sub	t3, a3, s7
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	sub	a3, a3, s7
	andi	a0, a0, 2
	slli	t0, s8, 7
	sw	a0, 288(sp)                     # 4-byte Folded Spill
	slli	s10, a0, 1
	lw	s6, 152(sp)                     # 4-byte Folded Reload
	add	a0, s6, t0
	or	a4, t0, s10
	add	a5, a0, s10
	addi	a7, a4, 8
	addi	a0, a4, 256
	addi	a4, a4, 264
	add	t1, s6, a7
	flw	fs8, 0(a5)
	add	a5, s6, a0
	flw	fs9, 0(t1)
	add	t1, s6, a4
	flw	fs10, 0(a5)
	flw	fs11, 0(t1)
	lui	s6, 2048
	or	a1, a1, s6
	lw	s11, 104(sp)                    # 4-byte Folded Reload
	add	a5, s11, t0
	add	a5, a5, s10
	add	t1, s11, a7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, s2
	#NO_APP
	flw	fs8, 0(a5)
	add	a1, s11, a0
	flw	fs9, 0(t1)
	add	a5, s11, a4
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	or	a1, s1, s6
	lw	s1, 100(sp)                     # 4-byte Folded Reload
	add	a5, s1, t0
	add	a5, a5, s10
	add	t1, s1, a7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, s2
	#NO_APP
	flw	fs8, 0(a5)
	add	a1, s1, a0
	flw	fs9, 0(t1)
	add	a5, s1, a4
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	or	a1, s0, s6
	lw	s0, 96(sp)                      # 4-byte Folded Reload
	add	a5, s0, t0
	add	a5, a5, s10
	add	t1, s0, a7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, s2
	#NO_APP
	flw	fs8, 0(a5)
	add	a1, s0, a0
	flw	fs9, 0(t1)
	add	a5, s0, a4
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	or	a1, t3, s6
	lw	t3, 92(sp)                      # 4-byte Folded Reload
	add	a5, t3, t0
	add	a5, a5, s10
	add	t1, t3, a7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, s2
	#NO_APP
	flw	fs8, 0(a5)
	add	a1, t3, a0
	flw	fs9, 0(t1)
	add	a5, t3, a4
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	or	a1, a3, s6
	lw	t1, 88(sp)                      # 4-byte Folded Reload
	add	a3, t1, t0
	add	a3, a3, s10
	add	a5, t1, a7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, s2
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, t1, a0
	flw	fs9, 0(a5)
	add	a3, t1, a4
	flw	fs10, 0(a1)
	flw	fs11, 0(a3)
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s7
	or	a1, a1, s6
	lw	a5, 84(sp)                      # 4-byte Folded Reload
	add	a3, a5, t0
	add	a3, a3, s10
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, s2
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, a5, a7
	flw	fs9, 0(a1)
	add	a1, a5, a0
	flw	fs10, 0(a1)
	add	a1, a5, a4
	flw	fs11, 0(a1)
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s7
	or	a1, a1, s6
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	add	t0, a3, t0
	sw	s10, 284(sp)                    # 4-byte Folded Spill
	add	t0, t0, s10
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, s2
	#NO_APP
	flw	fs8, 0(t0)
	add	a7, a3, a7
	flw	fs9, 0(a7)
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	sw	s7, 296(sp)                     # 4-byte Folded Spill
	sub	a1, a1, s7
	andi	a5, t6, 1
	or	a1, a1, s6
	add	a0, a3, a0
	add	a4, a3, a4
	flw	fs10, 0(a0)
	flw	fs11, 0(a4)
	slli	a0, s8, 5
	sw	a5, 392(sp)                     # 4-byte Folded Spill
	slli	a5, a5, 2
	lw	a3, 212(sp)                     # 4-byte Folded Reload
	add	a0, a3, a0
	sw	a5, 280(sp)                     # 4-byte Folded Spill
	add	a0, a0, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, s2
	#NO_APP
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, t2, s2
	#NO_APP
	slt	a1, s9, s4
	vx_split	a0, a1
	fmv.s	ft0, fa4
	bnez	a1, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a1)
	fmul.s	ft0, ft0, fa3
.LBB0_26:                               # %join_stub239
                                        #   in Loop: Header=BB0_14 Depth=1
	slli	a1, s8, 3
	sw	a1, 276(sp)                     # 4-byte Folded Spill
	vx_join	a0
	lui	t6, 260096
	lw	t2, 268(sp)                     # 4-byte Folded Reload
	slt	a1, s4, s9
	vx_split_n	a0, a1
	fmv.s	ft2, fa4
	beqz	a1, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	fmul.s	ft2, ft1, fa3
.LBB0_28:                               # %join_stub238
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	addi	a0, s4, 2
	slt	a1, s9, a0
	vx_split	a0, a1
	fmv.s	ft1, fa4
	bnez	a1, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	fmul.s	ft1, ft1, fa3
.LBB0_30:                               # %join_stub237
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	ft2, ft0, ft2
	vx_join	a0
	addi	a0, s4, 3
	slt	a1, s9, a0
	vx_split	a0, a1
	fmv.s	ft0, fa4
	bnez	a1, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a1)
	fmul.s	ft0, ft0, fa3
.LBB0_32:                               # %join_stub236
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a0
	addi	a0, s4, 4
	slt	a1, s9, a0
	vx_split	a0, a1
	fmv.s	ft1, fa4
	bnez	a1, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	fmul.s	ft1, ft1, fa3
.LBB0_34:                               # %join_stub235
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	ft2, ft2, ft0
	vx_join	a0
	addi	a0, s4, 5
	slt	a1, s9, a0
	vx_split	a0, a1
	fmv.s	ft0, fa4
	bnez	a1, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a1)
	fmul.s	ft0, ft0, fa3
.LBB0_36:                               # %join_stub234
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a0
	addi	a0, s4, 6
	slt	a1, s9, a0
	vx_split	a0, a1
	fmv.s	ft1, fa4
	bnez	a1, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	fmul.s	ft1, ft1, fa3
.LBB0_38:                               # %join_stub233
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	ft0, ft2, ft0
	vx_join	a0
	addi	a0, s4, 7
	slt	a1, s9, a0
	vx_split	a0, a1
	fmv.s	ft2, fa4
	bnez	a1, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	flw	ft2, 0(a1)
	fmul.s	ft2, ft2, fa3
.LBB0_40:                               # %join_stub232
                                        #   in Loop: Header=BB0_14 Depth=1
	sw	s8, 292(sp)                     # 4-byte Folded Spill
	fmax.s	ft0, ft0, ft1
	vx_join	a0
	fmax.s	ft0, ft0, ft2
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_0)
	sw	a0, 376(sp)                     # 4-byte Folded Spill
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 344(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	s7, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	s9, %pcrel_hi(.LCPI0_3)
	lw	t0, 324(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(t0)
	lw	a3, 400(sp)                     # 4-byte Folded Reload
	lw	a5, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a3, a5
	#NO_APP
	lw	a7, 328(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a7)
	flw	ft1, 0(t0)
.Lpcrel_hi4:
	auipc	a1, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	a0, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	a4, %pcrel_hi(.LCPI0_6)
	fmax.s	ft0, ft0, ft1
	fsw	ft0, 0(t0)
	#APP
	.insn r 11, 4, 0, zero, a3, a5
	#NO_APP
	flw	ft0, 0(a7)
	flw	ft1, 0(t0)
.Lpcrel_hi7:
	auipc	s8, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	s6, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	s2, %pcrel_hi(.LCPI0_9)
	fsub.s	ft0, ft0, ft1
	fle.s	a3, fa2, ft0
	fle.s	a5, ft0, fa5
	and	a5, a3, a5
	vx_split_n	a3, a5
.Lpcrel_hi10:
	auipc	t0, %pcrel_hi(.LCPI0_10)
	beqz	a5, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_14 Depth=1
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(s9)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(a1)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(a0)
	fmadd.s	ft1, ft0, ft1, fa1
	fcvt.w.s	a5, ft1, rtz
	fcvt.s.w	ft1, a5
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(a4)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(s8)
	flw	ft3, %pcrel_lo(.Lpcrel_hi8)(s6)
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(s2)
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(t0)
	fmadd.s	ft1, ft0, ft1, ft4
	slli	a5, a5, 23
	add	a5, a5, t6
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	fmv.w.x	ft1, a5
	fmul.s	ft0, ft0, ft1
	j	.LBB0_57
.LBB0_42:                               #   in Loop: Header=BB0_14 Depth=1
	feq.s	a5, ft0, ft0
	xori	a5, a5, 1
	vx_split	a7, a5
	bnez	a5, .LBB0_56
# %bb.43:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a5, 376(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi0)(a5)
	lui	a5, 522240
	fmv.w.x	ft1, a5
	flt.s	a5, ft2, ft0
	vx_split	t3, a5
	bnez	a5, .LBB0_55
# %bb.44:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a5, 344(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	a5, ft0, ft1
	vx_split	t1, a5
	fmv.s	ft1, fa5
	bnez	a5, .LBB0_54
# %bb.45:                               #   in Loop: Header=BB0_14 Depth=1
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s7)
	fmul.s	ft1, ft0, ft1
	fmv.w.x	ft2, zero
	fle.s	a5, ft2, ft1
	xor	a5, a5, zero
	snez	t2, a5
	vx_split	a5, t2
	fmv.s	ft2, fa0
	bnez	t2, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_14 Depth=1
	fmv.s	ft2, fa1
.LBB0_47:                               #   in Loop: Header=BB0_14 Depth=1
	fadd.s	ft1, ft1, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(s9)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(a1)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(a0)
	flw	ft5, %pcrel_lo(.Lpcrel_hi6)(a4)
	fcvt.w.s	t2, ft1, rtz
	fcvt.s.w	ft1, t2
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(s8)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi8)(s6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi9)(s2)
	fmadd.s	ft4, ft0, ft5, ft4
	fmadd.s	ft2, ft0, ft4, ft2
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(t0)
	vx_join	a5
	slti	a5, t2, 128
	xori	a5, a5, 1
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	vx_split_n	s0, a5
	beqz	a5, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_14 Depth=1
	lui	a5, 520192
	fmv.w.x	ft1, a5
	fmul.s	ft0, ft0, ft1
	fadd.s	ft1, ft0, ft0
	lw	t2, 268(sp)                     # 4-byte Folded Reload
	j	.LBB0_53
.LBB0_49:                               #   in Loop: Header=BB0_14 Depth=1
	slti	s1, t2, -126
	slli	t2, t2, 23
	vx_split_n	a5, s1
	beqz	s1, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_14 Depth=1
	lui	s1, 309248
	add	t2, t2, s1
	fmv.w.x	ft1, t2
	fmul.s	ft0, ft0, ft1
	lui	t2, 210944
	fmv.w.x	ft1, t2
	fmul.s	ft1, ft0, ft1
	j	.LBB0_52
.LBB0_51:                               #   in Loop: Header=BB0_14 Depth=1
	add	t2, t2, t6
	fmv.w.x	ft1, t2
	fmul.s	ft1, ft0, ft1
.LBB0_52:                               # %join_stub
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a5
	lw	t2, 268(sp)                     # 4-byte Folded Reload
.LBB0_53:                               # %join_stub212
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s0
.LBB0_54:                               # %join_stub213
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t1
.LBB0_55:                               # %join_stub214
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t3
	fmv.s	ft0, ft1
.LBB0_56:                               # %join_stub215
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a7
.LBB0_57:                               # %join_stub231
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a3
	lw	a3, 316(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a3)
	lw	a3, 400(sp)                     # 4-byte Folded Reload
	lw	a5, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a3, a5
	#NO_APP
	sw	s4, 336(sp)                     # 4-byte Folded Spill
	lw	a3, 216(sp)                     # 4-byte Folded Reload
	or	s4, s4, a3
	csrr	a7, tmask
	lw	a3, 108(sp)                     # 4-byte Folded Reload
	lw	s11, 132(sp)                    # 4-byte Folded Reload
	lw	s1, 312(sp)                     # 4-byte Folded Reload
	sw	t5, 340(sp)                     # 4-byte Folded Spill
	j	.LBB0_60
.LBB0_58:                               #   in Loop: Header=BB0_60 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(s9)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(a1)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(a0)
	fmadd.s	ft1, ft0, ft1, fa1
	fcvt.w.s	a5, ft1, rtz
	fcvt.s.w	ft1, a5
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(a4)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(s8)
	flw	ft3, %pcrel_lo(.Lpcrel_hi8)(s6)
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(s2)
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(t0)
	fmadd.s	ft1, ft0, ft1, ft4
	slli	a5, a5, 23
	add	a5, a5, t6
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	fmv.w.x	ft1, a5
	fmul.s	ft0, ft0, ft1
.LBB0_59:                               # %join_stub229
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	t3
	fsw	ft0, 0(s1)
	addi	s1, s1, 64
	addi	s11, s11, 8
	addi	a3, a3, 2
	xor	a5, s1, t2
	seqz	a5, a5
	vx_pred_n	a5, a7
	bnez	a5, .LBB0_78
.LBB0_60:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	t1, a3, s4
	vx_split	a5, t1
	fmv.s	ft0, fa4
	bnez	t1, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_60 Depth=2
	flw	ft0, -640(s1)
	fmul.s	ft0, ft0, fa3
.LBB0_62:                               # %join_stub230
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	a5
	flw	ft1, 0(s11)
	fsub.s	ft0, ft0, ft1
	fle.s	a5, fa2, ft0
	fle.s	t1, ft0, fa5
	and	a5, a5, t1
	vx_split	t3, a5
	bnez	a5, .LBB0_58
# %bb.63:                               #   in Loop: Header=BB0_60 Depth=2
	feq.s	a5, ft0, ft0
	xori	a5, a5, 1
	vx_split	s0, a5
	bnez	a5, .LBB0_77
# %bb.64:                               #   in Loop: Header=BB0_60 Depth=2
	lw	a5, 376(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi0)(a5)
	flt.s	a5, ft1, ft0
	vx_split	s10, a5
	lui	t1, 522240
	fmv.w.x	ft1, t1
	bnez	a5, .LBB0_76
# %bb.65:                               #   in Loop: Header=BB0_60 Depth=2
	lw	a5, 344(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	a5, ft0, ft1
	vx_split	t1, a5
	fmv.w.x	ft1, zero
	bnez	a5, .LBB0_75
# %bb.66:                               #   in Loop: Header=BB0_60 Depth=2
	mv	t5, t4
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s7)
	fmv.w.x	ft3, zero
	fmul.s	ft2, ft0, ft1
	fle.s	a5, ft3, ft2
	lui	t2, 258048
	fmv.w.x	ft1, t2
	xor	a5, a5, zero
	snez	a5, a5
	vx_split	t2, a5
	fmv.s	ft3, ft1
	bnez	a5, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_60 Depth=2
	lui	a5, 782336
	fmv.w.x	ft3, a5
.LBB0_68:                               #   in Loop: Header=BB0_60 Depth=2
	fadd.s	ft2, ft2, ft3
	flw	ft3, %pcrel_lo(.Lpcrel_hi3)(s9)
	flw	ft4, %pcrel_lo(.Lpcrel_hi4)(a1)
	flw	ft5, %pcrel_lo(.Lpcrel_hi5)(a0)
	flw	ft6, %pcrel_lo(.Lpcrel_hi6)(a4)
	fcvt.w.s	a5, ft2, rtz
	fcvt.s.w	ft2, a5
	fmadd.s	ft0, ft2, ft3, ft0
	flw	ft3, %pcrel_lo(.Lpcrel_hi7)(s8)
	fmadd.s	ft0, ft2, ft4, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi8)(s6)
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(s2)
	fmadd.s	ft5, ft0, ft6, ft5
	fmadd.s	ft3, ft0, ft5, ft3
	fmadd.s	ft2, ft0, ft3, ft2
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft3, %pcrel_lo(.Lpcrel_hi10)(t0)
	vx_join	t2
	slti	t2, a5, 128
	xori	t2, t2, 1
	fmadd.s	ft2, ft0, ft2, ft3
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	vx_split_n	t4, t2
	sw	t4, 264(sp)                     # 4-byte Folded Spill
	beqz	t2, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_60 Depth=2
	lui	a5, 520192
	fmv.w.x	ft1, a5
	fmul.s	ft0, ft0, ft1
	fadd.s	ft1, ft0, ft0
	lw	t2, 268(sp)                     # 4-byte Folded Reload
	mv	t4, t5
	lw	t5, 340(sp)                     # 4-byte Folded Reload
	j	.LBB0_74
.LBB0_70:                               #   in Loop: Header=BB0_60 Depth=2
	slti	t2, a5, -126
	slli	a5, a5, 23
	vx_split_n	t4, t2
	sw	t4, 72(sp)                      # 4-byte Folded Spill
	beqz	t2, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_60 Depth=2
	lui	t2, 309248
	add	a5, a5, t2
	fmv.w.x	ft1, a5
	fmul.s	ft0, ft0, ft1
	lui	a5, 210944
	fmv.w.x	ft1, a5
	fmul.s	ft1, ft0, ft1
	lw	t2, 268(sp)                     # 4-byte Folded Reload
	mv	t4, t5
	j	.LBB0_73
.LBB0_72:                               #   in Loop: Header=BB0_60 Depth=2
	add	a5, a5, t6
	fmv.w.x	ft1, a5
	fmul.s	ft1, ft0, ft1
	lw	t2, 268(sp)                     # 4-byte Folded Reload
	mv	t4, t5
.LBB0_73:                               # %join_stub216
                                        #   in Loop: Header=BB0_60 Depth=2
	lw	a5, 72(sp)                      # 4-byte Folded Reload
	vx_join	a5
	lw	t5, 340(sp)                     # 4-byte Folded Reload
.LBB0_74:                               # %join_stub217
                                        #   in Loop: Header=BB0_60 Depth=2
	lw	a5, 264(sp)                     # 4-byte Folded Reload
	vx_join	a5
.LBB0_75:                               # %join_stub218
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	t1
.LBB0_76:                               # %join_stub219
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	s10
	fmv.s	ft0, ft1
.LBB0_77:                               # %join_stub220
                                        #   in Loop: Header=BB0_60 Depth=2
	vx_join	s0
	j	.LBB0_59
.LBB0_78:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 400(sp)                     # 4-byte Folded Reload
	lw	a1, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	lw	a3, 248(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a3)
	lw	a3, 244(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a3)
	lw	a3, 240(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a3)
	lw	a3, 236(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a3)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	lw	a3, 232(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a3)
	lw	a3, 228(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a3)
	lw	a3, 224(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a3)
	lw	a3, 220(sp)                     # 4-byte Folded Reload
	flw	ft4, 0(a3)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	fadd.s	ft0, ft0, ft4
	lw	a3, 320(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	csrr	a0, tmask
	lw	a1, 368(sp)                     # 4-byte Folded Reload
	lw	a3, 348(sp)                     # 4-byte Folded Reload
	lw	a4, 360(sp)                     # 4-byte Folded Reload
	lw	a7, 372(sp)                     # 4-byte Folded Reload
	lw	t0, 352(sp)                     # 4-byte Folded Reload
	lw	t3, 364(sp)                     # 4-byte Folded Reload
	mv	s0, t5
	lw	s1, 356(sp)                     # 4-byte Folded Reload
	mv	s2, t4
	lw	t6, 148(sp)                     # 4-byte Folded Reload
	lw	s6, 144(sp)                     # 4-byte Folded Reload
	lw	s7, 140(sp)                     # 4-byte Folded Reload
	lw	s8, 136(sp)                     # 4-byte Folded Reload
	j	.LBB0_80
.LBB0_79:                               # %join_stub225
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	a5
	sh	t2, 96(t1)
	addi	s2, s2, 1
	addi	s1, s1, 128
	addi	s0, s0, 1
	addi	t3, t3, 128
	addi	t0, t0, 128
	addi	a7, a7, 1
	addi	a4, a4, 128
	addi	a3, a3, 128
	addi	a1, a1, 1
	xor	a5, s2, s3
	seqz	a5, a5
	vx_pred_n	a5, a0
	bnez	a5, .LBB0_88
.LBB0_80:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a5, 0
	slti	t1, t6, 64
	slti	t2, s2, 1024
	and	t2, t1, t2
	vx_split_n	t1, t2
	beqz	t2, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_80 Depth=2
	add	a5, t3, a6
	lh	a5, 0(a5)
.LBB0_82:                               # %join_stub228
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	t1
	li	t2, 0
	add	t1, a4, a6
	slti	s4, a1, 1024
	sh	a5, 0(t1)
	and	s4, s6, s4
	vx_split_n	a5, s4
	beqz	s4, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_80 Depth=2
	add	t2, a3, a6
	lh	t2, 0(t2)
.LBB0_84:                               # %join_stub227
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	a5
	li	a5, 0
	sh	t2, 32(t1)
	slti	t2, a7, 1024
	and	s4, s7, t2
	vx_split_n	t2, s4
	beqz	s4, .LBB0_86
# %bb.85:                               #   in Loop: Header=BB0_80 Depth=2
	add	a5, t0, a6
	lh	a5, 0(a5)
.LBB0_86:                               # %join_stub226
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	t2
	li	t2, 0
	sh	a5, 64(t1)
	slti	a5, s0, 1024
	and	s4, s8, a5
	vx_split_n	a5, s4
	beqz	s4, .LBB0_79
# %bb.87:                               #   in Loop: Header=BB0_80 Depth=2
	add	t2, s1, a6
	lh	t2, 0(t2)
	j	.LBB0_79
.LBB0_88:                               #   in Loop: Header=BB0_14 Depth=1
	sw	t4, 376(sp)                     # 4-byte Folded Spill
	lw	a0, 400(sp)                     # 4-byte Folded Reload
	lw	a1, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	csrr	a0, tmask
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	lw	a3, 156(sp)                     # 4-byte Folded Reload
	lw	t4, 164(sp)                     # 4-byte Folded Reload
	lw	t5, 160(sp)                     # 4-byte Folded Reload
	lw	s0, 124(sp)                     # 4-byte Folded Reload
	lui	s1, 817152
	li	s2, 126
	li	s3, 125
	li	s4, -1
	j	.LBB0_91
.LBB0_89:                               #   in Loop: Header=BB0_91 Depth=2
	slli	t0, a5, 18
	srli	t0, t0, 31
	add	a5, a5, t4
	add	a5, a5, t0
	srli	a5, a5, 13
	or	a4, a5, a4
.LBB0_90:                               # %join_stub224
                                        #   in Loop: Header=BB0_91 Depth=2
	vx_join	a7
	sh	a4, 0(a3)
	addi	a3, a3, 32
	addi	a1, a1, 64
	xor	a4, a3, s0
	seqz	a4, a4
	vx_pred_n	a4, a0
	bnez	a4, .LBB0_98
.LBB0_91:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 0(a1)
	slli	a5, a4, 1
	srli	a4, a4, 31
	srli	a5, a5, 1
	slli	a4, a4, 15
	add	a7, a5, s1
	srli	a7, a7, 24
	sltiu	t0, a7, 15
	vx_split	a7, t0
	bnez	t0, .LBB0_89
# %bb.92:                               #   in Loop: Header=BB0_91 Depth=2
	sltu	t1, a5, t5
	vx_split	t0, t1
	bnez	t1, .LBB0_97
# %bb.93:                               #   in Loop: Header=BB0_91 Depth=2
	srli	t2, a5, 23
	sltiu	t3, t2, 113
	vx_split_n	t1, t3
	beqz	t3, .LBB0_95
# %bb.94:                               #   in Loop: Header=BB0_91 Depth=2
	sub	t3, s2, t2
	slli	a5, a5, 9
	sub	t2, s3, t2
	srli	a5, a5, 9
	sll	t2, s4, t2
	lui	t6, 2048
	or	a5, a5, t6
	not	t2, t2
	add	t2, a5, t2
	srl	a5, a5, t3
	andi	a5, a5, 1
	add	a5, t2, a5
	srl	a5, a5, t3
	or	a4, a5, a4
	j	.LBB0_96
.LBB0_95:                               #   in Loop: Header=BB0_91 Depth=2
	lui	t2, 522240
	sltu	t2, t2, a5
	slli	a5, a5, 10
	li	t3, 31
	slli	t3, t3, 10
	srli	a5, a5, 23
	czero.nez	t3, t3, t2
	lw	t6, 272(sp)                     # 4-byte Folded Reload
	or	a5, a5, t6
	czero.eqz	a5, a5, t2
	or	a4, t3, a4
	or	a4, a5, a4
.LBB0_96:                               # %join_stub221
                                        #   in Loop: Header=BB0_91 Depth=2
	vx_join	t1
.LBB0_97:                               # %join_stub222
                                        #   in Loop: Header=BB0_91 Depth=2
	vx_join	t0
	j	.LBB0_90
.LBB0_98:                               #   in Loop: Header=BB0_14 Depth=1
	li	t1, 0
	lw	a0, 400(sp)                     # 4-byte Folded Reload
	lw	a1, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	lw	a7, 292(sp)                     # 4-byte Folded Reload
	add	a1, a7, a1
	lw	t2, 168(sp)                     # 4-byte Folded Reload
	lw	a0, 284(sp)                     # 4-byte Folded Reload
	add	a0, t2, a0
	lw	t0, 276(sp)                     # 4-byte Folded Reload
	slli	a3, t0, 1
	lw	a5, 288(sp)                     # 4-byte Folded Reload
	or	a4, a5, t0
	add	a5, t0, a5
	slli	a7, a7, 8
	add	a0, a0, a3
	slli	a3, a4, 1
	slli	a4, a5, 1
	lw	a5, 260(sp)                     # 4-byte Folded Reload
	add	a7, a5, a7
	slli	t0, a1, 8
	slli	s1, a1, 2
	addi	a1, a1, 2
	add	a3, t2, a3
	add	a4, a4, t2
	lw	t2, 280(sp)                     # 4-byte Folded Reload
	add	a7, a7, t2
	add	t0, a5, t0
	lw	s3, 200(sp)                     # 4-byte Folded Reload
	add	s1, s3, s1
	slli	s2, a1, 8
	slli	a1, a1, 2
	add	s2, a5, s2
	add	s3, s3, a1
	addi	s4, t0, 8
	addi	t4, t0, 16
	addi	s6, t0, 24
	addi	t6, s2, 8
	addi	t5, s2, 16
	addi	s9, s2, 24
	lw	a1, 296(sp)                     # 4-byte Folded Reload
	sub	a1, a2, a1
	lw	s11, 204(sp)                    # 4-byte Folded Reload
.LBB0_99:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_100 Depth 3
	mv	s0, t1
	lw	a5, 392(sp)                     # 4-byte Folded Reload
	or	a5, t1, a5
	flw	ft6, 0(s1)
	flw	ft7, 0(s3)
	slli	a5, a5, 2
	add	t1, t0, a5
	add	t2, s2, a5
	add	s10, s4, a5
	add	s7, t6, a5
	add	t3, t4, a5
	add	s8, t5, a5
	flw	ft0, 0(t1)
	flw	ft1, 0(t2)
	flw	ft2, 0(s10)
	flw	ft3, 0(s7)
	add	t1, s6, a5
	add	a5, s9, a5
	flw	ft4, 0(t3)
	flw	ft5, 0(s8)
	flw	ft8, 0(t1)
	flw	fa7, 0(a5)
	csrr	t1, tmask
	mv	t2, s11
	lw	s10, 388(sp)                    # 4-byte Folded Reload
	lw	a5, 380(sp)                     # 4-byte Folded Reload
.LBB0_100:                              #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_99 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	t3, 0(t2)
	andi	s7, s10, 4
	andi	s8, s10, 3
	addi	a5, a5, 16
	addi	s10, s10, 2
	addi	t2, t2, 256
	or	s7, s7, ra
	or	s8, s5, s8
	slli	s7, s7, 3
	or	s7, s7, s8
	sltiu	s8, a5, 48
	slli	s7, s7, 1
	add	s7, a2, s7
	sh	t3, 0(s7)
	vx_pred	s8, t1
	bnez	s8, .LBB0_100
# %bb.101:                              #   in Loop: Header=BB0_99 Depth=2
	fmul.s	ft0, ft0, ft6
	fmul.s	ft1, ft1, ft7
	fmul.s	ft2, ft6, ft2
	fmul.s	ft3, ft7, ft3
	fmul.s	ft4, ft6, ft4
	fmul.s	ft5, ft7, ft5
	fmul.s	ft6, ft6, ft8
	lw	t1, 400(sp)                     # 4-byte Folded Reload
	lw	t2, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fs8, 0(a0)
	flw	fs9, 8(a3)
	flw	fs10, 32(a4)
	flw	fs11, 40(a4)
	fmul.s	ft7, ft7, fa7
	lw	a5, 384(sp)                     # 4-byte Folded Reload
	or	a5, s0, a5
	slli	a5, a5, 2
	add	a5, a7, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	fsw	ft0, 0(a5)
	fsw	ft2, 8(a5)
	fsw	ft4, 16(a5)
	fsw	ft6, 24(a5)
	fsw	ft1, 512(a5)
	fsw	ft3, 520(a5)
	fsw	ft5, 528(a5)
	fsw	ft7, 536(a5)
	addi	t1, s0, 8
	addi	s11, s11, 16
	li	a5, 56
	bltu	s0, a5, .LBB0_99
# %bb.102:                              #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 400(sp)                     # 4-byte Folded Reload
	lw	a3, 396(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a3
	#NO_APP
	lw	s4, 336(sp)                     # 4-byte Folded Reload
	addi	s4, s4, 8
	lw	t4, 376(sp)                     # 4-byte Folded Reload
	addi	t4, t4, 8
	lw	s0, 308(sp)                     # 4-byte Folded Reload
	addi	s0, s0, 1024
	lw	a7, 256(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a7)
	lw	s3, 316(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(s3)
	lw	a1, 320(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a1)
	lw	t5, 340(sp)                     # 4-byte Folded Reload
	addi	t5, t5, 8
	lw	t3, 332(sp)                     # 4-byte Folded Reload
	addi	t3, t3, 1024
	lw	s1, 304(sp)                     # 4-byte Folded Reload
	addi	s1, s1, 1024
	fmadd.s	ft0, ft1, ft0, ft2
	lw	t0, 208(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(t0)
	#APP
	.insn r 11, 4, 0, zero, a0, a3
	#NO_APP
	lw	a1, 324(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a1)
	lw	a5, 372(sp)                     # 4-byte Folded Reload
	addi	a5, a5, 8
	lw	s6, 300(sp)                     # 4-byte Folded Reload
	addi	s6, s6, 1024
	lw	a1, 368(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 8
	lw	a4, 328(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, a0, a3
	#NO_APP
	flw	ft0, 0(t0)
	lw	a4, 356(sp)                     # 4-byte Folded Reload
	addi	a4, a4, 1024
	sw	a4, 356(sp)                     # 4-byte Folded Spill
	lw	a4, 364(sp)                     # 4-byte Folded Reload
	addi	a4, a4, 1024
	sw	a4, 364(sp)                     # 4-byte Folded Spill
	lw	a4, 352(sp)                     # 4-byte Folded Reload
	addi	a4, a4, 1024
	sw	a4, 352(sp)                     # 4-byte Folded Spill
	fsw	ft0, 0(a7)
	#APP
	.insn r 11, 4, 0, zero, a0, a3
	#NO_APP
	lw	a0, 348(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 1024
	sw	a0, 348(sp)                     # 4-byte Folded Spill
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	slt	a0, s4, a0
	xori	a0, a0, 1
	lw	a3, 112(sp)                     # 4-byte Folded Reload
	vx_pred_n	a0, a3
	lw	s9, 116(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_14
# %bb.103:                              # %.loopexit.loopexit
	lw	s2, 40(sp)                      # 4-byte Folded Reload
	lw	s8, 36(sp)                      # 4-byte Folded Reload
	lw	ra, 32(sp)                      # 4-byte Folded Reload
	lw	s9, 28(sp)                      # 4-byte Folded Reload
	lw	a4, 24(sp)                      # 4-byte Folded Reload
	lw	t3, 20(sp)                      # 4-byte Folded Reload
	lw	s1, 16(sp)                      # 4-byte Folded Reload
	lw	t0, 12(sp)                      # 4-byte Folded Reload
	j	.LBB0_105
.LBB0_104:
	slli	t0, a0, 6
.LBB0_105:                              # %.loopexit
	slli	a1, s9, 15
	add	a0, a4, s1
	add	a1, s8, a1
	csrr	a2, tmask
	j	.LBB0_107
.LBB0_106:                              # %join_stub223
                                        #   in Loop: Header=BB0_107 Depth=1
	vx_join	a3
	sltiu	a3, ra, 1008
	addi	ra, ra, 16
	addi	a0, a0, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_109
.LBB0_107:                              # =>This Inner Loop Header: Depth=1
	srli	a5, ra, 6
	andi	a3, ra, 63
	or	a6, a5, s2
	or	a4, a3, t0
	slti	a3, a6, 128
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
