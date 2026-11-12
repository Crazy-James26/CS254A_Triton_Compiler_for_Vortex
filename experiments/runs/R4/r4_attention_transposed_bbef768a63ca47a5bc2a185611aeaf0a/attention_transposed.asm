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
	addi	sp, sp, -464
	sw	ra, 460(sp)                     # 4-byte Folded Spill
	sw	a0, 248(sp)
	#APP
	csrr	s7, 3283
	#NO_APP
	#APP
	csrr	s1, 3289
	#NO_APP
	#APP
	csrr	s2, 3295
	#NO_APP
	#APP
	csrr	ra, 3282
	#NO_APP
	#APP
	csrr	s6, 3280
	#NO_APP
	#APP
	csrr	a2, 3281
	#NO_APP
	addi	s4, s6, 256
	slli	a1, s4, 4
	sw	a2, 56(sp)                      # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	li	a5, 0
	lui	a2, 524288
	addi	a2, a2, 1
	#APP
	.insn r 11, 6, 0, a2, s4, a2
	#NO_APP
	#APP
	csrr	a2, 3286
	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	slli	a2, a2, 4
	slli	a4, a3, 4
	add	a3, a4, a3
	add	a2, a3, a2
	mv	t6, s2
	#APP
	.insn r4 43, 0, 0, t6, a1, a5, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a2, 1
	#APP
	.insn r 11, 4, 0, zero, s4, ra
	#NO_APP
	sltiu	a3, s7, 1024
	slli	t1, a2, 11
	vx_split_n	a6, a3
	slli	t0, s7, 2
	slli	s3, s1, 2
	sw	a3, 28(sp)                      # 4-byte Folded Spill
	beqz	a3, .LBB0_5
# %bb.3:                                # %.preheader32.preheader
	add	a2, t0, t1
	add	a2, s2, a2
	csrr	a3, tmask
	mv	a4, s7
.LBB0_4:                                # %.preheader32
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s3
	sltiu	a5, a4, 1024
	vx_pred	a5, a3
	bnez	a5, .LBB0_4
.LBB0_5:                                # %join_stub191
	vx_join	a6
	li	s0, 3
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	slli	s0, s0, 11
	sltiu	s9, s7, 16
	vx_split_n	a2, s9
	beqz	s9, .LBB0_8
# %bb.6:                                # %.preheader30.preheader
	add	a4, t0, s0
	csrr	a3, tmask
	add	a4, s2, a4
	lui	a5, 1046528
	mv	a6, s7
.LBB0_7:                                # %.preheader30
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s1
	add	a4, a4, s3
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
.LBB0_8:                                # %join_stub190
	add	a3, s2, s0
	sw	a3, 212(sp)                     # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lui	a2, 2
	addi	a3, a2, -1984
	vx_split_n	a2, s9
	beqz	s9, .LBB0_11
# %bb.9:                                # %.preheader28.preheader
	add	a4, s0, t0
	add	a4, a4, s2
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, s7
.LBB0_10:                               # %.preheader28
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s1
	add	a4, a4, s3
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub189
	add	a3, s2, a3
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	vx_join	a2
	sw	s0, 244(sp)                     # 4-byte Folded Spill
	sw	t1, 32(sp)                      # 4-byte Folded Spill
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	#APP
	csrr	s11, 3286
	#NO_APP
	slli	s11, s11, 4
	addi	a6, s11, 16
	li	a2, 17
	bge	a6, a2, .LBB0_13
# %bb.12:
	blez	a6, .LBB0_15
