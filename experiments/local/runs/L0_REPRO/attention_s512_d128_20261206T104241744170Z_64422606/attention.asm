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
	addi	sp, sp, -512
	sw	ra, 508(sp)                     # 4-byte Folded Spill
	sw	a0, 328(sp)
	lw	a2, 0(a0)
	lw	a1, 8(a0)
	lw	a3, 16(a0)
	lw	t2, 24(a0)
	sw	a2, 324(sp)
	sw	a1, 320(sp)
	sw	a3, 316(sp)
	sw	t2, 312(sp)
	#APP
	csrr	a6, 3286
	#NO_APP
	sw	a6, 308(sp)
	#APP
	csrr	t4, 3287
	#NO_APP
	sw	t4, 304(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	sw	a0, 300(sp)
	#APP
	csrr	t5, 3283
	#NO_APP
	#APP
	csrr	a3, 3295
	#NO_APP
	li	a4, 2047
	slli	a1, t5, 2
	sub	a5, a4, t5
	add	a4, a3, a1
	srli	a5, a5, 4
	add	a7, a1, a3
	slli	a5, a5, 6
	add	a5, a5, a7
	addi	a5, a5, 64
	csrr	a7, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	addi	a4, a4, 64
	xor	t0, a4, a5
	seqz	t0, t0
	vx_pred_n	t0, a7
	beqz	t0, .LBB0_1
# %bb.2:
	#APP
	csrr	t0, 3280
	#NO_APP
	#APP
	csrr	t1, 3282
	#NO_APP
	add	a7, a3, a1
	lui	a4, 2
	lui	a5, 1046528
	add	t6, a7, a4
	addi	a4, a4, 64
	add	t3, a3, a4
	add	a4, t3, a1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	sw	t6, 284(sp)                     # 4-byte Folded Spill
	sw	a5, 0(t6)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	sw	a4, 220(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	slli	s2, a6, 4
	addi	a5, s2, 16
	bgtz	a5, .LBB0_3
	j	.LBB0_113
.LBB0_3:
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	sw	t2, 20(sp)                      # 4-byte Folded Spill
	sw	a7, 24(sp)                      # 4-byte Folded Spill
	addi	t2, t0, 256
	slti	a7, a5, 512
	li	a4, 512
	#APP
	csrr	t3, 3281
	#NO_APP
	czero.nez	a4, a4, a7
	czero.eqz	a5, a5, a7
	slli	s0, t4, 9
	sw	t2, 236(sp)                     # 4-byte Folded Spill
	slli	t2, t2, 4
	sw	t2, 36(sp)                      # 4-byte Folded Spill
	sw	t3, 244(sp)                     # 4-byte Folded Spill
	bnez	t3, .LBB0_5
# %bb.4:
	li	a7, 0
	lui	t2, 2
	lui	t3, 524288
	addi	t6, t2, 128
	addi	t3, t3, 1
	add	t6, a3, t6
	lw	t2, 236(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, t2, t2, t3
	#NO_APP
	lw	t2, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, t2, a7, s0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_5:                                # %._crit_edge
	sw	zero, 40(sp)                    # 4-byte Folded Spill
	or	a4, a5, a4
	sw	a4, 224(sp)                     # 4-byte Folded Spill
	lui	a5, 3
	srli	a7, a6, 28
	srli	t2, t4, 23
	add	a4, s0, s2
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	slli	t3, t4, 17
	slli	t4, a6, 12
	slli	a6, t5, 5
	mv	ra, t5
	lui	t5, 797408
	add	a7, t2, a7
	sw	s0, 108(sp)                     # 4-byte Folded Spill
	sltu	t2, a4, s0
	add	t3, t3, t4
	add	t4, a3, a6
	addi	t6, a5, 132
	addi	s0, a5, 136
	addi	s1, a5, 140
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	addi	s2, a5, 144
	addi	s3, a5, 148
	addi	s4, a5, 152
	addi	s5, a5, 156
	addi	s6, a5, 768
	addi	s7, a5, 772
	addi	s8, a5, 776
	addi	s9, a5, 780
	addi	s10, a5, 784
	addi	s11, a5, 788
	fmv.w.x	fa6, t5
	addi	t5, a5, 792
	add	a7, a7, t2
	addi	t2, a5, 796
	add	t6, t4, t6
	sw	t6, 112(sp)                     # 4-byte Folded Spill
	add	s0, t4, s0
	sw	s0, 76(sp)                      # 4-byte Folded Spill
	add	s1, t4, s1
	sw	s1, 72(sp)                      # 4-byte Folded Spill
	add	s2, t4, s2
	sw	s2, 68(sp)                      # 4-byte Folded Spill
	add	s3, t4, s3
	sw	s3, 64(sp)                      # 4-byte Folded Spill
	add	s4, t4, s4
	sw	s4, 60(sp)                      # 4-byte Folded Spill
	add	s5, t4, s5
	sw	s5, 56(sp)                      # 4-byte Folded Spill
	add	s6, t4, s6
	sw	s6, 216(sp)                     # 4-byte Folded Spill
	add	s7, t4, s7
	sw	s7, 212(sp)                     # 4-byte Folded Spill
	add	s8, t4, s8
	sw	s8, 208(sp)                     # 4-byte Folded Spill
	lui	s3, 1
	add	s9, t4, s9
	sw	s9, 204(sp)                     # 4-byte Folded Spill
	add	s10, t4, s10
	sw	s10, 200(sp)                    # 4-byte Folded Spill
	add	s11, t4, s11
	sw	s11, 196(sp)                    # 4-byte Folded Spill
	add	t5, t4, t5
	sw	t5, 192(sp)                     # 4-byte Folded Spill
	add	t2, t4, t2
	sw	t2, 188(sp)                     # 4-byte Folded Spill
	addi	t2, s3, -15
	sltu	t2, a4, t2
	czero.nez	a7, t2, a7
	slli	t2, ra, 3
	andi	t2, t2, 96
	addi	t4, a5, 128
	add	t4, a3, t4
	slli	t5, t2, 2
	add	t5, t4, t5
	sw	t5, 184(sp)                     # 4-byte Folded Spill
	add	a6, t4, a6
	sw	a6, 52(sp)                      # 4-byte Folded Spill
	slli	t2, t2, 1
	lui	a6, 4
	slli	t4, ra, 1
	addi	t5, a6, -704
	add	t4, t4, t5
	add	t2, a3, t2
	add	t2, t2, t5
	sw	t2, 180(sp)                     # 4-byte Folded Spill
	slli	t2, ra, 28
	srli	t2, t2, 30
	slli	t5, t2, 10
	or	t5, t3, t5
	add	t3, t3, a2
	andi	t3, t3, 3
	seqz	t3, t3
	and	a7, a7, t3
	sw	a7, 176(sp)                     # 4-byte Folded Spill
	lui	a7, 2
	addi	a7, a7, 128
	addi	t3, a5, 704
	addi	t6, a5, 1344
	addi	s0, a5, 640
	addi	a5, a5, 1280
	addi	a6, a6, -448
	li	s1, 127
	sub	s1, s1, ra
	add	a7, a3, a7
	sw	a7, 232(sp)                     # 4-byte Folded Spill
	add	t3, a3, t3
	add	t6, a3, t6
	sw	t6, 48(sp)                      # 4-byte Folded Spill
	add	a7, a3, a1
	add	a5, a7, a5
	sw	a5, 280(sp)                     # 4-byte Folded Spill
	add	a6, a7, a6
	sw	a6, 168(sp)                     # 4-byte Folded Spill
	add	s8, a7, s0
	add	s0, a3, s0
	slli	t2, t2, 11
	srli	s1, s1, 4
	slli	a5, s1, 5
	add	a5, t4, a5
	add	t4, a3, t4
	sw	t4, 160(sp)                     # 4-byte Folded Spill
	add	t2, t2, a3
	add	a3, a5, a3
	lw	a5, 224(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 7
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	add	a6, a2, t5
	andi	s2, a2, 3
	fmv.w.x	fa7, zero
	andi	a0, ra, 12
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	or	a0, a4, a0
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	srli	a0, ra, 3
	slli	a2, a0, 2
	lw	a7, 32(sp)                      # 4-byte Folded Reload
	add	a0, a0, a7
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	lui	a0, 524288
	addi	a0, a0, 1
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	lui	a0, 1046528
	fmv.w.x	ft8, a0
	lui	a0, 782336
	fmv.w.x	ft9, a0
	lui	a0, 258048
	fmv.w.x	ft10, a0
	lui	a0, 32769
	addi	a0, a0, -1
	lui	a4, 208896
	addi	s4, a4, 1
	lui	a4, 8
	addi	a4, a4, -512
	sw	a4, 252(sp)                     # 4-byte Folded Spill
	li	a4, 31
	slli	a4, a4, 10
	sw	a4, 248(sp)                     # 4-byte Folded Spill
	addi	a4, t0, 512
	sw	a4, 240(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 4
	addi	a4, a4, 1
	sw	a4, 44(sp)                      # 4-byte Folded Spill
	slli	s1, s1, 6
	add	s1, s1, a1
	sw	t3, 172(sp)                     # 4-byte Folded Spill
	add	s10, t3, a1
	add	a1, s0, a1
	add	a2, s0, a2
	sw	a2, 140(sp)                     # 4-byte Folded Spill
	add	s1, s0, s1
	addi	a2, s0, 704
	sw	a2, 136(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 128
	sw	a1, 276(sp)                     # 4-byte Folded Spill
	addi	a1, t2, 1024
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	addi	t5, s1, 192
	addi	s6, a3, 32
	andi	a1, ra, 7
	sw	a1, 128(sp)                     # 4-byte Folded Spill
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	or	s5, ra, a7
	csrr	a1, tmask
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	lui	s9, 4096
	li	ra, 120
	lui	t3, 260096
	sw	a6, 100(sp)                     # 4-byte Folded Spill
	addi	a1, a6, 520
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	lw	t2, 40(sp)                      # 4-byte Folded Reload
	mv	a6, t2
	sw	s8, 164(sp)                     # 4-byte Folded Spill
	sw	s4, 148(sp)                     # 4-byte Folded Spill
	sw	s10, 144(sp)                    # 4-byte Folded Spill
	sw	s5, 124(sp)                     # 4-byte Folded Spill
	sw	a0, 116(sp)                     # 4-byte Folded Spill
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_15 Depth 2
                                        #     Child Loop BB0_11 Depth 2
                                        #     Child Loop BB0_79 Depth 2
                                        #     Child Loop BB0_102 Depth 2
                                        #     Child Loop BB0_110 Depth 2
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t1
	#NO_APP
	addi	a7, t2, 8
	sltu	a2, a7, a5
	vx_split_n	a1, a2
	beqz	a2, .LBB0_9
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 244(sp)                     # 4-byte Folded Reload
	bnez	a2, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_6 Depth=1
	not	a2, t2
	lw	a3, 108(sp)                     # 4-byte Folded Reload
	add	a3, a7, a3
	andi	a2, a2, 8
	slli	a2, a2, 8
	lw	t6, 232(sp)                     # 4-byte Folded Reload
	add	t6, t6, a2
	lw	a2, 236(sp)                     # 4-byte Folded Reload
	lw	a4, 104(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, a2, a4
	#NO_APP
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	lw	a4, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a4, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_9:                                # %join_stub277
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a5, a6, 31
	srli	a5, a5, 20
	vx_join	a1
	sw	a7, 268(sp)                     # 4-byte Folded Spill
	sw	a6, 272(sp)                     # 4-byte Folded Spill
	#APP
	csrr	s11, tid
	#NO_APP
	#APP
	csrr	a1, ng
	#NO_APP
	srli	a0, s11, 1
	andi	a3, s11, 1
	slli	a4, a0, 8
	lw	a2, 176(sp)                     # 4-byte Folded Reload
	sw	a0, 292(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_12
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 232(sp)                     # 4-byte Folded Reload
	add	a2, a2, a5
	sub	a2, a2, a1
	slli	a1, a3, 2
	or	a1, a4, a1
	lw	a6, 92(sp)                      # 4-byte Folded Reload
	add	a6, a6, a1
	li	a7, -8
	fmv.s	ft0, fa7
	fmv.s	ft1, fa7
	fmv.s	ft2, fa7
	fmv.s	ft3, fa7
	fmv.s	ft4, fa7
	fmv.s	ft5, fa7
	fmv.s	ft6, fa7
	fmv.s	ft7, fa7
.LBB0_11:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -520(a6)
	flw	fs9, -512(a6)
	flw	fs10, -8(a6)
	flw	fs11, 0(a6)
	or	a1, a2, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	addi	a7, a7, 8
	addi	a2, a2, 16
	addi	a6, a6, 16
	bltu	a7, ra, .LBB0_11
	j	.LBB0_43
.LBB0_12:                               #   in Loop: Header=BB0_6 Depth=1
	mv	s7, t2
	lw	a6, 96(sp)                      # 4-byte Folded Reload
	add	a6, a6, a0
	lw	a7, 232(sp)                     # 4-byte Folded Reload
	add	a5, a7, a5
	slli	t3, a3, 2
	fmv.w.x	ft0, zero
	sub	a7, a5, a1
	addi	t2, a6, 2
	or	t4, a4, t3
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	add	t4, a1, t4
	li	t6, -8
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
	j	.LBB0_15
.LBB0_13:                               # %join_stub247
                                        #   in Loop: Header=BB0_15 Depth=2
	vx_join	s1
	or	a5, s0, a5
	fmv.w.x	fs11, a5
.LBB0_14:                               # %join_stub248
                                        #   in Loop: Header=BB0_15 Depth=2
	vx_join	t3
	add	a1, a7, a2
	or	a1, a1, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	addi	t6, t6, 8
	addi	a2, a2, 16
	bgeu	t6, ra, .LBB0_42
.LBB0_15:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s1, 0
	slt	a4, a6, s3
	vx_split_n	t3, a4
	add	a1, t4, a2
	beqz	a4, .LBB0_18
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=2
	beqz	s2, .LBB0_21
# %bb.17:                               #   in Loop: Header=BB0_15 Depth=2
	lhu	s1, 0(a1)
.LBB0_18:                               #   in Loop: Header=BB0_15 Depth=2
	li	a5, 0
	vx_split_n	s0, a4
	beqz	a4, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_15 Depth=2
	lh	a5, 2(a1)
	slli	a5, a5, 16
.LBB0_20:                               # %join_stub
                                        #   in Loop: Header=BB0_15 Depth=2
	vx_join	s0
	or	a5, a5, s1
	fmv.w.x	fs8, a5
	j	.LBB0_22
.LBB0_21:                               #   in Loop: Header=BB0_15 Depth=2
	flw	fs8, 0(a1)
.LBB0_22:                               # %join_stub251
                                        #   in Loop: Header=BB0_15 Depth=2
	vx_join	t3
	li	a5, 0
	vx_split_n	t3, a4
	beqz	a4, .LBB0_25
# %bb.23:                               #   in Loop: Header=BB0_15 Depth=2
	beqz	s2, .LBB0_28
# %bb.24:                               #   in Loop: Header=BB0_15 Depth=2
	lhu	a5, 8(a1)
.LBB0_25:                               #   in Loop: Header=BB0_15 Depth=2
	li	s0, 0
	vx_split_n	s1, a4
	beqz	a4, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_15 Depth=2
	lh	s0, 10(a1)
	slli	s0, s0, 16
.LBB0_27:                               # %join_stub245
                                        #   in Loop: Header=BB0_15 Depth=2
	vx_join	s1
	or	a5, s0, a5
	fmv.w.x	fs9, a5
	j	.LBB0_29
.LBB0_28:                               #   in Loop: Header=BB0_15 Depth=2
	flw	fs9, 8(a1)
.LBB0_29:                               # %join_stub250
                                        #   in Loop: Header=BB0_15 Depth=2
	vx_join	t3
	li	a5, 0
	slt	a4, t2, s3
	vx_split_n	t3, a4
	beqz	a4, .LBB0_32
# %bb.30:                               #   in Loop: Header=BB0_15 Depth=2
	beqz	s2, .LBB0_35
# %bb.31:                               #   in Loop: Header=BB0_15 Depth=2
	lhu	a5, 512(a1)
.LBB0_32:                               #   in Loop: Header=BB0_15 Depth=2
	li	s0, 0
	vx_split_n	s1, a4
	beqz	a4, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_15 Depth=2
	lh	s0, 514(a1)
	slli	s0, s0, 16
.LBB0_34:                               # %join_stub246
                                        #   in Loop: Header=BB0_15 Depth=2
	vx_join	s1
	or	a5, s0, a5
	fmv.w.x	fs10, a5
	j	.LBB0_36
.LBB0_35:                               #   in Loop: Header=BB0_15 Depth=2
	flw	fs10, 512(a1)
.LBB0_36:                               # %join_stub249
                                        #   in Loop: Header=BB0_15 Depth=2
	vx_join	t3
	li	a5, 0
	vx_split_n	t3, a4
	beqz	a4, .LBB0_39
# %bb.37:                               #   in Loop: Header=BB0_15 Depth=2
	beqz	s2, .LBB0_41
# %bb.38:                               #   in Loop: Header=BB0_15 Depth=2
	lhu	a5, 520(a1)
.LBB0_39:                               #   in Loop: Header=BB0_15 Depth=2
	li	s0, 0
	vx_split_n	s1, a4
	beqz	a4, .LBB0_13
# %bb.40:                               #   in Loop: Header=BB0_15 Depth=2
	lh	s0, 522(a1)
	slli	s0, s0, 16
	j	.LBB0_13
.LBB0_41:                               #   in Loop: Header=BB0_15 Depth=2
	flw	fs11, 520(a1)
	j	.LBB0_14
.LBB0_42:                               # %.loopexit.loopexit225
                                        #   in Loop: Header=BB0_6 Depth=1
	lui	t3, 260096
	lw	a0, 292(sp)                     # 4-byte Folded Reload
	mv	t2, s7
.LBB0_43:                               # %.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a1, a0, 5
	slli	a3, a3, 2
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	sw	a3, 264(sp)                     # 4-byte Folded Spill
	add	a1, a1, a3
	fsw	ft0, 0(a1)
	fsw	ft2, 8(a1)
	fsw	ft4, 16(a1)
	fsw	ft6, 24(a1)
	fsw	ft1, 64(a1)
	fsw	ft3, 72(a1)
	fsw	ft5, 80(a1)
	fsw	ft7, 88(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	slt	a2, s5, t2
	vx_split	a1, a2
.Lpcrel_hi0:
	auipc	t6, %pcrel_hi(.LCPI0_0)
	fmv.s	fa5, ft8
	lui	a6, 1046528
	bnez	a2, .LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa4
.LBB0_45:                               # %join_stub276
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	s11, s11, 1
	slli	a0, a0, 3
	sw	a0, 260(sp)                     # 4-byte Folded Spill
	andi	a0, s11, 2
	sw	a0, 256(sp)                     # 4-byte Folded Spill
	vx_join	a1
	slt	a2, t2, s5
	vx_split_n	a1, a2
	fmv.s	fa3, ft8
	beqz	a2, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa4, fa3
.LBB0_47:                               # %join_stub275
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	addi	a1, t2, 2
	slt	a2, s5, a1
	vx_split	a1, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_49:                               # %join_stub274
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a1
	addi	a1, t2, 3
	slt	a2, s5, a1
	vx_split	a1, a2
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa2
.LBB0_51:                               # %join_stub273
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, t2, 4
	slt	a2, s5, a1
	vx_split	a1, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_53
# %bb.52:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_53:                               # %join_stub272
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a1
	addi	a1, t2, 5
	slt	a2, s5, a1
	vx_split	a1, a2
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_55
# %bb.54:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa2
.LBB0_55:                               # %join_stub271
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, t2, 6
	slt	a2, s5, a1
	vx_split	a1, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_57:                               # %join_stub270
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a1
	addi	a1, t2, 7
	slt	a2, s5, a1
	vx_split	a1, a2
	fmv.s	fa3, ft8
	bnez	a2, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa3, fa2
.LBB0_59:                               # %join_stub269
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	t2, 288(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	vx_join	a1
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi1:
	auipc	s0, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 296(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	t4, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a7, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	ra, %pcrel_hi(.LCPI0_5)
	fsw	fa5, 0(s8)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a1, 284(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa4, 0(s8)
.Lpcrel_hi6:
	auipc	s11, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t2, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	a3, %pcrel_hi(.LCPI0_8)
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(s8)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fa5, 0(a1)
	flw	fa4, 0(s8)
.Lpcrel_hi9:
	auipc	a1, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	a2, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	s9, %pcrel_hi(.LCPI0_11)
	fsub.s	fa4, fa5, fa4
	fle.s	a4, fa6, fa4
	fle.s	a5, fa4, fa7
	and	a4, a4, a5
	vx_split_n	s1, a4
	fmv.w.x	fa5, t3
	beqz	a4, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(t4)
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(ra)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(s11)
	fmadd.s	fa3, fa4, fa3, ft9
	fcvt.w.s	a4, fa3, rtz
	fcvt.s.w	fa3, a4
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(t2)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi8)(a3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(a1)
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(s9)
	fmadd.s	fa3, fa4, fa3, fa0
	slli	a4, a4, 23
	add	a4, a4, t3
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, ft10
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	fmv.w.x	fa3, a4
	fmul.s	fa4, fa4, fa3
	j	.LBB0_76
.LBB0_61:                               #   in Loop: Header=BB0_6 Depth=1
	feq.s	a4, fa4, fa4
	xori	a4, a4, 1
	vx_split	s3, a4
	bnez	a4, .LBB0_75
# %bb.62:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a0, 260096
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(s0)
	lui	a4, 522240
	fmv.w.x	fa3, a4
	flt.s	a4, fa2, fa4
	vx_split	t3, a4
	bnez	a4, .LBB0_74
# %bb.63:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a4, 296(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a4)
	flt.s	a5, fa4, fa3
	vx_split	a4, a5
	fmv.w.x	fa3, zero
	bnez	a5, .LBB0_73
# %bb.64:                               #   in Loop: Header=BB0_6 Depth=1
	mv	s7, s0
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(t4)
	fmul.s	fa3, fa4, fa3
	fmv.w.x	fa2, zero
	fle.s	a5, fa2, fa3
	xor	a5, a5, zero
	snez	s0, a5
	vx_split	a5, s0
	fmv.s	fa2, ft10
	bnez	s0, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_6 Depth=1
	fmv.s	fa2, ft9
.LBB0_66:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	fa3, fa3, fa2
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(ra)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(s11)
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t2)
	fcvt.w.s	s5, fa3, rtz
	fcvt.s.w	fa3, s5
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(a3)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(a1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	fa0, fa4, ft0, fa0
	fmadd.s	fa2, fa4, fa0, fa2
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(s9)
	vx_join	a5
	slti	a5, s5, 128
	xori	a5, a5, 1
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, ft10
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	vx_split_n	s4, a5
	beqz	a5, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a0, 520192
	fmv.w.x	fa3, a0
	fmul.s	fa4, fa4, fa3
	fadd.s	fa3, fa4, fa4
	mv	s0, s7
	j	.LBB0_72
.LBB0_68:                               #   in Loop: Header=BB0_6 Depth=1
	slti	s0, s5, -126
	slli	s5, s5, 23
	vx_split_n	a5, s0
	beqz	s0, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a0, 309248
	add	s5, s5, a0
	fmv.w.x	fa3, s5
	fmul.s	fa4, fa4, fa3
	lui	a0, 210944
	fmv.w.x	fa3, a0
	fmul.s	fa3, fa4, fa3
	mv	s0, s7
	j	.LBB0_71
.LBB0_70:                               #   in Loop: Header=BB0_6 Depth=1
	add	s5, s5, a0
	fmv.w.x	fa3, s5
	fmul.s	fa3, fa4, fa3
	mv	s0, s7
.LBB0_71:                               # %join_stub252
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_72:                               # %join_stub253
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s4
.LBB0_73:                               # %join_stub254
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
.LBB0_74:                               # %join_stub255
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t3
	fmv.s	fa4, fa3
	lui	t3, 260096
.LBB0_75:                               # %join_stub256
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s3
.LBB0_76:                               # %join_stub268
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s1
	fsw	fa4, 0(s10)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a4, 128(sp)                     # 4-byte Folded Reload
	lw	a0, 288(sp)                     # 4-byte Folded Reload
	or	s10, a0, a4
	csrr	s3, tmask
	lw	s1, 152(sp)                     # 4-byte Folded Reload
	lw	s4, 140(sp)                     # 4-byte Folded Reload
	lw	s8, 276(sp)                     # 4-byte Folded Reload
	j	.LBB0_79
.LBB0_77:                               #   in Loop: Header=BB0_79 Depth=2
	lui	a4, 782336
	fmv.w.x	fa3, a4
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(t4)
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(ra)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(s11)
	fmadd.s	fa3, fa4, fa2, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(t2)
	fcvt.w.s	a4, fa3, rtz
	fcvt.s.w	fa3, a4
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(a3)
	fmadd.s	fa4, fa3, fa0, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(a1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	fa2, fa4, fa2, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi11)(s9)
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa0
	fmadd.s	fa3, fa4, fa3, ft0
	lui	a5, 258048
	fmv.w.x	fa2, a5
	slli	a4, a4, 23
	add	a4, a4, t3
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	fmv.w.x	fa3, a4
	fmul.s	fa4, fa4, fa3
.LBB0_78:                               # %join_stub266
                                        #   in Loop: Header=BB0_79 Depth=2
	vx_join	s7
	fsw	fa4, 0(s8)
	addi	s8, s8, 64
	addi	s4, s4, 8
	addi	s1, s1, 2
	xor	a4, s8, t5
	seqz	a4, a4
	vx_pred_n	a4, s3
	bnez	a4, .LBB0_97
.LBB0_79:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a5, s1, s10
	vx_split	a4, a5
	fmv.w.x	fa4, a6
	bnez	a5, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_79 Depth=2
	flw	fa4, -640(s8)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa3
.LBB0_81:                               # %join_stub267
                                        #   in Loop: Header=BB0_79 Depth=2
	vx_join	a4
	flw	fa3, 0(s4)
	fsub.s	fa4, fa4, fa3
	fmv.w.x	fa3, zero
	fle.s	a4, fa6, fa4
	fle.s	a5, fa4, fa3
	and	a4, a4, a5
	vx_split	s7, a4
	bnez	a4, .LBB0_77
# %bb.82:                               #   in Loop: Header=BB0_79 Depth=2
	feq.s	a4, fa4, fa4
	xori	a4, a4, 1
	vx_split	s5, a4
	bnez	a4, .LBB0_96
# %bb.83:                               #   in Loop: Header=BB0_79 Depth=2
	lui	a0, 260096
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(s0)
	flt.s	a4, fa2, fa4
	vx_split	t3, a4
	lui	a5, 522240
	fmv.w.x	fa2, a5
	bnez	a4, .LBB0_95
# %bb.84:                               #   in Loop: Header=BB0_79 Depth=2
	lw	a4, 296(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a4)
	flt.s	a5, fa4, fa2
	vx_split	a4, a5
	bnez	a5, .LBB0_94
# %bb.85:                               #   in Loop: Header=BB0_79 Depth=2
	sw	s0, 228(sp)                     # 4-byte Folded Spill
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(t4)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	a5, fa1, fa2
	lui	a6, 258048
	fmv.w.x	fa3, a6
	xor	a5, a5, zero
	snez	s0, a5
	vx_split	a5, s0
	fmv.s	fa1, fa3
	bnez	s0, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_79 Depth=2
	lui	a6, 782336
	fmv.w.x	fa1, a6
.LBB0_87:                               #   in Loop: Header=BB0_79 Depth=2
	fadd.s	fa2, fa2, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(ra)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(s11)
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(t2)
	fcvt.w.s	s0, fa2, rtz
	fcvt.s.w	fa2, s0
	fmadd.s	fa4, fa2, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(a3)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(s9)
	vx_join	a5
	slti	a5, s0, 128
	xori	a6, a5, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	vx_split_n	a5, a6
	beqz	a6, .LBB0_89
# %bb.88:                               #   in Loop: Header=BB0_79 Depth=2
	lui	a0, 520192
	fmv.w.x	fa3, a0
	fmul.s	fa4, fa4, fa3
	fadd.s	fa3, fa4, fa4
	lui	a6, 1046528
	lw	s0, 228(sp)                     # 4-byte Folded Reload
	j	.LBB0_93
.LBB0_89:                               #   in Loop: Header=BB0_79 Depth=2
	slti	a6, s0, -126
	slli	s0, s0, 23
	sw	s0, 84(sp)                      # 4-byte Folded Spill
	vx_split_n	s0, a6
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	beqz	a6, .LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_79 Depth=2
	lui	a0, 309248
	lw	s0, 84(sp)                      # 4-byte Folded Reload
	add	s0, s0, a0
	fmv.w.x	fa3, s0
	fmul.s	fa4, fa4, fa3
	lui	a0, 210944
	fmv.w.x	fa3, a0
	fmul.s	fa3, fa4, fa3
	j	.LBB0_92
.LBB0_91:                               #   in Loop: Header=BB0_79 Depth=2
	lw	s0, 84(sp)                      # 4-byte Folded Reload
	add	s0, s0, a0
	fmv.w.x	fa3, s0
	fmul.s	fa3, fa4, fa3
.LBB0_92:                               # %join_stub257
                                        #   in Loop: Header=BB0_79 Depth=2
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	vx_join	a0
	lui	a6, 1046528
	lw	s0, 228(sp)                     # 4-byte Folded Reload
.LBB0_93:                               # %join_stub258
                                        #   in Loop: Header=BB0_79 Depth=2
	vx_join	a5
.LBB0_94:                               # %join_stub259
                                        #   in Loop: Header=BB0_79 Depth=2
	vx_join	a4
	fmv.s	fa2, fa3
.LBB0_95:                               # %join_stub260
                                        #   in Loop: Header=BB0_79 Depth=2
	vx_join	t3
	fmv.s	fa4, fa2
	lui	t3, 260096
.LBB0_96:                               # %join_stub261
                                        #   in Loop: Header=BB0_79 Depth=2
	vx_join	s5
	j	.LBB0_78
.LBB0_97:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 208(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 280(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a1, 244(sp)                     # 4-byte Folded Reload
	lw	s8, 164(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_99
# %bb.98:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	lw	a0, 288(sp)                     # 4-byte Folded Reload
	add	a1, a0, a1
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	lw	a3, 240(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, a3, a2
	#NO_APP
	lw	t6, 48(sp)                      # 4-byte Folded Reload
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_99:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t1
	#NO_APP
	csrr	a1, tmask
	lw	a2, 276(sp)                     # 4-byte Folded Reload
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	lui	s3, 1
	lw	s4, 148(sp)                     # 4-byte Folded Reload
	lw	s10, 144(sp)                    # 4-byte Folded Reload
	lw	s5, 124(sp)                     # 4-byte Folded Reload
	lui	s9, 4096
	li	ra, 120
	lw	a0, 116(sp)                     # 4-byte Folded Reload
	lui	t6, 817152
	lui	s0, 256
	li	s1, 112
	li	s11, 126
	j	.LBB0_102
.LBB0_100:                              #   in Loop: Header=BB0_102 Depth=2
	slli	a5, t2, 18
	srli	a5, a5, 31
	add	t2, t2, a0
	add	a5, t2, a5
	srli	a5, a5, 13
	or	a4, a5, a4
.LBB0_101:                              # %join_stub265
                                        #   in Loop: Header=BB0_102 Depth=2
	vx_join	a6
	sh	a4, 0(a3)
	addi	a3, a3, 32
	addi	a2, a2, 64
	xor	a4, a3, s6
	seqz	a4, a4
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_109
.LBB0_102:                              #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 0(a2)
	slli	a5, a4, 1
	srli	a4, a4, 31
	srli	t2, a5, 1
	slli	a4, a4, 15
	add	a5, t2, t6
	srli	a5, a5, 24
	sltiu	a5, a5, 15
	vx_split	a6, a5
	bnez	a5, .LBB0_100
# %bb.103:                              #   in Loop: Header=BB0_102 Depth=2
	sltu	a5, t2, s4
	vx_split	a7, a5
	bnez	a5, .LBB0_108
# %bb.104:                              #   in Loop: Header=BB0_102 Depth=2
	srli	t3, t2, 23
	sltiu	t4, t3, 113
	vx_split_n	a5, t4
	beqz	t4, .LBB0_106
# %bb.105:                              #   in Loop: Header=BB0_102 Depth=2
	sub	t4, s11, t3
	slli	t2, t2, 9
	li	s7, 125
	sub	t3, s7, t3
	srli	t2, t2, 9
	li	s7, -1
	sll	t3, s7, t3
	lui	s7, 2048
	or	t2, t2, s7
	not	t3, t3
	add	t3, t2, t3
	srl	t2, t2, t4
	andi	t2, t2, 1
	add	t2, t3, t2
	srl	t2, t2, t4
	or	a4, t2, a4
	j	.LBB0_107
.LBB0_106:                              #   in Loop: Header=BB0_102 Depth=2
	lui	t3, 522240
	sltu	t3, t3, t2
	slli	t2, t2, 10
	srli	t2, t2, 23
	lw	t4, 252(sp)                     # 4-byte Folded Reload
	or	t2, t2, t4
	czero.eqz	t2, t2, t3
	lw	t4, 248(sp)                     # 4-byte Folded Reload
	czero.nez	t3, t4, t3
	or	a4, t3, a4
	or	a4, t2, a4
.LBB0_107:                              # %join_stub262
                                        #   in Loop: Header=BB0_102 Depth=2
	vx_join	a5
.LBB0_108:                              # %join_stub263
                                        #   in Loop: Header=BB0_102 Depth=2
	vx_join	a7
	j	.LBB0_101
.LBB0_109:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	lw	a6, 292(sp)                     # 4-byte Folded Reload
	add	a1, a6, a1
	lw	a4, 256(sp)                     # 4-byte Folded Reload
	slli	a2, a4, 1
	lw	a5, 260(sp)                     # 4-byte Folded Reload
	or	a3, a5, a4
	add	a4, a5, a4
	slli	a5, a5, 1
	slli	a6, a6, 9
	lw	a7, 180(sp)                     # 4-byte Folded Reload
	add	a2, a7, a2
	slli	a3, a3, 1
	slli	a4, a4, 1
	lw	t2, 264(sp)                     # 4-byte Folded Reload
	or	t2, a6, t2
	#APP
	csrr	t3, ng
	#NO_APP
	slli	a1, a1, 2
	add	a2, a2, a5
	add	a3, a7, a3
	add	a6, a4, a7
	lw	a7, 172(sp)                     # 4-byte Folded Reload
	add	a7, a7, a1
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	add	t2, a1, t2
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	sub	t4, a1, t3
	li	t6, -16
.LBB0_110:                              #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(a7)
	flw	fa4, -1024(t2)
	flw	fa3, -1016(t2)
	flw	fa2, -1008(t2)
	flw	fa1, -1000(t2)
	flw	ft1, 0(t2)
	flw	ft3, 8(t2)
	flw	ft5, 16(t2)
	flw	ft7, 24(t2)
	flw	fa0, -992(t2)
	flw	ft11, -984(t2)
	flw	fs1, -976(t2)
	flw	fs2, -968(t2)
	flw	fs3, 32(t2)
	flw	fs4, 40(t2)
	flw	fs5, 48(t2)
	flw	fs6, 56(t2)
	flw	fs7, 8(a7)
	flw	fs9, 8(a3)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, ft11
	fmul.s	fa2, fa5, fs1
	fmul.s	fa4, fa5, fs2
	flw	fs10, 32(a6)
	flw	fs11, 40(a6)
	fmul.s	ft1, ft1, fs7
	fmul.s	ft3, fs7, ft3
	fmul.s	ft5, fs7, ft5
	fmul.s	ft7, fs7, ft7
	fmul.s	fs1, fs7, fs3
	fmul.s	fa1, fs7, fs4
	fmul.s	fa3, fs7, fs5
	fmul.s	fa5, fs7, fs6
	or	a1, t4, s0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	fsw	ft0, -1024(t2)
	fsw	ft2, -1016(t2)
	fsw	ft4, -1008(t2)
	fsw	ft6, -1000(t2)
	fsw	ft1, 0(t2)
	fsw	ft3, 8(t2)
	fsw	ft5, 16(t2)
	fsw	ft7, 24(t2)
	fsw	fs0, -992(t2)
	fsw	fa0, -984(t2)
	fsw	fa2, -976(t2)
	fsw	fa4, -968(t2)
	fsw	fs1, 32(t2)
	fsw	fa1, 40(t2)
	fsw	fa3, 48(t2)
	fsw	fa5, 56(t2)
	addi	t6, t6, 16
	addi	t4, t4, 256
	addi	t2, t2, 64
	bltu	t6, s1, .LBB0_110
# %bb.111:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a2, 220(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa4, 0(s10)
	lw	a1, 280(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fa5, 0(s8)
	lw	a1, 284(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fa5, 0(a3)
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a6, 272(sp)                     # 4-byte Folded Reload
	addi	a6, a6, 1
	lw	a5, 224(sp)                     # 4-byte Folded Reload
	lw	t2, 268(sp)                     # 4-byte Folded Reload
	slt	a1, t2, a5
	xori	a1, a1, 1
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	vx_pred_n	a1, a2
	lui	t3, 260096
	beqz	a1, .LBB0_6
# %bb.112:                              # %.loopexit18.loopexit
	lw	t5, 28(sp)                      # 4-byte Folded Reload
	lw	a7, 24(sp)                      # 4-byte Folded Reload
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	t0, 80(sp)                      # 4-byte Folded Reload
	j	.LBB0_114
.LBB0_113:
	slli	t0, a0, 7
.LBB0_114:                              # %.loopexit18
	slli	a0, t4, 18
	add	a0, t2, a0
	csrr	a1, tmask
	j	.LBB0_116
.LBB0_115:                              # %join_stub264
                                        #   in Loop: Header=BB0_116 Depth=1
	vx_join	a2
	sltiu	a2, t5, 2032
	addi	t5, t5, 16
	addi	a7, a7, 64
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_118
.LBB0_116:                              # =>This Inner Loop Header: Depth=1
	srli	a4, t5, 7
	andi	a2, t5, 127
	or	a5, a4, s2
	or	a3, a2, t0
	slti	a2, a5, 512
	slti	a6, a3, 128
	and	a6, a2, a6
	vx_split_n	a2, a6
	beqz	a6, .LBB0_115
# %bb.117:                              #   in Loop: Header=BB0_116 Depth=1
	slli	a4, a4, 2
	slli	a5, a5, 9
	add	a4, t3, a4
	flw	fa5, 0(a7)
	flw	fa4, 0(a4)
	add	a5, a0, a5
	slli	a3, a3, 2
	add	a3, a5, a3
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	j	.LBB0_115
.LBB0_118:
	lw	ra, 508(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 512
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
