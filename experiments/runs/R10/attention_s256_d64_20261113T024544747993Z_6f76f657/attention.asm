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
	lw	a3, 8(a0)
	lw	a2, 16(a0)
	lw	a1, 24(a0)
	sw	a5, 564(sp)
	sw	a3, 560(sp)
	sw	a2, 556(sp)
	sw	a1, 552(sp)
	#APP
	csrr	a6, 3286
	#NO_APP
	sw	a6, 548(sp)
	#APP
	csrr	t4, 3287
	#NO_APP
	sw	t4, 544(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	sw	a0, 540(sp)
	#APP
	csrr	s8, 3283
	#NO_APP
	#APP
	csrr	s2, 3295
	#NO_APP
	li	a0, 1023
	slli	t5, s8, 2
	sub	a4, a0, s8
	add	a0, s2, t5
	srli	a4, a4, 4
	add	a7, t5, s2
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
	add	t0, s2, t5
	lui	a0, 1
	lui	a4, 1046528
	add	a7, t0, a0
	addi	a0, a0, 64
	add	t3, s2, a0
	add	a0, t3, t5
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	sw	a7, 444(sp)                     # 4-byte Folded Spill
	sw	a4, 0(a7)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	sw	a0, 348(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	slli	s10, a6, 4
	addi	a7, s10, 16
	bgtz	a7, .LBB0_3
	j	.LBB0_185
.LBB0_3:
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	sw	t0, 24(sp)                      # 4-byte Folded Spill
	sw	zero, 492(sp)                   # 4-byte Folded Spill
	sw	zero, 512(sp)                   # 4-byte Folded Spill
	slti	t0, a7, 256
	li	t3, 256
	lui	a4, 3
	slli	a0, s8, 7
	sw	a0, 536(sp)                     # 4-byte Folded Spill
	czero.nez	t3, t3, t0
	czero.eqz	t0, a7, t0
	add	a7, s2, a0
	addi	a0, a4, -1788
	sw	a6, 524(sp)                     # 4-byte Folded Spill
	mv	a6, t5
	addi	t5, a4, -1784
	addi	t6, a4, -1780
	addi	s0, a4, -1776
	addi	s1, a4, -1772
	sw	a5, 528(sp)                     # 4-byte Folded Spill
	mv	a5, s2
	sw	s2, 368(sp)                     # 4-byte Folded Spill
	addi	s2, a4, -1768
	addi	s3, a4, -1764
	addi	s4, a4, -1760
	addi	s5, a4, -1756
	addi	s6, a4, -1752
	addi	s7, a4, -1748
	mv	a1, t4
	mv	t4, s8
	addi	s8, a4, -1744
	addi	s9, a4, -1740
	sw	s10, 380(sp)                    # 4-byte Folded Spill
	addi	s10, a4, -1736
	addi	s11, a4, -1732
	addi	ra, a4, -1728
	or	t0, t0, t3
	sw	t0, 344(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1724
	add	a0, a7, a0
	sw	a0, 340(sp)                     # 4-byte Folded Spill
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
	add	t0, a7, t0
	sw	t0, 276(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1720
	add	t0, a7, t0
	sw	t0, 272(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1716
	add	t0, a7, t0
	sw	t0, 268(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1712
	add	t0, a7, t0
	sw	t0, 264(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1708
	add	t0, a7, t0
	sw	t0, 260(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1704
	add	t0, a7, t0
	sw	t0, 256(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1700
	add	t0, a7, t0
	sw	t0, 252(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1696
	add	t0, a7, t0
	sw	t0, 248(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1692
	add	t0, a7, t0
	sw	t0, 244(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1688
	add	t0, a7, t0
	sw	t0, 240(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1684
	add	t0, a7, t0
	sw	t0, 236(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1680
	add	t0, a7, t0
	sw	t0, 232(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1676
	add	t0, a7, t0
	sw	t0, 228(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1672
	add	t0, a7, t0
	sw	t0, 224(sp)                     # 4-byte Folded Spill
	addi	t0, a4, -1668
	add	a7, a7, t0
	sw	a7, 220(sp)                     # 4-byte Folded Spill
	mv	s8, a6
	add	a7, a5, a6
	addi	t0, a4, 256
	add	t0, a7, t0
	sw	t0, 440(sp)                     # 4-byte Folded Spill
	addi	t0, a4, 1344
	add	a7, a7, t0
	sw	a7, 216(sp)                     # 4-byte Folded Spill
	srli	t5, a1, 24
	lw	a6, 524(sp)                     # 4-byte Folded Reload
	srli	a7, a6, 28
	sw	t5, 212(sp)                     # 4-byte Folded Spill
	add	t5, t5, a7
	slli	a5, a1, 8
	sw	a5, 356(sp)                     # 4-byte Folded Spill
	lw	a0, 380(sp)                     # 4-byte Folded Reload
	add	a0, a5, a0
	sltu	t0, a0, a5
	mv	a5, a0
	sw	a0, 520(sp)                     # 4-byte Folded Spill
	add	t5, t5, t0
	srli	t6, t4, 5
	slli	t0, t6, 1
	lw	a0, 536(sp)                     # 4-byte Folded Reload
	add	t0, a0, t0
	lui	t3, 1
	addi	s6, t3, 128
	addi	t3, s6, 64
	add	t0, t0, t3
	sw	t0, 100(sp)                     # 4-byte Folded Spill
	lui	s7, 2
	addi	s1, t4, 16
	srli	s0, s1, 5
	addi	s2, s7, -1920
	slli	t0, s0, 1
	add	t3, a0, s2
	add	t0, t3, t0
	sw	t0, 96(sp)                      # 4-byte Folded Spill
	addi	s3, t4, 48
	srli	s10, s3, 6
	slli	t0, s10, 1
	sw	s10, 516(sp)                    # 4-byte Folded Spill
	add	t0, t0, s2
	sw	t0, 532(sp)                     # 4-byte Folded Spill
	addi	s4, t4, 32
	srli	t3, s4, 6
	slli	s5, t3, 1
	add	s2, s5, s2
	sw	s2, 92(sp)                      # 4-byte Folded Spill
	sltiu	s2, a5, 2033
	czero.nez	t5, s2, t5
	slli	a6, a6, 11
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	slli	a1, a1, 15
	add	s2, a1, a6
	slli	a6, t4, 28
	srli	s5, a6, 30
	sw	s5, 524(sp)                     # 4-byte Folded Spill
	slli	s5, s5, 9
	or	s5, s2, s5
	lw	a5, 528(sp)                     # 4-byte Folded Reload
	add	s2, s2, a5
	andi	s2, s2, 3
	seqz	s2, s2
	and	a0, t5, s2
	sw	a0, 208(sp)                     # 4-byte Folded Spill
	add	s5, a5, s5
	sw	s5, 352(sp)                     # 4-byte Folded Spill
	andi	s2, a5, 3
	srli	a7, s1, 6
	slli	t6, t6, 7
	srli	s9, s3, 5
	srli	a0, s4, 5
	lw	a5, 112(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 7
	add	a5, a1, a5
	mv	s1, s8
	add	s3, t6, s8
	slli	s0, s0, 7
	srli	s8, t4, 6
	slli	t5, s8, 7
	add	t6, a1, t5
	add	s4, a5, t5
	add	t6, a3, t6
	sw	t6, 460(sp)                     # 4-byte Folded Spill
	slli	t5, s10, 7
	add	t6, a1, t5
	add	s5, a5, t5
	slli	t5, t3, 7
	add	s11, a1, t5
	add	ra, a5, t5
	slli	t5, a7, 7
	add	a5, a5, t5
	add	t5, a1, t5
	sw	s1, 416(sp)                     # 4-byte Folded Spill
	add	t0, a1, s1
	slli	s10, a0, 7
	add	t0, t0, s10
	add	a6, s0, s1
	add	t6, t6, a3
	sw	t6, 496(sp)                     # 4-byte Folded Spill
	add	s11, s11, a3
	sw	s11, 480(sp)                    # 4-byte Folded Spill
	add	t5, t5, a3
	sw	t5, 476(sp)                     # 4-byte Folded Spill
	add	t5, s3, a1
	add	t5, a3, t5
	sw	t5, 456(sp)                     # 4-byte Folded Spill
	slli	t5, s9, 7
	add	s0, a1, t5
	add	s0, a3, s0
	sw	s0, 452(sp)                     # 4-byte Folded Spill
	add	t0, a3, t0
	sw	t0, 448(sp)                     # 4-byte Folded Spill
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	add	s0, a6, a1
	add	s0, s0, a3
	sw	s0, 464(sp)                     # 4-byte Folded Spill
	andi	a3, a3, 3
	sw	a3, 108(sp)                     # 4-byte Folded Spill
	add	s3, a2, s3
	sw	s3, 488(sp)                     # 4-byte Folded Spill
	add	t5, a2, t5
	sw	t5, 84(sp)                      # 4-byte Folded Spill
	add	s10, a2, s10
	sw	s10, 80(sp)                     # 4-byte Folded Spill
	add	s4, a2, s4
	sw	s4, 484(sp)                     # 4-byte Folded Spill
	add	a6, a6, a2
	sw	a6, 472(sp)                     # 4-byte Folded Spill
	add	s5, s5, a2
	sw	s5, 468(sp)                     # 4-byte Folded Spill
	add	ra, ra, a2
	sw	ra, 424(sp)                     # 4-byte Folded Spill
	add	a5, a5, a2
	sw	a5, 420(sp)                     # 4-byte Folded Spill
	andi	a1, a2, 3
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	fmv.w.x	fa6, zero
	slli	s9, s9, 1
	slli	a0, a0, 1
	slli	a1, s8, 1
	add	a1, a1, s6
	sw	a1, 76(sp)                      # 4-byte Folded Spill
	add	s9, s9, s6
	sw	s9, 72(sp)                      # 4-byte Folded Spill
	add	a0, a0, s6
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	slli	a0, a7, 1
	add	s11, a0, s6
	lw	s1, 368(sp)                     # 4-byte Folded Reload
	add	s3, s1, s6
	addi	a6, s7, 128
	mv	t6, t4
	slli	a5, t4, 5
	andi	a3, a5, 384
	addi	a5, a4, -1920
	addi	t0, a4, -1856
	addi	t5, a4, -1792
	addi	s7, a4, 320
	addi	s9, a4, 336
	addi	s10, a4, 352
	addi	ra, a4, 368
	lw	s4, 356(sp)                     # 4-byte Folded Reload
	add	s5, s8, s4
	li	a4, 2047
	sub	a4, a4, t4
	srli	s6, a4, 6
	slli	s8, t4, 6
	slli	a4, s6, 1
	add	a4, s8, a4
	sw	a4, 412(sp)                     # 4-byte Folded Spill
	andi	a0, s8, 768
	sw	a0, 200(sp)                     # 4-byte Folded Spill
	add	s8, s1, s8
	sw	s8, 64(sp)                      # 4-byte Folded Spill
	li	s8, 1023
	sub	a1, s8, t4
	li	s8, 511
	sub	a4, s8, t4
	li	s8, 1
	slli	s8, s8, 11
	lui	s0, 32769
	addi	s0, s0, -1
	sw	s0, 196(sp)                     # 4-byte Folded Spill
	lui	s0, 208896
	addi	s0, s0, 1
	sw	s0, 192(sp)                     # 4-byte Folded Spill
	lui	s0, 8
	addi	s0, s0, -512
	sw	s0, 376(sp)                     # 4-byte Folded Spill
	li	s0, 31
	slli	s0, s0, 10
	sw	s0, 372(sp)                     # 4-byte Folded Spill
	add	a6, s1, a6
	add	a5, s1, a5
	add	s0, s1, t0
	lw	t0, 460(sp)                     # 4-byte Folded Reload
	add	t5, s1, t5
	andi	a0, t4, 12
	sw	a0, 180(sp)                     # 4-byte Folded Spill
	lw	a2, 520(sp)                     # 4-byte Folded Reload
	or	a0, a2, a0
	sw	a0, 176(sp)                     # 4-byte Folded Spill
	lw	a0, 516(sp)                     # 4-byte Folded Reload
	add	a0, a0, s4
	sw	a0, 508(sp)                     # 4-byte Folded Spill
	add	t3, t3, s4
	sw	t3, 504(sp)                     # 4-byte Folded Spill
	lw	t3, 448(sp)                     # 4-byte Folded Reload
	add	a7, a7, s4
	sw	a7, 500(sp)                     # 4-byte Folded Spill
	sw	a3, 204(sp)                     # 4-byte Folded Spill
	slli	a3, a3, 1
	add	a3, s1, a3
	add	s9, a3, s9
	sw	s9, 172(sp)                     # 4-byte Folded Spill
	lw	s9, 512(sp)                     # 4-byte Folded Reload
	add	s10, a3, s10
	sw	s10, 168(sp)                    # 4-byte Folded Spill
	lw	s10, 380(sp)                    # 4-byte Folded Reload
	add	ra, a3, ra
	sw	ra, 164(sp)                     # 4-byte Folded Spill
	add	a3, a3, s7
	sw	a3, 160(sp)                     # 4-byte Folded Spill
	slli	t4, t4, 1
	add	s7, t4, s7
	lw	a7, 524(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 10
	srli	a1, a1, 6
	slli	a0, a4, 1
	lw	a2, 536(sp)                     # 4-byte Folded Reload
	add	a3, a6, a2
	sw	a3, 156(sp)                     # 4-byte Folded Spill
	add	a3, t5, a2
	sw	a3, 152(sp)                     # 4-byte Folded Spill
	lw	a2, 416(sp)                     # 4-byte Folded Reload
	add	a3, s3, a2
	addi	a3, a3, 192
	sw	a3, 60(sp)                      # 4-byte Folded Spill
	add	t5, t5, a2
	sw	t5, 436(sp)                     # 4-byte Folded Spill
	mv	t5, s5
	sw	a5, 516(sp)                     # 4-byte Folded Spill
	add	a5, a5, a2
	sw	a5, 432(sp)                     # 4-byte Folded Spill
	sw	s0, 184(sp)                     # 4-byte Folded Spill
	add	s0, s0, a2
	sw	s0, 428(sp)                     # 4-byte Folded Spill
	sw	a6, 188(sp)                     # 4-byte Folded Spill
	add	a2, a6, a2
	sw	a2, 148(sp)                     # 4-byte Folded Spill
	andi	a0, a0, -32
	add	a0, s7, a0
	add	s7, s1, s7
	sw	s7, 144(sp)                     # 4-byte Folded Spill
	add	a7, a7, s1
	add	s6, s5, s6
	slli	a2, a1, 8
	slli	a1, a1, 7
	lw	a3, 112(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 6
	sw	a3, 8(sp)                       # 4-byte Folded Spill
	or	a4, t6, a3
	ori	a3, a4, 16
	slti	a3, a3, 64
	sw	a3, 52(sp)                      # 4-byte Folded Spill
	ori	a3, a4, 32
	slti	a3, a3, 64
	sw	a3, 48(sp)                      # 4-byte Folded Spill
	sw	a4, 56(sp)                      # 4-byte Folded Spill
	ori	a3, a4, 48
	slti	a3, a3, 64
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	lw	a3, 532(sp)                     # 4-byte Folded Reload
	addi	a3, a3, 1024
	sw	a3, 528(sp)                     # 4-byte Folded Spill
	addi	a3, s11, 1024
	sw	a3, 524(sp)                     # 4-byte Folded Spill
	addi	a3, a7, 512
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	addi	s6, s6, 1
	sw	s6, 40(sp)                      # 4-byte Folded Spill
	lw	s6, 452(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 256
	sw	a2, 36(sp)                      # 4-byte Folded Spill
	add	a1, a1, t4
	lw	a2, 496(sp)                     # 4-byte Folded Reload
	addi	s0, a2, 96
	lw	a2, 480(sp)                     # 4-byte Folded Reload
	addi	a6, a2, 64
	lui	s11, 1046528
	lw	a2, 476(sp)                     # 4-byte Folded Reload
	addi	a5, a2, 32
	lw	a2, 472(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 64
	sw	a2, 480(sp)                     # 4-byte Folded Spill
	lw	a2, 468(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 96
	sw	a2, 476(sp)                     # 4-byte Folded Spill
	lw	a2, 424(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 64
	sw	a2, 472(sp)                     # 4-byte Folded Spill
	lw	s4, 456(sp)                     # 4-byte Folded Reload
	lw	a2, 420(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 32
	sw	a2, 468(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 224
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	lw	a4, 412(sp)                     # 4-byte Folded Reload
	add	a4, a4, s1
	add	a0, a0, s1
	lw	a1, 464(sp)                     # 4-byte Folded Reload
	addi	s1, a1, 64
	addi	a4, a4, 2
	sw	a4, 520(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 32
	sw	a0, 136(sp)                     # 4-byte Folded Spill
	sw	t6, 360(sp)                     # 4-byte Folded Spill
	or	a0, t6, s10
	sw	a0, 132(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 128(sp)                     # 4-byte Folded Spill
	lui	ra, 2048
	li	a7, 56
	addi	a0, t4, 96
	sw	a0, 124(sp)                     # 4-byte Folded Spill
	sw	t4, 536(sp)                     # 4-byte Folded Spill
	addi	a0, t4, 64
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	sw	s3, 364(sp)                     # 4-byte Folded Spill
	addi	a0, s3, 48
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	lw	a0, 352(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 264
	sw	a0, 116(sp)                     # 4-byte Folded Spill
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
	lw	a1, 356(sp)                     # 4-byte Folded Reload
	add	a0, a1, s9
	sltu	a1, a0, a1
	lw	a2, 212(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	sltiu	a0, a0, 2017
	seqz	a1, a1
	and	a0, a1, a0
	sw	a0, 384(sp)                     # 4-byte Folded Spill
	sw	t0, 460(sp)                     # 4-byte Folded Spill
	sw	t3, 448(sp)                     # 4-byte Folded Spill
	sw	t5, 464(sp)                     # 4-byte Folded Spill
	sw	s0, 424(sp)                     # 4-byte Folded Spill
	sw	a6, 420(sp)                     # 4-byte Folded Spill
	sw	a5, 416(sp)                     # 4-byte Folded Spill
	sw	s1, 412(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_109
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_109
# %bb.6:                                # %.preheader563
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a1, tmask
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	lw	s5, 208(sp)                     # 4-byte Folded Reload
	lw	t0, 60(sp)                      # 4-byte Folded Reload
	lw	t4, 36(sp)                      # 4-byte Folded Reload
.LBB0_7:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	a3, s4, a0
	lw	a3, 0(a3)
	add	a4, t0, a0
	add	a5, s1, a0
	sw	a3, -192(a4)
	lw	a3, 0(a5)
	slli	a5, a2, 1
	add	a6, t3, a0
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
	sw	s6, 452(sp)                     # 4-byte Folded Spill
	sw	s4, 456(sp)                     # 4-byte Folded Spill
	li	t5, 0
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
	lw	a0, 364(sp)                     # 4-byte Folded Reload
	sw	a4, 400(sp)                     # 4-byte Folded Spill
	sub	t0, a0, a4
	lw	t6, 176(sp)                     # 4-byte Folded Reload
	add	t6, t6, a3
	andi	a1, a1, 2
	sw	a1, 388(sp)                     # 4-byte Folded Spill
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	add	a0, a3, a0
	sw	a0, 392(sp)                     # 4-byte Folded Spill
	sw	a3, 404(sp)                     # 4-byte Folded Spill
	slli	a0, a3, 7
	sw	a2, 408(sp)                     # 4-byte Folded Spill
	slli	a1, a2, 2
	lw	a2, 188(sp)                     # 4-byte Folded Reload
	add	a2, a2, a0
	addi	s4, t6, 2
	or	t3, a0, a1
	sw	a1, 396(sp)                     # 4-byte Folded Spill
	add	a2, a2, a1
	lw	s6, 352(sp)                     # 4-byte Folded Reload
	add	s6, s6, t3
	lw	a0, 116(sp)                     # 4-byte Folded Reload
	add	t3, a0, t3
	li	s3, 1
	lw	s7, 204(sp)                     # 4-byte Folded Reload
	j	.LBB0_10
.LBB0_9:                                # %.loopexit
                                        #   in Loop: Header=BB0_10 Depth=2
	or	a0, t5, s7
	andi	a1, s3, 1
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
	li	t5, 16
	li	s3, 0
	beqz	a1, .LBB0_43
.LBB0_10:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_16 Depth 3
                                        #       Child Loop BB0_12 Depth 3
	slli	a3, t5, 7
	beqz	s5, .LBB0_13
# %bb.11:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_10 Depth=2
	add	a0, t0, a3
	li	a3, -8
	mv	a4, t3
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
	or	a1, a0, ra
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	a3, a3, 8
	addi	a0, a0, 16
	addi	a4, a4, 16
	bltu	a3, a7, .LBB0_12
	j	.LBB0_9
.LBB0_13:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_10 Depth=2
	li	a0, 0
	add	a3, t0, a3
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
	vx_join	s1
	or	a1, s0, t4
	fmv.w.x	fs11, a1
.LBB0_15:                               # %join_stub611
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	a6
	add	a1, a3, a0
	or	a1, a1, ra
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	a4, a4, 8
	addi	a0, a0, 16
	bgeu	a4, a7, .LBB0_9
.LBB0_16:                               # %.preheader25
                                        #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	li	a6, 0
	slt	a5, t6, s8
	vx_split_n	t4, a5
	add	a1, s6, a0
	beqz	a5, .LBB0_19
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=3
	beqz	s2, .LBB0_22
# %bb.18:                               #   in Loop: Header=BB0_16 Depth=3
	lhu	a6, 0(a1)
.LBB0_19:                               #   in Loop: Header=BB0_16 Depth=3
	li	s0, 0
	vx_split_n	s1, a5
	beqz	a5, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_16 Depth=3
	lh	s0, 2(a1)
	slli	s0, s0, 16
.LBB0_21:                               # %join_stub607
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	s1
	or	a6, s0, a6
	fmv.w.x	fs8, a6
	j	.LBB0_23
.LBB0_22:                               #   in Loop: Header=BB0_16 Depth=3
	flw	fs8, 0(a1)
.LBB0_23:                               # %join_stub614
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	t4
	li	t4, 0
	vx_split_n	a6, a5
	beqz	a5, .LBB0_26
# %bb.24:                               #   in Loop: Header=BB0_16 Depth=3
	beqz	s2, .LBB0_29
# %bb.25:                               #   in Loop: Header=BB0_16 Depth=3
	lhu	t4, 8(a1)
.LBB0_26:                               #   in Loop: Header=BB0_16 Depth=3
	li	s0, 0
	vx_split_n	s1, a5
	beqz	a5, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_16 Depth=3
	lh	s0, 10(a1)
	slli	s0, s0, 16
.LBB0_28:                               # %join_stub608
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	s1
	or	a5, s0, t4
	fmv.w.x	fs9, a5
	j	.LBB0_30
.LBB0_29:                               #   in Loop: Header=BB0_16 Depth=3
	flw	fs9, 8(a1)
.LBB0_30:                               # %join_stub613
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	a6
	li	t4, 0
	slt	a5, s4, s8
	vx_split_n	a6, a5
	beqz	a5, .LBB0_33
# %bb.31:                               #   in Loop: Header=BB0_16 Depth=3
	beqz	s2, .LBB0_36
# %bb.32:                               #   in Loop: Header=BB0_16 Depth=3
	lhu	t4, 256(a1)
.LBB0_33:                               #   in Loop: Header=BB0_16 Depth=3
	li	s0, 0
	vx_split_n	s1, a5
	beqz	a5, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_16 Depth=3
	lh	s0, 258(a1)
	slli	s0, s0, 16
.LBB0_35:                               # %join_stub609
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	s1
	or	t4, s0, t4
	fmv.w.x	fs10, t4
	j	.LBB0_37
.LBB0_36:                               #   in Loop: Header=BB0_16 Depth=3
	flw	fs10, 256(a1)
.LBB0_37:                               # %join_stub612
                                        #   in Loop: Header=BB0_16 Depth=3
	vx_join	a6
	li	t4, 0
	vx_split_n	a6, a5
	beqz	a5, .LBB0_40
# %bb.38:                               #   in Loop: Header=BB0_16 Depth=3
	beqz	s2, .LBB0_42
# %bb.39:                               #   in Loop: Header=BB0_16 Depth=3
	lhu	t4, 264(a1)
.LBB0_40:                               #   in Loop: Header=BB0_16 Depth=3
	li	s0, 0
	vx_split_n	s1, a5
	beqz	a5, .LBB0_14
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
	lw	s7, 516(sp)                     # 4-byte Folded Reload
	lui	s1, 260096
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
	lw	t3, 432(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(t3)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a1, 444(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	flw	fa2, 0(t3)
.Lpcrel_hi5:
	auipc	a5, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	a6, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t0, %pcrel_hi(.LCPI0_7)
	fmax.s	fa3, fa3, fa2
	fsw	fa3, 0(t3)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fa3, 0(a1)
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
	fmv.w.x	fa3, s1
	beqz	s0, .LBB0_119
# %bb.108:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 782336
	fmv.w.x	fa1, a1
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a4)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a5)
	fmadd.s	fa1, fa2, fa0, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(a6)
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
	lui	a1, 258048
	fmv.w.x	fa0, a1
	slli	s0, s0, 23
	add	s0, s0, s1
	fmadd.s	fa1, fa2, fa1, fa0
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	fmv.w.x	fa1, s0
	fmul.s	fa2, fa2, fa1
	j	.LBB0_134
.LBB0_109:                              # %.preheader31.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	add	a0, a0, s9
	csrr	a1, tmask
	lw	a2, 500(sp)                     # 4-byte Folded Reload
	mv	a3, a5
	lw	s7, 364(sp)                     # 4-byte Folded Reload
	lw	a5, 504(sp)                     # 4-byte Folded Reload
	lw	t3, 508(sp)                     # 4-byte Folded Reload
	mv	t4, s0
	lw	s5, 208(sp)                     # 4-byte Folded Reload
	j	.LBB0_111
.LBB0_110:                              # %join_stub
                                        #   in Loop: Header=BB0_111 Depth=2
	vx_join	s0
	sh	s1, 96(a4)
	addi	t5, t5, 1
	addi	t4, t4, 128
	addi	t3, t3, 1
	addi	t0, t0, 128
	addi	a6, a6, 128
	addi	a5, a5, 1
	addi	s7, s7, 128
	addi	a3, a3, 128
	addi	a2, a2, 1
	xor	t6, t5, a0
	seqz	t6, t6
	vx_pred_n	t6, a1
	bnez	t6, .LBB0_8
.LBB0_111:                              # %.preheader31
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s0, 0
	slt	s1, t5, s8
	vx_split_n	t6, s1
	beqz	s1, .LBB0_113
# %bb.112:                              #   in Loop: Header=BB0_111 Depth=2
	lw	s0, 536(sp)                     # 4-byte Folded Reload
	add	s0, t0, s0
	lh	s0, 0(s0)
.LBB0_113:                              # %join_stub606
                                        #   in Loop: Header=BB0_111 Depth=2
	vx_join	t6
	li	s1, 0
	lw	t6, 536(sp)                     # 4-byte Folded Reload
	add	a4, s7, t6
	slt	s3, a2, s8
	sh	s0, 0(a4)
	vx_split_n	s0, s3
	beqz	s3, .LBB0_115
# %bb.114:                              #   in Loop: Header=BB0_111 Depth=2
	add	s1, a3, t6
	lh	s1, 0(s1)
.LBB0_115:                              # %join_stub605
                                        #   in Loop: Header=BB0_111 Depth=2
	vx_join	s0
	li	s0, 0
	sh	s1, 32(a4)
	slt	s3, a5, s8
	vx_split_n	s1, s3
	beqz	s3, .LBB0_117
# %bb.116:                              #   in Loop: Header=BB0_111 Depth=2
	lw	s0, 536(sp)                     # 4-byte Folded Reload
	add	s0, a6, s0
	lh	s0, 0(s0)
.LBB0_117:                              # %join_stub604
                                        #   in Loop: Header=BB0_111 Depth=2
	vx_join	s1
	li	s1, 0
	sh	s0, 64(a4)
	slt	s3, t3, s8
	vx_split_n	s0, s3
	beqz	s3, .LBB0_110
# %bb.118:                              #   in Loop: Header=BB0_111 Depth=2
	lw	s1, 536(sp)                     # 4-byte Folded Reload
	add	s1, t4, s1
	lh	s1, 0(s1)
	j	.LBB0_110
.LBB0_119:                              #   in Loop: Header=BB0_4 Depth=1
	feq.s	s0, fa2, fa2
	xori	s1, s0, 1
	vx_split	s0, s1
	bnez	s1, .LBB0_133
# %bb.120:                              #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 532(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi0)(a0)
	lui	a0, 522240
	fmv.w.x	fa0, a0
	flt.s	s3, ft0, fa2
	vx_split	s1, s3
	bnez	s3, .LBB0_132
# %bb.121:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a0, 260096
	lw	a1, 496(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	s4, fa2, fa0
	vx_split	s3, s4
	bnez	s4, .LBB0_131
# %bb.122:                              #   in Loop: Header=BB0_4 Depth=1
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a2)
	lui	a1, 258048
	fmv.w.x	fa1, a1
	fmul.s	fa0, fa2, fa0
	fmv.w.x	ft0, zero
	fle.s	s4, ft0, fa0
	xor	s4, s4, zero
	snez	s5, s4
	vx_split	s4, s5
	fmv.s	ft0, fa1
	bnez	s5, .LBB0_124
# %bb.123:                              #   in Loop: Header=BB0_4 Depth=1
	lui	a1, 782336
	fmv.w.x	ft0, a1
.LBB0_124:                              #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa0, fa0, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a4)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(a6)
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
	lw	s7, 516(sp)                     # 4-byte Folded Reload
	j	.LBB0_129
.LBB0_128:                              #   in Loop: Header=BB0_4 Depth=1
	add	s6, s6, a0
	fmv.w.x	fa1, s6
	fmul.s	fa1, fa2, fa1
	lw	s7, 516(sp)                     # 4-byte Folded Reload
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
.LBB0_133:                              # %join_stub619
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s0
.LBB0_134:                              # %join_stub635
                                        #   in Loop: Header=BB0_4 Depth=1
	lui	a0, 260096
	vx_join	t6
	lw	a1, 428(sp)                     # 4-byte Folded Reload
	fsw	fa2, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	csrr	t6, tmask
	lw	s0, 148(sp)                     # 4-byte Folded Reload
	lw	s1, 436(sp)                     # 4-byte Folded Reload
	lw	s3, 360(sp)                     # 4-byte Folded Reload
	sw	s9, 512(sp)                     # 4-byte Folded Spill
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
	slli	a1, a1, 23
	add	a1, a1, a0
	fmadd.s	fa1, fa2, fa1, fa0
	fmadd.s	fa1, fa2, fa1, fa3
	fmadd.s	fa2, fa2, fa1, fa3
	fmv.w.x	fa1, a1
	fmul.s	fa2, fa2, fa1
.LBB0_136:                              # %join_stub633
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s4
	fsw	fa2, 0(s1)
	sltiu	a1, s3, 496
	addi	s3, s3, 16
	addi	s1, s1, 64
	addi	s0, s0, 64
	xori	a1, a1, 1
	vx_pred_n	a1, t6
	bnez	a1, .LBB0_155
.LBB0_137:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	s5, s3, 31
	srli	s4, s3, 5
	or	s5, s5, s9
	or	s6, s4, s10
	slt	s6, s6, s5
	vx_split	s5, s6
	fmv.w.x	fa2, s11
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
	lw	a1, 532(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	s7, fa0, fa2
	vx_split	s6, s7
	lui	a1, 522240
	fmv.w.x	fa0, a1
	bnez	s7, .LBB0_153
# %bb.142:                              #   in Loop: Header=BB0_137 Depth=2
	lw	a1, 496(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	s9, fa2, fa0
	vx_split	s7, s9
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
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t4)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t5)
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
	lw	s10, 380(sp)                    # 4-byte Folded Reload
.LBB0_152:                              # %join_stub622
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s7
	fmv.s	fa0, fa1
	lw	s9, 512(sp)                     # 4-byte Folded Reload
.LBB0_153:                              # %join_stub623
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s6
	fmv.s	fa2, fa0
	lw	s7, 516(sp)                     # 4-byte Folded Reload
.LBB0_154:                              # %join_stub624
                                        #   in Loop: Header=BB0_137 Depth=2
	vx_join	s5
	j	.LBB0_136
.LBB0_155:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 340(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 336(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 332(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 328(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 324(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 320(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 316(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 312(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 308(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 304(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 300(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 296(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 292(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 288(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 284(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 280(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 276(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 264(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 256(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 440(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 384(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_174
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
	lw	a4, 368(sp)                     # 4-byte Folded Reload
	lw	a5, 124(sp)                     # 4-byte Folded Reload
	lw	a6, 488(sp)                     # 4-byte Folded Reload
	lw	s3, 492(sp)                     # 4-byte Folded Reload
	lw	s4, 100(sp)                     # 4-byte Folded Reload
	lw	s5, 96(sp)                      # 4-byte Folded Reload
	lw	s6, 88(sp)                      # 4-byte Folded Reload
	lw	s7, 84(sp)                      # 4-byte Folded Reload
	lw	s9, 80(sp)                      # 4-byte Folded Reload
	lw	s10, 72(sp)                     # 4-byte Folded Reload
	lw	s11, 68(sp)                     # 4-byte Folded Reload
	lw	a1, 32(sp)                      # 4-byte Folded Reload
.LBB0_159:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slli	t0, a5, 26
	slli	t3, a3, 26
	add	t4, a6, s6
	lw	t4, 0(t4)
	add	t5, a4, s4
	add	t6, a2, s6
	add	s0, a4, s5
	srli	s1, t4, 16
	sh	t4, -64(t5)
	sh	s1, 0(t5)
	lw	t4, 0(t6)
	add	t5, s6, s3
	add	t6, a4, s11
	add	s1, s6, s3
	sh	t4, 0(s0)
	srli	t4, t4, 16
	sh	t4, 64(s0)
	add	t4, a4, s10
	addi	a6, a6, 256
	addi	a5, a5, 128
	addi	a4, a4, 4
	addi	a3, a3, 128
	addi	a2, a2, 256
	srli	t0, t0, 27
	srli	t3, t3, 27
	add	t5, t5, a0
	add	s1, s1, a0
	addi	a0, a0, 256
	slli	s0, t3, 7
	add	t6, t6, s0
	xor	s0, a5, a1
	slli	t3, t3, 2
	add	t3, s9, t3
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
	lw	t0, 532(sp)                     # 4-byte Folded Reload
	vx_pred_n	t5, t0
	beqz	t5, .LBB0_159
# %bb.160:                              # %.loopexit28.loopexit562
                                        #   in Loop: Header=BB0_4 Depth=1
	lw	s4, 196(sp)                     # 4-byte Folded Reload
	lw	s5, 192(sp)                     # 4-byte Folded Reload
.LBB0_161:                              # %.loopexit28
                                        #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	csrr	a0, tmask
	lw	a1, 436(sp)                     # 4-byte Folded Reload
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	lw	t5, 136(sp)                     # 4-byte Folded Reload
	lui	t6, 817152
	li	s0, 126
	li	s1, 125
	li	s3, -1
	j	.LBB0_164
.LBB0_162:                              #   in Loop: Header=BB0_164 Depth=2
	slli	a5, t0, 18
	srli	a5, a5, 31
	add	t0, t0, s4
	add	a5, t0, a5
	srli	a5, a5, 13
	or	a3, a5, a3
.LBB0_163:                              # %join_stub628
                                        #   in Loop: Header=BB0_164 Depth=2
	vx_join	a4
	sh	a3, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a3, a2, t5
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
	add	a4, t0, t6
	srli	a4, a4, 24
	sltiu	a5, a4, 15
	vx_split	a4, a5
	bnez	a5, .LBB0_162
# %bb.165:                              #   in Loop: Header=BB0_164 Depth=2
	sltu	a6, t0, s5
	vx_split	a5, a6
	bnez	a6, .LBB0_170
# %bb.166:                              #   in Loop: Header=BB0_164 Depth=2
	srli	t3, t0, 23
	sltiu	t4, t3, 113
	vx_split_n	a6, t4
	beqz	t4, .LBB0_168
# %bb.167:                              #   in Loop: Header=BB0_164 Depth=2
	sub	t4, s0, t3
	slli	t0, t0, 9
	sub	t3, s1, t3
	srli	t0, t0, 9
	sll	t3, s3, t3
	or	t0, t0, ra
	not	t3, t3
	add	t3, t0, t3
	srl	t0, t0, t4
	andi	t0, t0, 1
	add	t0, t3, t0
	srl	t0, t0, t4
	or	a3, t0, a3
	j	.LBB0_169
.LBB0_168:                              #   in Loop: Header=BB0_164 Depth=2
	lui	t3, 522240
	sltu	t3, t3, t0
	slli	t0, t0, 10
	srli	t0, t0, 23
	lw	t4, 376(sp)                     # 4-byte Folded Reload
	or	t0, t0, t4
	czero.eqz	t0, t0, t3
	lw	t4, 372(sp)                     # 4-byte Folded Reload
	czero.nez	t3, t4, t3
	or	a3, t3, a3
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
	lw	a0, 388(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 1
	lw	a3, 404(sp)                     # 4-byte Folded Reload
	slli	s3, a3, 6
	lw	t0, 392(sp)                     # 4-byte Folded Reload
	slli	t0, t0, 2
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	lw	a2, 400(sp)                     # 4-byte Folded Reload
	sub	a2, a1, a2
	slli	a1, a3, 8
	or	a3, s3, a0
	lw	t4, 160(sp)                     # 4-byte Folded Reload
	add	t3, t4, a0
	lw	a4, 184(sp)                     # 4-byte Folded Reload
	add	t0, a4, t0
	lw	s5, 172(sp)                     # 4-byte Folded Reload
	add	t5, s5, a0
	lw	s11, 168(sp)                    # 4-byte Folded Reload
	add	t6, s11, a0
	lw	s7, 164(sp)                     # 4-byte Folded Reload
	add	a0, s7, a0
	lw	a4, 200(sp)                     # 4-byte Folded Reload
	add	a4, a4, s3
	lw	a5, 396(sp)                     # 4-byte Folded Reload
	or	s4, a1, a5
	add	t3, t3, s3
	sw	t3, 532(sp)                     # 4-byte Folded Spill
	addi	s0, a3, 8
	addi	a1, a3, 128
	addi	s1, a3, 136
	add	t5, t5, s3
	add	t6, t6, s3
	add	s3, a0, s3
	lw	a0, 408(sp)                     # 4-byte Folded Reload
	add	a0, a4, a0
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	add	s4, a3, s4
	add	s6, t4, s0
	add	s9, t4, a1
	add	t4, t4, s1
	add	a6, s5, s0
	add	a5, s5, a1
	add	a4, s5, s1
	add	s5, s11, s0
	add	s10, s11, a1
	add	s11, s11, s1
	add	s0, s7, s0
	add	a3, s7, a1
	add	s1, s7, s1
	slli	a0, a0, 2
	lw	s7, 368(sp)                     # 4-byte Folded Reload
	add	s7, s7, a0
	li	a0, -16
	lui	t3, 1024
.LBB0_172:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a1, 532(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fa5, 0(t0)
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
	flw	fs4, 8(t0)
	flw	fs9, 0(s6)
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
	or	a1, a1, t3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fs8, 0(t5)
	flw	fs9, 0(a6)
	flw	fs10, 0(a5)
	flw	fs11, 0(a4)
	addi	a1, a2, -32
	or	a1, a1, t3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fs8, 0(t6)
	flw	fs9, 0(s5)
	flw	fs10, 0(s10)
	flw	fs11, 0(s11)
	addi	a1, a2, -16
	or	a1, a1, t3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fs8, 0(s3)
	flw	fs9, 0(s0)
	flw	fs10, 0(a3)
	flw	fs11, 0(s1)
	or	a1, a2, t3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	fsw	ft0, -512(s4)
	fsw	ft2, -504(s4)
	fsw	ft4, -496(s4)
	fsw	ft6, -488(s4)
	fsw	ft1, 0(s4)
	fsw	ft3, 8(s4)
	fsw	ft5, 16(s4)
	fsw	ft7, 24(s4)
	fsw	fs0, -480(s4)
	fsw	fa0, -472(s4)
	fsw	fa2, -464(s4)
	fsw	fa4, -456(s4)
	fsw	fs1, 32(s4)
	fsw	fa1, 40(s4)
	fsw	fa3, 48(s4)
	fsw	fa5, 56(s4)
	addi	a0, a0, 16
	addi	s7, s7, 64
	addi	a2, a2, 1024
	addi	s4, s4, 64
	li	a1, 48
	bltu	a0, a1, .LBB0_172
# %bb.173:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	s9, 512(sp)                     # 4-byte Folded Reload
	addi	s9, s9, 32
	lw	t5, 464(sp)                     # 4-byte Folded Reload
	addi	t5, t5, 32
	lui	a0, 1
	lw	s0, 424(sp)                     # 4-byte Folded Reload
	add	s0, s0, a0
	lw	a1, 508(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 32
	sw	a1, 508(sp)                     # 4-byte Folded Spill
	lw	t0, 460(sp)                     # 4-byte Folded Reload
	add	t0, t0, a0
	lw	a6, 420(sp)                     # 4-byte Folded Reload
	add	a6, a6, a0
	lw	a1, 504(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 32
	sw	a1, 504(sp)                     # 4-byte Folded Spill
	lw	a5, 416(sp)                     # 4-byte Folded Reload
	add	a5, a5, a0
	lw	a1, 500(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 32
	sw	a1, 500(sp)                     # 4-byte Folded Spill
	lw	a2, 348(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 428(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 440(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	s4, 456(sp)                     # 4-byte Folded Reload
	add	s4, s4, a0
	lw	s6, 452(sp)                     # 4-byte Folded Reload
	add	s6, s6, a0
	lw	t3, 448(sp)                     # 4-byte Folded Reload
	add	t3, t3, a0
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a3, 216(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a1, 432(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	s1, 412(sp)                     # 4-byte Folded Reload
	add	s1, s1, a0
	lw	a1, 488(sp)                     # 4-byte Folded Reload
	add	a1, a1, a0
	sw	a1, 488(sp)                     # 4-byte Folded Spill
	lw	a1, 492(sp)                     # 4-byte Folded Reload
	add	a1, a1, a0
	sw	a1, 492(sp)                     # 4-byte Folded Spill
	lw	a1, 444(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	flw	fa5, 0(a3)
	lw	a1, 480(sp)                     # 4-byte Folded Reload
	add	a1, a1, a0
	sw	a1, 480(sp)                     # 4-byte Folded Spill
	lw	a1, 476(sp)                     # 4-byte Folded Reload
	add	a1, a1, a0
	sw	a1, 476(sp)                     # 4-byte Folded Spill
	lw	a1, 472(sp)                     # 4-byte Folded Reload
	add	a1, a1, a0
	sw	a1, 472(sp)                     # 4-byte Folded Spill
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a1, 468(sp)                     # 4-byte Folded Reload
	add	a1, a1, a0
	sw	a1, 468(sp)                     # 4-byte Folded Spill
	lw	a1, 484(sp)                     # 4-byte Folded Reload
	add	a1, a1, a0
	sw	a1, 484(sp)                     # 4-byte Folded Spill
	lw	a0, 344(sp)                     # 4-byte Folded Reload
	slt	a0, s9, a0
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	lw	s10, 380(sp)                    # 4-byte Folded Reload
	lui	s11, 1046528
	beqz	a0, .LBB0_184
	j	.LBB0_4
.LBB0_174:                              # %.preheader27.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a0, tmask
	lw	a1, 464(sp)                     # 4-byte Folded Reload
	lw	a2, 484(sp)                     # 4-byte Folded Reload
	lw	a3, 500(sp)                     # 4-byte Folded Reload
	lw	a4, 468(sp)                     # 4-byte Folded Reload
	lw	a5, 504(sp)                     # 4-byte Folded Reload
	lw	a6, 472(sp)                     # 4-byte Folded Reload
	lw	t0, 508(sp)                     # 4-byte Folded Reload
	lw	t3, 476(sp)                     # 4-byte Folded Reload
	lw	t4, 64(sp)                      # 4-byte Folded Reload
	lw	s1, 92(sp)                      # 4-byte Folded Reload
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	lw	s4, 196(sp)                     # 4-byte Folded Reload
	lw	s5, 192(sp)                     # 4-byte Folded Reload
	lw	s6, 536(sp)                     # 4-byte Folded Reload
	lw	s7, 56(sp)                      # 4-byte Folded Reload
	lw	s9, 52(sp)                      # 4-byte Folded Reload
	lw	s10, 48(sp)                     # 4-byte Folded Reload
	lw	s11, 44(sp)                     # 4-byte Folded Reload
	j	.LBB0_176
.LBB0_175:                              # %join_stub629
                                        #   in Loop: Header=BB0_176 Depth=2
	vx_join	t6
	lw	t6, 528(sp)                     # 4-byte Folded Reload
	add	t6, t4, t6
	addi	t4, t4, 2
	addi	t3, t3, 128
	addi	t0, t0, 1
	addi	a6, a6, 128
	addi	a5, a5, 1
	addi	a4, a4, 128
	addi	a3, a3, 1
	addi	a2, a2, 128
	addi	a1, a1, 1
	sh	t5, 0(t6)
	lw	t5, 520(sp)                     # 4-byte Folded Reload
	xor	t5, t4, t5
	seqz	t5, t5
	vx_pred_n	t5, a0
	bnez	t5, .LBB0_161
.LBB0_176:                              # %.preheader27
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t5, 0
	slti	t6, s7, 64
	slt	s0, a1, s8
	and	s0, t6, s0
	vx_split_n	t6, s0
	beqz	s0, .LBB0_178
# %bb.177:                              #   in Loop: Header=BB0_176 Depth=2
	add	t5, a2, s6
	lh	t5, 0(t5)
.LBB0_178:                              # %join_stub632
                                        #   in Loop: Header=BB0_176 Depth=2
	vx_join	t6
	li	t6, 0
	add	s0, t4, s3
	sh	t5, 0(s0)
	slt	t5, a3, s8
	and	s0, s9, t5
	vx_split_n	t5, s0
	beqz	s0, .LBB0_180
# %bb.179:                              #   in Loop: Header=BB0_176 Depth=2
	add	t6, a4, s6
	lh	t6, 0(t6)
.LBB0_180:                              # %join_stub631
                                        #   in Loop: Header=BB0_176 Depth=2
	vx_join	t5
	li	s0, 0
	lw	t5, 524(sp)                     # 4-byte Folded Reload
	add	t5, t4, t5
	sh	t6, 0(t5)
	slt	t5, a5, s8
	and	t6, s10, t5
	vx_split_n	t5, t6
	beqz	t6, .LBB0_182
# %bb.181:                              #   in Loop: Header=BB0_176 Depth=2
	add	t6, a6, s6
	lh	s0, 0(t6)
.LBB0_182:                              # %join_stub630
                                        #   in Loop: Header=BB0_176 Depth=2
	vx_join	t5
	li	t5, 0
	add	t6, t4, s1
	sh	s0, 0(t6)
	slt	t6, t0, s8
	and	s0, s11, t6
	vx_split_n	t6, s0
	beqz	s0, .LBB0_175
# %bb.183:                              #   in Loop: Header=BB0_176 Depth=2
	add	t5, t3, s6
	lh	t5, 0(t5)
	j	.LBB0_175
.LBB0_184:                              # %.loopexit33.loopexit
	lw	s8, 360(sp)                     # 4-byte Folded Reload
	lw	t0, 24(sp)                      # 4-byte Folded Reload
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	a7, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_186
.LBB0_185:
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	slli	a7, a0, 6
.LBB0_186:                              # %.loopexit33
	slli	a0, t4, 16
	add	a0, a1, a0
	csrr	a1, tmask
	j	.LBB0_188
.LBB0_187:                              # %join_stub627
                                        #   in Loop: Header=BB0_188 Depth=1
	vx_join	a2
	sltiu	a2, s8, 1008
	addi	s8, s8, 16
	addi	t0, t0, 64
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_190
.LBB0_188:                              # =>This Inner Loop Header: Depth=1
	srli	a4, s8, 6
	andi	a2, s8, 63
	or	a5, a4, s10
	or	a3, a2, a7
	slti	a2, a5, 256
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