.LBB0_13:
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_15
# %bb.14:
	li	a2, 0
	lui	a3, 524288
	addi	a3, a3, 2
	#APP
	.insn r 11, 6, 0, a3, s4, a3
	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	lui	a4, 2
	addi	t6, a4, -1920
	add	t6, s2, t6
	slli	a5, a3, 4
	add	a3, a5, a3
	addi	a5, a1, 1
	#APP
	.insn r4 43, 0, 0, t6, a5, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a2, 3288
	#NO_APP
	addi	a5, a1, 2
	addi	t6, a4, 1344
	add	t6, s2, t6
	slli	a2, a2, 6
	#APP
	.insn r4 43, 0, 0, t6, a5, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_15:
	lui	a2, 2
	addi	a0, a1, 1
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 2
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	slli	a4, s7, 3
	sw	a6, 140(sp)                     # 4-byte Folded Spill
	lui	a6, 3
	srli	a5, s7, 2
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	add	a1, t0, s2
	slli	a0, s7, 5
	sw	a0, 240(sp)                     # 4-byte Folded Spill
	slli	a7, s7, 1
	lui	t1, 524288
	fmv.w.x	fs0, zero
	lui	s5, 522240
	lui	s10, 782336
	lui	t0, 258048
	lui	a0, 260096
	addi	t2, a2, -1920
	addi	t3, a2, 1344
	andi	a4, a4, -32
	addi	t4, a2, 128
	addi	s8, a2, 640
	addi	t5, a2, 704
	addi	a6, a6, -704
	slli	t6, a5, 9
	addi	a2, a2, 156
	lw	a3, 244(sp)                     # 4-byte Folded Reload
	add	a3, a1, a3
	add	a7, a7, s2
	slli	a5, a5, 10
	addi	t1, t1, 2
	sw	t1, 40(sp)                      # 4-byte Folded Spill
	lui	t1, 1046528
	fmv.w.x	fs1, t1
	lui	t1, 253952
	fmv.w.x	fs2, t1
	fmv.w.x	fs3, s5
	fmv.w.x	fs4, s10
	fmv.w.x	fs5, t0
	fmv.w.x	fs6, a0
	add	t2, s2, t2
	sw	t2, 144(sp)                     # 4-byte Folded Spill
	add	t3, s2, t3
	sw	t3, 36(sp)                      # 4-byte Folded Spill
	slli	a0, a4, 2
	add	s8, s2, s8
	add	t5, s2, t5
	sw	t5, 132(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 1
	add	t6, s2, t6
	add	t0, a1, a2
	add	a2, s2, a2
	add	a7, a7, a6
	sw	a7, 72(sp)                      # 4-byte Folded Spill
	lw	a7, 32(sp)                      # 4-byte Folded Reload
	add	a5, a7, a5
	add	a1, a1, a6
	add	a0, s2, a0
	add	a4, s2, a4
	addi	a7, t0, 484
	sw	a7, 168(sp)                     # 4-byte Folded Spill
	lw	a7, 240(sp)                     # 4-byte Folded Reload
	add	a7, a2, a7
	addi	t1, t0, 548
	sw	t1, 64(sp)                      # 4-byte Folded Spill
	addi	t1, t0, 612
	sw	t1, 164(sp)                     # 4-byte Folded Spill
	addi	t0, t0, 1124
	sw	t0, 160(sp)                     # 4-byte Folded Spill
	sw	s2, 20(sp)                      # 4-byte Folded Spill
	add	a5, a5, s2
	addi	a2, a2, 1188
	sw	a2, 124(sp)                     # 4-byte Folded Spill
	add	a0, a0, t4
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	addi	a0, a1, 256
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	addi	a0, a1, 320
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	add	a4, a4, a6
	sw	a4, 116(sp)                     # 4-byte Folded Spill
	lw	a6, 140(sp)                     # 4-byte Folded Reload
	addi	a0, a5, 536
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 512
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	andi	a0, s7, -4
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	slli	s10, s1, 5
	slli	s5, s1, 1
	li	t1, 16
	sw	a3, 176(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 64
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	addi	a0, t6, 16
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	addi	a0, t6, 32
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	addi	a0, t6, 48
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	addi	a0, t6, 64
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	addi	a0, t6, 80
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	addi	a0, t6, 96
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	sw	t6, 128(sp)                     # 4-byte Folded Spill
	addi	a0, t6, 112
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	sw	a7, 68(sp)                      # 4-byte Folded Spill
	addi	a0, a7, 640
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	sw	zero, 220(sp)                   # 4-byte Folded Spill
	sw	zero, 52(sp)                    # 4-byte Folded Spill
	li	a4, 0
	sw	s7, 172(sp)                     # 4-byte Folded Spill
	sw	ra, 180(sp)                     # 4-byte Folded Spill
	sw	s6, 208(sp)                     # 4-byte Folded Spill
	lw	t0, 212(sp)                     # 4-byte Folded Reload
	sw	s4, 136(sp)                     # 4-byte Folded Spill
	sw	s9, 224(sp)                     # 4-byte Folded Spill
	j	.LBB0_18
.LBB0_16:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
.LBB0_17:                               # %join_stub172
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 1
	sw	a0, 220(sp)                     # 4-byte Folded Spill
	lw	a4, 204(sp)                     # 4-byte Folded Reload
.LBB0_18:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_29 Depth 2
                                        #     Child Loop BB0_52 Depth 2
                                        #     Child Loop BB0_70 Depth 2
                                        #     Child Loop BB0_84 Depth 2
                                        #     Child Loop BB0_87 Depth 2
                                        #     Child Loop BB0_90 Depth 2
                                        #     Child Loop BB0_93 Depth 2
                                        #     Child Loop BB0_95 Depth 2
                                        #     Child Loop BB0_99 Depth 2
                                        #     Child Loop BB0_101 Depth 2
	li	a0, 17
	blt	t1, a6, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_18 Depth=1
	mv	a0, a6
.LBB0_20:                               #   in Loop: Header=BB0_18 Depth=1
	bge	a4, a0, .LBB0_102
# %bb.21:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s4, ra
	#NO_APP
	li	a0, 17
	blt	t1, a6, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_18 Depth=1
	mv	a0, a6
.LBB0_23:                               #   in Loop: Header=BB0_18 Depth=1
	addi	a5, a4, 8
	bge	a5, a0, .LBB0_26
# %bb.24:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, s4, a0
	#NO_APP
	not	a0, a4
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 7
	andi	a0, a0, 1024
	lw	t6, 144(sp)                     # 4-byte Folded Reload
	add	t6, t6, a0
	slli	a2, a1, 4
	add	a1, a1, a5
	add	a1, a2, a1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a2, 3288
	#NO_APP
	lw	t6, 36(sp)                      # 4-byte Folded Reload
	add	t6, t6, a0
	slli	a2, a2, 6
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_26:                               #   in Loop: Header=BB0_18 Depth=1
	sw	a5, 204(sp)                     # 4-byte Folded Spill
	fmv.s	ft0, fs0
	fmv.s	ft1, fs0
	fmv.s	ft2, fs0
	fmv.s	ft3, fs0
	fmv.s	ft4, fs0
	fmv.s	ft5, fs0
	fmv.s	ft6, fs0
	fmv.s	ft7, fs0
	#APP
	csrr	a3, tid
	#NO_APP
	#APP
	csrr	a5, ng
	#NO_APP
	slli	a1, a4, 7
.Lpcrel_hi0:
	auipc	a2, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 188(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 244(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a0, %pcrel_hi(.LCPI0_3)
	sw	a0, 240(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a0, %pcrel_hi(.LCPI0_4)
	sw	a0, 236(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a0, %pcrel_hi(.LCPI0_5)
	sw	a0, 232(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a0, %pcrel_hi(.LCPI0_6)
	sw	a0, 228(sp)                     # 4-byte Folded Spill
	andi	a0, a1, 1024
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	mv	a1, a3
	sw	a3, 216(sp)                     # 4-byte Folded Spill
	srli	a3, a3, 1
	slli	a1, a1, 1
	sw	a5, 200(sp)                     # 4-byte Folded Spill
	sub	t3, a0, a5
	andi	a0, a1, 2
	slli	t2, a3, 7
	lui	s9, 2048
	or	a1, t3, s9
	addi	a7, t3, 16
	addi	a6, t3, 32
	addi	a5, t3, 48
	sw	a0, 196(sp)                     # 4-byte Folded Spill
	slli	t1, a0, 1
	lw	s4, 128(sp)                     # 4-byte Folded Reload
	add	a0, s4, t2
	or	t5, t2, t1
	add	a0, a0, t1
	addi	t6, t5, 8
	addi	t4, t5, 256
	addi	t5, t5, 264
	add	s0, s4, t6
	add	s2, s4, t4
	flw	fs8, 0(a0)
	add	a0, s4, t5
	flw	fs9, 0(s0)
	flw	fs10, 0(s2)
	flw	fs11, 0(a0)
	addi	a0, t3, 64
	lw	s4, 100(sp)                     # 4-byte Folded Reload
	add	s0, s4, t2
	add	s0, s0, t1
	add	s2, s4, t6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s0)
	add	a1, s4, t4
	flw	fs9, 0(s2)
	add	s0, s4, t5
	flw	fs10, 0(a1)
	flw	fs11, 0(s0)
	or	a1, a7, s9
	lw	s2, 96(sp)                      # 4-byte Folded Reload
	add	a7, s2, t2
	add	a7, a7, t1
	add	s0, s2, t6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a7)
	add	a1, s2, t4
	flw	fs9, 0(s0)
	add	a7, s2, t5
	flw	fs10, 0(a1)
	flw	fs11, 0(a7)
	or	a1, a6, s9
	lw	s0, 92(sp)                      # 4-byte Folded Reload
	add	a6, s0, t2
	add	a6, a6, t1
	add	a7, s0, t6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a6)
	add	a1, s0, t4
	flw	fs9, 0(a7)
	add	a6, s0, t5
	flw	fs10, 0(a1)
	flw	fs11, 0(a6)
	or	a1, a5, s9
	lw	a7, 88(sp)                      # 4-byte Folded Reload
	add	a5, a7, t2
	add	a5, a5, t1
	add	a6, a7, t6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a5)
	add	a1, a7, t4
	flw	fs9, 0(a6)
	add	a5, a7, t5
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	or	a1, a0, s9
	lw	a6, 84(sp)                      # 4-byte Folded Reload
	add	a0, a6, t2
	add	a0, a0, t1
	add	a5, a6, t6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a0)
	add	a0, a6, t4
	flw	fs9, 0(a5)
	add	a1, a6, t5
	flw	fs10, 0(a0)
	flw	fs11, 0(a1)
	addi	a0, t3, 80
	or	a1, a0, s9
	lw	a5, 80(sp)                      # 4-byte Folded Reload
	add	a0, a5, t2
	add	a0, a0, t1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a0)
	add	a0, a5, t6
	flw	fs9, 0(a0)
	add	a0, a5, t4
	flw	fs10, 0(a0)
	add	a0, a5, t5
	flw	fs11, 0(a0)
	addi	a0, t3, 96
	or	a1, a0, s9
	lw	a6, 76(sp)                      # 4-byte Folded Reload
	add	t2, a6, t2
	sw	t1, 192(sp)                     # 4-byte Folded Spill
	add	t2, t2, t1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t2)
