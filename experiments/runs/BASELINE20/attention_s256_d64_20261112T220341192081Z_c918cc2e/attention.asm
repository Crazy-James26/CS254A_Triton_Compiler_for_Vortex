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
	addi	sp, sp, -512
	sw	ra, 508(sp)                     # 4-byte Folded Spill
	sw	a0, 304(sp)
	#APP
	csrr	t1, 3283
	#NO_APP
	#APP
	csrr	s7, 3289
	#NO_APP
	#APP
	csrr	t6, 3295
	#NO_APP
	sltiu	s0, t1, 1024
	slli	a1, t1, 1
	vx_split_n	t5, s0
	slli	s5, s7, 1
	sw	t1, 300(sp)                     # 4-byte Folded Spill
	beqz	s0, .LBB0_6
# %bb.1:
	#APP
	csrr	a5, 3287
	#NO_APP
	#APP
	csrr	a4, 3286
	#NO_APP
	add	a2, t6, a1
	csrr	a3, tmask
	li	a7, 1
	slli	a6, a5, 8
	slli	t0, a4, 4
	slli	a4, a4, 10
	slli	a5, a5, 15
	add	a6, t0, a6
	slli	a7, a7, 11
	mv	t0, t1
	j	.LBB0_3
.LBB0_2:                                # %join_stub442
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	t1
	sh	t2, 0(a2)
	add	t0, t0, s7
	add	a2, a2, s5
	sltiu	t1, t0, 1024
	xori	t1, t1, 1
	vx_pred_n	t1, a3
	bnez	t1, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	t2, 0
	srli	t1, t0, 6
	or	t1, t1, a6
	slt	t3, t1, a7
	vx_split_n	t1, t3
	beqz	t3, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	andi	t2, t0, 63
	lw	t3, 0(a0)
	andi	t4, t0, 960
	or	t4, t4, a4
	slli	t4, t4, 1
	add	t4, a5, t4
	add	t3, t3, t4
	slli	t2, t2, 1
	add	t2, t3, t2
	lh	t2, 0(t2)
	j	.LBB0_2
.LBB0_5:                                # %.loopexit44.loopexit
	lw	t1, 300(sp)                     # 4-byte Folded Reload
.LBB0_6:                                # %join_stub443
	vx_join	t5
	#APP
	csrr	t5, 3280
	#NO_APP
	#APP
	csrr	s8, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
	addi	a2, t6, 2047
	vx_split_n	a7, s0
	slli	s2, s7, 2
	beqz	s0, .LBB0_9
# %bb.7:                                # %.preheader42.preheader
	slli	a3, t1, 2
	add	a3, a3, t6
	addi	a3, a3, 2047
	addi	a3, a3, 1
	csrr	a4, tmask
	mv	a5, t1
.LBB0_8:                                # %.preheader42
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s7
	add	a3, a3, s2
	sltiu	a6, a5, 1024
	vx_pred	a6, a4
	bnez	a6, .LBB0_8
.LBB0_9:                                # %join_stub441
	addi	a2, a2, 1
	sw	a2, 96(sp)                      # 4-byte Folded Spill
	slli	a2, t1, 2
	sw	a2, 172(sp)                     # 4-byte Folded Spill
	vx_join	a7
	li	a2, 3
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
	slli	s11, a2, 11
	sltiu	s6, t1, 16
	vx_split_n	a2, s6
	beqz	s6, .LBB0_12
# %bb.10:                               # %.preheader40.preheader
	slli	a4, t1, 2
	csrr	a3, tmask
	add	a4, a4, s11
	add	a4, t6, a4
	lui	a5, 1046528
	mv	a6, t1
.LBB0_11:                               # %.preheader40
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s7
	add	a4, a4, s2
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_11
.LBB0_12:                               # %join_stub440
	add	a3, t6, s11
	sw	a3, 92(sp)                      # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
	lui	a2, 2
	addi	a3, a2, -1984
	vx_split_n	a2, s6
	beqz	s6, .LBB0_15
