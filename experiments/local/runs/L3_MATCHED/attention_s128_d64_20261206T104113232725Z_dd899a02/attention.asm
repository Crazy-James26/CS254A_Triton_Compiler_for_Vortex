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
	lw	t3, 24(a0)
	sw	a1, 344(sp)
	sw	a2, 340(sp)
	sw	a3, 336(sp)
	sw	t3, 332(sp)
	#APP
	csrr	a1, 3286
	#NO_APP
	sw	a1, 328(sp)
	#APP
	csrr	t4, 3287
	#NO_APP
	sw	t4, 324(sp)
	#APP
	csrr	s3, 3288
	#NO_APP
	sw	s3, 320(sp)
	#APP
	csrr	t5, 3283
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
	csrr	s10, 3281
	#NO_APP
	slli	a2, t4, 7
	sw	a2, 100(sp)                     # 4-byte Folded Spill
	addi	a2, t0, 256
	slli	s0, a1, 4
	slli	a0, a2, 4
	bnez	s10, .LBB0_2
# %bb.1:
	li	a1, 0
	lw	a3, 100(sp)                     # 4-byte Folded Reload
	add	a3, a3, s0
	lui	a4, 524288
	addi	a4, a4, 1
	#APP
	.insn r 11, 6, 0, a4, a2, a4
	#NO_APP
	mv	t6, s2
	#APP
	.insn r4 43, 0, 0, t6, a0, a1, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a4, 1
	#APP
	.insn r 11, 4, 0, zero, a2, a7
	#NO_APP
	slli	a1, t5, 2
	li	a3, 1023
	slli	a4, a4, 11
	sub	a3, a3, t5
	add	t6, a1, a4
	srli	a5, a3, 4
	add	a3, s2, t6
	slli	a5, a5, 6
	add	a6, t6, s2
	add	a5, a6, a5
	addi	a5, a5, 64
	csrr	a6, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	t1, a3, a5
	seqz	t1, t1
	vx_pred_n	t1, a6
	beqz	t1, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	add	a5, s2, a1
	li	t1, 3
	lui	a6, 1046528
	lui	a3, 2
	slli	t1, t1, 11
	addi	t2, a3, -1984
	add	s1, a5, t1
	add	t1, s2, t2
	sw	s1, 308(sp)                     # 4-byte Folded Spill
	sw	a6, 0(s1)
	add	t2, t1, a1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	sw	t2, 260(sp)                     # 4-byte Folded Spill
	sw	zero, 0(t2)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	addi	t2, s0, 16
	blez	t2, .LBB0_78