.Lpcrel_hi7:
	auipc	t2, %pcrel_hi(.LCPI0_7)
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	andi	a0, a0, 1
	addi	a1, t3, 112
	add	t6, a6, t6
	flw	fs9, 0(t6)
	sw	a3, 216(sp)                     # 4-byte Folded Spill
	slli	a5, a3, 5
	add	t4, a6, t4
	add	t5, a6, t5
	flw	fs10, 0(t4)
	flw	fs11, 0(t5)
	slli	a3, a0, 2
	or	a1, a1, s9
	lw	a0, 120(sp)                     # 4-byte Folded Reload
	add	a5, a0, a5
	sw	a3, 184(sp)                     # 4-byte Folded Spill
	add	a5, a5, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	fsw	ft0, 0(a5)
	fsw	ft2, 8(a5)
	fsw	ft4, 16(a5)
	fsw	ft6, 24(a5)
	fsw	ft1, 64(a5)
	fsw	ft3, 72(a5)
	fsw	ft5, 80(a5)
	fsw	ft7, 88(a5)
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	a5, 224(sp)                     # 4-byte Folded Reload
	vx_split_n	t4, a5
.Lpcrel_hi8:
	auipc	a1, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	a3, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_10)
	lui	a0, 520192
	fmv.w.x	fa5, a0
	beqz	a5, .LBB0_61
