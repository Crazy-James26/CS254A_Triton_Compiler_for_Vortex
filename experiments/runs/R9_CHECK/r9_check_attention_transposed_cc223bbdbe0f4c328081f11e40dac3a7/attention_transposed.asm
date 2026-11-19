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
	addi	sp, sp, -496
	sw	ra, 492(sp)                     # 4-byte Folded Spill
	sw	a0, 312(sp)
	lw	a4, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	s0, 24(a0)
	sw	a4, 308(sp)
	sw	a2, 304(sp)
	sw	a3, 300(sp)
	sw	s0, 296(sp)
	#APP
	csrr	s4, 3286
	#NO_APP
	sw	s4, 292(sp)
	#APP
	csrr	a5, 3287
	#NO_APP
	sw	a5, 288(sp)
	#APP
	csrr	s3, 3288
	#NO_APP
	sw	s3, 284(sp)
	#APP
	csrr	s5, 3283
	#NO_APP
	#APP
	csrr	a1, 3295
	#NO_APP
	li	a6, 2047
	slli	a0, s5, 2
	sub	a7, a6, s5
	add	a6, a1, a0
	srli	a7, a7, 4
	add	t0, a0, a1
	slli	a7, a7, 6
	add	a7, a7, t0
	addi	a7, a7, 64
	csrr	t0, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a6)
	addi	a6, a6, 64
	xor	t1, a6, a7
	seqz	t1, t1
	vx_pred_n	t1, t0
	beqz	t1, .LBB0_1
