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
	sw	a0, 260(sp)
	#APP
	csrr	s11, 3283
	#NO_APP
	#APP
	csrr	s8, 3289
	#NO_APP
	#APP
	csrr	s0, 3295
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
	addi	a7, s7, 256
	slli	a1, a7, 4
	sw	a2, 220(sp)                     # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	li	a4, 0
	lui	a2, 524288
	addi	a2, a2, 1
	#APP
	.insn r 11, 6, 0, a2, a7, a2
	#NO_APP
	#APP
	csrr	a2, 3286
	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	slli	a2, a2, 4
	slli	a3, a3, 7
	add	a2, a3, a2
	mv	t6, s0
	#APP
	.insn r4 43, 0, 0, t6, a1, a4, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a2, 1
	#APP
	.insn r 11, 4, 0, zero, a7, s6
	#NO_APP
	sltiu	a3, s11, 1024
	slli	a2, a2, 11
	sw	a2, 24(sp)                      # 4-byte Folded Spill
	vx_split_n	a6, a3
	slli	t0, s11, 2
	slli	s2, s8, 2
	sw	a3, 20(sp)                      # 4-byte Folded Spill
	beqz	a3, .LBB0_5
# %bb.3:                                # %.preheader27.preheader
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	add	a2, t0, a2
	add	a2, s0, a2
	csrr	a3, tmask
	mv	a4, s11
.LBB0_4:                                # %.preheader27
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s8
	add	a2, a2, s2
	sltiu	a5, a4, 1024
	vx_pred	a5, a3
	bnez	a5, .LBB0_4