# %bb.27:                               #   in Loop: Header=BB0_18 Depth=1
	addi	a6, a4, 1
	addi	t5, a4, 2
	addi	t6, a4, 3
	addi	s2, a4, 4
	addi	s9, a4, 5
	addi	ra, a4, 6
	addi	a0, a4, 7
	csrr	a5, tmask
	sltiu	a6, a6, 17
	mv	s6, s7
	lw	s7, 68(sp)                      # 4-byte Folded Reload
	lw	s4, 168(sp)                     # 4-byte Folded Reload
	lw	t1, 188(sp)                     # 4-byte Folded Reload
	j	.LBB0_29
.LBB0_28:                               # %join_stub180
                                        #   in Loop: Header=BB0_29 Depth=2
	fmax.s	fa4, fa4, fa3
	vx_join	a7
	fmax.s	fa4, fa4, fa2
	add	s6, s6, s1
	add	s7, s7, s10
	fsw	fa4, 0(s4)
	add	s4, s4, s3
	sltiu	a7, s6, 16
	xori	a7, a7, 1
	vx_pred_n	a7, a5
	bnez	a7, .LBB0_45
.LBB0_29:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	a7, a4, 17
	add	s0, s11, s6
	slt	t0, s0, a4
	xori	t0, t0, 1
	and	t0, a7, t0
	vx_split_n	a7, t0
	fmv.s	fa4, fs1
	beqz	t0, .LBB0_31
# %bb.30:                               #   in Loop: Header=BB0_29 Depth=2
	flw	fa4, -28(s7)
	fmul.s	fa4, fa4, fs2
.LBB0_31:                               # %join_stub187
                                        #   in Loop: Header=BB0_29 Depth=2
	vx_join	a7
	slt	a7, a4, s0
	and	t0, a6, a7
	vx_split_n	a7, t0
	fmv.s	fa2, fs1
	beqz	t0, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_29 Depth=2
	flw	fa3, -24(s7)
	fmul.s	fa2, fa3, fs2
.LBB0_33:                               # %join_stub186
                                        #   in Loop: Header=BB0_29 Depth=2
	vx_join	a7
	sltiu	a7, t5, 17
	slt	t0, s0, t5
	xori	t0, t0, 1
	and	t0, a7, t0
	vx_split_n	a7, t0
	fmv.s	fa3, fs1
	beqz	t0, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_29 Depth=2
	flw	fa3, -20(s7)
	fmul.s	fa3, fa3, fs2
.LBB0_35:                               # %join_stub185
                                        #   in Loop: Header=BB0_29 Depth=2
	fmax.s	fa2, fa4, fa2
	vx_join	a7
	sltiu	a7, t6, 17
	slt	t0, s0, t6
	xori	t0, t0, 1
	and	t0, a7, t0
	vx_split_n	a7, t0
	fmv.s	fa4, fs1
	beqz	t0, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_29 Depth=2
	flw	fa4, -16(s7)
	fmul.s	fa4, fa4, fs2
.LBB0_37:                               # %join_stub184
                                        #   in Loop: Header=BB0_29 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a7
	sltiu	a7, s2, 17
	slt	t0, s0, s2
	xori	t0, t0, 1
	and	t0, a7, t0
	vx_split_n	a7, t0
	fmv.s	fa3, fs1
	beqz	t0, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_29 Depth=2
	flw	fa3, -12(s7)
	fmul.s	fa3, fa3, fs2