# %bb.13:                               # %.preheader38.preheader
	slli	a4, t1, 2
	add	a4, s11, a4
	add	a4, a4, t6
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, t1
.LBB0_14:                               # %.preheader38
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s7
	add	a4, a4, s2
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_14
.LBB0_15:                               # %join_stub439
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	add	a3, t6, a3
	sw	a3, 16(sp)                      # 4-byte Folded Spill
	vx_join	a2
	li	a2, 0
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
	lui	a4, 3
	srli	a6, t1, 2
	lui	a5, 4
	andi	a7, t1, -4
	sw	a7, 88(sp)                      # 4-byte Folded Spill
	addi	a7, s11, 128
	add	a3, a1, t6
	slli	t0, t1, 7
	slli	ra, s7, 7
	lw	t1, 172(sp)                     # 4-byte Folded Reload
	add	t1, t1, t6
	fmv.w.x	fs2, zero
	lui	s10, 2048
	lui	s3, 2
	addi	t2, s3, -1920
	addi	t3, a4, -1920
	slli	t4, a6, 8
	sw	t4, 168(sp)                     # 4-byte Folded Spill
	slli	a6, a6, 7
	addi	t4, a4, 128
	addi	a4, a4, 192
	mv	s4, t6
	addi	s9, a5, -704
	sw	t5, 292(sp)                     # 4-byte Folded Spill
	addi	t5, a5, -1728
	addi	t6, a5, -1712
	addi	s0, a5, -1696
	addi	s1, a5, -1680
	mv	a1, s11
	add	s11, a3, a7
	sw	s11, 120(sp)                    # 4-byte Folded Spill
	add	a7, s4, a7
	sw	a7, 84(sp)                      # 4-byte Folded Spill
	andi	a7, t0, -512
	addi	s3, s3, 128
	sw	s3, 288(sp)                     # 4-byte Folded Spill
	add	t0, t0, s4
	add	s11, t1, a1
	addi	s3, a5, -1792
	add	t2, s4, t2
	sw	t2, 164(sp)                     # 4-byte Folded Spill
	lw	t2, 300(sp)                     # 4-byte Folded Reload
	add	a1, s4, t3
	slli	a5, a6, 1
	add	a5, s4, a5
	add	t5, a5, t5
	sw	t5, 136(sp)                     # 4-byte Folded Spill
	lw	t5, 292(sp)                     # 4-byte Folded Reload
	add	t6, a5, t6
	sw	t6, 132(sp)                     # 4-byte Folded Spill
	add	s0, a5, s0
	sw	s0, 80(sp)                      # 4-byte Folded Spill
	add	a5, a5, s1
	sw	a5, 76(sp)                      # 4-byte Folded Spill
	add	a5, t0, t3
	add	t3, t1, t3
	sw	t3, 48(sp)                      # 4-byte Folded Spill
	add	t3, a3, s3
	add	s3, t1, s3
	add	t1, t1, t4
	add	t0, t0, t4
	add	t4, s4, t4
	sw	t4, 296(sp)                     # 4-byte Folded Spill
	add	a4, s4, a4
	sw	a4, 72(sp)                      # 4-byte Folded Spill
	add	s9, s4, s9
	slli	a6, a6, 2
	add	a7, a7, s4
	sw	s4, 20(sp)                      # 4-byte Folded Spill
	lw	a3, 288(sp)                     # 4-byte Folded Reload
	add	a3, s4, a3
	sw	a3, 68(sp)                      # 4-byte Folded Spill
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	add	a1, a1, a6
	addi	a3, a7, 256
	sw	a3, 60(sp)                      # 4-byte Folded Spill
	addi	a5, a5, 4
	sw	a5, 36(sp)                      # 4-byte Folded Spill
	addi	a3, t0, 252
	sw	a3, 32(sp)                      # 4-byte Folded Spill
	addi	a3, t3, 64
	sw	a3, 28(sp)                      # 4-byte Folded Spill
	li	t6, 56
	lui	s0, 1046528
	#APP
	csrr	a3, 3286
	#NO_APP
	sw	s11, 128(sp)                    # 4-byte Folded Spill
	addi	a4, s11, 64
	sw	a4, 116(sp)                     # 4-byte Folded Spill
	addi	a4, t1, 64
	sw	a4, 112(sp)                     # 4-byte Folded Spill
	sw	t1, 40(sp)                      # 4-byte Folded Spill
	addi	a4, t1, 128
	sw	a4, 108(sp)                     # 4-byte Folded Spill
	addi	a4, s3, 1344
	sw	a4, 104(sp)                     # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	addi	a4, s3, 1408
	sw	a4, 100(sp)                     # 4-byte Folded Spill
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 64
	sw	a1, 56(sp)                      # 4-byte Folded Spill
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	slli	a1, a3, 4
	sw	a1, 156(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 16
	sw	a1, 124(sp)                     # 4-byte Folded Spill
	li	a1, 1
	sw	a1, 160(sp)                     # 4-byte Folded Spill
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	sw	s5, 144(sp)                     # 4-byte Folded Spill
	sw	s6, 140(sp)                     # 4-byte Folded Spill
	sw	ra, 152(sp)                     # 4-byte Folded Spill
	j	.LBB0_18
.LBB0_16:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
.LBB0_17:                               # %join_stub420
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a6
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 32
	sw	a1, 160(sp)                     # 4-byte Folded Spill
	mv	a2, s11
.LBB0_18:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_24 Depth 2
                                        #     Child Loop BB0_28 Depth 2
                                        #     Child Loop BB0_30 Depth 2
                                        #     Child Loop BB0_34 Depth 2
                                        #       Child Loop BB0_38 Depth 3
                                        #     Child Loop BB0_47 Depth 2
                                        #     Child Loop BB0_66 Depth 2
                                        #     Child Loop BB0_80 Depth 2
                                        #     Child Loop BB0_84 Depth 2
                                        #     Child Loop BB0_89 Depth 2
                                        #     Child Loop BB0_93 Depth 2
                                        #       Child Loop BB0_95 Depth 3
                                        #       Child Loop BB0_98 Depth 3
                                        #       Child Loop BB0_101 Depth 3
                                        #       Child Loop BB0_104 Depth 3
                                        #     Child Loop BB0_107 Depth 2
                                        #     Child Loop BB0_109 Depth 2
                                        #     Child Loop BB0_113 Depth 2
                                        #     Child Loop BB0_115 Depth 2
	li	a1, 256
	lw	a3, 124(sp)                     # 4-byte Folded Reload
	bge	a3, a1, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a1, 124(sp)                     # 4-byte Folded Reload
.LBB0_20:                               #   in Loop: Header=BB0_18 Depth=1
	li	t4, 2047
	blt	a2, a1, .LBB0_21
	j	.LBB0_116
.LBB0_21:                               #   in Loop: Header=BB0_18 Depth=1
	srli	a1, t2, 11
	seqz	a4, a1
	vx_split_n	a1, a4
	li	a3, 1
	slli	s1, a3, 11
	sw	a4, 244(sp)                     # 4-byte Folded Spill
	beqz	a4, .LBB0_27
# %bb.22:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	csrr	a5, 3287
	#NO_APP
	csrr	a3, tmask
	slli	a4, a5, 8
	slli	a5, a5, 15
	lw	a6, 120(sp)                     # 4-byte Folded Reload
	mv	a7, t2
	j	.LBB0_24
.LBB0_23:                               # %join_stub437
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	t0
	sh	t1, 0(a6)
	add	a7, a7, s7
	add	a6, a6, s5
	sltu	t0, t4, a7
	vx_pred_n	t0, a3
	bnez	t0, .LBB0_26
.LBB0_24:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t1, 0
	srli	t0, a7, 6
	or	t2, t0, a2
	add	t0, t2, a4
	slt	t3, t0, s1
	vx_split_n	t0, t3
	beqz	t3, .LBB0_23
# %bb.25:                               #   in Loop: Header=BB0_24 Depth=2
	lw	t1, 8(a0)
	andi	t3, a7, 63
	slli	t2, t2, 7
	add	t2, a5, t2
	add	t1, t1, t2
	slli	t3, t3, 1
	add	t1, t1, t3
	lh	t1, 0(t1)
	j	.LBB0_23
.LBB0_26:                               # %.loopexit37.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	t2, 300(sp)                     # 4-byte Folded Reload
.LBB0_27:                               # %join_stub438
                                        #   in Loop: Header=BB0_18 Depth=1
	addi	s11, a2, 32
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
	#APP
	csrr	a5, tid
	#NO_APP
	#APP
	csrr	t1, ng
	#NO_APP
	srli	a3, a5, 1
	slli	a1, a5, 1
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	sub	a6, a0, t1
	andi	a0, a5, 1
	andi	a1, a1, 2
	sw	a1, 248(sp)                     # 4-byte Folded Spill
	sw	a3, 252(sp)                     # 4-byte Folded Spill
	slli	a1, a3, 7
	sw	a0, 264(sp)                     # 4-byte Folded Spill
	slli	t0, a0, 2
	or	a4, a1, t0
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	add	a4, a0, a4
	li	a3, -8
	mv	a7, a4
	fmv.s	ft0, fs2
	fmv.s	ft1, fs2
	fmv.s	ft2, fs2
	fmv.s	ft3, fs2
	fmv.s	ft4, fs2
	fmv.s	ft5, fs2
	fmv.s	ft6, fs2
	fmv.s	ft7, fs2
	fmv.s	fs0, fs2
	fmv.s	fs1, fs2
	fmv.s	fa0, fs2
	fmv.s	fa1, fs2
	fmv.s	fa2, fs2
	fmv.s	fa3, fs2
	fmv.s	fa4, fs2
	fmv.s	fa5, fs2
.LBB0_28:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a7)
	flw	fs9, -248(a7)
	flw	fs10, 0(a7)
	flw	fs11, 8(a7)
	or	a1, a6, s10
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
	addi	a3, a3, 8
	addi	a6, a6, 16
	addi	a7, a7, 16
	bltu	a3, t6, .LBB0_28
