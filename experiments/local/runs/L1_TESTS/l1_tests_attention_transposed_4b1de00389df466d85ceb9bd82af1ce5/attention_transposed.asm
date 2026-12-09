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
	addi	sp, sp, -624
	sw	ra, 620(sp)                     # 4-byte Folded Spill
	sw	a0, 400(sp)
	lw	a3, 0(a0)
	lw	a1, 8(a0)
	lw	a2, 16(a0)
	lw	t2, 24(a0)
	sw	a3, 232(sp)                     # 4-byte Folded Spill
	sw	a3, 396(sp)
	sw	a1, 392(sp)
	sw	a2, 388(sp)
	sw	t2, 384(sp)
	#APP
	csrr	a6, 3286
	#NO_APP
	sw	a6, 380(sp)
	#APP
	csrr	a2, 3287
	#NO_APP
	sw	a2, 376(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	sw	a0, 372(sp)
	#APP
	csrr	t4, 3283
	#NO_APP
	#APP
	csrr	a5, 3295
	#NO_APP
	li	a3, 2047
	slli	a1, t4, 2
	sub	a4, a3, t4
	add	a3, a5, a1
	srli	a4, a4, 4
	sw	a5, 236(sp)                     # 4-byte Folded Spill
	add	a5, a1, a5
	slli	a4, a4, 6
	add	a4, a4, a5
	addi	a4, a4, 64
	csrr	a5, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	a7, a3, a4
	seqz	a7, a7
	vx_pred_n	a7, a5
	beqz	a7, .LBB0_1
# %bb.2:
	#APP
	csrr	s7, 3280
	#NO_APP
	#APP
	csrr	s5, 3282
	#NO_APP
	lw	t5, 236(sp)                     # 4-byte Folded Reload
	add	t3, t5, a1
	lui	a3, 2
	lui	a4, 1046528
	add	a5, t3, a3
	addi	a3, a3, 64
	add	t5, t5, a3
	add	a3, t5, a1
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	sw	a5, 276(sp)                     # 4-byte Folded Spill
	sw	a4, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	sw	a3, 224(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	addi	a3, s7, 256
	sw	a3, 240(sp)                     # 4-byte Folded Spill
	slli	s10, a6, 4
	addi	a4, s10, 16
	li	a5, 23
	blez	a4, .LBB0_5
# %bb.3:
	#APP
	csrr	a3, 3281
	#NO_APP
	bnez	a3, .LBB0_5
# %bb.4:
	li	a7, 23
	lw	t6, 240(sp)                     # 4-byte Folded Reload
	slli	t0, t6, 4
	lui	t1, 524288
	addi	t1, t1, 1
	#APP
	.insn r 11, 6, 0, t1, t6, t1
	#NO_APP
	lui	t1, 2
	addi	t6, t1, 128
	lw	t1, 236(sp)                     # 4-byte Folded Reload
	add	t6, t1, t6
	mul	a7, a2, a7
	#APP
	.insn r4 43, 0, 0, t6, t0, a3, a7
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_5:
	mul	a7, a2, a5
	bgtz	a4, .LBB0_6
	j	.LBB0_122
.LBB0_6:
	sw	t5, 12(sp)                      # 4-byte Folded Spill
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	sw	t2, 24(sp)                      # 4-byte Folded Spill
	sw	zero, 36(sp)                    # 4-byte Folded Spill
	sw	a7, 92(sp)                      # 4-byte Folded Spill
	slti	a7, a4, 23
	lui	a3, 4
	srli	a6, a6, 28
	sw	a6, 368(sp)                     # 4-byte Folded Spill
	li	t1, 23
	andi	a6, t4, 7
	slli	t0, t4, 5
	sw	a0, 360(sp)                     # 4-byte Folded Spill
	srli	a0, t4, 3
	lui	t2, 797408
	czero.nez	a5, a5, a7
	czero.eqz	a4, a4, a7
	mulhu	t3, a2, t1
	mul	a7, a2, t1
	lw	ra, 236(sp)                     # 4-byte Folded Reload
	add	a2, ra, t0
	addi	t1, a3, -1916
	mv	s11, t4
	addi	t4, a3, -1912
	addi	t5, a3, -1908
	addi	t6, a3, -1904
	addi	s0, a3, -1900
	addi	s1, a3, -1896
	addi	s2, a3, -1892
	addi	s3, a3, -1152
	addi	s4, a3, -1148
	sw	s5, 364(sp)                     # 4-byte Folded Spill
	addi	s5, a3, -1144
	addi	s6, a3, -1140
	sw	s7, 300(sp)                     # 4-byte Folded Spill
	addi	s7, a3, -1136
	addi	s8, a3, -1132
	addi	s9, a3, -1128
	fmv.w.x	fa6, t2
	addi	t2, a3, -1124
	or	a4, a4, a5
	sw	a4, 228(sp)                     # 4-byte Folded Spill
	slli	a4, a6, 8
	lw	a5, 368(sp)                     # 4-byte Folded Reload
	add	t3, t3, a5
	slli	a5, a0, 1
	add	t1, a2, t1
	sw	t1, 88(sp)                      # 4-byte Folded Spill
	add	t4, a2, t4
	sw	t4, 68(sp)                      # 4-byte Folded Spill
	add	t5, a2, t5
	sw	t5, 64(sp)                      # 4-byte Folded Spill
	add	t6, a2, t6
	sw	t6, 60(sp)                      # 4-byte Folded Spill
	add	s0, a2, s0
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	add	s1, a2, s1
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	add	s2, a2, s2
	sw	s2, 84(sp)                      # 4-byte Folded Spill
	add	s3, a2, s3
	sw	s3, 212(sp)                     # 4-byte Folded Spill
	add	s4, a2, s4
	sw	s4, 208(sp)                     # 4-byte Folded Spill
	add	s5, a2, s5
	sw	s5, 204(sp)                     # 4-byte Folded Spill
	lw	s5, 364(sp)                     # 4-byte Folded Reload
	add	s6, a2, s6
	sw	s6, 200(sp)                     # 4-byte Folded Spill
	add	s7, a2, s7
	sw	s7, 196(sp)                     # 4-byte Folded Spill
	lw	s7, 300(sp)                     # 4-byte Folded Reload
	add	s8, a2, s8
	sw	s8, 192(sp)                     # 4-byte Folded Spill
	mv	s4, a0
	add	s9, a2, s9
	sw	s9, 188(sp)                     # 4-byte Folded Spill
	add	a2, a2, t2
	sw	a2, 184(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 4
	add	a2, a4, a5
	slli	a4, a6, 1
	mv	s1, a6
	or	a4, a0, a4
	slli	a5, s11, 3
	andi	t1, a5, 96
	addi	a5, a3, -1920
	add	a5, ra, a5
	slli	a6, t1, 2
	add	a6, a5, a6
	sw	a6, 180(sp)                     # 4-byte Folded Spill
	add	a5, a5, t0
	sw	a5, 48(sp)                      # 4-byte Folded Spill
	add	a5, ra, a1
	addi	a6, a3, -640
	add	a6, a5, a6
	sw	a6, 272(sp)                     # 4-byte Folded Spill
	addi	a6, a3, -64
	add	a6, a5, a6
	sw	a6, 176(sp)                     # 4-byte Folded Spill
	addi	t2, a3, -1280
	add	s8, a5, t2
	slli	a5, s4, 2
	add	t4, a5, ra
	slli	a6, s11, 1
	srli	s0, s11, 4
	add	a5, a6, ra
	slli	t0, s0, 8
	add	t0, a5, t0
	add	a5, a5, t2
	add	t2, t4, t2
	sw	t2, 168(sp)                     # 4-byte Folded Spill
	add	t2, a7, s10
	sltu	a7, t2, a7
	add	a7, t3, a7
	slli	t1, t1, 1
	add	t1, ra, t1
	addi	t3, a3, -576
	add	t1, t1, t3
	sw	t1, 164(sp)                     # 4-byte Folded Spill
	sltiu	t1, t2, 31
	czero.nez	a7, t1, a7
	lw	t5, 232(sp)                     # 4-byte Folded Reload
	andi	s9, t5, 3
	seqz	t1, s9
	and	a0, a7, t1
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	lw	a0, 360(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 7
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	fmv.w.x	fa7, zero
	lui	a0, 2
	addi	a0, a0, 128
	lui	a7, 3
	addi	a7, a7, 128
	addi	t1, a3, -1408
	addi	t2, a3, -1216
	mv	t6, s10
	addi	s10, a3, -320
	slli	a3, s11, 7
	andi	a3, a3, 1536
	sw	a3, 292(sp)                     # 4-byte Folded Spill
	andi	t3, s11, 12
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	add	a3, a3, t6
	sw	t3, 152(sp)                     # 4-byte Folded Spill
	add	a3, a3, t3
	sw	a3, 148(sp)                     # 4-byte Folded Spill
	li	a3, 1023
	sub	a3, a3, s11
	li	t3, 127
	sub	t3, t3, s11
	lui	t4, 524288
	addi	t4, t4, 1
	sw	t4, 80(sp)                      # 4-byte Folded Spill
	lui	t4, 1046528
	fmv.w.x	ft8, t4
	lui	t4, 782336
	fmv.w.x	ft9, t4
	lui	t4, 32769
	addi	t4, t4, -1
	sw	t4, 144(sp)                     # 4-byte Folded Spill
	lui	t4, 208896
	addi	t4, t4, 1
	sw	t4, 140(sp)                     # 4-byte Folded Spill
	lui	t4, 8
	addi	t4, t4, -512
	sw	t4, 252(sp)                     # 4-byte Folded Spill
	li	t4, 31
	slli	t4, t4, 10
	sw	t4, 248(sp)                     # 4-byte Folded Spill
	add	t4, ra, a0
	add	a6, a6, a7
	add	a4, a4, ra
	add	t0, t0, a7
	sw	t0, 136(sp)                     # 4-byte Folded Spill
	add	a4, a4, a7
	sw	a4, 132(sp)                     # 4-byte Folded Spill
	lw	a4, 228(sp)                     # 4-byte Folded Reload
	add	a7, ra, a7
	sw	a7, 44(sp)                      # 4-byte Folded Spill
	add	t0, ra, t1
	add	t2, ra, t2
	addi	a0, s7, 512
	sw	a0, 244(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 4
	addi	a0, a0, 1
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	add	s10, ra, s10
	slli	a3, a3, 1
	srli	a0, t3, 4
	andi	s6, a1, 4
	sw	t2, 128(sp)                     # 4-byte Folded Spill
	add	a1, t2, a1
	sw	a1, 268(sp)                     # 4-byte Folded Spill
	andi	a3, a3, -32
	add	a3, a6, a3
	add	a6, ra, a6
	sw	a6, 124(sp)                     # 4-byte Folded Spill
	sw	t4, 32(sp)                      # 4-byte Folded Spill
	add	a2, t4, a2
	sw	a2, 120(sp)                     # 4-byte Folded Spill
	slli	a1, a0, 5
	add	a1, a5, a1
	addi	a2, a5, 704
	sw	a2, 116(sp)                     # 4-byte Folded Spill
	slli	a2, a0, 6
	slli	a0, a0, 1
	add	a2, s8, a2
	sw	s0, 296(sp)                     # 4-byte Folded Spill
	slli	s0, s0, 1
	sw	s0, 288(sp)                     # 4-byte Folded Spill
	add	a0, s0, a0
	add	a3, a3, ra
	addi	a5, a2, 192
	addi	a1, a1, 736
	sw	a1, 112(sp)                     # 4-byte Folded Spill
	addi	a2, a0, 2
	addi	a6, a3, 32
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 4
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	addi	a0, t5, 512
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	or	ra, s11, t6
	srli	a7, s11, 1
	sw	s11, 20(sp)                     # 4-byte Folded Spill
	addi	s11, s11, -16
	sw	s11, 284(sp)                    # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	lui	s11, 260096
	sw	s1, 220(sp)                     # 4-byte Folded Spill
	srli	t4, s1, 1
	sw	t6, 8(sp)                       # 4-byte Folded Spill
	add	t6, s4, t6
	sw	t6, 96(sp)                      # 4-byte Folded Spill
	addi	a0, s8, 128
	sw	a0, 264(sp)                     # 4-byte Folded Spill
	lw	s2, 36(sp)                      # 4-byte Folded Reload
	mv	t1, s2
	sw	s4, 216(sp)                     # 4-byte Folded Spill
	sw	s8, 172(sp)                     # 4-byte Folded Spill
	sw	s9, 160(sp)                     # 4-byte Folded Spill
	sw	a5, 280(sp)                     # 4-byte Folded Spill
	sw	a6, 108(sp)                     # 4-byte Folded Spill
	sw	ra, 104(sp)                     # 4-byte Folded Spill
.LBB0_7:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_11 Depth 2
                                        #     Child Loop BB0_20 Depth 2
                                        #       Child Loop BB0_21 Depth 3
                                        #     Child Loop BB0_14 Depth 2
                                        #       Child Loop BB0_15 Depth 3
                                        #     Child Loop BB0_86 Depth 2
                                        #     Child Loop BB0_109 Depth 2
                                        #     Child Loop BB0_117 Depth 2
                                        #       Child Loop BB0_118 Depth 3
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, s5
	#NO_APP
	addi	t2, s2, 8
	sltu	a1, t2, a4
	vx_split_n	a0, a1
	beqz	a1, .LBB0_10
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	csrr	a1, 3281
	#NO_APP
	bnez	a1, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_7 Depth=1
	not	a1, s2
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	add	a3, t2, a3
	andi	a1, a1, 8
	slli	a1, a1, 8
	lw	t6, 32(sp)                      # 4-byte Folded Reload
	add	t6, t6, a1
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	lw	a4, 80(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a1, a4
	#NO_APP
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	lw	a4, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a4, a1, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_10:                               # %join_stub244
                                        #   in Loop: Header=BB0_7 Depth=1
	andi	a1, t1, 1
	vx_join	a0
	slli	a0, a1, 11
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	csrr	a1, tmask
	lw	a3, 124(sp)                     # 4-byte Folded Reload
.LBB0_11:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lh	a4, 0(a0)
	addi	a0, a0, 4
	sh	a4, 0(a3)
	addi	a3, a3, 32
	xor	a4, a3, a6
	seqz	a4, a4
	vx_pred_n	a4, a1
	beqz	a4, .LBB0_11
# %bb.12:                               #   in Loop: Header=BB0_7 Depth=1
	sw	t2, 256(sp)                     # 4-byte Folded Spill
	sw	t1, 260(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	#APP
	csrr	s1, tid
	#NO_APP
	srli	s0, s1, 1
	slli	a0, s1, 1
	lw	a4, 148(sp)                     # 4-byte Folded Reload
	add	a4, a4, s0
	andi	a0, a0, 2
	sw	a0, 368(sp)                     # 4-byte Folded Spill
	slli	a3, a4, 8
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	sw	s0, 348(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_17
# %bb.13:                               #   in Loop: Header=BB0_7 Depth=1
	li	a1, 0
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	lw	a4, 76(sp)                      # 4-byte Folded Reload
	add	a3, a4, a3
	lw	a4, 132(sp)                     # 4-byte Folded Reload
	fmv.s	ft7, fa7
	fmv.s	ft6, fa7
	fmv.s	ft5, fa7
	fmv.s	ft4, fa7
	fmv.s	ft3, fa7
	fmv.s	ft2, fa7
	fmv.s	ft1, fa7
	fmv.s	ft0, fa7
.LBB0_14:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_15 Depth 3
	mv	a5, a1
	csrr	a1, tmask
	mv	a6, a4
	mv	t1, s4
	lw	t2, 284(sp)                     # 4-byte Folded Reload
.LBB0_15:                               #   Parent Loop BB0_7 Depth=1
                                        #     Parent Loop BB0_14 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	t3, 0(a6)
	andi	t5, t1, 4
	andi	t6, t1, 3
	addi	t2, t2, 16
	addi	t1, t1, 2
	addi	a6, a6, 32
	or	t5, t5, t4
	or	t6, t6, s6
	slli	t5, t5, 3
	or	t5, t5, t6
	sltiu	t6, t2, 48
	slli	t5, t5, 1
	add	t5, t0, t5
	sh	t3, 0(t5)
	vx_pred	t6, a1
	bnez	t6, .LBB0_15
# %bb.16:                               #   in Loop: Header=BB0_14 Depth=2
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	lw	a1, 368(sp)                     # 4-byte Folded Reload
	or	a1, a5, a1
	slli	a1, a1, 1
	add	a6, a0, a1
	addi	t1, a1, 8
	add	a1, a3, a1
	add	t2, a0, t1
	add	t1, a3, t1
	flw	fs8, 0(a6)
	flw	fs9, 0(t2)
	flw	fs10, 0(a1)
	flw	fs11, 0(t1)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, t0, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	addi	a1, a5, 8
	addi	a4, a4, 128
	li	a6, 120
	bltu	a5, a6, .LBB0_14
	j	.LBB0_50
.LBB0_17:                               #   in Loop: Header=BB0_7 Depth=1
	mv	t5, s2
	lw	a1, 232(sp)                     # 4-byte Folded Reload
	add	t3, a1, a3
	addi	t6, a4, 2
	slli	s0, t6, 8
	fmv.w.x	ft7, zero
	add	s0, a1, s0
	lw	s2, 132(sp)                     # 4-byte Folded Reload
	fmv.s	ft6, ft7
	fmv.s	ft5, ft7
	fmv.s	ft4, ft7
	fmv.s	ft3, ft7
	fmv.s	ft2, ft7
	fmv.s	ft1, ft7
	fmv.s	ft0, ft7
	j	.LBB0_20
.LBB0_18:                               # %join_stub214
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t1
	or	a0, a6, a5
	fmv.w.x	fs11, a0
.LBB0_19:                               # %join_stub215
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	a1
	#APP
	csrr	a0, ng
	#NO_APP
	sub	a1, t0, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	addi	a0, s3, 8
	addi	s2, s2, 128
	li	a1, 120
	bgeu	s3, a1, .LBB0_49
.LBB0_20:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_21 Depth 3
	mv	s3, a0
	csrr	a0, tmask
	mv	a1, s2
	mv	a3, s4
	lw	a5, 284(sp)                     # 4-byte Folded Reload
.LBB0_21:                               #   Parent Loop BB0_7 Depth=1
                                        #     Parent Loop BB0_20 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a6, 0(a1)
	andi	t1, a3, 4
	andi	t2, a3, 3
	addi	a5, a5, 16
	addi	a3, a3, 2
	addi	a1, a1, 32
	or	t1, t1, t4
	or	t2, t2, s6
	slli	t1, t1, 3
	or	t1, t1, t2
	sltiu	t2, a5, 48
	slli	t1, t1, 1
	add	t1, t0, t1
	sh	a6, 0(t1)
	vx_pred	t2, a0
	bnez	t2, .LBB0_21
# %bb.22:                               #   in Loop: Header=BB0_20 Depth=2
	li	a6, 0
	slti	a3, a4, 46
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	lw	a0, 368(sp)                     # 4-byte Folded Reload
	or	a0, s3, a0
	addi	a1, a0, 1
	vx_split_n	a5, a3
	slli	a0, a0, 1
	beqz	a3, .LBB0_25
# %bb.23:                               #   in Loop: Header=BB0_20 Depth=2
	add	a6, t3, a0
	beqz	s9, .LBB0_28
# %bb.24:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	a6, 0(a6)
.LBB0_25:                               #   in Loop: Header=BB0_20 Depth=2
	li	t2, 0
	vx_split_n	t1, a3
	beqz	a3, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_20 Depth=2
	slli	t2, a1, 1
	add	t2, t3, t2
	lh	t2, 0(t2)
	slli	t2, t2, 16
.LBB0_27:                               # %join_stub
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t1
	or	a6, t2, a6
	fmv.w.x	fs8, a6
	j	.LBB0_29
.LBB0_28:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs8, 0(a6)
.LBB0_29:                               # %join_stub218
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	a5
	li	a6, 0
	vx_split_n	a5, a3
	beqz	a3, .LBB0_32
# %bb.30:                               #   in Loop: Header=BB0_20 Depth=2
	add	a6, t3, a0
	beqz	s9, .LBB0_35
# %bb.31:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	a6, 8(a6)
.LBB0_32:                               #   in Loop: Header=BB0_20 Depth=2
	li	t1, 0
	vx_split_n	t2, a3
	beqz	a3, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_20 Depth=2
	add	a3, t3, a0
	lh	t1, 10(a3)
	slli	t1, t1, 16
.LBB0_34:                               # %join_stub212
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t2
	or	a3, t1, a6
	fmv.w.x	fs9, a3
	j	.LBB0_36
.LBB0_35:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs9, 8(a6)
.LBB0_36:                               # %join_stub217
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	a5
	li	a6, 0
	slti	a3, t6, 46
	vx_split_n	a5, a3
	beqz	a3, .LBB0_39
# %bb.37:                               #   in Loop: Header=BB0_20 Depth=2
	add	a6, s0, a0
	beqz	s9, .LBB0_42
# %bb.38:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	a6, 0(a6)
.LBB0_39:                               #   in Loop: Header=BB0_20 Depth=2
	li	t2, 0
	vx_split_n	t1, a3
	beqz	a3, .LBB0_41
# %bb.40:                               #   in Loop: Header=BB0_20 Depth=2
	slli	a1, a1, 1
	add	a1, s0, a1
	lh	t2, 0(a1)
	slli	t2, t2, 16
.LBB0_41:                               # %join_stub213
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t1
	or	a1, t2, a6
	fmv.w.x	fs10, a1
	j	.LBB0_43
.LBB0_42:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs10, 0(a6)
.LBB0_43:                               # %join_stub216
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	a5
	li	a5, 0
	vx_split_n	a1, a3
	beqz	a3, .LBB0_46
# %bb.44:                               #   in Loop: Header=BB0_20 Depth=2
	add	a5, s0, a0
	beqz	s9, .LBB0_48
# %bb.45:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	a5, 8(a5)
.LBB0_46:                               #   in Loop: Header=BB0_20 Depth=2
	li	a6, 0
	vx_split_n	t1, a3
	beqz	a3, .LBB0_18
# %bb.47:                               #   in Loop: Header=BB0_20 Depth=2
	add	a0, s0, a0
	lh	a6, 10(a0)
	slli	a6, a6, 16
	j	.LBB0_18
.LBB0_48:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs11, 8(a5)
	j	.LBB0_19
.LBB0_49:                               # %.loopexit.loopexit188
                                        #   in Loop: Header=BB0_7 Depth=1
	lw	s0, 348(sp)                     # 4-byte Folded Reload
	mv	s2, t5
.LBB0_50:                               # %.loopexit
                                        #   in Loop: Header=BB0_7 Depth=1
	andi	s1, s1, 1
	slli	a0, s0, 5
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	sw	s1, 360(sp)                     # 4-byte Folded Spill
	slli	s1, s1, 2
	sw	s1, 340(sp)                     # 4-byte Folded Spill
	add	a0, a0, s1
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	slt	a1, ra, s2
	vx_split	a0, a1
.Lpcrel_hi0:
	auipc	t6, %pcrel_hi(.LCPI0_0)
	fmv.s	fa5, ft8
	bnez	a1, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa4
.LBB0_52:                               # %join_stub243
                                        #   in Loop: Header=BB0_7 Depth=1
	slli	s0, s0, 3
	sw	s0, 336(sp)                     # 4-byte Folded Spill
	vx_join	a0
	lw	s1, 280(sp)                     # 4-byte Folded Reload
	slt	a1, s2, ra
	vx_split_n	a0, a1
	fmv.s	fa3, ft8
	beqz	a1, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa4, fa3
.LBB0_54:                               # %join_stub242
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a0
	addi	a0, s2, 2
	slt	a1, ra, a0
	vx_split	a0, a1
	fmv.s	fa4, ft8
	bnez	a1, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_56:                               # %join_stub241
                                        #   in Loop: Header=BB0_7 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, s2, 3
	slt	a1, ra, a0
	vx_split	a0, a1
	fmv.s	fa5, ft8
	bnez	a1, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa2
.LBB0_58:                               # %join_stub240
                                        #   in Loop: Header=BB0_7 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s2, 4
	slt	a1, ra, a0
	vx_split	a0, a1
	fmv.s	fa4, ft8
	bnez	a1, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_60:                               # %join_stub239
                                        #   in Loop: Header=BB0_7 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, s2, 5
	slt	a1, ra, a0
	vx_split	a0, a1
	fmv.s	fa3, ft8
	bnez	a1, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa3, fa2
.LBB0_62:                               # %join_stub238
                                        #   in Loop: Header=BB0_7 Depth=1
	fmax.s	fa4, fa5, fa4
	vx_join	a0
	addi	a0, s2, 6
	slt	a1, ra, a0
	vx_split	a0, a1
	fmv.s	fa5, ft8
	bnez	a1, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa2
.LBB0_64:                               # %join_stub237
                                        #   in Loop: Header=BB0_7 Depth=1
	fmax.s	fa4, fa4, fa3
	vx_join	a0
	addi	a0, s2, 7
	slt	a1, ra, a0
	not	a1, a1
	sltiu	a0, a0, 23
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.s	fa3, ft8
	beqz	a1, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa3, fa2
.LBB0_66:                               # %join_stub236
                                        #   in Loop: Header=BB0_7 Depth=1
	sw	s2, 344(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa4, fa5
	vx_join	a0
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 356(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 352(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	ra, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	s2, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	s9, %pcrel_hi(.LCPI0_5)
	fsw	fa5, 0(s8)
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	lw	a0, 276(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	flw	fa4, 0(s8)
.Lpcrel_hi6:
	auipc	s0, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	a4, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	t3, %pcrel_hi(.LCPI0_8)
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(s8)
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	flw	fa5, 0(a0)
	flw	fa4, 0(s8)
.Lpcrel_hi9:
	auipc	s8, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	a1, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	s3, %pcrel_hi(.LCPI0_11)
	fsub.s	fa4, fa5, fa4
	fle.s	a0, fa6, fa4
	fle.s	a3, fa4, fa7
	and	a3, a0, a3
	vx_split_n	a0, a3
	fmv.w.x	fa5, s11
	lui	s4, 1046528
	beqz	a3, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_7 Depth=1
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(ra)
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(s2)
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(s9)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(s0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(a4)
	fmadd.s	fa3, fa4, fa3, ft9
	fcvt.w.s	a3, fa3, rtz
	fcvt.s.w	fa3, a3
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(t3)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(s8)
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(a1)
	fmadd.s	fa0, fa4, ft0, fa0
	flw	ft0, %pcrel_lo(.Lpcrel_hi11)(s3)
	fmadd.s	fa2, fa4, fa0, fa2
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	fmadd.s	fa3, fa4, fa3, ft0
	lui	a5, 258048
	fmv.w.x	fa2, a5
	slli	a3, a3, 23
	add	a3, a3, s11
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	fmv.w.x	fa3, a3
	fmul.s	fa4, fa4, fa3
	j	.LBB0_83
.LBB0_68:                               #   in Loop: Header=BB0_7 Depth=1
	feq.s	a3, fa4, fa4
	xori	a5, a3, 1
	vx_split	a3, a5
	bnez	a5, .LBB0_82
# %bb.69:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a5, 356(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a5)
	lui	a5, 522240
	fmv.w.x	fa3, a5
	flt.s	a6, fa2, fa4
	vx_split	a5, a6
	bnez	a6, .LBB0_81
# %bb.70:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a6, 352(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a6)
	flt.s	t1, fa4, fa3
	vx_split	a6, t1
	fmv.w.x	fa3, zero
	bnez	t1, .LBB0_80
# %bb.71:                               #   in Loop: Header=BB0_7 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(ra)
	lui	t1, 258048
	fmv.w.x	fa3, t1
	fmul.s	fa2, fa4, fa2
	fmv.w.x	fa1, zero
	fle.s	t1, fa1, fa2
	xor	t1, t1, zero
	snez	t2, t1
	vx_split	t1, t2
	fmv.s	fa1, fa3
	bnez	t2, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_7 Depth=1
	fmv.s	fa1, ft9
.LBB0_73:                               #   in Loop: Header=BB0_7 Depth=1
	fadd.s	fa2, fa2, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(s2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(s9)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(s0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(a4)
	fcvt.w.s	t2, fa2, rtz
	fcvt.s.w	fa2, t2
	fmadd.s	fa4, fa2, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t3)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(s8)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(a1)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(s3)
	vx_join	t1
	slti	t1, t2, 128
	xori	t5, t1, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	vx_split_n	t1, t5
	beqz	t5, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_7 Depth=1
	lui	t2, 520192
	fmv.w.x	fa3, t2
	fmul.s	fa4, fa4, fa3
	fadd.s	fa3, fa4, fa4
	j	.LBB0_79
.LBB0_75:                               #   in Loop: Header=BB0_7 Depth=1
	slti	s1, t2, -126
	slli	t5, t2, 23
	vx_split_n	t2, s1
	beqz	s1, .LBB0_77
# %bb.76:                               #   in Loop: Header=BB0_7 Depth=1
	lui	s1, 309248
	add	t5, t5, s1
	fmv.w.x	fa3, t5
	fmul.s	fa4, fa4, fa3
	lui	t5, 210944
	fmv.w.x	fa3, t5
	fmul.s	fa3, fa4, fa3
	lw	s1, 280(sp)                     # 4-byte Folded Reload
	j	.LBB0_78
.LBB0_77:                               #   in Loop: Header=BB0_7 Depth=1
	add	t5, t5, s11
	fmv.w.x	fa3, t5
	fmul.s	fa3, fa4, fa3
	lw	s1, 280(sp)                     # 4-byte Folded Reload
.LBB0_78:                               # %join_stub219
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	t2
.LBB0_79:                               # %join_stub220
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	t1
.LBB0_80:                               # %join_stub221
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a6
.LBB0_81:                               # %join_stub222
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a5
	fmv.s	fa4, fa3
.LBB0_82:                               # %join_stub223
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a3
.LBB0_83:                               # %join_stub235
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a0
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	fsw	fa4, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	lw	a3, 344(sp)                     # 4-byte Folded Reload
	or	a0, a3, a0
	csrr	a3, tmask
	lw	a5, 96(sp)                      # 4-byte Folded Reload
	lw	a6, 168(sp)                     # 4-byte Folded Reload
	lw	t1, 264(sp)                     # 4-byte Folded Reload
	j	.LBB0_86
.LBB0_84:                               #   in Loop: Header=BB0_86 Depth=2
	lui	t5, 782336
	fmv.w.x	fa3, t5
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(ra)
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(s2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(s9)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(s0)
	fmadd.s	fa3, fa4, fa2, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(a4)
	fcvt.w.s	t5, fa3, rtz
	fcvt.s.w	fa3, t5
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t3)
	fmadd.s	fa4, fa3, fa0, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(s8)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(a1)
	fmadd.s	fa2, fa4, fa2, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi11)(s3)
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa0
	fmadd.s	fa3, fa4, fa3, ft0
	lui	s11, 258048
	fmv.w.x	fa2, s11
	lui	s11, 260096
	slli	t5, t5, 23
	add	t5, t5, s11
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	fmv.w.x	fa3, t5
	fmul.s	fa4, fa4, fa3
.LBB0_85:                               # %join_stub233
                                        #   in Loop: Header=BB0_86 Depth=2
	vx_join	t2
	fsw	fa4, 0(t1)
	addi	t1, t1, 64
	addi	a6, a6, 8
	addi	a5, a5, 2
	xor	t2, t1, s1
	seqz	t2, t2
	vx_pred_n	t2, a3
	bnez	t2, .LBB0_104
.LBB0_86:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	t2, a0, 23
	slt	t5, a5, a0
	xori	t5, t5, 1
	and	t5, t2, t5
	vx_split_n	t2, t5
	fmv.w.x	fa4, s4
	beqz	t5, .LBB0_88
# %bb.87:                               #   in Loop: Header=BB0_86 Depth=2
	flw	fa4, -768(t1)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa3
.LBB0_88:                               # %join_stub234
                                        #   in Loop: Header=BB0_86 Depth=2
	vx_join	t2
	flw	fa3, 0(a6)
	fsub.s	fa4, fa4, fa3
	fmv.w.x	fa3, zero
	fle.s	t2, fa6, fa4
	fle.s	t5, fa4, fa3
	and	t5, t2, t5
	vx_split	t2, t5
	bnez	t5, .LBB0_84
# %bb.89:                               #   in Loop: Header=BB0_86 Depth=2
	feq.s	t5, fa4, fa4
	xori	s1, t5, 1
	vx_split	t5, s1
	bnez	s1, .LBB0_103
# %bb.90:                               #   in Loop: Header=BB0_86 Depth=2
	lw	s1, 356(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(s1)
	flt.s	s4, fa2, fa4
	vx_split	s1, s4
	lui	s11, 522240
	fmv.w.x	fa2, s11
	bnez	s4, .LBB0_102
# %bb.91:                               #   in Loop: Header=BB0_86 Depth=2
	lw	s4, 352(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(s4)
	flt.s	s5, fa4, fa2
	vx_split	s4, s5
	bnez	s5, .LBB0_101
# %bb.92:                               #   in Loop: Header=BB0_86 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(ra)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	s5, fa1, fa2
	lui	s7, 258048
	fmv.w.x	fa3, s7
	xor	s5, s5, zero
	snez	s7, s5
	vx_split	s5, s7
	fmv.s	fa1, fa3
	bnez	s7, .LBB0_94
# %bb.93:                               #   in Loop: Header=BB0_86 Depth=2
	lui	s7, 782336
	fmv.w.x	fa1, s7
.LBB0_94:                               #   in Loop: Header=BB0_86 Depth=2
	fadd.s	fa2, fa2, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(s2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(s9)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(s0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(a4)
	fcvt.w.s	s7, fa2, rtz
	fcvt.s.w	fa2, s7
	fmadd.s	fa4, fa2, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t3)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(s8)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(a1)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(s3)
	vx_join	s5
	slti	s5, s7, 128
	xori	s5, s5, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	vx_split_n	s11, s5
	sw	s11, 332(sp)                    # 4-byte Folded Spill
	beqz	s5, .LBB0_96
# %bb.95:                               #   in Loop: Header=BB0_86 Depth=2
	lui	s5, 520192
	fmv.w.x	fa3, s5
	fmul.s	fa4, fa4, fa3
	fadd.s	fa3, fa4, fa4
	lw	s7, 300(sp)                     # 4-byte Folded Reload
	j	.LBB0_100
.LBB0_96:                               #   in Loop: Header=BB0_86 Depth=2
	slti	s5, s7, -126
	slli	s7, s7, 23
	vx_split_n	s11, s5
	beqz	s5, .LBB0_98
# %bb.97:                               #   in Loop: Header=BB0_86 Depth=2
	lui	s5, 309248
	add	s7, s7, s5
	fmv.w.x	fa3, s7
	fmul.s	fa4, fa4, fa3
	lui	s5, 210944
	fmv.w.x	fa3, s5
	fmul.s	fa3, fa4, fa3
	j	.LBB0_99
.LBB0_98:                               #   in Loop: Header=BB0_86 Depth=2
	lui	s5, 260096
	add	s7, s7, s5
	fmv.w.x	fa3, s7
	fmul.s	fa3, fa4, fa3
.LBB0_99:                               # %join_stub224
                                        #   in Loop: Header=BB0_86 Depth=2
	vx_join	s11
	lw	s7, 300(sp)                     # 4-byte Folded Reload
.LBB0_100:                              # %join_stub225
                                        #   in Loop: Header=BB0_86 Depth=2
	lw	s5, 332(sp)                     # 4-byte Folded Reload
	vx_join	s5
.LBB0_101:                              # %join_stub226
                                        #   in Loop: Header=BB0_86 Depth=2
	vx_join	s4
	fmv.s	fa2, fa3
	lw	s5, 364(sp)                     # 4-byte Folded Reload
.LBB0_102:                              # %join_stub227
                                        #   in Loop: Header=BB0_86 Depth=2
	vx_join	s1
	fmv.s	fa4, fa2
	lui	s4, 1046528
.LBB0_103:                              # %join_stub228
                                        #   in Loop: Header=BB0_86 Depth=2
	vx_join	t5
	lw	s1, 280(sp)                     # 4-byte Folded Reload
	j	.LBB0_85
.LBB0_104:                              #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 208(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	#APP
	csrr	a0, 3281
	#NO_APP
	bnez	a0, .LBB0_106
# %bb.105:                              #   in Loop: Header=BB0_7 Depth=1
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	lw	a1, 344(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	lw	a3, 244(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a3, a1
	#NO_APP
	lw	t6, 44(sp)                      # 4-byte Folded Reload
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	lw	a3, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_106:                              #   in Loop: Header=BB0_7 Depth=1
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, s5
	#NO_APP
	csrr	a0, tmask
	lw	a1, 264(sp)                     # 4-byte Folded Reload
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	lw	t6, 144(sp)                     # 4-byte Folded Reload
	lw	s0, 140(sp)                     # 4-byte Folded Reload
	lw	s1, 112(sp)                     # 4-byte Folded Reload
	lui	s2, 817152
	li	s3, 126
	lui	s4, 2048
	li	s8, 125
	li	s9, -1
	j	.LBB0_109
.LBB0_107:                              #   in Loop: Header=BB0_109 Depth=2
	slli	a6, t2, 18
	srli	a6, a6, 31
	add	t2, t2, t6
	add	a6, t2, a6
	srli	a6, a6, 13
	or	a4, a6, a4
.LBB0_108:                              # %join_stub232
                                        #   in Loop: Header=BB0_109 Depth=2
	vx_join	a5
	sh	a4, 0(a3)
	addi	a3, a3, 32
	addi	a1, a1, 64
	xor	a4, a3, s1
	seqz	a4, a4
	vx_pred_n	a4, a0
	bnez	a4, .LBB0_116
.LBB0_109:                              #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 0(a1)
	slli	a5, a4, 1
	srli	a4, a4, 31
	srli	t2, a5, 1
	slli	a4, a4, 15
	add	a5, t2, s2
	srli	a5, a5, 24
	sltiu	a6, a5, 15
	vx_split	a5, a6
	bnez	a6, .LBB0_107
# %bb.110:                              #   in Loop: Header=BB0_109 Depth=2
	sltu	t1, t2, s0
	vx_split	a6, t1
	bnez	t1, .LBB0_115
# %bb.111:                              #   in Loop: Header=BB0_109 Depth=2
	srli	t3, t2, 23
	sltiu	t5, t3, 113
	vx_split_n	t1, t5
	beqz	t5, .LBB0_113
# %bb.112:                              #   in Loop: Header=BB0_109 Depth=2
	sub	t5, s3, t3
	slli	t2, t2, 9
	sub	t3, s8, t3
	srli	t2, t2, 9
	sll	t3, s9, t3
	or	t2, t2, s4
	not	t3, t3
	add	t3, t2, t3
	srl	t2, t2, t5
	andi	t2, t2, 1
	add	t2, t3, t2
	srl	t2, t2, t5
	or	a4, t2, a4
	j	.LBB0_114
.LBB0_113:                              #   in Loop: Header=BB0_109 Depth=2
	lui	t3, 522240
	sltu	t3, t3, t2
	slli	t2, t2, 10
	srli	t2, t2, 23
	lw	t5, 252(sp)                     # 4-byte Folded Reload
	or	t2, t2, t5
	czero.eqz	t2, t2, t3
	lw	t5, 248(sp)                     # 4-byte Folded Reload
	czero.nez	t3, t5, t3
	or	a4, t3, a4
	or	a4, t2, a4
.LBB0_114:                              # %join_stub229
                                        #   in Loop: Header=BB0_109 Depth=2
	vx_join	t1
.LBB0_115:                              # %join_stub230
                                        #   in Loop: Header=BB0_109 Depth=2
	vx_join	a6
	j	.LBB0_108
.LBB0_116:                              #   in Loop: Header=BB0_7 Depth=1
	li	a1, 0
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	lw	a6, 348(sp)                     # 4-byte Folded Reload
	add	a0, a6, a0
	lw	s11, 368(sp)                    # 4-byte Folded Reload
	slli	a3, s11, 1
	lw	t1, 336(sp)                     # 4-byte Folded Reload
	slli	a4, t1, 1
	or	a5, t1, s11
	add	s11, t1, s11
	slli	a6, a6, 9
	lw	t3, 164(sp)                     # 4-byte Folded Reload
	add	a3, t3, a3
	slli	a5, a5, 1
	slli	t6, s11, 1
	lw	t2, 236(sp)                     # 4-byte Folded Reload
	add	a6, t2, a6
	slli	s2, a0, 9
	slli	t1, a0, 2
	addi	a0, a0, 2
	add	a3, a3, a4
	sw	a3, 368(sp)                     # 4-byte Folded Spill
	add	a5, t3, a5
	sw	a5, 356(sp)                     # 4-byte Folded Spill
	add	t6, t6, t3
	lw	a3, 340(sp)                     # 4-byte Folded Reload
	add	a3, a6, a3
	sw	a3, 352(sp)                     # 4-byte Folded Spill
	add	s2, t2, s2
	lw	a3, 128(sp)                     # 4-byte Folded Reload
	add	t1, a3, t1
	sw	t1, 348(sp)                     # 4-byte Folded Spill
	slli	s8, a0, 9
	slli	a0, a0, 2
	add	s8, t2, s8
	add	a0, a3, a0
	sw	a0, 344(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 8
	sw	a0, 340(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 16
	sw	a0, 336(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 24
	sw	a0, 332(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 32
	sw	a0, 328(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 40
	sw	a0, 324(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 48
	sw	a0, 320(sp)                     # 4-byte Folded Spill
	addi	a0, s2, 56
	sw	a0, 316(sp)                     # 4-byte Folded Spill
	addi	a0, s8, 8
	sw	a0, 312(sp)                     # 4-byte Folded Spill
	addi	a0, s8, 16
	sw	a0, 308(sp)                     # 4-byte Folded Spill
	addi	a0, s8, 24
	sw	a0, 304(sp)                     # 4-byte Folded Spill
	addi	ra, s8, 32
	addi	s4, s8, 40
	addi	t2, s8, 48
	addi	a4, s8, 56
	lw	t3, 136(sp)                     # 4-byte Folded Reload
.LBB0_117:                              #   Parent Loop BB0_7 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_118 Depth 3
	mv	s0, a1
	lw	a1, 360(sp)                     # 4-byte Folded Reload
	or	a1, s0, a1
	lw	a0, 348(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 344(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	slli	a1, a1, 2
	add	s3, s2, a1
	add	s9, s8, a1
	lw	s11, 340(sp)                    # 4-byte Folded Reload
	add	s11, s11, a1
	lw	a3, 312(sp)                     # 4-byte Folded Reload
	add	a3, a3, a1
	lw	t5, 336(sp)                     # 4-byte Folded Reload
	add	t5, t5, a1
	lw	s7, 308(sp)                     # 4-byte Folded Reload
	add	s7, s7, a1
	lw	s5, 332(sp)                     # 4-byte Folded Reload
	add	s5, s5, a1
	lw	a5, 304(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a6, 328(sp)                     # 4-byte Folded Reload
	add	a6, a6, a1
	add	s1, ra, a1
	lw	a0, 324(sp)                     # 4-byte Folded Reload
	add	a0, a0, a1
	add	t1, s4, a1
	flw	fa3, 0(s3)
	flw	fa2, 0(s9)
	flw	fa1, 0(s11)
	flw	fa0, 0(a3)
	lw	a3, 320(sp)                     # 4-byte Folded Reload
	add	a3, a3, a1
	flw	ft4, 0(t5)
	flw	ft5, 0(s7)
	flw	ft6, 0(s5)
	flw	ft7, 0(a5)
	add	a5, t2, a1
	flw	ft11, 0(a6)
	flw	fs1, 0(s1)
	flw	fs2, 0(a0)
	flw	fs3, 0(t1)
	lw	a0, 316(sp)                     # 4-byte Folded Reload
	add	a0, a0, a1
	add	a1, a4, a1
	flw	fs4, 0(a3)
	flw	fs5, 0(a5)
	flw	fs6, 0(a0)
	flw	ft10, 0(a1)
	csrr	a1, tmask
	mv	s3, t3
	lw	s9, 296(sp)                     # 4-byte Folded Reload
	lw	s11, 288(sp)                    # 4-byte Folded Reload
.LBB0_118:                              #   Parent Loop BB0_7 Depth=1
                                        #     Parent Loop BB0_117 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a0, 0(s3)
	andi	a3, s9, 3
	andi	a5, s11, 8
	addi	s11, s11, 2
	addi	s9, s9, 1
	addi	s3, s3, 256
	or	a5, a5, a7
	or	a3, a3, s6
	slli	a5, a5, 3
	or	a3, a5, a3
	xor	a5, s11, a2
	seqz	a5, a5
	slli	a3, a3, 1
	add	a3, s10, a3
	sh	a0, 0(a3)
	vx_pred_n	a5, a1
	beqz	a5, .LBB0_118
# %bb.119:                              #   in Loop: Header=BB0_117 Depth=2
	fmul.s	ft0, fa3, fa4
	fmul.s	ft1, fa2, fa5
	fmul.s	ft2, fa4, fa1
	fmul.s	ft3, fa5, fa0
	fmul.s	ft4, fa4, ft4
	fmul.s	ft5, fa5, ft5
	fmul.s	ft6, fa4, ft6
	fmul.s	ft7, fa5, ft7
	fmul.s	fs0, fa4, ft11
	fmul.s	fs1, fa5, fs1
	fmul.s	fa0, fa4, fs2
	fmul.s	fa1, fa5, fs3
	fmul.s	fa2, fa4, fs4
	fmul.s	fa3, fa5, fs5
	fmul.s	fa4, fa4, fs6
	lw	s7, 300(sp)                     # 4-byte Folded Reload
	lw	s5, 364(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	lw	a0, 368(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 356(sp)                     # 4-byte Folded Reload
	flw	fs9, 8(a0)
	flw	fs10, 32(t6)
	flw	fs11, 40(t6)
	#APP
	csrr	a0, ng
	#NO_APP
	fmul.s	fa5, fa5, ft10
	lw	a1, 292(sp)                     # 4-byte Folded Reload
	or	a1, s0, a1
	slli	s3, a1, 2
	sub	a1, s10, a0
	lw	a0, 352(sp)                     # 4-byte Folded Reload
	add	s3, a0, s3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	fsw	ft0, 0(s3)
	fsw	ft2, 8(s3)
	fsw	ft4, 16(s3)
	fsw	ft6, 24(s3)
	fsw	ft1, 1024(s3)
	fsw	ft3, 1032(s3)
	fsw	ft5, 1040(s3)
	fsw	ft7, 1048(s3)
	fsw	fs0, 32(s3)
	fsw	fa0, 40(s3)
	fsw	fa2, 48(s3)
	fsw	fa4, 56(s3)
	fsw	fs1, 1056(s3)
	fsw	fa1, 1064(s3)
	fsw	fa3, 1072(s3)
	fsw	fa5, 1080(s3)
	addi	a1, s0, 16
	addi	t3, t3, 32
	li	a0, 112
	bltu	s0, a0, .LBB0_117
# %bb.120:                              #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a3, 176(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	lw	s8, 172(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(s8)
	lw	a0, 276(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	flw	fa5, 0(a3)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	lw	t1, 260(sp)                     # 4-byte Folded Reload
	addi	t1, t1, 1
	lw	a4, 228(sp)                     # 4-byte Folded Reload
	lw	s2, 256(sp)                     # 4-byte Folded Reload
	slt	a0, s2, a4
	xori	a0, a0, 1
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	vx_pred_n	a0, a1
	lw	s4, 216(sp)                     # 4-byte Folded Reload
	lw	s9, 160(sp)                     # 4-byte Folded Reload
	lw	a6, 108(sp)                     # 4-byte Folded Reload
	lw	ra, 104(sp)                     # 4-byte Folded Reload
	lui	s11, 260096
	beqz	a0, .LBB0_7
# %bb.121:                              # %.loopexit18.loopexit
	lw	t2, 24(sp)                      # 4-byte Folded Reload
	lw	t4, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	t5, 12(sp)                      # 4-byte Folded Reload
	lw	s10, 8(sp)                      # 4-byte Folded Reload
	lw	a7, 92(sp)                      # 4-byte Folded Reload
	lw	a6, 72(sp)                      # 4-byte Folded Reload
	j	.LBB0_123
.LBB0_122:
	slli	a6, a0, 7
.LBB0_123:                              # %.loopexit18
	csrr	a0, tmask
	j	.LBB0_125
.LBB0_124:                              # %join_stub231
                                        #   in Loop: Header=BB0_125 Depth=1
	vx_join	a1
	sltiu	a1, t4, 2032
	addi	t4, t4, 16
	addi	t3, t3, 64
	xori	a1, a1, 1
	vx_pred_n	a1, a0
	bnez	a1, .LBB0_127
.LBB0_125:                              # =>This Inner Loop Header: Depth=1
	srli	a3, t4, 7
	andi	a1, t4, 127
	or	a4, a3, s10
	or	a2, a1, a6
	slti	a1, a4, 23
	slti	a5, a2, 128
	and	a5, a1, a5
	vx_split_n	a1, a5
	beqz	a5, .LBB0_124
# %bb.126:                              #   in Loop: Header=BB0_125 Depth=1
	slli	a3, a3, 2
	add	a4, a4, a7
	add	a3, t5, a3
	slli	a4, a4, 9
	flw	fa5, 0(t3)
	flw	fa4, 0(a3)
	add	a4, t2, a4
	slli	a2, a2, 2
	add	a2, a4, a2
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a2)
	j	.LBB0_124
.LBB0_127:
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