.LBB0_39:                               # %join_stub183
                                        #   in Loop: Header=BB0_29 Depth=2
	fmax.s	fa2, fa2, fa4
	vx_join	a7
	sltiu	a7, s9, 17
	slt	t0, s0, s9
	xori	t0, t0, 1
	and	t0, a7, t0
	vx_split_n	a7, t0
	fmv.s	fa4, fs1
	beqz	t0, .LBB0_41
# %bb.40:                               #   in Loop: Header=BB0_29 Depth=2
	flw	fa4, -8(s7)
	fmul.s	fa4, fa4, fs2
.LBB0_41:                               # %join_stub182
                                        #   in Loop: Header=BB0_29 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a7
	sltiu	a7, ra, 17
	slt	t0, s0, ra
	xori	t0, t0, 1
	and	t0, a7, t0
	vx_split_n	a7, t0
	fmv.s	fa3, fs1
	beqz	t0, .LBB0_43
# %bb.42:                               #   in Loop: Header=BB0_29 Depth=2
	flw	fa3, -4(s7)
	fmul.s	fa3, fa3, fs2
.LBB0_43:                               # %join_stub181
                                        #   in Loop: Header=BB0_29 Depth=2
	fmax.s	fa4, fa2, fa4
	vx_join	a7
	sltiu	a7, a0, 17
	slt	t0, s0, a0
	xori	t0, t0, 1
	and	t0, a7, t0
	vx_split_n	a7, t0
	fmv.s	fa2, fs1
	beqz	t0, .LBB0_28
# %bb.44:                               #   in Loop: Header=BB0_29 Depth=2
	flw	fa2, 0(s7)
	fmul.s	fa2, fa2, fs2
	j	.LBB0_28