.LBB0_5:                                # %join_stub182
	sw	a7, 184(sp)                     # 4-byte Folded Spill
	vx_join	a6
	li	s9, 3
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	slli	s9, s9, 11
	sltiu	a3, s11, 16
	vx_split_n	a2, a3
	sw	a3, 244(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_8
# %bb.6:                                # %.preheader25.preheader
	add	a4, t0, s9
	csrr	a3, tmask
	add	a4, s0, a4
	lui	a5, 1046528
	mv	a6, s11
.LBB0_7:                                # %.preheader25
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s8
	add	a4, a4, s2
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
.LBB0_8:                                # %join_stub181
	add	a3, s0, s9
	sw	a3, 240(sp)                     # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lui	a2, 2
	addi	a3, a2, -1984
	lw	a4, 244(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a4
	beqz	a4, .LBB0_11
# %bb.9:                                # %.preheader23.preheader
	add	a4, s9, t0
	add	a4, a4, s0
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, s11
.LBB0_10:                               # %.preheader23
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s8
	add	a4, a4, s2
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub180
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	add	a3, s0, a3
	sw	a3, 4(sp)                       # 4-byte Folded Spill
	vx_join	a2
	sw	zero, 36(sp)                    # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lui	a2, 2
	addi	a0, a1, 1
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	slli	a3, s11, 3
	addi	a1, a1, 2
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	srli	a1, s11, 2
	sw	t0, 8(sp)                       # 4-byte Folded Spill
	add	a4, t0, s0
	slli	a5, s11, 5
	slli	a6, s11, 1
	fmv.w.x	fs0, zero
	lui	t0, 253952
	lui	ra, 258048
	lui	a7, 260096
	addi	t1, a2, -1920
	andi	a3, a3, -32
	addi	t2, a2, -896
	addi	t3, a2, -384
	addi	t4, a2, -320
	addi	t5, a2, 320
	slli	t6, a1, 9
	mv	s10, s0
	addi	s0, a2, -1904
	addi	s1, a2, -1888
	addi	s3, a2, -1872
	addi	s4, a2, -1856
	addi	s5, a2, -1840
	fmv.w.x	fs1, t0
	slli	t0, a3, 2
	add	t0, s10, t0
	add	t0, t0, t2
	sw	t0, 156(sp)                     # 4-byte Folded Spill
	addi	t0, a2, -1824
	slli	a3, a3, 1
	add	a3, s10, a3
	add	a3, a3, t5
	sw	a3, 152(sp)                     # 4-byte Folded Spill
	addi	a3, a2, -1808
	addi	a2, a2, 256
	add	a6, a6, s10
	add	a6, a6, a2
	add	t2, a4, a2
	add	a4, s9, a4
	add	a0, s9, a5
	lw	s9, 240(sp)                     # 4-byte Folded Reload
	add	a5, s9, a5
	slli	a1, a1, 10
	lui	a2, 524288
	addi	a2, a2, 1
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	lui	a2, 1046528
	fmv.w.x	fs2, a2
	lui	a2, 522240
	fmv.w.x	fs3, a2
	lui	a2, 782336
	fmv.w.x	fs4, a2
	fmv.w.x	fs5, ra
	fmv.w.x	fs6, a7
	add	t1, s10, t1
	sw	t1, 188(sp)                     # 4-byte Folded Spill
	add	t3, s10, t3
	sw	t3, 248(sp)                     # 4-byte Folded Spill
	add	t4, s10, t4
	sw	t4, 148(sp)                     # 4-byte Folded Spill
	add	t6, s10, t6
	add	s0, s10, s0
	sw	s0, 140(sp)                     # 4-byte Folded Spill
	add	s1, s10, s1
	sw	s1, 136(sp)                     # 4-byte Folded Spill
	add	s3, s10, s3
	sw	s3, 132(sp)                     # 4-byte Folded Spill
	add	s4, s10, s4
	sw	s4, 128(sp)                     # 4-byte Folded Spill
	add	s5, s10, s5
	sw	s5, 124(sp)                     # 4-byte Folded Spill
	add	t0, s10, t0
	sw	t0, 120(sp)                     # 4-byte Folded Spill
	add	a3, s10, a3
	sw	a3, 116(sp)                     # 4-byte Folded Spill
	add	a0, a0, s10
	addi	a2, a5, 1820
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	add	a1, a2, a1
	addi	a0, a0, 1180
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	addi	a0, a6, 64
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	sw	s10, 12(sp)                     # 4-byte Folded Spill
	add	a1, a1, s10
	addi	a0, a1, 536
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	addi	a0, a1, 512
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	andi	a0, s11, -4
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	slli	t1, s8, 5
	slli	a1, s8, 1
	addi	a0, s9, 128
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	#APP
	csrr	a0, 3286
	#NO_APP
	addi	a2, a4, 1664
	sw	a2, 44(sp)                      # 4-byte Folded Spill
	addi	a2, a4, 1728
	sw	a2, 40(sp)                      # 4-byte Folded Spill
	addi	a2, a4, 1792
	sw	a2, 172(sp)                     # 4-byte Folded Spill
	sw	a4, 176(sp)                     # 4-byte Folded Spill
	addi	a2, a4, 64
	sw	a2, 168(sp)                     # 4-byte Folded Spill
	addi	a2, t6, 16
	sw	a2, 96(sp)                      # 4-byte Folded Spill
	addi	a2, t6, 32
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	addi	a2, t6, 48
	sw	a2, 88(sp)                      # 4-byte Folded Spill
	addi	a2, t6, 64
	sw	a2, 84(sp)                      # 4-byte Folded Spill
	addi	a2, t6, 80
	sw	a2, 80(sp)                      # 4-byte Folded Spill
	addi	a2, t6, 96
	sw	a2, 76(sp)                      # 4-byte Folded Spill
	sw	t6, 144(sp)                     # 4-byte Folded Spill
	addi	a2, t6, 112
	sw	a2, 72(sp)                      # 4-byte Folded Spill
	addi	a2, t2, 320
	sw	a2, 164(sp)                     # 4-byte Folded Spill
	sw	t2, 64(sp)                      # 4-byte Folded Spill
	addi	a2, t2, 384
	sw	a2, 160(sp)                     # 4-byte Folded Spill
	sw	a0, 0(sp)                       # 4-byte Folded Spill
	slli	a0, a0, 4
	sw	a0, 256(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 16
	sw	a0, 180(sp)                     # 4-byte Folded Spill
	lw	s0, 36(sp)                      # 4-byte Folded Reload
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	sw	t1, 252(sp)                     # 4-byte Folded Spill
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
.LBB0_13:                               # %join_stub163
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	addi	s0, s0, 8
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_22 Depth 2
                                        #     Child Loop BB0_45 Depth 2
                                        #     Child Loop BB0_63 Depth 2
                                        #     Child Loop BB0_76 Depth 2
                                        #     Child Loop BB0_81 Depth 2
                                        #     Child Loop BB0_84 Depth 2
                                        #     Child Loop BB0_87 Depth 2
                                        #     Child Loop BB0_89 Depth 2
                                        #     Child Loop BB0_93 Depth 2
                                        #     Child Loop BB0_95 Depth 2
	li	a0, 128
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	bge	a2, a0, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 180(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	bge	s0, a0, .LBB0_96
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a7, a0
	#NO_APP
	#APP
	csrr	a0, 3287
	#NO_APP
	slli	a0, a0, 7
	add	a0, a0, s0
	lw	t6, 188(sp)                     # 4-byte Folded Reload
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_19:                               #   in Loop: Header=BB0_14 Depth=1
	fmv.s	ft0, fs0
	fmv.s	ft1, fs0
	fmv.s	ft2, fs0
	fmv.s	ft3, fs0
	fmv.s	ft4, fs0
	fmv.s	ft5, fs0
	fmv.s	ft6, fs0
	fmv.s	ft7, fs0
	#APP
	.insn r 11, 4, 0, zero, a7, s6
	#NO_APP
	sltiu	a6, s0, 128
.Lpcrel_hi0:
	auipc	a2, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a3, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 204(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a0, %pcrel_hi(.LCPI0_3)
	sw	a0, 200(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a0, %pcrel_hi(.LCPI0_4)
	sw	a0, 196(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a0, %pcrel_hi(.LCPI0_5)
	sw	a0, 236(sp)                     # 4-byte Folded Spill
	#APP
	csrr	t2, tid
	#NO_APP
.Lpcrel_hi6:
	auipc	a0, %pcrel_hi(.LCPI0_6)
	sw	a0, 232(sp)                     # 4-byte Folded Spill
	#APP
	csrr	ra, ng
	#NO_APP
.Lpcrel_hi7:
	auipc	a0, %pcrel_hi(.LCPI0_7)
	sw	a0, 228(sp)                     # 4-byte Folded Spill
	srli	t0, t2, 1
	slli	a1, t2, 1
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	sub	a5, a0, ra
	lw	a0, 140(sp)                     # 4-byte Folded Reload
	sub	s3, a0, ra
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	sub	s1, a0, ra
	lw	a0, 132(sp)                     # 4-byte Folded Reload
	sub	a4, a0, ra
	lw	a0, 128(sp)                     # 4-byte Folded Reload
	sub	s4, a0, ra
	andi	a1, a1, 2
	slli	t6, t0, 7
	sw	a1, 212(sp)                     # 4-byte Folded Spill
	slli	t1, a1, 1
	lw	a0, 144(sp)                     # 4-byte Folded Reload
	add	a1, a0, t6
	or	t5, t6, t1
	add	a1, a1, t1
	addi	t3, t5, 8
	addi	t4, t5, 256
	addi	t5, t5, 264
	add	s5, a0, t3
	flw	fs8, 0(a1)
	add	a1, a0, t4
	flw	fs9, 0(s5)
	add	s5, a0, t5
	flw	fs10, 0(a1)
	flw	fs11, 0(s5)
	lui	s10, 2048
	or	a1, a5, s10
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	add	a5, a0, t6
	add	a5, a5, t1
	add	s5, a0, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a5)
	add	a1, a0, t4
	flw	fs9, 0(s5)
	add	a5, a0, t5
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	or	a1, s3, s10
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	add	a5, a0, t6
	add	a5, a5, t1
	add	s3, a0, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a5)
	add	a1, a0, t4
	flw	fs9, 0(s3)
	add	a5, a0, t5
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	or	a1, s1, s10
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	add	a5, a0, t6
	add	a5, a5, t1
	add	s1, a0, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a5)
	add	a1, a0, t4
	flw	fs9, 0(s1)
	add	a5, a0, t5
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	or	a1, a4, s10
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	add	a4, a0, t6
	add	a4, a4, t1
	add	a5, a0, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, a0, t4
	flw	fs9, 0(a5)
	add	a4, a0, t5
	flw	fs10, 0(a1)
	flw	fs11, 0(a4)
	or	a1, s4, s10
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	add	a4, a0, t6
	add	a4, a4, t1
	add	a5, a0, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, a0, t4
	flw	fs9, 0(a5)
	add	a4, a0, t5
	flw	fs10, 0(a1)
	flw	fs11, 0(a4)
	lw	a0, 124(sp)                     # 4-byte Folded Reload
	sub	a1, a0, ra
	or	a1, a1, s10
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	add	a4, a0, t6
	add	a4, a4, t1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, a0, t3
	flw	fs9, 0(a1)
	add	a1, a0, t4
	flw	fs10, 0(a1)
	add	a1, a0, t5
	flw	fs11, 0(a1)
	lw	a0, 120(sp)                     # 4-byte Folded Reload
	sub	a1, a0, ra
	or	a1, a1, s10
	lw	a5, 72(sp)                      # 4-byte Folded Reload
	add	t6, a5, t6
	sw	t1, 208(sp)                     # 4-byte Folded Spill
	add	t6, t6, t1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(t6)
	lw	a0, 116(sp)                     # 4-byte Folded Reload
	sw	ra, 216(sp)                     # 4-byte Folded Spill
	sub	a1, a0, ra
	andi	a4, t2, 1
	or	a1, a1, s10
	add	t3, a5, t3
	add	t4, a5, t4
	add	t5, a5, t5
	flw	fs9, 0(t3)
	flw	fs10, 0(t4)
	flw	fs11, 0(t5)
	sw	t0, 224(sp)                     # 4-byte Folded Spill
	slli	a5, t0, 5
	slli	a4, a4, 2
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	add	a5, a0, a5
	sw	a4, 192(sp)                     # 4-byte Folded Spill
	add	a5, a5, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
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
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	vx_split_n	t4, a0
.Lpcrel_hi8:
	auipc	a1, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	t2, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_10)
	lui	a4, 520192
	fmv.w.x	fa5, a4
	beqz	a0, .LBB0_54
# %bb.20:                               #   in Loop: Header=BB0_14 Depth=1
	addi	t5, s0, 2
	addi	t6, s0, 3
	addi	s4, s0, 4
	addi	s10, s0, 5
	addi	ra, s0, 6
	addi	s3, s0, 7
	csrr	a4, tmask
	mv	s9, s11
	lw	s11, 56(sp)                     # 4-byte Folded Reload
	lw	s5, 44(sp)                      # 4-byte Folded Reload
	mv	a7, s9
	lw	t0, 204(sp)                     # 4-byte Folded Reload
	lw	t1, 200(sp)                     # 4-byte Folded Reload
	j	.LBB0_22
.LBB0_21:                               # %join_stub171
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa4, fa4, fa3
	vx_join	a5
	fmax.s	fa4, fa4, fa2
	add	s9, s9, s8
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	add	s11, s11, a0
	fsw	fa4, 0(s5)
	add	s5, s5, s2
	sltiu	a0, s9, 16
	xori	a0, a0, 1
	vx_pred_n	a0, a4
	bnez	a0, .LBB0_38
.LBB0_22:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s1, 256(sp)                     # 4-byte Folded Reload
	add	s1, s1, s9
	slt	a5, s1, s0
	xori	a5, a5, 1
	and	a0, a6, a5
	vx_split_n	a5, a0
	fmv.s	fa4, fs2
	beqz	a0, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa4, -28(s11)
	fmul.s	fa4, fa4, fs1
.LBB0_24:                               # %join_stub178
                                        #   in Loop: Header=BB0_22 Depth=2
	vx_join	a5
	slt	a0, s0, s1
	and	a0, a6, a0
	vx_split_n	a5, a0
	fmv.s	fa2, fs2
	beqz	a0, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -24(s11)
	fmul.s	fa2, fa3, fs1
.LBB0_26:                               # %join_stub177
                                        #   in Loop: Header=BB0_22 Depth=2
	vx_join	a5
	slt	a0, s1, t5
	xori	a0, a0, 1
	and	a0, a6, a0
	vx_split_n	a5, a0
	fmv.s	fa3, fs2
	beqz	a0, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -20(s11)
	fmul.s	fa3, fa3, fs1
.LBB0_28:                               # %join_stub176
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa4, fa2
	vx_join	a5
	slt	a0, s1, t6
	xori	a0, a0, 1
	and	a0, a6, a0
	vx_split_n	a5, a0
	fmv.s	fa4, fs2
	beqz	a0, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa4, -16(s11)
	fmul.s	fa4, fa4, fs1
.LBB0_30:                               # %join_stub175
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a5
	slt	a0, s1, s4
	xori	a0, a0, 1
	and	a0, a6, a0
	vx_split_n	a5, a0
	fmv.s	fa3, fs2
	beqz	a0, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -12(s11)
	fmul.s	fa3, fa3, fs1
.LBB0_32:                               # %join_stub174
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa2, fa4
	vx_join	a5
	slt	a0, s1, s10
	xori	a0, a0, 1
	and	a0, a6, a0
	vx_split_n	a5, a0
	fmv.s	fa4, fs2
	beqz	a0, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa4, -8(s11)
	fmul.s	fa4, fa4, fs1
.LBB0_34:                               # %join_stub173
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a5
	slt	a0, s1, ra
	xori	a0, a0, 1
	and	a0, a6, a0
	vx_split_n	a5, a0
	fmv.s	fa3, fs2
	beqz	a0, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -4(s11)
	fmul.s	fa3, fa3, fs1
.LBB0_36:                               # %join_stub172
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa4, fa2, fa4
	vx_join	a5
	slt	a0, s1, s3
	xori	a0, a0, 1
	and	a0, a6, a0
	vx_split_n	a5, a0
	fmv.s	fa2, fs2
	beqz	a0, .LBB0_21
# %bb.37:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa2, 0(s11)
	fmul.s	fa2, fa2, fs1
	j	.LBB0_21
.LBB0_38:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	csrr	a4, tmask
	lw	t5, 40(sp)                      # 4-byte Folded Reload
	mv	s11, a7
	mv	t6, a7
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	lw	s9, 240(sp)                     # 4-byte Folded Reload
	lui	s5, 1046528
	lw	s10, 196(sp)                    # 4-byte Folded Reload
	j	.LBB0_45
.LBB0_39:                               #   in Loop: Header=BB0_45 Depth=2
	fadd.s	fa3, fa3, fa2
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(t1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(s10)
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(a0)
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(a0)
	fcvt.w.s	s9, fa3, rtz
	fcvt.s.w	fa3, s9
	fmadd.s	fa4, fa3, fa2, fa4
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(a0)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi8)(a1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t2)
	fmadd.s	fa0, fa4, ft0, fa0
	fmadd.s	fa2, fa4, fa0, fa2
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	s5
	slti	a0, s9, 128
	xori	a0, a0, 1
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fs5
	fmadd.s	fa3, fa4, fa3, fs6
	fmadd.s	fa4, fa4, fa3, fs6
	vx_split_n	s5, a0
	beqz	a0, .LBB0_50
# %bb.40:                               #   in Loop: Header=BB0_45 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_41:                               # %join_stub156
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	s5
	lw	s9, 240(sp)                     # 4-byte Folded Reload
	lui	s5, 1046528
.LBB0_42:                               # %join_stub157
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	s4
.LBB0_43:                               # %join_stub158
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	s3
	fmv.s	fa4, fa3
.LBB0_44:                               # %join_stub170
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	s1
	fsw	fa4, 0(t5)
	add	t6, t6, s8
	add	t5, t5, s2
	sltiu	a0, t6, 16
	xori	a0, a0, 1
	vx_pred_n	a0, a4
	bnez	a0, .LBB0_55
.LBB0_45:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa4, -1728(t5)
	flw	fa3, -64(t5)
	fmax.s	fa3, fa4, fa3
	fsub.s	fa4, fa4, fa3
	feq.s	a0, fa4, fa4
	xori	a0, a0, 1
	vx_split	s1, a0
	bnez	a0, .LBB0_44
# %bb.46:                               #   in Loop: Header=BB0_45 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	a0, fa3, fa4
	vx_split	s3, a0
	fmv.s	fa3, fs3
	bnez	a0, .LBB0_43
# %bb.47:                               #   in Loop: Header=BB0_45 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	a0, fa4, fa3
	vx_split	s4, a0
	fmv.s	fa3, fs0
	bnez	a0, .LBB0_42
# %bb.48:                               #   in Loop: Header=BB0_45 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(t0)
	fmul.s	fa3, fa4, fa3
	fle.s	a0, fs0, fa3
	xor	a0, a0, zero
	snez	a0, a0
	vx_split	s5, a0
	fmv.s	fa2, fs5
	bnez	a0, .LBB0_39
# %bb.49:                               #   in Loop: Header=BB0_45 Depth=2
	fmv.s	fa2, fs4
	j	.LBB0_39
.LBB0_50:                               #   in Loop: Header=BB0_45 Depth=2
	slti	a0, s9, -126
	slli	a5, s9, 23
	vx_split_n	s9, a0
	beqz	a0, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_45 Depth=2
	lui	a0, 309248
	add	a5, a5, a0
	fmv.w.x	fa3, a5
	fmul.s	fa4, fa4, fa3
	lui	a0, 210944
	fmv.w.x	fa3, a0
	fmul.s	fa3, fa4, fa3
	j	.LBB0_53
.LBB0_52:                               #   in Loop: Header=BB0_45 Depth=2
	lui	a0, 260096
	add	a5, a5, a0
	fmv.w.x	fa3, a5
	fmul.s	fa3, fa4, fa3
.LBB0_53:                               # %join_stub155
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	s9
	j	.LBB0_41
.LBB0_54:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lui	s5, 1046528
	lw	t0, 204(sp)                     # 4-byte Folded Reload
	lw	t1, 200(sp)                     # 4-byte Folded Reload
	lw	s10, 196(sp)                    # 4-byte Folded Reload
.LBB0_55:                               # %join_stub179
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 3
	sw	a0, 204(sp)                     # 4-byte Folded Spill
	vx_join	t4
	lw	s1, 248(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	sltiu	t4, s11, 128
	vx_split_n	t5, t4
	beqz	t4, .LBB0_74
# %bb.56:                               # %.preheader141
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	t6, tmask
	lw	ra, 172(sp)                     # 4-byte Folded Reload
	mv	s4, s11
	j	.LBB0_63
.LBB0_57:                               #   in Loop: Header=BB0_63 Depth=2
	fadd.s	fa2, fa2, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(t1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s10)
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(a0)
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a0)
	fcvt.w.s	s9, fa2, rtz
	fcvt.s.w	fa2, s9
	fmadd.s	fa4, fa2, fa1, fa4
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(a0)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(a1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi9)(t2)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	s5
	slti	a0, s9, 128
	xori	a0, a0, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fs6
	fmadd.s	fa4, fa4, fa3, fs6
	vx_split_n	s5, a0
	beqz	a0, .LBB0_70
# %bb.58:                               #   in Loop: Header=BB0_63 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
	lw	s9, 240(sp)                     # 4-byte Folded Reload
.LBB0_59:                               # %join_stub160
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	s5
	lui	s5, 1046528
.LBB0_60:                               # %join_stub161
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	s3
.LBB0_61:                               # %join_stub162
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	s1
	fmv.s	fa4, fa3
	lw	s1, 248(sp)                     # 4-byte Folded Reload
.LBB0_62:                               # %join_stub167
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	a4
	fsw	fa4, 0(ra)
	add	s4, s4, s8
	add	ra, ra, s2
	sltiu	a0, s4, 128
	xori	a0, a0, 1
	vx_pred_n	a0, t6
	bnez	a0, .LBB0_74
.LBB0_63:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a0, s4, 7
	srli	a4, s4, 3
	or	a0, a0, s0
	lw	a5, 256(sp)                     # 4-byte Folded Reload
	or	a5, a4, a5
	slt	a0, a5, a0
	xori	a0, a0, 1
	and	a0, a6, a0
	vx_split_n	a5, a0
	fmv.w.x	fa4, s5
	beqz	a0, .LBB0_65
# %bb.64:                               #   in Loop: Header=BB0_63 Depth=2
	flw	fa4, -640(ra)
	fmul.s	fa4, fa4, fs1
.LBB0_65:                               # %join_stub168
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	a5
	slli	a4, a4, 2
	add	a0, s9, a4
	add	a4, s1, a4
	flw	fa3, 0(a0)
	flw	fa2, 0(a4)
	fmax.s	fa3, fa3, fa2
	fsub.s	fa4, fa4, fa3
	feq.s	a0, fa4, fa4
	xori	a0, a0, 1
	vx_split	a4, a0
	bnez	a0, .LBB0_62
# %bb.66:                               #   in Loop: Header=BB0_63 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	a0, fa3, fa4
	vx_split	s1, a0
	lui	a5, 522240
	fmv.w.x	fa3, a5
	bnez	a0, .LBB0_61
# %bb.67:                               #   in Loop: Header=BB0_63 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	a0, fa4, fa3
	vx_split	s3, a0
	fmv.w.x	fa3, zero
	bnez	a0, .LBB0_60
# %bb.68:                               #   in Loop: Header=BB0_63 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(t0)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	a0, fa1, fa2
	lui	a5, 258048
	fmv.w.x	fa3, a5
	xor	a0, a0, zero
	snez	a0, a0
	vx_split	s5, a0
	fmv.s	fa1, fa3
	bnez	a0, .LBB0_57
# %bb.69:                               #   in Loop: Header=BB0_63 Depth=2
	lui	a0, 782336
	fmv.w.x	fa1, a0
	j	.LBB0_57
.LBB0_70:                               #   in Loop: Header=BB0_63 Depth=2
	slti	a0, s9, -126
	slli	a5, s9, 23
	vx_split_n	s9, a0
	beqz	a0, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_63 Depth=2
	lui	a0, 309248
	add	a5, a5, a0
	fmv.w.x	fa3, a5
	fmul.s	fa4, fa4, fa3
	lui	a0, 210944
	fmv.w.x	fa3, a0
	fmul.s	fa3, fa4, fa3
	j	.LBB0_73
.LBB0_72:                               #   in Loop: Header=BB0_63 Depth=2
	lui	a0, 260096
	add	a5, a5, a0
	fmv.w.x	fa3, a5
	fmul.s	fa3, fa4, fa3
.LBB0_73:                               # %join_stub159
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	s9
	lw	s9, 240(sp)                     # 4-byte Folded Reload
	j	.LBB0_59
.LBB0_74:                               # %join_stub169
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 244(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	t1, 252(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_77
# %bb.75:                               # %.preheader19.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	lw	a3, 64(sp)                      # 4-byte Folded Reload
	mv	a4, s11
.LBB0_76:                               # %.preheader19
                                        #   Parent Loop BB0_14 Depth=1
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
	add	a4, a4, s8
	add	a2, a2, t1
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_76
.LBB0_77:                               # %join_stub166
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_79
# %bb.78:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a7, a0
	#NO_APP
	#APP
	csrr	a0, 3288
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 6
	slli	a1, a1, 7
	add	a1, a1, s0
	lw	t6, 188(sp)                     # 4-byte Folded Reload
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_79:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, s6
	#NO_APP
	vx_split_n	s1, t4
	beqz	t4, .LBB0_83
# %bb.80:                               # %.preheader17.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	s3, tmask
	lw	s4, 172(sp)                     # 4-byte Folded Reload
	lw	s5, 52(sp)                      # 4-byte Folded Reload
	mv	s10, s11
	mv	s9, s11
	lw	s11, 48(sp)                     # 4-byte Folded Reload
.LBB0_81:                               # %.preheader17
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s4)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s9, s9, s8
	add	s4, s4, s2
	sh	a0, 0(s5)
	add	s5, s5, s11
	sltiu	a0, s9, 128
	vx_pred	a0, s3
	bnez	a0, .LBB0_81
# %bb.82:                               # %.loopexit18.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s9, 240(sp)                     # 4-byte Folded Reload
	mv	s11, s10
.LBB0_83:                               # %join_stub165
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	lw	a5, 224(sp)                     # 4-byte Folded Reload
	add	a1, a5, a1
	lw	a6, 152(sp)                     # 4-byte Folded Reload
	lw	a2, 208(sp)                     # 4-byte Folded Reload
	add	a2, a6, a2
	lw	a4, 212(sp)                     # 4-byte Folded Reload
	lw	s10, 204(sp)                    # 4-byte Folded Reload
	or	a3, a4, s10
	add	a4, s10, a4
	slli	s10, s10, 1
	slli	a5, a5, 8
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	lw	a7, 216(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a7
	add	a2, a2, s10
	slli	a3, a3, 1
	slli	a4, a4, 1
	slli	a1, a1, 2
	lw	a7, 192(sp)                     # 4-byte Folded Reload
	or	a7, a5, a7
	add	a3, a6, a3
	add	a4, a4, a6
	lw	a5, 148(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a6, 112(sp)                     # 4-byte Folded Reload
	add	a6, a6, a7
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	add	a7, a1, a7
	li	t0, -8
	lui	t2, 256
	li	t3, 56
.LBB0_84:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(a5)
	flw	fa4, -536(a6)
	flw	fa3, -528(a6)
	flw	fa2, -520(a6)
	flw	fa1, -512(a6)
	flw	fa0, -24(a6)
	flw	ft3, -16(a6)
	flw	ft5, -8(a6)
	flw	ft7, 0(a6)
	flw	fa6, 8(a5)
	flw	fs9, 8(a3)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	flw	fs10, 32(a4)
	flw	fs11, 40(a4)
	fmul.s	ft1, fa0, fa6
	fmul.s	ft3, fa6, ft3
	fmul.s	ft5, fa6, ft5
	fmul.s	ft7, fa6, ft7
	or	a1, a0, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	fsw	ft0, -512(a7)
	fsw	ft2, -504(a7)
	fsw	ft4, -496(a7)
	fsw	ft6, -488(a7)
	fsw	ft1, 0(a7)
	fsw	ft3, 8(a7)
	fsw	ft5, 16(a7)
	fsw	ft7, 24(a7)
	addi	t0, t0, 8
	addi	a6, a6, 32
	addi	a0, a0, 128
	addi	a7, a7, 32
	bltu	t0, t3, .LBB0_84
# %bb.85:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 244(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_90
# %bb.86:                               # %.preheader16.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 176(sp)                     # 4-byte Folded Reload
	lw	a3, 164(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_87:                               # %.preheader16
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, -960(a3)
	add	a4, a4, s8
	add	a2, a2, s2
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_87
# %bb.88:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	csrr	a1, tmask
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	mv	a4, s11
	lw	a7, 184(sp)                     # 4-byte Folded Reload
.LBB0_89:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -960(a3)
	flw	fa4, 0(a2)
	flw	fa3, -384(a3)
	add	a4, a4, s8
	add	a2, a2, s2
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_89
	j	.LBB0_91
.LBB0_90:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a7, 184(sp)                     # 4-byte Folded Reload
.LBB0_91:                               # %join_stub164
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 244(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_12
# %bb.92:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 164(sp)                     # 4-byte Folded Reload
	lw	a3, 176(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_93:                               # %.preheader
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s8
	add	a2, a2, s2
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_93
# %bb.94:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	csrr	a1, tmask
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_95:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s8
	add	a2, a2, s2
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_95
	j	.LBB0_13
.LBB0_96:
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_101
# %bb.97:
	#APP
	csrr	a3, 3288
	#NO_APP
	lw	a1, 0(sp)                       # 4-byte Folded Reload
	slli	a1, a1, 10
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	lw	a4, 8(sp)                       # 4-byte Folded Reload
	add	a2, a4, a2
	lw	a4, 12(sp)                      # 4-byte Folded Reload
	add	a2, a4, a2
	slli	a3, a3, 6
	csrr	a4, tmask
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	lw	t3, 4(sp)                       # 4-byte Folded Reload
	j	.LBB0_99
.LBB0_98:                               # %join_stub
                                        #   in Loop: Header=BB0_99 Depth=1
	vx_join	a6
	add	s11, s11, s8
	add	a2, a2, s2
	sltiu	a5, s11, 1024
	xori	a5, a5, 1
	vx_pred_n	a5, a4
	bnez	a5, .LBB0_101
.LBB0_99:                               # =>This Inner Loop Header: Depth=1
	srli	a7, s11, 6
	andi	a5, s11, 63
	lw	a6, 256(sp)                     # 4-byte Folded Reload
	or	a6, a7, a6
	or	a5, a5, a3
	slti	a6, a6, 128
	slti	t0, a5, 64
	and	t0, a6, t0
	vx_split_n	a6, t0
	beqz	t0, .LBB0_98
# %bb.100:                              #   in Loop: Header=BB0_99 Depth=1
	flw	fa5, 0(a2)
	slli	a7, a7, 2
	lw	t0, 24(t2)
	andi	t1, s11, 960
	add	a7, t3, a7
	or	t1, t1, a1
	flw	fa4, 0(a7)
	#APP
	csrr	a7, 3287
	#NO_APP
	slli	t1, t1, 2
	add	t0, t0, t1
	fdiv.s	fa5, fa5, fa4
	slli	a7, a7, 15
	add	a7, t0, a7
	slli	a5, a5, 2
	add	a5, a7, a5
	fsw	fa5, 0(a5)
	j	.LBB0_98
.LBB0_101:                              # %join_stub154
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
