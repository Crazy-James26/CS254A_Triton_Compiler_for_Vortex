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
	addi	sp, sp, -736
	sw	ra, 732(sp)                     # 4-byte Folded Spill
	sw	a0, 568(sp)
	lw	a5, 0(a0)
	lw	t5, 8(a0)
	lw	s4, 16(a0)
	lw	a1, 24(a0)
	sw	a5, 564(sp)
	sw	t5, 560(sp)
	sw	s4, 556(sp)
	sw	a1, 552(sp)
	#APP
	csrr	a6, 3286
	#NO_APP
	sw	a6, 548(sp)
	#APP
	csrr	a3, 3287
	#NO_APP
	sw	a3, 544(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	sw	a0, 540(sp)
	#APP
	csrr	s2, 3283
	#NO_APP
	#APP
	csrr	ra, 3295
	#NO_APP
	li	a0, 1023
	slli	a2, s2, 2
	sub	a4, a0, s2
	add	a0, ra, a2
	srli	a4, a4, 4
	add	a7, a2, ra
	slli	a4, a4, 6
	add	a4, a4, a7
	addi	a4, a4, 64
	csrr	a7, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a0)
	addi	a0, a0, 64
	xor	t0, a0, a4
	seqz	t0, t0
	vx_pred_n	t0, a7
	beqz	t0, .LBB0_1
