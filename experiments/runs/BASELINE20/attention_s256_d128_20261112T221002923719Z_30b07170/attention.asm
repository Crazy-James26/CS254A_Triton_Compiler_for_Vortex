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
	addi	sp, sp, -448
	sw	ra, 444(sp)                     # 4-byte Folded Spill
	sw	a0, 220(sp)
	#APP
	csrr	s11, 3283
	#NO_APP
	#APP
	csrr	s8, 3289
	#NO_APP
	#APP
	csrr	s0, 3295
	#NO_APP
	srli	a1, s11, 11
	slli	t6, s11, 1
	seqz	a2, a1
	vx_split_n	a1, a2
	slli	s7, s8, 1
	sw	a2, 16(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_5
# %bb.1:
	#APP
	csrr	a6, 3287
	#NO_APP
	#APP
	csrr	a5, 3286
	#NO_APP
	add	a2, s0, t6
	csrr	a3, tmask
	li	a4, 1
	slli	a4, a4, 11
	slli	a7, a6, 8
	slli	t0, a5, 4
	slli	a5, a5, 11
	slli	a6, a6, 16
	add	a7, t0, a7
	li	t0, 2047
	mv	t1, s11
	j	.LBB0_3
.LBB0_2:                                # %join_stub236
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	t2
	sh	t3, 0(a2)
	add	t1, t1, s8
	add	a2, a2, s7
	sltu	t2, t0, t1
	vx_pred_n	t2, a3
	bnez	t2, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	t3, 0
	srli	t2, t1, 7
	or	t2, t2, a7
	slt	t4, t2, a4
	vx_split_n	t2, t4
	beqz	t4, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	andi	t3, t1, 127
	lw	t4, 0(a0)
	andi	t5, t1, 1920
	or	t5, t5, a5
	slli	t5, t5, 1
	add	t5, a6, t5
	add	t4, t4, t5
	slli	t3, t3, 1
	add	t3, t4, t3
	lh	t3, 0(t3)
	j	.LBB0_2
.LBB0_5:                                # %join_stub237
	vx_join	a1
	#APP
	csrr	s3, 3280
	#NO_APP
	#APP
	csrr	s4, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	lui	a2, 1
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a3
	slli	s9, s8, 2
	beqz	a3, .LBB0_8
# %bb.6:                                # %.preheader34.preheader
	slli	a3, s11, 2
	add	a4, s0, a2
	add	a3, a3, a4
	csrr	a4, tmask
	mv	a5, s11
.LBB0_7:                                # %.preheader34
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s8
	add	a3, a3, s9
	srli	a6, a5, 11
	seqz	a6, a6
	vx_pred	a6, a4
	bnez	a6, .LBB0_7
.LBB0_8:                                # %join_stub235
	add	a2, s0, a2
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	slli	a2, s11, 2
	sw	a2, 132(sp)                     # 4-byte Folded Spill
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	lui	a1, 3
	sltiu	a3, s11, 16
	vx_split_n	a2, a3
	sw	a3, 120(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_11
# %bb.9:                                # %.preheader32.preheader
	slli	a4, s11, 2
	csrr	a3, tmask
	add	a4, a4, s0
	add	a4, a4, a1
	lui	a5, 1046528
	mv	a6, s11
.LBB0_10:                               # %.preheader32
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s8
	add	a4, a4, s9
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub234
	add	ra, s0, a1
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	lui	a1, 3
	addi	s5, a1, 64
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a3
	beqz	a3, .LBB0_14
# %bb.12:                               # %.preheader30.preheader
	slli	a3, s11, 2
	add	a3, a3, s5
	add	a3, s0, a3
	csrr	a4, tmask
	mv	a5, s11
.LBB0_13:                               # %.preheader30
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s8
	add	a3, a3, s9
	sltiu	a6, a5, 16
	vx_pred	a6, a4
	bnez	a6, .LBB0_13
.LBB0_14:                               # %join_stub233
	add	a3, s0, s5
	sw	a3, 8(sp)                       # 4-byte Folded Spill
	vx_join	a2
	li	s10, 0
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	slli	a5, s11, 3
	srli	a3, s11, 2
	lui	a4, 4
	andi	a6, s11, -4
	sw	a6, 64(sp)                      # 4-byte Folded Spill
	addi	a1, s5, 64
	add	s1, t6, s0
	lw	a7, 132(sp)                     # 4-byte Folded Reload
	add	a7, a7, s0
	slli	t0, s11, 5
	slli	t1, s8, 5
	sw	t1, 136(sp)                     # 4-byte Folded Spill
	li	t1, 1
	fmv.w.x	fs2, zero
	lui	s6, 522240
	lui	a2, 3
	addi	t2, a2, 128
	andi	a5, a5, -32
	slli	t3, a3, 9
	sw	t3, 144(sp)                     # 4-byte Folded Spill
	addi	t3, a4, -1920
	addi	t4, a4, -1408
	addi	t5, a4, -1344
	mv	s2, s0
	addi	s0, a4, -448
	addi	t6, a4, -704
	add	a6, s1, a1
	sw	a6, 88(sp)                      # 4-byte Folded Spill
	add	a1, s2, a1
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	slli	a3, a3, 10
	addi	a4, a4, -1892
	add	t0, t0, s2
	add	a1, a7, a2
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	add	s5, a7, s5
	sw	s5, 84(sp)                      # 4-byte Folded Spill
	slli	t1, t1, 11
	sw	t1, 112(sp)                     # 4-byte Folded Spill
	lui	a1, 1046528
	fmv.w.x	fs3, a1
	fmv.w.x	fs4, s6
	add	t2, s2, t2
	sw	t2, 128(sp)                     # 4-byte Folded Spill
	slli	a1, a5, 2
	add	s5, s2, t4
	add	t5, s2, t5
	sw	t5, 56(sp)                      # 4-byte Folded Spill
	slli	a5, a5, 1
	add	s0, s2, s0
	add	a3, a3, s2
	add	a7, a7, a4
	add	t0, t0, a4
	add	a4, s1, a4
	add	a1, s2, a1
	sw	s2, 12(sp)                      # 4-byte Folded Spill
	add	a5, s2, a5
	addi	a2, a3, 512
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	addi	a2, a7, 484
	sw	a2, 36(sp)                      # 4-byte Folded Spill
	addi	a2, a7, 548
	sw	a2, 80(sp)                      # 4-byte Folded Spill
	addi	a2, a7, 612
	sw	a2, 76(sp)                      # 4-byte Folded Spill
	add	a1, a1, t3
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 1124
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	addi	a1, a4, 1188
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	add	a5, a5, t6
	sw	a5, 44(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 1700
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 1764
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	#APP
	csrr	a1, 3286
	#NO_APP
	sw	t0, 40(sp)                      # 4-byte Folded Spill
	addi	a2, t0, 640
	sw	a2, 20(sp)                      # 4-byte Folded Spill
	sw	a1, 4(sp)                       # 4-byte Folded Spill
	slli	a1, a1, 4
	sw	a1, 212(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 16
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	sw	s11, 140(sp)                    # 4-byte Folded Spill
	sw	s7, 116(sp)                     # 4-byte Folded Spill
	sw	s3, 208(sp)                     # 4-byte Folded Spill
	sw	s4, 204(sp)                     # 4-byte Folded Spill
	sw	ra, 96(sp)                      # 4-byte Folded Spill
	sw	s5, 124(sp)                     # 4-byte Folded Spill
	j	.LBB0_17
.LBB0_15:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
.LBB0_16:                               # %join_stub211
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a6
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	addi	s10, s10, 8
.LBB0_17:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_23 Depth 2
                                        #     Child Loop BB0_26 Depth 2
                                        #     Child Loop BB0_30 Depth 2
                                        #     Child Loop BB0_53 Depth 2
                                        #     Child Loop BB0_72 Depth 2
                                        #     Child Loop BB0_86 Depth 2
                                        #     Child Loop BB0_90 Depth 2
                                        #     Child Loop BB0_94 Depth 2
                                        #     Child Loop BB0_98 Depth 2
                                        #       Child Loop BB0_100 Depth 3
                                        #     Child Loop BB0_103 Depth 2
                                        #     Child Loop BB0_105 Depth 2
                                        #     Child Loop BB0_109 Depth 2
                                        #     Child Loop BB0_111 Depth 2
	li	a1, 256
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	bge	a2, a1, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a1, 92(sp)                      # 4-byte Folded Reload
.LBB0_19:                               #   in Loop: Header=BB0_17 Depth=1
	lui	t4, 4096
	li	t5, 120
	lw	t6, 112(sp)                     # 4-byte Folded Reload
	bge	s10, a1, .LBB0_112
# %bb.20:                               #   in Loop: Header=BB0_17 Depth=1
	sltiu	t3, s11, 1024
	vx_split_n	a1, t3
	beqz	t3, .LBB0_25
# %bb.21:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	csrr	a4, 3287
	#NO_APP
	csrr	a2, tmask
	slli	a3, a4, 8
	slli	a4, a4, 16
	lw	a5, 88(sp)                      # 4-byte Folded Reload
	mv	a6, s11
	j	.LBB0_23
.LBB0_22:                               # %join_stub231
                                        #   in Loop: Header=BB0_23 Depth=2
	vx_join	a7
	sh	t0, 0(a5)
	add	a6, a6, s8
	add	a5, a5, s7
	sltiu	a7, a6, 1024
	xori	a7, a7, 1
	vx_pred_n	a7, a2
	bnez	a7, .LBB0_25
.LBB0_23:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t0, 0
	srli	a7, a6, 7
	or	t1, a7, s10
	add	a7, t1, a3
	slt	t2, a7, t6
	vx_split_n	a7, t2
	beqz	t2, .LBB0_22
# %bb.24:                               #   in Loop: Header=BB0_23 Depth=2
	lw	t0, 8(a0)
	andi	t2, a6, 127
	slli	t1, t1, 8
	add	t1, a4, t1
	add	t0, t0, t1
	slli	t2, t2, 1
	add	t0, t0, t2
	lh	t0, 0(t0)
	j	.LBB0_22
.LBB0_25:                               # %join_stub232
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	#APP
	csrr	a1, tid
	#NO_APP
	#APP
	csrr	a4, ng
	#NO_APP
	srli	a5, a1, 1
	slli	a3, a1, 1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	sw	a4, 108(sp)                     # 4-byte Folded Spill
	sub	a2, a2, a4
	andi	a4, a1, 1
	andi	a3, a3, 2
	sw	a3, 172(sp)                     # 4-byte Folded Spill
	sw	a5, 192(sp)                     # 4-byte Folded Spill
	slli	a1, a5, 8
	sw	a4, 196(sp)                     # 4-byte Folded Spill
	slli	t6, a4, 2
	or	a3, a1, t6
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	add	a3, a1, a3
	li	a4, -8
	fmv.s	ft0, fs2
	fmv.s	ft1, fs2
	fmv.s	ft2, fs2
	fmv.s	ft3, fs2
	fmv.s	ft4, fs2
	fmv.s	ft5, fs2
	fmv.s	ft6, fs2
	fmv.s	ft7, fs2
.LBB0_26:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -512(a3)
	flw	fs9, -504(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a2, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a4, t5, .LBB0_26
# %bb.27:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a4, 192(sp)                     # 4-byte Folded Reload
	slli	a4, a4, 5
	sltiu	a5, s10, 256
.Lpcrel_hi0:
	auipc	a2, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi1:
	auipc	a3, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi2:
	auipc	a1, %pcrel_hi(.LCPI0_3)
	sw	a1, 188(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a1, %pcrel_hi(.LCPI0_4)
	sw	a1, 184(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a1, %pcrel_hi(.LCPI0_5)
	sw	a1, 180(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a7, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi6:
	auipc	t0, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi7:
	auipc	t1, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi8:
	auipc	t2, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi9:
	auipc	a6, %pcrel_hi(.LCPI0_10)
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	add	a4, a1, a4
	sw	t6, 176(sp)                     # 4-byte Folded Spill
	add	a4, a4, t6
	fsw	ft0, 0(a4)
	fsw	ft2, 8(a4)
	fsw	ft4, 16(a4)
	fsw	ft6, 24(a4)
	fsw	ft1, 64(a4)
	fsw	ft3, 72(a4)
	fsw	ft5, 80(a4)
	fsw	ft7, 88(a4)
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	vx_split_n	t6, a1
.Lpcrel_hi10:
	auipc	t4, %pcrel_hi(.LCPI0_11)
	lui	a4, 260096
	fmv.w.x	fa5, a4
	lui	a4, 520192
	fmv.w.x	fa4, a4
.Lpcrel_hi11:
	auipc	t5, %pcrel_hi(.LCPI0_0)
	sw	s10, 216(sp)                    # 4-byte Folded Spill
	beqz	a1, .LBB0_63
# %bb.28:                               #   in Loop: Header=BB0_17 Depth=1
	sw	t6, 200(sp)                     # 4-byte Folded Spill
	addi	s1, s10, 2
	addi	s3, s10, 3
	addi	s4, s10, 4
	addi	s5, s10, 5
	addi	s6, s10, 6
	addi	s7, s10, 7
	csrr	t6, tmask
	lw	s10, 40(sp)                     # 4-byte Folded Reload
	mv	s2, s11
	lw	s11, 36(sp)                     # 4-byte Folded Reload
	j	.LBB0_30
.LBB0_29:                               # %join_stub222
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa3, fa3, fa2
	vx_join	a4
	fmax.s	fa3, fa3, fa1
	add	s2, s2, s8
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	add	s10, s10, a0
	fsw	fa3, 0(s11)
	add	s11, s11, s9
	sltiu	a1, s2, 16
	xori	a1, a1, 1
	vx_pred_n	a1, t6
	bnez	a1, .LBB0_46
.LBB0_30:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	ra, 212(sp)                     # 4-byte Folded Reload
	add	ra, ra, s2
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	slt	a4, ra, a0
	xori	a4, a4, 1
	and	a1, a5, a4
	vx_split_n	a4, a1
	fmv.s	fa3, fs3
	beqz	a1, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa3, -28(s10)
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa3, fa3, fa2
.LBB0_32:                               # %join_stub229
                                        #   in Loop: Header=BB0_30 Depth=2
	vx_join	a4
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	slt	a1, a0, ra
	and	a1, a5, a1
	vx_split_n	a4, a1
	fmv.s	fa1, fs3
	beqz	a1, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa2, -24(s10)
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa1, fa2, fa1
.LBB0_34:                               # %join_stub228
                                        #   in Loop: Header=BB0_30 Depth=2
	vx_join	a4
	slt	a1, ra, s1
	xori	a1, a1, 1
	and	a1, a5, a1
	vx_split_n	a4, a1
	fmv.s	fa2, fs3
	beqz	a1, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa2, -20(s10)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa2, fa2, fa0
.LBB0_36:                               # %join_stub227
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	a4
	slt	a1, ra, s3
	xori	a1, a1, 1
	and	a1, a5, a1
	vx_split_n	a4, a1
	fmv.s	fa3, fs3
	beqz	a1, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa3, -16(s10)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa3, fa3, fa0
.LBB0_38:                               # %join_stub226
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a4
	slt	a1, ra, s4
	xori	a1, a1, 1
	and	a1, a5, a1
	vx_split_n	a4, a1
	fmv.s	fa2, fs3
	beqz	a1, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa2, -12(s10)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa2, fa2, fa0
.LBB0_40:                               # %join_stub225
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	a4
	slt	a1, ra, s5
	xori	a1, a1, 1
	and	a1, a5, a1
	vx_split_n	a4, a1
	fmv.s	fa3, fs3
	beqz	a1, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa3, -8(s10)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa3, fa3, fa0
.LBB0_42:                               # %join_stub224
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	a4
	slt	a1, ra, s6
	xori	a1, a1, 1
	and	a1, a5, a1
	vx_split_n	a4, a1
	fmv.s	fa2, fs3
	beqz	a1, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa2, -4(s10)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa2, fa2, fa0
.LBB0_44:                               # %join_stub223
                                        #   in Loop: Header=BB0_30 Depth=2
	fmax.s	fa3, fa1, fa3
	vx_join	a4
	slt	a1, ra, s7
	xori	a1, a1, 1
	and	a1, a5, a1
	vx_split_n	a4, a1
	fmv.s	fa1, fs3
	beqz	a1, .LBB0_29
# %bb.45:                               #   in Loop: Header=BB0_30 Depth=2
	flw	fa1, 0(s10)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa1, fa1, fa0
	j	.LBB0_29
.LBB0_46:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a0, 208(sp)                     # 4-byte Folded Reload
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	csrr	s1, tmask
	lw	s3, 104(sp)                     # 4-byte Folded Reload
	lw	s4, 80(sp)                      # 4-byte Folded Reload
	lw	s11, 140(sp)                    # 4-byte Folded Reload
	mv	s5, s11
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	lw	s7, 116(sp)                     # 4-byte Folded Reload
	lw	ra, 96(sp)                      # 4-byte Folded Reload
	lw	s10, 216(sp)                    # 4-byte Folded Reload
	lui	s6, 1046528
	j	.LBB0_53
.LBB0_47:                               #   in Loop: Header=BB0_53 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(a1)
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(a1)
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(a7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(t0)
	fcvt.w.s	s10, fa1, rtz
	fcvt.s.w	fa1, s10
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(a6)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t4)
	vx_join	s7
	slti	a1, s10, 128
	xori	a1, a1, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	s7, a1
	beqz	a1, .LBB0_58
# %bb.48:                               #   in Loop: Header=BB0_53 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_49:                               # %join_stub204
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	s7
	lw	s7, 116(sp)                     # 4-byte Folded Reload
	lw	s10, 216(sp)                    # 4-byte Folded Reload
.LBB0_50:                               # %join_stub205
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	s6
	lui	s6, 1046528
.LBB0_51:                               # %join_stub206
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	s2
	fmv.s	fa3, fa2
.LBB0_52:                               # %join_stub221
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	t6
	fsw	fa3, 0(s4)
	add	s5, s5, s8
	add	s4, s4, s9
	add	s3, s3, s9
	sltiu	a1, s5, 16
	xori	a1, a1, 1
	vx_pred_n	a1, s1
	bnez	a1, .LBB0_62
.LBB0_53:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa3, 0(s3)
	flw	fa2, -64(s4)
	fmax.s	fa2, fa3, fa2
	fsub.s	fa3, fa3, fa2
	feq.s	a1, fa3, fa3
	xori	a1, a1, 1
	vx_split	t6, a1
	bnez	a1, .LBB0_52
# %bb.54:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	a1, fa2, fa3
	vx_split	s2, a1
	fmv.s	fa2, fs4
	bnez	a1, .LBB0_51
# %bb.55:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	a1, fa3, fa2
	vx_split	s6, a1
	fmv.w.x	fa2, zero
	bnez	a1, .LBB0_50
# %bb.56:                               #   in Loop: Header=BB0_53 Depth=2
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a1)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a1, fa0, fa1
	lui	a4, 258048
	fmv.w.x	fa2, a4
	xor	a1, a1, zero
	snez	a1, a1
	vx_split	s7, a1
	fmv.s	fa0, fa2
	bnez	a1, .LBB0_47
# %bb.57:                               #   in Loop: Header=BB0_53 Depth=2
	lui	a1, 782336
	fmv.w.x	fa0, a1
	j	.LBB0_47
.LBB0_58:                               #   in Loop: Header=BB0_53 Depth=2
	slti	a1, s10, -126
	slli	a4, s10, 23
	vx_split_n	s10, a1
	beqz	a1, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_53 Depth=2
	lui	a1, 309248
	add	a4, a4, a1
	fmv.w.x	fa2, a4
	fmul.s	fa3, fa3, fa2
	lui	a1, 210944
	fmv.w.x	fa2, a1
	fmul.s	fa2, fa3, fa2
	j	.LBB0_61
.LBB0_60:                               #   in Loop: Header=BB0_53 Depth=2
	lui	a1, 260096
	add	a4, a4, a1
	fmv.w.x	fa2, a4
	fmul.s	fa2, fa3, fa2
.LBB0_61:                               # %join_stub203
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	s10
	j	.LBB0_49
.LBB0_62:                               # %.loopexit28.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s3, 208(sp)                     # 4-byte Folded Reload
	lw	s4, 204(sp)                     # 4-byte Folded Reload
	lw	s5, 124(sp)                     # 4-byte Folded Reload
	lw	t6, 200(sp)                     # 4-byte Folded Reload
	j	.LBB0_64
.LBB0_63:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	lui	s6, 1046528
.LBB0_64:                               # %join_stub230
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 3
	sw	a1, 168(sp)                     # 4-byte Folded Spill
	lui	a1, 782336
	fmv.w.x	fa3, a1
	lui	a1, 258048
	fmv.w.x	fa2, a1
	vx_join	t6
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	sltiu	a1, s11, 128
	vx_split_n	t6, a1
	sw	a1, 200(sp)                     # 4-byte Folded Spill
	beqz	a1, .LBB0_84
# %bb.65:                               # %.preheader185
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	s1, tmask
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	mv	s4, s11
	j	.LBB0_72
.LBB0_66:                               #   in Loop: Header=BB0_72 Depth=2
	fadd.s	fa0, fa0, ft0
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a1)
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a1)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a7)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(t0)
	fcvt.w.s	s10, fa0, rtz
	fcvt.s.w	fa0, s10
	fmadd.s	fa1, fa0, ft0, fa1
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	fa1, fa0, ft1, fa1
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t2)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(a6)
	fmadd.s	ft2, fa1, ft3, ft2
	fmadd.s	ft0, fa1, ft2, ft0
	fmadd.s	fa0, fa1, ft0, fa0
	fmadd.s	fa0, fa1, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t4)
	vx_join	s7
	slti	a1, s10, 128
	xori	a1, a1, 1
	fmadd.s	fa0, fa1, fa0, ft0
	fmadd.s	fa0, fa1, fa0, fa2
	fmadd.s	fa0, fa1, fa0, fa5
	fmadd.s	fa1, fa1, fa0, fa5
	vx_split_n	s7, a1
	beqz	a1, .LBB0_79
# %bb.67:                               #   in Loop: Header=BB0_72 Depth=2
	fmul.s	fa1, fa1, fa4
	fadd.s	fa0, fa1, fa1
	lw	s10, 216(sp)                    # 4-byte Folded Reload
.LBB0_68:                               # %join_stub208
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	s7
	lw	s7, 116(sp)                     # 4-byte Folded Reload
.LBB0_69:                               # %join_stub209
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	s6
	lui	s6, 1046528
.LBB0_70:                               # %join_stub210
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	s5
	fmv.s	fa1, fa0
	lw	s5, 124(sp)                     # 4-byte Folded Reload
.LBB0_71:                               # %join_stub218
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	s2
	fsw	fa1, 0(s3)
	add	s4, s4, s8
	add	s3, s3, s9
	sltiu	a1, s4, 128
	xori	a1, a1, 1
	vx_pred_n	a1, s1
	bnez	a1, .LBB0_83
.LBB0_72:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a1, s4, 7
	srli	s2, s4, 3
	or	a1, a1, s10
	lw	a4, 212(sp)                     # 4-byte Folded Reload
	or	a4, s2, a4
	slt	a1, a4, a1
	xori	a1, a1, 1
	and	a1, a5, a1
	vx_split_n	a4, a1
	fmv.w.x	fa1, s6
	beqz	a1, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_72 Depth=2
	flw	fa1, -640(s3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmul.s	fa1, fa1, fa0
.LBB0_74:                               # %join_stub219
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	a4
	slli	s2, s2, 2
	add	a1, ra, s2
	add	s2, s5, s2
	flw	fa0, 0(a1)
	flw	ft0, 0(s2)
	fmax.s	fa0, fa0, ft0
	fsub.s	fa1, fa1, fa0
	feq.s	a1, fa1, fa1
	xori	a1, a1, 1
	vx_split	s2, a1
	bnez	a1, .LBB0_71
# %bb.75:                               #   in Loop: Header=BB0_72 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	a1, fa0, fa1
	vx_split	s5, a1
	lui	a4, 522240
	fmv.w.x	fa0, a4
	bnez	a1, .LBB0_70
# %bb.76:                               #   in Loop: Header=BB0_72 Depth=2
	flw	fa0, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	a1, fa1, fa0
	vx_split	s6, a1
	fmv.w.x	fa0, zero
	bnez	a1, .LBB0_69
# %bb.77:                               #   in Loop: Header=BB0_72 Depth=2
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(a1)
	fmul.s	fa0, fa1, fa0
	fmv.w.x	ft0, zero
	fle.s	a1, ft0, fa0
	xor	a1, a1, zero
	snez	a1, a1
	vx_split	s7, a1
	fmv.s	ft0, fa2
	bnez	a1, .LBB0_66
# %bb.78:                               #   in Loop: Header=BB0_72 Depth=2
	fmv.s	ft0, fa3
	j	.LBB0_66
.LBB0_79:                               #   in Loop: Header=BB0_72 Depth=2
	slti	a1, s10, -126
	slli	a4, s10, 23
	vx_split_n	s10, a1
	beqz	a1, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_72 Depth=2
	lui	a1, 309248
	add	a4, a4, a1
	fmv.w.x	fa0, a4
	fmul.s	fa1, fa1, fa0
	lui	a1, 210944
	fmv.w.x	fa0, a1
	fmul.s	fa0, fa1, fa0
	j	.LBB0_82
.LBB0_81:                               #   in Loop: Header=BB0_72 Depth=2
	lui	a1, 260096
	add	a4, a4, a1
	fmv.w.x	fa0, a4
	fmul.s	fa0, fa1, fa0
.LBB0_82:                               # %join_stub207
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	s10
	lw	s10, 216(sp)                    # 4-byte Folded Reload
	j	.LBB0_68
.LBB0_83:                               # %.loopexit27.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s3, 208(sp)                     # 4-byte Folded Reload
	lw	s4, 204(sp)                     # 4-byte Folded Reload
.LBB0_84:                               # %join_stub220
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	t6
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, a2
	lw	a7, 136(sp)                     # 4-byte Folded Reload
	lw	t5, 112(sp)                     # 4-byte Folded Reload
	lw	s6, 176(sp)                     # 4-byte Folded Reload
	beqz	a2, .LBB0_87
# %bb.85:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a2, tmask
	lw	a3, 20(sp)                      # 4-byte Folded Reload
	lw	a4, 32(sp)                      # 4-byte Folded Reload
	mv	a5, s11
.LBB0_86:                               # %.preheader25
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -28(a3)
	flw	fa4, -24(a3)
	flw	fa3, -20(a3)
	flw	fa2, -16(a3)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	flw	fa4, -12(a3)
	flw	fa3, -8(a3)
	flw	fa2, -4(a3)
	flw	fa1, 0(a3)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	add	a5, a5, s8
	add	a3, a3, a7
	sltiu	a6, a5, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a4)
	add	a4, a4, s9
	vx_pred	a6, a2
	bnez	a6, .LBB0_86
.LBB0_87:                               # %join_stub217
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	vx_split_n	a1, t3
	beqz	t3, .LBB0_92
# %bb.88:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	csrr	a4, 3287
	#NO_APP
	#APP
	csrr	a3, 3288
	#NO_APP
	csrr	t4, tmask
	slli	a2, a4, 8
	slli	a3, a3, 7
	slli	a4, a4, 16
	lw	a5, 88(sp)                      # 4-byte Folded Reload
	mv	a6, s11
	j	.LBB0_90
.LBB0_89:                               # %join_stub215
                                        #   in Loop: Header=BB0_90 Depth=2
	vx_join	t0
	sh	a7, 0(a5)
	add	a6, a6, s8
	add	a5, a5, s7
	sltiu	a7, a6, 1024
	xori	a7, a7, 1
	vx_pred_n	a7, t4
	bnez	a7, .LBB0_92
.LBB0_90:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a7, 0
	srli	t0, a6, 7
	andi	t1, a6, 127
	or	t2, t0, s10
	or	t1, t1, a3
	add	t0, t2, a2
	slt	t0, t0, t5
	slti	t3, t1, 128
	and	t3, t3, t0
	vx_split_n	t0, t3
	beqz	t3, .LBB0_89
# %bb.91:                               #   in Loop: Header=BB0_90 Depth=2
	lw	a7, 16(a0)
	slli	t2, t2, 8
	add	t2, a4, t2
	add	a7, a7, t2
	slli	t1, t1, 1
	add	a7, a7, t1
	lh	a7, 0(a7)
	j	.LBB0_89
.LBB0_92:                               # %join_stub216
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	vx_split_n	s1, a0
	beqz	a0, .LBB0_96
# %bb.93:                               # %.preheader22.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	s2, tmask
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	lw	s4, 28(sp)                      # 4-byte Folded Reload
	mv	s5, s11
.LBB0_94:                               # %.preheader22
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s3)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s5, s5, s8
	add	s3, s3, s9
	sh	a0, 0(s4)
	add	s4, s4, s7
	sltiu	a0, s5, 128
	vx_pred	a0, s2
	bnez	a0, .LBB0_94
# %bb.95:                               # %.loopexit23.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s3, 208(sp)                     # 4-byte Folded Reload
	lw	s4, 204(sp)                     # 4-byte Folded Reload
.LBB0_96:                               # %join_stub214
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	s1
	li	s10, 0
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	lw	a5, 192(sp)                     # 4-byte Folded Reload
	add	a0, a5, a0
	lw	a4, 172(sp)                     # 4-byte Folded Reload
	slli	a1, a4, 1
	lw	a6, 168(sp)                     # 4-byte Folded Reload
	slli	a2, a6, 1
	or	a3, a6, a4
	add	a4, a6, a4
	slli	a5, a5, 9
	lw	t1, 44(sp)                      # 4-byte Folded Reload
	add	a1, t1, a1
	slli	a3, a3, 1
	slli	a4, a4, 1
	lw	t0, 68(sp)                      # 4-byte Folded Reload
	add	a5, t0, a5
	slli	a6, a0, 9
	slli	a7, a0, 2
	addi	a0, a0, 2
	add	a1, a1, a2
	sw	a1, 192(sp)                     # 4-byte Folded Spill
	add	a3, t1, a3
	sw	a3, 188(sp)                     # 4-byte Folded Spill
	add	a3, a4, t1
	add	a5, a5, s6
	sw	a5, 184(sp)                     # 4-byte Folded Spill
	add	a5, t0, a6
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	add	a7, a1, a7
	sw	a7, 180(sp)                     # 4-byte Folded Spill
	slli	a7, a0, 9
	slli	a0, a0, 2
	add	a7, t0, a7
	add	a0, a1, a0
	sw	a0, 176(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 8
	sw	a0, 172(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 16
	sw	a0, 168(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 24
	sw	a0, 164(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 32
	sw	a0, 160(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 40
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 48
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 56
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	addi	s2, a7, 8
	addi	t1, a7, 16
	addi	t0, a7, 24
	addi	t5, a7, 32
	addi	ra, a7, 40
	addi	a4, a7, 48
	addi	a6, a7, 56
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	sub	a1, s0, a0
	j	.LBB0_98
.LBB0_97:                               # %join_stub213
                                        #   in Loop: Header=BB0_98 Depth=2
	fmul.s	ft0, fa4, fa5
	fmul.s	ft1, fa3, fa6
	fmul.s	ft2, fa5, fa2
	fmul.s	ft3, fa6, fa1
	fmul.s	ft4, fa5, fa0
	fmul.s	ft5, fa6, ft5
	fmul.s	ft6, fa5, ft6
	fmul.s	ft7, fa6, ft7
	fmul.s	fs0, fa5, fa7
	fmul.s	fs1, fa6, ft8
	fmul.s	fa0, fa5, ft9
	fmul.s	fa1, fa6, ft10
	fmul.s	fa2, fa5, ft11
	fmul.s	fa3, fa6, fs5
	fmul.s	fa4, fa5, fs6
	fmul.s	fa5, fa6, fs7
	vx_join	s10
	lw	s3, 208(sp)                     # 4-byte Folded Reload
	lw	s4, 204(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	flw	fs9, 8(a0)
	flw	fs10, 32(a3)
	flw	fs11, 40(a3)
	lw	a0, 144(sp)                     # 4-byte Folded Reload
	or	a0, s11, a0
	slli	a0, a0, 2
	lw	s10, 184(sp)                    # 4-byte Folded Reload
	add	s10, s10, a0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	fsw	ft0, 0(s10)
	fsw	ft2, 8(s10)
	fsw	ft4, 16(s10)
	fsw	ft6, 24(s10)
	fsw	ft1, 1024(s10)
	fsw	ft3, 1032(s10)
	fsw	ft5, 1040(s10)
	fsw	ft7, 1048(s10)
	fsw	fs0, 32(s10)
	fsw	fa0, 40(s10)
	fsw	fa2, 48(s10)
	fsw	fa4, 56(s10)
	fsw	fs1, 1056(s10)
	fsw	fa1, 1064(s10)
	fsw	fa3, 1072(s10)
	fsw	fa5, 1080(s10)
	addi	s10, s11, 16
	li	a0, 112
	bgeu	s11, a0, .LBB0_101
.LBB0_98:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_100 Depth 3
	mv	s11, s10
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	or	a0, s10, a0
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a2, 176(sp)                     # 4-byte Folded Reload
	flw	fa6, 0(a2)
	slli	a0, a0, 2
	add	a2, a5, a0
	add	s6, a7, a0
	lw	s7, 172(sp)                     # 4-byte Folded Reload
	add	s7, s7, a0
	add	s10, s2, a0
	lw	t2, 168(sp)                     # 4-byte Folded Reload
	add	t2, t2, a0
	add	s4, t1, a0
	lw	t3, 164(sp)                     # 4-byte Folded Reload
	add	t3, t3, a0
	add	s3, t0, a0
	lw	t4, 160(sp)                     # 4-byte Folded Reload
	add	t4, t4, a0
	add	s1, t5, a0
	lw	t6, 156(sp)                     # 4-byte Folded Reload
	add	t6, t6, a0
	add	s5, ra, a0
	flw	fa4, 0(a2)
	flw	fa3, 0(s6)
	flw	fa2, 0(s7)
	flw	fa1, 0(s10)
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	add	a2, a2, a0
	flw	fa0, 0(t2)
	flw	ft5, 0(s4)
	flw	ft6, 0(t3)
	flw	ft7, 0(s3)
	add	t2, a4, a0
	flw	fa7, 0(t4)
	flw	ft8, 0(s1)
	flw	ft9, 0(t6)
	flw	ft10, 0(s5)
	lw	t3, 148(sp)                     # 4-byte Folded Reload
	add	t3, t3, a0
	add	a0, a6, a0
	flw	ft11, 0(a2)
	flw	fs5, 0(t2)
	flw	fs6, 0(t3)
	flw	fs7, 0(a0)
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	vx_split_n	s10, a0
	beqz	a0, .LBB0_97
# %bb.99:                               #   in Loop: Header=BB0_98 Depth=2
	slli	a0, s11, 1
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	csrr	a2, tmask
	lw	s6, 132(sp)                     # 4-byte Folded Reload
	lw	s7, 140(sp)                     # 4-byte Folded Reload
.LBB0_100:                              #   Parent Loop BB0_17 Depth=1
                                        #     Parent Loop BB0_98 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	t2, s7, 4
	andi	t3, s7, 15
	slli	t4, t3, 1
	slli	t6, t2, 8
	or	t4, t6, t4
	srli	t6, s7, 3
	srli	t3, t3, 1
	andi	t6, t6, 8
	or	t3, t6, t3
	andi	t6, s6, 4
	add	s7, s7, s8
	add	s6, s6, s9
	andi	t2, t2, 3
	or	t2, t6, t2
	sltiu	t6, s7, 128
	add	t4, a0, t4
	slli	t3, t3, 3
	lh	t4, 0(t4)
	or	t2, t3, t2
	slli	t2, t2, 1
	add	t2, s0, t2
	sh	t4, 0(t2)
	vx_pred	t6, a2
	bnez	t6, .LBB0_100
	j	.LBB0_97
.LBB0_101:                              #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_106
# %bb.102:                              # %.preheader21.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	lw	a3, 72(sp)                      # 4-byte Folded Reload
	lw	s11, 140(sp)                    # 4-byte Folded Reload
	mv	a4, s11
	lw	s7, 116(sp)                     # 4-byte Folded Reload
	lw	ra, 96(sp)                      # 4-byte Folded Reload
	lw	s5, 124(sp)                     # 4-byte Folded Reload
.LBB0_103:                              # %.preheader21
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, -1216(a3)
	add	a4, a4, s8
	add	a2, a2, s9
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s9
	vx_pred	a5, a1
	bnez	a5, .LBB0_103
# %bb.104:                              #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	csrr	a1, tmask
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	mv	a4, s11
	lw	s10, 216(sp)                    # 4-byte Folded Reload
.LBB0_105:                              #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a3)
	flw	fa4, 0(a2)
	flw	fa3, 576(a3)
	add	a4, a4, s8
	add	a2, a2, s9
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 1216(a3)
	add	a3, a3, s9
	vx_pred	a5, a1
	bnez	a5, .LBB0_105
	j	.LBB0_107
.LBB0_106:                              #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	lw	s11, 140(sp)                    # 4-byte Folded Reload
	lw	s7, 116(sp)                     # 4-byte Folded Reload
	lw	ra, 96(sp)                      # 4-byte Folded Reload
	lw	s10, 216(sp)                    # 4-byte Folded Reload
	lw	s5, 124(sp)                     # 4-byte Folded Reload
.LBB0_107:                              # %join_stub212
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	vx_split_n	a6, a1
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_15
# %bb.108:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_109:                              # %.preheader
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s8
	add	a2, a2, s9
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s9
	vx_pred	a5, a1
	bnez	a5, .LBB0_109
# %bb.110:                              #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	csrr	a1, tmask
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	lw	a3, 84(sp)                      # 4-byte Folded Reload
	mv	a4, s11
.LBB0_111:                              #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s8
	add	a2, a2, s9
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s9
	vx_pred	a5, a1
	bnez	a5, .LBB0_111
	j	.LBB0_16
.LBB0_112:
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	vx_split_n	t3, a1
	beqz	a1, .LBB0_117
# %bb.113:
	#APP
	csrr	a4, 3288
	#NO_APP
	lw	a1, 4(sp)                       # 4-byte Folded Reload
	slli	a1, a1, 11
	slli	a2, s11, 2
	lui	a3, 1
	lw	a5, 12(sp)                      # 4-byte Folded Reload
	add	a5, a2, a5
	csrr	a2, tmask
	add	a3, a5, a3
	slli	a4, a4, 7
	li	a5, 2047
	lw	t4, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_115
.LBB0_114:                              # %join_stub
                                        #   in Loop: Header=BB0_115 Depth=1
	vx_join	a7
	add	s11, s11, s8
	add	a3, a3, s9
	sltu	a6, a5, s11
	vx_pred_n	a6, a2
	bnez	a6, .LBB0_117
.LBB0_115:                              # =>This Inner Loop Header: Depth=1
	srli	t0, s11, 7
	andi	a6, s11, 127
	lw	a7, 212(sp)                     # 4-byte Folded Reload
	or	a7, t0, a7
	or	a6, a6, a4
	slti	a7, a7, 256
	slti	t1, a6, 128
	and	t1, a7, t1
	vx_split_n	a7, t1
	beqz	t1, .LBB0_114
# %bb.116:                              #   in Loop: Header=BB0_115 Depth=1
	flw	fa5, 0(a3)
	slli	t0, t0, 2
	lw	t1, 24(a0)
	andi	t2, s11, 1920
	add	t0, t4, t0
	or	t2, t2, a1
	flw	fa4, 0(t0)
	#APP
	csrr	t0, 3287
	#NO_APP
	slli	t2, t2, 2
	add	t1, t1, t2
	fdiv.s	fa5, fa5, fa4
	slli	t0, t0, 17
	add	t0, t1, t0
	slli	a6, a6, 2
	add	a6, t0, a6
	fsw	fa5, 0(a6)
	j	.LBB0_114
.LBB0_117:                              # %join_stub202
	vx_join	t3
	lw	ra, 444(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 448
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
