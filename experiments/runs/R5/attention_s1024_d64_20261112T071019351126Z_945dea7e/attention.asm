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
	addi	sp, sp, -448
	sw	ra, 444(sp)                     # 4-byte Folded Spill
	sw	a0, 248(sp)
	#APP
	csrr	a7, 3283
	#NO_APP
	#APP
	csrr	s4, 3289
	#NO_APP
	#APP
	csrr	s1, 3295
	#NO_APP
	#APP
	csrr	s6, 3282
	#NO_APP
	#APP
	csrr	s7, 3280
	#NO_APP
	#APP
	csrr	a2, 3281
	#NO_APP
	addi	t0, s7, 256
	slli	a1, t0, 4
	sw	a2, 196(sp)                     # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	li	a4, 0
	lui	a2, 524288
	addi	a2, a2, 1
	#APP
	.insn r 11, 6, 0, a2, t0, a2
	#NO_APP
	#APP
	csrr	a2, 3286
	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	slli	a2, a2, 4
	slli	a3, a3, 10
	add	a2, a3, a2
	mv	t6, s1
	#APP
	.insn r4 43, 0, 0, t6, a1, a4, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a2, 1
	#APP
	.insn r 11, 4, 0, zero, t0, s6
	#NO_APP
	sltiu	a3, a7, 1024
	slli	a2, a2, 11
	sw	a2, 24(sp)                      # 4-byte Folded Spill
	vx_split_n	a6, a3
	slli	a2, a7, 2
	sw	a2, 28(sp)                      # 4-byte Folded Spill
	slli	s5, s4, 2
	sw	a3, 20(sp)                      # 4-byte Folded Spill
	beqz	a3, .LBB0_5
# %bb.3:                                # %.preheader28.preheader
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	add	a2, a3, a2
	add	a2, s1, a2
	csrr	a3, tmask
	mv	a4, a7
.LBB0_4:                                # %.preheader28
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s4
	add	a2, a2, s5
	sltiu	a5, a4, 1024
	vx_pred	a5, a3
	bnez	a5, .LBB0_4
