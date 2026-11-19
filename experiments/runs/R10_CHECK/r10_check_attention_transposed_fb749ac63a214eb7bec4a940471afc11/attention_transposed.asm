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
	addi	sp, sp, -624
	sw	ra, 620(sp)                     # 4-byte Folded Spill
	sw	a0, 456(sp)
	lw	s7, 0(a0)
	lw	s0, 8(a0)
	lw	t6, 16(a0)
	lw	a3, 24(a0)
	sw	s7, 452(sp)
	sw	s0, 448(sp)
	sw	t6, 444(sp)
	sw	a3, 440(sp)
	#APP
	csrr	a7, 3286
	#NO_APP
	sw	a7, 436(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 432(sp)
	#APP
	csrr	t5, 3288
	#NO_APP
	sw	t5, 428(sp)
	#APP
	csrr	s10, 3283
	#NO_APP
	#APP
	csrr	a4, 3295
	#NO_APP
	li	a5, 1023
	slli	a1, s10, 2
	sub	a6, a5, s10
	add	a5, a4, a1
	srli	a6, a6, 4
	add	t0, a1, a4
	slli	a6, a6, 6
	add	a6, a6, t0
	addi	a6, a6, 64
	csrr	t0, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	addi	a5, a5, 64
	xor	t1, a5, a6
	seqz	t1, t1
	vx_pred_n	t1, t0
	beqz	t1, .LBB0_1
# %bb.2:
	#APP
	csrr	t0, 3280
	#NO_APP
	#APP
	csrr	t1, 3282
	#NO_APP
	add	t3, a4, a1
	lui	a2, 1
	lui	a6, 1046528
	add	t2, t3, a2
	addi	a5, a2, 64
	add	t4, a4, a5
	add	a2, t4, a1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	sw	t2, 364(sp)                     # 4-byte Folded Spill
	sw	a6, 0(t2)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	sw	a2, 284(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	slli	s11, a7, 4
	addi	t2, s11, 16
	bgtz	t2, .LBB0_3
	j	.LBB0_175
.LBB0_3:
	sw	t4, 8(sp)                       # 4-byte Folded Spill
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	sw	zero, 408(sp)                   # 4-byte Folded Spill
	slti	t3, t2, 64
	li	t4, 64
	sw	t5, 416(sp)                     # 4-byte Folded Spill
	srli	t5, a7, 28
	sw	t6, 420(sp)                     # 4-byte Folded Spill
	srli	t6, a0, 26
	lui	a6, 3
	slli	a2, s10, 7
	sw	a2, 424(sp)                     # 4-byte Folded Spill
	czero.nez	t4, t4, t3
	mv	a5, s0
	czero.eqz	s0, t2, t3
	add	t3, t6, t5
	add	t2, a4, a2
	addi	t5, a6, -1788
	addi	t6, a6, -1784
	addi	s1, a6, -1780
	addi	s2, a6, -1776
	addi	s3, a6, -1772
	addi	s4, a6, -1768
	addi	s5, a6, -1764
	addi	s6, a6, -1760
	sw	s7, 412(sp)                     # 4-byte Folded Spill
	addi	s7, a6, -1756
	addi	s8, a6, -1752
	addi	s9, a6, -1748
	mv	a3, s10
	addi	s10, a6, -1744
	sw	s11, 304(sp)                    # 4-byte Folded Spill
	addi	s11, a6, -1740
	addi	ra, a6, -1736
	mv	a2, a0
	addi	a0, a6, -1732
	or	t4, s0, t4
	sw	t4, 276(sp)                     # 4-byte Folded Spill
	addi	t4, a6, -1728
	add	t5, t2, t5
	sw	t5, 272(sp)                     # 4-byte Folded Spill
	add	t6, t2, t6
	sw	t6, 268(sp)                     # 4-byte Folded Spill
	add	s1, t2, s1
	sw	s1, 264(sp)                     # 4-byte Folded Spill
	add	s2, t2, s2
	sw	s2, 260(sp)                     # 4-byte Folded Spill
	add	s3, t2, s3
	sw	s3, 256(sp)                     # 4-byte Folded Spill
	add	s4, t2, s4
	sw	s4, 252(sp)                     # 4-byte Folded Spill
	add	s5, t2, s5
	sw	s5, 248(sp)                     # 4-byte Folded Spill
	add	s6, t2, s6
	sw	s6, 244(sp)                     # 4-byte Folded Spill
	add	s7, t2, s7
	sw	s7, 240(sp)                     # 4-byte Folded Spill
	add	s8, t2, s8
	sw	s8, 236(sp)                     # 4-byte Folded Spill
	add	s9, t2, s9
	sw	s9, 232(sp)                     # 4-byte Folded Spill
	add	s10, t2, s10
	sw	s10, 228(sp)                    # 4-byte Folded Spill
	add	s11, t2, s11
	sw	s11, 224(sp)                    # 4-byte Folded Spill
	add	ra, t2, ra
	sw	ra, 220(sp)                     # 4-byte Folded Spill
	add	a0, t2, a0
	sw	a0, 216(sp)                     # 4-byte Folded Spill
	add	t4, t2, t4
	sw	t4, 212(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1724
	add	a0, t2, a0
	sw	a0, 208(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1720
	add	a0, t2, a0
	sw	a0, 204(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1716
	add	a0, t2, a0
	sw	a0, 200(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1712
	add	a0, t2, a0
	sw	a0, 196(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1708
	add	a0, t2, a0
	sw	a0, 192(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1704
	add	a0, t2, a0
	sw	a0, 188(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1700
	add	a0, t2, a0
	sw	a0, 184(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1696
	add	a0, t2, a0
	sw	a0, 180(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1692
	add	a0, t2, a0
	sw	a0, 176(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1688
	add	a0, t2, a0
	sw	a0, 172(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1684
	add	a0, t2, a0
	sw	a0, 168(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1680
	add	a0, t2, a0
	sw	a0, 164(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1676
	add	a0, t2, a0
	sw	a0, 160(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1672
	add	a0, t2, a0
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	addi	a0, a6, -1668
	add	a0, t2, a0
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	add	a0, a4, a1
	addi	t2, a6, 256
	add	t2, a0, t2
	sw	t2, 360(sp)                     # 4-byte Folded Spill
	addi	t2, a6, 1344
	add	a0, a0, t2
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	slli	t4, a2, 6
	lw	t2, 304(sp)                     # 4-byte Folded Reload
	add	t2, t4, t2
	sltu	t5, t2, t4
	sw	t2, 352(sp)                     # 4-byte Folded Spill
	add	t5, t3, t5
	addi	s1, a3, 48
	srli	s1, s1, 6
	addi	a0, a3, 32
	srli	s3, a0, 6
	lui	s2, 2
	addi	a0, s2, -1920
	slli	t3, s1, 1
	add	t3, t3, a0
	sw	t3, 392(sp)                     # 4-byte Folded Spill
	slli	t6, s3, 1
	add	a0, t6, a0
	sw	a0, 144(sp)                     # 4-byte Folded Spill
	slli	a7, a7, 11
	sw	a2, 4(sp)                       # 4-byte Folded Spill
	slli	a0, a2, 13
	add	s7, a0, a7
	addi	a7, a3, 16
	srli	s5, a7, 6
	lw	t3, 416(sp)                     # 4-byte Folded Reload
	slli	a7, t3, 7
	add	a7, a0, a7
	srli	s6, a3, 6
	slli	t6, s6, 7
	add	s0, a0, t6
	add	t6, a7, t6
	slli	s4, s1, 7
	slli	s8, s3, 7
	slli	s9, s5, 7
	add	s10, a0, s4
	add	s11, a0, s8
	add	a0, a0, s9
	add	s4, a7, s4
	add	s8, a7, s8
	add	s9, a7, s9
	sltiu	a7, t2, 113
	czero.nez	ra, a7, t5
	add	s0, a5, s0
	sw	s0, 368(sp)                     # 4-byte Folded Spill
	add	s10, s10, a5
	sw	s10, 388(sp)                    # 4-byte Folded Spill
	add	s11, s11, a5
	sw	s11, 384(sp)                    # 4-byte Folded Spill
	add	a0, a0, a5
	sw	a0, 380(sp)                     # 4-byte Folded Spill
	lw	a0, 420(sp)                     # 4-byte Folded Reload
	add	t6, a0, t6
	sw	t6, 396(sp)                     # 4-byte Folded Spill
	add	s4, s4, a0
	sw	s4, 376(sp)                     # 4-byte Folded Spill
	add	s8, s8, a0
	sw	s8, 372(sp)                     # 4-byte Folded Spill
	add	a0, s9, a0
	sw	a0, 356(sp)                     # 4-byte Folded Spill
	slli	a0, a3, 28
	srli	s4, a0, 30
	slli	a0, s4, 9
	or	a0, s7, a0
	lw	a5, 412(sp)                     # 4-byte Folded Reload
	add	s7, s7, a5
	andi	s7, s7, 3
	seqz	s7, s7
	and	a2, ra, s7
	sw	a2, 140(sp)                     # 4-byte Folded Spill
	lui	ra, 1046528
	slli	t3, t3, 6
	add	a0, a5, a0
	sw	a0, 288(sp)                     # 4-byte Folded Spill
	andi	s10, a5, 3
	fmv.w.x	fa6, zero
	add	a7, s6, t4
	slli	s6, s6, 1
	add	s1, s1, t4
	sw	s1, 404(sp)                     # 4-byte Folded Spill
	add	t2, s3, t4
	add	t4, s5, t4
	sw	t4, 400(sp)                     # 4-byte Folded Spill
	slli	a2, s5, 1
	lui	a0, 1
	addi	a0, a0, 128
	add	s6, s6, a0
	sw	s6, 136(sp)                     # 4-byte Folded Spill
	add	t5, a2, a0
	add	s0, a4, a0
	addi	a2, s2, 128
	slli	t4, a3, 5
	andi	a0, t4, 384
	addi	s1, a6, -1920
	addi	s2, a6, -1856
	addi	s3, a6, -1792
	addi	s5, a6, 320
	addi	s6, a6, 336
	addi	a5, a6, 352
	addi	s8, a6, 368
	li	a6, 2047
	sub	a6, a6, a3
	srli	t4, a6, 6
	slli	s9, a3, 6
	slli	a6, t4, 1
	add	a6, s9, a6
	andi	s11, s9, 768
	sw	s11, 128(sp)                    # 4-byte Folded Spill
	add	s9, a4, s9
	sw	s9, 124(sp)                     # 4-byte Folded Spill
	li	s9, 511
	sub	s9, s9, a3
	lui	s11, 32769
	addi	s11, s11, -1
	sw	s11, 120(sp)                    # 4-byte Folded Spill
	lui	s11, 208896
	addi	s11, s11, 1
	sw	s11, 116(sp)                    # 4-byte Folded Spill
	lui	s11, 8
	addi	s11, s11, -512
	sw	s11, 300(sp)                    # 4-byte Folded Spill
	li	s11, 31
	slli	s11, s11, 10
	sw	s11, 296(sp)                    # 4-byte Folded Spill
	lw	s11, 304(sp)                    # 4-byte Folded Reload
	add	a2, a4, a2
	add	s7, a4, s1
	mv	s1, a7
	add	s2, a4, s2
	add	s3, a4, s3
	andi	a7, a3, 12
	sw	a7, 104(sp)                     # 4-byte Folded Spill
	lw	t6, 352(sp)                     # 4-byte Folded Reload
	or	a7, t6, a7
	sw	a7, 100(sp)                     # 4-byte Folded Spill
	sw	a0, 132(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 1
	add	a0, a4, a0
	add	s6, a0, s6
	sw	s6, 96(sp)                      # 4-byte Folded Spill
	add	a5, a0, a5
	sw	a5, 92(sp)                      # 4-byte Folded Spill
	add	s8, a0, s8
	sw	s8, 88(sp)                      # 4-byte Folded Spill
	add	a0, a0, s5
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	slli	a0, a3, 1
	add	s5, a0, s5
	slli	s4, s4, 10
	slli	s9, s9, 1
	lw	a7, 424(sp)                     # 4-byte Folded Reload
	add	a5, a2, a7
	sw	a5, 80(sp)                      # 4-byte Folded Spill
	add	a5, s3, a7
	sw	a5, 76(sp)                      # 4-byte Folded Spill
	add	s3, s3, a1
	sw	s3, 352(sp)                     # 4-byte Folded Spill
	add	a5, s7, a1
	sw	a5, 348(sp)                     # 4-byte Folded Spill
	sw	s2, 108(sp)                     # 4-byte Folded Spill
	add	s2, s2, a1
	sw	s2, 344(sp)                     # 4-byte Folded Spill
	sw	a2, 112(sp)                     # 4-byte Folded Spill
	add	a1, a2, a1
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	andi	a1, s9, -32
	lw	s6, 408(sp)                     # 4-byte Folded Reload
	add	a1, s5, a1
	add	s5, a4, s5
	sw	s5, 68(sp)                      # 4-byte Folded Spill
	add	s4, s4, a4
	add	t4, s1, t4
	sw	t3, 0(sp)                       # 4-byte Folded Spill
	or	a2, a3, t3
	ori	a5, a2, 16
	slti	a5, a5, 64
	sw	a5, 60(sp)                      # 4-byte Folded Spill
	ori	a5, a2, 32
	slti	a5, a5, 64
	sw	a5, 56(sp)                      # 4-byte Folded Spill
	sw	a2, 64(sp)                      # 4-byte Folded Spill
	ori	a5, a2, 48
	slti	a2, a5, 64
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	lw	a2, 392(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 1024
	sw	a2, 48(sp)                      # 4-byte Folded Spill
	addi	a2, t5, 1024
	sw	a2, 420(sp)                     # 4-byte Folded Spill
	addi	a2, s4, 512
	sw	a2, 44(sp)                      # 4-byte Folded Spill
	addi	t4, t4, 1
	sw	t4, 40(sp)                      # 4-byte Folded Spill
	lw	t4, 368(sp)                     # 4-byte Folded Reload
	lw	a2, 388(sp)                     # 4-byte Folded Reload
	addi	s2, a2, 96
	lw	a2, 384(sp)                     # 4-byte Folded Reload
	addi	t3, a2, 64
	lw	a2, 380(sp)                     # 4-byte Folded Reload
	addi	a7, a2, 32
	lw	a2, 376(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 96
	sw	a2, 392(sp)                     # 4-byte Folded Spill
	lw	a2, 372(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 64
	sw	a2, 388(sp)                     # 4-byte Folded Spill
	lw	a2, 356(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 32
	sw	a2, 384(sp)                     # 4-byte Folded Spill
	lw	t5, 404(sp)                     # 4-byte Folded Reload
	add	a6, a6, a4
	sw	a4, 280(sp)                     # 4-byte Folded Spill
	add	a1, a1, a4
	addi	a6, a6, 2
	sw	a6, 416(sp)                     # 4-byte Folded Spill
	lw	t6, 400(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 32
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	sw	a3, 292(sp)                     # 4-byte Folded Spill
	or	a1, a3, s11
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	csrr	a1, tmask
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	lui	a4, 2048
	li	a2, 56
	sw	s0, 356(sp)                     # 4-byte Folded Spill
	addi	a1, s0, 48
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	lw	a1, 288(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 264
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	sw	s7, 412(sp)                     # 4-byte Folded Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #     Child Loop BB0_16 Depth 2
                                        #       Child Loop BB0_22 Depth 3
                                        #       Child Loop BB0_18 Depth 3
                                        #     Child Loop BB0_133 Depth 2
                                        #     Child Loop BB0_153 Depth 2
                                        #     Child Loop BB0_164 Depth 2
                                        #     Child Loop BB0_172 Depth 2
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	add	a1, a1, s6
	csrr	a3, tmask
	sw	t6, 400(sp)                     # 4-byte Folded Spill
	mv	a5, t6
	sw	a7, 332(sp)                     # 4-byte Folded Spill
	mv	a6, a7
	lw	a7, 356(sp)                     # 4-byte Folded Reload
	sw	t2, 376(sp)                     # 4-byte Folded Spill
	sw	t3, 336(sp)                     # 4-byte Folded Spill
	sw	t4, 368(sp)                     # 4-byte Folded Spill
	sw	t5, 404(sp)                     # 4-byte Folded Spill
	sw	s2, 340(sp)                     # 4-byte Folded Spill
	mv	t6, s2
	sw	s1, 380(sp)                     # 4-byte Folded Spill
	mv	s0, s1
	j	.LBB0_6
.LBB0_5:                                # %join_stub546
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	s2
	sh	s3, 96(s1)
	addi	s0, s0, 1
	addi	t6, t6, 128
	addi	t5, t5, 1
	addi	t4, t4, 128
	addi	t3, t3, 128
	addi	t2, t2, 1
	addi	a7, a7, 128
	addi	a6, a6, 128
	addi	a5, a5, 1
	xor	s1, s0, a1
	seqz	s1, s1
	vx_pred_n	s1, a3
	bnez	s1, .LBB0_14
.LBB0_6:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s2, 0
	slti	s3, s0, 128
	vx_split_n	s1, s3
	beqz	s3, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	add	s2, t4, a0
	lh	s2, 0(s2)
.LBB0_8:                                # %join_stub549
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	s1
	li	s3, 0
	add	s1, a7, a0
	slti	s4, a5, 128
	sh	s2, 0(s1)
	vx_split_n	s2, s4
	beqz	s4, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=2
	add	s3, a6, a0
	lh	s3, 0(s3)
.LBB0_10:                               # %join_stub548
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	s2
	li	s2, 0
	sh	s3, 32(s1)
	slti	s4, t2, 128
	vx_split_n	s3, s4
	beqz	s4, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=2
	add	s2, t3, a0
	lh	s2, 0(s2)
.LBB0_12:                               # %join_stub547
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	s3
	li	s3, 0
	sh	s2, 64(s1)
	slti	s4, t5, 128
	vx_split_n	s2, s4
	beqz	s4, .LBB0_5
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=2
	add	s3, t6, a0
	lh	s3, 0(s3)
	j	.LBB0_5
.LBB0_14:                               #   in Loop: Header=BB0_4 Depth=1
	sw	s6, 408(sp)                     # 4-byte Folded Spill
	li	s8, 0
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	#APP
	csrr	a1, tid
	#NO_APP
	#APP
	csrr	a7, ng
	#NO_APP
	srli	a6, a1, 1
	slli	a3, a1, 1
	andi	a5, a1, 1
	lw	a1, 356(sp)                     # 4-byte Folded Reload
	sw	a7, 320(sp)                     # 4-byte Folded Spill
	sub	s7, a1, a7
	lw	s9, 100(sp)                     # 4-byte Folded Reload
	add	s9, s9, a6
	andi	a3, a3, 2
	sw	a3, 308(sp)                     # 4-byte Folded Spill
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	add	a1, a6, a1
	sw	a1, 312(sp)                     # 4-byte Folded Spill
	sw	a6, 324(sp)                     # 4-byte Folded Spill
	slli	a1, a6, 7
	sw	a5, 328(sp)                     # 4-byte Folded Spill
	slli	a5, a5, 2
	lw	t3, 112(sp)                     # 4-byte Folded Reload
	add	t3, t3, a1
	addi	s6, s9, 2
	or	s5, a1, a5
	sw	a5, 316(sp)                     # 4-byte Folded Spill
	add	t3, t3, a5
	lw	a6, 288(sp)                     # 4-byte Folded Reload
	add	a6, a6, s5
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	add	s5, a1, s5
	li	a5, 1
	lw	s2, 140(sp)                     # 4-byte Folded Reload
	lw	s3, 132(sp)                     # 4-byte Folded Reload
	j	.LBB0_16
.LBB0_15:                               # %.loopexit
                                        #   in Loop: Header=BB0_16 Depth=2
	or	a1, s8, s3
	andi	a3, a5, 1
	slli	a1, a1, 2
	add	a1, t3, a1
	fsw	ft0, 0(a1)
	fsw	ft2, 8(a1)
	fsw	ft4, 16(a1)
	fsw	ft6, 24(a1)
	fsw	ft1, 256(a1)
	fsw	ft3, 264(a1)
	fsw	ft5, 272(a1)
	fsw	ft7, 280(a1)
	fsw	fs0, 32(a1)
	fsw	fa0, 40(a1)
	fsw	fa2, 48(a1)
	fsw	fa4, 56(a1)
	fsw	fs1, 288(a1)
	fsw	fa1, 296(a1)
	fsw	fa3, 304(a1)
	fsw	fa5, 312(a1)
	li	s8, 16
	li	a5, 0
	beqz	a3, .LBB0_49
.LBB0_16:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_22 Depth 3
                                        #       Child Loop BB0_18 Depth 3
	slli	a7, s8, 7
	beqz	s2, .LBB0_19
# %bb.17:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_16 Depth=2
	add	a3, s7, a7
	li	a7, -8
	mv	t2, s5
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
.LBB0_18:                               # %.preheader
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_16 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	flw	fs8, -264(t2)
	flw	fs9, -256(t2)
	flw	fs10, -8(t2)
	flw	fs11, 0(t2)
	or	a1, a3, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	addi	a7, a7, 8
	addi	a3, a3, 16
	addi	t2, t2, 16
	bltu	a7, a2, .LBB0_18
	j	.LBB0_15
.LBB0_19:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_16 Depth=2
	li	a3, 0
	add	a7, s7, a7
	fmv.w.x	fa1, zero
	li	t2, -8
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
	j	.LBB0_22
.LBB0_20:                               # %join_stub488
                                        #   in Loop: Header=BB0_22 Depth=3
	vx_join	s1
	or	a1, s0, t6
	fmv.w.x	fs11, a1
.LBB0_21:                               # %join_stub489
                                        #   in Loop: Header=BB0_22 Depth=3
	vx_join	t5
	add	a1, a7, a3
	or	a1, a1, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	addi	t2, t2, 8
	addi	a3, a3, 16
	bgeu	t2, a2, .LBB0_15
.LBB0_22:                               # %.preheader25
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_16 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	li	t5, 0
	slti	t4, s9, 128
	vx_split_n	t6, t4
	add	a1, a6, a3
	beqz	t4, .LBB0_25
# %bb.23:                               #   in Loop: Header=BB0_22 Depth=3
	beqz	s10, .LBB0_28
# %bb.24:                               #   in Loop: Header=BB0_22 Depth=3
	lhu	t5, 0(a1)
.LBB0_25:                               #   in Loop: Header=BB0_22 Depth=3
	li	s0, 0
	vx_split_n	s1, t4
	beqz	t4, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_22 Depth=3
	lh	s0, 2(a1)
	slli	s0, s0, 16
.LBB0_27:                               # %join_stub
                                        #   in Loop: Header=BB0_22 Depth=3
	vx_join	s1
	or	t5, s0, t5
	fmv.w.x	fs8, t5
	j	.LBB0_29
.LBB0_28:                               #   in Loop: Header=BB0_22 Depth=3
	flw	fs8, 0(a1)
.LBB0_29:                               # %join_stub492
                                        #   in Loop: Header=BB0_22 Depth=3
	vx_join	t6
	li	t6, 0
	vx_split_n	t5, t4
	beqz	t4, .LBB0_32
# %bb.30:                               #   in Loop: Header=BB0_22 Depth=3
	beqz	s10, .LBB0_35
# %bb.31:                               #   in Loop: Header=BB0_22 Depth=3
	lhu	t6, 8(a1)
.LBB0_32:                               #   in Loop: Header=BB0_22 Depth=3
	li	s0, 0
	vx_split_n	s1, t4
	beqz	t4, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_22 Depth=3
	lh	s0, 10(a1)
	slli	s0, s0, 16
.LBB0_34:                               # %join_stub486
                                        #   in Loop: Header=BB0_22 Depth=3
	vx_join	s1
	or	t4, s0, t6
	fmv.w.x	fs9, t4
	j	.LBB0_36
.LBB0_35:                               #   in Loop: Header=BB0_22 Depth=3
	flw	fs9, 8(a1)
.LBB0_36:                               # %join_stub491
                                        #   in Loop: Header=BB0_22 Depth=3
	vx_join	t5
	li	t6, 0
	slti	t4, s6, 128
	vx_split_n	t5, t4
	beqz	t4, .LBB0_39
# %bb.37:                               #   in Loop: Header=BB0_22 Depth=3
	beqz	s10, .LBB0_42
# %bb.38:                               #   in Loop: Header=BB0_22 Depth=3
	lhu	t6, 256(a1)
.LBB0_39:                               #   in Loop: Header=BB0_22 Depth=3
	li	s0, 0
	vx_split_n	s1, t4
	beqz	t4, .LBB0_41
# %bb.40:                               #   in Loop: Header=BB0_22 Depth=3
	lh	s0, 258(a1)
	slli	s0, s0, 16
.LBB0_41:                               # %join_stub487
                                        #   in Loop: Header=BB0_22 Depth=3
	vx_join	s1
	or	t6, s0, t6
	fmv.w.x	fs10, t6
	j	.LBB0_43
.LBB0_42:                               #   in Loop: Header=BB0_22 Depth=3
	flw	fs10, 256(a1)
.LBB0_43:                               # %join_stub490
                                        #   in Loop: Header=BB0_22 Depth=3
	vx_join	t5
	li	t6, 0
	vx_split_n	t5, t4
	beqz	t4, .LBB0_46
# %bb.44:                               #   in Loop: Header=BB0_22 Depth=3
	beqz	s10, .LBB0_48
# %bb.45:                               #   in Loop: Header=BB0_22 Depth=3
	lhu	t6, 264(a1)
.LBB0_46:                               #   in Loop: Header=BB0_22 Depth=3
	li	s0, 0
	vx_split_n	s1, t4
	beqz	t4, .LBB0_20
# %bb.47:                               #   in Loop: Header=BB0_22 Depth=3
	lh	s0, 266(a1)
	slli	s0, s0, 16
	j	.LBB0_20
.LBB0_48:                               #   in Loop: Header=BB0_22 Depth=3
	flw	fs11, 264(a1)
	j	.LBB0_21
.LBB0_49:                               #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	s9, 408(sp)                     # 4-byte Folded Reload
	lw	a6, 32(sp)                      # 4-byte Folded Reload
	slt	a3, a6, s9
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	lui	a5, 253952
	fmv.w.x	fa5, a5
	lw	a5, 80(sp)                      # 4-byte Folded Reload
	bnez	a3, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 0(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_51:                               # %join_stub545
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a1
	lw	s8, 412(sp)                     # 4-byte Folded Reload
	lui	s3, 260096
	slt	a3, s9, a6
	vx_split_n	a1, a3
	fmv.w.x	fa2, ra
	beqz	a3, .LBB0_53
# %bb.52:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 4(a5)
	fmul.s	fa2, fa3, fa5
.LBB0_53:                               # %join_stub544
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a1
	addi	a1, s9, 2
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_55
# %bb.54:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 8(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_55:                               # %join_stub543
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa4, fa2
	vx_join	a1
	addi	a1, s9, 3
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 12(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_57:                               # %join_stub542
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 4
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 16(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_59:                               # %join_stub541
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s9, 5
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 20(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_61:                               # %join_stub540
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 6
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 24(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_63:                               # %join_stub539
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s9, 7
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_65
# %bb.64:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 28(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_65:                               # %join_stub538
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 8
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 32(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_67:                               # %join_stub537
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s9, 9
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 36(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_69:                               # %join_stub536
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 10
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 40(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_71:                               # %join_stub535
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s9, 11
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 44(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_73:                               # %join_stub534
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 12
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 48(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_75:                               # %join_stub533
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s9, 13
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_77
# %bb.76:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 52(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_77:                               # %join_stub532
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 14
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_79
# %bb.78:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 56(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_79:                               # %join_stub531
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s9, 15
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 60(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_81:                               # %join_stub530
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 16
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 64(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_83:                               # %join_stub529
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s9, 17
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_85
# %bb.84:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 68(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_85:                               # %join_stub528
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 18
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 72(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_87:                               # %join_stub527
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s9, 19
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_89
# %bb.88:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 76(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_89:                               # %join_stub526
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 20
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 80(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_91:                               # %join_stub525
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s9, 21
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_93
# %bb.92:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 84(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_93:                               # %join_stub524
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 22
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_95
# %bb.94:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 88(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_95:                               # %join_stub523
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s9, 23
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_97
# %bb.96:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 92(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_97:                               # %join_stub522
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 24
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_99
# %bb.98:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 96(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_99:                               # %join_stub521
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s9, 25
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_101
# %bb.100:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 100(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_101:                              # %join_stub520
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 26
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_103
# %bb.102:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 104(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_103:                              # %join_stub519
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s9, 27
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_105
# %bb.104:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 108(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_105:                              # %join_stub518
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 28
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_107
# %bb.106:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 112(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_107:                              # %join_stub517
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s9, 29
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa4, ra
	bnez	a3, .LBB0_109
# %bb.108:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 116(a5)
	fmul.s	fa4, fa4, fa5
.LBB0_109:                              # %join_stub516
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s9, 30
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa3, ra
	bnez	a3, .LBB0_111
# %bb.110:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 120(a5)
	fmul.s	fa3, fa3, fa5
.LBB0_111:                              # %join_stub515
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa4, fa2, fa4
	vx_join	a1
	addi	a1, s9, 31
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.w.x	fa2, ra
	bnez	a3, .LBB0_113
# %bb.112:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa2, 124(a5)
	fmul.s	fa2, fa2, fa5
.LBB0_113:                              # %join_stub514
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa4, fa4, fa3
	vx_join	a1
	fmax.s	fa3, fa4, fa2
	lui	a1, 797408
	fmv.w.x	fa4, a1
	fmv.w.x	fa1, zero
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
	sw	a1, 424(sp)                     # 4-byte Folded Spill
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
	sw	a1, 372(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a5, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a6, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a7, %pcrel_hi(.LCPI0_4)
	lw	t5, 348(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(t5)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a3, 364(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a3)
	flw	fa2, 0(t5)
.Lpcrel_hi5:
	auipc	t2, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	t3, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t4, %pcrel_hi(.LCPI0_7)
	fmax.s	fa3, fa3, fa2
	fsw	fa3, 0(t5)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fa3, 0(a3)
	flw	fa2, 0(t5)
.Lpcrel_hi8:
	auipc	t5, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	t6, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	s0, %pcrel_hi(.LCPI0_10)
	fsub.s	fa2, fa3, fa2
	fle.s	s1, fa4, fa2
	fle.s	s2, fa2, fa1
	and	s2, s1, s2
	vx_split_n	s1, s2
	fmv.w.x	fa3, s3
	beqz	s2, .LBB0_115
# %bb.114:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a3, 782336
	fmv.w.x	fa1, a3
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(t2)
	fmadd.s	fa1, fa2, fa0, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(t3)
	fcvt.w.s	s2, fa1, rtz
	fcvt.s.w	fa1, s2
	fmadd.s	fa2, fa1, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t4)
	fmadd.s	fa2, fa1, ft1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t5)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t6)
	fmadd.s	fa0, fa2, fa0, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(s0)
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, ft1
	fmadd.s	fa1, fa2, fa1, ft2
	lui	a3, 258048
	fmv.w.x	fa0, a3
	slli	s2, s2, 23
	add	s2, s2, s3
	fmadd.s	fa1, fa2, fa1, fa0
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	fmv.w.x	fa1, s2
	fmul.s	fa2, fa2, fa1
	j	.LBB0_130
.LBB0_115:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 260096
	feq.s	s2, fa2, fa2
	xori	s3, s2, 1
	vx_split	s2, s3
	bnez	s3, .LBB0_129
# %bb.116:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a3, 424(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi0)(a3)
	lui	a3, 522240
	fmv.w.x	fa0, a3
	flt.s	s4, ft0, fa2
	vx_split	s3, s4
	bnez	s4, .LBB0_128
# %bb.117:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a3, 372(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	s5, fa2, fa0
	vx_split	s4, s5
	bnez	s5, .LBB0_127
# %bb.118:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a5)
	lui	a3, 258048
	fmv.w.x	fa1, a3
	fmul.s	fa0, fa2, fa0
	fmv.w.x	ft0, zero
	fle.s	s5, ft0, fa0
	xor	s5, s5, zero
	snez	s6, s5
	vx_split	s5, s6
	fmv.s	ft0, fa1
	bnez	s6, .LBB0_120
# %bb.119:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a3, 782336
	fmv.w.x	ft0, a3
.LBB0_120:                              #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(t2)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(t3)
	fcvt.w.s	s6, fa0, rtz
	fcvt.s.w	fa0, s6
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t4)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t5)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t6)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s0)
	vx_join	s5
	slti	s5, s6, 128
	xori	s7, s5, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	vx_split_n	s5, s7
	beqz	s7, .LBB0_122
# %bb.121:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 520192
	fmv.w.x	fa1, a1
	fmul.s	fa2, fa2, fa1
	fadd.s	fa1, fa2, fa2
	j	.LBB0_126
.LBB0_122:                              #   in Loop: Header=BB0_4 Depth=1
	slti	s8, s6, -126
	slli	s7, s6, 23
	vx_split_n	s6, s8
	beqz	s8, .LBB0_124
# %bb.123:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 309248
	add	s7, s7, a1
	fmv.w.x	fa1, s7
	fmul.s	fa2, fa2, fa1
	lui	a1, 210944
	fmv.w.x	fa1, a1
	fmul.s	fa1, fa2, fa1
	lw	s8, 412(sp)                     # 4-byte Folded Reload
	j	.LBB0_125
.LBB0_124:                              #   in Loop: Header=BB0_4 Depth=1
	add	s7, s7, a1
	fmv.w.x	fa1, s7
	fmul.s	fa1, fa2, fa1
	lw	s8, 412(sp)                     # 4-byte Folded Reload
.LBB0_125:                              # %join_stub493
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s6
.LBB0_126:                              # %join_stub494
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s5
.LBB0_127:                              # %join_stub495
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s4
	fmv.s	fa0, fa1
.LBB0_128:                              # %join_stub496
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s3
	fmv.s	fa2, fa0
.LBB0_129:                              # %join_stub497
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s2
.LBB0_130:                              # %join_stub513
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 260096
	vx_join	s1
	lw	a3, 344(sp)                     # 4-byte Folded Reload
	fsw	fa2, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	csrr	s1, tmask
	lw	s2, 72(sp)                      # 4-byte Folded Reload
	lw	s3, 352(sp)                     # 4-byte Folded Reload
	lw	s4, 292(sp)                     # 4-byte Folded Reload
	j	.LBB0_133
.LBB0_131:                              #   in Loop: Header=BB0_133 Depth=2
	lui	a3, 782336
	fmv.w.x	fa1, a3
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(t2)
	fmadd.s	fa1, fa2, fa0, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(t3)
	fcvt.w.s	a3, fa1, rtz
	fcvt.s.w	fa1, a3
	fmadd.s	fa2, fa1, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t4)
	fmadd.s	fa2, fa1, ft1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t5)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t6)
	fmadd.s	fa0, fa2, fa0, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(s0)
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, ft1
	fmadd.s	fa1, fa2, fa1, ft2
	lui	s6, 258048
	fmv.w.x	fa0, s6
	slli	a3, a3, 23
	add	a3, a3, a1
	fmadd.s	fa1, fa2, fa1, fa0
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	fmv.w.x	fa1, a3
	fmul.s	fa2, fa2, fa1
.LBB0_132:                              # %join_stub511
                                        #   in Loop: Header=BB0_133 Depth=2
	vx_join	s5
	fsw	fa2, 0(s3)
	sltiu	a3, s4, 496
	addi	s4, s4, 16
	addi	s3, s3, 64
	addi	s2, s2, 64
	xori	a3, a3, 1
	vx_pred_n	a3, s1
	bnez	a3, .LBB0_151
.LBB0_133:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	s6, s4, 31
	srli	s5, s4, 5
	or	s6, s6, s9
	or	s7, s5, s11
	slt	s7, s7, s6
	vx_split	s6, s7
	fmv.w.x	fa2, ra
	bnez	s7, .LBB0_135
# %bb.134:                              #   in Loop: Header=BB0_133 Depth=2
	flw	fa2, 0(s2)
	fmul.s	fa2, fa2, fa5
.LBB0_135:                              # %join_stub512
                                        #   in Loop: Header=BB0_133 Depth=2
	vx_join	s6
	slli	s5, s5, 2
	add	s5, s8, s5
	flw	fa1, 0(s5)
	fsub.s	fa2, fa2, fa1
	fmv.w.x	fa1, zero
	fle.s	s5, fa4, fa2
	fle.s	s6, fa2, fa1
	and	s6, s5, s6
	vx_split	s5, s6
	bnez	s6, .LBB0_131
# %bb.136:                              #   in Loop: Header=BB0_133 Depth=2
	feq.s	s6, fa2, fa2
	xori	s7, s6, 1
	vx_split	s6, s7
	bnez	s7, .LBB0_150
# %bb.137:                              #   in Loop: Header=BB0_133 Depth=2
	lw	a3, 424(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a3)
	flt.s	s8, fa0, fa2
	vx_split	s7, s8
	lui	a3, 522240
	fmv.w.x	fa0, a3
	bnez	s8, .LBB0_149
# %bb.138:                              #   in Loop: Header=BB0_133 Depth=2
	lw	a3, 372(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	s9, fa2, fa0
	vx_split	s8, s9
	bnez	s9, .LBB0_148
# %bb.139:                              #   in Loop: Header=BB0_133 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a5)
	fmv.w.x	ft0, zero
	fmul.s	fa0, fa2, fa1
	fle.s	s9, ft0, fa0
	lui	a3, 258048
	fmv.w.x	fa1, a3
	xor	s9, s9, zero
	snez	s11, s9
	vx_split	s9, s11
	fmv.s	ft0, fa1
	bnez	s11, .LBB0_141
# %bb.140:                              #   in Loop: Header=BB0_133 Depth=2
	lui	a3, 782336
	fmv.w.x	ft0, a3
.LBB0_141:                              #   in Loop: Header=BB0_133 Depth=2
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(t2)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(t3)
	fcvt.w.s	s11, fa0, rtz
	fcvt.s.w	fa0, s11
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t4)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t5)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t6)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s0)
	vx_join	s9
	slti	s9, s11, 128
	xori	ra, s9, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	vx_split_n	s9, ra
	beqz	ra, .LBB0_143
# %bb.142:                              #   in Loop: Header=BB0_133 Depth=2
	lui	a3, 520192
	fmv.w.x	fa1, a3
	fmul.s	fa2, fa2, fa1
	fadd.s	fa1, fa2, fa2
	lui	ra, 1046528
	j	.LBB0_147
.LBB0_143:                              #   in Loop: Header=BB0_133 Depth=2
	slti	a3, s11, -126
	slli	ra, s11, 23
	vx_split_n	s11, a3
	beqz	a3, .LBB0_145
# %bb.144:                              #   in Loop: Header=BB0_133 Depth=2
	lui	a3, 309248
	add	ra, ra, a3
	fmv.w.x	fa1, ra
	fmul.s	fa2, fa2, fa1
	lui	a3, 210944
	fmv.w.x	fa1, a3
	fmul.s	fa1, fa2, fa1
	j	.LBB0_146
.LBB0_145:                              #   in Loop: Header=BB0_133 Depth=2
	add	ra, ra, a1
	fmv.w.x	fa1, ra
	fmul.s	fa1, fa2, fa1
.LBB0_146:                              # %join_stub498
                                        #   in Loop: Header=BB0_133 Depth=2
	vx_join	s11
	lui	ra, 1046528
.LBB0_147:                              # %join_stub499
                                        #   in Loop: Header=BB0_133 Depth=2
	vx_join	s9
	lw	s11, 304(sp)                    # 4-byte Folded Reload
.LBB0_148:                              # %join_stub500
                                        #   in Loop: Header=BB0_133 Depth=2
	vx_join	s8
	fmv.s	fa0, fa1
	lw	s9, 408(sp)                     # 4-byte Folded Reload
.LBB0_149:                              # %join_stub501
                                        #   in Loop: Header=BB0_133 Depth=2
	vx_join	s7
	fmv.s	fa2, fa0
	lw	s8, 412(sp)                     # 4-byte Folded Reload
.LBB0_150:                              # %join_stub502
                                        #   in Loop: Header=BB0_133 Depth=2
	vx_join	s6
	j	.LBB0_132
.LBB0_151:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 272(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 268(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 264(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a1, 260(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 256(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 252(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 248(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 244(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 232(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 228(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 220(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 208(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 360(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	csrr	a1, tmask
	lw	a3, 380(sp)                     # 4-byte Folded Reload
	lw	a5, 396(sp)                     # 4-byte Folded Reload
	lw	a6, 400(sp)                     # 4-byte Folded Reload
	lw	a7, 384(sp)                     # 4-byte Folded Reload
	lw	t2, 376(sp)                     # 4-byte Folded Reload
	lw	t3, 388(sp)                     # 4-byte Folded Reload
	lw	t4, 404(sp)                     # 4-byte Folded Reload
	lw	t5, 392(sp)                     # 4-byte Folded Reload
	lw	t6, 124(sp)                     # 4-byte Folded Reload
	lw	s3, 144(sp)                     # 4-byte Folded Reload
	lw	s4, 136(sp)                     # 4-byte Folded Reload
	lw	s5, 120(sp)                     # 4-byte Folded Reload
	lw	s6, 116(sp)                     # 4-byte Folded Reload
	lw	s7, 64(sp)                      # 4-byte Folded Reload
	lw	s8, 60(sp)                      # 4-byte Folded Reload
	lw	s9, 56(sp)                      # 4-byte Folded Reload
	lw	s11, 52(sp)                     # 4-byte Folded Reload
	lw	ra, 48(sp)                      # 4-byte Folded Reload
	j	.LBB0_153
.LBB0_152:                              # %join_stub507
                                        #   in Loop: Header=BB0_153 Depth=2
	vx_join	s1
	add	s1, t6, ra
	addi	t6, t6, 2
	addi	t5, t5, 128
	addi	t4, t4, 1
	addi	t3, t3, 128
	addi	t2, t2, 1
	addi	a7, a7, 128
	addi	a6, a6, 1
	addi	a5, a5, 128
	addi	a3, a3, 1
	sh	s0, 0(s1)
	lw	s0, 416(sp)                     # 4-byte Folded Reload
	xor	s0, t6, s0
	seqz	s0, s0
	vx_pred_n	s0, a1
	bnez	s0, .LBB0_161
.LBB0_153:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s0, 0
	slti	s1, s7, 64
	slti	s2, a3, 128
	and	s2, s1, s2
	vx_split_n	s1, s2
	beqz	s2, .LBB0_155
# %bb.154:                              #   in Loop: Header=BB0_153 Depth=2
	add	s0, a5, a0
	lh	s0, 0(s0)
.LBB0_155:                              # %join_stub510
                                        #   in Loop: Header=BB0_153 Depth=2
	vx_join	s1
	li	s1, 0
	add	s2, t6, s4
	sh	s0, 0(s2)
	slti	s0, a6, 128
	and	s2, s8, s0
	vx_split_n	s0, s2
	beqz	s2, .LBB0_157
# %bb.156:                              #   in Loop: Header=BB0_153 Depth=2
	add	s1, a7, a0
	lh	s1, 0(s1)
.LBB0_157:                              # %join_stub509
                                        #   in Loop: Header=BB0_153 Depth=2
	vx_join	s0
	li	s2, 0
	lw	s0, 420(sp)                     # 4-byte Folded Reload
	add	s0, t6, s0
	sh	s1, 0(s0)
	slti	s0, t2, 128
	and	s1, s9, s0
	vx_split_n	s0, s1
	beqz	s1, .LBB0_159
# %bb.158:                              #   in Loop: Header=BB0_153 Depth=2
	add	s1, t3, a0
	lh	s2, 0(s1)
.LBB0_159:                              # %join_stub508
                                        #   in Loop: Header=BB0_153 Depth=2
	vx_join	s0
	li	s0, 0
	add	s1, t6, s3
	sh	s2, 0(s1)
	slti	s1, t4, 128
	and	s2, s11, s1
	vx_split_n	s1, s2
	beqz	s2, .LBB0_152
# %bb.160:                              #   in Loop: Header=BB0_153 Depth=2
	add	s0, t5, a0
	lh	s0, 0(s0)
	j	.LBB0_152
.LBB0_161:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	csrr	a1, tmask
	lw	a3, 352(sp)                     # 4-byte Folded Reload
	lw	a5, 68(sp)                      # 4-byte Folded Reload
	lw	s0, 36(sp)                      # 4-byte Folded Reload
	lui	s1, 817152
	li	s2, 126
	li	s3, 125
	li	s4, -1
	j	.LBB0_164
.LBB0_162:                              #   in Loop: Header=BB0_164 Depth=2
	slli	t2, t4, 18
	srli	t2, t2, 31
	add	t4, t4, s5
	add	t2, t4, t2
	srli	t2, t2, 13
	or	a6, t2, a6
.LBB0_163:                              # %join_stub506
                                        #   in Loop: Header=BB0_164 Depth=2
	vx_join	a7
	sh	a6, 0(a5)
	addi	a5, a5, 32
	addi	a3, a3, 64
	xor	a6, a5, s0
	seqz	a6, a6
	vx_pred_n	a6, a1
	bnez	a6, .LBB0_171
.LBB0_164:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a6, 0(a3)
	slli	a7, a6, 1
	srli	a6, a6, 31
	srli	t4, a7, 1
	slli	a6, a6, 15
	add	a7, t4, s1
	srli	a7, a7, 24
	sltiu	t2, a7, 15
	vx_split	a7, t2
	bnez	t2, .LBB0_162
# %bb.165:                              #   in Loop: Header=BB0_164 Depth=2
	sltu	t3, t4, s6
	vx_split	t2, t3
	bnez	t3, .LBB0_170
# %bb.166:                              #   in Loop: Header=BB0_164 Depth=2
	srli	t5, t4, 23
	sltiu	t6, t5, 113
	vx_split_n	t3, t6
	beqz	t6, .LBB0_168
# %bb.167:                              #   in Loop: Header=BB0_164 Depth=2
	sub	t6, s2, t5
	slli	t4, t4, 9
	sub	t5, s3, t5
	srli	t4, t4, 9
	sll	t5, s4, t5
	or	t4, t4, a4
	not	t5, t5
	add	t5, t4, t5
	srl	t4, t4, t6
	andi	t4, t4, 1
	add	t4, t5, t4
	srl	t4, t4, t6
	or	a6, t4, a6
	j	.LBB0_169
.LBB0_168:                              #   in Loop: Header=BB0_164 Depth=2
	lui	t5, 522240
	sltu	t5, t5, t4
	slli	t4, t4, 10
	srli	t4, t4, 23
	lw	t6, 300(sp)                     # 4-byte Folded Reload
	or	t4, t4, t6
	czero.eqz	t4, t4, t5
	lw	t6, 296(sp)                     # 4-byte Folded Reload
	czero.nez	t5, t6, t5
	or	a6, t5, a6
	or	a6, t4, a6
.LBB0_169:                              # %join_stub503
                                        #   in Loop: Header=BB0_164 Depth=2
	vx_join	t3
.LBB0_170:                              # %join_stub504
                                        #   in Loop: Header=BB0_164 Depth=2
	vx_join	t2
	j	.LBB0_163
.LBB0_171:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a1, 308(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 1
	lw	a7, 324(sp)                     # 4-byte Folded Reload
	slli	s7, a7, 6
	lw	a6, 312(sp)                     # 4-byte Folded Reload
	slli	a6, a6, 2
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	lw	a5, 320(sp)                     # 4-byte Folded Reload
	sub	a5, a3, a5
	slli	a3, a7, 8
	or	a7, s7, a1
	lw	s4, 84(sp)                      # 4-byte Folded Reload
	add	t3, s4, a1
	lw	t2, 108(sp)                     # 4-byte Folded Reload
	add	a6, t2, a6
	lw	t5, 96(sp)                      # 4-byte Folded Reload
	add	s5, t5, a1
	lw	t4, 92(sp)                      # 4-byte Folded Reload
	add	s6, t4, a1
	lw	t6, 88(sp)                      # 4-byte Folded Reload
	add	a1, t6, a1
	lw	t2, 128(sp)                     # 4-byte Folded Reload
	add	t2, t2, s7
	lw	s0, 316(sp)                     # 4-byte Folded Reload
	or	s8, a3, s0
	add	t3, t3, s7
	sw	t3, 424(sp)                     # 4-byte Folded Spill
	addi	s11, a7, 8
	addi	ra, a7, 128
	addi	a3, a7, 136
	add	s5, s5, s7
	add	s6, s6, s7
	add	s7, a1, s7
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	add	a1, t2, a1
	lw	a7, 44(sp)                      # 4-byte Folded Reload
	add	s8, a7, s8
	add	s9, s4, s11
	add	s1, s4, ra
	add	s4, s4, a3
	add	s3, t5, s11
	add	a7, t5, ra
	add	t5, t5, a3
	add	t2, t4, s11
	add	s2, t4, ra
	add	t4, t4, a3
	add	s11, t6, s11
	add	ra, t6, ra
	add	a3, t6, a3
	slli	a1, a1, 2
	lw	t6, 280(sp)                     # 4-byte Folded Reload
	add	t6, t6, a1
	li	s0, -16
	lui	t3, 1024
.LBB0_172:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a1, 424(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fa5, 0(a6)
	flw	fa4, 0(t6)
	flw	fa3, 8(t6)
	flw	fa2, 16(t6)
	flw	fa1, 24(t6)
	flw	ft1, 512(t6)
	flw	ft3, 520(t6)
	flw	ft5, 528(t6)
	flw	ft7, 536(t6)
	flw	fa0, 32(t6)
	flw	fa7, 40(t6)
	flw	ft8, 48(t6)
	flw	ft9, 56(t6)
	flw	ft10, 544(t6)
	flw	ft11, 552(t6)
	flw	fs2, 560(t6)
	flw	fs3, 568(t6)
	flw	fs4, 8(a6)
	flw	fs9, 0(s9)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, fa7
	fmul.s	fa2, fa5, ft8
	fmul.s	fa4, fa5, ft9
	flw	fs10, 0(s1)
	flw	fs11, 0(s4)
	fmul.s	ft1, ft1, fs4
	fmul.s	ft3, fs4, ft3
	fmul.s	ft5, fs4, ft5
	fmul.s	ft7, fs4, ft7
	fmul.s	fs1, fs4, ft10
	fmul.s	fa1, fs4, ft11
	fmul.s	fa3, fs4, fs2
	fmul.s	fa5, fs4, fs3
	addi	a1, a5, -48
	or	a1, a1, t3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fs8, 0(s5)
	flw	fs9, 0(s3)
	flw	fs10, 0(a7)
	flw	fs11, 0(t5)
	addi	a1, a5, -32
	or	a1, a1, t3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fs8, 0(s6)
	flw	fs9, 0(t2)
	flw	fs10, 0(s2)
	flw	fs11, 0(t4)
	addi	a1, a5, -16
	or	a1, a1, t3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fs8, 0(s7)
	flw	fs9, 0(s11)
	flw	fs10, 0(ra)
	flw	fs11, 0(a3)
	or	a1, a5, t3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	fsw	ft0, -512(s8)
	fsw	ft2, -504(s8)
	fsw	ft4, -496(s8)
	fsw	ft6, -488(s8)
	fsw	ft1, 0(s8)
	fsw	ft3, 8(s8)
	fsw	ft5, 16(s8)
	fsw	ft7, 24(s8)
	fsw	fs0, -480(s8)
	fsw	fa0, -472(s8)
	fsw	fa2, -464(s8)
	fsw	fa4, -456(s8)
	fsw	fs1, 32(s8)
	fsw	fa1, 40(s8)
	fsw	fa3, 48(s8)
	fsw	fa5, 56(s8)
	addi	s0, s0, 16
	addi	t6, t6, 64
	addi	a5, a5, 1024
	addi	s8, s8, 64
	li	a1, 48
	bltu	s0, a1, .LBB0_172
# %bb.173:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	s6, 408(sp)                     # 4-byte Folded Reload
	addi	s6, s6, 32
	lw	s1, 380(sp)                     # 4-byte Folded Reload
	addi	s1, s1, 32
	lw	a5, 284(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a5)
	lw	a1, 344(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 360(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lui	a1, 1
	lw	s2, 340(sp)                     # 4-byte Folded Reload
	add	s2, s2, a1
	lw	t5, 404(sp)                     # 4-byte Folded Reload
	addi	t5, t5, 32
	lw	t4, 368(sp)                     # 4-byte Folded Reload
	add	t4, t4, a1
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a6, 148(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a6)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a3, 348(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a3)
	lw	t3, 336(sp)                     # 4-byte Folded Reload
	add	t3, t3, a1
	lw	t2, 376(sp)                     # 4-byte Folded Reload
	addi	t2, t2, 32
	lw	a7, 332(sp)                     # 4-byte Folded Reload
	add	a7, a7, a1
	lw	a3, 364(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fa5, 0(a6)
	lw	t6, 400(sp)                     # 4-byte Folded Reload
	addi	t6, t6, 32
	lw	a3, 392(sp)                     # 4-byte Folded Reload
	add	a3, a3, a1
	sw	a3, 392(sp)                     # 4-byte Folded Spill
	lw	a3, 388(sp)                     # 4-byte Folded Reload
	add	a3, a3, a1
	sw	a3, 388(sp)                     # 4-byte Folded Spill
	fsw	fa5, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a3, 384(sp)                     # 4-byte Folded Reload
	add	a3, a3, a1
	sw	a3, 384(sp)                     # 4-byte Folded Spill
	lw	a3, 396(sp)                     # 4-byte Folded Reload
	add	a3, a3, a1
	sw	a3, 396(sp)                     # 4-byte Folded Spill
	lw	a1, 276(sp)                     # 4-byte Folded Reload
	slt	a1, s6, a1
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	vx_pred	a1, a3
	lw	s11, 304(sp)                    # 4-byte Folded Reload
	lui	ra, 1046528
	beqz	a1, .LBB0_174
	j	.LBB0_4
.LBB0_174:                              # %.loopexit27.loopexit
	lw	s10, 292(sp)                    # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	lw	t4, 8(sp)                       # 4-byte Folded Reload
	lw	a0, 4(sp)                       # 4-byte Folded Reload
	lw	a7, 0(sp)                       # 4-byte Folded Reload
	j	.LBB0_176
.LBB0_175:
	slli	a7, t5, 6
.LBB0_176:                              # %.loopexit27
	slli	a0, a0, 14
	add	a0, a3, a0
	csrr	a1, tmask
	j	.LBB0_178
.LBB0_177:                              # %join_stub505
                                        #   in Loop: Header=BB0_178 Depth=1
	vx_join	a2
	sltiu	a2, s10, 1008
	addi	s10, s10, 16
	addi	t3, t3, 64
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_180
.LBB0_178:                              # =>This Inner Loop Header: Depth=1
	srli	a4, s10, 6
	andi	a2, s10, 63
	or	a5, a4, s11
	or	a3, a2, a7
	slti	a2, a5, 64
	slti	a6, a3, 64
	and	a6, a2, a6
	vx_split_n	a2, a6
	beqz	a6, .LBB0_177
# %bb.179:                              #   in Loop: Header=BB0_178 Depth=1
	slli	a4, a4, 2
	slli	a5, a5, 8
	add	a4, t4, a4
	flw	fa5, 0(t3)
	flw	fa4, 0(a4)
	add	a5, a0, a5
	slli	a3, a3, 2
	add	a3, a5, a3
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	j	.LBB0_177
.LBB0_180:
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