# %bb.2:
	#APP
	csrr	t1, 3280
	#NO_APP
	#APP
	csrr	t2, 3282
	#NO_APP
	add	t0, ra, a2
	lui	t3, 1
	lui	a4, 1046528
	add	a7, t0, t3
	addi	a0, t3, 64
	add	t4, ra, a0
	add	a0, t4, a2
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	sw	a7, 440(sp)                     # 4-byte Folded Spill
	sw	a4, 0(a7)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	sw	a0, 344(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	slli	s10, a6, 4
	addi	a7, s10, 16
	bgtz	a7, .LBB0_3
	j	.LBB0_185
.LBB0_3:
	sw	t4, 16(sp)                      # 4-byte Folded Spill
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	sw	t0, 24(sp)                      # 4-byte Folded Spill
	sw	zero, 492(sp)                   # 4-byte Folded Spill
	sw	zero, 508(sp)                   # 4-byte Folded Spill
	slti	t0, a7, 512
	li	t4, 512
	lui	a4, 3
	slli	a0, s2, 7
	sw	a0, 536(sp)                     # 4-byte Folded Spill
	czero.nez	t4, t4, t0
	czero.eqz	t0, a7, t0
	add	a7, ra, a0
	sw	t5, 528(sp)                     # 4-byte Folded Spill
	addi	t5, a4, -1788
	addi	t6, a4, -1784
	addi	s0, a4, -1780
	addi	s1, a4, -1776
	mv	a1, a3
	sw	a5, 520(sp)                     # 4-byte Folded Spill
	mv	a5, s2
	addi	s2, a4, -1772
	addi	s3, a4, -1768
	sw	s4, 532(sp)                     # 4-byte Folded Spill
	addi	s4, a4, -1764
	addi	s5, a4, -1760
	addi	s6, a4, -1756
	addi	s7, a4, -1752
	addi	s8, a4, -1748
	addi	s9, a4, -1744
	sw	s10, 376(sp)                    # 4-byte Folded Spill
	addi	s10, a4, -1740
	addi	s11, a4, -1736
	mv	a3, ra
	sw	ra, 364(sp)                     # 4-byte Folded Spill
	addi	ra, a4, -1732
	addi	a0, a4, -1728
	or	t0, t0, t4
	sw	t0, 340(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1724
	add	t5, a7, t5
	sw	t5, 336(sp)                     # 4-byte Folded Spill
	add	t6, a7, t6
	sw	t6, 332(sp)                     # 4-byte Folded Spill
	add	s0, a7, s0
	sw	s0, 328(sp)                     # 4-byte Folded Spill
	add	s1, a7, s1
	sw	s1, 324(sp)                     # 4-byte Folded Spill
	add	s2, a7, s2
	sw	s2, 320(sp)                     # 4-byte Folded Spill
	add	s3, a7, s3
	sw	s3, 316(sp)                     # 4-byte Folded Spill
	add	s4, a7, s4
	sw	s4, 312(sp)                     # 4-byte Folded Spill
	add	s5, a7, s5
	sw	s5, 308(sp)                     # 4-byte Folded Spill
	add	s6, a7, s6
	sw	s6, 304(sp)                     # 4-byte Folded Spill
	add	s7, a7, s7
	sw	s7, 300(sp)                     # 4-byte Folded Spill
	add	s8, a7, s8
	sw	s8, 296(sp)                     # 4-byte Folded Spill
	add	s9, a7, s9
	sw	s9, 292(sp)                     # 4-byte Folded Spill
	add	s10, a7, s10
	sw	s10, 288(sp)                    # 4-byte Folded Spill
	add	s11, a7, s11
	sw	s11, 284(sp)                    # 4-byte Folded Spill
	add	ra, a7, ra
	sw	ra, 280(sp)                     # 4-byte Folded Spill
	add	a0, a7, a0
	sw	a0, 276(sp)                     # 4-byte Folded Spill
	add	t0, a7, t0
	sw	t0, 272(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1720
	add	a0, a7, a0
	sw	a0, 268(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1716
	add	a0, a7, a0
	sw	a0, 264(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1712
	add	a0, a7, a0
	sw	a0, 260(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1708
	add	a0, a7, a0
	sw	a0, 256(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1704
	add	a0, a7, a0
	sw	a0, 252(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1700
	add	a0, a7, a0
	sw	a0, 248(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1696
	add	a0, a7, a0
	sw	a0, 244(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1692
	add	a0, a7, a0
	sw	a0, 240(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1688
	add	a0, a7, a0
	sw	a0, 236(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1684
	add	a0, a7, a0
	sw	a0, 232(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1680
	add	a0, a7, a0
	sw	a0, 228(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1676
	add	a0, a7, a0
	sw	a0, 224(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1672
	add	a0, a7, a0
	sw	a0, 220(sp)                     # 4-byte Folded Spill
	addi	a0, a4, -1668
	add	a0, a7, a0
	sw	a0, 216(sp)                     # 4-byte Folded Spill
	add	a0, a3, a2
	addi	a7, a4, 256
	add	a7, a0, a7
	sw	a7, 436(sp)                     # 4-byte Folded Spill
	addi	a7, a4, 1344
	add	a0, a0, a7
	sw	a0, 212(sp)                     # 4-byte Folded Spill
	srli	a7, a1, 23
	srli	a0, a6, 28
	sw	a7, 208(sp)                     # 4-byte Folded Spill
	add	a0, a7, a0
	slli	a3, a1, 9
	sw	a3, 352(sp)                     # 4-byte Folded Spill
	lw	a7, 376(sp)                     # 4-byte Folded Reload
	add	s6, a3, a7
	sltu	t6, s6, a3
	sw	s6, 512(sp)                     # 4-byte Folded Spill
	add	t6, a0, t6
	srli	s0, a5, 5
	slli	a0, s0, 1
	lw	t4, 536(sp)                     # 4-byte Folded Reload
	add	a0, t4, a0
	addi	s7, t3, 128
	addi	t0, s7, 64
	add	a0, a0, t0
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	lui	s8, 2
	addi	a0, a5, 16
	srli	s1, a0, 5
	addi	s2, s8, -1920
	slli	t0, s1, 1
	add	t4, t4, s2
	add	t0, t4, t0
	sw	t0, 96(sp)                      # 4-byte Folded Spill
	addi	s4, a5, 48
	srli	s11, s4, 6
	slli	t0, s11, 1
	sw	s11, 504(sp)                    # 4-byte Folded Spill
	add	t0, t0, s2
	sw	t0, 524(sp)                     # 4-byte Folded Spill
	addi	s5, a5, 32
	mv	a3, a5
	srli	a7, s5, 6
	slli	s3, a7, 1
	sw	a7, 500(sp)                     # 4-byte Folded Spill
	add	s2, s3, s2
	sw	s2, 92(sp)                      # 4-byte Folded Spill
	addi	s2, t3, -15
	sltu	s2, s6, s2
	czero.nez	t6, s2, t6
	slli	a6, a6, 11
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	slli	a1, a1, 16
	add	s2, a1, a6
	slli	a6, a5, 28
	srli	s3, a6, 30
	sw	s3, 516(sp)                     # 4-byte Folded Spill
	slli	s3, s3, 9
	or	s3, s2, s3
	lw	a5, 520(sp)                     # 4-byte Folded Reload
	add	s2, s2, a5
	andi	s2, s2, 3
	seqz	s2, s2
	mv	t4, a2
	and	a2, t6, s2
	sw	a2, 204(sp)                     # 4-byte Folded Spill
	add	s3, a5, s3
	sw	s3, 348(sp)                     # 4-byte Folded Spill
	andi	s2, a5, 3
	srli	t5, a0, 6
	slli	s0, s0, 7
	srli	s10, s4, 5
	srli	a6, s5, 5
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 7
	add	a0, a1, a0
	add	s4, s0, t4
	slli	s1, s1, 7
	srli	s9, a3, 6
	slli	a5, s9, 7
	add	t6, a1, a5
	add	s5, a0, a5
	lw	s3, 528(sp)                     # 4-byte Folded Reload
	add	t6, s3, t6
	sw	t6, 456(sp)                     # 4-byte Folded Spill
	slli	a5, s11, 7
	add	t6, a1, a5
	add	s6, a0, a5
	slli	a5, a7, 7
	add	s0, a1, a5
	add	ra, a0, a5
	slli	a5, t5, 7
	add	a0, a0, a5
	add	a5, a1, a5
	add	t0, a1, t4
	slli	s11, a6, 7
	add	t0, t0, s11
	add	a2, s1, t4
	add	t6, t6, s3
	sw	t6, 496(sp)                     # 4-byte Folded Spill
	add	s0, s0, s3
	sw	s0, 480(sp)                     # 4-byte Folded Spill
	add	a5, a5, s3
	sw	a5, 476(sp)                     # 4-byte Folded Spill
	add	a5, s4, a1
	add	a5, s3, a5
	sw	a5, 452(sp)                     # 4-byte Folded Spill
	slli	a5, s10, 7
	add	s1, a1, a5
	add	s1, s3, s1
	sw	s1, 448(sp)                     # 4-byte Folded Spill
	add	t0, s3, t0
	sw	t0, 444(sp)                     # 4-byte Folded Spill
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	add	s1, a2, a1
	add	s1, s1, s3
	sw	s1, 464(sp)                     # 4-byte Folded Spill
	andi	a1, s3, 3
	sw	a1, 108(sp)                     # 4-byte Folded Spill
	lw	a1, 532(sp)                     # 4-byte Folded Reload
	add	s4, a1, s4
	sw	s4, 488(sp)                     # 4-byte Folded Spill
	add	a5, a1, a5
	sw	a5, 84(sp)                      # 4-byte Folded Spill
	add	s11, a1, s11
	sw	s11, 80(sp)                     # 4-byte Folded Spill
	add	s5, a1, s5
	sw	s5, 484(sp)                     # 4-byte Folded Spill
	add	a2, a2, a1
	sw	a2, 472(sp)                     # 4-byte Folded Spill
	add	s6, s6, a1
	sw	s6, 468(sp)                     # 4-byte Folded Spill
	add	ra, ra, a1
	sw	ra, 460(sp)                     # 4-byte Folded Spill
	add	s6, a0, a1
	andi	a0, a1, 3
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	fmv.w.x	fa6, zero
	slli	s10, s10, 1
	slli	a6, a6, 1
	slli	a0, s9, 1
	add	a0, a0, s7
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	add	s10, s10, s7
	sw	s10, 72(sp)                     # 4-byte Folded Spill
	add	a6, a6, s7
	sw	a6, 68(sp)                      # 4-byte Folded Spill
	slli	a0, t5, 1
	add	s5, a0, s7
	lw	a0, 364(sp)                     # 4-byte Folded Reload
	add	s4, a0, s7
	addi	a1, s8, 128
	mv	s3, a3
	slli	a5, a3, 5
	andi	a2, a5, 384
	addi	a5, a4, -1920
	addi	a6, a4, -1856
	addi	t0, a4, -1792
	addi	s8, a4, 320
	addi	s10, a4, 336
	addi	s11, a4, 352
	addi	ra, a4, 368
	lw	a7, 352(sp)                     # 4-byte Folded Reload
	add	s1, s9, a7
	li	a4, 2047
	sub	a4, a4, a3
	srli	s7, a4, 6
	slli	s9, a3, 6
	slli	a4, s7, 1
	add	a4, s9, a4
	sw	a4, 532(sp)                     # 4-byte Folded Spill
	andi	t6, s9, 768
	sw	t6, 200(sp)                     # 4-byte Folded Spill
	add	s9, a0, s9
	mv	a4, a0
	sw	s9, 64(sp)                      # 4-byte Folded Spill
	li	s9, 1023
	sub	s9, s9, a3
	li	t6, 511
	sub	t6, t6, a3
	lui	s0, 32769
	addi	s0, s0, -1
	sw	s0, 196(sp)                     # 4-byte Folded Spill
	lui	s0, 208896
	addi	s0, s0, 1
	sw	s0, 192(sp)                     # 4-byte Folded Spill
	lui	s0, 8
	addi	s0, s0, -512
	sw	s0, 372(sp)                     # 4-byte Folded Spill
	li	s0, 31
	slli	s0, s0, 10
	sw	s0, 368(sp)                     # 4-byte Folded Spill
	add	s0, a0, a1
	add	a3, a0, a5
	add	a6, a0, a6
	add	t0, a0, t0
	andi	a1, s3, 12
	sw	a1, 180(sp)                     # 4-byte Folded Spill
	lw	a0, 512(sp)                     # 4-byte Folded Reload
	or	a1, a0, a1
	sw	a1, 176(sp)                     # 4-byte Folded Spill
	lw	a1, 504(sp)                     # 4-byte Folded Reload
	mv	a0, a7
	add	a1, a1, a7
	sw	a1, 504(sp)                     # 4-byte Folded Spill
	lw	a7, 500(sp)                     # 4-byte Folded Reload
	add	a7, a7, a0
	sw	a7, 500(sp)                     # 4-byte Folded Spill
	add	t5, t5, a0
	sw	a2, 528(sp)                     # 4-byte Folded Spill
	slli	a1, a2, 1
	add	a1, a4, a1
	add	s10, a1, s10
	sw	s10, 172(sp)                    # 4-byte Folded Spill
	lw	s10, 376(sp)                    # 4-byte Folded Reload
	add	s11, a1, s11
	sw	s11, 168(sp)                    # 4-byte Folded Spill
	lui	s11, 1046528
	add	ra, a1, ra
	sw	ra, 164(sp)                     # 4-byte Folded Spill
	add	a1, a1, s8
	sw	a1, 160(sp)                     # 4-byte Folded Spill
	slli	ra, s3, 1
	add	s8, ra, s8
	lw	a7, 516(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 10
	srli	a1, s9, 6
	lw	s9, 508(sp)                     # 4-byte Folded Reload
	slli	t6, t6, 1
	lw	a0, 536(sp)                     # 4-byte Folded Reload
	add	a2, s0, a0
	sw	a2, 156(sp)                     # 4-byte Folded Spill
	add	a2, t0, a0
	sw	a2, 152(sp)                     # 4-byte Folded Spill
	add	a5, s4, t4
	addi	a2, a5, 192
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	add	t0, t0, t4
	sw	t0, 432(sp)                     # 4-byte Folded Spill
	lw	t0, 456(sp)                     # 4-byte Folded Reload
	sw	a3, 512(sp)                     # 4-byte Folded Spill
	add	a0, a3, t4
	sw	a0, 428(sp)                     # 4-byte Folded Spill
	sw	a6, 184(sp)                     # 4-byte Folded Spill
	add	a6, a6, t4
	sw	a6, 424(sp)                     # 4-byte Folded Spill
	sw	s0, 188(sp)                     # 4-byte Folded Spill
	add	s0, s0, t4
	sw	s0, 148(sp)                     # 4-byte Folded Spill
	andi	a2, t6, -32
	mv	t6, s1
	add	a2, s8, a2
	add	s8, a4, s8
	sw	s8, 144(sp)                     # 4-byte Folded Spill
	lw	s8, 444(sp)                     # 4-byte Folded Reload
	add	a7, a7, a4
	add	s7, s1, s7
	slli	a5, a1, 8
	slli	a1, a1, 7
	lw	a6, 112(sp)                     # 4-byte Folded Reload
	slli	a6, a6, 6
	sw	a6, 8(sp)                       # 4-byte Folded Spill
	or	a0, s3, a6
	ori	a6, a0, 16
	slti	a6, a6, 64
	sw	a6, 52(sp)                      # 4-byte Folded Spill
	ori	a6, a0, 32
	slti	a6, a6, 64
	sw	a6, 48(sp)                      # 4-byte Folded Spill
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	ori	a6, a0, 48
	slti	a0, a6, 64
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	lw	a0, 524(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 1024
	sw	a0, 524(sp)                     # 4-byte Folded Spill
	addi	a0, s5, 1024
	sw	a0, 520(sp)                     # 4-byte Folded Spill
	addi	a0, a7, 512
	sw	a0, 140(sp)                     # 4-byte Folded Spill
	addi	s7, s7, 1
	sw	s7, 40(sp)                      # 4-byte Folded Spill
	mv	s7, ra
	addi	a0, a5, 256
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	add	a1, a1, ra
	lw	a0, 496(sp)                     # 4-byte Folded Reload
	addi	s0, a0, 96
	lw	a0, 480(sp)                     # 4-byte Folded Reload
	addi	a6, a0, 64
	lw	a0, 476(sp)                     # 4-byte Folded Reload
	addi	a5, a0, 32
	lw	a0, 472(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 64
	sw	a0, 480(sp)                     # 4-byte Folded Spill
	lw	a0, 468(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 96
	sw	a0, 476(sp)                     # 4-byte Folded Spill
	lw	a0, 460(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 64
	sw	a0, 472(sp)                     # 4-byte Folded Spill
	lw	s5, 452(sp)                     # 4-byte Folded Reload
	addi	a0, s6, 32
	sw	a0, 468(sp)                     # 4-byte Folded Spill
	lw	s6, 448(sp)                     # 4-byte Folded Reload
	addi	a0, a1, 224
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	lw	a0, 532(sp)                     # 4-byte Folded Reload
	add	a0, a0, a4
	add	a2, a2, a4
	lw	a1, 464(sp)                     # 4-byte Folded Reload
	addi	s1, a1, 64
	addi	a4, a0, 2
	sw	a4, 516(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 32
	sw	a0, 136(sp)                     # 4-byte Folded Spill
	sw	s3, 356(sp)                     # 4-byte Folded Spill
	or	a0, s3, s10
	sw	a0, 132(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 128(sp)                     # 4-byte Folded Spill
	lui	ra, 2048
	li	a7, 56
	addi	a0, s7, 96
	sw	a0, 124(sp)                     # 4-byte Folded Spill
	addi	a0, s7, 64
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 360(sp)                     # 4-byte Folded Spill
	addi	a0, s4, 48
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	lw	a0, 348(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 264
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	sw	s7, 536(sp)                     # 4-byte Folded Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_111 Depth 2
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_10 Depth 2
                                        #       Child Loop BB0_16 Depth 3
                                        #       Child Loop BB0_12 Depth 3
                                        #     Child Loop BB0_137 Depth 2
                                        #     Child Loop BB0_159 Depth 2
                                        #     Child Loop BB0_176 Depth 2
                                        #     Child Loop BB0_164 Depth 2
                                        #     Child Loop BB0_172 Depth 2
	lw	a2, 352(sp)                     # 4-byte Folded Reload
	add	a0, a2, s9
	addi	a1, t3, -32
	sltu	a2, a0, a2
	lw	a3, 208(sp)                     # 4-byte Folded Reload
	add	a2, a3, a2
	sltu	a0, a1, a0
	snez	a1, a2
	or	a0, a0, a1
	sw	a0, 380(sp)                     # 4-byte Folded Spill
	sw	t0, 456(sp)                     # 4-byte Folded Spill
	sw	t6, 464(sp)                     # 4-byte Folded Spill
	sw	t5, 460(sp)                     # 4-byte Folded Spill
	sw	s0, 420(sp)                     # 4-byte Folded Spill
	sw	a6, 416(sp)                     # 4-byte Folded Spill
	sw	a5, 412(sp)                     # 4-byte Folded Spill
	sw	s1, 408(sp)                     # 4-byte Folded Spill
	bnez	a0, .LBB0_109
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_109
# %bb.6:                                # %.preheader563
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a1, tmask
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	lw	t0, 60(sp)                      # 4-byte Folded Reload
	lw	t4, 36(sp)                      # 4-byte Folded Reload
.LBB0_7:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	a3, s5, a0
	lw	a3, 0(a3)
	add	a4, t0, a0
	add	a5, s1, a0
	sw	a3, -192(a4)
	lw	a3, 0(a5)
	slli	a5, a2, 1
	add	a6, s8, a0
	sw	a3, -128(a4)
	add	a3, s6, a0
	lw	a6, 0(a6)
	andi	a5, a5, 124
	add	a3, a3, a5
	addi	a0, a0, 256
	sw	a6, -64(a4)
	lw	a3, 0(a3)
	addi	a2, a2, 128
	xor	a5, a0, t4
	seqz	a5, a5
	sw	a3, 0(a4)
	vx_pred_n	a5, a1
	beqz	a5, .LBB0_7
.LBB0_8:                                # %.loopexit30
                                        #   in Loop: Header=BB0_4 Depth=1
	sw	s8, 444(sp)                     # 4-byte Folded Spill
	sw	s6, 448(sp)                     # 4-byte Folded Spill
	sw	s5, 452(sp)                     # 4-byte Folded Spill
	li	s5, 0
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a4, ng
	#NO_APP
	srli	a3, a0, 1
	slli	a1, a0, 1
	andi	a2, a0, 1
	lw	a0, 360(sp)                     # 4-byte Folded Reload
	sw	a4, 396(sp)                     # 4-byte Folded Spill
	sub	t0, a0, a4
	lw	t6, 176(sp)                     # 4-byte Folded Reload
	add	t6, t6, a3
	andi	a1, a1, 2
	sw	a1, 384(sp)                     # 4-byte Folded Spill
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	add	a0, a3, a0
	sw	a0, 388(sp)                     # 4-byte Folded Spill
	sw	a3, 400(sp)                     # 4-byte Folded Spill
	slli	a0, a3, 7
	sw	a2, 404(sp)                     # 4-byte Folded Spill
	slli	a1, a2, 2
	lw	a2, 188(sp)                     # 4-byte Folded Reload
	add	a2, a2, a0
	addi	s6, t6, 2
	or	s4, a0, a1
	sw	a1, 392(sp)                     # 4-byte Folded Spill
	add	a2, a2, a1
	lw	s8, 348(sp)                     # 4-byte Folded Reload
	add	s8, s8, s4
	lw	a0, 116(sp)                     # 4-byte Folded Reload
	add	s4, a0, s4
	li	a4, 1
	lw	s3, 204(sp)                     # 4-byte Folded Reload
	lui	s7, 260096
	j	.LBB0_10
.LBB0_9:                                # %.loopexit
                                        #   in Loop: Header=BB0_10 Depth=2
	lw	a0, 528(sp)                     # 4-byte Folded Reload
	or	a0, s5, a0
	andi	a1, a4, 1
	slli	a0, a0, 2
	add	a0, a2, a0
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 256(a0)
	fsw	ft3, 264(a0)
	fsw	ft5, 272(a0)
	fsw	ft7, 280(a0)
	fsw	fs0, 32(a0)
	fsw	fa0, 40(a0)
	fsw	fa2, 48(a0)
	fsw	fa4, 56(a0)
	fsw	fs1, 288(a0)
	fsw	fa1, 296(a0)
	fsw	fa3, 304(a0)
	fsw	fa5, 312(a0)
	li	s5, 16
	li	a4, 0
	beqz	a1, .LBB0_43
.LBB0_10:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_16 Depth 3
                                        #       Child Loop BB0_12 Depth 3
	slli	a3, s5, 7
	beqz	s3, .LBB0_13
# %bb.11:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_10 Depth=2
	add	a0, t0, a3
	li	a3, -8
	mv	a5, s4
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
.LBB0_12:                               # %.preheader
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	flw	fs8, -264(a5)
	flw	fs9, -256(a5)
	flw	fs10, -8(a5)
	flw	fs11, 0(a5)
	or	a1, a0, ra
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	a3, a3, 8
	addi	a0, a0, 16
	addi	a5, a5, 16
	bltu	a3, a7, .LBB0_12
	j	.LBB0_9
.LBB0_13:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_10 Depth=2
	li	a0, 0
	add	a3, t0, a3
	fmv.w.x	fa1, zero
	li	a5, -8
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
	j	.LBB0_16
.LBB0_14:                               # %join_stub610
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	s1
	or	a1, s0, t5
	fmv.w.x	fs11, a1
.LBB0_15:                               # %join_stub611
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	t4
	add	a1, a3, a0
	or	a1, a1, ra
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	a5, a5, 8
	addi	a0, a0, 16
	bgeu	a5, a7, .LBB0_9
.LBB0_16:                               # %.preheader25
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	li	t4, 0
	slt	a6, t6, t3
	vx_split_n	t5, a6
	add	a1, s8, a0
	beqz	a6, .LBB0_19
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=3
	beqz	s2, .LBB0_22
# %bb.18:                               #   in Loop: Header=BB0_16 Depth=3
	lhu	t4, 0(a1)
.LBB0_19:                               #   in Loop: Header=BB0_16 Depth=3
	li	s0, 0
	vx_split_n	s1, a6
	beqz	a6, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_16 Depth=3
	lh	s0, 2(a1)
	slli	s0, s0, 16
.LBB0_21:                               # %join_stub607
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	s1
	or	t4, s0, t4
	fmv.w.x	fs8, t4
	j	.LBB0_23
.LBB0_22:                               #   in Loop: Header=BB0_16 Depth=3
	flw	fs8, 0(a1)
.LBB0_23:                               # %join_stub614
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	t5
	li	t5, 0
	vx_split_n	t4, a6
	beqz	a6, .LBB0_26
# %bb.24:                               #   in Loop: Header=BB0_16 Depth=3
	beqz	s2, .LBB0_29
# %bb.25:                               #   in Loop: Header=BB0_16 Depth=3
	lhu	t5, 8(a1)
.LBB0_26:                               #   in Loop: Header=BB0_16 Depth=3
	li	s0, 0
	vx_split_n	s1, a6
	beqz	a6, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_16 Depth=3
	lh	s0, 10(a1)
	slli	s0, s0, 16
.LBB0_28:                               # %join_stub608
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	s1
	or	a6, s0, t5
	fmv.w.x	fs9, a6
	j	.LBB0_30
.LBB0_29:                               #   in Loop: Header=BB0_16 Depth=3
	flw	fs9, 8(a1)
.LBB0_30:                               # %join_stub613
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	t4
	li	t5, 0
	slt	a6, s6, t3
	vx_split_n	t4, a6
	beqz	a6, .LBB0_33
# %bb.31:                               #   in Loop: Header=BB0_16 Depth=3
	beqz	s2, .LBB0_36
# %bb.32:                               #   in Loop: Header=BB0_16 Depth=3
	lhu	t5, 256(a1)
.LBB0_33:                               #   in Loop: Header=BB0_16 Depth=3
	li	s0, 0
	vx_split_n	s1, a6
	beqz	a6, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_16 Depth=3
	lh	s0, 258(a1)
	slli	s0, s0, 16
.LBB0_35:                               # %join_stub609
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	s1
	or	t5, s0, t5
	fmv.w.x	fs10, t5
	j	.LBB0_37
.LBB0_36:                               #   in Loop: Header=BB0_16 Depth=3
	flw	fs10, 256(a1)
.LBB0_37:                               # %join_stub612
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	t4
	li	t5, 0
	vx_split_n	t4, a6
	beqz	a6, .LBB0_40
# %bb.38:                               #   in Loop: Header=BB0_16 Depth=3
	beqz	s2, .LBB0_42
# %bb.39:                               #   in Loop: Header=BB0_16 Depth=3
	lhu	t5, 264(a1)
.LBB0_40:                               #   in Loop: Header=BB0_16 Depth=3
	li	s0, 0
	vx_split_n	s1, a6
	beqz	a6, .LBB0_14
# %bb.41:                               #   in Loop: Header=BB0_16 Depth=3
	lh	s0, 266(a1)
	slli	s0, s0, 16
	j	.LBB0_14
.LBB0_42:                               #   in Loop: Header=BB0_16 Depth=3
	flw	fs11, 264(a1)
	j	.LBB0_15
.LBB0_43:                               #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	slt	a1, a3, s9
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	lui	a2, 253952
	fmv.w.x	fa5, a2
	lw	a2, 156(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 0(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_45:                               # %join_stub667
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	lw	s8, 512(sp)                     # 4-byte Folded Reload
	slt	a1, s9, a3
	vx_split_n	a0, a1
	fmv.w.x	fa2, s11
	beqz	a1, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 4(a2)
	fmul.s	fa2, fa3, fa5
.LBB0_47:                               # %join_stub666
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	addi	a0, s9, 2
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 8(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_49:                               # %join_stub665
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa4, fa2
	vx_join	a0
	addi	a0, s9, 3
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 12(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_51:                               # %join_stub664
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 4
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_53
# %bb.52:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 16(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_53:                               # %join_stub663
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 5
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_55
# %bb.54:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 20(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_55:                               # %join_stub662
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 6
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 24(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_57:                               # %join_stub661
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 7
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 28(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_59:                               # %join_stub660
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 8
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 32(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_61:                               # %join_stub659
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 9
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 36(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_63:                               # %join_stub658
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 10
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_65
# %bb.64:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 40(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_65:                               # %join_stub657
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 11
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 44(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_67:                               # %join_stub656
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 12
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 48(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_69:                               # %join_stub655
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 13
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 52(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_71:                               # %join_stub654
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 14
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 56(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_73:                               # %join_stub653
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 15
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 60(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_75:                               # %join_stub652
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 16
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_77
# %bb.76:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 64(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_77:                               # %join_stub651
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 17
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_79
# %bb.78:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 68(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_79:                               # %join_stub650
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 18
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 72(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_81:                               # %join_stub649
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 19
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 76(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_83:                               # %join_stub648
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 20
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_85
# %bb.84:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 80(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_85:                               # %join_stub647
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 21
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 84(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_87:                               # %join_stub646
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 22
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_89
# %bb.88:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 88(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_89:                               # %join_stub645
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 23
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 92(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_91:                               # %join_stub644
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 24
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_93
# %bb.92:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 96(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_93:                               # %join_stub643
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 25
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_95
# %bb.94:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 100(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_95:                               # %join_stub642
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 26
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_97
# %bb.96:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 104(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_97:                               # %join_stub641
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 27
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_99
# %bb.98:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 108(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_99:                               # %join_stub640
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 28
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_101
# %bb.100:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 112(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_101:                              # %join_stub639
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a0
	addi	a0, s9, 29
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa4, s11
	bnez	a1, .LBB0_103
# %bb.102:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 116(a2)
	fmul.s	fa4, fa4, fa5
.LBB0_103:                              # %join_stub638
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a0
	addi	a0, s9, 30
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa3, s11
	bnez	a1, .LBB0_105
# %bb.104:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 120(a2)
	fmul.s	fa3, fa3, fa5
.LBB0_105:                              # %join_stub637
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa4, fa2, fa4
	vx_join	a0
	addi	a0, s9, 31
	slt	a1, a3, a0
	vx_split	a0, a1
	fmv.w.x	fa2, s11
	bnez	a1, .LBB0_107
# %bb.106:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa2, 124(a2)
	fmul.s	fa2, fa2, fa5
.LBB0_107:                              # %join_stub636
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa4, fa4, fa3
	vx_join	a0
	fmax.s	fa3, fa4, fa2
	lui	a0, 797408
	fmv.w.x	fa4, a0
	fmv.w.x	fa1, zero
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_0)
	sw	a0, 532(sp)                     # 4-byte Folded Spill
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 496(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a2, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a3, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a4, %pcrel_hi(.LCPI0_4)
	lw	t4, 428(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(t4)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	flw	fa2, 0(t4)
.Lpcrel_hi5:
	auipc	a5, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	a6, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t0, %pcrel_hi(.LCPI0_7)
	fmax.s	fa3, fa3, fa2
	fsw	fa3, 0(t4)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fa3, 0(a1)
	flw	fa2, 0(t4)
.Lpcrel_hi8:
	auipc	t4, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	t5, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t6, %pcrel_hi(.LCPI0_10)
	fsub.s	fa2, fa3, fa2
	fle.s	s0, fa4, fa2
	fle.s	s1, fa2, fa1
	and	s1, s0, s1
	vx_split_n	s0, s1
	fmv.w.x	fa3, s7
	beqz	s1, .LBB0_119
# %bb.108:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 782336
	fmv.w.x	fa1, a1
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a4)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a5)
	fmadd.s	fa1, fa2, fa0, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s1, fa1, rtz
	fcvt.s.w	fa1, s1
	fmadd.s	fa2, fa1, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa2, fa1, ft1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t5)
	fmadd.s	fa0, fa2, fa0, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(t6)
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, ft1
	fmadd.s	fa1, fa2, fa1, ft2
	lui	a1, 258048
	fmv.w.x	fa0, a1
	slli	s1, s1, 23
	add	s1, s1, s7
	fmadd.s	fa1, fa2, fa1, fa0
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	fmv.w.x	fa1, s1
	fmul.s	fa2, fa2, fa1
	j	.LBB0_134
.LBB0_109:                              # %.preheader31.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	add	a0, a0, s9
	csrr	a1, tmask
	mv	a2, t5
	mv	a3, a5
	lw	a4, 360(sp)                     # 4-byte Folded Reload
	lw	a5, 500(sp)                     # 4-byte Folded Reload
	lw	t4, 504(sp)                     # 4-byte Folded Reload
	mv	t5, s0
	j	.LBB0_111
.LBB0_110:                              # %join_stub
                                        #   in Loop: Header=BB0_111 Depth=2
	vx_join	s1
	sh	s3, 96(s0)
	addi	t6, t6, 1
	addi	t5, t5, 128
	addi	t4, t4, 1
	addi	t0, t0, 128
	addi	a6, a6, 128
	addi	a5, a5, 1
	addi	a4, a4, 128
	addi	a3, a3, 128
	addi	a2, a2, 1
	xor	s0, t6, a0
	seqz	s0, s0
	vx_pred_n	s0, a1
	bnez	s0, .LBB0_8
.LBB0_111:                              # %.preheader31
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s1, 0
	slt	s3, t6, t3
	vx_split_n	s0, s3
	beqz	s3, .LBB0_113
# %bb.112:                              #   in Loop: Header=BB0_111 Depth=2
	add	s1, t0, s7
	lh	s1, 0(s1)
.LBB0_113:                              # %join_stub606
                                        #   in Loop: Header=BB0_111 Depth=2
	vx_join	s0
	li	s3, 0
	add	s0, a4, s7
	slt	s4, a2, t3
	sh	s1, 0(s0)
	vx_split_n	s1, s4
	beqz	s4, .LBB0_115
# %bb.114:                              #   in Loop: Header=BB0_111 Depth=2
	add	s3, a3, s7
	lh	s3, 0(s3)
.LBB0_115:                              # %join_stub605
                                        #   in Loop: Header=BB0_111 Depth=2
	vx_join	s1
	li	s1, 0
	sh	s3, 32(s0)
	slt	s4, a5, t3
	vx_split_n	s3, s4
	beqz	s4, .LBB0_117
# %bb.116:                              #   in Loop: Header=BB0_111 Depth=2
	add	s1, a6, s7
	lh	s1, 0(s1)
.LBB0_117:                              # %join_stub604
                                        #   in Loop: Header=BB0_111 Depth=2
	vx_join	s3
	li	s3, 0
	sh	s1, 64(s0)
	slt	s4, t4, t3
	vx_split_n	s1, s4
	beqz	s4, .LBB0_110
# %bb.118:                              #   in Loop: Header=BB0_111 Depth=2
	add	s3, t5, s7
	lh	s3, 0(s3)
	j	.LBB0_110
.LBB0_119:                              #   in Loop: Header=BB0_4 Depth=1
	feq.s	s1, fa2, fa2
	xori	s3, s1, 1
	vx_split	s1, s3
	bnez	s3, .LBB0_133
# %bb.120:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 532(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi0)(a0)
	lui	a0, 522240
	fmv.w.x	fa0, a0
	flt.s	s4, ft0, fa2
	vx_split	s3, s4
	bnez	s4, .LBB0_132
# %bb.121:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 496(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a0)
	flt.s	s5, fa2, fa0
	vx_split	s4, s5
	bnez	s5, .LBB0_131
# %bb.122:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a0, 260096
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a2)
	lui	a1, 258048
	fmv.w.x	fa1, a1
	fmul.s	fa0, fa2, fa0
	fmv.w.x	ft0, zero
	fle.s	s5, ft0, fa0
	xor	s5, s5, zero
	snez	s6, s5
	vx_split	s5, s6
	fmv.s	ft0, fa1
	bnez	s6, .LBB0_124
# %bb.123:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 782336
	fmv.w.x	ft0, a1
.LBB0_124:                              #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a4)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s6, fa0, rtz
	fcvt.s.w	fa0, s6
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t5)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t6)
	vx_join	s5
	slti	s5, s6, 128
	xori	s7, s5, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	vx_split_n	s5, s7
	beqz	s7, .LBB0_126
# %bb.125:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a0, 520192
	fmv.w.x	fa1, a0
	fmul.s	fa2, fa2, fa1
	fadd.s	fa1, fa2, fa2
	j	.LBB0_130
.LBB0_126:                              #   in Loop: Header=BB0_4 Depth=1
	slti	s8, s6, -126
	slli	s7, s6, 23
	vx_split_n	s6, s8
	beqz	s8, .LBB0_128
# %bb.127:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a0, 309248
	add	s7, s7, a0
	fmv.w.x	fa1, s7
	fmul.s	fa2, fa2, fa1
	lui	a0, 210944
	fmv.w.x	fa1, a0
	fmul.s	fa1, fa2, fa1
	lw	s8, 512(sp)                     # 4-byte Folded Reload
	j	.LBB0_129
.LBB0_128:                              #   in Loop: Header=BB0_4 Depth=1
	add	s7, s7, a0
	fmv.w.x	fa1, s7
	fmul.s	fa1, fa2, fa1
	lw	s8, 512(sp)                     # 4-byte Folded Reload
.LBB0_129:                              # %join_stub615
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s6
.LBB0_130:                              # %join_stub616
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s5
.LBB0_131:                              # %join_stub617
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s4
	fmv.s	fa0, fa1
.LBB0_132:                              # %join_stub618
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s3
	fmv.s	fa2, fa0
.LBB0_133:                              # %join_stub619
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s1
.LBB0_134:                              # %join_stub635
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	a0, 260096
	vx_join	s0
	lw	a1, 424(sp)                     # 4-byte Folded Reload
	fsw	fa2, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	csrr	s0, tmask
	lw	s1, 148(sp)                     # 4-byte Folded Reload
	lw	s3, 432(sp)                     # 4-byte Folded Reload
	lw	s4, 356(sp)                     # 4-byte Folded Reload
	sw	s9, 508(sp)                     # 4-byte Folded Spill
	j	.LBB0_137
.LBB0_135:                              #   in Loop: Header=BB0_137 Depth=2
	lui	a1, 782336
	fmv.w.x	fa1, a1
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a4)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a5)
	fmadd.s	fa1, fa2, fa0, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	a1, fa1, rtz
	fcvt.s.w	fa1, a1
	fmadd.s	fa2, fa1, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa2, fa1, ft1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t5)
	fmadd.s	fa0, fa2, fa0, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(t6)
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, ft1
	fmadd.s	fa1, fa2, fa1, ft2
	lui	s6, 258048
	fmv.w.x	fa0, s6
	slli	a1, a1, 23
	add	a1, a1, a0
	fmadd.s	fa1, fa2, fa1, fa0
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	fmv.w.x	fa1, a1
	fmul.s	fa2, fa2, fa1
.LBB0_136:                              # %join_stub633
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s5
	fsw	fa2, 0(s3)
	sltiu	a1, s4, 496
	addi	s4, s4, 16
	addi	s3, s3, 64
	addi	s1, s1, 64
	xori	a1, a1, 1
	vx_pred_n	a1, s0
	bnez	a1, .LBB0_155
.LBB0_137:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	s6, s4, 31
	srli	s5, s4, 5
	or	s6, s6, s9
	or	s7, s5, s10
	slt	s7, s7, s6
	vx_split	s6, s7
	fmv.w.x	fa2, s11
	bnez	s7, .LBB0_139
# %bb.138:                              #   in Loop: Header=BB0_137 Depth=2
	flw	fa2, 0(s1)
	fmul.s	fa2, fa2, fa5
.LBB0_139:                              # %join_stub634
                                        #   in Loop: Header=BB0_137 Depth=2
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
	lw	s7, 536(sp)                     # 4-byte Folded Reload
	bnez	s6, .LBB0_135
# %bb.140:                              #   in Loop: Header=BB0_137 Depth=2
	feq.s	s6, fa2, fa2
	xori	s7, s6, 1
	vx_split	s6, s7
	bnez	s7, .LBB0_154
# %bb.141:                              #   in Loop: Header=BB0_137 Depth=2
	lw	a1, 532(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	s8, fa0, fa2
	vx_split	s7, s8
	lui	a1, 522240
	fmv.w.x	fa0, a1
	bnez	s8, .LBB0_153
# %bb.142:                              #   in Loop: Header=BB0_137 Depth=2
	lw	a1, 496(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	s9, fa2, fa0
	vx_split	s8, s9
	bnez	s9, .LBB0_152
# %bb.143:                              #   in Loop: Header=BB0_137 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a2)
	fmv.w.x	ft0, zero
	fmul.s	fa0, fa2, fa1
	fle.s	s9, ft0, fa0
	lui	a1, 258048
	fmv.w.x	fa1, a1
	xor	s9, s9, zero
	snez	s10, s9
	vx_split	s9, s10
	fmv.s	ft0, fa1
	bnez	s10, .LBB0_145
# %bb.144:                              #   in Loop: Header=BB0_137 Depth=2
	lui	a1, 782336
	fmv.w.x	ft0, a1
.LBB0_145:                              #   in Loop: Header=BB0_137 Depth=2
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a4)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a6)
	fcvt.w.s	s10, fa0, rtz
	fcvt.s.w	fa0, s10
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t5)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t6)
	vx_join	s9
	slti	s9, s10, 128
	xori	s11, s9, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	vx_split_n	s9, s11
	beqz	s11, .LBB0_147
# %bb.146:                              #   in Loop: Header=BB0_137 Depth=2
	lui	a1, 520192
	fmv.w.x	fa1, a1
	fmul.s	fa2, fa2, fa1
	fadd.s	fa1, fa2, fa2
	lui	s11, 1046528
	j	.LBB0_151
.LBB0_147:                              #   in Loop: Header=BB0_137 Depth=2
	slti	a1, s10, -126
	slli	s11, s10, 23
	vx_split_n	s10, a1
	beqz	a1, .LBB0_149
# %bb.148:                              #   in Loop: Header=BB0_137 Depth=2
	lui	a1, 309248
	add	s11, s11, a1
	fmv.w.x	fa1, s11
	fmul.s	fa2, fa2, fa1
	lui	a1, 210944
	fmv.w.x	fa1, a1
	fmul.s	fa1, fa2, fa1
	j	.LBB0_150
.LBB0_149:                              #   in Loop: Header=BB0_137 Depth=2
	add	s11, s11, a0
	fmv.w.x	fa1, s11
	fmul.s	fa1, fa2, fa1
.LBB0_150:                              # %join_stub620
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s10
	lui	s11, 1046528
.LBB0_151:                              # %join_stub621
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s9
	lw	s10, 376(sp)                    # 4-byte Folded Reload
.LBB0_152:                              # %join_stub622
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s8
	fmv.s	fa0, fa1
	lw	s9, 508(sp)                     # 4-byte Folded Reload
.LBB0_153:                              # %join_stub623
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s7
	fmv.s	fa2, fa0
	lw	s8, 512(sp)                     # 4-byte Folded Reload
.LBB0_154:                              # %join_stub624
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s6
	lw	s7, 536(sp)                     # 4-byte Folded Reload
	j	.LBB0_136
.LBB0_155:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 336(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 332(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 324(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 320(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 316(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 312(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 308(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 304(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 300(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 296(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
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
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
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
	lw	a0, 436(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 380(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_174
# %bb.156:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_174
# %bb.157:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 104(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_174
# %bb.158:                              #   in Loop: Header=BB0_4 Depth=1
	csrr	a1, tmask
	sw	a1, 532(sp)                     # 4-byte Folded Spill
	lw	a2, 480(sp)                     # 4-byte Folded Reload
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	lw	a4, 364(sp)                     # 4-byte Folded Reload
	lw	a5, 124(sp)                     # 4-byte Folded Reload
	lw	a6, 488(sp)                     # 4-byte Folded Reload
	lw	s4, 492(sp)                     # 4-byte Folded Reload
	lw	s5, 100(sp)                     # 4-byte Folded Reload
	lw	s6, 96(sp)                      # 4-byte Folded Reload
	lw	s7, 88(sp)                      # 4-byte Folded Reload
	lw	s8, 84(sp)                      # 4-byte Folded Reload
	lw	s9, 80(sp)                      # 4-byte Folded Reload
	lw	s10, 72(sp)                     # 4-byte Folded Reload
	lw	s11, 68(sp)                     # 4-byte Folded Reload
	lw	a1, 32(sp)                      # 4-byte Folded Reload
.LBB0_159:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slli	t0, a5, 26
	slli	t4, a3, 26
	add	t5, a6, s7
	lw	t5, 0(t5)
	add	t6, a4, s5
	add	s0, a2, s7
	add	s1, a4, s6
	srli	s3, t5, 16
	sh	t5, -64(t6)
	sh	s3, 0(t6)
	lw	t5, 0(s0)
	add	t6, s7, s4
	add	s0, a4, s11
	add	s3, s7, s4
	sh	t5, 0(s1)
	srli	t5, t5, 16
	sh	t5, 64(s1)
	add	t5, a4, s10
	addi	a6, a6, 256
	addi	a5, a5, 128
	addi	a4, a4, 4
	addi	a3, a3, 128
	addi	a2, a2, 256
	srli	t0, t0, 27
	srli	t4, t4, 27
	add	t6, t6, a0
	add	s3, s3, a0
	addi	a0, a0, 256
	slli	s1, t4, 7
	add	s0, s0, s1
	xor	s1, a5, a1
	slli	t4, t4, 2
	add	t4, s9, t4
	add	t4, t4, t6
	lw	t4, 0(t4)
	slli	t6, t0, 2
	add	t6, s8, t6
	add	t6, t6, s3
	srli	s3, t4, 16
	sh	t4, 0(s0)
	sh	s3, 64(s0)
	lw	t4, 0(t6)
	slli	t0, t0, 7
	seqz	t6, s1
	add	t0, t5, t0
	srli	t5, t4, 16
	sh	t4, 0(t0)
	sh	t5, 64(t0)
	lw	t0, 532(sp)                     # 4-byte Folded Reload
	vx_pred_n	t6, t0
	beqz	t6, .LBB0_159
# %bb.160:                              # %.loopexit28.loopexit562
                                        #   in Loop: Header=BB0_4 Depth=1
	lw	s5, 196(sp)                     # 4-byte Folded Reload
	lw	s6, 192(sp)                     # 4-byte Folded Reload
.LBB0_161:                              # %.loopexit28
                                        #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	csrr	a0, tmask
	lw	a1, 432(sp)                     # 4-byte Folded Reload
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	lw	t6, 136(sp)                     # 4-byte Folded Reload
	lui	s0, 817152
	li	s1, 126
	li	s3, 125
	li	s4, -1
	j	.LBB0_164
.LBB0_162:                              #   in Loop: Header=BB0_164 Depth=2
	slli	a5, t0, 18
	srli	a5, a5, 31
	add	t0, t0, s5
	add	a5, t0, a5
	srli	a5, a5, 13
	or	a3, a5, a3
.LBB0_163:                              # %join_stub628
                                        #   in Loop: Header=BB0_164 Depth=2
	vx_join	a4
	sh	a3, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a3, a2, t6
	seqz	a3, a3
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_171
.LBB0_164:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a3, 0(a1)
	slli	a4, a3, 1
	srli	a3, a3, 31
	srli	t0, a4, 1
	slli	a3, a3, 15
	add	a4, t0, s0
	srli	a4, a4, 24
	sltiu	a5, a4, 15
	vx_split	a4, a5
	bnez	a5, .LBB0_162
# %bb.165:                              #   in Loop: Header=BB0_164 Depth=2
	sltu	a6, t0, s6
	vx_split	a5, a6
	bnez	a6, .LBB0_170
# %bb.166:                              #   in Loop: Header=BB0_164 Depth=2
	srli	t4, t0, 23
	sltiu	t5, t4, 113
	vx_split_n	a6, t5
	beqz	t5, .LBB0_168
# %bb.167:                              #   in Loop: Header=BB0_164 Depth=2
	sub	t5, s1, t4
	slli	t0, t0, 9
	sub	t4, s3, t4
	srli	t0, t0, 9
	sll	t4, s4, t4
	or	t0, t0, ra
	not	t4, t4
	add	t4, t0, t4
	srl	t0, t0, t5
	andi	t0, t0, 1
	add	t0, t4, t0
	srl	t0, t0, t5
	or	a3, t0, a3
	j	.LBB0_169
.LBB0_168:                              #   in Loop: Header=BB0_164 Depth=2
	lui	t4, 522240
	sltu	t4, t4, t0
	slli	t0, t0, 10
	srli	t0, t0, 23
	lw	t5, 372(sp)                     # 4-byte Folded Reload
	or	t0, t0, t5
	czero.eqz	t0, t0, t4
	lw	t5, 368(sp)                     # 4-byte Folded Reload
	czero.nez	t4, t5, t4
	or	a3, t4, a3
	or	a3, t0, a3
.LBB0_169:                              # %join_stub625
                                        #   in Loop: Header=BB0_164 Depth=2
	vx_join	a6
.LBB0_170:                              # %join_stub626
                                        #   in Loop: Header=BB0_164 Depth=2
	vx_join	a5
	j	.LBB0_163
.LBB0_171:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 384(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 1
	lw	a3, 400(sp)                     # 4-byte Folded Reload
	slli	s5, a3, 6
	lw	a4, 388(sp)                     # 4-byte Folded Reload
	slli	a4, a4, 2
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	lw	a2, 396(sp)                     # 4-byte Folded Reload
	sub	a2, a1, a2
	slli	a1, a3, 8
	or	a3, s5, a0
	lw	t4, 160(sp)                     # 4-byte Folded Reload
	add	t0, t4, a0
	lw	a5, 184(sp)                     # 4-byte Folded Reload
	add	a4, a5, a4
	lw	t5, 172(sp)                     # 4-byte Folded Reload
	add	t6, t5, a0
	lw	s11, 168(sp)                    # 4-byte Folded Reload
	add	s4, s11, a0
	lw	s7, 164(sp)                     # 4-byte Folded Reload
	add	a0, s7, a0
	lw	a5, 200(sp)                     # 4-byte Folded Reload
	add	a5, a5, s5
	lw	a6, 392(sp)                     # 4-byte Folded Reload
	or	s6, a1, a6
	add	t0, t0, s5
	sw	t0, 532(sp)                     # 4-byte Folded Spill
	addi	s0, a3, 8
	addi	a1, a3, 128
	addi	s1, a3, 136
	add	t6, t6, s5
	add	s4, s4, s5
	add	s5, a0, s5
	lw	a0, 404(sp)                     # 4-byte Folded Reload
	add	a0, a5, a0
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	add	s6, a3, s6
	add	s8, t4, s0
	add	s9, t4, a1
	add	t4, t4, s1
	add	a6, t5, s0
	add	a5, t5, a1
	add	t5, t5, s1
	add	s3, s11, s0
	add	s10, s11, a1
	add	s11, s11, s1
	add	s0, s7, s0
	add	a3, s7, a1
	add	s1, s7, s1
	slli	a0, a0, 2
	lw	s7, 364(sp)                     # 4-byte Folded Reload
	add	s7, s7, a0
	li	a0, -16
	lui	t0, 1024
.LBB0_172:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a1, 532(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fa5, 0(a4)
	flw	fa4, 0(s7)
	flw	fa3, 8(s7)
	flw	fa2, 16(s7)
	flw	fa1, 24(s7)
	flw	ft1, 512(s7)
	flw	ft3, 520(s7)
	flw	ft5, 528(s7)
	flw	ft7, 536(s7)
	flw	fa0, 32(s7)
	flw	fa7, 40(s7)
	flw	ft8, 48(s7)
	flw	ft9, 56(s7)
	flw	ft10, 544(s7)
	flw	ft11, 552(s7)
	flw	fs2, 560(s7)
	flw	fs3, 568(s7)
	flw	fs4, 8(a4)
	flw	fs9, 0(s8)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, fa7
	fmul.s	fa2, fa5, ft8
	fmul.s	fa4, fa5, ft9
	flw	fs10, 0(s9)
	flw	fs11, 0(t4)
	fmul.s	ft1, ft1, fs4
	fmul.s	ft3, fs4, ft3
	fmul.s	ft5, fs4, ft5
	fmul.s	ft7, fs4, ft7
	fmul.s	fs1, fs4, ft10
	fmul.s	fa1, fs4, ft11
	fmul.s	fa3, fs4, fs2
	fmul.s	fa5, fs4, fs3
	addi	a1, a2, -48
	or	a1, a1, t0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fs8, 0(t6)
	flw	fs9, 0(a6)
	flw	fs10, 0(a5)
	flw	fs11, 0(t5)
	addi	a1, a2, -32
	or	a1, a1, t0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fs8, 0(s4)
	flw	fs9, 0(s3)
	flw	fs10, 0(s10)
	flw	fs11, 0(s11)
	addi	a1, a2, -16
	or	a1, a1, t0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fs8, 0(s5)
	flw	fs9, 0(s0)
	flw	fs10, 0(a3)
	flw	fs11, 0(s1)
	or	a1, a2, t0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	fsw	ft0, -512(s6)
	fsw	ft2, -504(s6)
	fsw	ft4, -496(s6)
	fsw	ft6, -488(s6)
	fsw	ft1, 0(s6)
	fsw	ft3, 8(s6)
	fsw	ft5, 16(s6)
	fsw	ft7, 24(s6)
	fsw	fs0, -480(s6)
	fsw	fa0, -472(s6)
	fsw	fa2, -464(s6)
	fsw	fa4, -456(s6)
	fsw	fs1, 32(s6)
	fsw	fa1, 40(s6)
	fsw	fa3, 48(s6)
	fsw	fa5, 56(s6)
	addi	a0, a0, 16
	addi	s7, s7, 64
	addi	a2, a2, 1024
	addi	s6, s6, 64
	li	a1, 48
	bltu	a0, a1, .LBB0_172
# %bb.173:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	s9, 508(sp)                     # 4-byte Folded Reload
	addi	s9, s9, 32
	lw	t6, 464(sp)                     # 4-byte Folded Reload
	addi	t6, t6, 32
	lw	s0, 420(sp)                     # 4-byte Folded Reload
	add	s0, s0, t3
	lw	a0, 504(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 32
	sw	a0, 504(sp)                     # 4-byte Folded Spill
	lw	t0, 456(sp)                     # 4-byte Folded Reload
	add	t0, t0, t3
	lw	a6, 416(sp)                     # 4-byte Folded Reload
	add	a6, a6, t3
	lw	a0, 500(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 32
	sw	a0, 500(sp)                     # 4-byte Folded Spill
	lw	a5, 412(sp)                     # 4-byte Folded Reload
	add	a5, a5, t3
	lw	t5, 460(sp)                     # 4-byte Folded Reload
	addi	t5, t5, 32
	lw	a1, 344(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a0, 424(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 436(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	s5, 452(sp)                     # 4-byte Folded Reload
	add	s5, s5, t3
	lw	s6, 448(sp)                     # 4-byte Folded Reload
	add	s6, s6, t3
	lw	s8, 444(sp)                     # 4-byte Folded Reload
	add	s8, s8, t3
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 212(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 428(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	s1, 408(sp)                     # 4-byte Folded Reload
	add	s1, s1, t3
	lw	a0, 488(sp)                     # 4-byte Folded Reload
	add	a0, a0, t3
	sw	a0, 488(sp)                     # 4-byte Folded Spill
	lw	a0, 492(sp)                     # 4-byte Folded Reload
	add	a0, a0, t3
	sw	a0, 492(sp)                     # 4-byte Folded Spill
	lw	a0, 440(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fa5, 0(a2)
	lw	a0, 480(sp)                     # 4-byte Folded Reload
	add	a0, a0, t3
	sw	a0, 480(sp)                     # 4-byte Folded Spill
	lw	a0, 476(sp)                     # 4-byte Folded Reload
	add	a0, a0, t3
	sw	a0, 476(sp)                     # 4-byte Folded Spill
	lw	a0, 472(sp)                     # 4-byte Folded Reload
	add	a0, a0, t3
	sw	a0, 472(sp)                     # 4-byte Folded Spill
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 468(sp)                     # 4-byte Folded Reload
	add	a0, a0, t3
	sw	a0, 468(sp)                     # 4-byte Folded Spill
	lw	a0, 484(sp)                     # 4-byte Folded Reload
	add	a0, a0, t3
	sw	a0, 484(sp)                     # 4-byte Folded Spill
	lw	a0, 340(sp)                     # 4-byte Folded Reload
	slt	a0, s9, a0
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	lw	s10, 376(sp)                    # 4-byte Folded Reload
	lui	s11, 1046528
	lw	s7, 536(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_184
	j	.LBB0_4
.LBB0_174:                              # %.preheader27.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a0, tmask
	lw	a1, 464(sp)                     # 4-byte Folded Reload
	lw	a2, 484(sp)                     # 4-byte Folded Reload
	lw	a3, 460(sp)                     # 4-byte Folded Reload
	lw	a4, 468(sp)                     # 4-byte Folded Reload
	lw	a5, 500(sp)                     # 4-byte Folded Reload
	lw	a6, 472(sp)                     # 4-byte Folded Reload
	lw	t0, 504(sp)                     # 4-byte Folded Reload
	lw	t4, 476(sp)                     # 4-byte Folded Reload
	lw	t5, 64(sp)                      # 4-byte Folded Reload
	lw	s3, 92(sp)                      # 4-byte Folded Reload
	lw	s4, 76(sp)                      # 4-byte Folded Reload
	lw	s5, 196(sp)                     # 4-byte Folded Reload
	lw	s6, 192(sp)                     # 4-byte Folded Reload
	lw	s8, 56(sp)                      # 4-byte Folded Reload
	lw	s9, 52(sp)                      # 4-byte Folded Reload
	lw	s10, 48(sp)                     # 4-byte Folded Reload
	lw	s11, 44(sp)                     # 4-byte Folded Reload
	j	.LBB0_176
.LBB0_175:                              # %join_stub629
                                        #   in Loop: Header=BB0_176 Depth=2
	vx_join	s0
	lw	s0, 524(sp)                     # 4-byte Folded Reload
	add	s0, t5, s0
	addi	t5, t5, 2
	addi	t4, t4, 128
	addi	t0, t0, 1
	addi	a6, a6, 128
	addi	a5, a5, 1
	addi	a4, a4, 128
	addi	a3, a3, 1
	addi	a2, a2, 128
	addi	a1, a1, 1
	sh	t6, 0(s0)
	lw	t6, 516(sp)                     # 4-byte Folded Reload
	xor	t6, t5, t6
	seqz	t6, t6
	vx_pred_n	t6, a0
	bnez	t6, .LBB0_161
.LBB0_176:                              # %.preheader27
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t6, 0
	slti	s0, s8, 64
	slt	s1, a1, t3
	and	s1, s0, s1
	vx_split_n	s0, s1
	beqz	s1, .LBB0_178
# %bb.177:                              #   in Loop: Header=BB0_176 Depth=2
	add	t6, a2, s7
	lh	t6, 0(t6)
.LBB0_178:                              # %join_stub632
                                        #   in Loop: Header=BB0_176 Depth=2
	vx_join	s0
	li	s0, 0
	add	s1, t5, s4
	sh	t6, 0(s1)
	slt	t6, a3, t3
	and	s1, s9, t6
	vx_split_n	t6, s1
	beqz	s1, .LBB0_180
# %bb.179:                              #   in Loop: Header=BB0_176 Depth=2
	add	s0, a4, s7
	lh	s0, 0(s0)
.LBB0_180:                              # %join_stub631
                                        #   in Loop: Header=BB0_176 Depth=2
	vx_join	t6
	li	s1, 0
	lw	t6, 520(sp)                     # 4-byte Folded Reload
	add	t6, t5, t6
	sh	s0, 0(t6)
	slt	t6, a5, t3
	and	s0, s10, t6
	vx_split_n	t6, s0
	beqz	s0, .LBB0_182
# %bb.181:                              #   in Loop: Header=BB0_176 Depth=2
	add	s0, a6, s7
	lh	s1, 0(s0)
.LBB0_182:                              # %join_stub630
                                        #   in Loop: Header=BB0_176 Depth=2
	vx_join	t6
	li	t6, 0
	add	s0, t5, s3
	sh	s1, 0(s0)
	slt	s0, t0, t3
	and	s1, s11, s0
	vx_split_n	s0, s1
	beqz	s1, .LBB0_175
# %bb.183:                              #   in Loop: Header=BB0_176 Depth=2
	add	t6, t4, s7
	lh	t6, 0(t6)
	j	.LBB0_175
.LBB0_184:                              # %.loopexit33.loopexit
	lw	s2, 356(sp)                     # 4-byte Folded Reload
	lw	t0, 24(sp)                      # 4-byte Folded Reload
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	lw	t4, 16(sp)                      # 4-byte Folded Reload
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	lw	a7, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_186
.LBB0_185:
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	slli	a7, a0, 6
.LBB0_186:                              # %.loopexit33
	slli	a0, a3, 17
	add	a0, a1, a0
	csrr	a1, tmask
	j	.LBB0_188
.LBB0_187:                              # %join_stub627
                                        #   in Loop: Header=BB0_188 Depth=1
	vx_join	a2
	sltiu	a2, s2, 1008
	addi	s2, s2, 16
	addi	t0, t0, 64
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_190
.LBB0_188:                              # =>This Inner Loop Header: Depth=1
	srli	a4, s2, 6
	andi	a2, s2, 63
	or	a5, a4, s10
	or	a3, a2, a7
	slti	a2, a5, 512
	slti	a6, a3, 64
	and	a6, a2, a6
	vx_split_n	a2, a6
	beqz	a6, .LBB0_187
# %bb.189:                              #   in Loop: Header=BB0_188 Depth=1
	slli	a4, a4, 2
	slli	a5, a5, 8
	add	a4, t4, a4
	flw	fa5, 0(t0)
	flw	fa4, 0(a4)
	add	a5, a0, a5
	slli	a3, a3, 2
	add	a3, a5, a3
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	j	.LBB0_187
.LBB0_190:
	lw	ra, 732(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 736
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