# %bb.5:
	sw	t6, 8(sp)                       # 4-byte Folded Spill
	sw	t1, 12(sp)                      # 4-byte Folded Spill
	sw	t4, 20(sp)                      # 4-byte Folded Spill
	sw	t3, 24(sp)                      # 4-byte Folded Spill
	sw	zero, 76(sp)                    # 4-byte Folded Spill
	slti	t3, t2, 128
	li	t4, 128
	slli	t1, t5, 5
	mv	t6, t5
	addi	t5, a3, -892
	sw	t5, 312(sp)                     # 4-byte Folded Spill
	addi	t5, a3, -888
	sw	t5, 300(sp)                     # 4-byte Folded Spill
	addi	t5, a3, -884
	sw	a2, 264(sp)                     # 4-byte Folded Spill
	addi	s1, a3, -880
	addi	a2, a3, -876
	sw	s3, 316(sp)                     # 4-byte Folded Spill
	addi	s3, a3, -872
	addi	s4, a3, -868
	addi	ra, a3, -384
	addi	s5, a3, -252
	addi	s6, a3, -248
	addi	s7, a3, -244
	addi	s8, a3, -240
	addi	s9, a3, -236
	sw	s10, 92(sp)                     # 4-byte Folded Spill
	addi	s10, a3, -232
	addi	s11, a3, -228
	fmv.w.x	fa4, a6
	addi	a6, a3, 256
	czero.nez	t4, t4, t3
	czero.eqz	t2, t2, t3
	addi	t3, a3, 576
	add	ra, a5, ra
	add	a6, a5, a6
	sw	a6, 304(sp)                     # 4-byte Folded Spill
	add	a5, a5, t3
	sw	a5, 252(sp)                     # 4-byte Folded Spill
	lui	a5, 253952
	fmv.w.x	fa3, a5
	lui	a5, 797408
	fmv.w.x	fa2, a5
	add	a5, s2, t1
	or	a6, t2, t4
	sw	a6, 248(sp)                     # 4-byte Folded Spill
	li	a6, 31
	slli	a6, a6, 8
	lw	t2, 312(sp)                     # 4-byte Folded Reload
	add	t2, a5, t2
	sw	t2, 88(sp)                      # 4-byte Folded Spill
	lw	t2, 300(sp)                     # 4-byte Folded Reload
	add	t2, a5, t2
	sw	t2, 68(sp)                      # 4-byte Folded Spill
	add	t5, a5, t5
	sw	t5, 64(sp)                      # 4-byte Folded Spill
	add	s1, a5, s1
	sw	s1, 60(sp)                      # 4-byte Folded Spill
	lw	s1, 264(sp)                     # 4-byte Folded Reload
	add	a2, a5, a2
	sw	a2, 56(sp)                      # 4-byte Folded Spill
	add	s3, a5, s3
	sw	s3, 52(sp)                      # 4-byte Folded Spill
	add	s4, a5, s4
	sw	s4, 48(sp)                      # 4-byte Folded Spill
	add	a6, a5, a6
	sw	a6, 244(sp)                     # 4-byte Folded Spill
	add	s5, a5, s5
	sw	s5, 240(sp)                     # 4-byte Folded Spill
	add	s6, a5, s6
	sw	s6, 236(sp)                     # 4-byte Folded Spill
	add	s7, a5, s7
	sw	s7, 232(sp)                     # 4-byte Folded Spill
	add	s8, a5, s8
	sw	s8, 228(sp)                     # 4-byte Folded Spill
	add	s9, a5, s9
	sw	s9, 224(sp)                     # 4-byte Folded Spill
	add	s10, a5, s10
	sw	s10, 220(sp)                    # 4-byte Folded Spill
	lw	s10, 92(sp)                     # 4-byte Folded Reload
	add	a5, a5, s11
	sw	a5, 216(sp)                     # 4-byte Folded Spill
	andi	a5, t6, 12
	sw	a5, 212(sp)                     # 4-byte Folded Spill
	slli	a5, a5, 8
	add	a4, a4, a5
	addi	a5, a3, -896
	add	a5, s2, a5
	slli	a6, t6, 3
	andi	a6, a6, 96
	add	t1, a5, t1
	sw	t1, 44(sp)                      # 4-byte Folded Spill
	slli	t1, a6, 2
	add	a5, a5, t1
	sw	a5, 208(sp)                     # 4-byte Folded Spill
	addi	t1, a3, 320
	slli	a5, t6, 1
	add	a5, a5, t1
	slli	a6, a6, 1
	add	a6, s2, a6
	add	a6, a6, t1
	sw	a6, 204(sp)                     # 4-byte Folded Spill
	addi	a2, a0, 1
	sw	a2, 40(sp)                      # 4-byte Folded Spill
	addi	a2, a0, 2
	sw	a2, 36(sp)                      # 4-byte Folded Spill
	lw	a0, 316(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 6
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	addi	a0, a3, -1920
	addi	a2, a3, -320
	addi	a6, a3, -1904
	addi	t1, a3, -1888
	addi	t2, a3, -1872
	addi	t3, a3, -1856
	addi	t4, a3, -1840
	addi	t5, a3, -1824
	addi	a3, a3, -1808
	fmv.w.x	fa5, zero
	add	s3, s2, a0
	add	s4, s2, a2
	slli	a0, t6, 7
	andi	a2, a0, 1536
	add	a6, s2, a6
	sw	a6, 196(sp)                     # 4-byte Folded Spill
	add	t1, s2, t1
	sw	t1, 192(sp)                     # 4-byte Folded Spill
	add	t2, s2, t2
	sw	t2, 188(sp)                     # 4-byte Folded Spill
	add	t3, s2, t3
	sw	t3, 184(sp)                     # 4-byte Folded Spill
	add	t4, s2, t4
	sw	t4, 180(sp)                     # 4-byte Folded Spill
	add	t5, s2, t5
	sw	t5, 176(sp)                     # 4-byte Folded Spill
	add	a3, s2, a3
	sw	a3, 172(sp)                     # 4-byte Folded Spill
	srli	a0, t6, 3
	slli	a3, a0, 2
	add	a0, a0, s0
	sw	a0, 168(sp)                     # 4-byte Folded Spill
	li	a0, 127
	sub	a6, a0, t6
	lui	a0, 524288
	addi	a0, a0, 1
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	lui	a0, 782336
	fmv.w.x	fa1, a0
	lui	a0, 258048
	fmv.w.x	fa0, a0
	lui	a0, 260096
	fmv.w.x	fa6, a0
	lui	a0, 32769
	addi	a0, a0, -1
	lui	t1, 208896
	addi	s5, t1, 1
	lui	t1, 8
	addi	t1, t1, -512
	sw	t1, 268(sp)                     # 4-byte Folded Spill
	lui	t1, 522240
	fmv.w.x	fa7, t1
	add	t1, s2, a2
	srli	a2, a6, 4
	slli	a6, a2, 6
	add	a6, a6, a1
	sw	s4, 200(sp)                     # 4-byte Folded Spill
	add	s4, s4, a1
	sw	s4, 300(sp)                     # 4-byte Folded Spill
	add	a1, s3, a1
	add	a3, s3, a3
	slli	a2, a2, 5
	add	a2, a5, a2
	add	a5, s2, a5
	sw	a5, 152(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 1664
	sw	a1, 296(sp)                     # 4-byte Folded Spill
	addi	a1, a3, 1536
	sw	a1, 148(sp)                     # 4-byte Folded Spill
	add	a4, a4, s2
	addi	a1, a4, 512
	sw	a1, 144(sp)                     # 4-byte Folded Spill
	sw	s3, 272(sp)                     # 4-byte Folded Spill
	add	a6, s3, a6
	lui	s3, 260096
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	add	a2, a2, s2
	addi	t5, a6, 1728
	addi	s2, a2, 32
	andi	a1, t6, 7
	sw	a1, 140(sp)                     # 4-byte Folded Spill
	sw	t6, 32(sp)                      # 4-byte Folded Spill
	sw	s0, 28(sp)                      # 4-byte Folded Spill
	or	s6, t6, s0
	csrr	a1, tmask
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	lui	s7, 2048
	addi	a1, t1, 16
	sw	a1, 128(sp)                     # 4-byte Folded Spill
	addi	a1, t1, 32
	sw	a1, 124(sp)                     # 4-byte Folded Spill
	addi	a1, t1, 48
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	addi	a1, t1, 64
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	addi	a1, t1, 80
	sw	a1, 112(sp)                     # 4-byte Folded Spill
	addi	a1, t1, 96
	sw	a1, 108(sp)                     # 4-byte Folded Spill
	sw	t1, 156(sp)                     # 4-byte Folded Spill
	addi	a1, t1, 112
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	lw	a5, 76(sp)                      # 4-byte Folded Reload
	sw	ra, 256(sp)                     # 4-byte Folded Spill
	sw	a0, 164(sp)                     # 4-byte Folded Spill
	sw	s5, 160(sp)                     # 4-byte Folded Spill
	sw	s6, 136(sp)                     # 4-byte Folded Spill
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_44 Depth 2
                                        #     Child Loop BB0_67 Depth 2
                                        #     Child Loop BB0_75 Depth 2
	bnez	s10, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	add	a1, a5, a1
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, s1, a2
	#NO_APP
	lw	t6, 272(sp)                     # 4-byte Folded Reload
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	lw	a3, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=1
	fmv.s	ft0, fa5
	fmv.s	ft1, fa5
	fmv.s	ft2, fa5
	fmv.s	ft3, fa5
	fmv.s	ft4, fa5
	fmv.s	ft5, fa5
	fmv.s	ft6, fa5
	fmv.s	ft7, fa5
	#APP
	.insn r 11, 4, 0, zero, s1, a7
	#NO_APP
	#APP
	csrr	t6, tid
	#NO_APP
	#APP
	csrr	s1, ng
	#NO_APP
	srli	s8, t6, 1
	slli	a1, t6, 1
	lw	a2, 272(sp)                     # 4-byte Folded Reload
	sub	t3, a2, s1
	lw	a2, 196(sp)                     # 4-byte Folded Reload
	sub	s5, a2, s1
	lw	s0, 192(sp)                     # 4-byte Folded Reload
	sub	s0, s0, s1
	lw	a4, 188(sp)                     # 4-byte Folded Reload
	sub	a4, a4, s1
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	sub	a3, a3, s1
	andi	a1, a1, 2
	slli	s4, s8, 7
	sw	a1, 288(sp)                     # 4-byte Folded Spill
	slli	s9, a1, 1
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	add	a1, a0, s4
	or	a2, s4, s9
	add	a1, a1, s9
	addi	t4, a2, 8
	addi	t1, a2, 256
	addi	a2, a2, 264
	add	a6, a0, t4
	add	t2, a0, t1
	flw	fs8, 0(a1)
	add	a1, a0, a2
	flw	fs9, 0(a6)
	flw	fs10, 0(t2)
	flw	fs11, 0(a1)
	or	a1, t3, s7
	lw	a0, 128(sp)                     # 4-byte Folded Reload
	add	a6, a0, s4
	add	a6, a6, s9
	add	t2, a0, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(a6)
	add	a1, a0, t1
	flw	fs9, 0(t2)
	add	a6, a0, a2
	flw	fs10, 0(a1)
	flw	fs11, 0(a6)
	or	a1, s5, s7
	lw	a0, 124(sp)                     # 4-byte Folded Reload
	add	a6, a0, s4
	add	a6, a6, s9
	add	t2, a0, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(a6)
	add	a1, a0, t1
	flw	fs9, 0(t2)
	add	a6, a0, a2
	flw	fs10, 0(a1)
	flw	fs11, 0(a6)
	or	a1, s0, s7
	lw	a0, 120(sp)                     # 4-byte Folded Reload
	add	a6, a0, s4
	add	a6, a6, s9
	add	t2, a0, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(a6)
	add	a1, a0, t1
	flw	fs9, 0(t2)
	add	a6, a0, a2
	flw	fs10, 0(a1)
	flw	fs11, 0(a6)
	or	a1, a4, s7
	lw	a0, 116(sp)                     # 4-byte Folded Reload
	add	a4, a0, s4
	add	a4, a4, s9
	add	a6, a0, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, a0, t1
	flw	fs9, 0(a6)
	add	a4, a0, a2
	flw	fs10, 0(a1)
	flw	fs11, 0(a4)
	or	a1, a3, s7
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	add	a3, a0, s4
	add	a3, a3, s9
	add	a4, a0, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, a0, t1
	flw	fs9, 0(a4)
	add	a3, a0, a2
	flw	fs10, 0(a1)
	flw	fs11, 0(a3)
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s1
	or	a1, a1, s7
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	add	a3, a0, s4
	add	a3, a3, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, a0, t4
	flw	fs9, 0(a1)
	add	a1, a0, t1
	flw	fs10, 0(a1)
	add	a1, a0, a2
	flw	fs11, 0(a1)
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s1
	or	a1, a1, s7
	lw	a0, 104(sp)                     # 4-byte Folded Reload
	add	s4, a0, s4
	sw	s9, 284(sp)                     # 4-byte Folded Spill
	add	s4, s4, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	fs8, 0(s4)
	add	t4, a0, t4
	flw	fs9, 0(t4)
	add	t1, a0, t1
	flw	fs10, 0(t1)
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s1
	andi	a3, t6, 1
	or	a1, a1, s7
	add	a2, a0, a2
	flw	fs11, 0(a2)
	slli	a2, s8, 5
	slli	a0, a3, 2
	lw	a3, 208(sp)                     # 4-byte Folded Reload
	add	a2, a3, a2
	sw	a0, 280(sp)                     # 4-byte Folded Spill
	add	a2, a2, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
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
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	slt	a2, s6, a5
	vx_split	a1, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_10:                               # %join_stub101
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a0, s8, 3
	sw	a0, 276(sp)                     # 4-byte Folded Spill
	vx_join	a1
	slt	a2, a5, s6
	vx_split_n	a1, a2
	fmv.s	ft2, fa4
	beqz	a2, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft2, ft1, fa3
.LBB0_12:                               # %join_stub100
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	addi	a1, a5, 2
	slt	a2, s6, a1
	vx_split	a1, a2
	fmv.s	ft1, fa4
	bnez	a2, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft1, ft1, fa3
.LBB0_14:                               # %join_stub99
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft0, ft2
	vx_join	a1
	addi	a1, a5, 3
	slt	a2, s6, a1
	vx_split	a1, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_16:                               # %join_stub98
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a1
	addi	a1, a5, 4
	slt	a2, s6, a1
	vx_split	a1, a2
	fmv.s	ft1, fa4
	bnez	a2, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft1, ft1, fa3
.LBB0_18:                               # %join_stub97
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft0
	vx_join	a1
	addi	a1, a5, 5
	slt	a2, s6, a1
	vx_split	a1, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_20:                               # %join_stub96
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a1
	addi	a1, a5, 6
	slt	a2, s6, a1
	vx_split	a1, a2
	fmv.s	ft1, fa4
	bnez	a2, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a2)
	fmul.s	ft1, ft1, fa3
.LBB0_22:                               # %join_stub95
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft0, ft2, ft0
	vx_join	a1
	addi	a1, a5, 7
	slt	a2, s6, a1
	vx_split	a1, a2
	fmv.s	ft2, fa4
	bnez	a2, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	ft2, 0(a2)
	fmul.s	ft2, ft2, fa3
.LBB0_24:                               # %join_stub94
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	s8, 292(sp)                     # 4-byte Folded Spill
	fmax.s	ft0, ft0, ft1
	vx_join	a1
	fmax.s	ft0, ft0, ft2
.Lpcrel_hi0:
	auipc	t6, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 316(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	s4, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	s6, %pcrel_hi(.LCPI0_3)
	fsw	ft0, 0(ra)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 308(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a1)
	flw	ft1, 0(ra)
.Lpcrel_hi4:
	auipc	s7, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	t4, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	s11, %pcrel_hi(.LCPI0_6)
	fmax.s	ft0, ft0, ft1
	fsw	ft0, 0(ra)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	ft0, 0(a1)
	flw	ft1, 0(ra)
.Lpcrel_hi7:
	auipc	s5, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	t1, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	ra, %pcrel_hi(.LCPI0_9)
	fsub.s	ft0, ft0, ft1
	fle.s	a1, fa2, ft0
	fle.s	a2, ft0, fa5
	and	a2, a1, a2
	vx_split_n	a1, a2
.Lpcrel_hi10:
	auipc	s1, %pcrel_hi(.LCPI0_10)
	beqz	a2, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s4)
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(s6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(s7)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(t4)
	fmadd.s	ft1, ft0, ft1, fa1
	fcvt.w.s	a2, ft1, rtz
	fcvt.s.w	ft1, a2
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(s11)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(s5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi8)(t1)
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(ra)
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(s1)
	fmadd.s	ft1, ft0, ft1, ft4
	slli	a2, a2, 23
	add	a2, a2, s3
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	fmv.w.x	ft1, a2
	fmul.s	ft0, ft0, ft1
	j	.LBB0_41
.LBB0_26:                               #   in Loop: Header=BB0_6 Depth=1
	feq.s	a2, ft0, ft0
	xori	a3, a2, 1
	vx_split	a2, a3
	bnez	a3, .LBB0_40
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	flw	ft1, %pcrel_lo(.Lpcrel_hi0)(t6)
	flt.s	a4, ft1, ft0
	vx_split	a3, a4
	lui	a0, 522240
	fmv.w.x	ft1, a0
	bnez	a4, .LBB0_39
# %bb.28:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 316(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi1)(a0)
	flt.s	a6, ft0, ft1
	vx_split	a4, a6
	fmv.w.x	ft1, zero
	bnez	a6, .LBB0_38
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	mv	s8, a5
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s4)
	fmv.w.x	ft3, zero
	fmul.s	ft2, ft0, ft1
	fle.s	a6, ft3, ft2
	lui	a5, 258048
	fmv.w.x	ft1, a5
	xor	a6, a6, zero
	snez	t2, a6
	vx_split	a6, t2
	fmv.s	ft3, ft1
	bnez	t2, .LBB0_31
# %bb.30:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a5, 782336
	fmv.w.x	ft3, a5
.LBB0_31:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	ft2, ft2, ft3
	flw	ft3, %pcrel_lo(.Lpcrel_hi3)(s6)
	flw	ft4, %pcrel_lo(.Lpcrel_hi4)(s7)
	flw	ft5, %pcrel_lo(.Lpcrel_hi5)(t4)
	flw	ft6, %pcrel_lo(.Lpcrel_hi6)(s11)
	fcvt.w.s	t2, ft2, rtz
	fcvt.s.w	ft2, t2
	fmadd.s	ft0, ft2, ft3, ft0
	flw	ft3, %pcrel_lo(.Lpcrel_hi7)(s5)
	fmadd.s	ft0, ft2, ft4, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi8)(t1)
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(ra)
	fmadd.s	ft5, ft0, ft6, ft5
	fmadd.s	ft3, ft0, ft5, ft3
	fmadd.s	ft2, ft0, ft3, ft2
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft3, %pcrel_lo(.Lpcrel_hi10)(s1)
	vx_join	a6
	slti	a6, t2, 128
	xori	s0, a6, 1
	fmadd.s	ft2, ft0, ft2, ft3
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	vx_split_n	a6, s0
	beqz	s0, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a0, 520192
	fmv.w.x	ft1, a0
	fmul.s	ft0, ft0, ft1
	fadd.s	ft1, ft0, ft0
	mv	a5, s8
	j	.LBB0_37
