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
	sw	a0, 376(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t1, 24(a0)
	sw	a1, 372(sp)
	sw	a2, 368(sp)
	sw	a3, 364(sp)
	sw	t1, 360(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 356(sp)
	#APP
	csrr	t2, 3287
	#NO_APP
	sw	t2, 352(sp)
	#APP
	csrr	a2, 3288
	#NO_APP
	sw	a2, 348(sp)
	#APP
	csrr	s6, 3283
	#NO_APP
	#APP
	csrr	s10, 3289
	#NO_APP
	#APP
	csrr	t5, 3295
	#NO_APP
	#APP
	csrr	s8, 3282
	#NO_APP
	#APP
	csrr	s9, 3280
	#NO_APP
	#APP
	csrr	a3, 3281
	#NO_APP
	slli	a1, t2, 7
	sw	a1, 84(sp)                      # 4-byte Folded Spill
	addi	s0, s9, 256
	slli	a0, a0, 4
	sw	a0, 340(sp)                     # 4-byte Folded Spill
	slli	a1, s0, 4
	sw	a3, 252(sp)                     # 4-byte Folded Spill
	bnez	a3, .LBB0_2
# %bb.1:
	li	a0, 0
	lw	a3, 340(sp)                     # 4-byte Folded Reload
	lw	a4, 84(sp)                      # 4-byte Folded Reload
	add	a3, a4, a3
	lui	a4, 524288
	addi	a4, a4, 1
	#APP
	.insn r 11, 6, 0, a4, s0, a4
	#NO_APP
	mv	t6, t5
	#APP
	.insn r4 43, 0, 0, t6, a1, a0, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a0, 1
	#APP
	.insn r 11, 4, 0, zero, s0, s8
	#NO_APP
	sltiu	t4, s6, 1024
	slli	a0, a0, 11
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	vx_split_n	a0, t4
	slli	t3, s6, 2
	slli	s3, s10, 2
	beqz	t4, .LBB0_5
# %bb.3:                                # %.preheader36.preheader
	lw	a3, 32(sp)                      # 4-byte Folded Reload
	add	a3, t3, a3
	add	a3, t5, a3
	csrr	a4, tmask
	mv	a5, s6
.LBB0_4:                                # %.preheader36
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s10
	add	a3, a3, s3
	sltiu	a6, a5, 1024
	vx_pred	a6, a4
	bnez	a6, .LBB0_4
.LBB0_5:                                # %join_stub495
	vx_join	a0
	li	a0, 3
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	slli	a0, a0, 11
	sltiu	s7, s6, 16
	vx_split_n	a3, s7
	beqz	s7, .LBB0_8
# %bb.6:                                # %.preheader34.preheader
	add	a5, t3, a0
	csrr	a4, tmask
	add	a5, t5, a5
	lui	a6, 1046528
	mv	a7, s6
.LBB0_7:                                # %.preheader34
                                        # =>This Inner Loop Header: Depth=1
	sw	a6, 0(a5)
	add	a7, a7, s10
	add	a5, a5, s3
	sltiu	t0, a7, 16
	vx_pred	t0, a4
	bnez	t0, .LBB0_7
.LBB0_8:                                # %join_stub494
	add	s4, t5, a0
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	lui	a3, 2
	addi	a4, a3, -1984
	vx_split_n	a3, s7
	beqz	s7, .LBB0_11
# %bb.9:                                # %.preheader32.preheader
	add	a5, a0, t3
	add	a5, a5, t5
	addi	a5, a5, 64
	csrr	a6, tmask
	mv	a7, s6
.LBB0_10:                               # %.preheader32
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	add	a7, a7, s10
	add	a5, a5, s3
	sltiu	t0, a7, 16
	vx_pred	t0, a6
	bnez	t0, .LBB0_10
.LBB0_11:                               # %join_stub493
	add	t6, t5, a4
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	lw	a3, 340(sp)                     # 4-byte Folded Reload
	addi	a3, a3, 16
	slli	s1, a2, 6
	bgtz	a3, .LBB0_12
	j	.LBB0_149
.LBB0_12:
	sw	s1, 48(sp)                      # 4-byte Folded Spill
	sw	t6, 8(sp)                       # 4-byte Folded Spill
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	sw	t2, 24(sp)                      # 4-byte Folded Spill
	sw	t1, 28(sp)                      # 4-byte Folded Spill
	sw	zero, 44(sp)                    # 4-byte Folded Spill
	slti	a5, a3, 128
	li	a6, 128
	lui	a4, 2
	addi	a2, a1, 1
	sw	a2, 40(sp)                      # 4-byte Folded Spill
	srli	a2, s6, 2
	lui	a7, 3
	addi	a1, a1, 2
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	andi	a1, s6, -4
	sw	a1, 156(sp)                     # 4-byte Folded Spill
	lui	t2, 4
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	add	t0, t3, t5
	slli	t1, s6, 7
	slli	t4, s6, 1
	addi	a1, t5, 2047
	fmv.w.x	fs2, zero
	czero.nez	a6, a6, a5
	czero.eqz	a3, a3, a5
	addi	a5, a4, -1920
	mv	ra, t5
	slli	t5, a2, 7
	addi	t6, a7, 128
	sw	s0, 228(sp)                     # 4-byte Folded Spill
	addi	s0, a7, 192
	addi	s1, a7, -1920
	addi	a7, a7, -1856
	addi	s2, t2, -1728
	sw	s4, 220(sp)                     # 4-byte Folded Spill
	addi	s4, t2, -1712
	addi	s5, t2, -1696
	addi	s11, t2, -1680
	sw	s7, 224(sp)                     # 4-byte Folded Spill
	slli	s7, a2, 9
	addi	a4, a4, 128
	add	t1, t1, ra
	add	t3, t0, a0
	addi	a0, t2, -1792
	add	t2, t4, ra
	addi	a1, a1, 1
	sw	a1, 152(sp)                     # 4-byte Folded Spill
	slli	a1, a2, 8
	sw	a1, 148(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 10
	lui	a1, 524288
	addi	a1, a1, 1
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	or	a1, a3, a6
	sw	a1, 144(sp)                     # 4-byte Folded Spill
	add	a5, ra, a5
	sw	a5, 76(sp)                      # 4-byte Folded Spill
	slli	a1, t5, 2
	add	a3, t0, t6
	add	t2, t2, a0
	add	a5, t0, a0
	add	t0, t0, s1
	sw	t0, 68(sp)                      # 4-byte Folded Spill
	add	a1, ra, a1
	add	a7, a1, a7
	sw	a7, 140(sp)                     # 4-byte Folded Spill
	add	a1, a1, s1
	sw	a1, 136(sp)                     # 4-byte Folded Spill
	add	s1, t1, s1
	add	t1, t1, t6
	add	t6, ra, t6
	sw	t6, 212(sp)                     # 4-byte Folded Spill
	add	s0, ra, s0
	sw	s0, 132(sp)                     # 4-byte Folded Spill
	lw	s0, 228(sp)                     # 4-byte Folded Reload
	slli	t5, t5, 1
	add	s7, s7, ra
	add	a4, ra, a4
	sw	a4, 128(sp)                     # 4-byte Folded Spill
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	add	a2, a0, a2
	add	t5, ra, t5
	addi	a0, s7, 256
	sw	a0, 124(sp)                     # 4-byte Folded Spill
	lw	s7, 224(sp)                     # 4-byte Folded Reload
	addi	a0, s1, 124
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	addi	a0, t1, 252
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	addi	a0, t2, 64
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	sw	ra, 20(sp)                      # 4-byte Folded Spill
	add	a2, a2, ra
	add	s2, t5, s2
	sw	s2, 120(sp)                     # 4-byte Folded Spill
	add	s4, t5, s4
	sw	s4, 116(sp)                     # 4-byte Folded Spill
	lw	s1, 220(sp)                     # 4-byte Folded Reload
	add	s5, t5, s5
	sw	s5, 112(sp)                     # 4-byte Folded Spill
	add	t5, t5, s11
	sw	t5, 108(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 568
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 512
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	addi	a0, s1, 128
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	slli	a0, s10, 7
	sw	a0, 332(sp)                     # 4-byte Folded Spill
	slli	a0, s10, 1
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	addi	a0, s1, 176
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	lui	a7, 2048
	li	t0, 56
	lui	s2, 1046528
	sw	t3, 232(sp)                     # 4-byte Folded Spill
	addi	a0, t3, 64
	sw	a0, 204(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 64
	sw	a0, 200(sp)                     # 4-byte Folded Spill
	sw	a3, 208(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 128
	sw	a0, 196(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 1088
	sw	a0, 192(sp)                     # 4-byte Folded Spill
	sw	a5, 72(sp)                      # 4-byte Folded Spill
	addi	a0, a5, 1152
	sw	a0, 188(sp)                     # 4-byte Folded Spill
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	sw	a0, 344(sp)                     # 4-byte Folded Spill
	sw	s6, 216(sp)                     # 4-byte Folded Spill
	j	.LBB0_15
.LBB0_13:                               #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
.LBB0_14:                               # %join_stub452
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	lw	a1, 344(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 32
	lw	a0, 144(sp)                     # 4-byte Folded Reload
	sw	a1, 344(sp)                     # 4-byte Folded Spill
	slt	a0, a1, a0
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	vx_pred	a0, a1
	bnez	a0, .LBB0_15
	j	.LBB0_148
.LBB0_15:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_18 Depth 2
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #     Child Loop BB0_95 Depth 2
                                        #     Child Loop BB0_114 Depth 2
                                        #     Child Loop BB0_128 Depth 2
                                        #     Child Loop BB0_133 Depth 2
                                        #     Child Loop BB0_136 Depth 2
                                        #     Child Loop BB0_139 Depth 2
                                        #     Child Loop BB0_141 Depth 2
                                        #     Child Loop BB0_145 Depth 2
                                        #     Child Loop BB0_147 Depth 2
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=1
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	lw	a1, 344(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, s0, a1
	#NO_APP
	lw	t6, 76(sp)                      # 4-byte Folded Reload
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_17:                               #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s0, s8
	#NO_APP
	#APP
	csrr	a2, tid
	#NO_APP
	#APP
	csrr	s4, ng
	#NO_APP
	srli	a4, a2, 1
	slli	a0, a2, 1
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	sub	a3, a1, s4
	slli	a1, a2, 2
	andi	a0, a0, 2
	sw	a0, 240(sp)                     # 4-byte Folded Spill
	sw	a4, 244(sp)                     # 4-byte Folded Spill
	slli	a0, a4, 7
	andi	a1, a1, 4
	sw	a1, 248(sp)                     # 4-byte Folded Spill
	or	a0, a0, a1
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	li	a4, -8
	mv	a5, a0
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
	lw	t5, 212(sp)                     # 4-byte Folded Reload
.LBB0_18:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a5)
	flw	fs9, -248(a5)
	flw	fs10, 0(a5)
	flw	fs11, 8(a5)
	or	a1, a3, a7
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	addi	a4, a4, 8
	addi	a3, a3, 16
	addi	a5, a5, 16
	bltu	a4, t0, .LBB0_18
# %bb.19:                               #   in Loop: Header=BB0_15 Depth=1
	andi	a5, a2, 1
	slli	a2, a2, 4
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	sub	a3, a1, s4
	andi	a4, a2, -32
	sw	a5, 236(sp)                     # 4-byte Folded Spill
	slli	a2, a5, 2
	slli	a4, a4, 2
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	add	a1, a1, a4
	add	a1, a1, a2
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
.LBB0_20:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a0)
	flw	fs9, -248(a0)
	flw	fs10, 0(a0)
	flw	fs11, 8(a0)
	or	a1, a3, a7
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	addi	a5, a5, 8
	addi	a3, a3, 16
	addi	a0, a0, 16
	bltu	a5, t0, .LBB0_20
# %bb.21:                               #   in Loop: Header=BB0_15 Depth=1
	lw	a0, 140(sp)                     # 4-byte Folded Reload
	add	a4, a0, a4
	lui	a0, 253952
	fmv.w.x	fa6, a0
.Lpcrel_hi0:
	auipc	t6, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	s5, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	s11, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	ra, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	t4, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	a0, %pcrel_hi(.LCPI0_5)
	sw	a0, 276(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a0, %pcrel_hi(.LCPI0_6)
	sw	a0, 272(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	a0, %pcrel_hi(.LCPI0_7)
	sw	a0, 268(sp)                     # 4-byte Folded Spill
.Lpcrel_hi8:
	auipc	a0, %pcrel_hi(.LCPI0_8)
	sw	a0, 264(sp)                     # 4-byte Folded Spill
	add	a2, a4, a2
	fsw	ft0, 0(a2)
	fsw	ft2, 8(a2)
	fsw	ft4, 16(a2)
	fsw	ft6, 24(a2)
	fsw	ft1, 256(a2)
	fsw	ft3, 264(a2)
	fsw	ft5, 272(a2)
	fsw	ft7, 280(a2)
	fsw	fs0, 32(a2)
	fsw	fa0, 40(a2)
	fsw	fa2, 48(a2)
	fsw	fa4, 56(a2)
	fsw	fs1, 288(a2)
	fsw	fa1, 296(a2)
	fsw	fa3, 304(a2)
	fsw	fa5, 312(a2)
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	vx_split_n	a1, s7
.Lpcrel_hi9:
	auipc	a0, %pcrel_hi(.LCPI0_9)
	sw	a0, 260(sp)                     # 4-byte Folded Spill
.Lpcrel_hi10:
	auipc	a0, %pcrel_hi(.LCPI0_10)
	sw	a0, 256(sp)                     # 4-byte Folded Spill
	lui	a0, 260096
	fmv.w.x	fa5, a0
	lui	a0, 520192
	fmv.w.x	fa4, a0
	beqz	s7, .LBB0_105
# %bb.22:                               #   in Loop: Header=BB0_15 Depth=1
	sw	a1, 160(sp)                     # 4-byte Folded Spill
	sw	t4, 164(sp)                     # 4-byte Folded Spill
	sw	ra, 168(sp)                     # 4-byte Folded Spill
	sw	s11, 172(sp)                    # 4-byte Folded Spill
	sw	s5, 176(sp)                     # 4-byte Folded Spill
	sw	t6, 180(sp)                     # 4-byte Folded Spill
	sw	s4, 184(sp)                     # 4-byte Folded Spill
	lw	s0, 344(sp)                     # 4-byte Folded Reload
	addi	a0, s0, 2
	sw	a0, 336(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 3
	sw	a0, 328(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 4
	sw	a0, 324(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 5
	sw	a0, 320(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 6
	sw	a0, 316(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 7
	sw	a0, 312(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 8
	sw	a0, 308(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 9
	sw	a0, 304(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 10
	sw	a0, 300(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 11
	sw	a0, 296(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 12
	sw	a0, 292(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 13
	sw	a0, 288(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 14
	sw	a0, 284(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 15
	sw	a0, 280(sp)                     # 4-byte Folded Spill
	addi	a1, s0, 16
	addi	a7, s0, 17
	addi	t0, s0, 18
	addi	s7, s0, 19
	addi	s4, s0, 20
	addi	a0, s0, 21
	addi	a4, s0, 22
	mv	s5, s6
	addi	s11, s0, 23
	addi	t4, s0, 24
	addi	t5, s0, 25
	addi	t6, s0, 26
	addi	ra, s0, 27
	addi	t3, s0, 28
	addi	a2, s0, 29
	addi	a3, s0, 30
	addi	s0, s0, 31
	csrr	a5, tmask
	lw	a6, 64(sp)                      # 4-byte Folded Reload
	lw	s6, 208(sp)                     # 4-byte Folded Reload
	j	.LBB0_24
.LBB0_23:                               # %join_stub460
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa3, fa3, fa2
	vx_join	t1
	fmax.s	fa3, fa3, fa1
	add	s5, s5, s10
	lw	t1, 332(sp)                     # 4-byte Folded Reload
	add	a6, a6, t1
	fsw	fa3, 0(s6)
	add	s6, s6, s3
	sltiu	t1, s5, 16
	xori	t1, t1, 1
	vx_pred_n	t1, a5
	bnez	t1, .LBB0_88
.LBB0_24:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s1, 340(sp)                     # 4-byte Folded Reload
	add	s1, s1, s5
	lw	t1, 344(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -124(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_26:                               # %join_stub491
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	t1
	lw	t1, 344(sp)                     # 4-byte Folded Reload
	slt	t2, t1, s1
	vx_split_n	t1, t2
	fmv.w.x	fa1, s2
	beqz	t2, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -120(a6)
	fmul.s	fa1, fa2, fa6
.LBB0_28:                               # %join_stub490
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	t1
	lw	t1, 336(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -116(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_30:                               # %join_stub489
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	t1
	lw	t1, 328(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -112(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_32:                               # %join_stub488
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	lw	t1, 324(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -108(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_34:                               # %join_stub487
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	lw	t1, 320(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -104(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_36:                               # %join_stub486
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	lw	t1, 316(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -100(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_38:                               # %join_stub485
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	lw	t1, 312(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -96(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_40:                               # %join_stub484
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	lw	t1, 308(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -92(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_42:                               # %join_stub483
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	lw	t1, 304(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -88(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_44:                               # %join_stub482
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	lw	t1, 300(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -84(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_46:                               # %join_stub481
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	lw	t1, 296(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -80(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_48:                               # %join_stub480
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	lw	t1, 292(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -76(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_50:                               # %join_stub479
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	lw	t1, 288(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -72(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_52:                               # %join_stub478
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	lw	t1, 284(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -68(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_54:                               # %join_stub477
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	lw	t1, 280(sp)                     # 4-byte Folded Reload
	slt	t2, s1, t1
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -64(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_56:                               # %join_stub476
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	slt	t2, s1, a1
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -60(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_58:                               # %join_stub475
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	slt	t2, s1, a7
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -56(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_60:                               # %join_stub474
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	slt	t2, s1, t0
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -52(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_62:                               # %join_stub473
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	slt	t2, s1, s7
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -48(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_64:                               # %join_stub472
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	slt	t2, s1, s4
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -44(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_66:                               # %join_stub471
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	slt	t2, s1, a0
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -40(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_68:                               # %join_stub470
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	slt	t2, s1, a4
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -36(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_70:                               # %join_stub469
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	slt	t2, s1, s11
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -32(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_72:                               # %join_stub468
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	slt	t2, s1, t4
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -28(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_74:                               # %join_stub467
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	slt	t2, s1, t5
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -24(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_76:                               # %join_stub466
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	slt	t2, s1, t6
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -20(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_78:                               # %join_stub465
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	slt	t2, s1, ra
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -16(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_80:                               # %join_stub464
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	slt	t2, s1, t3
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -12(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_82:                               # %join_stub463
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	slt	t2, s1, a2
	vx_split	t1, t2
	fmv.w.x	fa3, s2
	bnez	t2, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa3, -8(a6)
	fmul.s	fa3, fa3, fa6
.LBB0_84:                               # %join_stub462
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	slt	t2, s1, a3
	vx_split	t1, t2
	fmv.w.x	fa2, s2
	bnez	t2, .LBB0_86
# %bb.85:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa2, -4(a6)
	fmul.s	fa2, fa2, fa6
.LBB0_86:                               # %join_stub461
                                        #   in Loop: Header=BB0_24 Depth=2
	fmax.s	fa3, fa1, fa3
	vx_join	t1
	slt	t2, s1, s0
	vx_split	t1, t2
	fmv.w.x	fa1, s2
	bnez	t2, .LBB0_23
# %bb.87:                               #   in Loop: Header=BB0_24 Depth=2
	flw	fa1, 0(a6)
	fmul.s	fa1, fa1, fa6
	j	.LBB0_23
.LBB0_88:                               #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	csrr	a0, tmask
	lw	a1, 232(sp)                     # 4-byte Folded Reload
	lw	a2, 200(sp)                     # 4-byte Folded Reload
	lw	s6, 216(sp)                     # 4-byte Folded Reload
	mv	a3, s6
	lw	s0, 228(sp)                     # 4-byte Folded Reload
	lw	s7, 224(sp)                     # 4-byte Folded Reload
	lw	s1, 220(sp)                     # 4-byte Folded Reload
	lw	t5, 212(sp)                     # 4-byte Folded Reload
	lui	t3, 522240
	lw	s4, 184(sp)                     # 4-byte Folded Reload
	lw	t6, 180(sp)                     # 4-byte Folded Reload
	lw	s5, 176(sp)                     # 4-byte Folded Reload
	lw	s11, 172(sp)                    # 4-byte Folded Reload
	lw	ra, 168(sp)                     # 4-byte Folded Reload
	lw	t4, 164(sp)                     # 4-byte Folded Reload
	j	.LBB0_95
.LBB0_89:                               #   in Loop: Header=BB0_95 Depth=2
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(ra)
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(t4)
	lw	t0, 276(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(t0)
	lw	t0, 272(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(t0)
	fcvt.w.s	t0, fa1, rtz
	fcvt.s.w	fa1, t0
	fmadd.s	fa3, fa1, fa0, fa3
	lw	t1, 268(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	fa3, fa1, ft0, fa3
	lw	t1, 264(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t1)
	lw	t1, 260(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	lw	t1, 256(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t1)
	vx_join	a7
	slti	a7, t0, 128
	xori	t1, a7, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	a7, t1
	beqz	t1, .LBB0_100
# %bb.90:                               #   in Loop: Header=BB0_95 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_91:                               # %join_stub443
                                        #   in Loop: Header=BB0_95 Depth=2
	vx_join	a7
.LBB0_92:                               # %join_stub444
                                        #   in Loop: Header=BB0_95 Depth=2
	vx_join	a6
.LBB0_93:                               # %join_stub445
                                        #   in Loop: Header=BB0_95 Depth=2
	vx_join	a5
	fmv.s	fa3, fa2
.LBB0_94:                               # %join_stub459
                                        #   in Loop: Header=BB0_95 Depth=2
	vx_join	a4
	fsw	fa3, 0(a2)
	add	a3, a3, s10
	add	a2, a2, s3
	add	a1, a1, s3
	sltiu	a4, a3, 16
	xori	a4, a4, 1
	vx_pred_n	a4, a0
	bnez	a4, .LBB0_104
.LBB0_95:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa3, 0(a1)
	flw	fa2, -64(a2)
	fmax.s	fa2, fa3, fa2
	fsub.s	fa3, fa3, fa2
	feq.s	a4, fa3, fa3
	xori	a5, a4, 1
	vx_split	a4, a5
	bnez	a5, .LBB0_94
# %bb.96:                               #   in Loop: Header=BB0_95 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	flt.s	a6, fa2, fa3
	vx_split	a5, a6
	fmv.w.x	fa2, t3
	bnez	a6, .LBB0_93
# %bb.97:                               #   in Loop: Header=BB0_95 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(s5)
	flt.s	a7, fa3, fa2
	vx_split	a6, a7
	fmv.w.x	fa2, zero
	bnez	a7, .LBB0_92
# %bb.98:                               #   in Loop: Header=BB0_95 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(s11)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a7, fa0, fa1
	lui	t0, 258048
	fmv.w.x	fa2, t0
	xor	a7, a7, zero
	snez	t0, a7
	vx_split	a7, t0
	fmv.s	fa0, fa2
	bnez	t0, .LBB0_89
# %bb.99:                               #   in Loop: Header=BB0_95 Depth=2
	lui	t0, 782336
	fmv.w.x	fa0, t0
	j	.LBB0_89
.LBB0_100:                              #   in Loop: Header=BB0_95 Depth=2
	slti	t2, t0, -126
	slli	t1, t0, 23
	vx_split_n	t0, t2
	beqz	t2, .LBB0_102
# %bb.101:                              #   in Loop: Header=BB0_95 Depth=2
	lui	t2, 309248
	add	t1, t1, t2
	fmv.w.x	fa2, t1
	fmul.s	fa3, fa3, fa2
	lui	t1, 210944
	fmv.w.x	fa2, t1
	fmul.s	fa2, fa3, fa2
	j	.LBB0_103
.LBB0_102:                              #   in Loop: Header=BB0_95 Depth=2
	lui	t2, 260096
	add	t1, t1, t2
	fmv.w.x	fa2, t1
	fmul.s	fa2, fa3, fa2
.LBB0_103:                              # %join_stub
                                        #   in Loop: Header=BB0_95 Depth=2
	vx_join	t0
	j	.LBB0_91
.LBB0_104:                              # %.loopexit30.loopexit
                                        #   in Loop: Header=BB0_15 Depth=1
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	j	.LBB0_106
.LBB0_105:                              #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	lui	t3, 522240
.LBB0_106:                              # %join_stub492
                                        #   in Loop: Header=BB0_15 Depth=1
	fmv.w.x	fa3, s2
	fmv.w.x	fa2, t3
	lui	a0, 782336
	fmv.w.x	fa1, a0
	lui	a0, 258048
	fmv.w.x	fa0, a0
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	sltiu	a0, s6, 512
	vx_split_n	a1, a0
	beqz	a0, .LBB0_126
# %bb.107:                              # %.preheader28.preheader
                                        #   in Loop: Header=BB0_15 Depth=1
	sw	a1, 336(sp)                     # 4-byte Folded Spill
	csrr	a2, tmask
	lw	a3, 68(sp)                      # 4-byte Folded Reload
	lw	a4, 196(sp)                     # 4-byte Folded Reload
	mv	a5, s6
	j	.LBB0_114
.LBB0_108:                              #   in Loop: Header=BB0_114 Depth=2
	fadd.s	ft1, ft1, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(ra)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(t4)
	lw	a1, 276(sp)                     # 4-byte Folded Reload
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(a1)
	lw	a1, 272(sp)                     # 4-byte Folded Reload
	flw	ft5, %pcrel_lo(.Lpcrel_hi6)(a1)
	fcvt.w.s	t2, ft1, rtz
	fcvt.s.w	ft1, t2
	fmadd.s	ft0, ft1, ft2, ft0
	lw	a1, 268(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(a1)
	fmadd.s	ft0, ft1, ft3, ft0
	lw	a1, 264(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi8)(a1)
	lw	a1, 260(sp)                     # 4-byte Folded Reload
	flw	ft3, %pcrel_lo(.Lpcrel_hi9)(a1)
	fmadd.s	ft4, ft0, ft5, ft4
	fmadd.s	ft2, ft0, ft4, ft2
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	lw	a1, 256(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(a1)
	vx_join	t1
	slti	t1, t2, 128
	xori	t3, t1, 1
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa5
	fmadd.s	ft0, ft0, ft1, fa5
	vx_split_n	t1, t3
	beqz	t3, .LBB0_121
# %bb.109:                              #   in Loop: Header=BB0_114 Depth=2
	fmul.s	ft0, ft0, fa4
	fadd.s	ft1, ft0, ft0
.LBB0_110:                              # %join_stub447
                                        #   in Loop: Header=BB0_114 Depth=2
	vx_join	t1
.LBB0_111:                              # %join_stub448
                                        #   in Loop: Header=BB0_114 Depth=2
	vx_join	t0
.LBB0_112:                              # %join_stub449
                                        #   in Loop: Header=BB0_114 Depth=2
	vx_join	a7
	fmv.s	ft0, ft1
.LBB0_113:                              # %join_stub456
                                        #   in Loop: Header=BB0_114 Depth=2
	vx_join	a6
	fsw	ft0, 0(a4)
	add	a5, a5, s10
	add	a4, a4, s3
	add	a3, a3, s3
	sltiu	a6, a5, 512
	xori	a6, a6, 1
	vx_pred_n	a6, a2
	bnez	a6, .LBB0_125
.LBB0_114:                              # %.preheader28
                                        #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a7, a5, 31
	srli	a6, a5, 5
	lw	t0, 344(sp)                     # 4-byte Folded Reload
	or	a7, a7, t0
	lw	t0, 340(sp)                     # 4-byte Folded Reload
	or	t0, a6, t0
	slt	t0, t0, a7
	vx_split	a7, t0
	fmv.s	ft0, fa3
	bnez	t0, .LBB0_116
# %bb.115:                              #   in Loop: Header=BB0_114 Depth=2
	flw	ft0, 0(a3)
	fmul.s	ft0, ft0, fa6
.LBB0_116:                              # %join_stub457
                                        #   in Loop: Header=BB0_114 Depth=2
	vx_join	a7
	slli	a6, a6, 2
	add	a7, s1, a6
	add	a6, t5, a6
	flw	ft1, 0(a7)
	flw	ft2, 0(a6)
	fmax.s	ft1, ft1, ft2
	fsub.s	ft0, ft0, ft1
	feq.s	a6, ft0, ft0
	xori	a7, a6, 1
	vx_split	a6, a7
	bnez	a7, .LBB0_113
# %bb.117:                              #   in Loop: Header=BB0_114 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi0)(t6)
	flt.s	t0, ft1, ft0
	vx_split	a7, t0
	fmv.s	ft1, fa2
	bnez	t0, .LBB0_112
# %bb.118:                              #   in Loop: Header=BB0_114 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi1)(s5)
	flt.s	t1, ft0, ft1
	vx_split	t0, t1
	fmv.w.x	ft1, zero
	bnez	t1, .LBB0_111
# %bb.119:                              #   in Loop: Header=BB0_114 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s11)
	fmul.s	ft1, ft0, ft1
	fmv.w.x	ft2, zero
	fle.s	t1, ft2, ft1
	xor	t1, t1, zero
	snez	t2, t1
	vx_split	t1, t2
	fmv.s	ft2, fa0
	bnez	t2, .LBB0_108
# %bb.120:                              #   in Loop: Header=BB0_114 Depth=2
	fmv.s	ft2, fa1
	j	.LBB0_108
.LBB0_121:                              #   in Loop: Header=BB0_114 Depth=2
	mv	a1, s7
	mv	s7, s4
	mv	s4, s0
	mv	s0, t4
	slti	t4, t2, -126
	slli	t3, t2, 23
	vx_split_n	t2, t4
	beqz	t4, .LBB0_123
# %bb.122:                              #   in Loop: Header=BB0_114 Depth=2
	lui	t4, 309248
	add	t3, t3, t4
	fmv.w.x	ft1, t3
	fmul.s	ft0, ft0, ft1
	lui	t3, 210944
	fmv.w.x	ft1, t3
	fmul.s	ft1, ft0, ft1
	j	.LBB0_124
.LBB0_123:                              #   in Loop: Header=BB0_114 Depth=2
	lui	t4, 260096
	add	t3, t3, t4
	fmv.w.x	ft1, t3
	fmul.s	ft1, ft0, ft1
.LBB0_124:                              # %join_stub446
                                        #   in Loop: Header=BB0_114 Depth=2
	vx_join	t2
	mv	t4, s0
	mv	s0, s4
	mv	s4, s7
	mv	s7, a1
	j	.LBB0_110
.LBB0_125:                              # %.loopexit29.loopexit
                                        #   in Loop: Header=BB0_15 Depth=1
	lw	a1, 336(sp)                     # 4-byte Folded Reload
.LBB0_126:                              # %join_stub458
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	vx_split_n	a1, s7
	beqz	s7, .LBB0_129
# %bb.127:                              # %.preheader26.preheader
                                        #   in Loop: Header=BB0_15 Depth=1
	csrr	a2, tmask
	lw	a3, 60(sp)                      # 4-byte Folded Reload
	lw	a4, 72(sp)                      # 4-byte Folded Reload
	mv	a5, s6
	lw	a7, 332(sp)                     # 4-byte Folded Reload
.LBB0_128:                              # %.preheader26
                                        #   Parent Loop BB0_15 Depth=1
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
	add	a5, a5, s10
	add	a3, a3, a7
	sltiu	a6, a5, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a4)
	add	a4, a4, s3
	vx_pred	a6, a2
	bnez	a6, .LBB0_128
.LBB0_129:                              # %join_stub455
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	lw	a1, 252(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_131
# %bb.130:                              #   in Loop: Header=BB0_15 Depth=1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	lw	a2, 344(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, s0, a2
	#NO_APP
	lw	t6, 76(sp)                      # 4-byte Folded Reload
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_131:                              #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s0, s8
	#NO_APP
	vx_split_n	s0, a0
	beqz	a0, .LBB0_135
# %bb.132:                              # %.preheader24.preheader
                                        #   in Loop: Header=BB0_15 Depth=1
	mv	s11, s4
	csrr	s1, tmask
	lw	s4, 196(sp)                     # 4-byte Folded Reload
	lw	s5, 56(sp)                      # 4-byte Folded Reload
	lw	s7, 52(sp)                      # 4-byte Folded Reload
.LBB0_133:                              # %.preheader24
                                        #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s4)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s6, s6, s10
	add	s4, s4, s3
	sh	a0, 0(s5)
	add	s5, s5, s7
	sltiu	a0, s6, 512
	vx_pred	a0, s1
	bnez	a0, .LBB0_133
# %bb.134:                              # %.loopexit25.loopexit
                                        #   in Loop: Header=BB0_15 Depth=1
	mv	s4, s11
.LBB0_135:                              # %join_stub454
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	lw	a3, 244(sp)                     # 4-byte Folded Reload
	add	a1, a3, a1
	lw	a2, 240(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 1
	slli	a6, a3, 6
	slli	a3, a3, 8
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	sub	a0, a0, s4
	or	a4, a6, a2
	lw	t4, 120(sp)                     # 4-byte Folded Reload
	add	a5, t4, a2
	slli	a1, a1, 2
	lw	t6, 116(sp)                     # 4-byte Folded Reload
	add	a7, t6, a2
	lw	s5, 112(sp)                     # 4-byte Folded Reload
	add	t0, s5, a2
	lw	s1, 108(sp)                     # 4-byte Folded Reload
	add	t1, s1, a2
	lw	t2, 148(sp)                     # 4-byte Folded Reload
	add	t2, t2, a6
	lw	a2, 248(sp)                     # 4-byte Folded Reload
	or	t3, a3, a2
	add	a5, a5, a6
	sw	a5, 336(sp)                     # 4-byte Folded Spill
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	add	a3, a3, a1
	addi	s6, a4, 8
	addi	s7, a4, 128
	addi	s11, a4, 136
	add	a4, a7, a6
	add	a5, t0, a6
	add	a6, t1, a6
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	add	a1, t2, a1
	lw	a7, 104(sp)                     # 4-byte Folded Reload
	add	a7, a7, t3
	lw	t0, 100(sp)                     # 4-byte Folded Reload
	add	t0, t0, t3
	add	t1, t4, s6
	add	t2, t4, s7
	add	t3, t4, s11
	add	t4, t6, s6
	add	t5, t6, s7
	add	t6, t6, s11
	add	s0, s5, s6
	add	s4, s5, s7
	add	s5, s5, s11
	add	s6, s1, s6
	add	s7, s1, s7
	add	s11, s1, s11
	slli	a1, a1, 2
	lw	ra, 152(sp)                     # 4-byte Folded Reload
	add	ra, ra, a1
	li	s1, -16
	lui	a2, 1024
.LBB0_136:                              #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(ra)
	lw	a1, 336(sp)                     # 4-byte Folded Reload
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
	or	a1, a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	flw	fs8, 0(a4)
	flw	fs9, 0(t4)
	flw	fs10, 0(t5)
	flw	fs11, 0(t6)
	addi	a1, a0, -32
	or	a1, a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	flw	fs8, 0(a5)
	flw	fs9, 0(s0)
	flw	fs10, 0(s4)
	flw	fs11, 0(s5)
	addi	a1, a0, -16
	or	a1, a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	flw	fs8, 0(a6)
	flw	fs9, 0(s6)
	flw	fs10, 0(s7)
	flw	fs11, 0(s11)
	or	a1, a0, a2
	addi	s1, s1, 16
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, s8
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
	addi	ra, ra, 64
	addi	a7, a7, 64
	addi	a0, a0, 1024
	addi	t0, t0, 64
	li	a1, 48
	bltu	s1, a1, .LBB0_136
# %bb.137:                              #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	lw	s7, 224(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, s7
	beqz	s7, .LBB0_142
# %bb.138:                              # %.preheader23.preheader
                                        #   in Loop: Header=BB0_15 Depth=1
	csrr	a1, tmask
	lw	a2, 232(sp)                     # 4-byte Folded Reload
	lw	a3, 208(sp)                     # 4-byte Folded Reload
	lw	a4, 192(sp)                     # 4-byte Folded Reload
	lw	s6, 216(sp)                     # 4-byte Folded Reload
	mv	a5, s6
	lw	s0, 228(sp)                     # 4-byte Folded Reload
	lw	s1, 220(sp)                     # 4-byte Folded Reload
	lui	a7, 2048
	li	t0, 56
.LBB0_139:                              # %.preheader23
                                        #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s10
	add	a3, a3, s3
	add	a2, a2, s3
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s3
	vx_pred	a6, a1
	bnez	a6, .LBB0_139
# %bb.140:                              #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	csrr	a1, tmask
	lw	a2, 200(sp)                     # 4-byte Folded Reload
	lw	a3, 204(sp)                     # 4-byte Folded Reload
	lw	a4, 188(sp)                     # 4-byte Folded Reload
	mv	a5, s6
.LBB0_141:                              #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	flw	fa3, -1152(a4)
	add	a5, a5, s10
	add	a3, a3, s3
	add	a2, a2, s3
	sltiu	a6, a5, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a4)
	add	a4, a4, s3
	vx_pred	a6, a1
	bnez	a6, .LBB0_141
	j	.LBB0_143
.LBB0_142:                              #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	lw	s6, 216(sp)                     # 4-byte Folded Reload
	lw	s0, 228(sp)                     # 4-byte Folded Reload
	lw	s1, 220(sp)                     # 4-byte Folded Reload
	lui	a7, 2048
	li	t0, 56
.LBB0_143:                              # %join_stub453
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	vx_split	a0, s7
	bnez	s7, .LBB0_144
	j	.LBB0_13
.LBB0_144:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_15 Depth=1
	csrr	a1, tmask
	lw	a2, 192(sp)                     # 4-byte Folded Reload
	lw	a3, 232(sp)                     # 4-byte Folded Reload
	mv	a4, s6
.LBB0_145:                              # %.preheader
                                        #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s10
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_145
# %bb.146:                              #   in Loop: Header=BB0_15 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s8
	#NO_APP
	csrr	a1, tmask
	lw	a2, 188(sp)                     # 4-byte Folded Reload
	lw	a3, 204(sp)                     # 4-byte Folded Reload
	mv	a4, s6
.LBB0_147:                              #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s10
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_147
	j	.LBB0_14
.LBB0_148:                              # %.loopexit31.loopexit
	lw	t1, 28(sp)                      # 4-byte Folded Reload
	lw	t2, 24(sp)                      # 4-byte Folded Reload
	lw	t5, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	t6, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 48(sp)                      # 4-byte Folded Reload
.LBB0_149:                              # %.loopexit31
	vx_split_n	a0, t4
	beqz	t4, .LBB0_154
# %bb.150:
	slli	a1, t2, 15
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	add	a2, t3, a2
	add	a1, t1, a1
	add	a2, t5, a2
	csrr	a3, tmask
	j	.LBB0_152
.LBB0_151:                              # %join_stub450
                                        #   in Loop: Header=BB0_152 Depth=1
	vx_join	a4
	add	s6, s6, s10
	add	a2, a2, s3
	sltiu	a4, s6, 1024
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_154
.LBB0_152:                              # =>This Inner Loop Header: Depth=1
	srli	a6, s6, 6
	andi	a4, s6, 63
	lw	a5, 340(sp)                     # 4-byte Folded Reload
	or	a7, a6, a5
	or	a5, a4, s1
	slti	a4, a7, 128
	slti	t0, a5, 64
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_151
# %bb.153:                              #   in Loop: Header=BB0_152 Depth=1
	slli	a6, a6, 2
	slli	a7, a7, 8
	add	a6, t6, a6
	flw	fa5, 0(a2)
	flw	fa4, 0(a6)
	add	a7, a1, a7
	slli	a5, a5, 2
	add	a5, a7, a5
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a5)
	j	.LBB0_151
.LBB0_154:                              # %join_stub451
	vx_join	a0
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