.LBB0_45:                               #   in Loop: Header=BB0_18 Depth=1
	lw	ra, 180(sp)                     # 4-byte Folded Reload
	lw	s6, 208(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	csrr	a0, tmask
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	lw	a6, 64(sp)                      # 4-byte Folded Reload
	lw	s7, 172(sp)                     # 4-byte Folded Reload
	mv	t5, s7
	lw	t0, 212(sp)                     # 4-byte Folded Reload
	lui	s4, 1046528
	j	.LBB0_52
.LBB0_46:                               #   in Loop: Header=BB0_52 Depth=2
	fadd.s	fa3, fa3, fa2
	lw	a7, 240(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a7)
	lw	a7, 236(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a7)
	lw	a7, 232(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(a7)
	lw	a7, 228(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s6, fa3, rtz
	fcvt.s.w	fa3, s6
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(t2)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi8)(a1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(a3)
	fmadd.s	fa0, fa4, ft0, fa0
	fmadd.s	fa2, fa4, fa0, fa2
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	s4
	slti	a7, s6, 128
	xori	a7, a7, 1
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fs5
	fmadd.s	fa3, fa4, fa3, fs6
	fmadd.s	fa4, fa4, fa3, fs6
	vx_split_n	s4, a7
	beqz	a7, .LBB0_57
# %bb.47:                               #   in Loop: Header=BB0_52 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_48:                               # %join_stub165
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	s4
	lw	s6, 208(sp)                     # 4-byte Folded Reload
	lui	s4, 1046528
.LBB0_49:                               # %join_stub166
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	s2
.LBB0_50:                               # %join_stub167
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	s0
	fmv.s	fa4, fa3
.LBB0_51:                               # %join_stub179
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	t6
	fsw	fa4, 0(a6)
	add	t5, t5, s1
	add	a6, a6, s3
	add	a5, a5, s3
	sltiu	a7, t5, 16
	xori	a7, a7, 1
	vx_pred_n	a7, a0
	bnez	a7, .LBB0_62
.LBB0_52:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa4, 0(a5)
	flw	fa3, -64(a6)
	fmax.s	fa3, fa4, fa3
	fsub.s	fa4, fa4, fa3
	feq.s	a7, fa4, fa4
	xori	a7, a7, 1
	vx_split	t6, a7
	bnez	a7, .LBB0_51
# %bb.53:                               #   in Loop: Header=BB0_52 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	a7, fa3, fa4
	vx_split	s0, a7
	fmv.s	fa3, fs3
	bnez	a7, .LBB0_50
# %bb.54:                               #   in Loop: Header=BB0_52 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(t1)
	flt.s	a7, fa4, fa3
	vx_split	s2, a7
	fmv.s	fa3, fs0
	bnez	a7, .LBB0_49
# %bb.55:                               #   in Loop: Header=BB0_52 Depth=2
	lw	a7, 244(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a7)
	fmul.s	fa3, fa4, fa3
	fle.s	a7, fs0, fa3
	xor	a7, a7, zero
	snez	a7, a7
	vx_split	s4, a7
	fmv.s	fa2, fs5
	bnez	a7, .LBB0_46
# %bb.56:                               #   in Loop: Header=BB0_52 Depth=2
	fmv.s	fa2, fs4
	j	.LBB0_46
.LBB0_57:                               #   in Loop: Header=BB0_52 Depth=2
	slti	t0, s6, -126
	slli	a7, s6, 23
	vx_split_n	s6, t0
	beqz	t0, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_52 Depth=2
	lui	t0, 309248
	add	a7, a7, t0
	fmv.w.x	fa3, a7
	fmul.s	fa4, fa4, fa3
	lui	a7, 210944
	fmv.w.x	fa3, a7
	fmul.s	fa3, fa4, fa3
	lw	t0, 212(sp)                     # 4-byte Folded Reload
	j	.LBB0_60
.LBB0_59:                               #   in Loop: Header=BB0_52 Depth=2
	lui	t0, 260096
	add	a7, a7, t0
	fmv.w.x	fa3, a7
	fmul.s	fa3, fa4, fa3
	lw	t0, 212(sp)                     # 4-byte Folded Reload
.LBB0_60:                               # %join_stub164
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	s6
	j	.LBB0_48
.LBB0_61:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lui	s4, 1046528
	lw	t1, 188(sp)                     # 4-byte Folded Reload
.LBB0_62:                               # %join_stub188
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	andi	a0, a0, 1
	lw	s9, 216(sp)                     # 4-byte Folded Reload
	slli	s9, s9, 3
	slli	a0, a0, 10
	sw	a0, 188(sp)                     # 4-byte Folded Spill
	vx_join	t4
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	sltiu	t4, s7, 128
	vx_split_n	t5, t4
	beqz	t4, .LBB0_82
# %bb.63:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	t6, tmask
	lw	ra, 164(sp)                     # 4-byte Folded Reload
	mv	s2, s7
	j	.LBB0_70
.LBB0_64:                               #   in Loop: Header=BB0_70 Depth=2
	fadd.s	fa2, fa2, fa1
	lw	a7, 240(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a7)
	lw	a7, 236(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(a7)
	lw	a7, 232(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(a7)
	lw	a7, 228(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s4, fa2, rtz
	fcvt.s.w	fa2, s4
	fmadd.s	fa4, fa2, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(t2)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(a1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi9)(a3)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	s0
	slti	a7, s4, 128
	xori	a7, a7, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fs6
	fmadd.s	fa4, fa4, fa3, fs6
	vx_split_n	s0, a7
	beqz	a7, .LBB0_77
# %bb.65:                               #   in Loop: Header=BB0_70 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_66:                               # %join_stub169
                                        #   in Loop: Header=BB0_70 Depth=2
	vx_join	s0
	lui	s4, 1046528
.LBB0_67:                               # %join_stub170
                                        #   in Loop: Header=BB0_70 Depth=2
	vx_join	a6
.LBB0_68:                               # %join_stub171
                                        #   in Loop: Header=BB0_70 Depth=2
	vx_join	a5
	fmv.s	fa4, fa3
.LBB0_69:                               # %join_stub176
                                        #   in Loop: Header=BB0_70 Depth=2
	vx_join	a0
	fsw	fa4, 0(ra)
	add	s2, s2, s1
	add	ra, ra, s3
	sltiu	a0, s2, 128
	xori	a0, a0, 1
	vx_pred_n	a0, t6
	bnez	a0, .LBB0_81
.LBB0_70:                               # %.preheader25
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a5, s2, 7
	srli	a0, s2, 3
	or	a5, a5, a4
	or	a6, a0, s11
	slt	a6, a6, a5
	sltiu	a5, a5, 17
	not	a6, a6
	and	a6, a6, a5
	vx_split_n	a5, a6
	fmv.w.x	fa4, s4
	beqz	a6, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_70 Depth=2
	flw	fa4, -640(ra)
	fmul.s	fa4, fa4, fs2
.LBB0_72:                               # %join_stub177
                                        #   in Loop: Header=BB0_70 Depth=2
	vx_join	a5
	slli	a0, a0, 2
	add	a5, t0, a0
	add	a0, s8, a0
	flw	fa3, 0(a5)
	flw	fa2, 0(a0)
	fmax.s	fa3, fa3, fa2
	fsub.s	fa4, fa4, fa3
	feq.s	a0, fa4, fa4
	xori	a5, a0, 1
	vx_split	a0, a5
	bnez	a5, .LBB0_69
# %bb.73:                               #   in Loop: Header=BB0_70 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	a6, fa3, fa4
	vx_split	a5, a6
	lui	a7, 522240
	fmv.w.x	fa3, a7
	bnez	a6, .LBB0_68
# %bb.74:                               #   in Loop: Header=BB0_70 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(t1)
	flt.s	a7, fa4, fa3
	vx_split	a6, a7
	fmv.w.x	fa3, zero
	bnez	a7, .LBB0_67
# %bb.75:                               #   in Loop: Header=BB0_70 Depth=2
	lw	a7, 244(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a7)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	a7, fa1, fa2
	lui	s0, 258048
	fmv.w.x	fa3, s0
	xor	a7, a7, zero
	snez	a7, a7
	vx_split	s0, a7
	fmv.s	fa1, fa3
	bnez	a7, .LBB0_64
# %bb.76:                               #   in Loop: Header=BB0_70 Depth=2
	lui	a7, 782336
	fmv.w.x	fa1, a7
	j	.LBB0_64
.LBB0_77:                               #   in Loop: Header=BB0_70 Depth=2
	slti	t0, s4, -126
	slli	a7, s4, 23
	vx_split_n	s4, t0
	beqz	t0, .LBB0_79
# %bb.78:                               #   in Loop: Header=BB0_70 Depth=2
	lui	t0, 309248
	add	a7, a7, t0
	fmv.w.x	fa3, a7
	fmul.s	fa4, fa4, fa3
	lui	a7, 210944
	fmv.w.x	fa3, a7
	fmul.s	fa3, fa4, fa3
	lw	t0, 212(sp)                     # 4-byte Folded Reload
	j	.LBB0_80
.LBB0_79:                               #   in Loop: Header=BB0_70 Depth=2
	lui	t0, 260096
	add	a7, a7, t0
	fmv.w.x	fa3, a7
	fmul.s	fa3, fa4, fa3
	lw	t0, 212(sp)                     # 4-byte Folded Reload
.LBB0_80:                               # %join_stub168
                                        #   in Loop: Header=BB0_70 Depth=2
	vx_join	s4
	j	.LBB0_66
.LBB0_81:                               # %.loopexit26.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	ra, 180(sp)                     # 4-byte Folded Reload
.LBB0_82:                               # %join_stub178
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_85
# %bb.83:                               # %.preheader23.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	mv	a4, s7
.LBB0_84:                               # %.preheader23
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -28(a2)
	flw	fa4, -24(a2)
	flw	fa3, -20(a2)
	flw	fa2, -16(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	flw	fa4, -12(a2)
	flw	fa3, -8(a2)
	flw	fa2, -4(a2)
	flw	fa1, 0(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	add	a4, a4, s1
	add	a2, a2, s10
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_84
.LBB0_85:                               # %join_stub175
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	vx_split_n	s0, t4
	beqz	t4, .LBB0_89
# %bb.86:                               # %.preheader21.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	s2, tmask
	lw	s4, 164(sp)                     # 4-byte Folded Reload
	lw	s6, 72(sp)                      # 4-byte Folded Reload
.LBB0_87:                               # %.preheader21
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s4)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s7, s7, s1
	add	s4, s4, s3
	sh	a0, 0(s6)
	add	s6, s6, s5
	sltiu	a0, s7, 128
	vx_pred	a0, s2
	bnez	a0, .LBB0_87
# %bb.88:                               # %.loopexit22.loopexit
                                        #   in Loop: Header=BB0_18 Depth=1
	lw	s7, 172(sp)                     # 4-byte Folded Reload
	lw	ra, 180(sp)                     # 4-byte Folded Reload
	lw	s6, 208(sp)                     # 4-byte Folded Reload
.LBB0_89:                               # %join_stub174
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	lw	a4, 216(sp)                     # 4-byte Folded Reload
	add	a1, a4, a1
	lw	t1, 116(sp)                     # 4-byte Folded Reload
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	add	a0, t1, a0
	lw	a3, 196(sp)                     # 4-byte Folded Reload
	or	a2, a3, s9
	add	a3, s9, a3
	slli	s9, s9, 1
	slli	a4, a4, 8
	lw	a5, 124(sp)                     # 4-byte Folded Reload
	lw	a6, 188(sp)                     # 4-byte Folded Reload
	add	a5, a5, a6
	add	a0, a0, s9
	slli	a6, a2, 1
	slli	a7, a3, 1
	slli	a1, a1, 2
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	or	t0, a4, a2
	lw	a2, 200(sp)                     # 4-byte Folded Reload
	sub	a2, a5, a2
	add	a3, t1, a6
	add	a4, a7, t1
	lw	a5, 132(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a6, 112(sp)                     # 4-byte Folded Reload
	add	a6, a6, t0
	lw	a7, 108(sp)                     # 4-byte Folded Reload
	add	a7, a7, t0
	li	t0, -8
	lui	t1, 256
	li	t2, 56
.LBB0_90:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a0)
	flw	fa5, 0(a5)
	flw	fa4, 8(a5)
	flw	fa3, -536(a6)
	flw	fa2, -528(a6)
	flw	fa1, -520(a6)
	flw	fa0, -512(a6)
	flw	ft1, -24(a6)
	flw	ft3, -16(a6)
	flw	ft5, -8(a6)
	flw	ft7, 0(a6)
	flw	fs9, 8(a3)
	fmul.s	ft0, fa3, fa5
	fmul.s	ft1, ft1, fa4
	fmul.s	ft2, fa5, fa2
	fmul.s	ft3, fa4, ft3
	fmul.s	ft4, fa5, fa1
	fmul.s	ft5, fa4, ft5
	fmul.s	ft6, fa5, fa0
	fmul.s	ft7, fa4, ft7
	flw	fs10, 32(a4)
	flw	fs11, 40(a4)
	or	a1, a2, t1
	addi	t0, t0, 8
	addi	a6, a6, 32
	addi	a2, a2, 128
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	fsw	ft0, -512(a7)
	fsw	ft2, -504(a7)
	fsw	ft4, -496(a7)
	fsw	ft6, -488(a7)
	fsw	ft1, 0(a7)
	fsw	ft3, 8(a7)
	fsw	ft5, 16(a7)
	fsw	ft7, 24(a7)
	addi	a7, a7, 32
	bltu	t0, t2, .LBB0_90
# %bb.91:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	s9, 224(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, s9
	lw	s4, 136(sp)                     # 4-byte Folded Reload
	li	t1, 16
	beqz	s9, .LBB0_96
# %bb.92:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 176(sp)                     # 4-byte Folded Reload
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	lw	a4, 156(sp)                     # 4-byte Folded Reload
	mv	a5, s7
.LBB0_93:                               # %.preheader20
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s1
	add	a3, a3, s3
	add	a2, a2, s3
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s3
	vx_pred	a6, a1
	bnez	a6, .LBB0_93
# %bb.94:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	csrr	a1, tmask
	lw	a2, 148(sp)                     # 4-byte Folded Reload
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	lw	a4, 152(sp)                     # 4-byte Folded Reload
	mv	a5, s7
	lw	t0, 212(sp)                     # 4-byte Folded Reload
.LBB0_95:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -576(a3)
	flw	fa4, 0(a2)
	flw	fa3, 0(a3)
	add	a5, a5, s1
	add	a3, a3, s3
	add	a2, a2, s3
	sltiu	a6, a5, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a4)
	add	a4, a4, s3
	vx_pred	a6, a1
	bnez	a6, .LBB0_95
	j	.LBB0_97
.LBB0_96:                               #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	lw	t0, 212(sp)                     # 4-byte Folded Reload
.LBB0_97:                               # %join_stub173
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	a0
	lw	a6, 140(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	vx_split_n	a0, s9
	beqz	s9, .LBB0_16
# %bb.98:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_18 Depth=1
	csrr	a1, tmask
	lw	a2, 156(sp)                     # 4-byte Folded Reload
	lw	a3, 176(sp)                     # 4-byte Folded Reload
	mv	a4, s7
.LBB0_99:                               # %.preheader
                                        #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_99
# %bb.100:                              #   in Loop: Header=BB0_18 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, ra
	#NO_APP
	csrr	a1, tmask
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	mv	a4, s7
.LBB0_101:                              #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s3
	vx_pred	a5, a1
	bnez	a5, .LBB0_101
	j	.LBB0_17
.LBB0_102:
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_107
# %bb.103:
	#APP
	csrr	a2, 3288
	#NO_APP
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	add	a1, a3, a1
	lw	a3, 20(sp)                      # 4-byte Folded Reload
	add	a1, a3, a1
	slli	a2, a2, 6
	csrr	a3, tmask
	lw	t2, 24(sp)                      # 4-byte Folded Reload
	lw	t3, 12(sp)                      # 4-byte Folded Reload
	j	.LBB0_105
.LBB0_104:                              # %join_stub
                                        #   in Loop: Header=BB0_105 Depth=1
	vx_join	a4
	add	s7, s7, s1
	add	a1, a1, s3
	sltiu	a4, s7, 1024
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_107
.LBB0_105:                              # =>This Inner Loop Header: Depth=1
	srli	a7, s7, 6
	andi	a4, s7, 63
	or	a5, a7, s11
	or	a6, a4, a2
	slti	a4, a5, 17
	slti	t0, a6, 64
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_104
# %bb.106:                              #   in Loop: Header=BB0_105 Depth=1
	flw	fa5, 0(a1)
	slli	a7, a7, 2
	lw	t0, 24(t2)
	add	a7, t3, a7
	flw	fa4, 0(a7)
	#APP
	csrr	a7, 3287
	#NO_APP
	slli	a6, a6, 2
	fdiv.s	fa5, fa5, fa4
	slli	t1, a7, 4
	add	a5, a7, a5
	add	a5, t1, a5
	slli	a5, a5, 8
	add	a6, t0, a6
	add	a5, a6, a5
	fsw	fa5, 0(a5)
	j	.LBB0_104
.LBB0_107:                              # %join_stub163
	vx_join	a0
	lw	ra, 460(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 464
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
