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
	addi	sp, sp, -480
	sw	ra, 476(sp)                     # 4-byte Folded Spill
	sw	a0, 276(sp)
	#APP
	csrr	a7, 3283
	#NO_APP
	#APP
	csrr	s9, 3289
	#NO_APP
	#APP
	csrr	s11, 3295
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
	sw	a2, 240(sp)                     # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	li	a5, 0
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
	slli	a4, a3, 4
	add	a3, a4, a3
	add	a2, a3, a2
	mv	t6, s11
	#APP
	.insn r4 43, 0, 0, t6, a1, a5, a2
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
	sw	a2, 28(sp)                      # 4-byte Folded Spill
	vx_split_n	a6, a3
	slli	t1, a7, 2
	slli	s4, s9, 2
	sw	a3, 24(sp)                      # 4-byte Folded Spill
	beqz	a3, .LBB0_5
# %bb.3:                                # %.preheader29.preheader
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	add	a2, t1, a2
	add	a2, s11, a2
	csrr	a3, tmask
	mv	a4, a7
.LBB0_4:                                # %.preheader29
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s9
	add	a2, a2, s4
	sltiu	a5, a4, 1024
	vx_pred	a5, a3
	bnez	a5, .LBB0_4
.LBB0_5:                                # %join_stub199
	sw	a7, 196(sp)                     # 4-byte Folded Spill
	vx_join	a6
	li	s8, 3
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	slli	s8, s8, 11
	lw	a2, 196(sp)                     # 4-byte Folded Reload
	sltiu	a3, a2, 16
	vx_split_n	a2, a3
	sw	a3, 264(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_8
# %bb.6:                                # %.preheader27.preheader
	add	a4, t1, s8
	csrr	a3, tmask
	add	a4, s11, a4
	lui	a5, 1046528
	lw	a6, 196(sp)                     # 4-byte Folded Reload
.LBB0_7:                                # %.preheader27
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s9
	add	a4, a4, s4
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
.LBB0_8:                                # %join_stub198
	add	a3, s11, s8
	sw	a3, 244(sp)                     # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lui	a2, 2
	addi	a3, a2, -1984
	lw	a4, 264(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a4
	beqz	a4, .LBB0_11
# %bb.9:                                # %.preheader25.preheader
	add	a4, s8, t1
	add	a4, a4, s11
	addi	a4, a4, 64
	csrr	a5, tmask
	lw	a6, 196(sp)                     # 4-byte Folded Reload
.LBB0_10:                               # %.preheader25
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s9
	add	a4, a4, s4
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub197
	sw	t0, 204(sp)                     # 4-byte Folded Spill
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	add	a3, s11, a3
	sw	a3, 8(sp)                       # 4-byte Folded Spill
	vx_join	a2
	sw	zero, 40(sp)                    # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lui	a2, 2
	addi	a0, a1, 1
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	lw	s10, 196(sp)                    # 4-byte Folded Reload
	slli	a3, s10, 3
	addi	a1, a1, 2
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	srli	a1, s10, 2
	sw	t1, 12(sp)                      # 4-byte Folded Spill
	add	a4, t1, s11
	slli	a5, s10, 5
	slli	a6, s10, 1
	fmv.w.x	fs2, zero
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
	addi	s0, a2, -1904
	addi	s1, a2, -1888
	addi	s2, a2, -1872
	addi	s3, a2, -1856
	addi	s5, a2, -1840
	fmv.w.x	fs3, t0
	slli	t0, a3, 2
	add	t0, s11, t0
	add	t0, t0, t2
	sw	t0, 172(sp)                     # 4-byte Folded Spill
	addi	t0, a2, -1824
	slli	a3, a3, 1
	add	a3, s11, a3
	add	a3, a3, t5
	sw	a3, 168(sp)                     # 4-byte Folded Spill
	addi	a3, a2, -1808
	addi	a2, a2, 256
	add	a6, a6, s11
	add	a6, a6, a2
	add	t2, a4, a2
	add	t5, s8, a4
	add	a0, s8, a5
	mv	s8, s10
	lw	a4, 244(sp)                     # 4-byte Folded Reload
	add	a5, a4, a5
	slli	a1, a1, 10
	lui	a2, 524288
	addi	a2, a2, 1
	sw	a2, 76(sp)                      # 4-byte Folded Spill
	lui	a2, 1046528
	fmv.w.x	fs4, a2
	lui	a2, 522240
	fmv.w.x	fs5, a2
	lui	a2, 782336
	fmv.w.x	fa5, a2
	fsw	fa5, 44(sp)                     # 4-byte Folded Spill
	fmv.w.x	fa6, ra
	fmv.w.x	ft8, a7
	add	t1, s11, t1
	sw	t1, 208(sp)                     # 4-byte Folded Spill
	add	t3, s11, t3
	sw	t3, 268(sp)                     # 4-byte Folded Spill
	add	t4, s11, t4
	sw	t4, 156(sp)                     # 4-byte Folded Spill
	add	t6, s11, t6
	add	s0, s11, s0
	sw	s0, 148(sp)                     # 4-byte Folded Spill
	add	s1, s11, s1
	sw	s1, 144(sp)                     # 4-byte Folded Spill
	add	s2, s11, s2
	sw	s2, 140(sp)                     # 4-byte Folded Spill
	add	s3, s11, s3
	sw	s3, 136(sp)                     # 4-byte Folded Spill
	lui	s3, 522240
	add	s5, s11, s5
	sw	s5, 132(sp)                     # 4-byte Folded Spill
	add	t0, s11, t0
	sw	t0, 128(sp)                     # 4-byte Folded Spill
	add	a3, s11, a3
	sw	a3, 124(sp)                     # 4-byte Folded Spill
	add	a0, a0, s11
	addi	a2, a5, 1820
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	add	a1, a2, a1
	addi	a0, a0, 1180
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	addi	a0, a6, 64
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	mv	a6, a4
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	s11, 16(sp)                     # 4-byte Folded Spill
	add	a1, a1, s11
	addi	a2, a1, 568
	sw	a2, 120(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 512
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 4
	andi	a1, s10, -4
	sw	a1, 112(sp)                     # 4-byte Folded Spill
	slli	a1, s9, 5
	sw	a1, 272(sp)                     # 4-byte Folded Spill
	slli	a1, s9, 1
	addi	a2, a4, 128
	sw	a2, 108(sp)                     # 4-byte Folded Spill
	addi	a2, t5, 1664
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	addi	a2, t5, 1728
	sw	a2, 48(sp)                      # 4-byte Folded Spill
	addi	a2, t5, 1792
	sw	a2, 188(sp)                     # 4-byte Folded Spill
	sw	t5, 192(sp)                     # 4-byte Folded Spill
	addi	a2, t5, 64
	sw	a2, 184(sp)                     # 4-byte Folded Spill
	addi	a2, t6, 16
	sw	a2, 104(sp)                     # 4-byte Folded Spill
	addi	a2, t6, 32
	sw	a2, 100(sp)                     # 4-byte Folded Spill
	addi	a2, t6, 48
	sw	a2, 96(sp)                      # 4-byte Folded Spill
	addi	a2, t6, 64
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	addi	a2, t6, 80
	sw	a2, 88(sp)                      # 4-byte Folded Spill
	addi	a2, t6, 96
	sw	a2, 84(sp)                      # 4-byte Folded Spill
	sw	t6, 152(sp)                     # 4-byte Folded Spill
	addi	a2, t6, 112
	sw	a2, 80(sp)                      # 4-byte Folded Spill
	addi	a2, t2, 320
	sw	a2, 180(sp)                     # 4-byte Folded Spill
	sw	t2, 72(sp)                      # 4-byte Folded Spill
	addi	a2, t2, 384
	sw	a2, 176(sp)                     # 4-byte Folded Spill
	mv	s11, a0
	addi	a0, a0, 16
	sw	a0, 200(sp)                     # 4-byte Folded Spill
	lw	s1, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 204(sp)                     # 4-byte Folded Reload
	fsw	fa6, 164(sp)                    # 4-byte Folded Spill
	fsw	ft8, 160(sp)                    # 4-byte Folded Spill
	sw	a1, 56(sp)                      # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
.LBB0_13:                               # %join_stub180
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	addi	s1, s1, 8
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
	li	a0, 17
	lw	a2, 200(sp)                     # 4-byte Folded Reload
	bge	a2, a0, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 200(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	bge	s1, a0, .LBB0_96
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, s5, a0
	#NO_APP
	#APP
	csrr	a0, 3287
	#NO_APP
	slli	a1, a0, 4
	add	a0, a0, s1
	add	a0, a1, a0
	lw	t6, 208(sp)                     # 4-byte Folded Reload
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_19:                               #   in Loop: Header=BB0_14 Depth=1
	fmv.s	ft0, fs2
	fmv.s	ft1, fs2
	fmv.s	ft2, fs2
	fmv.s	ft3, fs2
	fmv.s	ft4, fs2
	fmv.s	ft5, fs2
	fmv.s	ft6, fs2
	fmv.s	ft7, fs2
	#APP
	.insn r 11, 4, 0, zero, s5, s6
	#NO_APP
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a2, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a1, %pcrel_hi(.LCPI0_2)
	sw	a1, 224(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a1, %pcrel_hi(.LCPI0_3)
	sw	a1, 220(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a1, %pcrel_hi(.LCPI0_4)
	sw	a1, 216(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a1, %pcrel_hi(.LCPI0_5)
	sw	a1, 260(sp)                     # 4-byte Folded Spill
	#APP
	csrr	t1, tid
	#NO_APP
.Lpcrel_hi6:
	auipc	a1, %pcrel_hi(.LCPI0_6)
	sw	a1, 256(sp)                     # 4-byte Folded Spill
	#APP
	csrr	s5, ng
	#NO_APP
.Lpcrel_hi7:
	auipc	a1, %pcrel_hi(.LCPI0_7)
	sw	a1, 252(sp)                     # 4-byte Folded Spill
	srli	t0, t1, 1
	slli	a1, t1, 1
	lw	a3, 208(sp)                     # 4-byte Folded Reload
	sub	a5, a3, s5
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	sub	s0, a3, s5
	lw	a3, 144(sp)                     # 4-byte Folded Reload
	sub	a4, a3, s5
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	sub	a3, a3, s5
	lw	t2, 136(sp)                     # 4-byte Folded Reload
	sub	t6, t2, s5
	andi	a1, a1, 2
	slli	t5, t0, 7
	sw	a1, 232(sp)                     # 4-byte Folded Spill
	slli	a7, a1, 1
	lw	s10, 152(sp)                    # 4-byte Folded Reload
	add	a1, s10, t5
	or	t4, t5, a7
	add	a1, a1, a7
	addi	t2, t4, 8
	addi	t3, t4, 256
	addi	t4, t4, 264
	add	s2, s10, t2
	flw	fs8, 0(a1)
	add	a1, s10, t3
	flw	fs9, 0(s2)
	add	s2, s10, t4
	flw	fs10, 0(a1)
	flw	fs11, 0(s2)
	lui	s10, 2048
	or	a1, a5, s10
	lw	ra, 104(sp)                     # 4-byte Folded Reload
	add	a5, ra, t5
	add	a5, a5, a7
	add	s2, ra, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a5)
	add	a1, ra, t3
	flw	fs9, 0(s2)
	add	a5, ra, t4
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	or	a1, s0, s10
	lw	s2, 100(sp)                     # 4-byte Folded Reload
	add	a5, s2, t5
	add	a5, a5, a7
	add	s0, s2, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a5)
	add	a1, s2, t3
	flw	fs9, 0(s0)
	add	a5, s2, t4
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	or	a1, a4, s10
	lw	s0, 96(sp)                      # 4-byte Folded Reload
	add	a4, s0, t5
	add	a4, a4, a7
	add	a5, s0, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, s0, t3
	flw	fs9, 0(a5)
	add	a4, s0, t4
	flw	fs10, 0(a1)
	flw	fs11, 0(a4)
	or	a1, a3, s10
	lw	a5, 92(sp)                      # 4-byte Folded Reload
	add	a3, a5, t5
	add	a3, a3, a7
	add	a4, a5, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, a5, t3
	flw	fs9, 0(a4)
	add	a3, a5, t4
	flw	fs10, 0(a1)
	flw	fs11, 0(a3)
	or	a1, t6, s10
	lw	a5, 88(sp)                      # 4-byte Folded Reload
	add	a3, a5, t5
	add	a3, a3, a7
	add	a4, a5, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, a5, t3
	flw	fs9, 0(a4)
	add	a3, a5, t4
	flw	fs10, 0(a1)
	flw	fs11, 0(a3)
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s5
	or	a1, a1, s10
	lw	a4, 84(sp)                      # 4-byte Folded Reload
	add	a3, a4, t5
	add	a3, a3, a7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, a4, t2
	flw	fs9, 0(a1)
	add	a1, a4, t3
	flw	fs10, 0(a1)
	add	a1, a4, t4
	flw	fs11, 0(a1)
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s5
	or	a1, a1, s10
	lw	a4, 80(sp)                      # 4-byte Folded Reload
	add	t5, a4, t5
	sw	a7, 228(sp)                     # 4-byte Folded Spill
	add	t5, t5, a7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(t5)
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	sw	s5, 236(sp)                     # 4-byte Folded Spill
	sub	a1, a1, s5
	andi	a3, t1, 1
	or	a1, a1, s10
	add	t2, a4, t2
	add	t3, a4, t3
	add	t4, a4, t4
	flw	fs9, 0(t2)
	flw	fs10, 0(t3)
	flw	fs11, 0(t4)
	sw	t0, 248(sp)                     # 4-byte Folded Spill
	slli	a4, t0, 5
	slli	a5, a3, 2
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	add	a4, a3, a4
	sw	a5, 212(sp)                     # 4-byte Folded Spill
	add	a4, a4, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	fsw	ft0, 0(a4)
	fsw	ft2, 8(a4)
	fsw	ft4, 16(a4)
	fsw	ft6, 24(a4)
	fsw	ft1, 64(a4)
	fsw	ft3, 72(a4)
	fsw	ft5, 80(a4)
	fsw	ft7, 88(a4)
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a3, 264(sp)                     # 4-byte Folded Reload
	vx_split_n	t3, a3
.Lpcrel_hi8:
	auipc	a1, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	t1, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t2, %pcrel_hi(.LCPI0_10)
	lui	a4, 520192
	fmv.w.x	fa5, a4
	beqz	a3, .LBB0_54
# %bb.20:                               #   in Loop: Header=BB0_14 Depth=1
	addi	a4, s1, 1
	addi	t4, s1, 2
	addi	t5, s1, 3
	addi	t6, s1, 4
	addi	s10, s1, 5
	addi	ra, s1, 6
	addi	s3, s1, 7
	csrr	a3, tmask
	sltiu	a4, a4, 17
	mv	s2, s8
	lw	s8, 64(sp)                      # 4-byte Folded Reload
	lw	s5, 52(sp)                      # 4-byte Folded Reload
	lw	a7, 224(sp)                     # 4-byte Folded Reload
	lw	t0, 220(sp)                     # 4-byte Folded Reload
	j	.LBB0_22
.LBB0_21:                               # %join_stub188
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa4, fa4, fa3
	vx_join	a5
	fmax.s	fa4, fa4, fa2
	add	s2, s2, s9
	lw	a5, 272(sp)                     # 4-byte Folded Reload
	add	s8, s8, a5
	fsw	fa4, 0(s5)
	add	s5, s5, s4
	sltiu	a5, s2, 16
	xori	a5, a5, 1
	vx_pred_n	a5, a3
	bnez	a5, .LBB0_38
.LBB0_22:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sltiu	a5, s1, 17
	add	s0, s11, s2
	slt	a6, s0, s1
	xori	a6, a6, 1
	and	a6, a5, a6
	vx_split_n	a5, a6
	fmv.s	fa4, fs4
	beqz	a6, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa4, -28(s8)
	fmul.s	fa4, fa4, fs3
.LBB0_24:                               # %join_stub195
                                        #   in Loop: Header=BB0_22 Depth=2
	vx_join	a5
	slt	a5, s1, s0
	and	a6, a4, a5
	vx_split_n	a5, a6
	fmv.s	fa2, fs4
	beqz	a6, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -24(s8)
	fmul.s	fa2, fa3, fs3
.LBB0_26:                               # %join_stub194
                                        #   in Loop: Header=BB0_22 Depth=2
	vx_join	a5
	sltiu	a5, t4, 17
	slt	a6, s0, t4
	xori	a6, a6, 1
	and	a6, a5, a6
	vx_split_n	a5, a6
	fmv.s	fa3, fs4
	beqz	a6, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -20(s8)
	fmul.s	fa3, fa3, fs3
.LBB0_28:                               # %join_stub193
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa4, fa2
	vx_join	a5
	sltiu	a5, t5, 17
	slt	a6, s0, t5
	xori	a6, a6, 1
	and	a6, a5, a6
	vx_split_n	a5, a6
	fmv.s	fa4, fs4
	beqz	a6, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa4, -16(s8)
	fmul.s	fa4, fa4, fs3
.LBB0_30:                               # %join_stub192
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a5
	sltiu	a5, t6, 17
	slt	a6, s0, t6
	xori	a6, a6, 1
	and	a6, a5, a6
	vx_split_n	a5, a6
	fmv.s	fa3, fs4
	beqz	a6, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -12(s8)
	fmul.s	fa3, fa3, fs3
.LBB0_32:                               # %join_stub191
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa2, fa4
	vx_join	a5
	sltiu	a5, s10, 17
	slt	a6, s0, s10
	xori	a6, a6, 1
	and	a6, a5, a6
	vx_split_n	a5, a6
	fmv.s	fa4, fs4
	beqz	a6, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa4, -8(s8)
	fmul.s	fa4, fa4, fs3
.LBB0_34:                               # %join_stub190
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa2, fa3
	vx_join	a5
	sltiu	a5, ra, 17
	slt	a6, s0, ra
	xori	a6, a6, 1
	and	a6, a5, a6
	vx_split_n	a5, a6
	fmv.s	fa3, fs4
	beqz	a6, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -4(s8)
	fmul.s	fa3, fa3, fs3
.LBB0_36:                               # %join_stub189
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa4, fa2, fa4
	vx_join	a5
	sltiu	a5, s3, 17
	slt	a6, s0, s3
	xori	a6, a6, 1
	and	a6, a5, a6
	vx_split_n	a5, a6
	fmv.s	fa2, fs4
	beqz	a6, .LBB0_21
# %bb.37:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa2, 0(s8)
	fmul.s	fa2, fa2, fs3
	j	.LBB0_21
.LBB0_38:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	csrr	a3, tmask
	lw	a4, 48(sp)                      # 4-byte Folded Reload
	lw	s8, 196(sp)                     # 4-byte Folded Reload
	mv	t4, s8
	lw	s5, 204(sp)                     # 4-byte Folded Reload
	lw	a6, 244(sp)                     # 4-byte Folded Reload
	lui	s2, 1046528
	lui	s3, 522240
	lw	s10, 216(sp)                    # 4-byte Folded Reload
	j	.LBB0_45
.LBB0_39:                               #   in Loop: Header=BB0_45 Depth=2
	fadd.s	fa3, fa3, fa2
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(t0)
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(s10)
	lw	a5, 260(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(a5)
	lw	a5, 256(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(a5)
	fcvt.w.s	s3, fa3, rtz
	fcvt.s.w	fa3, s3
	fmadd.s	fa4, fa3, fa2, fa4
	lw	a5, 252(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(a5)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi8)(a1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	fa0, fa4, ft0, fa0
	fmadd.s	fa2, fa4, fa0, fa2
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi10)(t2)
	vx_join	s2
	slti	a5, s3, 128
	xori	a5, a5, 1
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fa6
	fmadd.s	fa3, fa4, fa3, ft8
	fmadd.s	fa4, fa4, fa3, ft8
	vx_split_n	s2, a5
	beqz	a5, .LBB0_50
# %bb.40:                               #   in Loop: Header=BB0_45 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_41:                               # %join_stub173
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	s2
	lui	s2, 1046528
	lui	s3, 522240
.LBB0_42:                               # %join_stub174
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	s0
.LBB0_43:                               # %join_stub175
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	t6
	fmv.s	fa4, fa3
.LBB0_44:                               # %join_stub187
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	t5
	fsw	fa4, 0(a4)
	add	t4, t4, s9
	add	a4, a4, s4
	sltiu	a5, t4, 16
	xori	a5, a5, 1
	vx_pred_n	a5, a3
	bnez	a5, .LBB0_55
.LBB0_45:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa4, -1728(a4)
	flw	fa3, -64(a4)
	fmax.s	fa3, fa4, fa3
	fsub.s	fa4, fa4, fa3
	feq.s	a5, fa4, fa4
	xori	a5, a5, 1
	vx_split	t5, a5
	bnez	a5, .LBB0_44
# %bb.46:                               #   in Loop: Header=BB0_45 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	a5, fa3, fa4
	vx_split	t6, a5
	fmv.s	fa3, fs5
	bnez	a5, .LBB0_43
# %bb.47:                               #   in Loop: Header=BB0_45 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a5, fa4, fa3
	vx_split	s0, a5
	fmv.s	fa3, fs2
	bnez	a5, .LBB0_42
# %bb.48:                               #   in Loop: Header=BB0_45 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a7)
	fmul.s	fa3, fa4, fa3
	fle.s	a5, fs2, fa3
	xor	a5, a5, zero
	snez	a5, a5
	vx_split	s2, a5
	fmv.s	fa2, fa6
	bnez	a5, .LBB0_39
# %bb.49:                               #   in Loop: Header=BB0_45 Depth=2
	flw	fa2, 44(sp)                     # 4-byte Folded Reload
	j	.LBB0_39
.LBB0_50:                               #   in Loop: Header=BB0_45 Depth=2
	slti	a6, s3, -126
	slli	a5, s3, 23
	vx_split_n	s3, a6
	beqz	a6, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_45 Depth=2
	lui	a6, 309248
	add	a5, a5, a6
	fmv.w.x	fa3, a5
	fmul.s	fa4, fa4, fa3
	lui	a5, 210944
	fmv.w.x	fa3, a5
	fmul.s	fa3, fa4, fa3
	lw	a6, 244(sp)                     # 4-byte Folded Reload
	j	.LBB0_53
.LBB0_52:                               #   in Loop: Header=BB0_45 Depth=2
	lui	a6, 260096
	add	a5, a5, a6
	fmv.w.x	fa3, a5
	fmul.s	fa3, fa4, fa3
	lw	a6, 244(sp)                     # 4-byte Folded Reload
.LBB0_53:                               # %join_stub172
                                        #   in Loop: Header=BB0_45 Depth=2
	vx_join	s3
	j	.LBB0_41
.LBB0_54:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lui	s2, 1046528
	lw	s5, 204(sp)                     # 4-byte Folded Reload
	lw	a7, 224(sp)                     # 4-byte Folded Reload
	lw	t0, 220(sp)                     # 4-byte Folded Reload
	lw	s10, 216(sp)                    # 4-byte Folded Reload
.LBB0_55:                               # %join_stub196
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	a3, 248(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 3
	sw	a3, 224(sp)                     # 4-byte Folded Spill
	vx_join	t3
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	sltiu	t3, s8, 128
	vx_split_n	t4, t3
	beqz	t3, .LBB0_74
# %bb.56:                               # %.preheader22.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	t5, tmask
	lw	t6, 188(sp)                     # 4-byte Folded Reload
	mv	ra, s8
	j	.LBB0_63
.LBB0_57:                               #   in Loop: Header=BB0_63 Depth=2
	fadd.s	fa2, fa2, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(t0)
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(s10)
	lw	a5, 260(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(a5)
	lw	a5, 256(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a5)
	fcvt.w.s	s3, fa2, rtz
	fcvt.s.w	fa2, s3
	fmadd.s	fa4, fa2, fa1, fa4
	lw	a5, 252(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi7)(a5)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(a1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(t2)
	vx_join	s2
	slti	a5, s3, 128
	xori	a5, a5, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, ft8
	fmadd.s	fa4, fa4, fa3, ft8
	vx_split_n	s2, a5
	beqz	a5, .LBB0_70
# %bb.58:                               #   in Loop: Header=BB0_63 Depth=2
	fmul.s	fa4, fa4, fa5
	fadd.s	fa3, fa4, fa4
.LBB0_59:                               # %join_stub177
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	s2
	lui	s2, 1046528
	lui	s3, 522240
.LBB0_60:                               # %join_stub178
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	s0
.LBB0_61:                               # %join_stub179
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	a4
	fmv.s	fa4, fa3
.LBB0_62:                               # %join_stub184
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	a3
	fsw	fa4, 0(t6)
	add	ra, ra, s9
	add	t6, t6, s4
	sltiu	a3, ra, 128
	xori	a3, a3, 1
	vx_pred_n	a3, t5
	bnez	a3, .LBB0_74
.LBB0_63:                               # %.preheader22
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a4, ra, 7
	srli	a3, ra, 3
	or	a4, a4, s1
	or	a5, a3, s11
	slt	a5, a5, a4
	sltiu	a4, a4, 17
	not	a5, a5
	and	a5, a5, a4
	vx_split_n	a4, a5
	fmv.w.x	fa4, s2
	beqz	a5, .LBB0_65
# %bb.64:                               #   in Loop: Header=BB0_63 Depth=2
	flw	fa4, -640(t6)
	fmul.s	fa4, fa4, fs3
.LBB0_65:                               # %join_stub185
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	a4
	slli	a3, a3, 2
	add	a4, a6, a3
	lw	a5, 268(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	flw	fa3, 0(a4)
	flw	fa2, 0(a3)
	fmax.s	fa3, fa3, fa2
	fsub.s	fa4, fa4, fa3
	feq.s	a3, fa4, fa4
	xori	a4, a3, 1
	vx_split	a3, a4
	bnez	a4, .LBB0_62
# %bb.66:                               #   in Loop: Header=BB0_63 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	a5, fa3, fa4
	vx_split	a4, a5
	fmv.w.x	fa3, s3
	bnez	a5, .LBB0_61
# %bb.67:                               #   in Loop: Header=BB0_63 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a5, fa4, fa3
	vx_split	s0, a5
	fmv.w.x	fa3, zero
	bnez	a5, .LBB0_60
# %bb.68:                               #   in Loop: Header=BB0_63 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a7)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	a5, fa1, fa2
	lui	s2, 258048
	fmv.w.x	fa3, s2
	xor	a5, a5, zero
	snez	a5, a5
	vx_split	s2, a5
	fmv.s	fa1, fa3
	bnez	a5, .LBB0_57
# %bb.69:                               #   in Loop: Header=BB0_63 Depth=2
	lui	a5, 782336
	fmv.w.x	fa1, a5
	j	.LBB0_57
.LBB0_70:                               #   in Loop: Header=BB0_63 Depth=2
	slti	a6, s3, -126
	slli	a5, s3, 23
	vx_split_n	s3, a6
	beqz	a6, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_63 Depth=2
	lui	a6, 309248
	add	a5, a5, a6
	fmv.w.x	fa3, a5
	fmul.s	fa4, fa4, fa3
	lui	a5, 210944
	fmv.w.x	fa3, a5
	fmul.s	fa3, fa4, fa3
	lw	a6, 244(sp)                     # 4-byte Folded Reload
	j	.LBB0_73
.LBB0_72:                               #   in Loop: Header=BB0_63 Depth=2
	lui	a6, 260096
	add	a5, a5, a6
	fmv.w.x	fa3, a5
	fmul.s	fa3, fa4, fa3
	lw	a6, 244(sp)                     # 4-byte Folded Reload
.LBB0_73:                               # %join_stub176
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	s3
	j	.LBB0_59
.LBB0_74:                               # %join_stub186
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t4
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 264(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	a6, 272(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_77
# %bb.75:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	lw	a3, 72(sp)                      # 4-byte Folded Reload
	mv	a4, s8
.LBB0_76:                               # %.preheader20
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
	add	a4, a4, s9
	add	a2, a2, a6
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_76
.LBB0_77:                               # %join_stub183
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_79
# %bb.78:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, s5, a0
	#NO_APP
	#APP
	csrr	a0, 3288
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 6
	slli	a2, a1, 4
	add	a1, a1, s1
	add	a1, a2, a1
	lw	t6, 208(sp)                     # 4-byte Folded Reload
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_79:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s6
	#NO_APP
	vx_split_n	s0, t3
	beqz	t3, .LBB0_83
# %bb.80:                               # %.preheader18.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	s2, tmask
	lw	s3, 188(sp)                     # 4-byte Folded Reload
	lw	s5, 60(sp)                      # 4-byte Folded Reload
	lw	s10, 56(sp)                     # 4-byte Folded Reload
.LBB0_81:                               # %.preheader18
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s3)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s8, s8, s9
	add	s3, s3, s4
	sh	a0, 0(s5)
	add	s5, s5, s10
	sltiu	a0, s8, 128
	vx_pred	a0, s2
	bnez	a0, .LBB0_81
# %bb.82:                               # %.loopexit19.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s8, 196(sp)                     # 4-byte Folded Reload
	lw	s5, 204(sp)                     # 4-byte Folded Reload
	lui	s3, 522240
.LBB0_83:                               # %join_stub182
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	lw	a5, 248(sp)                     # 4-byte Folded Reload
	add	a1, a5, a1
	lw	a6, 168(sp)                     # 4-byte Folded Reload
	lw	a2, 228(sp)                     # 4-byte Folded Reload
	add	a2, a6, a2
	lw	a4, 232(sp)                     # 4-byte Folded Reload
	lw	s10, 224(sp)                    # 4-byte Folded Reload
	or	a3, a4, s10
	add	a4, s10, a4
	slli	s10, s10, 1
	slli	a5, a5, 8
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	lw	a7, 236(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a7
	add	a2, a2, s10
	slli	a3, a3, 1
	slli	a4, a4, 1
	slli	a1, a1, 2
	lw	a7, 212(sp)                     # 4-byte Folded Reload
	or	a7, a5, a7
	add	a3, a6, a3
	add	a4, a4, a6
	lw	a5, 156(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a6, 120(sp)                     # 4-byte Folded Reload
	add	a6, a6, a7
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	add	a7, a1, a7
	li	t0, -16
	lui	t1, 256
	li	t2, 48
.LBB0_84:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(a5)
	flw	fa4, -568(a6)
	flw	fa3, -560(a6)
	flw	fa2, -552(a6)
	flw	fa1, -544(a6)
	flw	ft1, -56(a6)
	flw	ft3, -48(a6)
	flw	ft5, -40(a6)
	flw	ft7, -32(a6)
	flw	fa0, -536(a6)
	flw	fa6, -528(a6)
	flw	fa7, -520(a6)
	flw	ft8, -512(a6)
	flw	ft9, -24(a6)
	flw	ft10, -16(a6)
	flw	ft11, -8(a6)
	flw	fs7, 0(a6)
	flw	fs6, 8(a5)
	flw	fs9, 8(a3)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, fa6
	fmul.s	fa2, fa5, fa7
	fmul.s	fa4, fa5, ft8
	flw	fs10, 32(a4)
	flw	fs11, 40(a4)
	fmul.s	ft1, ft1, fs6
	fmul.s	ft3, fs6, ft3
	fmul.s	ft5, fs6, ft5
	fmul.s	ft7, fs6, ft7
	fmul.s	fs1, fs6, ft9
	fmul.s	fa1, fs6, ft10
	fmul.s	fa3, fs6, ft11
	fmul.s	fa5, fs6, fs7
	or	a1, a0, t1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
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
	fsw	fs0, -480(a7)
	fsw	fa0, -472(a7)
	fsw	fa2, -464(a7)
	fsw	fa4, -456(a7)
	fsw	fs1, 32(a7)
	fsw	fa1, 40(a7)
	fsw	fa3, 48(a7)
	fsw	fa5, 56(a7)
	addi	t0, t0, 16
	addi	a6, a6, 64
	addi	a0, a0, 256
	addi	a7, a7, 64
	bltu	t0, t2, .LBB0_84
# %bb.85:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 264(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_90
# %bb.86:                               # %.preheader17.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 192(sp)                     # 4-byte Folded Reload
	lw	a3, 180(sp)                     # 4-byte Folded Reload
	mv	a4, s8
	lw	a6, 244(sp)                     # 4-byte Folded Reload
	flw	fa6, 164(sp)                    # 4-byte Folded Reload
	flw	ft8, 160(sp)                    # 4-byte Folded Reload
.LBB0_87:                               # %.preheader17
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, -960(a3)
	add	a4, a4, s9
	add	a2, a2, s4
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_87
# %bb.88:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	csrr	a1, tmask
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	lw	a3, 176(sp)                     # 4-byte Folded Reload
	mv	a4, s8
.LBB0_89:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -960(a3)
	flw	fa4, 0(a2)
	flw	fa3, -384(a3)
	add	a4, a4, s9
	add	a2, a2, s4
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_89
	j	.LBB0_91
.LBB0_90:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a6, 244(sp)                     # 4-byte Folded Reload
	flw	fa6, 164(sp)                    # 4-byte Folded Reload
	flw	ft8, 160(sp)                    # 4-byte Folded Reload
.LBB0_91:                               # %join_stub181
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 264(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_12
# %bb.92:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	lw	a3, 192(sp)                     # 4-byte Folded Reload
	mv	a4, s8
.LBB0_93:                               # %.preheader
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s9
	add	a2, a2, s4
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_93
# %bb.94:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	csrr	a1, tmask
	lw	a2, 176(sp)                     # 4-byte Folded Reload
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	mv	a4, s8
.LBB0_95:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s9
	add	a2, a2, s4
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_95
	j	.LBB0_13
.LBB0_96:
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_101
# %bb.97:
	#APP
	csrr	a2, 3288
	#NO_APP
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	add	a1, a3, a1
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	add	a1, a3, a1
	slli	a2, a2, 6
	csrr	a3, tmask
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_99
.LBB0_98:                               # %join_stub
                                        #   in Loop: Header=BB0_99 Depth=1
	vx_join	a4
	add	s8, s8, s9
	add	a1, a1, s4
	sltiu	a4, s8, 1024
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_101
.LBB0_99:                               # =>This Inner Loop Header: Depth=1
	srli	a7, s8, 6
	andi	a4, s8, 63
	or	a5, a7, s11
	or	a6, a4, a2
	slti	a4, a5, 17
	slti	t0, a6, 64
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_98
# %bb.100:                              #   in Loop: Header=BB0_99 Depth=1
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
	j	.LBB0_98
.LBB0_101:                              # %join_stub171
	vx_join	a0
	lw	ra, 476(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 480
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