# %bb.29:                               #   in Loop: Header=BB0_18 Depth=1
	slli	a1, a5, 4
	lw	a3, 64(sp)                      # 4-byte Folded Reload
	add	a3, a3, t0
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	sub	a5, a0, t1
	andi	a1, a1, -32
	slli	a6, a1, 2
	add	a3, a3, a6
	fsw	ft0, 0(a3)
	fsw	ft2, 8(a3)
	fsw	ft4, 16(a3)
	fsw	ft6, 24(a3)
	fsw	ft1, 256(a3)
	fsw	ft3, 264(a3)
	fsw	ft5, 272(a3)
	fsw	ft7, 280(a3)
	fsw	fs0, 32(a3)
	fsw	fa0, 40(a3)
	fsw	fa2, 48(a3)
	fsw	fa4, 56(a3)
	fsw	fs1, 288(a3)
	fsw	fa1, 296(a3)
	fsw	fa3, 304(a3)
	fsw	fa5, 312(a3)
	li	a3, -8
	fmv.s	ft0, fs2
	fmv.s	ft1, fs2
	fmv.s	ft2, fs2
	fmv.s	ft3, fs2
	fmv.s	ft4, fs2
	fmv.s	ft5, fs2
	fmv.s	ft6, fs2
	fmv.s	ft7, fs2
	fmv.s	fs0, fs2
	fmv.s	fs1, fs2
	fmv.s	fa0, fs2
	fmv.s	fa1, fs2
	fmv.s	fa2, fs2
	fmv.s	fa3, fs2
	fmv.s	fa4, fs2
	fmv.s	fa5, fs2
.LBB0_30:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a4)
	flw	fs9, -248(a4)
	flw	fs10, 0(a4)
	flw	fs11, 8(a4)
	or	a1, a5, s10
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
	addi	a3, a3, 8
	addi	a5, a5, 16
	addi	a4, a4, 16
	bltu	a3, t6, .LBB0_30
# %bb.31:                               #   in Loop: Header=BB0_18 Depth=1
	sw	t1, 260(sp)                     # 4-byte Folded Spill
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	add	a6, a0, a6
	sltiu	a1, a2, 256