.LBB0_5:                                # %join_stub439
	vx_join	a6
	li	s8, 3
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	slli	s8, s8, 11
	sltiu	a3, a7, 16
	vx_split_n	a2, a3
	sw	a7, 164(sp)                     # 4-byte Folded Spill
	sw	a3, 212(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_9
# %bb.6:                                # %.preheader26.preheader
	lw	a4, 28(sp)                      # 4-byte Folded Reload
	add	a4, a4, s8
	csrr	a3, tmask
	add	a4, s1, a4
	lui	a5, 1046528
	mv	a6, a7
.LBB0_7:                                # %.preheader26
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s4
	add	a4, a4, s5
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
# %bb.8:                                # %.loopexit27.loopexit
	lw	a7, 164(sp)                     # 4-byte Folded Reload
.LBB0_9:                                # %join_stub438
	add	ra, s1, s8
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lui	a2, 2
	addi	a3, a2, -1984
	lw	a4, 212(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a4
	beqz	a4, .LBB0_13
# %bb.10:                               # %.preheader24.preheader
	lw	a4, 28(sp)                      # 4-byte Folded Reload
	add	a4, s8, a4
	add	a4, a4, s1
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, a7
.LBB0_11:                               # %.preheader24
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s4
	add	a4, a4, s5
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_11
# %bb.12:                               # %.loopexit25.loopexit
	lw	a7, 164(sp)                     # 4-byte Folded Reload
.LBB0_13:                               # %join_stub437
	sw	t0, 200(sp)                     # 4-byte Folded Spill
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	add	a3, s1, a3
	sw	a3, 8(sp)                       # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lui	a2, 2
	addi	a0, a1, 1
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	lui	a4, 3
	srli	a3, a7, 2
	addi	a1, a1, 2
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	andi	a0, a7, -4
	sw	a0, 140(sp)                     # 4-byte Folded Spill
	lui	a1, 4
	addi	a0, ra, 128
	sw	a0, 136(sp)                     # 4-byte Folded Spill
	slli	a6, a7, 7
	lw	a5, 28(sp)                      # 4-byte Folded Reload
	add	a5, a5, s1
	lw	a7, 164(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 1
	addi	t0, s1, 2047
	lui	t1, 524288
	fmv.w.x	fs2, zero
	addi	t2, a2, -1920
	addi	t3, a4, -1920
	slli	t4, a3, 7
	addi	t5, a4, 128
	addi	a4, a4, 192
	addi	t6, a1, -1728
	addi	s0, a1, -1712
	mv	s9, s1
	addi	s1, a1, -1696
	addi	s2, a1, -1680
	slli	s3, a3, 9
	addi	a2, a2, 128
	add	a6, a6, s9
	add	s8, a5, s8
	addi	a0, a1, -1792
	add	a7, a7, s9
	addi	t0, t0, 1
	sw	t0, 132(sp)                     # 4-byte Folded Spill
	slli	a1, a3, 8
	sw	a1, 128(sp)                     # 4-byte Folded Spill
	slli	a3, a3, 10
	addi	t1, t1, 1
	sw	t1, 72(sp)                      # 4-byte Folded Spill
	add	t2, s9, t2
	sw	t2, 68(sp)                      # 4-byte Folded Spill
	add	t0, s9, t3
	add	a1, s9, t5
	sw	a1, 244(sp)                     # 4-byte Folded Spill
	add	a4, s9, a4
	sw	a4, 124(sp)                     # 4-byte Folded Spill
	add	a1, a6, t3
	add	a6, a6, t5
	add	t5, a5, t5
	add	t3, a5, t3
	sw	t3, 60(sp)                      # 4-byte Folded Spill
	add	a5, a5, a0
	add	a0, a7, a0
	lw	a7, 164(sp)                     # 4-byte Folded Reload
	slli	a4, t4, 1
	slli	t4, t4, 2
	add	s3, s3, s9
	add	a2, s9, a2
	sw	a2, 120(sp)                     # 4-byte Folded Spill
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	add	a3, a2, a3
	add	a4, s9, a4
	sw	t0, 224(sp)                     # 4-byte Folded Spill
	add	t0, t0, t4
	addi	a2, s3, 256
	sw	a2, 112(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 4
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 252
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 64
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	sw	s9, 12(sp)                      # 4-byte Folded Spill
	add	a3, a3, s9
	add	t6, a4, t6
	sw	t6, 108(sp)                     # 4-byte Folded Spill
	add	s0, a4, s0
	sw	s0, 104(sp)                     # 4-byte Folded Spill
	add	s1, a4, s1
	sw	s1, 100(sp)                     # 4-byte Folded Spill
	add	a4, a4, s2
	sw	a4, 96(sp)                      # 4-byte Folded Spill
	addi	a0, a3, 568
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	addi	a0, a3, 512
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	slli	a0, s4, 7
	sw	a0, 228(sp)                     # 4-byte Folded Spill
	slli	a0, s4, 1
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	addi	a0, ra, 176
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	li	a0, 1
	sw	a0, 232(sp)                     # 4-byte Folded Spill
	lui	t1, 2048
	li	t2, 56
	lui	s1, 1046528
	#APP
	csrr	s11, 3286
	#NO_APP
	sw	s8, 172(sp)                     # 4-byte Folded Spill
	addi	a0, s8, 64
	sw	a0, 160(sp)                     # 4-byte Folded Spill
	addi	a0, t5, 64
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	sw	t5, 64(sp)                      # 4-byte Folded Spill
	addi	a0, t5, 128
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 1088
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	sw	a5, 56(sp)                      # 4-byte Folded Spill
	addi	a0, a5, 1152
	sw	a0, 144(sp)                     # 4-byte Folded Spill
	sw	t0, 116(sp)                     # 4-byte Folded Spill
	addi	a0, t0, 64
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	sw	s11, 4(sp)                      # 4-byte Folded Spill
	slli	s11, s11, 4
	addi	a0, s11, 16
	sw	a0, 168(sp)                     # 4-byte Folded Spill
	sw	zero, 40(sp)                    # 4-byte Folded Spill
	li	a0, 0
	lw	t0, 200(sp)                     # 4-byte Folded Reload
	sw	ra, 216(sp)                     # 4-byte Folded Spill
	sw	s11, 220(sp)                    # 4-byte Folded Spill
	j	.LBB0_16
.LBB0_14:                               #   in Loop: Header=BB0_16 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
.LBB0_15:                               # %join_stub426
                                        #   in Loop: Header=BB0_16 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 32
	sw	a0, 232(sp)                     # 4-byte Folded Spill
	mv	a0, s10
.LBB0_16:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_22 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #     Child Loop BB0_28 Depth 2
                                        #       Child Loop BB0_32 Depth 3
                                        #     Child Loop BB0_41 Depth 2
                                        #     Child Loop BB0_59 Depth 2
                                        #     Child Loop BB0_72 Depth 2
                                        #     Child Loop BB0_77 Depth 2
                                        #     Child Loop BB0_79 Depth 2
                                        #     Child Loop BB0_82 Depth 2
                                        #     Child Loop BB0_84 Depth 2
                                        #     Child Loop BB0_88 Depth 2
                                        #     Child Loop BB0_90 Depth 2
	li	a1, 1024
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	bge	a2, a1, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=1
	lw	a1, 168(sp)                     # 4-byte Folded Reload
.LBB0_18:                               #   in Loop: Header=BB0_16 Depth=1
	bge	a0, a1, .LBB0_91
# %bb.19:                               #   in Loop: Header=BB0_16 Depth=1
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_16 Depth=1
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, t0, a1
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a1, a1, 10
	add	a1, a1, a0
	lw	t6, 68(sp)                      # 4-byte Folded Reload
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_21:                               #   in Loop: Header=BB0_16 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, s6
	#NO_APP
	#APP
	csrr	a3, tid
	#NO_APP
	#APP
	csrr	t0, ng
	#NO_APP
	addi	s10, a0, 32
	srli	a5, a3, 1
	slli	a1, a3, 1
	lw	a2, 136(sp)                     # 4-byte Folded Reload
	sub	a4, a2, t0
	slli	a2, a3, 2
	andi	a1, a1, 2
	sw	a1, 180(sp)                     # 4-byte Folded Spill
	sw	a5, 184(sp)                     # 4-byte Folded Spill
	slli	a1, a5, 7
	andi	a2, a2, 4
	sw	a2, 188(sp)                     # 4-byte Folded Spill
	or	a2, a1, a2
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	add	a2, a1, a2
	li	a5, -8
	mv	a6, a2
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
.LBB0_22:                               #   Parent Loop BB0_16 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a6)
	flw	fs9, -248(a6)
	flw	fs10, 0(a6)
	flw	fs11, 8(a6)
	or	a1, a4, t1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	addi	a5, a5, 8
	addi	a4, a4, 16
	addi	a6, a6, 16
	bltu	a5, t2, .LBB0_22
# %bb.23:                               #   in Loop: Header=BB0_16 Depth=1
	andi	t4, a3, 1
	slli	a1, a3, 4
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	sw	t0, 192(sp)                     # 4-byte Folded Spill
	sub	a3, a3, t0
	andi	a1, a1, -32
	sw	t4, 176(sp)                     # 4-byte Folded Spill
	slli	t4, t4, 2
	slli	a4, a1, 2
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	add	a1, a1, a4
	add	a1, a1, t4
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
	li	a5, -8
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
.LBB0_24:                               #   Parent Loop BB0_16 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a2)
	flw	fs9, -248(a2)
	flw	fs10, 0(a2)
	flw	fs11, 8(a2)
	or	a1, a3, t1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	addi	a5, a5, 8
	addi	a3, a3, 16
	addi	a2, a2, 16
	bltu	a5, t2, .LBB0_24
# %bb.25:                               #   in Loop: Header=BB0_16 Depth=1
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	add	a4, a1, a4
	sltiu	a1, a0, 1024
.Lpcrel_hi0:
	auipc	a2, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a3, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a5, %pcrel_hi(.LCPI0_2)
	sw	a5, 240(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a5, %pcrel_hi(.LCPI0_3)
	sw	a5, 236(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a5, %pcrel_hi(.LCPI0_4)
	sw	a5, 208(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a5, %pcrel_hi(.LCPI0_5)
	sw	a5, 204(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	t0, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t1, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	t2, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	t3, %pcrel_hi(.LCPI0_9)
	add	a4, a4, t4
	fsw	ft0, 0(a4)
	fsw	ft2, 8(a4)
	fsw	ft4, 16(a4)
	fsw	ft6, 24(a4)
	fsw	ft1, 256(a4)
	fsw	ft3, 264(a4)
	fsw	ft5, 272(a4)
	fsw	ft7, 280(a4)
	fsw	fs0, 32(a4)
	fsw	fa0, 40(a4)
	fsw	fa2, 48(a4)
	fsw	fa4, 56(a4)
	fsw	fs1, 288(a4)
	fsw	fa1, 296(a4)
	fsw	fa3, 304(a4)
	fsw	fa5, 312(a4)
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a4, 212(sp)                     # 4-byte Folded Reload
	vx_split_n	t5, a4
.Lpcrel_hi10:
	auipc	t4, %pcrel_hi(.LCPI0_10)
	lui	a5, 260096
	fmv.w.x	fa5, a5
	lui	a5, 520192
	fmv.w.x	fa4, a5
	lui	a5, 253952
	fmv.w.x	fa3, a5
	beqz	a4, .LBB0_50
# %bb.26:                               # %.preheader404
                                        #   in Loop: Header=BB0_16 Depth=1
	csrr	t6, tmask
	lw	s0, 52(sp)                      # 4-byte Folded Reload
	mv	s2, a7
	j	.LBB0_28
.LBB0_27:                               #   in Loop: Header=BB0_28 Depth=2
	slli	a4, s2, 2
	add	s2, s2, s4
	lw	a5, 228(sp)                     # 4-byte Folded Reload
	add	s0, s0, a5
	lw	a5, 244(sp)                     # 4-byte Folded Reload
	add	a4, a5, a4
	fsw	fa2, 0(a4)
	sltiu	a4, s2, 16
	xori	a4, a4, 1
	vx_pred_n	a4, t6
	bnez	a4, .LBB0_34
.LBB0_28:                               #   Parent Loop BB0_16 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_32 Depth 3
	or	s3, s2, s11
	slt	a4, s3, a0
	xori	a4, a4, 1
	and	a5, a1, a4
	vx_split_n	a4, a5
	fmv.w.x	fa2, s1
	beqz	a5, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_28 Depth=2
	slli	a5, s2, 7
	lw	a6, 224(sp)                     # 4-byte Folded Reload
	add	a5, a6, a5
	flw	fa2, 0(a5)
	fmul.s	fa2, fa2, fa3
.LBB0_30:                               # %join_stub435
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a4
	lw	s8, 232(sp)                     # 4-byte Folded Reload
	mv	s9, s0
	j	.LBB0_32
.LBB0_31:                               # %join_stub434
                                        #   in Loop: Header=BB0_32 Depth=3
	vx_join	a4
	fmax.s	fa2, fa2, fa1
	addi	s8, s8, 1
	addi	s9, s9, 4
	beq	s8, s10, .LBB0_27
.LBB0_32:                               #   Parent Loop BB0_16 Depth=1
                                        #     Parent Loop BB0_28 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	slt	a4, s3, s8
	sltiu	a5, s8, 1024
	not	a4, a4
	and	a5, a4, a5
	vx_split_n	a4, a5
	fmv.w.x	fa1, s1
	beqz	a5, .LBB0_31
# %bb.33:                               #   in Loop: Header=BB0_32 Depth=3
	flw	fa1, 0(s9)
	fmul.s	fa1, fa1, fa3
	j	.LBB0_31
.LBB0_34:                               #   in Loop: Header=BB0_16 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	csrr	t6, tmask
	lw	s0, 172(sp)                     # 4-byte Folded Reload
	lw	s2, 156(sp)                     # 4-byte Folded Reload
	mv	s3, a7
	j	.LBB0_41
.LBB0_35:                               #   in Loop: Header=BB0_41 Depth=2
	fadd.s	fa0, fa0, ft0
	lw	a5, 236(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(a5)
	lw	a5, 208(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(a5)
	lw	a5, 204(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(t0)
	fcvt.w.s	a5, fa0, rtz
	fcvt.s.w	fa0, a5
	fmadd.s	fa2, fa0, ft0, fa2
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	fa2, fa0, ft1, fa2
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t2)
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(t3)
	fmadd.s	ft2, fa2, ft3, ft2
	fmadd.s	ft0, fa2, ft2, ft0
	fmadd.s	fa0, fa2, ft0, fa0
	fmadd.s	fa0, fa2, fa0, ft1
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t4)
	vx_join	a4
	slti	a4, a5, 128
	xori	a4, a4, 1
	fmadd.s	fa0, fa2, fa0, ft0
	fmadd.s	fa1, fa2, fa0, fa1
	fmadd.s	fa1, fa2, fa1, fa5
	fmadd.s	fa2, fa2, fa1, fa5
	vx_split_n	ra, a4
	beqz	a4, .LBB0_46
# %bb.36:                               #   in Loop: Header=BB0_41 Depth=2
	fmul.s	fa2, fa2, fa4
	fadd.s	fa1, fa2, fa2
.LBB0_37:                               # %join_stub419
                                        #   in Loop: Header=BB0_41 Depth=2
	vx_join	ra
	lw	ra, 216(sp)                     # 4-byte Folded Reload
.LBB0_38:                               # %join_stub420
                                        #   in Loop: Header=BB0_41 Depth=2
	vx_join	s11
	lw	s11, 220(sp)                    # 4-byte Folded Reload
.LBB0_39:                               # %join_stub421
                                        #   in Loop: Header=BB0_41 Depth=2
	vx_join	s9
	fmv.s	fa2, fa1
.LBB0_40:                               # %join_stub433
                                        #   in Loop: Header=BB0_41 Depth=2
	vx_join	s8
	fsw	fa2, 0(s2)
	add	s3, s3, s4
	add	s2, s2, s5
	add	s0, s0, s5
	sltiu	a4, s3, 16
	xori	a4, a4, 1
	vx_pred_n	a4, t6
	bnez	a4, .LBB0_51
.LBB0_41:                               #   Parent Loop BB0_16 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa2, 0(s0)
	flw	fa1, -64(s2)
	fmax.s	fa1, fa2, fa1
	fsub.s	fa2, fa2, fa1
	feq.s	a4, fa2, fa2
	xori	a4, a4, 1
	vx_split	s8, a4
	bnez	a4, .LBB0_40
# %bb.42:                               #   in Loop: Header=BB0_41 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	a4, fa1, fa2
	vx_split	s9, a4
	lui	a5, 522240
	fmv.w.x	fa1, a5
	bnez	a4, .LBB0_39
# %bb.43:                               #   in Loop: Header=BB0_41 Depth=2
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	a4, fa2, fa1
	vx_split	s11, a4
	fmv.w.x	fa1, zero
	bnez	a4, .LBB0_38
# %bb.44:                               #   in Loop: Header=BB0_41 Depth=2
	lw	a4, 240(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(a4)
	fmv.w.x	ft0, zero
	fmul.s	fa0, fa2, fa1
	fle.s	a4, ft0, fa0
	lui	a5, 258048
	fmv.w.x	fa1, a5
	xor	a4, a4, zero
	snez	a5, a4
	vx_split	a4, a5
	fmv.s	ft0, fa1
	bnez	a5, .LBB0_35
# %bb.45:                               #   in Loop: Header=BB0_41 Depth=2
	lui	a5, 782336
	fmv.w.x	ft0, a5
	j	.LBB0_35
.LBB0_46:                               #   in Loop: Header=BB0_41 Depth=2
	slti	a6, a5, -126
	slli	a5, a5, 23
	vx_split_n	a4, a6
	beqz	a6, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_41 Depth=2
	lui	a6, 309248
	add	a5, a5, a6
	fmv.w.x	fa1, a5
	fmul.s	fa2, fa2, fa1
	lui	a5, 210944
	fmv.w.x	fa1, a5
	fmul.s	fa1, fa2, fa1
	j	.LBB0_49
.LBB0_48:                               #   in Loop: Header=BB0_41 Depth=2
	lui	a6, 260096
	add	a5, a5, a6
	fmv.w.x	fa1, a5
	fmul.s	fa1, fa2, fa1
.LBB0_49:                               # %join_stub418
                                        #   in Loop: Header=BB0_41 Depth=2
	vx_join	a4
	j	.LBB0_37
.LBB0_50:                               #   in Loop: Header=BB0_16 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
.LBB0_51:                               # %join_stub436
                                        #   in Loop: Header=BB0_16 Depth=1
	fmv.w.x	fa2, s1
	lui	a4, 522240
	fmv.w.x	fa1, a4
	lui	a4, 782336
	fmv.w.x	fa0, a4
	lui	a4, 258048
	fmv.w.x	ft0, a4
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	sltiu	t5, a7, 512
	vx_split_n	t6, t5
	beqz	t5, .LBB0_70
# %bb.52:                               # %.preheader403
                                        #   in Loop: Header=BB0_16 Depth=1
	csrr	s0, tmask
	lw	s2, 60(sp)                      # 4-byte Folded Reload
	lw	s3, 152(sp)                     # 4-byte Folded Reload
	mv	s8, a7
	j	.LBB0_59
.LBB0_53:                               #   in Loop: Header=BB0_59 Depth=2
	fadd.s	ft2, ft2, ft3
	lw	a5, 236(sp)                     # 4-byte Folded Reload
	flw	ft3, %pcrel_lo(.Lpcrel_hi3)(a5)
	lw	a5, 208(sp)                     # 4-byte Folded Reload
	flw	ft4, %pcrel_lo(.Lpcrel_hi4)(a5)
	lw	a5, 204(sp)                     # 4-byte Folded Reload
	flw	ft5, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	ft6, %pcrel_lo(.Lpcrel_hi6)(t0)
	fcvt.w.s	a5, ft2, rtz
	fcvt.s.w	ft2, a5
	fmadd.s	ft1, ft2, ft3, ft1
	flw	ft3, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	ft1, ft2, ft4, ft1
	flw	ft2, %pcrel_lo(.Lpcrel_hi8)(t2)
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(t3)
	fmadd.s	ft5, ft1, ft6, ft5
	fmadd.s	ft3, ft1, ft5, ft3
	fmadd.s	ft2, ft1, ft3, ft2
	fmadd.s	ft2, ft1, ft2, ft4
	flw	ft3, %pcrel_lo(.Lpcrel_hi10)(t4)
	vx_join	a4
	slti	a4, a5, 128
	xori	a6, a4, 1
	fmadd.s	ft2, ft1, ft2, ft3
	fmadd.s	ft2, ft1, ft2, ft0
	fmadd.s	ft2, ft1, ft2, fa5
	fmadd.s	ft1, ft1, ft2, fa5
	vx_split_n	a4, a6
	beqz	a6, .LBB0_66
# %bb.54:                               #   in Loop: Header=BB0_59 Depth=2
	fmul.s	ft1, ft1, fa4
	fadd.s	ft2, ft1, ft1
.LBB0_55:                               # %join_stub423
                                        #   in Loop: Header=BB0_59 Depth=2
	vx_join	a4
.LBB0_56:                               # %join_stub424
                                        #   in Loop: Header=BB0_59 Depth=2
	vx_join	ra
	lw	ra, 216(sp)                     # 4-byte Folded Reload
.LBB0_57:                               # %join_stub425
                                        #   in Loop: Header=BB0_59 Depth=2
	vx_join	s11
	fmv.s	ft1, ft2
	lw	s11, 220(sp)                    # 4-byte Folded Reload
.LBB0_58:                               # %join_stub430
                                        #   in Loop: Header=BB0_59 Depth=2
	vx_join	s9
	fsw	ft1, 0(s3)
	add	s8, s8, s4
	add	s3, s3, s5
	add	s2, s2, s5
	sltiu	a4, s8, 512
	xori	a4, a4, 1
	vx_pred_n	a4, s0
	bnez	a4, .LBB0_70
.LBB0_59:                               #   Parent Loop BB0_16 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a5, s8, 31
	srli	a4, s8, 5
	or	a5, a5, a0
	or	a6, a4, s11
	slt	a5, a6, a5
	xori	a5, a5, 1
	and	a6, a1, a5
	vx_split_n	a5, a6
	fmv.s	ft1, fa2
	beqz	a6, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_59 Depth=2
	flw	ft1, 0(s2)
	fmul.s	ft1, ft1, fa3
.LBB0_61:                               # %join_stub431
                                        #   in Loop: Header=BB0_59 Depth=2
	vx_join	a5
	slli	a4, a4, 2
	add	a5, ra, a4
	lw	a6, 244(sp)                     # 4-byte Folded Reload
	add	a4, a6, a4
	flw	ft2, 0(a5)
	flw	ft3, 0(a4)
	fmax.s	ft2, ft2, ft3
	fsub.s	ft1, ft1, ft2
	feq.s	a4, ft1, ft1
	xori	a4, a4, 1
	vx_split	s9, a4
	bnez	a4, .LBB0_58
# %bb.62:                               #   in Loop: Header=BB0_59 Depth=2
	flw	ft2, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	a4, ft2, ft1
	vx_split	s11, a4
	fmv.s	ft2, fa1
	bnez	a4, .LBB0_57
# %bb.63:                               #   in Loop: Header=BB0_59 Depth=2
	flw	ft2, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	a4, ft1, ft2
	vx_split	ra, a4
	fmv.w.x	ft2, zero
	bnez	a4, .LBB0_56
# %bb.64:                               #   in Loop: Header=BB0_59 Depth=2
	lw	a4, 240(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi2)(a4)
	fmul.s	ft2, ft1, ft2
	fmv.w.x	ft3, zero
	fle.s	a4, ft3, ft2
	xor	a4, a4, zero
	snez	a5, a4
	vx_split	a4, a5
	fmv.s	ft3, ft0
	bnez	a5, .LBB0_53
# %bb.65:                               #   in Loop: Header=BB0_59 Depth=2
	fmv.s	ft3, fa0
	j	.LBB0_53
.LBB0_66:                               #   in Loop: Header=BB0_59 Depth=2
	slti	a7, a5, -126
	slli	a5, a5, 23
	vx_split_n	a6, a7
	beqz	a7, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_59 Depth=2
	lui	a7, 309248
	add	a5, a5, a7
	fmv.w.x	ft2, a5
	fmul.s	ft1, ft1, ft2
	lui	a5, 210944
	fmv.w.x	ft2, a5
	fmul.s	ft2, ft1, ft2
	lw	a7, 164(sp)                     # 4-byte Folded Reload
	j	.LBB0_69
.LBB0_68:                               #   in Loop: Header=BB0_59 Depth=2
	lui	a7, 260096
	add	a5, a5, a7
	fmv.w.x	ft2, a5
	fmul.s	ft2, ft1, ft2
	lw	a7, 164(sp)                     # 4-byte Folded Reload
.LBB0_69:                               # %join_stub422
                                        #   in Loop: Header=BB0_59 Depth=2
	vx_join	a6
	j	.LBB0_55
.LBB0_70:                               # %join_stub432
                                        #   in Loop: Header=BB0_16 Depth=1
	vx_join	t6
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a2, 212(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, a2
	lw	t0, 200(sp)                     # 4-byte Folded Reload
	lw	t1, 228(sp)                     # 4-byte Folded Reload
	lw	s11, 84(sp)                     # 4-byte Folded Reload
	beqz	a2, .LBB0_73
# %bb.71:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_16 Depth=1
	csrr	a2, tmask
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	lw	a4, 56(sp)                      # 4-byte Folded Reload
	mv	a5, a7
.LBB0_72:                               # %.preheader20
                                        #   Parent Loop BB0_16 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -124(a3)
	flw	fa4, -120(a3)
	flw	fa3, -116(a3)
	flw	fa2, -112(a3)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	flw	fa4, -108(a3)
	flw	fa3, -104(a3)
	flw	fa2, -100(a3)
	flw	fa1, -96(a3)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -92(a3)
	flw	fa3, -88(a3)
	flw	fa2, -84(a3)
	flw	fa1, -80(a3)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -76(a3)
	flw	fa3, -72(a3)
	flw	fa2, -68(a3)
	flw	fa1, -64(a3)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -60(a3)
	flw	fa3, -56(a3)
	flw	fa2, -52(a3)
	flw	fa1, -48(a3)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -44(a3)
	flw	fa3, -40(a3)
	flw	fa2, -36(a3)
	flw	fa1, -32(a3)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -28(a3)
	flw	fa3, -24(a3)
	flw	fa2, -20(a3)
	flw	fa1, -16(a3)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -12(a3)
	flw	fa3, -8(a3)
	flw	fa2, -4(a3)
	flw	fa1, 0(a3)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	add	a5, a5, s4
	add	a3, a3, t1
	sltiu	a6, a5, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a4)
	add	a4, a4, s5
	vx_pred	a6, a2
	bnez	a6, .LBB0_72
.LBB0_73:                               # %join_stub429
                                        #   in Loop: Header=BB0_16 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_16 Depth=1
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, t0, a1
	#NO_APP
	#APP
	csrr	a1, 3288
	#NO_APP
	#APP
	csrr	a2, 3287
	#NO_APP
	slli	a1, a1, 6
	slli	a2, a2, 10
	add	a0, a2, a0
	lw	t6, 68(sp)                      # 4-byte Folded Reload
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_75:                               #   in Loop: Header=BB0_16 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, s6
	#NO_APP
	vx_split_n	s0, t5
	beqz	t5, .LBB0_78
# %bb.76:                               # %.preheader18.preheader
                                        #   in Loop: Header=BB0_16 Depth=1
	csrr	s2, tmask
	lw	s3, 152(sp)                     # 4-byte Folded Reload
	lw	s8, 44(sp)                      # 4-byte Folded Reload
	mv	s9, a7
.LBB0_77:                               # %.preheader18
                                        #   Parent Loop BB0_16 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s3)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s9, s9, s4
	add	s3, s3, s5
	sh	a0, 0(s8)
	add	s8, s8, s11
	sltiu	a0, s9, 512
	vx_pred	a0, s2
	bnez	a0, .LBB0_77
.LBB0_78:                               # %join_stub428
                                        #   in Loop: Header=BB0_16 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	add	a1, a3, a1
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 1
	slli	a6, a3, 6
	slli	a3, a3, 8
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	lw	a4, 192(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a4
	or	a4, a6, a2
	lw	t3, 108(sp)                     # 4-byte Folded Reload
	add	a5, t3, a2
	slli	a1, a1, 2
	lw	t6, 104(sp)                     # 4-byte Folded Reload
	add	a7, t6, a2
	lw	s11, 100(sp)                    # 4-byte Folded Reload
	add	t0, s11, a2
	lw	s9, 96(sp)                      # 4-byte Folded Reload
	add	a2, s9, a2
	lw	t1, 128(sp)                     # 4-byte Folded Reload
	add	t1, t1, a6
	lw	t2, 188(sp)                     # 4-byte Folded Reload
	or	t2, a3, t2
	add	a5, a5, a6
	sw	a5, 240(sp)                     # 4-byte Folded Spill
	lw	a3, 124(sp)                     # 4-byte Folded Reload
	add	a3, a3, a1
	addi	s8, a4, 8
	addi	s2, a4, 128
	addi	s0, a4, 136
	add	a7, a7, a6
	sw	a7, 236(sp)                     # 4-byte Folded Spill
	add	a5, t0, a6
	add	a6, a2, a6
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	add	a1, t1, a1
	lw	a7, 92(sp)                      # 4-byte Folded Reload
	add	a7, a7, t2
	lw	t0, 88(sp)                      # 4-byte Folded Reload
	add	t0, t0, t2
	add	t1, t3, s8
	add	t2, t3, s2
	add	t3, t3, s0
	add	t4, t6, s8
	add	t5, t6, s2
	add	t6, t6, s0
	add	ra, s11, s8
	add	s3, s11, s2
	add	s11, s11, s0
	add	s8, s9, s8
	add	s2, s9, s2
	add	s0, s9, s0
	slli	a1, a1, 2
	lw	s9, 132(sp)                     # 4-byte Folded Reload
	add	s9, s9, a1
	li	a2, -16
	lui	a4, 1024
.LBB0_79:                               #   Parent Loop BB0_16 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(s9)
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fa4, 0(a3)
	flw	fa3, -56(a7)
	flw	fa1, -48(a7)
	flw	ft5, -40(a7)
	flw	ft7, -32(a7)
	flw	fa2, -560(a7)
	flw	fa0, -552(a7)
	flw	ft1, -544(a7)
	flw	ft3, -536(a7)
	flw	fa6, -528(a7)
	flw	fa7, -520(a7)
	flw	ft8, -512(a7)
	flw	ft9, -24(a7)
	flw	ft10, -16(a7)
	flw	ft11, -8(a7)
	flw	fs3, 0(a7)
	flw	fs4, 8(a3)
	flw	fs9, 0(t1)
	fmul.s	ft0, fa5, fa4
	fmul.s	ft2, fa4, fa2
	fmul.s	ft4, fa4, fa0
	fmul.s	ft6, fa4, ft1
	fmul.s	fs0, fa4, ft3
	fmul.s	fa0, fa4, fa6
	fmul.s	fa2, fa4, fa7
	fmul.s	fa4, fa4, ft8
	flw	fs10, 0(t2)
	flw	fs11, 0(t3)
	fmul.s	ft1, fa3, fs4
	fmul.s	ft3, fs4, fa1
	fmul.s	ft5, fs4, ft5
	fmul.s	ft7, fs4, ft7
	fmul.s	fs1, fs4, ft9
	fmul.s	fa1, fs4, ft10
	fmul.s	fa3, fs4, ft11
	fmul.s	fa5, fs4, fs3
	addi	a1, a0, -48
	or	a1, a1, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(t4)
	flw	fs10, 0(t5)
	flw	fs11, 0(t6)
	addi	a1, a0, -32
	or	a1, a1, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a5)
	flw	fs9, 0(ra)
	flw	fs10, 0(s3)
	flw	fs11, 0(s11)
	addi	a1, a0, -16
	or	a1, a1, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a6)
	flw	fs9, 0(s8)
	flw	fs10, 0(s2)
	flw	fs11, 0(s0)
	or	a1, a0, a4
	addi	a2, a2, 16
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	fsw	ft0, -512(t0)
	fsw	ft2, -504(t0)
	fsw	ft4, -496(t0)
	fsw	ft6, -488(t0)
	fsw	ft1, 0(t0)
	fsw	ft3, 8(t0)
	fsw	ft5, 16(t0)
	fsw	ft7, 24(t0)
	fsw	fs0, -480(t0)
	fsw	fa0, -472(t0)
	fsw	fa2, -464(t0)
	fsw	fa4, -456(t0)
	fsw	fs1, 32(t0)
	fsw	fa1, 40(t0)
	fsw	fa3, 48(t0)
	fsw	fa5, 56(t0)
	addi	s9, s9, 64
	addi	a7, a7, 64
	addi	a0, a0, 1024
	addi	t0, t0, 64
	li	a1, 48
	bltu	a2, a1, .LBB0_79
# %bb.80:                               #   in Loop: Header=BB0_16 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_85
# %bb.81:                               # %.preheader17.preheader
                                        #   in Loop: Header=BB0_16 Depth=1
	csrr	a1, tmask
	lw	a2, 172(sp)                     # 4-byte Folded Reload
	lw	a3, 64(sp)                      # 4-byte Folded Reload
	lw	a4, 148(sp)                     # 4-byte Folded Reload
	lw	a7, 164(sp)                     # 4-byte Folded Reload
	mv	a5, a7
	lw	ra, 216(sp)                     # 4-byte Folded Reload
	lw	s11, 220(sp)                    # 4-byte Folded Reload
	lui	t1, 2048
	li	t2, 56
.LBB0_82:                               # %.preheader17
                                        #   Parent Loop BB0_16 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s4
	add	a3, a3, s5
	add	a2, a2, s5
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s5
	vx_pred	a6, a1
	bnez	a6, .LBB0_82
# %bb.83:                               #   in Loop: Header=BB0_16 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	csrr	a1, tmask
	lw	a2, 156(sp)                     # 4-byte Folded Reload
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	lw	a4, 144(sp)                     # 4-byte Folded Reload
	mv	a5, a7
	lw	t0, 200(sp)                     # 4-byte Folded Reload
.LBB0_84:                               #   Parent Loop BB0_16 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	flw	fa3, -1152(a4)
	add	a5, a5, s4
	add	a3, a3, s5
	add	a2, a2, s5
	sltiu	a6, a5, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a4)
	add	a4, a4, s5
	vx_pred	a6, a1
	bnez	a6, .LBB0_84
	j	.LBB0_86
.LBB0_85:                               #   in Loop: Header=BB0_16 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a7, 164(sp)                     # 4-byte Folded Reload
	lw	t0, 200(sp)                     # 4-byte Folded Reload
	lw	ra, 216(sp)                     # 4-byte Folded Reload
	lw	s11, 220(sp)                    # 4-byte Folded Reload
	lui	t1, 2048
	li	t2, 56
.LBB0_86:                               # %join_stub427
                                        #   in Loop: Header=BB0_16 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_14
# %bb.87:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_16 Depth=1
	csrr	a1, tmask
	lw	a2, 148(sp)                     # 4-byte Folded Reload
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	mv	a4, a7
.LBB0_88:                               # %.preheader
                                        #   Parent Loop BB0_16 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s4
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_88
# %bb.89:                               #   in Loop: Header=BB0_16 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	csrr	a1, tmask
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	mv	a4, a7
.LBB0_90:                               #   Parent Loop BB0_16 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s4
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_90
	j	.LBB0_15
.LBB0_91:
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_96
# %bb.92:
	#APP
	csrr	a3, 3288
	#NO_APP
	lw	a1, 4(sp)                       # 4-byte Folded Reload
	slli	a1, a1, 10
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	lw	a4, 28(sp)                      # 4-byte Folded Reload
	add	a2, a4, a2
	lw	a4, 12(sp)                      # 4-byte Folded Reload
	add	a2, a4, a2
	slli	a3, a3, 6
	csrr	a4, tmask
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	lw	t4, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_94
.LBB0_93:                               # %join_stub
                                        #   in Loop: Header=BB0_94 Depth=1
	vx_join	a6
	add	a7, t3, s4
	add	a2, a2, s5
	sltiu	a5, a7, 1024
	xori	a5, a5, 1
	vx_pred_n	a5, a4
	bnez	a5, .LBB0_96
.LBB0_94:                               # =>This Inner Loop Header: Depth=1
	mv	t3, a7
	srli	a7, a7, 6
	andi	a5, t3, 63
	or	a6, a7, s11
	or	a5, a5, a3
	slti	a6, a6, 1024
	slti	t0, a5, 64
	and	t0, a6, t0
	vx_split_n	a6, t0
	beqz	t0, .LBB0_93
# %bb.95:                               #   in Loop: Header=BB0_94 Depth=1
	flw	fa5, 0(a2)
	slli	a7, a7, 2
	lw	t0, 24(t2)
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
	slli	a7, a7, 18
	add	a7, t0, a7
	slli	a5, a5, 2
	add	a5, a7, a5
	fsw	fa5, 0(a5)
	j	.LBB0_93
.LBB0_96:                               # %join_stub417
	vx_join	a0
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