.LBB0_33:                               #   in Loop: Header=BB0_6 Depth=1
	slti	s3, t2, -126
	slli	s0, t2, 23
	vx_split_n	t2, s3
	beqz	s3, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a0, 309248
	add	s0, s0, a0
	fmv.w.x	ft1, s0
	fmul.s	ft0, ft0, ft1
	lui	a0, 210944
	fmv.w.x	ft1, a0
	fmul.s	ft1, ft0, ft1
	lui	s3, 260096
	mv	a5, s8
	j	.LBB0_36
.LBB0_35:                               #   in Loop: Header=BB0_6 Depth=1
	lui	s3, 260096
	add	s0, s0, s3
	fmv.w.x	ft1, s0
	fmul.s	ft1, ft0, ft1
	mv	a5, s8
.LBB0_36:                               # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t2
.LBB0_37:                               # %join_stub78
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
.LBB0_38:                               # %join_stub79
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
.LBB0_39:                               # %join_stub80
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a3
	fmv.s	ft0, ft1
.LBB0_40:                               # %join_stub81
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
.LBB0_41:                               # %join_stub93
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	lw	a0, 300(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a0, 140(sp)                     # 4-byte Folded Reload
	sw	a5, 312(sp)                     # 4-byte Folded Spill
	or	s0, a5, a0
	csrr	a4, tmask
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	lw	a2, 296(sp)                     # 4-byte Folded Reload
	j	.LBB0_44
.LBB0_42:                               #   in Loop: Header=BB0_44 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s4)
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(s6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(s7)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(t4)
	fmadd.s	ft1, ft0, ft1, fa1
	fcvt.w.s	a5, ft1, rtz
	fcvt.s.w	ft1, a5
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(s11)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(s5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi8)(t1)
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(ra)
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(s1)
	fmadd.s	ft1, ft0, ft1, ft4
	slli	a5, a5, 23
	add	a5, a5, s3
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	fmv.w.x	ft1, a5
	fmul.s	ft0, ft0, ft1
.LBB0_43:                               # %join_stub91
                                        #   in Loop: Header=BB0_44 Depth=2
	vx_join	s9
	fsw	ft0, 0(a2)
	addi	a2, a2, 64
	addi	a3, a3, 8
	addi	a1, a1, 2
	xor	a5, a2, t5
	seqz	a5, a5
	vx_pred_n	a5, a4
	bnez	a5, .LBB0_62
.LBB0_44:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	t2, a1, s0
	vx_split	a6, t2
	fmv.s	ft0, fa4
	bnez	t2, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_44 Depth=2
	flw	ft0, -640(a2)
	fmul.s	ft0, ft0, fa3
.LBB0_46:                               # %join_stub92
                                        #   in Loop: Header=BB0_44 Depth=2
	vx_join	a6
	flw	ft1, 0(a3)
	fsub.s	ft0, ft0, ft1
	fle.s	a6, fa2, ft0
	fle.s	t2, ft0, fa5
	and	a6, a6, t2
	vx_split	s9, a6
	bnez	a6, .LBB0_42
# %bb.47:                               #   in Loop: Header=BB0_44 Depth=2
	feq.s	a6, ft0, ft0
	xori	a6, a6, 1
	vx_split	s8, a6
	bnez	a6, .LBB0_61
# %bb.48:                               #   in Loop: Header=BB0_44 Depth=2
	lui	a0, 260096
	flw	ft1, %pcrel_lo(.Lpcrel_hi0)(t6)
	flt.s	a6, ft1, ft0
	vx_split	s3, a6
	fmv.s	ft1, fa7
	bnez	a6, .LBB0_60
# %bb.49:                               #   in Loop: Header=BB0_44 Depth=2
	lw	a5, 316(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	t2, ft0, ft1
	vx_split	a6, t2
	fmv.s	ft1, fa5
	bnez	t2, .LBB0_59
# %bb.50:                               #   in Loop: Header=BB0_44 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s4)
	fmul.s	ft1, ft0, ft1
	fle.s	t2, fa5, ft1
	xor	t2, t2, zero
	snez	s10, t2
	vx_split	t2, s10
	fmv.s	ft2, fa0
	bnez	s10, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_44 Depth=2
	fmv.s	ft2, fa1
.LBB0_52:                               #   in Loop: Header=BB0_44 Depth=2
	fadd.s	ft1, ft1, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(s6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(s7)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(t4)
	flw	ft5, %pcrel_lo(.Lpcrel_hi6)(s11)
	fcvt.w.s	s10, ft1, rtz
	fcvt.s.w	ft1, s10
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(s5)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi8)(t1)
	flw	ft3, %pcrel_lo(.Lpcrel_hi9)(ra)
	fmadd.s	ft4, ft0, ft5, ft4
	fmadd.s	ft2, ft0, ft4, ft2
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(s1)
	vx_join	t2
	slti	t2, s10, 128
	xori	a5, t2, 1
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	vx_split_n	t2, a5
	beqz	a5, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_44 Depth=2
	lui	a0, 520192
	fmv.w.x	ft1, a0
	fmul.s	ft0, ft0, ft1
	fadd.s	ft1, ft0, ft0
	lw	s10, 92(sp)                     # 4-byte Folded Reload
	j	.LBB0_58
.LBB0_54:                               #   in Loop: Header=BB0_44 Depth=2
	sw	t6, 80(sp)                      # 4-byte Folded Spill
	slti	a5, s10, -126
	slli	s10, s10, 23
	vx_split_n	t6, a5
	sw	t6, 84(sp)                      # 4-byte Folded Spill
	beqz	a5, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_44 Depth=2
	lui	a0, 309248
	add	s10, s10, a0
	fmv.w.x	ft1, s10
	fmul.s	ft0, ft0, ft1
	lui	a0, 210944
	fmv.w.x	ft1, a0
	fmul.s	ft1, ft0, ft1
	lw	t6, 80(sp)                      # 4-byte Folded Reload
	j	.LBB0_57
.LBB0_56:                               #   in Loop: Header=BB0_44 Depth=2
	add	s10, s10, a0
	fmv.w.x	ft1, s10
	fmul.s	ft1, ft0, ft1
	lw	t6, 80(sp)                      # 4-byte Folded Reload
.LBB0_57:                               # %join_stub82
                                        #   in Loop: Header=BB0_44 Depth=2
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	vx_join	a0
	lw	s10, 92(sp)                     # 4-byte Folded Reload
.LBB0_58:                               # %join_stub83
                                        #   in Loop: Header=BB0_44 Depth=2
	vx_join	t2
.LBB0_59:                               # %join_stub84
                                        #   in Loop: Header=BB0_44 Depth=2
	vx_join	a6
.LBB0_60:                               # %join_stub85
                                        #   in Loop: Header=BB0_44 Depth=2
	vx_join	s3
	fmv.s	ft0, ft1
	lui	s3, 260096
.LBB0_61:                               # %join_stub86
                                        #   in Loop: Header=BB0_44 Depth=2
	vx_join	s8
	j	.LBB0_43
.LBB0_62:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 244(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a1)
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a1)
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a1)
	lw	a1, 232(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a1)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	lw	a1, 228(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a1)
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a1)
	lw	a1, 220(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a1)
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	flw	ft4, 0(a1)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	fadd.s	ft0, ft0, ft4
	lw	a1, 304(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	s1, 264(sp)                     # 4-byte Folded Reload
	bnez	s10, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	lw	a0, 312(sp)                     # 4-byte Folded Reload
	add	a1, a0, a1
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, s1, a2
	#NO_APP
	lw	t6, 272(sp)                     # 4-byte Folded Reload
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_64:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s1, a7
	#NO_APP
	csrr	a1, tmask
	lw	a2, 296(sp)                     # 4-byte Folded Reload
	lw	a3, 152(sp)                     # 4-byte Folded Reload
	lw	ra, 256(sp)                     # 4-byte Folded Reload
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	lw	s5, 160(sp)                     # 4-byte Folded Reload
	lw	s6, 136(sp)                     # 4-byte Folded Reload
	lui	s7, 2048
	lui	s4, 817152
	li	s8, 126
	li	s9, 125
	li	s11, -1
	j	.LBB0_67
.LBB0_65:                               #   in Loop: Header=BB0_67 Depth=2
	slli	a5, t2, 18
	srli	a5, a5, 31
	add	t2, t2, a0
	add	a5, t2, a5
	srli	a5, a5, 13
	or	a4, a5, a4
.LBB0_66:                               # %join_stub90
                                        #   in Loop: Header=BB0_67 Depth=2
	vx_join	a6
	sh	a4, 0(a3)
	addi	a3, a3, 32
	addi	a2, a2, 64
	xor	a4, a3, s2
	seqz	a4, a4
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_74
.LBB0_67:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 0(a2)
	slli	a5, a4, 1
	srli	a4, a4, 31
	srli	t2, a5, 1
	slli	a4, a4, 15
	add	a5, t2, s4
	srli	a5, a5, 24
	sltiu	a5, a5, 15
	vx_split	a6, a5
	bnez	a5, .LBB0_65
# %bb.68:                               #   in Loop: Header=BB0_67 Depth=2
	sltu	a5, t2, s5
	vx_split	t1, a5
	bnez	a5, .LBB0_73
# %bb.69:                               #   in Loop: Header=BB0_67 Depth=2
	srli	t6, t2, 23
	sltiu	a5, t6, 113
	vx_split_n	t4, a5
	beqz	a5, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_67 Depth=2
	sub	a5, s8, t6
	slli	t2, t2, 9
	sub	t6, s9, t6
	srli	t2, t2, 9
	sll	t6, s11, t6
	or	t2, t2, s7
	not	t6, t6
	add	t6, t2, t6
	srl	t2, t2, a5
	andi	t2, t2, 1
	add	t2, t6, t2
	srl	a5, t2, a5
	or	a4, a5, a4
	j	.LBB0_72
.LBB0_71:                               #   in Loop: Header=BB0_67 Depth=2
	lui	a5, 522240
	sltu	a5, a5, t2
	slli	t2, t2, 10
	li	t6, 31
	slli	t6, t6, 10
	srli	t2, t2, 23
	czero.nez	t6, t6, a5
	lw	s0, 268(sp)                     # 4-byte Folded Reload
	or	t2, t2, s0
	czero.eqz	a5, t2, a5
	or	a4, t6, a4
	or	a4, a5, a4
.LBB0_72:                               # %join_stub87
                                        #   in Loop: Header=BB0_67 Depth=2
	vx_join	t4
.LBB0_73:                               # %join_stub88
                                        #   in Loop: Header=BB0_67 Depth=2
	vx_join	t1
	j	.LBB0_66
.LBB0_74:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	lw	a6, 292(sp)                     # 4-byte Folded Reload
	add	a1, a6, a1
	lw	t1, 204(sp)                     # 4-byte Folded Reload
	lw	a2, 284(sp)                     # 4-byte Folded Reload
	add	a2, t1, a2
	lw	a4, 288(sp)                     # 4-byte Folded Reload
	lw	a5, 276(sp)                     # 4-byte Folded Reload
	or	a3, a4, a5
	add	a4, a5, a4
	slli	a5, a5, 1
	slli	a6, a6, 8
	add	a2, a2, a5
	slli	a3, a3, 1
	slli	a4, a4, 1
	slli	a1, a1, 2
	lw	a5, 280(sp)                     # 4-byte Folded Reload
	or	t4, a6, a5
	add	a3, t1, a3
	add	a4, a4, t1
	lw	t1, 200(sp)                     # 4-byte Folded Reload
	add	t1, t1, a1
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	add	t4, a1, t4
	li	t6, -8
	lui	a5, 256
	li	a6, 56
.LBB0_75:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	ft1, 0(t1)
	flw	ft0, -512(t4)
	flw	ft2, -504(t4)
	flw	ft3, -496(t4)
	flw	ft5, -488(t4)
	flw	ft7, 0(t4)
	flw	ft8, 8(t4)
	flw	ft9, 16(t4)
	flw	ft10, 24(t4)
	flw	ft11, 8(t1)
	flw	fs9, 8(a3)
	fmul.s	ft0, ft0, ft1
	fmul.s	ft2, ft1, ft2
	fmul.s	ft4, ft1, ft3
	fmul.s	ft6, ft1, ft5
	flw	fs10, 32(a4)
	flw	fs11, 40(a4)
	fmul.s	ft1, ft7, ft11
	fmul.s	ft3, ft11, ft8
	fmul.s	ft5, ft11, ft9
	fmul.s	ft7, ft11, ft10
	or	a1, t3, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	fsw	ft0, -512(t4)
	fsw	ft2, -504(t4)
	fsw	ft4, -496(t4)
	fsw	ft6, -488(t4)
	fsw	ft1, 0(t4)
	fsw	ft3, 8(t4)
	fsw	ft5, 16(t4)
	fsw	ft7, 24(t4)
	addi	t6, t6, 8
	addi	t3, t3, 128
	addi	t4, t4, 32
	bltu	t6, a6, .LBB0_75
# %bb.76:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a2, 260(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a2)
	lw	a1, 300(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a1)
	lw	a1, 304(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a1)
	fmadd.s	ft0, ft1, ft0, ft2
	lw	a3, 252(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	ft0, 0(ra)
	lw	a1, 308(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	flw	ft0, 0(a3)
	fsw	ft0, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t0, a7
	#NO_APP
	lw	a5, 312(sp)                     # 4-byte Folded Reload
	addi	a5, a5, 8
	lw	a1, 248(sp)                     # 4-byte Folded Reload
	slt	a1, a5, a1
	xori	a1, a1, 1
	lw	a2, 132(sp)                     # 4-byte Folded Reload
	vx_pred_n	a1, a2
	beqz	a1, .LBB0_6
# %bb.77:                               # %.loopexit.loopexit
	lw	t5, 32(sp)                      # 4-byte Folded Reload
	lw	s0, 28(sp)                      # 4-byte Folded Reload
	lw	t3, 24(sp)                      # 4-byte Folded Reload
	lw	t4, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	t1, 12(sp)                      # 4-byte Folded Reload
	lw	t6, 8(sp)                       # 4-byte Folded Reload
	lw	t0, 72(sp)                      # 4-byte Folded Reload
	j	.LBB0_79
.LBB0_78:
	slli	t0, s3, 6
.LBB0_79:                               # %.loopexit
	slli	a1, t4, 15
	add	a0, s2, t6
	add	a1, t3, a1
	csrr	a2, tmask
	j	.LBB0_81
.LBB0_80:                               # %join_stub89
                                        #   in Loop: Header=BB0_81 Depth=1
	vx_join	a3
	sltiu	a3, t5, 1008
	addi	t5, t5, 16
	addi	a0, a0, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_83
.LBB0_81:                               # =>This Inner Loop Header: Depth=1
	srli	a5, t5, 6
	andi	a3, t5, 63
	or	a6, a5, s0
	or	a4, a3, t0
	slti	a3, a6, 128
	slti	a7, a4, 64
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_80
# %bb.82:                               #   in Loop: Header=BB0_81 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 8
	add	a5, t1, a5
	flw	fa5, 0(a0)
	flw	fa4, 0(a5)
	add	a6, a1, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_80
.LBB0_83:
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