.Lpcrel_hi0:
	auipc	a4, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a5, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 288(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a0, %pcrel_hi(.LCPI0_3)
	sw	a0, 284(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a0, %pcrel_hi(.LCPI0_4)
	sw	a0, 280(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a0, %pcrel_hi(.LCPI0_5)
	sw	a0, 276(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a0, %pcrel_hi(.LCPI0_6)
	sw	a0, 272(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	t3, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	t4, %pcrel_hi(.LCPI0_8)
	mv	a0, t5
.Lpcrel_hi9:
	auipc	t5, %pcrel_hi(.LCPI0_9)
	sw	t0, 268(sp)                     # 4-byte Folded Spill
	add	a6, a6, t0
	fsw	ft0, 0(a6)
	fsw	ft2, 8(a6)
	fsw	ft4, 16(a6)
	fsw	ft6, 24(a6)
	fsw	ft1, 256(a6)
	fsw	ft3, 264(a6)
	fsw	ft5, 272(a6)
	fsw	ft7, 280(a6)
	fsw	fs0, 32(a6)
	fsw	fa0, 40(a6)
	fsw	fa2, 48(a6)
	fsw	fa4, 56(a6)
	fsw	fs1, 288(a6)
	fsw	fa1, 296(a6)
	fsw	fa3, 304(a6)
	fsw	fa5, 312(a6)
	#APP
	.insn r 11, 4, 0, zero, a0, s8
	#NO_APP
	vx_split_n	a3, s6
.Lpcrel_hi10:
	auipc	t6, %pcrel_hi(.LCPI0_10)
	lui	a6, 260096
	fmv.w.x	fa5, a6
	lui	a6, 520192
	fmv.w.x	fa4, a6
	lui	a6, 253952
	fmv.w.x	fa3, a6
	sw	s1, 256(sp)                     # 4-byte Folded Spill
	beqz	s6, .LBB0_57
# %bb.32:                               # %.preheader391
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a6, tmask
	lw	a7, 36(sp)                      # 4-byte Folded Reload
	mv	t0, t2
	lw	s6, 156(sp)                     # 4-byte Folded Reload
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	lw	s10, 160(sp)                    # 4-byte Folded Reload
	j	.LBB0_34
.LBB0_33:                               #   in Loop: Header=BB0_34 Depth=2
	slli	t1, t0, 2
	add	t0, t0, s7
	add	a7, a7, ra
	lw	s1, 296(sp)                     # 4-byte Folded Reload
	add	t1, s1, t1
	fsw	fa2, 0(t1)
	sltiu	t1, t0, 16
	xori	t1, t1, 1
	vx_pred_n	t1, a6
	bnez	t1, .LBB0_40
.LBB0_34:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_38 Depth 3
	or	s1, t0, s6
	slt	t1, s1, a2
	xori	t1, t1, 1
	and	t1, a1, t1
	vx_split_n	s3, t1
	fmv.w.x	fa2, s0
	beqz	t1, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_34 Depth=2
	slli	t1, t0, 7
	add	t1, a0, t1
	flw	fa2, 0(t1)
	fmul.s	fa2, fa2, fa3
.LBB0_36:                               # %join_stub435
                                        #   in Loop: Header=BB0_34 Depth=2
	vx_join	s3
	mv	s3, s10
	mv	s4, a7
	j	.LBB0_38
.LBB0_37:                               # %join_stub434
                                        #   in Loop: Header=BB0_38 Depth=3
	vx_join	s5
	fmax.s	fa2, fa2, fa1
	addi	s3, s3, 1
	addi	s4, s4, 4
	beq	s3, s11, .LBB0_33
.LBB0_38:                               #   Parent Loop BB0_18 Depth=1
                                        #     Parent Loop BB0_34 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	slt	t1, s1, s3
	sltiu	s5, s3, 256
	not	t1, t1
	and	t1, t1, s5
	vx_split_n	s5, t1
	fmv.w.x	fa1, s0
	beqz	t1, .LBB0_37
# %bb.39:                               #   in Loop: Header=BB0_38 Depth=3
	flw	fa1, 0(s4)
	fmul.s	fa1, fa1, fa3
	j	.LBB0_37
.LBB0_40:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a0, 292(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, s8
	#NO_APP
	csrr	s1, tmask
	lw	s4, 128(sp)                     # 4-byte Folded Reload
	lw	s5, 112(sp)                     # 4-byte Folded Reload
	mv	s10, t2
	lui	a0, 522240
	j	.LBB0_47
.LBB0_41:                               #   in Loop: Header=BB0_47 Depth=2
	fadd.s	fa0, fa0, ft0
	lw	t1, 284(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(t1)
	lw	t1, 280(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(t1)
	lw	t1, 276(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(t1)
	lw	t1, 272(sp)                     # 4-byte Folded Reload
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(t1)
	fcvt.w.s	s3, fa0, rtz
	fcvt.s.w	fa0, s3
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t3)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t4)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t5)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t6)
	vx_join	t0
	slti	t0, s3, 128
	xori	t1, t0, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa5
	fmadd.s	fa2, fa2, fa1, fa5
	vx_split_n	t0, t1
	beqz	t1, .LBB0_52
# %bb.42:                               #   in Loop: Header=BB0_47 Depth=2
	fmul.s	fa2, fa2, fa4
	fadd.s	fa1, fa2, fa2
.LBB0_43:                               # %join_stub413
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	t0
.LBB0_44:                               # %join_stub414
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	a7
.LBB0_45:                               # %join_stub415
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	a6
	fmv.s	fa2, fa1
.LBB0_46:                               # %join_stub433
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	ra
	fsw	fa2, 0(s5)
	add	s10, s10, s7
	add	s5, s5, s2
	add	s4, s4, s2
	sltiu	a6, s10, 16
	xori	a6, a6, 1
	vx_pred_n	a6, s1
	bnez	a6, .LBB0_56
.LBB0_47:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa2, 0(s4)
	flw	fa1, -64(s5)
	fmax.s	fa1, fa2, fa1
	fsub.s	fa2, fa2, fa1
	feq.s	a6, fa2, fa2
	xori	a6, a6, 1
	vx_split	ra, a6
	bnez	a6, .LBB0_46
# %bb.48:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a4)
	flt.s	a7, fa1, fa2
	vx_split	a6, a7
	fmv.w.x	fa1, a0
	bnez	a7, .LBB0_45
# %bb.49:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	t0, fa2, fa1
	vx_split	a7, t0
	fmv.w.x	fa1, zero
	bnez	t0, .LBB0_44
# %bb.50:                               #   in Loop: Header=BB0_47 Depth=2
	lw	t0, 288(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(t0)
	fmv.w.x	ft0, zero
	fmul.s	fa0, fa2, fa1
	fle.s	t0, ft0, fa0
	lui	t1, 258048
	fmv.w.x	fa1, t1
	xor	t0, t0, zero
	snez	t1, t0
	vx_split	t0, t1
	fmv.s	ft0, fa1
	bnez	t1, .LBB0_41
# %bb.51:                               #   in Loop: Header=BB0_47 Depth=2
	lui	t1, 782336
	fmv.w.x	ft0, t1
	j	.LBB0_41
.LBB0_52:                               #   in Loop: Header=BB0_47 Depth=2
	slti	t1, s3, -126
	slli	s6, s3, 23
	vx_split_n	s3, t1
	beqz	t1, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_47 Depth=2
	lui	t1, 309248
	add	s6, s6, t1
	fmv.w.x	fa1, s6
	fmul.s	fa2, fa2, fa1
	lui	t1, 210944
	fmv.w.x	fa1, t1
	fmul.s	fa1, fa2, fa1
	j	.LBB0_55
.LBB0_54:                               #   in Loop: Header=BB0_47 Depth=2
	lui	t1, 260096
	add	s6, s6, t1
	fmv.w.x	fa1, s6
	fmul.s	fa1, fa2, fa1
.LBB0_55:                               # %join_stub412
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s3
	lw	s6, 156(sp)                     # 4-byte Folded Reload
	j	.LBB0_43
.LBB0_56:                               # %.loopexit36.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	ra, 152(sp)                     # 4-byte Folded Reload
	j	.LBB0_58
.LBB0_57:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a0, s8
	#NO_APP
	lw	s6, 156(sp)                     # 4-byte Folded Reload
	lui	a0, 522240
.LBB0_58:                               # %join_stub436
                                        #   in Loop: Header=BB0_18 Depth=1
	fmv.w.x	fa2, s0
	fmv.w.x	fa1, a0
	lui	a0, 782336
	fmv.w.x	fa0, a0
	lui	a0, 258048
	fmv.w.x	ft0, a0
	vx_join	a3
	lw	a0, 292(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, s8
	#NO_APP
	sltiu	a3, t2, 512
	vx_split_n	s4, a3
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	beqz	a3, .LBB0_78
# %bb.59:                               # %.preheader390
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	s5, tmask
	lw	s10, 48(sp)                     # 4-byte Folded Reload
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	mv	s1, t2
	j	.LBB0_66
.LBB0_60:                               #   in Loop: Header=BB0_66 Depth=2
	fadd.s	ft2, ft2, ft3
	lw	t1, 284(sp)                     # 4-byte Folded Reload
	flw	ft3, %pcrel_lo(.Lpcrel_hi3)(t1)
	lw	t1, 280(sp)                     # 4-byte Folded Reload
	flw	ft4, %pcrel_lo(.Lpcrel_hi4)(t1)
	lw	t1, 276(sp)                     # 4-byte Folded Reload
	flw	ft5, %pcrel_lo(.Lpcrel_hi5)(t1)
	lw	t1, 272(sp)                     # 4-byte Folded Reload
	flw	ft6, %pcrel_lo(.Lpcrel_hi6)(t1)
	fcvt.w.s	s6, ft2, rtz
	fcvt.s.w	ft2, s6
	fmadd.s	ft1, ft2, ft3, ft1
	flw	ft3, %pcrel_lo(.Lpcrel_hi7)(t3)
	fmadd.s	ft1, ft2, ft4, ft1
	flw	ft2, %pcrel_lo(.Lpcrel_hi8)(t4)
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(t5)
	fmadd.s	ft5, ft1, ft6, ft5
	fmadd.s	ft3, ft1, ft5, ft3
	fmadd.s	ft2, ft1, ft3, ft2
	fmadd.s	ft2, ft1, ft2, ft4
	flw	ft3, %pcrel_lo(.Lpcrel_hi10)(t6)
	vx_join	s3
	slti	t1, s6, 128
	xori	t1, t1, 1
	fmadd.s	ft2, ft1, ft2, ft3
	fmadd.s	ft2, ft1, ft2, ft0
	fmadd.s	ft2, ft1, ft2, fa5
	fmadd.s	ft1, ft1, ft2, fa5
	vx_split_n	s3, t1
	beqz	t1, .LBB0_73
# %bb.61:                               #   in Loop: Header=BB0_66 Depth=2
	fmul.s	ft1, ft1, fa4
	fadd.s	ft2, ft1, ft1
	lw	s6, 156(sp)                     # 4-byte Folded Reload
.LBB0_62:                               # %join_stub417
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s3
.LBB0_63:                               # %join_stub418
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	t0
.LBB0_64:                               # %join_stub419
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	a7
	fmv.s	ft1, ft2
.LBB0_65:                               # %join_stub430
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	a6
	fsw	ft1, 0(ra)
	add	s1, s1, s7
	add	ra, ra, s2
	add	s10, s10, s2
	sltiu	a6, s1, 512
	xori	a6, a6, 1
	vx_pred_n	a6, s5
	bnez	a6, .LBB0_77
.LBB0_66:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a7, s1, 31
	srli	a6, s1, 5
	or	a7, a7, a2
	or	t0, a6, s6
	slt	a7, t0, a7
	xori	a7, a7, 1
	and	t0, a1, a7
	vx_split_n	a7, t0
	fmv.s	ft1, fa2
	beqz	t0, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_66 Depth=2
	flw	ft1, 0(s10)
	fmul.s	ft1, ft1, fa3
.LBB0_68:                               # %join_stub431
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	a7
	slli	a6, a6, 2
	add	a7, a0, a6
	lw	t0, 296(sp)                     # 4-byte Folded Reload
	add	a6, t0, a6
	flw	ft2, 0(a7)
	flw	ft3, 0(a6)
	fmax.s	ft2, ft2, ft3
	fsub.s	ft1, ft1, ft2
	feq.s	a6, ft1, ft1
	xori	a7, a6, 1
	vx_split	a6, a7
	bnez	a7, .LBB0_65
# %bb.69:                               #   in Loop: Header=BB0_66 Depth=2
	flw	ft2, %pcrel_lo(.Lpcrel_hi0)(a4)
	flt.s	t0, ft2, ft1
	vx_split	a7, t0
	fmv.s	ft2, fa1
	bnez	t0, .LBB0_64
# %bb.70:                               #   in Loop: Header=BB0_66 Depth=2
	flw	ft2, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	t1, ft1, ft2
	vx_split	t0, t1
	fmv.w.x	ft2, zero
	bnez	t1, .LBB0_63
# %bb.71:                               #   in Loop: Header=BB0_66 Depth=2
	lw	t1, 288(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi2)(t1)
	fmul.s	ft2, ft1, ft2
	fmv.w.x	ft3, zero
	fle.s	t1, ft3, ft2
	xor	t1, t1, zero
	snez	t1, t1
	vx_split	s3, t1
	fmv.s	ft3, ft0
	bnez	t1, .LBB0_60
# %bb.72:                               #   in Loop: Header=BB0_66 Depth=2
	fmv.s	ft3, fa0
	j	.LBB0_60
.LBB0_73:                               #   in Loop: Header=BB0_66 Depth=2
	slti	t2, s6, -126
	slli	s6, s6, 23
	vx_split_n	t1, t2
	beqz	t2, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_66 Depth=2
	lui	t2, 309248
	add	s6, s6, t2
	fmv.w.x	ft2, s6
	fmul.s	ft1, ft1, ft2
	lui	t2, 210944
	fmv.w.x	ft2, t2
	fmul.s	ft2, ft1, ft2
	lw	t2, 300(sp)                     # 4-byte Folded Reload
	j	.LBB0_76
.LBB0_75:                               #   in Loop: Header=BB0_66 Depth=2
	lui	t2, 260096
	add	s6, s6, t2
	fmv.w.x	ft2, s6
	fmul.s	ft2, ft1, ft2
	lw	t2, 300(sp)                     # 4-byte Folded Reload
.LBB0_76:                               # %join_stub416
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	t1
	lw	s6, 156(sp)                     # 4-byte Folded Reload
	j	.LBB0_62
.LBB0_77:                               # %.loopexit35.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	ra, 152(sp)                     # 4-byte Folded Reload
.LBB0_78:                               # %join_stub432
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	s4
	lw	t1, 292(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t1, s8
	#NO_APP
	lw	a4, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, a4
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	lw	s10, 144(sp)                    # 4-byte Folded Reload
	li	s1, 2047
	lw	s3, 256(sp)                     # 4-byte Folded Reload
	beqz	a4, .LBB0_81
# %bb.79:                               # %.preheader33.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a4, tmask
	lw	a5, 32(sp)                      # 4-byte Folded Reload
	lw	a6, 44(sp)                      # 4-byte Folded Reload
	mv	a7, t2
.LBB0_80:                               # %.preheader33
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -124(a5)
	flw	fa4, -120(a5)
	flw	fa3, -116(a5)
	flw	fa2, -112(a5)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	flw	fa4, -108(a5)
	flw	fa3, -104(a5)
	flw	fa2, -100(a5)
	flw	fa1, -96(a5)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -92(a5)
	flw	fa3, -88(a5)
	flw	fa2, -84(a5)
	flw	fa1, -80(a5)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -76(a5)
	flw	fa3, -72(a5)
	flw	fa2, -68(a5)
	flw	fa1, -64(a5)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -60(a5)
	flw	fa3, -56(a5)
	flw	fa2, -52(a5)
	flw	fa1, -48(a5)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -44(a5)
	flw	fa3, -40(a5)
	flw	fa2, -36(a5)
	flw	fa1, -32(a5)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -28(a5)
	flw	fa3, -24(a5)
	flw	fa2, -20(a5)
	flw	fa1, -16(a5)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -12(a5)
	flw	fa3, -8(a5)
	flw	fa2, -4(a5)
	flw	fa1, 0(a5)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	add	a7, a7, s7
	add	a5, a5, ra
	sltiu	t0, a7, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a6)
	add	a6, a6, s2
	vx_pred	t0, a4
	bnez	t0, .LBB0_80
.LBB0_81:                               # %join_stub429
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t1, s8
	#NO_APP
	lw	a4, 244(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, a4
	beqz	a4, .LBB0_87
# %bb.82:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	csrr	a7, 3287
	#NO_APP
	#APP
	csrr	a6, 3288
	#NO_APP
	csrr	a4, tmask
	slli	a5, a7, 8
	slli	a6, a6, 6
	slli	a7, a7, 15
	lw	t0, 120(sp)                     # 4-byte Folded Reload
	mv	t1, t2
	j	.LBB0_84
.LBB0_83:                               # %join_stub427
                                        #   in Loop: Header=BB0_84 Depth=2
	vx_join	t3
	sh	t2, 0(t0)
	add	t1, t1, s7
	add	t0, t0, s10
	sltu	t2, s1, t1
	vx_pred_n	t2, a4
	bnez	t2, .LBB0_86
.LBB0_84:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t2, 0
	srli	t3, t1, 6
	andi	t4, t1, 63
	or	t5, t3, a2
	or	t4, t4, a6
	add	t3, t5, a5
	slt	t3, t3, s3
	slti	t6, t4, 64
	and	t6, t6, t3
	vx_split_n	t3, t6
	beqz	t6, .LBB0_83
# %bb.85:                               #   in Loop: Header=BB0_84 Depth=2
	lw	t2, 16(a0)
	slli	t5, t5, 7
	add	t5, a7, t5
	add	t2, t2, t5
	slli	t4, t4, 1
	add	t2, t2, t4
	lh	t2, 0(t2)
	j	.LBB0_83
.LBB0_86:                               # %.loopexit32.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	t2, 300(sp)                     # 4-byte Folded Reload
	lw	t1, 292(sp)                     # 4-byte Folded Reload
.LBB0_87:                               # %join_stub428
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t1, s8
	#NO_APP
	vx_split_n	s1, a3
	beqz	a3, .LBB0_91
# %bb.88:                               # %.preheader30.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	s3, tmask
	lw	s4, 108(sp)                     # 4-byte Folded Reload
	lw	s5, 28(sp)                      # 4-byte Folded Reload
	mv	s6, t2
.LBB0_89:                               # %.preheader30
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s4)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s6, s6, s7
	add	s4, s4, s2
	sh	a0, 0(s5)
	add	s5, s5, s10
	sltiu	a0, s6, 512
	vx_pred	a0, s3
	bnez	a0, .LBB0_89
# %bb.90:                               # %.loopexit31.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	t1, 292(sp)                     # 4-byte Folded Reload
.LBB0_91:                               # %join_stub426
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	s1
	li	s5, 0
	#APP
	.insn r 11, 4, 0, zero, t1, s8
	#NO_APP
	lw	a6, 88(sp)                      # 4-byte Folded Reload
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	add	a6, a0, a6
	lw	t0, 248(sp)                     # 4-byte Folded Reload
	slli	t0, t0, 1
	slli	s6, a0, 6
	slli	a0, a0, 8
	lw	a2, 264(sp)                     # 4-byte Folded Reload
	addi	t2, a2, 2
	addi	t3, a2, 4
	addi	a4, a2, 6
	addi	a1, a2, 8
	sw	a1, 256(sp)                     # 4-byte Folded Spill
	addi	a5, a2, 10
	addi	a1, a2, 12
	sw	a1, 252(sp)                     # 4-byte Folded Spill
	addi	a7, a2, 14
	lw	a1, 260(sp)                     # 4-byte Folded Reload
	sub	a1, s9, a1
	or	t4, s6, t0
	lw	t1, 96(sp)                      # 4-byte Folded Reload
	add	a3, t1, a0
	slli	t5, a6, 6
	slli	t6, a6, 2
	addi	a6, a6, 2
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	add	a0, a0, t0
	sw	a0, 280(sp)                     # 4-byte Folded Spill
	lw	s3, 132(sp)                     # 4-byte Folded Reload
	add	s3, s3, t0
	sw	s3, 276(sp)                     # 4-byte Folded Spill
	lw	ra, 80(sp)                      # 4-byte Folded Reload
	add	s4, ra, t0
	lw	s1, 76(sp)                      # 4-byte Folded Reload
	add	a0, s1, t0
	lw	t0, 268(sp)                     # 4-byte Folded Reload
	add	a3, a3, t0
	sw	a3, 288(sp)                     # 4-byte Folded Spill
	or	a3, t5, a2
	sw	a3, 260(sp)                     # 4-byte Folded Spill
	lw	t0, 72(sp)                      # 4-byte Folded Reload
	add	t6, t0, t6
	sw	t6, 284(sp)                     # 4-byte Folded Spill
	slli	t6, a6, 6
	slli	a6, a6, 2
	sw	a6, 248(sp)                     # 4-byte Folded Spill
	or	a3, t5, t2
	sw	a3, 244(sp)                     # 4-byte Folded Spill
	or	s10, t5, t3
	mv	a3, a4
	or	a4, t5, a4
	sw	a4, 240(sp)                     # 4-byte Folded Spill
	lw	a4, 256(sp)                     # 4-byte Folded Reload
	or	a6, t5, a4
	sw	a6, 236(sp)                     # 4-byte Folded Spill
	or	a6, t5, a5
	sw	a6, 232(sp)                     # 4-byte Folded Spill
	lw	a6, 252(sp)                     # 4-byte Folded Reload
	or	s3, t5, a6
	sw	s3, 228(sp)                     # 4-byte Folded Spill
	or	t5, t5, a7
	sw	t5, 224(sp)                     # 4-byte Folded Spill
	lw	t5, 280(sp)                     # 4-byte Folded Reload
	add	t5, t5, s6
	sw	t5, 280(sp)                     # 4-byte Folded Spill
	lw	s3, 276(sp)                     # 4-byte Folded Reload
	add	s3, s3, s6
	sw	s3, 276(sp)                     # 4-byte Folded Spill
	add	s4, s4, s6
	sw	s4, 272(sp)                     # 4-byte Folded Spill
	add	a0, a0, s6
	sw	a0, 268(sp)                     # 4-byte Folded Spill
	addi	a0, t4, 8
	or	s3, t6, a2
	or	s4, t6, t2
	or	a2, t6, t3
	sw	a2, 216(sp)                     # 4-byte Folded Spill
	or	a2, t6, a3
	sw	a2, 212(sp)                     # 4-byte Folded Spill
	or	a2, t6, a4
	sw	a2, 208(sp)                     # 4-byte Folded Spill
	or	a2, t6, a5
	sw	a2, 204(sp)                     # 4-byte Folded Spill
	or	a2, t6, a6
	sw	a2, 200(sp)                     # 4-byte Folded Spill
	or	a2, t6, a7
	sw	a2, 196(sp)                     # 4-byte Folded Spill
	addi	t6, t4, 128
	addi	t5, t4, 136
	lw	t2, 260(sp)                     # 4-byte Folded Reload
	slli	t2, t2, 2
	lw	a3, 248(sp)                     # 4-byte Folded Reload
	add	a3, t0, a3
	sw	a3, 264(sp)                     # 4-byte Folded Spill
	lw	s6, 244(sp)                     # 4-byte Folded Reload
	slli	s6, s6, 2
	slli	s10, s10, 2
	lw	t3, 240(sp)                     # 4-byte Folded Reload
	slli	t3, t3, 2
	lw	a3, 236(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 2
	lw	t4, 232(sp)                     # 4-byte Folded Reload
	slli	t4, t4, 2
	lw	a2, 228(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 2
	lw	a7, 224(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 2
	lw	a4, 136(sp)                     # 4-byte Folded Reload
	add	a6, a4, a0
	sw	a6, 260(sp)                     # 4-byte Folded Spill
	lw	a5, 132(sp)                     # 4-byte Folded Reload
	add	a6, a5, a0
	sw	a6, 256(sp)                     # 4-byte Folded Spill
	add	a6, ra, a0
	sw	a6, 252(sp)                     # 4-byte Folded Spill
	add	a0, s1, a0
	sw	a0, 248(sp)                     # 4-byte Folded Spill
	add	a0, a4, t6
	sw	a0, 244(sp)                     # 4-byte Folded Spill
	add	a0, a5, t6
	sw	a0, 240(sp)                     # 4-byte Folded Spill
	add	a0, ra, t6
	sw	a0, 236(sp)                     # 4-byte Folded Spill
	add	t6, s1, t6
	sw	t6, 232(sp)                     # 4-byte Folded Spill
	add	t0, t1, t2
	sw	t0, 228(sp)                     # 4-byte Folded Spill
	slli	t0, s3, 2
	add	s6, t1, s6
	sw	s6, 224(sp)                     # 4-byte Folded Spill
	slli	a6, s4, 2
	add	s10, t1, s10
	sw	s10, 220(sp)                    # 4-byte Folded Spill
	lw	s3, 216(sp)                     # 4-byte Folded Reload
	slli	s3, s3, 2
	add	t3, t1, t3
	sw	t3, 216(sp)                     # 4-byte Folded Spill
	lw	s4, 212(sp)                     # 4-byte Folded Reload
	slli	s4, s4, 2
	add	a3, t1, a3
	sw	a3, 212(sp)                     # 4-byte Folded Spill
	lw	t2, 208(sp)                     # 4-byte Folded Reload
	slli	t2, t2, 2
	add	t4, t1, t4
	sw	t4, 208(sp)                     # 4-byte Folded Spill
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 2
	add	a2, t1, a2
	sw	a2, 204(sp)                     # 4-byte Folded Spill
	lw	a3, 200(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 2
	add	a7, t1, a7
	sw	a7, 200(sp)                     # 4-byte Folded Spill
	lw	t4, 196(sp)                     # 4-byte Folded Reload
	slli	t4, t4, 2
	add	t0, t1, t0
	sw	t0, 196(sp)                     # 4-byte Folded Spill
	add	a6, t1, a6
	sw	a6, 192(sp)                     # 4-byte Folded Spill
	add	s3, t1, s3
	sw	s3, 188(sp)                     # 4-byte Folded Spill
	add	s4, t1, s4
	sw	s4, 184(sp)                     # 4-byte Folded Spill
	add	t2, t1, t2
	sw	t2, 180(sp)                     # 4-byte Folded Spill
	add	a0, t1, a0
	sw	a0, 176(sp)                     # 4-byte Folded Spill
	add	t3, t1, a3
	add	t4, t1, t4
	add	a3, a4, t5
	add	t6, a5, t5
	add	ra, ra, t5
	add	s1, s1, t5
	lw	t2, 300(sp)                     # 4-byte Folded Reload
	j	.LBB0_93
.LBB0_92:                               # %join_stub422
                                        #   in Loop: Header=BB0_93 Depth=2
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t0, s8
	#NO_APP
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a0)
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a0)
	flw	fs11, 0(s1)
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	or	a0, s4, a0
	slli	a0, a0, 2
	lw	a2, 288(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, s8
	#NO_APP
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 512(a0)
	fsw	ft3, 520(a0)
	fsw	ft5, 528(a0)
	fsw	ft7, 536(a0)
	fsw	fs0, 32(a0)
	fsw	fa0, 40(a0)
	fsw	fa2, 48(a0)
	fsw	fa4, 56(a0)
	fsw	fs1, 544(a0)
	fsw	fa1, 552(a0)
	fsw	fa3, 560(a0)
	fsw	fa5, 568(a0)
	addi	s5, s4, 16
	li	a0, 48
	bgeu	s4, a0, .LBB0_105
.LBB0_93:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_95 Depth 3
                                        #       Child Loop BB0_98 Depth 3
                                        #       Child Loop BB0_101 Depth 3
                                        #       Child Loop BB0_104 Depth 3
	mv	s4, s5
	sltiu	s5, t2, 128
	slli	a0, s4, 2
	lw	a2, 284(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a2, 264(sp)                     # 4-byte Folded Reload
	flw	fa6, 0(a2)
	lw	a2, 228(sp)                     # 4-byte Folded Reload
	add	a2, a2, a0
	lw	t5, 196(sp)                     # 4-byte Folded Reload
	add	t5, t5, a0
	lw	s3, 224(sp)                     # 4-byte Folded Reload
	add	s3, s3, a0
	lw	s6, 192(sp)                     # 4-byte Folded Reload
	add	s6, s6, a0
	lw	s10, 220(sp)                    # 4-byte Folded Reload
	add	s10, s10, a0
	lw	a7, 188(sp)                     # 4-byte Folded Reload
	add	a7, a7, a0
	lw	a5, 216(sp)                     # 4-byte Folded Reload
	add	a5, a5, a0
	lw	t0, 184(sp)                     # 4-byte Folded Reload
	add	t0, t0, a0
	lw	a4, 212(sp)                     # 4-byte Folded Reload
	add	a4, a4, a0
	lw	t1, 180(sp)                     # 4-byte Folded Reload
	add	t1, t1, a0
	lw	a6, 208(sp)                     # 4-byte Folded Reload
	add	a6, a6, a0
	lw	t2, 176(sp)                     # 4-byte Folded Reload
	add	t2, t2, a0
	flw	fa4, 0(a2)
	flw	fa3, 0(t5)
	flw	fa2, 0(s3)
	flw	fa1, 0(s6)
	lw	a2, 204(sp)                     # 4-byte Folded Reload
	add	a2, a2, a0
	flw	fa0, 0(s10)
	flw	ft5, 0(a7)
	flw	ft6, 0(a5)
	flw	ft7, 0(t0)
	add	a5, t3, a0
	flw	fa7, 0(a4)
	flw	ft8, 0(t1)
	flw	ft9, 0(a6)
	flw	ft10, 0(t2)
	lw	a4, 200(sp)                     # 4-byte Folded Reload
	add	a4, a4, a0
	add	a0, t4, a0
	flw	ft11, 0(a2)
	flw	fs3, 0(a5)
	flw	fs4, 0(a4)
	flw	fs5, 0(a0)
	slli	s10, s4, 1
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	add	s10, a0, s10
	vx_split_n	a0, s5
	lw	t1, 172(sp)                     # 4-byte Folded Reload
	beqz	s5, .LBB0_96
# %bb.94:                               # %.preheader24.preheader
                                        #   in Loop: Header=BB0_93 Depth=2
	csrr	a2, tmask
	mv	s3, t1
	lw	s6, 300(sp)                     # 4-byte Folded Reload
.LBB0_95:                               # %.preheader24
                                        #   Parent Loop BB0_18 Depth=1
                                        #     Parent Loop BB0_93 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	a4, s6, 4
	andi	a5, s6, 15
	slli	a6, a5, 1
	slli	a7, a4, 7
	or	a6, a7, a6
	srli	a7, s6, 3
	srli	a5, a5, 1
	andi	a7, a7, 8
	or	a5, a7, a5
	andi	a7, s3, 4
	add	s6, s6, s7
	add	s3, s3, s2
	andi	a4, a4, 3
	or	a4, a7, a4
	sltiu	a7, s6, 128
	add	a6, s10, a6
	slli	a5, a5, 3
	lh	a6, 0(a6)
	or	a4, a5, a4
	slli	a4, a4, 1
	add	a4, s9, a4
	sh	a6, 0(a4)
	vx_pred	a7, a2
	bnez	a7, .LBB0_95
.LBB0_96:                               # %join_stub425
                                        #   in Loop: Header=BB0_93 Depth=2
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
	fmul.s	fa3, fa6, fs3
	fmul.s	fa4, fa5, fs4
	fmul.s	fa5, fa6, fs5
	vx_join	a0
	lw	t0, 292(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t0, s8
	#NO_APP
	lw	a0, 280(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a0)
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a0)
	flw	fs11, 0(a3)
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, s8
	#NO_APP
	vx_split_n	a0, s5
	lw	t2, 300(sp)                     # 4-byte Folded Reload
	beqz	s5, .LBB0_99
# %bb.97:                               # %.preheader22.preheader
                                        #   in Loop: Header=BB0_93 Depth=2
	csrr	a2, tmask
	mv	s3, t1
	mv	s6, t2
.LBB0_98:                               # %.preheader22
                                        #   Parent Loop BB0_18 Depth=1
                                        #     Parent Loop BB0_93 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	a4, s6, 4
	andi	a5, s6, 15
	slli	a6, a5, 1
	slli	a7, a4, 7
	or	a6, a7, a6
	srli	a7, s6, 3
	srli	a5, a5, 1
	andi	a7, a7, 8
	or	a5, a7, a5
	andi	a7, s3, 4
	add	s6, s6, s7
	add	s3, s3, s2
	andi	a4, a4, 3
	or	a4, a7, a4
	sltiu	a7, s6, 128
	add	a6, s10, a6
	slli	a5, a5, 3
	lh	a6, 1024(a6)
	or	a4, a5, a4
	slli	a4, a4, 1
	add	a4, s9, a4
	sh	a6, 0(a4)
	vx_pred	a7, a2
	bnez	a7, .LBB0_98
.LBB0_99:                               # %join_stub424
                                        #   in Loop: Header=BB0_93 Depth=2
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t0, s8
	#NO_APP
	lw	a0, 276(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 256(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a0)
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a0)
	flw	fs11, 0(t6)
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, s8
	#NO_APP
	vx_split_n	a0, s5
	beqz	s5, .LBB0_102
# %bb.100:                              # %.preheader20.preheader
                                        #   in Loop: Header=BB0_93 Depth=2
	csrr	a2, tmask
	mv	s6, t1
	mv	s3, t2
.LBB0_101:                              # %.preheader20
                                        #   Parent Loop BB0_18 Depth=1
                                        #     Parent Loop BB0_93 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	a4, s3, 4
	andi	a5, s3, 15
	srli	a6, s3, 3
	slli	a7, a4, 6
	or	a7, a7, a5
	srli	a5, a5, 1
	andi	a6, a6, 8
	or	a5, a6, a5
	andi	a6, s6, 4
	add	s3, s3, s7
	add	s6, s6, s2
	andi	a4, a4, 3
	or	a4, a6, a4
	sltiu	a6, s3, 128
	addi	a7, a7, 1024
	slli	a5, a5, 3
	slli	a7, a7, 1
	add	a7, s10, a7
	lh	a7, 0(a7)
	or	a4, a5, a4
	slli	a4, a4, 1
	add	a4, s9, a4
	sh	a7, 0(a4)
	vx_pred	a6, a2
	bnez	a6, .LBB0_101
.LBB0_102:                              # %join_stub423
                                        #   in Loop: Header=BB0_93 Depth=2
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t0, s8
	#NO_APP
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a0)
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a0)
	flw	fs11, 0(ra)
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, s8
	#NO_APP
	vx_split_n	a0, s5
	beqz	s5, .LBB0_92
# %bb.103:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_93 Depth=2
	csrr	a2, tmask
	mv	s5, t1
	mv	s3, t2
.LBB0_104:                              # %.preheader
                                        #   Parent Loop BB0_18 Depth=1
                                        #     Parent Loop BB0_93 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	a4, s3, 4
	andi	a5, s3, 15
	srli	a6, s3, 3
	slli	a7, a4, 6
	or	a7, a7, a5
	srli	a5, a5, 1
	andi	a6, a6, 8
	or	a5, a6, a5
	andi	a6, s5, 4
	add	s3, s3, s7
	add	s5, s5, s2
	andi	a4, a4, 3
	or	a4, a6, a4
	sltiu	a6, s3, 128
	addi	a7, a7, 1536
	slli	a5, a5, 3
	slli	a7, a7, 1
	add	a7, s10, a7
	lh	a7, 0(a7)
	or	a4, a5, a4
	slli	a4, a4, 1
	add	a4, s9, a4
	sh	a7, 0(a4)
	vx_pred	a6, a2
	bnez	a6, .LBB0_104
	j	.LBB0_92
.LBB0_105:                              #   in Loop: Header=BB0_18 Depth=1
	lw	t5, 292(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
	lw	s6, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a7, s6
	lw	ra, 152(sp)                     # 4-byte Folded Reload
	lui	s10, 2048
	beqz	s6, .LBB0_110
# %bb.106:                              # %.preheader29.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	lw	a3, 40(sp)                      # 4-byte Folded Reload
	lw	a4, 104(sp)                     # 4-byte Folded Reload
	mv	a5, t2
	li	t6, 56
.LBB0_107:                              # %.preheader29
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s7
	add	a3, a3, s2
	add	a2, a2, s2
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s2
	vx_pred	a6, a1
	bnez	a6, .LBB0_107
# %bb.108:                              #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
	csrr	a1, tmask
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	lw	a4, 100(sp)                     # 4-byte Folded Reload
	mv	a5, t2
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	lw	s5, 144(sp)                     # 4-byte Folded Reload
.LBB0_109:                              #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	flw	fa3, -1408(a4)
	add	a5, a5, s7
	add	a3, a3, s2
	add	a2, a2, s2
	sltiu	a6, a5, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a4)
	add	a4, a4, s2
	vx_pred	a6, a1
	bnez	a6, .LBB0_109
	j	.LBB0_111
.LBB0_110:                              #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	lw	s5, 144(sp)                     # 4-byte Folded Reload
	li	t6, 56
.LBB0_111:                              # %join_stub421
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a7
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
	vx_split	a6, s6
	bnez	s6, .LBB0_112
	j	.LBB0_16
.LBB0_112:                              # %.preheader27.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	lw	a3, 128(sp)                     # 4-byte Folded Reload
	mv	a4, t2
.LBB0_113:                              # %.preheader27
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s7
	add	a2, a2, s2
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_113
# %bb.114:                              #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, s8
	#NO_APP
	csrr	a1, tmask
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	mv	a4, t2
.LBB0_115:                              #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s7
	add	a2, a2, s2
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_115
	j	.LBB0_17
.LBB0_116:
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	vx_split_n	t2, a1
	beqz	a1, .LBB0_121
# %bb.117:
	#APP
	csrr	a3, 3288
	#NO_APP
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	slli	a1, a1, 10
	lw	t3, 300(sp)                     # 4-byte Folded Reload
	slli	a2, t3, 2
	lw	a4, 20(sp)                      # 4-byte Folded Reload
	add	a2, a2, a4
	addi	a2, a2, 2047
	addi	a2, a2, 1
	slli	a3, a3, 6
	csrr	a4, tmask
	lw	t4, 16(sp)                      # 4-byte Folded Reload
	lw	t5, 156(sp)                     # 4-byte Folded Reload
	j	.LBB0_119
.LBB0_118:                              # %join_stub
                                        #   in Loop: Header=BB0_119 Depth=1
	vx_join	a6
	add	t3, t3, s7
	add	a2, a2, s2
	sltiu	a5, t3, 1024
	xori	a5, a5, 1
	vx_pred_n	a5, a4
	bnez	a5, .LBB0_121
.LBB0_119:                              # =>This Inner Loop Header: Depth=1
	srli	a7, t3, 6
	andi	a5, t3, 63
	or	a6, a7, t5
	or	a5, a5, a3
	slti	a6, a6, 256
	slti	t0, a5, 64
	and	t0, a6, t0
	vx_split_n	a6, t0
	beqz	t0, .LBB0_118
# %bb.120:                              #   in Loop: Header=BB0_119 Depth=1
	flw	fa5, 0(a2)
	slli	a7, a7, 2
	lw	t0, 24(a0)
	andi	t1, t3, 960
	add	a7, t4, a7
	or	t1, t1, a1
	flw	fa4, 0(a7)
	#APP
	csrr	a7, 3287
	#NO_APP
	slli	t1, t1, 2
	add	t0, t0, t1
	fdiv.s	fa5, fa5, fa4
	slli	a7, a7, 16
	add	a7, t0, a7
	slli	a5, a5, 2
	add	a5, a7, a5
	fsw	fa5, 0(a5)
	j	.LBB0_118
.LBB0_121:                              # %join_stub411
	vx_join	t2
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
