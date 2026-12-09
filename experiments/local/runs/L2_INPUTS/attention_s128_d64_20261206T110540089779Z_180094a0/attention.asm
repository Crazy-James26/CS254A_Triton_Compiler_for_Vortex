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
	lw	t6, 8(a0)
	lw	t5, 16(a0)
	lw	a1, 24(a0)
	sw	a5, 564(sp)
	sw	t6, 560(sp)
	sw	t5, 556(sp)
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
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	sw	a0, 540(sp)
	#APP
	csrr	s2, 3283
	#NO_APP
	#APP
	csrr	s10, 3295
	#NO_APP
	li	a0, 1023
	slli	a2, s2, 2
	sub	a4, a0, s2
	add	a0, s10, a2
	srli	a4, a4, 4
	add	a7, a2, s10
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
	add	t0, s10, a2
	lui	a0, 1
	lui	a7, 1046528
	add	t4, t0, a0
	addi	a0, a0, 64
	add	t3, s10, a0
	add	a0, t3, a2
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	sw	t4, 444(sp)                     # 4-byte Folded Spill
	sw	a7, 0(t4)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	sw	a0, 356(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	slli	s9, a6, 4
	addi	a7, s9, 16
	bgtz	a7, .LBB0_3
	j	.LBB0_185
.LBB0_3:
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	sw	t0, 24(sp)                      # 4-byte Folded Spill
	sw	zero, 492(sp)                   # 4-byte Folded Spill
	sw	zero, 516(sp)                   # 4-byte Folded Spill
	slti	t0, a7, 128
	li	t3, 128
	lui	a0, 3
	slli	a1, s2, 7
	sw	a1, 536(sp)                     # 4-byte Folded Spill
	czero.nez	t3, t3, t0
	czero.eqz	t0, a7, t0
	add	a7, s10, a1
	addi	t4, a0, -1788
	sw	t5, 532(sp)                     # 4-byte Folded Spill
	addi	t5, a0, -1784
	mv	a4, t6
	addi	t6, a0, -1780
	addi	s0, a0, -1776
	addi	s1, a0, -1772
	mv	a1, a3
	sw	a5, 528(sp)                     # 4-byte Folded Spill
	mv	a5, s2
	addi	s2, a0, -1768
	addi	s3, a0, -1764
	addi	s4, a0, -1760
	addi	s5, a0, -1756
	addi	s6, a0, -1752
	addi	s7, a0, -1748
	addi	s8, a0, -1744
	sw	s9, 496(sp)                     # 4-byte Folded Spill
	addi	s9, a0, -1740
	mv	a3, s10
	sw	s10, 372(sp)                    # 4-byte Folded Spill
	addi	s10, a0, -1736
	addi	s11, a0, -1732
	addi	ra, a0, -1728
	or	t0, t0, t3
	sw	t0, 352(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1724
	add	t4, a7, t4
	sw	t4, 348(sp)                     # 4-byte Folded Spill
	add	t5, a7, t5
	sw	t5, 344(sp)                     # 4-byte Folded Spill
	add	t6, a7, t6
	sw	t6, 340(sp)                     # 4-byte Folded Spill
	add	s0, a7, s0
	sw	s0, 336(sp)                     # 4-byte Folded Spill
	add	s1, a7, s1
	sw	s1, 332(sp)                     # 4-byte Folded Spill
	add	s2, a7, s2
	sw	s2, 328(sp)                     # 4-byte Folded Spill
	add	s3, a7, s3
	sw	s3, 324(sp)                     # 4-byte Folded Spill
	add	s4, a7, s4
	sw	s4, 320(sp)                     # 4-byte Folded Spill
	add	s5, a7, s5
	sw	s5, 316(sp)                     # 4-byte Folded Spill
	add	s6, a7, s6
	sw	s6, 312(sp)                     # 4-byte Folded Spill
	add	s7, a7, s7
	sw	s7, 308(sp)                     # 4-byte Folded Spill
	add	s8, a7, s8
	sw	s8, 304(sp)                     # 4-byte Folded Spill
	add	s9, a7, s9
	sw	s9, 300(sp)                     # 4-byte Folded Spill
	add	s10, a7, s10
	sw	s10, 296(sp)                    # 4-byte Folded Spill
	add	s11, a7, s11
	sw	s11, 292(sp)                    # 4-byte Folded Spill
	add	ra, a7, ra
	sw	ra, 288(sp)                     # 4-byte Folded Spill
	add	t0, a7, t0
	sw	t0, 284(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1720
	add	t0, a7, t0
	sw	t0, 280(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1716
	add	t0, a7, t0
	sw	t0, 276(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1712
	add	t0, a7, t0
	sw	t0, 272(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1708
	add	t0, a7, t0
	sw	t0, 268(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1704
	add	t0, a7, t0
	sw	t0, 264(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1700
	add	t0, a7, t0
	sw	t0, 260(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1696
	add	t0, a7, t0
	sw	t0, 256(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1692
	add	t0, a7, t0
	sw	t0, 252(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1688
	add	t0, a7, t0
	sw	t0, 248(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1684
	add	t0, a7, t0
	sw	t0, 244(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1680
	add	t0, a7, t0
	sw	t0, 240(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1676
	add	t0, a7, t0
	sw	t0, 236(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1672
	add	t0, a7, t0
	sw	t0, 232(sp)                     # 4-byte Folded Spill
	addi	t0, a0, -1668
	add	a7, a7, t0
	sw	a7, 228(sp)                     # 4-byte Folded Spill
	add	a7, a3, a2
	addi	t0, a0, 256
	add	t0, a7, t0
	sw	t0, 440(sp)                     # 4-byte Folded Spill
	addi	t0, a0, 1344
	add	a7, a7, t0
	sw	a7, 224(sp)                     # 4-byte Folded Spill
	srli	t5, a1, 25
	srli	a7, a6, 28
	sw	t5, 220(sp)                     # 4-byte Folded Spill
	add	t5, t5, a7
	slli	t4, a1, 7
	lw	a7, 496(sp)                     # 4-byte Folded Reload
	add	a7, t4, a7
	sltu	t0, a7, t4
	sw	a7, 512(sp)                     # 4-byte Folded Spill
	add	t5, t5, t0
	srli	t6, a5, 5
	slli	t0, t6, 1
	lw	a3, 536(sp)                     # 4-byte Folded Reload
	add	t0, a3, t0
	lui	t3, 1
	addi	s6, t3, 128
	addi	t3, s6, 64
	add	t0, t0, t3
	sw	t0, 96(sp)                      # 4-byte Folded Spill
	lui	s7, 2
	addi	s1, a5, 16
	srli	s0, s1, 5
	addi	s2, s7, -1920
	slli	t0, s0, 1
	add	t3, a3, s2
	add	t0, t3, t0
	sw	t0, 92(sp)                      # 4-byte Folded Spill
	addi	s3, a5, 48
	srli	s10, s3, 6
	slli	t0, s10, 1
	sw	s10, 508(sp)                    # 4-byte Folded Spill
	add	t0, t0, s2
	sw	t0, 524(sp)                     # 4-byte Folded Spill
	addi	s4, a5, 32
	mv	a3, a5
	srli	t3, s4, 6
	slli	s5, t3, 1
	add	s2, s5, s2
	sw	s2, 88(sp)                      # 4-byte Folded Spill
	sltiu	s2, a7, 1009
	czero.nez	t5, s2, t5
	slli	a6, a6, 11
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	slli	a1, a1, 14
	add	s2, a1, a6
	slli	a6, a5, 28
	srli	s5, a6, 30
	sw	s5, 520(sp)                     # 4-byte Folded Spill
	slli	s5, s5, 9
	or	s5, s2, s5
	lw	a5, 528(sp)                     # 4-byte Folded Reload
	add	s2, s2, a5
	andi	s2, s2, 3
	seqz	s2, s2
	mv	a7, a2
	and	a2, t5, s2
	sw	a2, 212(sp)                     # 4-byte Folded Spill
	add	s5, a5, s5
	sw	s5, 360(sp)                     # 4-byte Folded Spill
	andi	s2, a5, 3
	srli	a6, s1, 6
	slli	t6, t6, 7
	srli	s9, s3, 5
	srli	s1, s4, 5
	lw	a5, 108(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 7
	add	a5, a1, a5
	add	s3, t6, a7
	slli	s0, s0, 7
	srli	s8, a3, 6
	slli	t5, s8, 7
	add	t6, a1, t5
	add	s4, a5, t5
	add	t6, a4, t6
	sw	t6, 460(sp)                     # 4-byte Folded Spill
	slli	t5, s10, 7
	add	t6, a1, t5
	add	s5, a5, t5
	slli	t5, t3, 7
	add	s11, a1, t5
	add	ra, a5, t5
	slli	t5, a6, 7
	add	a5, a5, t5
	add	t5, a1, t5
	add	t0, a1, a7
	slli	s10, s1, 7
	add	t0, t0, s10
	add	a2, s0, a7
	add	t6, t6, a4
	sw	t6, 500(sp)                     # 4-byte Folded Spill
	add	s11, s11, a4
	sw	s11, 480(sp)                    # 4-byte Folded Spill
	add	t5, t5, a4
	sw	t5, 476(sp)                     # 4-byte Folded Spill
	add	t5, s3, a1
	add	t5, a4, t5
	sw	t5, 456(sp)                     # 4-byte Folded Spill
	slli	t5, s9, 7
	add	s0, a1, t5
	add	s0, a4, s0
	sw	s0, 452(sp)                     # 4-byte Folded Spill
	add	t0, a4, t0
	sw	t0, 448(sp)                     # 4-byte Folded Spill
	sw	a1, 84(sp)                      # 4-byte Folded Spill
	add	s0, a2, a1
	add	s0, s0, a4
	sw	s0, 464(sp)                     # 4-byte Folded Spill
	andi	a1, a4, 3
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	lw	a1, 532(sp)                     # 4-byte Folded Reload
	add	s3, a1, s3
	sw	s3, 488(sp)                     # 4-byte Folded Spill
	add	t5, a1, t5
	sw	t5, 80(sp)                      # 4-byte Folded Spill
	add	s10, a1, s10
	sw	s10, 76(sp)                     # 4-byte Folded Spill
	add	s4, a1, s4
	sw	s4, 484(sp)                     # 4-byte Folded Spill
	add	a2, a2, a1
	sw	a2, 472(sp)                     # 4-byte Folded Spill
	add	s5, s5, a1
	sw	s5, 468(sp)                     # 4-byte Folded Spill
	add	ra, ra, a1
	sw	ra, 424(sp)                     # 4-byte Folded Spill
	add	a5, a5, a1
	sw	a5, 420(sp)                     # 4-byte Folded Spill
	andi	a1, a1, 3
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	fmv.w.x	fa6, zero
	slli	s9, s9, 1
	slli	a4, s1, 1
	slli	a1, s8, 1
	add	a1, a1, s6
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	add	s9, s9, s6
	sw	s9, 68(sp)                      # 4-byte Folded Spill
	add	a4, a4, s6
	sw	a4, 64(sp)                      # 4-byte Folded Spill
	slli	a1, a6, 1
	add	s11, a1, s6
	lw	a1, 372(sp)                     # 4-byte Folded Reload
	add	s3, a1, s6
	addi	a2, s7, 128
	slli	a5, a3, 5
	andi	a4, a5, 384
	addi	a5, a0, -1920
	addi	t0, a0, -1856
	addi	t5, a0, -1792
	addi	s9, a0, 320
	addi	s10, a0, 336
	addi	ra, a0, 352
	addi	a0, a0, 368
	add	s4, s8, t4
	li	s6, 2047
	sub	s6, s6, a3
	srli	s7, s6, 6
	slli	s8, a3, 6
	slli	s6, s7, 1
	add	s5, s8, s6
	andi	t6, s8, 768
	sw	t6, 204(sp)                     # 4-byte Folded Spill
	add	s8, a1, s8
	mv	s6, a1
	sw	s8, 60(sp)                      # 4-byte Folded Spill
	li	s8, 1023
	sub	s8, s8, a3
	li	t6, 511
	sub	t6, t6, a3
	mv	s1, a3
	lui	s0, 32769
	addi	s0, s0, -1
	sw	s0, 200(sp)                     # 4-byte Folded Spill
	lui	s0, 208896
	addi	s0, s0, 1
	sw	s0, 196(sp)                     # 4-byte Folded Spill
	lui	s0, 8
	addi	s0, s0, -512
	sw	s0, 380(sp)                     # 4-byte Folded Spill
	li	s0, 31
	slli	s0, s0, 10
	sw	s0, 376(sp)                     # 4-byte Folded Spill
	add	s0, a1, a2
	add	a3, a1, a5
	add	a2, a1, t0
	add	t5, a1, t5
	andi	a5, s1, 12
	sw	a5, 184(sp)                     # 4-byte Folded Spill
	lw	a1, 512(sp)                     # 4-byte Folded Reload
	or	a5, a1, a5
	sw	a5, 180(sp)                     # 4-byte Folded Spill
	lw	a5, 508(sp)                     # 4-byte Folded Reload
	add	a5, a5, t4
	sw	a5, 512(sp)                     # 4-byte Folded Spill
	add	t3, t3, t4
	sw	t3, 508(sp)                     # 4-byte Folded Spill
	sw	t4, 216(sp)                     # 4-byte Folded Spill
	add	a6, a6, t4
	sw	a6, 504(sp)                     # 4-byte Folded Spill
	sw	a4, 208(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 1
	add	a4, s6, a4
	add	s10, a4, s10
	sw	s10, 176(sp)                    # 4-byte Folded Spill
	add	ra, a4, ra
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	add	a0, a4, a0
	sw	a0, 168(sp)                     # 4-byte Folded Spill
	add	a4, a4, s9
	sw	a4, 164(sp)                     # 4-byte Folded Spill
	slli	s10, s1, 1
	add	s9, s10, s9
	lw	a6, 520(sp)                     # 4-byte Folded Reload
	slli	a6, a6, 10
	srli	a4, s8, 6
	lw	t0, 516(sp)                     # 4-byte Folded Reload
	slli	t6, t6, 1
	lw	a0, 536(sp)                     # 4-byte Folded Reload
	add	a5, s0, a0
	sw	a5, 160(sp)                     # 4-byte Folded Spill
	add	a5, t5, a0
	sw	a5, 156(sp)                     # 4-byte Folded Spill
	add	a5, s3, a7
	addi	s8, a5, 192
	add	t5, t5, a7
	sw	t5, 436(sp)                     # 4-byte Folded Spill
	mv	t5, s4
	sw	a3, 520(sp)                     # 4-byte Folded Spill
	add	a1, a3, a7
	sw	a1, 432(sp)                     # 4-byte Folded Spill
	sw	a2, 188(sp)                     # 4-byte Folded Spill
	add	a2, a2, a7
	sw	a2, 428(sp)                     # 4-byte Folded Spill
	sw	s0, 192(sp)                     # 4-byte Folded Spill
	add	s0, s0, a7
	sw	s0, 148(sp)                     # 4-byte Folded Spill
	andi	a2, t6, -32
	lw	t3, 460(sp)                     # 4-byte Folded Reload
	add	a2, s9, a2
	add	s9, s6, s9
	sw	s9, 144(sp)                     # 4-byte Folded Spill
	add	a6, a6, s6
	add	s7, s4, s7
	slli	a5, a4, 8
	slli	a4, a4, 7
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 6
	sw	a1, 8(sp)                       # 4-byte Folded Spill
	or	a1, s1, a1
	ori	a7, a1, 16
	slti	a7, a7, 64
	sw	a7, 52(sp)                      # 4-byte Folded Spill
	ori	a7, a1, 32
	slti	a7, a7, 64
	sw	a7, 48(sp)                      # 4-byte Folded Spill
	sw	a1, 56(sp)                      # 4-byte Folded Spill
	ori	a7, a1, 48
	slti	a1, a7, 64
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	lw	a0, 524(sp)                     # 4-byte Folded Reload
	addi	a1, a0, 1024
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	addi	a1, s11, 1024
	sw	a1, 536(sp)                     # 4-byte Folded Spill
	addi	a1, a6, 512
	sw	a1, 140(sp)                     # 4-byte Folded Spill
	addi	s7, s7, 1
	sw	s7, 36(sp)                      # 4-byte Folded Spill
	addi	s7, a5, 256
	add	a4, a4, s10
	lw	a0, 500(sp)                     # 4-byte Folded Reload
	addi	t4, a0, 96
	lw	a0, 480(sp)                     # 4-byte Folded Reload
	addi	a7, a0, 64
	lw	a0, 476(sp)                     # 4-byte Folded Reload
	addi	a5, a0, 32
	lw	a0, 472(sp)                     # 4-byte Folded Reload
	addi	a1, a0, 64
	sw	a1, 480(sp)                     # 4-byte Folded Spill
	lw	a0, 468(sp)                     # 4-byte Folded Reload
	addi	a1, a0, 96
	sw	a1, 476(sp)                     # 4-byte Folded Spill
	lw	a0, 424(sp)                     # 4-byte Folded Reload
	addi	a1, a0, 64
	sw	a1, 472(sp)                     # 4-byte Folded Spill
	lw	a0, 420(sp)                     # 4-byte Folded Reload
	addi	a1, a0, 32
	sw	a1, 468(sp)                     # 4-byte Folded Spill
	addi	a0, a4, 224
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	mv	a4, s10
	add	s5, s5, s6
	add	a2, a2, s6
	lw	a0, 464(sp)                     # 4-byte Folded Reload
	addi	ra, a0, 64
	addi	s6, s5, 2
	sw	s6, 532(sp)                     # 4-byte Folded Spill
	lw	s6, 448(sp)                     # 4-byte Folded Reload
	lw	s5, 452(sp)                     # 4-byte Folded Reload
	lw	s4, 456(sp)                     # 4-byte Folded Reload
	addi	a1, a2, 32
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	sw	s1, 364(sp)                     # 4-byte Folded Spill
	lw	a1, 496(sp)                     # 4-byte Folded Reload
	or	a1, s1, a1
	sw	a1, 128(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	sw	a1, 124(sp)                     # 4-byte Folded Spill
	lui	s10, 2048
	li	s11, 56
	addi	a0, a4, 96
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	sw	a4, 528(sp)                     # 4-byte Folded Spill
	addi	a0, a4, 64
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	sw	s3, 368(sp)                     # 4-byte Folded Spill
	addi	a0, s3, 48
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	lw	a0, 360(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 264
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	sw	s8, 152(sp)                     # 4-byte Folded Spill
	sw	s7, 136(sp)                     # 4-byte Folded Spill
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
	lw	a2, 216(sp)                     # 4-byte Folded Reload
	add	a1, a2, t0
	sltu	a2, a1, a2
	lw	a3, 220(sp)                     # 4-byte Folded Reload
	add	a2, a3, a2
	sltiu	a1, a1, 993
	seqz	a2, a2
	and	a1, a2, a1
	sw	t0, 516(sp)                     # 4-byte Folded Spill
	sw	a1, 384(sp)                     # 4-byte Folded Spill
	sw	t3, 460(sp)                     # 4-byte Folded Spill
	sw	t5, 464(sp)                     # 4-byte Folded Spill
	sw	t4, 424(sp)                     # 4-byte Folded Spill
	sw	a7, 420(sp)                     # 4-byte Folded Spill
	sw	a5, 416(sp)                     # 4-byte Folded Spill
	beqz	a1, .LBB0_109
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_109
# %bb.6:                                # %.preheader563
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a2, tmask
	lw	a3, 120(sp)                     # 4-byte Folded Reload
.LBB0_7:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	a4, s4, a1
	lw	a4, 0(a4)
	add	a5, s8, a1
	add	a6, ra, a1
	sw	a4, -192(a5)
	lw	a4, 0(a6)
	slli	a6, a3, 1
	add	a7, s6, a1
	sw	a4, -128(a5)
	add	a4, s5, a1
	lw	a7, 0(a7)
	andi	a6, a6, 124
	add	a4, a4, a6
	addi	a1, a1, 256
	sw	a7, -64(a5)
	lw	a4, 0(a4)
	addi	a3, a3, 128
	xor	a6, a1, s7
	seqz	a6, a6
	sw	a4, 0(a5)
	vx_pred_n	a6, a2
	beqz	a6, .LBB0_7
.LBB0_8:                                # %.loopexit30
                                        #   in Loop: Header=BB0_4 Depth=1
	sw	ra, 412(sp)                     # 4-byte Folded Spill
	sw	s6, 448(sp)                     # 4-byte Folded Spill
	sw	s5, 452(sp)                     # 4-byte Folded Spill
	sw	s4, 456(sp)                     # 4-byte Folded Spill
	li	t3, 0
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	#APP
	csrr	a1, tid
	#NO_APP
	#APP
	csrr	a4, ng
	#NO_APP
	srli	a3, a1, 1
	slli	a2, a1, 1
	andi	a0, a1, 1
	lw	a1, 368(sp)                     # 4-byte Folded Reload
	sw	a4, 400(sp)                     # 4-byte Folded Spill
	sub	s6, a1, a4
	lw	s9, 180(sp)                     # 4-byte Folded Reload
	add	s9, s9, a3
	andi	a2, a2, 2
	sw	a2, 388(sp)                     # 4-byte Folded Spill
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	add	a1, a3, a1
	sw	a1, 392(sp)                     # 4-byte Folded Spill
	sw	a3, 404(sp)                     # 4-byte Folded Spill
	slli	a1, a3, 7
	sw	a0, 408(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 2
	lw	ra, 192(sp)                     # 4-byte Folded Reload
	add	ra, ra, a1
	addi	s7, s9, 2
	or	s8, a1, a0
	sw	a0, 396(sp)                     # 4-byte Folded Spill
	add	ra, ra, a0
	lw	t6, 360(sp)                     # 4-byte Folded Reload
	add	t6, t6, s8
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	add	s8, a0, s8
	li	t5, 1
	lw	s0, 212(sp)                     # 4-byte Folded Reload
	lw	s1, 208(sp)                     # 4-byte Folded Reload
	lui	s3, 260096
	j	.LBB0_10
.LBB0_9:                                # %.loopexit
                                        #   in Loop: Header=BB0_10 Depth=2
	or	a1, t3, s1
	andi	a2, t5, 1
	slli	a1, a1, 2
	add	a1, ra, a1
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
	li	t3, 16
	li	t5, 0
	beqz	a2, .LBB0_43
.LBB0_10:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_16 Depth 3
                                        #       Child Loop BB0_12 Depth 3
	slli	a3, t3, 7
	beqz	s0, .LBB0_13
# %bb.11:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_10 Depth=2
	add	a2, s6, a3
	li	a3, -8
	mv	a4, s8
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
	flw	fs8, -264(a4)
	flw	fs9, -256(a4)
	flw	fs10, -8(a4)
	flw	fs11, 0(a4)
	or	a1, a2, s10
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	a3, a3, 8
	addi	a2, a2, 16
	addi	a4, a4, 16
	bltu	a3, s11, .LBB0_12
	j	.LBB0_9
.LBB0_13:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_10 Depth=2
	li	a2, 0
	add	a3, s6, a3
	fmv.w.x	fa1, zero
	li	a4, -8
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
	vx_join	t4
	or	a1, t0, a7
	fmv.w.x	fs11, a1
.LBB0_15:                               # %join_stub611
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	a6
	add	a1, a3, a2
	or	a1, a1, s10
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	bgeu	a4, s11, .LBB0_9
.LBB0_16:                               # %.preheader25
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	li	a6, 0
	slti	a5, s9, 1024
	vx_split_n	a7, a5
	add	a1, t6, a2
	beqz	a5, .LBB0_19
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=3
	beqz	s2, .LBB0_22
# %bb.18:                               #   in Loop: Header=BB0_16 Depth=3
	lhu	a6, 0(a1)
.LBB0_19:                               #   in Loop: Header=BB0_16 Depth=3
	li	t0, 0
	vx_split_n	t4, a5
	beqz	a5, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_16 Depth=3
	lh	t0, 2(a1)
	slli	t0, t0, 16
.LBB0_21:                               # %join_stub607
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	t4
	or	a6, t0, a6
	fmv.w.x	fs8, a6
	j	.LBB0_23
.LBB0_22:                               #   in Loop: Header=BB0_16 Depth=3
	flw	fs8, 0(a1)
.LBB0_23:                               # %join_stub614
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	a7
	li	a7, 0
	vx_split_n	a6, a5
	beqz	a5, .LBB0_26
# %bb.24:                               #   in Loop: Header=BB0_16 Depth=3
	beqz	s2, .LBB0_29
# %bb.25:                               #   in Loop: Header=BB0_16 Depth=3
	lhu	a7, 8(a1)
.LBB0_26:                               #   in Loop: Header=BB0_16 Depth=3
	li	t0, 0
	vx_split_n	t4, a5
	beqz	a5, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_16 Depth=3
	lh	t0, 10(a1)
	slli	t0, t0, 16
.LBB0_28:                               # %join_stub608
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	t4
	or	a5, t0, a7
	fmv.w.x	fs9, a5
	j	.LBB0_30
.LBB0_29:                               #   in Loop: Header=BB0_16 Depth=3
	flw	fs9, 8(a1)
.LBB0_30:                               # %join_stub613
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	a6
	li	a7, 0
	slti	a5, s7, 1024
	vx_split_n	a6, a5
	beqz	a5, .LBB0_33
# %bb.31:                               #   in Loop: Header=BB0_16 Depth=3
	beqz	s2, .LBB0_36
# %bb.32:                               #   in Loop: Header=BB0_16 Depth=3
	lhu	a7, 256(a1)
.LBB0_33:                               #   in Loop: Header=BB0_16 Depth=3
	li	t0, 0
	vx_split_n	t4, a5
	beqz	a5, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_16 Depth=3
	lh	t0, 258(a1)
	slli	t0, t0, 16
.LBB0_35:                               # %join_stub609
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	t4
	or	a7, t0, a7
	fmv.w.x	fs10, a7
	j	.LBB0_37
.LBB0_36:                               #   in Loop: Header=BB0_16 Depth=3
	flw	fs10, 256(a1)
.LBB0_37:                               # %join_stub612
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	a6
	li	a7, 0
	vx_split_n	a6, a5
	beqz	a5, .LBB0_40
# %bb.38:                               #   in Loop: Header=BB0_16 Depth=3
	beqz	s2, .LBB0_42
# %bb.39:                               #   in Loop: Header=BB0_16 Depth=3
	lhu	a7, 264(a1)
.LBB0_40:                               #   in Loop: Header=BB0_16 Depth=3
	li	t0, 0
	vx_split_n	t4, a5
	beqz	a5, .LBB0_14
# %bb.41:                               #   in Loop: Header=BB0_16 Depth=3
	lh	t0, 266(a1)
	slli	t0, t0, 16
	j	.LBB0_14
.LBB0_42:                               #   in Loop: Header=BB0_16 Depth=3
	flw	fs11, 264(a1)
	j	.LBB0_15
.LBB0_43:                               #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	s8, 516(sp)                     # 4-byte Folded Reload
	lw	a4, 128(sp)                     # 4-byte Folded Reload
	slt	a2, a4, s8
	vx_split	a1, a2
	lui	ra, 1046528
	fmv.w.x	fa4, ra
	lui	a3, 253952
	fmv.w.x	fa5, a3
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	bnez	a2, .LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 0(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_45:                               # %join_stub667
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a1
	lw	s9, 496(sp)                     # 4-byte Folded Reload
	lw	s7, 520(sp)                     # 4-byte Folded Reload
	lw	a0, 528(sp)                     # 4-byte Folded Reload
	slt	a2, s8, a4
	vx_split_n	a1, a2
	fmv.w.x	fa2, ra
	beqz	a2, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 4(a3)
	fmul.s	fa2, fa3, fa5
.LBB0_47:                               # %join_stub666
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a1
	addi	a1, s8, 2
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 8(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_49:                               # %join_stub665
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa4, fa2
	vx_join	a1
	addi	a1, s8, 3
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 12(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_51:                               # %join_stub664
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 4
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_53
# %bb.52:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 16(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_53:                               # %join_stub663
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s8, 5
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_55
# %bb.54:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 20(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_55:                               # %join_stub662
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 6
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 24(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_57:                               # %join_stub661
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s8, 7
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 28(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_59:                               # %join_stub660
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 8
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 32(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_61:                               # %join_stub659
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s8, 9
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 36(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_63:                               # %join_stub658
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 10
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_65
# %bb.64:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 40(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_65:                               # %join_stub657
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s8, 11
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 44(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_67:                               # %join_stub656
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 12
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 48(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_69:                               # %join_stub655
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s8, 13
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 52(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_71:                               # %join_stub654
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 14
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 56(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_73:                               # %join_stub653
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s8, 15
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 60(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_75:                               # %join_stub652
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 16
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_77
# %bb.76:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 64(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_77:                               # %join_stub651
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s8, 17
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_79
# %bb.78:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 68(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_79:                               # %join_stub650
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 18
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 72(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_81:                               # %join_stub649
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s8, 19
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 76(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_83:                               # %join_stub648
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 20
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_85
# %bb.84:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 80(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_85:                               # %join_stub647
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s8, 21
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 84(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_87:                               # %join_stub646
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 22
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_89
# %bb.88:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 88(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_89:                               # %join_stub645
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s8, 23
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 92(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_91:                               # %join_stub644
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 24
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_93
# %bb.92:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 96(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_93:                               # %join_stub643
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s8, 25
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_95
# %bb.94:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 100(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_95:                               # %join_stub642
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 26
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_97
# %bb.96:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 104(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_97:                               # %join_stub641
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s8, 27
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_99
# %bb.98:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 108(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_99:                               # %join_stub640
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 28
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_101
# %bb.100:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 112(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_101:                              # %join_stub639
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa4
	vx_join	a1
	addi	a1, s8, 29
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa4, ra
	bnez	a2, .LBB0_103
# %bb.102:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa4, 116(a3)
	fmul.s	fa4, fa4, fa5
.LBB0_103:                              # %join_stub638
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa2, fa2, fa3
	vx_join	a1
	addi	a1, s8, 30
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa3, ra
	bnez	a2, .LBB0_105
# %bb.104:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, 120(a3)
	fmul.s	fa3, fa3, fa5
.LBB0_105:                              # %join_stub637
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa4, fa2, fa4
	vx_join	a1
	addi	a1, s8, 31
	slt	a2, a4, a1
	vx_split	a1, a2
	fmv.w.x	fa2, ra
	bnez	a2, .LBB0_107
# %bb.106:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa2, 124(a3)
	fmul.s	fa2, fa2, fa5
.LBB0_107:                              # %join_stub636
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa4, fa4, fa3
	vx_join	a1
	fmax.s	fa3, fa4, fa2
	lui	a1, 797408
	fmv.w.x	fa4, a1
	fmv.w.x	fa1, zero
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
	sw	a1, 524(sp)                     # 4-byte Folded Spill
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
	sw	a1, 500(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a3, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a4, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a5, %pcrel_hi(.LCPI0_4)
	lw	t3, 432(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(t3)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a2, 444(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a2)
	flw	fa2, 0(t3)
.Lpcrel_hi5:
	auipc	a6, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	a7, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t0, %pcrel_hi(.LCPI0_7)
	fmax.s	fa3, fa3, fa2
	fsw	fa3, 0(t3)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fa3, 0(a2)
	flw	fa2, 0(t3)
.Lpcrel_hi8:
	auipc	t3, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	t4, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t5, %pcrel_hi(.LCPI0_10)
	fsub.s	fa2, fa3, fa2
	fle.s	t6, fa4, fa2
	fle.s	s0, fa2, fa1
	and	s0, t6, s0
	vx_split_n	t6, s0
	fmv.w.x	fa3, s3
	beqz	s0, .LBB0_119
# %bb.108:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a2, 782336
	fmv.w.x	fa1, a2
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a3)
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a6)
	fmadd.s	fa1, fa2, fa0, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s0, fa1, rtz
	fcvt.s.w	fa1, s0
	fmadd.s	fa2, fa1, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa2, fa1, ft1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t4)
	fmadd.s	fa0, fa2, fa0, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(t5)
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, ft1
	fmadd.s	fa1, fa2, fa1, ft2
	lui	a2, 258048
	fmv.w.x	fa0, a2
	slli	s0, s0, 23
	add	s0, s0, s3
	fmadd.s	fa1, fa2, fa1, fa0
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	fmv.w.x	fa1, s0
	fmul.s	fa2, fa2, fa1
	j	.LBB0_134
.LBB0_109:                              # %.preheader31.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	add	a1, a1, t0
	csrr	a2, tmask
	lw	a3, 504(sp)                     # 4-byte Folded Reload
	mv	a4, a5
	lw	a5, 368(sp)                     # 4-byte Folded Reload
	lw	a6, 508(sp)                     # 4-byte Folded Reload
	mv	t0, t3
	lw	t3, 512(sp)                     # 4-byte Folded Reload
	lw	a0, 528(sp)                     # 4-byte Folded Reload
	j	.LBB0_111
.LBB0_110:                              # %join_stub
                                        #   in Loop: Header=BB0_111 Depth=2
	vx_join	s0
	sh	s1, 96(t6)
	addi	t5, t5, 1
	addi	t4, t4, 128
	addi	t3, t3, 1
	addi	t0, t0, 128
	addi	a7, a7, 128
	addi	a6, a6, 1
	addi	a5, a5, 128
	addi	a4, a4, 128
	addi	a3, a3, 1
	xor	t6, t5, a1
	seqz	t6, t6
	vx_pred_n	t6, a2
	bnez	t6, .LBB0_8
.LBB0_111:                              # %.preheader31
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s0, 0
	slti	s1, t5, 1024
	vx_split_n	t6, s1
	beqz	s1, .LBB0_113
# %bb.112:                              #   in Loop: Header=BB0_111 Depth=2
	add	s0, t0, a0
	lh	s0, 0(s0)
.LBB0_113:                              # %join_stub606
                                        #   in Loop: Header=BB0_111 Depth=2
	vx_join	t6
	li	s1, 0
	add	t6, a5, a0
	slti	s3, a3, 1024
	sh	s0, 0(t6)
	vx_split_n	s0, s3
	beqz	s3, .LBB0_115
# %bb.114:                              #   in Loop: Header=BB0_111 Depth=2
	add	s1, a4, a0
	lh	s1, 0(s1)
.LBB0_115:                              # %join_stub605
                                        #   in Loop: Header=BB0_111 Depth=2
	vx_join	s0
	li	s0, 0
	sh	s1, 32(t6)
	slti	s3, a6, 1024
	vx_split_n	s1, s3
	beqz	s3, .LBB0_117
# %bb.116:                              #   in Loop: Header=BB0_111 Depth=2
	add	s0, a7, a0
	lh	s0, 0(s0)
.LBB0_117:                              # %join_stub604
                                        #   in Loop: Header=BB0_111 Depth=2
	vx_join	s1
	li	s1, 0
	sh	s0, 64(t6)
	slti	s3, t3, 1024
	vx_split_n	s0, s3
	beqz	s3, .LBB0_110
# %bb.118:                              #   in Loop: Header=BB0_111 Depth=2
	add	s1, t4, a0
	lh	s1, 0(s1)
	j	.LBB0_110
.LBB0_119:                              #   in Loop: Header=BB0_4 Depth=1
	feq.s	s0, fa2, fa2
	xori	s1, s0, 1
	vx_split	s0, s1
	bnez	s1, .LBB0_133
# %bb.120:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 524(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi0)(a0)
	lui	a0, 522240
	fmv.w.x	fa0, a0
	flt.s	s3, ft0, fa2
	vx_split	s1, s3
	bnez	s3, .LBB0_132
# %bb.121:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 260096
	lw	a0, 500(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a0)
	flt.s	s4, fa2, fa0
	vx_split	s3, s4
	bnez	s4, .LBB0_131
# %bb.122:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a3)
	lui	a2, 258048
	fmv.w.x	fa1, a2
	fmul.s	fa0, fa2, fa0
	fmv.w.x	ft0, zero
	fle.s	s4, ft0, fa0
	xor	s4, s4, zero
	snez	s5, s4
	vx_split	s4, s5
	fmv.s	ft0, fa1
	bnez	s5, .LBB0_124
# %bb.123:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a2, 782336
	fmv.w.x	ft0, a2
.LBB0_124:                              #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s5, fa0, rtz
	fcvt.s.w	fa0, s5
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t4)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t5)
	vx_join	s4
	slti	s4, s5, 128
	xori	s6, s4, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	vx_split_n	s4, s6
	beqz	s6, .LBB0_126
# %bb.125:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a0, 520192
	fmv.w.x	fa1, a0
	fmul.s	fa2, fa2, fa1
	fadd.s	fa1, fa2, fa2
	j	.LBB0_130
.LBB0_126:                              #   in Loop: Header=BB0_4 Depth=1
	slti	s7, s5, -126
	slli	s6, s5, 23
	vx_split_n	s5, s7
	beqz	s7, .LBB0_128
# %bb.127:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a0, 309248
	add	s6, s6, a0
	fmv.w.x	fa1, s6
	fmul.s	fa2, fa2, fa1
	lui	a0, 210944
	fmv.w.x	fa1, a0
	fmul.s	fa1, fa2, fa1
	lw	s7, 520(sp)                     # 4-byte Folded Reload
	j	.LBB0_129
.LBB0_128:                              #   in Loop: Header=BB0_4 Depth=1
	add	s6, s6, a1
	fmv.w.x	fa1, s6
	fmul.s	fa1, fa2, fa1
	lw	s7, 520(sp)                     # 4-byte Folded Reload
.LBB0_129:                              # %join_stub615
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s5
.LBB0_130:                              # %join_stub616
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s4
.LBB0_131:                              # %join_stub617
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s3
	fmv.s	fa0, fa1
.LBB0_132:                              # %join_stub618
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s1
	fmv.s	fa2, fa0
	lw	a0, 528(sp)                     # 4-byte Folded Reload
.LBB0_133:                              # %join_stub619
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s0
.LBB0_134:                              # %join_stub635
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 260096
	vx_join	t6
	lw	a2, 428(sp)                     # 4-byte Folded Reload
	fsw	fa2, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	csrr	t6, tmask
	lw	s0, 148(sp)                     # 4-byte Folded Reload
	lw	s1, 436(sp)                     # 4-byte Folded Reload
	lw	s3, 364(sp)                     # 4-byte Folded Reload
	j	.LBB0_137
.LBB0_135:                              #   in Loop: Header=BB0_137 Depth=2
	lui	a2, 782336
	fmv.w.x	fa1, a2
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a3)
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a6)
	fmadd.s	fa1, fa2, fa0, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	a2, fa1, rtz
	fcvt.s.w	fa1, a2
	fmadd.s	fa2, fa1, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa2, fa1, ft1, fa2
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t4)
	fmadd.s	fa0, fa2, fa0, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(t5)
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, ft1
	fmadd.s	fa1, fa2, fa1, ft2
	lui	s5, 258048
	fmv.w.x	fa0, s5
	slli	a2, a2, 23
	add	a2, a2, a1
	fmadd.s	fa1, fa2, fa1, fa0
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	fmv.w.x	fa1, a2
	fmul.s	fa2, fa2, fa1
.LBB0_136:                              # %join_stub633
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s4
	fsw	fa2, 0(s1)
	sltiu	a2, s3, 496
	addi	s3, s3, 16
	addi	s1, s1, 64
	addi	s0, s0, 64
	xori	a2, a2, 1
	vx_pred_n	a2, t6
	bnez	a2, .LBB0_155
.LBB0_137:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	s5, s3, 31
	srli	s4, s3, 5
	or	s5, s5, s8
	or	s6, s4, s9
	slt	s6, s6, s5
	vx_split	s5, s6
	fmv.w.x	fa2, ra
	bnez	s6, .LBB0_139
# %bb.138:                              #   in Loop: Header=BB0_137 Depth=2
	flw	fa2, 0(s0)
	fmul.s	fa2, fa2, fa5
.LBB0_139:                              # %join_stub634
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s5
	slli	s4, s4, 2
	add	s4, s7, s4
	flw	fa1, 0(s4)
	fsub.s	fa2, fa2, fa1
	fmv.w.x	fa1, zero
	fle.s	s4, fa4, fa2
	fle.s	s5, fa2, fa1
	and	s5, s4, s5
	vx_split	s4, s5
	bnez	s5, .LBB0_135
# %bb.140:                              #   in Loop: Header=BB0_137 Depth=2
	feq.s	s5, fa2, fa2
	xori	s6, s5, 1
	vx_split	s5, s6
	bnez	s6, .LBB0_154
# %bb.141:                              #   in Loop: Header=BB0_137 Depth=2
	lw	a0, 524(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	s7, fa0, fa2
	vx_split	s6, s7
	lui	a0, 522240
	fmv.w.x	fa0, a0
	bnez	s7, .LBB0_153
# %bb.142:                              #   in Loop: Header=BB0_137 Depth=2
	lw	a0, 500(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a0)
	flt.s	s8, fa2, fa0
	vx_split	s7, s8
	bnez	s8, .LBB0_152
# %bb.143:                              #   in Loop: Header=BB0_137 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a3)
	fmv.w.x	ft0, zero
	fmul.s	fa0, fa2, fa1
	fle.s	s8, ft0, fa0
	lui	a2, 258048
	fmv.w.x	fa1, a2
	xor	s8, s8, zero
	snez	s9, s8
	vx_split	s8, s9
	fmv.s	ft0, fa1
	bnez	s9, .LBB0_145
# %bb.144:                              #   in Loop: Header=BB0_137 Depth=2
	lui	a2, 782336
	fmv.w.x	ft0, a2
.LBB0_145:                              #   in Loop: Header=BB0_137 Depth=2
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s9, fa0, rtz
	fcvt.s.w	fa0, s9
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t4)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t5)
	vx_join	s8
	slti	s8, s9, 128
	xori	ra, s8, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	vx_split_n	s8, ra
	beqz	ra, .LBB0_147
# %bb.146:                              #   in Loop: Header=BB0_137 Depth=2
	lui	a0, 520192
	fmv.w.x	fa1, a0
	fmul.s	fa2, fa2, fa1
	fadd.s	fa1, fa2, fa2
	lui	ra, 1046528
	j	.LBB0_151
.LBB0_147:                              #   in Loop: Header=BB0_137 Depth=2
	slti	a2, s9, -126
	slli	ra, s9, 23
	vx_split_n	s9, a2
	beqz	a2, .LBB0_149
# %bb.148:                              #   in Loop: Header=BB0_137 Depth=2
	lui	a0, 309248
	add	ra, ra, a0
	fmv.w.x	fa1, ra
	fmul.s	fa2, fa2, fa1
	lui	a0, 210944
	fmv.w.x	fa1, a0
	fmul.s	fa1, fa2, fa1
	j	.LBB0_150
.LBB0_149:                              #   in Loop: Header=BB0_137 Depth=2
	add	ra, ra, a1
	fmv.w.x	fa1, ra
	fmul.s	fa1, fa2, fa1
.LBB0_150:                              # %join_stub620
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s9
	lui	ra, 1046528
.LBB0_151:                              # %join_stub621
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s8
	lw	s9, 496(sp)                     # 4-byte Folded Reload
.LBB0_152:                              # %join_stub622
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s7
	fmv.s	fa0, fa1
	lw	s8, 516(sp)                     # 4-byte Folded Reload
.LBB0_153:                              # %join_stub623
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s6
	fmv.s	fa2, fa0
	lw	s7, 520(sp)                     # 4-byte Folded Reload
	lw	a0, 528(sp)                     # 4-byte Folded Reload
.LBB0_154:                              # %join_stub624
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s5
	j	.LBB0_136
.LBB0_155:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 348(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 344(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 340(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a1, 336(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 332(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 328(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 324(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 320(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 316(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 312(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 308(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 304(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 300(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 296(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 292(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 288(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 284(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 280(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 276(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 272(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 268(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 264(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 260(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 256(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 252(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 248(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 244(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 232(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 228(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a1, 384(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_174
# %bb.156:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_174
# %bb.157:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_174
# %bb.158:                              #   in Loop: Header=BB0_4 Depth=1
	csrr	a2, tmask
	lw	a3, 480(sp)                     # 4-byte Folded Reload
	lw	a4, 28(sp)                      # 4-byte Folded Reload
	lw	a5, 372(sp)                     # 4-byte Folded Reload
	lw	a6, 120(sp)                     # 4-byte Folded Reload
	lw	a7, 488(sp)                     # 4-byte Folded Reload
	lw	s3, 492(sp)                     # 4-byte Folded Reload
	lw	s4, 96(sp)                      # 4-byte Folded Reload
	lw	s5, 92(sp)                      # 4-byte Folded Reload
	lw	s6, 84(sp)                      # 4-byte Folded Reload
	lw	s7, 80(sp)                      # 4-byte Folded Reload
	lw	s8, 76(sp)                      # 4-byte Folded Reload
	lw	s9, 68(sp)                      # 4-byte Folded Reload
	lw	ra, 64(sp)                      # 4-byte Folded Reload
	lw	a0, 32(sp)                      # 4-byte Folded Reload
.LBB0_159:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slli	t0, a6, 26
	slli	t3, a4, 26
	add	t4, a7, s6
	lw	t4, 0(t4)
	add	t5, a5, s4
	add	t6, a3, s6
	add	s0, a5, s5
	srli	s1, t4, 16
	sh	t4, -64(t5)
	sh	s1, 0(t5)
	lw	t4, 0(t6)
	add	t5, s6, s3
	add	t6, a5, ra
	add	s1, s6, s3
	sh	t4, 0(s0)
	srli	t4, t4, 16
	sh	t4, 64(s0)
	add	t4, a5, s9
	addi	a7, a7, 256
	addi	a6, a6, 128
	addi	a5, a5, 4
	addi	a4, a4, 128
	addi	a3, a3, 256
	srli	t0, t0, 27
	srli	t3, t3, 27
	add	t5, t5, a1
	add	s1, s1, a1
	addi	a1, a1, 256
	slli	s0, t3, 7
	add	t6, t6, s0
	xor	s0, a6, a0
	slli	t3, t3, 2
	add	t3, s8, t3
	add	t3, t3, t5
	lw	t3, 0(t3)
	slli	t5, t0, 2
	add	t5, s7, t5
	add	t5, t5, s1
	srli	s1, t3, 16
	sh	t3, 0(t6)
	sh	s1, 64(t6)
	lw	t3, 0(t5)
	slli	t0, t0, 7
	seqz	t5, s0
	add	t0, t4, t0
	srli	t4, t3, 16
	sh	t3, 0(t0)
	sh	t4, 64(t0)
	vx_pred_n	t5, a2
	beqz	t5, .LBB0_159
# %bb.160:                              # %.loopexit28.loopexit562
                                        #   in Loop: Header=BB0_4 Depth=1
	lw	s4, 200(sp)                     # 4-byte Folded Reload
	lw	s5, 196(sp)                     # 4-byte Folded Reload
.LBB0_161:                              # %.loopexit28
                                        #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	csrr	a1, tmask
	lw	a2, 436(sp)                     # 4-byte Folded Reload
	lw	a3, 144(sp)                     # 4-byte Folded Reload
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	lui	t6, 817152
	li	a0, 126
	li	s0, 125
	li	s1, -1
	j	.LBB0_164
.LBB0_162:                              #   in Loop: Header=BB0_164 Depth=2
	slli	a6, t0, 18
	srli	a6, a6, 31
	add	t0, t0, s4
	add	a6, t0, a6
	srli	a6, a6, 13
	or	a4, a6, a4
.LBB0_163:                              # %join_stub628
                                        #   in Loop: Header=BB0_164 Depth=2
	vx_join	a5
	sh	a4, 0(a3)
	addi	a3, a3, 32
	addi	a2, a2, 64
	xor	a4, a3, t5
	seqz	a4, a4
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_171
.LBB0_164:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 0(a2)
	slli	a5, a4, 1
	srli	a4, a4, 31
	srli	t0, a5, 1
	slli	a4, a4, 15
	add	a5, t0, t6
	srli	a5, a5, 24
	sltiu	a6, a5, 15
	vx_split	a5, a6
	bnez	a6, .LBB0_162
# %bb.165:                              #   in Loop: Header=BB0_164 Depth=2
	sltu	a7, t0, s5
	vx_split	a6, a7
	bnez	a7, .LBB0_170
# %bb.166:                              #   in Loop: Header=BB0_164 Depth=2
	srli	t3, t0, 23
	sltiu	t4, t3, 113
	vx_split_n	a7, t4
	beqz	t4, .LBB0_168
# %bb.167:                              #   in Loop: Header=BB0_164 Depth=2
	sub	t4, a0, t3
	slli	t0, t0, 9
	sub	t3, s0, t3
	srli	t0, t0, 9
	sll	t3, s1, t3
	or	t0, t0, s10
	not	t3, t3
	add	t3, t0, t3
	srl	t0, t0, t4
	andi	t0, t0, 1
	add	t0, t3, t0
	srl	t0, t0, t4
	or	a4, t0, a4
	j	.LBB0_169
.LBB0_168:                              #   in Loop: Header=BB0_164 Depth=2
	lui	t3, 522240
	sltu	t3, t3, t0
	slli	t0, t0, 10
	srli	t0, t0, 23
	lw	t4, 380(sp)                     # 4-byte Folded Reload
	or	t0, t0, t4
	czero.eqz	t0, t0, t3
	lw	t4, 376(sp)                     # 4-byte Folded Reload
	czero.nez	t3, t4, t3
	or	a4, t3, a4
	or	a4, t0, a4
.LBB0_169:                              # %join_stub625
                                        #   in Loop: Header=BB0_164 Depth=2
	vx_join	a7
.LBB0_170:                              # %join_stub626
                                        #   in Loop: Header=BB0_164 Depth=2
	vx_join	a6
	j	.LBB0_163
.LBB0_171:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a1, 388(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 1
	lw	a2, 404(sp)                     # 4-byte Folded Reload
	slli	s8, a2, 6
	lw	t5, 392(sp)                     # 4-byte Folded Reload
	slli	t5, t5, 2
	lw	a0, 116(sp)                     # 4-byte Folded Reload
	lw	a3, 400(sp)                     # 4-byte Folded Reload
	sub	t3, a0, a3
	slli	a2, a2, 8
	or	a3, s8, a1
	lw	t0, 164(sp)                     # 4-byte Folded Reload
	add	t6, t0, a1
	lw	a4, 188(sp)                     # 4-byte Folded Reload
	add	t5, a4, t5
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	add	s6, a5, a1
	lw	s5, 172(sp)                     # 4-byte Folded Reload
	add	s7, s5, a1
	lw	a7, 168(sp)                     # 4-byte Folded Reload
	add	a1, a7, a1
	lw	a4, 204(sp)                     # 4-byte Folded Reload
	add	a4, a4, s8
	lw	a0, 396(sp)                     # 4-byte Folded Reload
	or	s9, a2, a0
	add	t6, t6, s8
	addi	a2, a3, 8
	addi	s0, a3, 128
	addi	a3, a3, 136
	add	s6, s6, s8
	add	s7, s7, s8
	add	s8, a1, s8
	lw	a1, 408(sp)                     # 4-byte Folded Reload
	add	a1, a4, a1
	lw	a4, 140(sp)                     # 4-byte Folded Reload
	add	s9, a4, s9
	add	ra, t0, a2
	add	s3, t0, s0
	add	t0, t0, a3
	add	t4, a5, a2
	add	a6, a5, s0
	add	a5, a5, a3
	add	a4, s5, a2
	add	s4, s5, s0
	add	s5, s5, a3
	add	a2, a7, a2
	add	s0, a7, s0
	add	a3, a7, a3
	slli	a1, a1, 2
	lw	s1, 372(sp)                     # 4-byte Folded Reload
	add	s1, s1, a1
	li	a7, -16
	lui	a0, 1024
.LBB0_172:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(t6)
	flw	fa5, 0(t5)
	flw	fa4, 0(s1)
	flw	fa3, 8(s1)
	flw	fa2, 16(s1)
	flw	fa1, 24(s1)
	flw	ft1, 512(s1)
	flw	ft3, 520(s1)
	flw	ft5, 528(s1)
	flw	ft7, 536(s1)
	flw	fa0, 32(s1)
	flw	fa7, 40(s1)
	flw	ft8, 48(s1)
	flw	ft9, 56(s1)
	flw	ft10, 544(s1)
	flw	ft11, 552(s1)
	flw	fs2, 560(s1)
	flw	fs3, 568(s1)
	flw	fs4, 8(t5)
	flw	fs9, 0(ra)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, fa7
	fmul.s	fa2, fa5, ft8
	fmul.s	fa4, fa5, ft9
	flw	fs10, 0(s3)
	flw	fs11, 0(t0)
	fmul.s	ft1, ft1, fs4
	fmul.s	ft3, fs4, ft3
	fmul.s	ft5, fs4, ft5
	fmul.s	ft7, fs4, ft7
	fmul.s	fs1, fs4, ft10
	fmul.s	fa1, fs4, ft11
	fmul.s	fa3, fs4, fs2
	fmul.s	fa5, fs4, fs3
	addi	a1, t3, -48
	or	a1, a1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fs8, 0(s6)
	flw	fs9, 0(t4)
	flw	fs10, 0(a6)
	flw	fs11, 0(a5)
	addi	a1, t3, -32
	or	a1, a1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fs8, 0(s7)
	flw	fs9, 0(a4)
	flw	fs10, 0(s4)
	flw	fs11, 0(s5)
	addi	a1, t3, -16
	or	a1, a1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fs8, 0(s8)
	flw	fs9, 0(a2)
	flw	fs10, 0(s0)
	flw	fs11, 0(a3)
	or	a1, t3, a0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	fsw	ft0, -512(s9)
	fsw	ft2, -504(s9)
	fsw	ft4, -496(s9)
	fsw	ft6, -488(s9)
	fsw	ft1, 0(s9)
	fsw	ft3, 8(s9)
	fsw	ft5, 16(s9)
	fsw	ft7, 24(s9)
	fsw	fs0, -480(s9)
	fsw	fa0, -472(s9)
	fsw	fa2, -464(s9)
	fsw	fa4, -456(s9)
	fsw	fs1, 32(s9)
	fsw	fa1, 40(s9)
	fsw	fa3, 48(s9)
	fsw	fa5, 56(s9)
	addi	a7, a7, 16
	addi	s1, s1, 64
	addi	t3, t3, 1024
	addi	s9, s9, 64
	li	a1, 48
	bltu	a7, a1, .LBB0_172
# %bb.173:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	t0, 516(sp)                     # 4-byte Folded Reload
	addi	t0, t0, 32
	lw	t5, 464(sp)                     # 4-byte Folded Reload
	addi	t5, t5, 32
	lui	a1, 1
	lw	t4, 424(sp)                     # 4-byte Folded Reload
	add	t4, t4, a1
	lw	a2, 512(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 32
	sw	a2, 512(sp)                     # 4-byte Folded Spill
	lw	t3, 460(sp)                     # 4-byte Folded Reload
	add	t3, t3, a1
	lw	a7, 420(sp)                     # 4-byte Folded Reload
	add	a7, a7, a1
	lw	a2, 508(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 32
	sw	a2, 508(sp)                     # 4-byte Folded Spill
	lw	a5, 416(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a2, 504(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 32
	sw	a2, 504(sp)                     # 4-byte Folded Spill
	lw	a3, 356(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a3)
	lw	a2, 428(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a2, 440(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a2)
	lw	s4, 456(sp)                     # 4-byte Folded Reload
	add	s4, s4, a1
	lw	s5, 452(sp)                     # 4-byte Folded Reload
	add	s5, s5, a1
	lw	s6, 448(sp)                     # 4-byte Folded Reload
	add	s6, s6, a1
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a4, 224(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a2, 432(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	ra, 412(sp)                     # 4-byte Folded Reload
	add	ra, ra, a1
	lw	a2, 488(sp)                     # 4-byte Folded Reload
	add	a2, a2, a1
	sw	a2, 488(sp)                     # 4-byte Folded Spill
	lw	a2, 492(sp)                     # 4-byte Folded Reload
	add	a2, a2, a1
	sw	a2, 492(sp)                     # 4-byte Folded Spill
	lw	a2, 444(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fa5, 0(a4)
	lw	a2, 480(sp)                     # 4-byte Folded Reload
	add	a2, a2, a1
	sw	a2, 480(sp)                     # 4-byte Folded Spill
	lw	a2, 476(sp)                     # 4-byte Folded Reload
	add	a2, a2, a1
	sw	a2, 476(sp)                     # 4-byte Folded Spill
	lw	a2, 472(sp)                     # 4-byte Folded Reload
	add	a2, a2, a1
	sw	a2, 472(sp)                     # 4-byte Folded Spill
	fsw	fa5, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a2, 468(sp)                     # 4-byte Folded Reload
	add	a2, a2, a1
	sw	a2, 468(sp)                     # 4-byte Folded Spill
	lw	a2, 484(sp)                     # 4-byte Folded Reload
	add	a2, a2, a1
	sw	a2, 484(sp)                     # 4-byte Folded Spill
	lw	a1, 352(sp)                     # 4-byte Folded Reload
	slt	a1, t0, a1
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	vx_pred	a1, a2
	lw	s9, 496(sp)                     # 4-byte Folded Reload
	lw	s8, 152(sp)                     # 4-byte Folded Reload
	lw	s7, 136(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_184
	j	.LBB0_4
.LBB0_174:                              # %.preheader27.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a1, tmask
	lw	a2, 464(sp)                     # 4-byte Folded Reload
	lw	a3, 484(sp)                     # 4-byte Folded Reload
	lw	a4, 504(sp)                     # 4-byte Folded Reload
	lw	a5, 468(sp)                     # 4-byte Folded Reload
	lw	a6, 508(sp)                     # 4-byte Folded Reload
	lw	a7, 472(sp)                     # 4-byte Folded Reload
	lw	t0, 512(sp)                     # 4-byte Folded Reload
	lw	t3, 476(sp)                     # 4-byte Folded Reload
	lw	t4, 60(sp)                      # 4-byte Folded Reload
	lw	s1, 88(sp)                      # 4-byte Folded Reload
	lw	s3, 72(sp)                      # 4-byte Folded Reload
	lw	s4, 200(sp)                     # 4-byte Folded Reload
	lw	s5, 196(sp)                     # 4-byte Folded Reload
	lw	s6, 56(sp)                      # 4-byte Folded Reload
	lw	s7, 52(sp)                      # 4-byte Folded Reload
	lw	s8, 48(sp)                      # 4-byte Folded Reload
	lw	s9, 44(sp)                      # 4-byte Folded Reload
	lw	ra, 40(sp)                      # 4-byte Folded Reload
	j	.LBB0_176
.LBB0_175:                              # %join_stub629
                                        #   in Loop: Header=BB0_176 Depth=2
	vx_join	t6
	add	t6, t4, ra
	addi	t4, t4, 2
	addi	t3, t3, 128
	addi	t0, t0, 1
	addi	a7, a7, 128
	addi	a6, a6, 1
	addi	a5, a5, 128
	addi	a4, a4, 1
	addi	a3, a3, 128
	addi	a2, a2, 1
	sh	t5, 0(t6)
	lw	t5, 532(sp)                     # 4-byte Folded Reload
	xor	t5, t4, t5
	seqz	t5, t5
	vx_pred_n	t5, a1
	bnez	t5, .LBB0_161
.LBB0_176:                              # %.preheader27
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t5, 0
	slti	t6, s6, 64
	slti	s0, a2, 1024
	and	s0, t6, s0
	vx_split_n	t6, s0
	beqz	s0, .LBB0_178
# %bb.177:                              #   in Loop: Header=BB0_176 Depth=2
	add	t5, a3, a0
	lh	t5, 0(t5)
.LBB0_178:                              # %join_stub632
                                        #   in Loop: Header=BB0_176 Depth=2
	vx_join	t6
	li	t6, 0
	add	s0, t4, s3
	sh	t5, 0(s0)
	slti	t5, a4, 1024
	and	s0, s7, t5
	vx_split_n	t5, s0
	beqz	s0, .LBB0_180
# %bb.179:                              #   in Loop: Header=BB0_176 Depth=2
	add	t6, a5, a0
	lh	t6, 0(t6)
.LBB0_180:                              # %join_stub631
                                        #   in Loop: Header=BB0_176 Depth=2
	vx_join	t5
	li	s0, 0
	lw	t5, 536(sp)                     # 4-byte Folded Reload
	add	t5, t4, t5
	sh	t6, 0(t5)
	slti	t5, a6, 1024
	and	t6, s8, t5
	vx_split_n	t5, t6
	beqz	t6, .LBB0_182
# %bb.181:                              #   in Loop: Header=BB0_176 Depth=2
	add	t6, a7, a0
	lh	s0, 0(t6)
.LBB0_182:                              # %join_stub630
                                        #   in Loop: Header=BB0_176 Depth=2
	vx_join	t5
	li	t5, 0
	add	t6, t4, s1
	sh	s0, 0(t6)
	slti	t6, t0, 1024
	and	s0, s9, t6
	vx_split_n	t6, s0
	beqz	s0, .LBB0_175
# %bb.183:                              #   in Loop: Header=BB0_176 Depth=2
	add	t5, t3, a0
	lh	t5, 0(t5)
	j	.LBB0_175
.LBB0_184:                              # %.loopexit33.loopexit
	lw	s2, 364(sp)                     # 4-byte Folded Reload
	lw	t0, 24(sp)                      # 4-byte Folded Reload
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	lw	a7, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_186
.LBB0_185:
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	slli	a7, a0, 6
.LBB0_186:                              # %.loopexit33
	slli	a0, a3, 15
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
	or	a5, a4, s9
	or	a3, a2, a7
	slti	a2, a5, 128
	slti	a6, a3, 64
	and	a6, a2, a6
	vx_split_n	a2, a6
	beqz	a6, .LBB0_187
# %bb.189:                              #   in Loop: Header=BB0_188 Depth=1
	slli	a4, a4, 2
	slli	a5, a5, 8
	add	a4, t3, a4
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