# %bb.2:
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	t0, 3282
	#NO_APP
	add	s1, a1, a0
	lui	a6, 2
	lui	t1, 1046528
	add	a2, s1, a6
	addi	a6, a6, 64
	add	s2, a1, a6
	add	a3, s2, a0
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	sw	a2, 220(sp)                     # 4-byte Folded Spill
	sw	t1, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	sw	a3, 216(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	a2, a7, 256
	sw	a2, 228(sp)                     # 4-byte Folded Spill
	slli	s10, s4, 4
	addi	t1, s10, 16
	li	t2, 23
	blez	t1, .LBB0_5
# %bb.3:
	#APP
	csrr	a6, 3281
	#NO_APP
	bnez	a6, .LBB0_5
# %bb.4:
	li	t3, 23
	lw	a2, 228(sp)                     # 4-byte Folded Reload
	slli	t4, a2, 4
	lui	t5, 524288
	addi	t5, t5, 1
	#APP
	.insn r 11, 6, 0, t5, a2, t5
	#NO_APP
	lui	t5, 2
	addi	t6, t5, 128
	add	t6, a1, t6
	mul	t3, a5, t3
	#APP
	.insn r4 43, 0, 0, t6, t4, a6, t3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_5:
	mul	a6, a5, t2
	bgtz	t1, .LBB0_6
	j	.LBB0_114
.LBB0_6:
	sw	s2, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 20(sp)                      # 4-byte Folded Spill
	sw	zero, 28(sp)                    # 4-byte Folded Spill
	sw	a6, 100(sp)                     # 4-byte Folded Spill
	slti	t4, t1, 23
	lui	a6, 3
	srli	t3, s4, 28
	li	t6, 23
	slli	s2, s5, 5
	sw	s2, 272(sp)                     # 4-byte Folded Spill
	lui	s0, 797408
	czero.nez	t2, t2, t4
	czero.eqz	t1, t1, t4
	mulhu	t4, a5, t6
	mul	s1, a5, t6
	slli	t6, t6, 8
	add	s2, a1, s2
	sw	a0, 276(sp)                     # 4-byte Folded Spill
	mv	a0, a4
	addi	a4, a6, 132
	sw	s4, 268(sp)                     # 4-byte Folded Spill
	addi	s4, a6, 136
	mv	a3, s5
	addi	s5, a6, 140
	addi	s6, a6, 144
	addi	s7, a6, 148
	addi	s8, a6, 152
	addi	s9, a6, 156
	mv	t5, s10
	addi	s10, a6, 768
	addi	s11, a6, 772
	addi	ra, a6, 776
	addi	a2, a6, 780
	fmv.w.x	fa6, s0
	addi	s0, a6, 784
	sw	s3, 280(sp)                     # 4-byte Folded Spill
	or	s3, t1, t2
	addi	t1, a6, 788
	add	t3, t4, t3
	addi	t2, a6, 792
	mul	a5, a5, t6
	addi	t4, a6, 796
	add	a4, s2, a4
	sw	a4, 92(sp)                      # 4-byte Folded Spill
	add	s4, s2, s4
	sw	s4, 60(sp)                      # 4-byte Folded Spill
	add	s5, s2, s5
	sw	s5, 56(sp)                      # 4-byte Folded Spill
	add	s6, s2, s6
	sw	s6, 52(sp)                      # 4-byte Folded Spill
	add	s7, s2, s7
	sw	s7, 48(sp)                      # 4-byte Folded Spill
	add	s8, s2, s8
	sw	s8, 44(sp)                      # 4-byte Folded Spill
	add	s9, s2, s9
	sw	s9, 88(sp)                      # 4-byte Folded Spill
	add	s10, s2, s10
	sw	s10, 212(sp)                    # 4-byte Folded Spill
	add	s11, s2, s11
	sw	s11, 208(sp)                    # 4-byte Folded Spill
	add	ra, s2, ra
	sw	ra, 204(sp)                     # 4-byte Folded Spill
	add	a2, s2, a2
	sw	a2, 200(sp)                     # 4-byte Folded Spill
	add	s0, s2, s0
	sw	s0, 196(sp)                     # 4-byte Folded Spill
	add	t1, s2, t1
	sw	t1, 192(sp)                     # 4-byte Folded Spill
	add	t2, s2, t2
	sw	t2, 188(sp)                     # 4-byte Folded Spill
	add	t4, s2, t4
	sw	t4, 184(sp)                     # 4-byte Folded Spill
	slli	a2, a3, 3
	andi	a2, a2, 96
	addi	t1, a6, 128
	add	t1, a1, t1
	slli	t2, a2, 2
	add	t2, t1, t2
	sw	t2, 180(sp)                     # 4-byte Folded Spill
	lw	a4, 272(sp)                     # 4-byte Folded Reload
	add	t1, t1, a4
	sw	t1, 40(sp)                      # 4-byte Folded Spill
	lw	a4, 268(sp)                     # 4-byte Folded Reload
	slli	a4, a4, 12
	add	t1, a0, a4
	add	t1, t1, a5
	add	a4, a5, a4
	mv	s4, t5
	add	a5, s1, t5
	sltu	t2, a5, s1
	add	t2, t3, t2
	slli	a2, a2, 1
	lui	t3, 4
	slli	t4, a3, 1
	addi	t5, t3, -704
	add	t4, t4, t5
	add	a2, a1, a2
	add	a2, a2, t5
	sw	a2, 176(sp)                     # 4-byte Folded Spill
	slli	a2, a3, 28
	srli	a2, a2, 30
	slli	t5, a2, 10
	add	a4, a4, t5
	sltiu	a5, a5, 31
	czero.nez	a5, a5, t2
	lui	t2, 2
	addi	t2, t2, 128
	addi	t5, a6, 704
	addi	t6, a6, 1344
	addi	s0, a6, 640
	addi	a6, a6, 1280
	addi	t3, t3, -448
	li	s1, 127
	sub	s1, s1, a3
	add	t2, a1, t2
	sw	t2, 224(sp)                     # 4-byte Folded Spill
	add	t5, a1, t5
	add	t6, a1, t6
	sw	t6, 36(sp)                      # 4-byte Folded Spill
	lw	t6, 276(sp)                     # 4-byte Folded Reload
	add	t2, a1, t6
	add	s2, t2, a6
	add	t3, t2, t3
	sw	t3, 164(sp)                     # 4-byte Folded Spill
	add	s9, t2, s0
	add	s0, a1, s0
	slli	a2, a2, 11
	srli	s1, s1, 4
	slli	a6, s1, 5
	add	a6, t4, a6
	add	t4, a1, t4
	sw	t4, 156(sp)                     # 4-byte Folded Spill
	add	a2, a2, a1
	add	t2, a6, a1
	andi	a6, t1, 3
	seqz	a6, a6
	and	a1, a5, a6
	sw	a1, 152(sp)                     # 4-byte Folded Spill
	lw	a1, 280(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 7
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	add	a4, a0, a4
	sw	a4, 80(sp)                      # 4-byte Folded Spill
	andi	s10, a0, 3
	addi	a1, a0, 520
	sw	a1, 76(sp)                      # 4-byte Folded Spill
	fmv.w.x	fa7, zero
	andi	a4, a3, 12
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	add	a1, a1, s4
	sw	a4, 148(sp)                     # 4-byte Folded Spill
	add	a1, a1, a4
	sw	a1, 144(sp)                     # 4-byte Folded Spill
	srli	a1, a3, 3
	slli	a4, a1, 2
	add	a1, a1, s4
	mv	a5, s4
	sw	a1, 140(sp)                     # 4-byte Folded Spill
	lui	a1, 524288
	addi	a1, a1, 1
	sw	a1, 84(sp)                      # 4-byte Folded Spill
	lui	t3, 1046528
	fmv.w.x	ft8, t3
	lui	a1, 782336
	fmv.w.x	ft9, a1
	lui	s5, 32769
	addi	s5, s5, -1
	sw	s5, 104(sp)                     # 4-byte Folded Spill
	lui	a1, 208896
	addi	s4, a1, 1
	lui	a1, 8
	addi	a1, a1, -512
	sw	a1, 240(sp)                     # 4-byte Folded Spill
	li	a1, 31
	slli	a1, a1, 10
	sw	a1, 236(sp)                     # 4-byte Folded Spill
	addi	a1, a7, 512
	sw	a1, 232(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 4
	addi	a1, a1, 1
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	slli	s1, s1, 6
	add	s1, s1, t6
	sw	t5, 172(sp)                     # 4-byte Folded Spill
	add	ra, t5, t6
	add	a0, s0, t6
	add	a4, s0, a4
	sw	a4, 128(sp)                     # 4-byte Folded Spill
	add	s1, s0, s1
	addi	a1, s0, 704
	sw	a1, 124(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 128
	sw	a0, 268(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 1024
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	addi	t4, s1, 192
	addi	a0, t2, 32
	lw	a1, 228(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 4
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	andi	a1, a3, 7
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	sw	a3, 16(sp)                      # 4-byte Folded Spill
	sw	a5, 4(sp)                       # 4-byte Folded Spill
	or	s7, a3, a5
	csrr	a1, tmask
	sw	a1, 108(sp)                     # 4-byte Folded Spill
	lui	s8, 4096
	li	s11, 120
	lw	t1, 28(sp)                      # 4-byte Folded Reload
	mv	a5, t1
	lw	s5, 220(sp)                     # 4-byte Folded Reload
	sw	s3, 96(sp)                      # 4-byte Folded Spill
	sw	s2, 168(sp)                     # 4-byte Folded Spill
	sw	s9, 160(sp)                     # 4-byte Folded Spill
	sw	s4, 136(sp)                     # 4-byte Folded Spill
	sw	ra, 132(sp)                     # 4-byte Folded Spill
	sw	s7, 112(sp)                     # 4-byte Folded Spill
.LBB0_7:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_12 Depth 2
                                        #     Child Loop BB0_80 Depth 2
                                        #     Child Loop BB0_103 Depth 2
                                        #     Child Loop BB0_111 Depth 2
	lw	a1, 228(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t0
	#NO_APP
	addi	a6, t1, 8
	sltu	a2, a6, s3
	vx_split_n	a1, a2
	beqz	a2, .LBB0_10
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	csrr	a2, 3281
	#NO_APP
	bnez	a2, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_7 Depth=1
	not	a2, t1
	lw	a3, 100(sp)                     # 4-byte Folded Reload
	add	a3, a6, a3
	andi	a2, a2, 8
	slli	a2, a2, 8
	lw	t6, 224(sp)                     # 4-byte Folded Reload
	add	t6, t6, a2
	lw	a2, 228(sp)                     # 4-byte Folded Reload
	lw	a4, 84(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, a2, a4
	#NO_APP
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	lw	a4, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a4, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_10:                               # %join_stub276
                                        #   in Loop: Header=BB0_7 Depth=1
	sw	a6, 260(sp)                     # 4-byte Folded Spill
	slli	a2, a5, 31
	srli	a6, a2, 20
	vx_join	a1
	sw	a5, 264(sp)                     # 4-byte Folded Spill
	#APP
	csrr	s6, tid
	#NO_APP
	#APP
	csrr	a1, ng
	#NO_APP
	srli	s1, s6, 1
	lw	a3, 144(sp)                     # 4-byte Folded Reload
	add	a3, a3, s1
	andi	a2, s6, 1
	lw	a4, 152(sp)                     # 4-byte Folded Reload
	lui	t5, 260096
	beqz	a4, .LBB0_13
# %bb.11:                               #   in Loop: Header=BB0_7 Depth=1
	slli	a4, a3, 8
	lw	a3, 224(sp)                     # 4-byte Folded Reload
	add	a3, a3, a6
	sub	a3, a3, a1
	slli	a1, a2, 2
	or	a1, a4, a1
	lw	a4, 76(sp)                      # 4-byte Folded Reload
	add	a4, a4, a1
	li	a5, -8
	fmv.s	ft0, fa7
	fmv.s	ft1, fa7
	fmv.s	ft2, fa7
	fmv.s	ft3, fa7
	fmv.s	ft4, fa7
	fmv.s	ft5, fa7
	fmv.s	ft6, fa7
	fmv.s	ft7, fa7
.LBB0_12:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -520(a4)
	flw	fs9, -512(a4)
	flw	fs10, -8(a4)
	flw	fs11, 0(a4)
	or	a1, a3, s8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	a5, a5, 8
	addi	a3, a3, 16
	addi	a4, a4, 16
	bltu	a5, s11, .LBB0_12
	j	.LBB0_44
.LBB0_13:                               #   in Loop: Header=BB0_7 Depth=1
	mv	s4, t1
	addi	a5, a3, 2
	lw	t1, 224(sp)                     # 4-byte Folded Reload
	add	a6, t1, a6
	slli	t2, s1, 8
	sub	t1, a6, a1
	slli	a1, a2, 2
	fmv.w.x	ft0, zero
	or	t2, t2, a1
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	add	t2, a1, t2
	li	t6, -8
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
	j	.LBB0_16
.LBB0_14:                               # %join_stub246
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s2
	or	a1, s0, t5
	fmv.w.x	fs11, a1
.LBB0_15:                               # %join_stub247
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t3
	add	a1, t1, a4
	or	a1, a1, s8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	t6, t6, 8
	addi	a4, a4, 16
	bgeu	t6, s11, .LBB0_43
.LBB0_16:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t5, 0
	slti	a6, a3, 46
	vx_split_n	t3, a6
	add	a1, t2, a4
	beqz	a6, .LBB0_19
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=2
	beqz	s10, .LBB0_22
# %bb.18:                               #   in Loop: Header=BB0_16 Depth=2
	lhu	t5, 0(a1)
.LBB0_19:                               #   in Loop: Header=BB0_16 Depth=2
	li	s0, 0
	vx_split_n	s2, a6
	beqz	a6, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_16 Depth=2
	lh	s0, 2(a1)
	slli	s0, s0, 16
.LBB0_21:                               # %join_stub
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s2
	or	t5, s0, t5
	fmv.w.x	fs8, t5
	j	.LBB0_23
.LBB0_22:                               #   in Loop: Header=BB0_16 Depth=2
	flw	fs8, 0(a1)
.LBB0_23:                               # %join_stub250
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t3
	li	t5, 0
	vx_split_n	t3, a6
	beqz	a6, .LBB0_26
# %bb.24:                               #   in Loop: Header=BB0_16 Depth=2
	beqz	s10, .LBB0_29
# %bb.25:                               #   in Loop: Header=BB0_16 Depth=2
	lhu	t5, 8(a1)
.LBB0_26:                               #   in Loop: Header=BB0_16 Depth=2
	li	s0, 0
	vx_split_n	s2, a6
	beqz	a6, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_16 Depth=2
	lh	s0, 10(a1)
	slli	s0, s0, 16
.LBB0_28:                               # %join_stub244
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s2
	or	a6, s0, t5
	fmv.w.x	fs9, a6
	j	.LBB0_30
.LBB0_29:                               #   in Loop: Header=BB0_16 Depth=2
	flw	fs9, 8(a1)
.LBB0_30:                               # %join_stub249
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t3
	li	t5, 0
	slti	a6, a5, 46
	vx_split_n	t3, a6
	beqz	a6, .LBB0_33
# %bb.31:                               #   in Loop: Header=BB0_16 Depth=2
	beqz	s10, .LBB0_36
# %bb.32:                               #   in Loop: Header=BB0_16 Depth=2
	lhu	t5, 512(a1)
.LBB0_33:                               #   in Loop: Header=BB0_16 Depth=2
	li	s0, 0
	vx_split_n	s2, a6
	beqz	a6, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_16 Depth=2
	lh	s0, 514(a1)
	slli	s0, s0, 16
.LBB0_35:                               # %join_stub245
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s2
	or	t5, s0, t5
	fmv.w.x	fs10, t5
	j	.LBB0_37
.LBB0_36:                               #   in Loop: Header=BB0_16 Depth=2
	flw	fs10, 512(a1)
.LBB0_37:                               # %join_stub248
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t3
	li	t5, 0
	vx_split_n	t3, a6
	beqz	a6, .LBB0_40
# %bb.38:                               #   in Loop: Header=BB0_16 Depth=2
	beqz	s10, .LBB0_42
# %bb.39:                               #   in Loop: Header=BB0_16 Depth=2
	lhu	t5, 520(a1)
.LBB0_40:                               #   in Loop: Header=BB0_16 Depth=2
	li	s0, 0
	vx_split_n	s2, a6
	beqz	a6, .LBB0_14
# %bb.41:                               #   in Loop: Header=BB0_16 Depth=2
	lh	s0, 522(a1)
	slli	s0, s0, 16
	j	.LBB0_14
.LBB0_42:                               #   in Loop: Header=BB0_16 Depth=2
	flw	fs11, 520(a1)
	j	.LBB0_15
.LBB0_43:                               # %.loopexit.loopexit224
                                        #   in Loop: Header=BB0_7 Depth=1
	lui	t3, 1046528
	mv	t1, s4
	lui	t5, 260096
.LBB0_44:                               # %.loopexit
                                        #   in Loop: Header=BB0_7 Depth=1
	slli	a1, s1, 5
	slli	a3, a2, 2
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	sw	a3, 252(sp)                     # 4-byte Folded Spill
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
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	slt	a2, s7, t1
	vx_split	a1, a2
.Lpcrel_hi0:
	auipc	t6, %pcrel_hi(.LCPI0_0)
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa4
.LBB0_46:                               # %join_stub275
                                        #   in Loop: Header=BB0_7 Depth=1
	slli	s6, s6, 1
	slli	a2, s1, 3
	sw	a2, 248(sp)                     # 4-byte Folded Spill
	andi	a2, s6, 2
	sw	a2, 244(sp)                     # 4-byte Folded Spill
	vx_join	a1
	slt	a2, t1, s7
	vx_split_n	a1, a2
	fmv.s	fa3, ft8
	beqz	a2, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa4, fa3
.LBB0_48:                               # %join_stub274
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a1
	addi	a1, t1, 2
	slt	a2, s7, a1
	vx_split	a1, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_50:                               # %join_stub273
                                        #   in Loop: Header=BB0_7 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a1
	addi	a1, t1, 3
	slt	a2, s7, a1
	vx_split	a1, a2
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa2
.LBB0_52:                               # %join_stub272
                                        #   in Loop: Header=BB0_7 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, t1, 4
	slt	a2, s7, a1
	vx_split	a1, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_54:                               # %join_stub271
                                        #   in Loop: Header=BB0_7 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a1
	addi	a1, t1, 5
	slt	a2, s7, a1
	vx_split	a1, a2
	fmv.s	fa3, ft8
	bnez	a2, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa3, fa2
.LBB0_56:                               # %join_stub270
                                        #   in Loop: Header=BB0_7 Depth=1
	fmax.s	fa4, fa5, fa4
	vx_join	a1
	addi	a1, t1, 6
	slt	a2, s7, a1
	vx_split	a1, a2
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa2
.LBB0_58:                               # %join_stub269
                                        #   in Loop: Header=BB0_7 Depth=1
	fmax.s	fa4, fa4, fa3
	vx_join	a1
	addi	a1, t1, 7
	slt	a2, s7, a1
	not	a2, a2
	sltiu	a1, a1, 23
	and	a2, a2, a1
	vx_split_n	a1, a2
	fmv.s	fa3, ft8
	beqz	a2, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa3, fa2
.LBB0_60:                               # %join_stub268
                                        #   in Loop: Header=BB0_7 Depth=1
	sw	t1, 272(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa4, fa5
	vx_join	a1
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
	sw	a1, 280(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a1, %pcrel_hi(.LCPI0_2)
	sw	a1, 276(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a1, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a2, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	s6, %pcrel_hi(.LCPI0_5)
	fsw	fa5, 0(s9)
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	flw	fa5, 0(s5)
	flw	fa4, 0(s9)
.Lpcrel_hi6:
	auipc	s7, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t1, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	s11, %pcrel_hi(.LCPI0_8)
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(s9)
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	flw	fa5, 0(s5)
	flw	fa4, 0(s9)
.Lpcrel_hi9:
	auipc	a4, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	a5, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	a3, %pcrel_hi(.LCPI0_11)
	fsub.s	fa4, fa5, fa4
	fle.s	a6, fa6, fa4
	fle.s	t2, fa4, fa7
	and	a6, a6, t2
	vx_split_n	s2, a6
	fmv.w.x	fa5, t5
	sw	s1, 256(sp)                     # 4-byte Folded Spill
	beqz	a6, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_7 Depth=1
	mv	s1, s3
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a2)
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(s6)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(s7)
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	fa3, fa4, fa3, ft9
	fcvt.w.s	a6, fa3, rtz
	fcvt.s.w	fa3, a6
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(s11)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(a4)
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(a5)
	fmadd.s	fa0, fa4, ft0, fa0
	flw	ft0, %pcrel_lo(.Lpcrel_hi11)(a3)
	fmadd.s	fa2, fa4, fa0, fa2
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	fmadd.s	fa3, fa4, fa3, ft0
	lui	t2, 258048
	fmv.w.x	fa2, t2
	slli	a6, a6, 23
	add	a6, a6, t5
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	fmv.w.x	fa3, a6
	fmul.s	fa4, fa4, fa3
	j	.LBB0_77
.LBB0_62:                               #   in Loop: Header=BB0_7 Depth=1
	feq.s	a6, fa4, fa4
	xori	a6, a6, 1
	vx_split	t5, a6
	bnez	a6, .LBB0_76
# %bb.63:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a6, 280(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a6)
	lui	a6, 522240
	fmv.w.x	fa3, a6
	flt.s	t2, fa2, fa4
	vx_split	a6, t2
	bnez	t2, .LBB0_75
# %bb.64:                               #   in Loop: Header=BB0_7 Depth=1
	lw	t2, 276(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(t2)
	flt.s	t2, fa4, fa3
	vx_split	t3, t2
	fmv.w.x	fa3, zero
	bnez	t2, .LBB0_74
# %bb.65:                               #   in Loop: Header=BB0_7 Depth=1
	mv	s8, s3
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a1)
	lui	t2, 258048
	fmv.w.x	fa3, t2
	fmul.s	fa2, fa4, fa2
	fmv.w.x	fa1, zero
	fle.s	t2, fa1, fa2
	xor	t2, t2, zero
	snez	t2, t2
	vx_split	s0, t2
	fmv.s	fa1, fa3
	bnez	t2, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_7 Depth=1
	fmv.s	fa1, ft9
.LBB0_67:                               #   in Loop: Header=BB0_7 Depth=1
	fadd.s	fa2, fa2, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(s6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(s7)
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(t1)
	fcvt.w.s	s3, fa2, rtz
	fcvt.s.w	fa2, s3
	fmadd.s	fa4, fa2, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(s11)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a4)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(a5)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(a3)
	vx_join	s0
	slti	t2, s3, 128
	xori	t2, t2, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	vx_split_n	s0, t2
	beqz	t2, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_7 Depth=1
	lui	t2, 520192
	fmv.w.x	fa3, t2
	fmul.s	fa4, fa4, fa3
	fadd.s	fa3, fa4, fa4
	mv	s3, s8
	j	.LBB0_73
.LBB0_69:                               #   in Loop: Header=BB0_7 Depth=1
	slti	s4, s3, -126
	slli	s3, s3, 23
	vx_split_n	t2, s4
	beqz	s4, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_7 Depth=1
	lui	s4, 309248
	add	s3, s3, s4
	fmv.w.x	fa3, s3
	fmul.s	fa4, fa4, fa3
	lui	s3, 210944
	fmv.w.x	fa3, s3
	fmul.s	fa3, fa4, fa3
	j	.LBB0_72
.LBB0_71:                               #   in Loop: Header=BB0_7 Depth=1
	lui	s4, 260096
	add	s3, s3, s4
	fmv.w.x	fa3, s3
	fmul.s	fa3, fa4, fa3
.LBB0_72:                               # %join_stub251
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	t2
	mv	s3, s8
.LBB0_73:                               # %join_stub252
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	s0
.LBB0_74:                               # %join_stub253
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	t3
	lui	t3, 1046528
.LBB0_75:                               # %join_stub254
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a6
	fmv.s	fa4, fa3
.LBB0_76:                               # %join_stub255
                                        #   in Loop: Header=BB0_7 Depth=1
	mv	s1, s3
	vx_join	t5
.LBB0_77:                               # %join_stub267
                                        #   in Loop: Header=BB0_7 Depth=1
	lui	s5, 260096
	vx_join	s2
	lw	s3, 280(sp)                     # 4-byte Folded Reload
	fsw	fa4, 0(ra)
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	lw	a6, 116(sp)                     # 4-byte Folded Reload
	lw	t2, 272(sp)                     # 4-byte Folded Reload
	or	s4, t2, a6
	csrr	ra, tmask
	lw	s8, 140(sp)                     # 4-byte Folded Reload
	lw	s9, 128(sp)                     # 4-byte Folded Reload
	lw	s2, 268(sp)                     # 4-byte Folded Reload
	j	.LBB0_80
.LBB0_78:                               #   in Loop: Header=BB0_80 Depth=2
	lui	a6, 782336
	fmv.w.x	fa3, a6
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(s6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(s7)
	fmadd.s	fa3, fa4, fa2, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(t1)
	fcvt.w.s	a6, fa3, rtz
	fcvt.s.w	fa3, a6
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(s11)
	fmadd.s	fa4, fa3, fa0, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(a4)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(a5)
	fmadd.s	fa2, fa4, fa2, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi11)(a3)
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa0
	fmadd.s	fa3, fa4, fa3, ft0
	lui	t2, 258048
	fmv.w.x	fa2, t2
	slli	a6, a6, 23
	add	a6, a6, s5
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	fmv.w.x	fa3, a6
	fmul.s	fa4, fa4, fa3
.LBB0_79:                               # %join_stub265
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	t5
	fsw	fa4, 0(s2)
	addi	s2, s2, 64
	addi	s9, s9, 8
	addi	s8, s8, 2
	xor	a6, s2, t4
	seqz	a6, a6
	vx_pred_n	a6, ra
	bnez	a6, .LBB0_98
.LBB0_80:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	a6, s4, 23
	slt	t2, s8, s4
	xori	t2, t2, 1
	and	t2, a6, t2
	vx_split_n	a6, t2
	fmv.w.x	fa4, t3
	beqz	t2, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_80 Depth=2
	flw	fa4, -640(s2)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa3
.LBB0_82:                               # %join_stub266
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	a6
	flw	fa3, 0(s9)
	fsub.s	fa4, fa4, fa3
	fmv.w.x	fa3, zero
	fle.s	a6, fa6, fa4
	fle.s	t2, fa4, fa3
	and	a6, a6, t2
	vx_split	t5, a6
	bnez	a6, .LBB0_78
# %bb.83:                               #   in Loop: Header=BB0_80 Depth=2
	feq.s	a6, fa4, fa4
	xori	t2, a6, 1
	vx_split	a6, t2
	bnez	t2, .LBB0_97
# %bb.84:                               #   in Loop: Header=BB0_80 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(s3)
	flt.s	t2, fa2, fa4
	vx_split	t3, t2
	lui	s0, 522240
	fmv.w.x	fa2, s0
	bnez	t2, .LBB0_96
# %bb.85:                               #   in Loop: Header=BB0_80 Depth=2
	lw	t2, 276(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(t2)
	flt.s	t2, fa4, fa2
	vx_split	s0, t2
	bnez	t2, .LBB0_95
# %bb.86:                               #   in Loop: Header=BB0_80 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(a1)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	t2, fa1, fa2
	lui	s1, 258048
	fmv.w.x	fa3, s1
	xor	t2, t2, zero
	snez	t2, t2
	vx_split	s3, t2
	fmv.s	fa1, fa3
	bnez	t2, .LBB0_88
# %bb.87:                               #   in Loop: Header=BB0_80 Depth=2
	lui	t2, 782336
	fmv.w.x	fa1, t2
.LBB0_88:                               #   in Loop: Header=BB0_80 Depth=2
	fadd.s	fa2, fa2, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(s6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(s7)
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(t1)
	fcvt.w.s	t2, fa2, rtz
	fcvt.s.w	fa2, t2
	fmadd.s	fa4, fa2, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(s11)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a4)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(a5)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(a3)
	vx_join	s3
	slti	s3, t2, 128
	xori	s1, s3, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	vx_split_n	s3, s1
	beqz	s1, .LBB0_90
# %bb.89:                               #   in Loop: Header=BB0_80 Depth=2
	lui	t2, 520192
	fmv.w.x	fa3, t2
	fmul.s	fa4, fa4, fa3
	fadd.s	fa3, fa4, fa4
	j	.LBB0_94
.LBB0_90:                               #   in Loop: Header=BB0_80 Depth=2
	slti	s1, t2, -126
	slli	t2, t2, 23
	sw	t2, 68(sp)                      # 4-byte Folded Spill
	vx_split_n	t2, s1
	sw	t2, 72(sp)                      # 4-byte Folded Spill
	beqz	s1, .LBB0_92
# %bb.91:                               #   in Loop: Header=BB0_80 Depth=2
	lui	s1, 309248
	lw	t2, 68(sp)                      # 4-byte Folded Reload
	add	t2, t2, s1
	fmv.w.x	fa3, t2
	fmul.s	fa4, fa4, fa3
	lui	t2, 210944
	fmv.w.x	fa3, t2
	fmul.s	fa3, fa4, fa3
	j	.LBB0_93
.LBB0_92:                               #   in Loop: Header=BB0_80 Depth=2
	lw	t2, 68(sp)                      # 4-byte Folded Reload
	add	t2, t2, s5
	fmv.w.x	fa3, t2
	fmul.s	fa3, fa4, fa3
.LBB0_93:                               # %join_stub256
                                        #   in Loop: Header=BB0_80 Depth=2
	lw	t2, 72(sp)                      # 4-byte Folded Reload
	vx_join	t2
.LBB0_94:                               # %join_stub257
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	s3
	lw	s1, 96(sp)                      # 4-byte Folded Reload
	lw	s3, 280(sp)                     # 4-byte Folded Reload
.LBB0_95:                               # %join_stub258
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	s0
	fmv.s	fa2, fa3
.LBB0_96:                               # %join_stub259
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	t3
	fmv.s	fa4, fa2
	lui	t3, 1046528
.LBB0_97:                               # %join_stub260
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	a6
	j	.LBB0_79
.LBB0_98:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 208(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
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
	lw	s2, 168(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(s2)
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	#APP
	csrr	a1, 3281
	#NO_APP
	lw	s9, 160(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_100
# %bb.99:                               #   in Loop: Header=BB0_7 Depth=1
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	lw	a2, 272(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	lw	a3, 232(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, a3, a2
	#NO_APP
	lw	t6, 36(sp)                      # 4-byte Folded Reload
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	lw	a3, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_100:                              #   in Loop: Header=BB0_7 Depth=1
	lw	a1, 232(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t0
	#NO_APP
	csrr	a1, tmask
	lw	a2, 268(sp)                     # 4-byte Folded Reload
	lw	a3, 156(sp)                     # 4-byte Folded Reload
	lw	s4, 136(sp)                     # 4-byte Folded Reload
	lw	ra, 132(sp)                     # 4-byte Folded Reload
	lw	s7, 112(sp)                     # 4-byte Folded Reload
	lui	s8, 4096
	li	s11, 120
	lw	t6, 104(sp)                     # 4-byte Folded Reload
	lui	s0, 817152
	li	s5, 112
	li	s6, 126
	j	.LBB0_103
.LBB0_101:                              #   in Loop: Header=BB0_103 Depth=2
	slli	a6, t2, 18
	srli	a6, a6, 31
	add	t2, t2, t6
	add	a6, t2, a6
	srli	a6, a6, 13
	or	a4, a6, a4
.LBB0_102:                              # %join_stub264
                                        #   in Loop: Header=BB0_103 Depth=2
	vx_join	a5
	sh	a4, 0(a3)
	addi	a3, a3, 32
	addi	a2, a2, 64
	xor	a4, a3, a0
	seqz	a4, a4
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_110
.LBB0_103:                              #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 0(a2)
	slli	a5, a4, 1
	srli	a4, a4, 31
	srli	t2, a5, 1
	slli	a4, a4, 15
	add	a5, t2, s0
	srli	a5, a5, 24
	sltiu	a6, a5, 15
	vx_split	a5, a6
	bnez	a6, .LBB0_101
# %bb.104:                              #   in Loop: Header=BB0_103 Depth=2
	sltu	t1, t2, s4
	vx_split	a6, t1
	bnez	t1, .LBB0_109
# %bb.105:                              #   in Loop: Header=BB0_103 Depth=2
	srli	t3, t2, 23
	sltiu	t5, t3, 113
	vx_split_n	t1, t5
	beqz	t5, .LBB0_107
# %bb.106:                              #   in Loop: Header=BB0_103 Depth=2
	sub	t5, s6, t3
	slli	t2, t2, 9
	li	s3, 125
	sub	t3, s3, t3
	srli	t2, t2, 9
	li	s3, -1
	sll	t3, s3, t3
	lui	s3, 2048
	or	t2, t2, s3
	not	t3, t3
	add	t3, t2, t3
	srl	t2, t2, t5
	andi	t2, t2, 1
	add	t2, t3, t2
	srl	t2, t2, t5
	or	a4, t2, a4
	j	.LBB0_108
.LBB0_107:                              #   in Loop: Header=BB0_103 Depth=2
	lui	t3, 522240
	sltu	t3, t3, t2
	slli	t2, t2, 10
	srli	t2, t2, 23
	lw	t5, 240(sp)                     # 4-byte Folded Reload
	or	t2, t2, t5
	czero.eqz	t2, t2, t3
	lw	t5, 236(sp)                     # 4-byte Folded Reload
	czero.nez	t3, t5, t3
	or	a4, t3, a4
	or	a4, t2, a4
.LBB0_108:                              # %join_stub261
                                        #   in Loop: Header=BB0_103 Depth=2
	vx_join	t1
	lui	t3, 1046528
.LBB0_109:                              # %join_stub262
                                        #   in Loop: Header=BB0_103 Depth=2
	vx_join	a6
	j	.LBB0_102
.LBB0_110:                              #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	lw	a6, 256(sp)                     # 4-byte Folded Reload
	add	a1, a6, a1
	lw	a4, 244(sp)                     # 4-byte Folded Reload
	slli	a2, a4, 1
	lw	a5, 248(sp)                     # 4-byte Folded Reload
	or	a3, a5, a4
	add	a4, a5, a4
	slli	a5, a5, 1
	slli	a6, a6, 9
	lw	t2, 176(sp)                     # 4-byte Folded Reload
	add	a2, t2, a2
	slli	a3, a3, 1
	slli	a4, a4, 1
	lw	t1, 252(sp)                     # 4-byte Folded Reload
	or	t1, a6, t1
	#APP
	csrr	a6, ng
	#NO_APP
	slli	a1, a1, 2
	add	a2, a2, a5
	add	a3, t2, a3
	add	a4, a4, t2
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	add	t1, a1, t1
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	sub	t2, a1, a6
	li	t6, -16
	lui	a6, 256
.LBB0_111:                              #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(a5)
	flw	fa4, -1024(t1)
	flw	fa3, -1016(t1)
	flw	fa2, -1008(t1)
	flw	fa1, -1000(t1)
	flw	ft1, 0(t1)
	flw	ft3, 8(t1)
	flw	ft5, 16(t1)
	flw	ft7, 24(t1)
	flw	fa0, -992(t1)
	flw	ft10, -984(t1)
	flw	ft11, -976(t1)
	flw	fs1, -968(t1)
	flw	fs2, 32(t1)
	flw	fs3, 40(t1)
	flw	fs4, 48(t1)
	flw	fs5, 56(t1)
	flw	fs6, 8(a5)
	flw	fs9, 8(a3)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, ft10
	fmul.s	fa2, fa5, ft11
	fmul.s	fa4, fa5, fs1
	flw	fs10, 32(a4)
	flw	fs11, 40(a4)
	fmul.s	ft1, ft1, fs6
	fmul.s	ft3, fs6, ft3
	fmul.s	ft5, fs6, ft5
	fmul.s	ft7, fs6, ft7
	fmul.s	fs1, fs6, fs2
	fmul.s	fa1, fs6, fs3
	fmul.s	fa3, fs6, fs4
	fmul.s	fa5, fs6, fs5
	or	a1, t2, a6
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	fsw	ft0, -1024(t1)
	fsw	ft2, -1016(t1)
	fsw	ft4, -1008(t1)
	fsw	ft6, -1000(t1)
	fsw	ft1, 0(t1)
	fsw	ft3, 8(t1)
	fsw	ft5, 16(t1)
	fsw	ft7, 24(t1)
	fsw	fs0, -992(t1)
	fsw	fa0, -984(t1)
	fsw	fa2, -976(t1)
	fsw	fa4, -968(t1)
	fsw	fs1, 32(t1)
	fsw	fa1, 40(t1)
	fsw	fa3, 48(t1)
	fsw	fa5, 56(t1)
	addi	t6, t6, 16
	addi	t2, t2, 256
	addi	t1, t1, 64
	bltu	t6, s5, .LBB0_111
# %bb.112:                              #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa4, 0(ra)
	flw	fa3, 0(s2)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 164(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	flw	fa5, 0(s9)
	lw	s5, 220(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(s5)
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	lw	a5, 264(sp)                     # 4-byte Folded Reload
	addi	a5, a5, 1
	lw	t1, 260(sp)                     # 4-byte Folded Reload
	mv	s3, s1
	slt	a1, t1, s1
	xori	a1, a1, 1
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	vx_pred_n	a1, a2
	beqz	a1, .LBB0_7
# %bb.113:                              # %.loopexit18.loopexit
	lw	s0, 20(sp)                      # 4-byte Folded Reload
	lw	s5, 16(sp)                      # 4-byte Folded Reload
	lw	s1, 12(sp)                      # 4-byte Folded Reload
	lw	s2, 8(sp)                       # 4-byte Folded Reload
	lw	s10, 4(sp)                      # 4-byte Folded Reload
	lw	a6, 100(sp)                     # 4-byte Folded Reload
	lw	a7, 64(sp)                      # 4-byte Folded Reload
	j	.LBB0_115
.LBB0_114:
	slli	a7, s3, 7
.LBB0_115:                              # %.loopexit18
	csrr	a0, tmask
	j	.LBB0_117
.LBB0_116:                              # %join_stub263
                                        #   in Loop: Header=BB0_117 Depth=1
	vx_join	a1
	sltiu	a1, s5, 2032
	addi	s5, s5, 16
	addi	s1, s1, 64
	xori	a1, a1, 1
	vx_pred_n	a1, a0
	bnez	a1, .LBB0_119
.LBB0_117:                              # =>This Inner Loop Header: Depth=1
	srli	a3, s5, 7
	andi	a1, s5, 127
	or	a4, a3, s10
	or	a2, a1, a7
	slti	a1, a4, 23
	slti	a5, a2, 128
	and	a5, a1, a5
	vx_split_n	a1, a5
	beqz	a5, .LBB0_116
# %bb.118:                              #   in Loop: Header=BB0_117 Depth=1
	slli	a3, a3, 2
	add	a4, a4, a6
	add	a3, s2, a3
	slli	a4, a4, 9
	flw	fa5, 0(s1)
	flw	fa4, 0(a3)
	add	a4, s0, a4
	slli	a2, a2, 2
	add	a2, a4, a2
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a2)
	j	.LBB0_116
.LBB0_119:
	lw	ra, 492(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 496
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
