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
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	sw	a0, 312(sp)
	#APP
	csrr	s3, 3283
	#NO_APP
	#APP
	csrr	s4, 3289
	#NO_APP
	#APP
	csrr	a4, 3295
	#NO_APP
	#APP
	csrr	s6, 3282
	#NO_APP
	#APP
	csrr	s7, 3280
	#NO_APP
	#APP
	csrr	a0, 3281
	#NO_APP
	addi	a6, s7, 256
	slli	a1, a6, 4
	sw	a0, 216(sp)                     # 4-byte Folded Spill
	bnez	a0, .LBB0_2
# %bb.1:
	lui	a2, 524288
	addi	a2, a2, 1
	#APP
	.insn r 11, 6, 0, a2, a6, a2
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
	mv	t6, a4
	#APP
	.insn r4 43, 0, 0, t6, a1, a0, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	sw	a4, 24(sp)                      # 4-byte Folded Spill
	li	a0, 1
	#APP
	.insn r 11, 4, 0, zero, a6, s6
	#NO_APP
	sltiu	a2, s3, 1024
	slli	a0, a0, 11
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	vx_split_n	a0, a2
	slli	t0, s3, 2
	slli	s5, s4, 2
	sw	a2, 16(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_5
# %bb.3:                                # %.preheader28.preheader
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	add	a2, t0, a2
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	add	a2, a3, a2
	csrr	a3, tmask
	mv	a4, s3
.LBB0_4:                                # %.preheader28
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s4
	add	a2, a2, s5
	sltiu	a5, a4, 1024
	vx_pred	a5, a3
	bnez	a5, .LBB0_4
.LBB0_5:                                # %join_stub227
	sw	a6, 220(sp)                     # 4-byte Folded Spill
	vx_join	a0
	li	a0, 3
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	slli	s10, a0, 11
	sltiu	a3, s3, 16
	vx_split_n	a2, a3
	sw	a3, 236(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_8
# %bb.6:                                # %.preheader26.preheader
	add	a4, t0, s10
	csrr	a3, tmask
	lw	a5, 24(sp)                      # 4-byte Folded Reload
	add	a4, a5, a4
	lui	a5, 1046528
	mv	a6, s3
.LBB0_7:                                # %.preheader26
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s4
	add	a4, a4, s5
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
.LBB0_8:                                # %join_stub226
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	add	a3, a3, s10
	sw	a3, 188(sp)                     # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lui	a2, 2
	addi	a3, a2, -1984
	lw	a4, 236(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a4
	beqz	a4, .LBB0_11
# %bb.9:                                # %.preheader24.preheader
	add	a4, s10, t0
	lw	a5, 24(sp)                      # 4-byte Folded Reload
	add	a4, a4, a5
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, s3
.LBB0_10:                               # %.preheader24
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s4
	add	a4, a4, s5
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub225
	lw	s9, 24(sp)                      # 4-byte Folded Reload
	add	a3, s9, a3
	sw	a3, 4(sp)                       # 4-byte Folded Spill
	vx_join	a2
	sw	zero, 36(sp)                    # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lui	a2, 2
	addi	a3, a1, 1
	sw	a3, 32(sp)                      # 4-byte Folded Spill
	lui	s2, 3
	addi	a1, a1, 2
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	srli	a4, s3, 2
	andi	a3, s3, -4
	sw	a3, 164(sp)                     # 4-byte Folded Spill
	lui	a0, 4
	slli	a6, s3, 7
	sw	t0, 8(sp)                       # 4-byte Folded Spill
	add	a5, t0, s9
	slli	a7, s3, 1
	addi	t0, s9, 2047
	fmv.w.x	fs0, zero
	lui	t2, 1046528
	lui	t3, 253952
	lui	t4, 522240
	lui	s11, 782336
	lui	ra, 258048
	lui	t1, 260096
	lui	t5, 520192
	lui	t6, 210944
	addi	a2, a2, -1920
	addi	s0, s2, -1920
	addi	s1, s2, 128
	addi	a3, s2, 192
	slli	a1, a4, 8
	addi	s2, a0, -1728
	sw	s3, 240(sp)                     # 4-byte Folded Spill
	addi	s3, a0, -1712
	addi	s8, a0, -1696
	fmv.w.x	fs1, t2
	addi	t2, a0, -1680
	fmv.w.x	fs2, t3
	andi	t3, a6, -512
	fmv.w.x	fs3, t4
	slli	t4, a4, 9
	add	a6, a6, s9
	add	s10, a5, s10
	addi	a0, a0, -1792
	add	a7, a7, s9
	addi	t0, t0, 1
	sw	t0, 156(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 10
	lui	t0, 524288
	addi	t0, t0, 1
	sw	t0, 76(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs4, s11
	fmv.w.x	fs5, ra
	fmv.w.x	fs6, t1
	fmv.w.x	fs7, t5
	fmv.w.x	fa5, t6
	fsw	fa5, 40(sp)                     # 4-byte Folded Spill
	add	a2, s9, a2
	sw	a2, 72(sp)                      # 4-byte Folded Spill
	add	a2, s9, s0
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	sw	a1, 160(sp)                     # 4-byte Folded Spill
	add	a2, s9, a1
	add	t4, t4, s9
	add	s2, a2, s2
	sw	s2, 152(sp)                     # 4-byte Folded Spill
	add	s3, a2, s3
	sw	s3, 148(sp)                     # 4-byte Folded Spill
	lw	t5, 240(sp)                     # 4-byte Folded Reload
	add	s8, a2, s8
	sw	s8, 144(sp)                     # 4-byte Folded Spill
	add	a2, a2, t2
	sw	a2, 140(sp)                     # 4-byte Folded Spill
	add	a2, a6, s0
	add	t4, t4, s0
	add	s0, a5, s0
	sw	s0, 64(sp)                      # 4-byte Folded Spill
	add	a7, a7, a0
	add	t0, a5, a0
	add	a5, a5, s1
	add	a6, a6, s1
	add	t1, s9, s1
	add	a3, s9, a3
	sw	a3, 136(sp)                     # 4-byte Folded Spill
	add	t3, s9, t3
	lw	a0, 20(sp)                      # 4-byte Folded Reload
	add	a1, a0, a4
	addi	a2, a2, 4
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	addi	a0, a6, 252
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	addi	a0, a7, 64
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	add	a1, a1, s9
	addi	a0, t4, 280
	sw	a0, 128(sp)                     # 4-byte Folded Spill
	addi	a0, a1, 536
	sw	a0, 124(sp)                     # 4-byte Folded Spill
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	addi	a1, a0, 240
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	slli	a1, s4, 7
	sw	a1, 244(sp)                     # 4-byte Folded Spill
	slli	a1, s4, 1
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 176
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	li	a0, 1
	sw	a0, 248(sp)                     # 4-byte Folded Spill
	#APP
	csrr	t4, 3286
	#NO_APP
	sw	s10, 196(sp)                    # 4-byte Folded Spill
	addi	a0, s10, 64
	sw	a0, 184(sp)                     # 4-byte Folded Spill
	addi	a0, t3, 16
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	addi	a0, t3, 32
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	addi	a0, t3, 48
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	addi	a0, t3, 64
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	addi	a0, t3, 80
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	addi	a0, t3, 96
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	sw	t3, 132(sp)                     # 4-byte Folded Spill
	addi	a0, t3, 112
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	addi	a0, a5, 64
	sw	a0, 180(sp)                     # 4-byte Folded Spill
	sw	a5, 56(sp)                      # 4-byte Folded Spill
	addi	a0, a5, 128
	sw	a0, 176(sp)                     # 4-byte Folded Spill
	addi	a0, t0, 1088
	sw	a0, 172(sp)                     # 4-byte Folded Spill
	sw	t0, 60(sp)                      # 4-byte Folded Spill
	addi	a0, t0, 1152
	sw	a0, 168(sp)                     # 4-byte Folded Spill
	sw	t4, 0(sp)                       # 4-byte Folded Spill
	slli	t4, t4, 4
	addi	a0, t4, 16
	sw	a0, 192(sp)                     # 4-byte Folded Spill
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	sw	a0, 308(sp)                     # 4-byte Folded Spill
	lw	a6, 220(sp)                     # 4-byte Folded Reload
	sw	t4, 232(sp)                     # 4-byte Folded Spill
	sw	t1, 228(sp)                     # 4-byte Folded Spill
	sw	s4, 108(sp)                     # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
.LBB0_13:                               # %join_stub214
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 32
	sw	a0, 248(sp)                     # 4-byte Folded Spill
	sw	s1, 308(sp)                     # 4-byte Folded Spill
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #       Child Loop BB0_28 Depth 3
                                        #     Child Loop BB0_37 Depth 2
                                        #     Child Loop BB0_56 Depth 2
                                        #     Child Loop BB0_70 Depth 2
                                        #     Child Loop BB0_75 Depth 2
                                        #     Child Loop BB0_77 Depth 2
                                        #     Child Loop BB0_80 Depth 2
                                        #     Child Loop BB0_82 Depth 2
                                        #     Child Loop BB0_86 Depth 2
                                        #     Child Loop BB0_88 Depth 2
	li	a0, 128
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 192(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 308(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_89
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a6, a0
	#NO_APP
	#APP
	csrr	a0, 3287
	#NO_APP
	slli	a0, a0, 7
	lw	a1, 308(sp)                     # 4-byte Folded Reload
	add	a0, a0, a1
	lw	t6, 72(sp)                      # 4-byte Folded Reload
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_19:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a6, s6
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a1, ng
	#NO_APP
	sw	a1, 224(sp)                     # 4-byte Folded Spill
	srli	a3, a0, 1
	slli	a1, a0, 1
	andi	a2, a0, 1
	andi	a1, a1, 2
	sw	a3, 208(sp)                     # 4-byte Folded Spill
	slli	a0, a3, 7
	sw	a2, 212(sp)                     # 4-byte Folded Spill
	slli	t2, a2, 2
	slli	t6, a1, 1
	lw	t1, 132(sp)                     # 4-byte Folded Reload
	add	a1, t1, a0
	lw	t3, 104(sp)                     # 4-byte Folded Reload
	add	a2, t3, a0
	lw	t4, 100(sp)                     # 4-byte Folded Reload
	add	a3, t4, a0
	lw	t5, 96(sp)                      # 4-byte Folded Reload
	add	a4, t5, a0
	lw	s1, 92(sp)                      # 4-byte Folded Reload
	add	a5, s1, a0
	lw	s3, 88(sp)                      # 4-byte Folded Reload
	add	a6, s3, a0
	lw	s10, 84(sp)                     # 4-byte Folded Reload
	add	a7, s10, a0
	lw	ra, 80(sp)                      # 4-byte Folded Reload
	add	t0, ra, a0
	sw	t2, 204(sp)                     # 4-byte Folded Spill
	or	t2, a0, t2
	or	a0, a0, t6
	add	a1, a1, t6
	sw	a1, 304(sp)                     # 4-byte Folded Spill
	add	a2, a2, t6
	sw	a2, 300(sp)                     # 4-byte Folded Spill
	add	a3, a3, t6
	sw	a3, 296(sp)                     # 4-byte Folded Spill
	add	a4, a4, t6
	sw	a4, 292(sp)                     # 4-byte Folded Spill
	add	a5, a5, t6
	sw	a5, 288(sp)                     # 4-byte Folded Spill
	add	a6, a6, t6
	sw	a6, 284(sp)                     # 4-byte Folded Spill
	add	a7, a7, t6
	sw	a7, 280(sp)                     # 4-byte Folded Spill
	sw	t6, 200(sp)                     # 4-byte Folded Spill
	add	t0, t0, t6
	sw	t0, 276(sp)                     # 4-byte Folded Spill
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	add	t2, a1, t2
	addi	a1, a0, 8
	addi	a5, a0, 256
	addi	t6, a0, 264
	add	a0, t1, a1
	sw	a0, 272(sp)                     # 4-byte Folded Spill
	add	a0, t1, a5
	sw	a0, 268(sp)                     # 4-byte Folded Spill
	add	a0, t3, a1
	sw	a0, 264(sp)                     # 4-byte Folded Spill
	add	a0, t3, a5
	sw	a0, 260(sp)                     # 4-byte Folded Spill
	add	a0, t4, a1
	sw	a0, 256(sp)                     # 4-byte Folded Spill
	add	a0, t4, a5
	sw	a0, 252(sp)                     # 4-byte Folded Spill
	add	s9, t5, a1
	add	s2, t5, a5
	add	s0, s1, a1
	add	s8, s3, a1
	add	s11, s10, a1
	add	a0, ra, a1
	add	a2, s1, a5
	add	a3, s3, a5
	add	a4, s10, a5
	add	a5, ra, a5
	add	a6, t1, t6
	add	a7, t3, t6
	add	t0, t4, t6
	add	t1, t5, t6
	add	t3, s1, t6
	add	t4, s3, t6
	add	t5, s10, t6
	add	t6, ra, t6
	lw	a1, 308(sp)                     # 4-byte Folded Reload
	addi	s1, a1, 32
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	lw	s3, 224(sp)                     # 4-byte Folded Reload
	sub	ra, a1, s3
	li	s10, -8
	lui	s3, 2048
.LBB0_20:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	fmv.s	ft0, fs0
	fmv.s	ft1, fs0
	fmv.s	ft2, fs0
	fmv.s	ft3, fs0
	fmv.s	ft4, fs0
	fmv.s	ft5, fs0
	fmv.s	ft6, fs0
	fmv.s	ft7, fs0
	lw	a1, 304(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 272(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 268(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	flw	fs11, 0(a6)
	addi	a1, ra, -112
	or	a1, a1, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 300(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 264(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 260(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	flw	fs11, 0(a7)
	addi	a1, ra, -96
	or	a1, a1, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 296(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 256(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 252(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	flw	fs11, 0(t0)
	addi	a1, ra, -80
	or	a1, a1, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 292(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(s9)
	flw	fs10, 0(s2)
	flw	fs11, 0(t1)
	addi	a1, ra, -64
	or	a1, a1, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 288(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(s0)
	flw	fs10, 0(a2)
	flw	fs11, 0(t3)
	addi	a1, ra, -48
	or	a1, a1, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 284(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(s8)
	flw	fs10, 0(a3)
	flw	fs11, 0(t4)
	addi	a1, ra, -32
	or	a1, a1, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 280(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(s11)
	flw	fs10, 0(a4)
	flw	fs11, 0(t5)
	addi	a1, ra, -16
	or	a1, a1, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 276(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(a0)
	flw	fs10, 0(a5)
	flw	fs11, 0(t6)
	or	a1, ra, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	fsw	ft0, -280(t2)
	fsw	ft2, -272(t2)
	fsw	ft4, -264(t2)
	fsw	ft6, -256(t2)
	fsw	ft1, -24(t2)
	fsw	ft3, -16(t2)
	fsw	ft5, -8(t2)
	fsw	ft7, 0(t2)
	addi	s10, s10, 8
	addi	ra, ra, 1024
	addi	t2, t2, 32
	li	a1, 24
	bltu	s10, a1, .LBB0_20
# %bb.21:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a3, 236(sp)                     # 4-byte Folded Reload
	vx_split_n	t4, a3
	lw	a0, 308(sp)                     # 4-byte Folded Reload
	sltiu	a0, a0, 128
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a2, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a4, %pcrel_hi(.LCPI0_2)
	sw	a4, 304(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a4, %pcrel_hi(.LCPI0_3)
	sw	a4, 300(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a5, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	a6, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	a7, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t0, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	t1, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	t2, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_10)
	beqz	a3, .LBB0_47
# %bb.22:                               # %.preheader192
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	t5, tmask
	lw	t6, 52(sp)                      # 4-byte Folded Reload
	lw	s0, 240(sp)                     # 4-byte Folded Reload
	lw	ra, 232(sp)                     # 4-byte Folded Reload
	lw	a4, 68(sp)                      # 4-byte Folded Reload
	lw	s11, 228(sp)                    # 4-byte Folded Reload
	lw	s10, 244(sp)                    # 4-byte Folded Reload
	j	.LBB0_24
.LBB0_23:                               #   in Loop: Header=BB0_24 Depth=2
	slli	a3, s0, 2
	add	s0, s0, s4
	add	t6, t6, s10
	add	a3, s11, a3
	fsw	fa5, 0(a3)
	sltiu	a3, s0, 16
	xori	a3, a3, 1
	vx_pred_n	a3, t5
	bnez	a3, .LBB0_30
.LBB0_24:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_28 Depth 3
	or	s2, s0, ra
	lw	a3, 308(sp)                     # 4-byte Folded Reload
	slt	a3, s2, a3
	xori	a3, a3, 1
	and	a3, a0, a3
	vx_split_n	s3, a3
	fmv.s	fa5, fs1
	beqz	a3, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_24 Depth=2
	slli	a3, s0, 7
	add	a3, a4, a3
	flw	fa5, 0(a3)
	fmul.s	fa5, fa5, fs2
.LBB0_26:                               # %join_stub223
                                        #   in Loop: Header=BB0_24 Depth=2
	vx_join	s3
	lw	s3, 248(sp)                     # 4-byte Folded Reload
	mv	s8, t6
	j	.LBB0_28
.LBB0_27:                               # %join_stub222
                                        #   in Loop: Header=BB0_28 Depth=3
	vx_join	s9
	fmax.s	fa5, fa5, fa4
	addi	s3, s3, 1
	addi	s8, s8, 4
	beq	s3, s1, .LBB0_23
.LBB0_28:                               #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_24 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	slt	a3, s2, s3
	not	a3, a3
	sltiu	s9, s3, 128
	and	a3, a3, s9
	vx_split_n	s9, a3
	fmv.s	fa4, fs1
	beqz	a3, .LBB0_27
# %bb.29:                               #   in Loop: Header=BB0_28 Depth=3
	flw	fa4, 0(s8)
	fmul.s	fa4, fa4, fs2
	j	.LBB0_27
.LBB0_30:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	csrr	t5, tmask
	lw	t6, 196(sp)                     # 4-byte Folded Reload
	lw	s0, 180(sp)                     # 4-byte Folded Reload
	lw	s2, 240(sp)                     # 4-byte Folded Reload
	lw	a4, 188(sp)                     # 4-byte Folded Reload
	j	.LBB0_37
.LBB0_31:                               #   in Loop: Header=BB0_37 Depth=2
	fadd.s	fa4, fa4, fa3
	lw	a3, 300(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(a6)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	s11, fa4, rtz
	fcvt.s.w	fa4, s11
	fmadd.s	fa5, fa4, fa3, fa5
	flw	fa3, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa5, fa4, fa2, fa5
	flw	fa4, %pcrel_lo(.Lpcrel_hi8)(t1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(t2)
	fmadd.s	fa1, fa5, fa0, fa1
	fmadd.s	fa3, fa5, fa1, fa3
	fmadd.s	fa4, fa5, fa3, fa4
	fmadd.s	fa4, fa5, fa4, fa2
	flw	fa3, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	s10
	slti	a3, s11, 128
	xori	a3, a3, 1
	fmadd.s	fa4, fa5, fa4, fa3
	fmadd.s	fa4, fa5, fa4, fs5
	fmadd.s	fa4, fa5, fa4, fs6
	fmadd.s	fa5, fa5, fa4, fs6
	vx_split_n	s10, a3
	beqz	a3, .LBB0_42
# %bb.32:                               #   in Loop: Header=BB0_37 Depth=2
	fmul.s	fa5, fa5, fs7
	fadd.s	fa4, fa5, fa5
.LBB0_33:                               # %join_stub207
                                        #   in Loop: Header=BB0_37 Depth=2
	vx_join	s10
	lw	s11, 228(sp)                    # 4-byte Folded Reload
	lw	s10, 244(sp)                    # 4-byte Folded Reload
.LBB0_34:                               # %join_stub208
                                        #   in Loop: Header=BB0_37 Depth=2
	vx_join	s9
.LBB0_35:                               # %join_stub209
                                        #   in Loop: Header=BB0_37 Depth=2
	vx_join	s8
	fmv.s	fa5, fa4
.LBB0_36:                               # %join_stub221
                                        #   in Loop: Header=BB0_37 Depth=2
	vx_join	s3
	fsw	fa5, 0(s0)
	add	s2, s2, s4
	add	s0, s0, s5
	add	t6, t6, s5
	sltiu	a3, s2, 16
	xori	a3, a3, 1
	vx_pred_n	a3, t5
	bnez	a3, .LBB0_46
.LBB0_37:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(t6)
	flw	fa4, -64(s0)
	fmax.s	fa4, fa5, fa4
	fsub.s	fa5, fa5, fa4
	feq.s	a3, fa5, fa5
	xori	a3, a3, 1
	vx_split	s3, a3
	bnez	a3, .LBB0_36
# %bb.38:                               #   in Loop: Header=BB0_37 Depth=2
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a3, fa4, fa5
	vx_split	s8, a3
	fmv.s	fa4, fs3
	bnez	a3, .LBB0_35
# %bb.39:                               #   in Loop: Header=BB0_37 Depth=2
	flw	fa4, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a3, fa5, fa4
	vx_split	s9, a3
	fmv.s	fa4, fs0
	bnez	a3, .LBB0_34
# %bb.40:                               #   in Loop: Header=BB0_37 Depth=2
	lw	a3, 304(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi2)(a3)
	fmul.s	fa4, fa5, fa4
	fle.s	a3, fs0, fa4
	xor	a3, a3, zero
	snez	a3, a3
	vx_split	s10, a3
	fmv.s	fa3, fs5
	bnez	a3, .LBB0_31
# %bb.41:                               #   in Loop: Header=BB0_37 Depth=2
	fmv.s	fa3, fs4
	j	.LBB0_31
.LBB0_42:                               #   in Loop: Header=BB0_37 Depth=2
	slti	a3, s11, -126
	slli	ra, s11, 23
	vx_split_n	s11, a3
	beqz	a3, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_37 Depth=2
	lui	a3, 309248
	add	ra, ra, a3
	fmv.w.x	fa4, ra
	fmul.s	fa5, fa5, fa4
	flw	fa4, 40(sp)                     # 4-byte Folded Reload
	fmul.s	fa4, fa5, fa4
	j	.LBB0_45
.LBB0_44:                               #   in Loop: Header=BB0_37 Depth=2
	lui	a3, 260096
	add	ra, ra, a3
	fmv.w.x	fa4, ra
	fmul.s	fa4, fa5, fa4
.LBB0_45:                               # %join_stub206
                                        #   in Loop: Header=BB0_37 Depth=2
	vx_join	s11
	lw	ra, 232(sp)                     # 4-byte Folded Reload
	j	.LBB0_33
.LBB0_46:                               # %.loopexit23.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s3, 240(sp)                     # 4-byte Folded Reload
	j	.LBB0_48
.LBB0_47:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a4, 188(sp)                     # 4-byte Folded Reload
	lw	ra, 232(sp)                     # 4-byte Folded Reload
	lw	s11, 228(sp)                    # 4-byte Folded Reload
	lw	s10, 244(sp)                    # 4-byte Folded Reload
	lw	s3, 240(sp)                     # 4-byte Folded Reload
.LBB0_48:                               # %join_stub224
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t4
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	sltiu	t4, s3, 512
	vx_split_n	t5, t4
	beqz	t4, .LBB0_68
# %bb.49:                               # %.preheader191
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	t6, tmask
	lw	s0, 64(sp)                      # 4-byte Folded Reload
	lw	s2, 176(sp)                     # 4-byte Folded Reload
	j	.LBB0_56
.LBB0_50:                               #   in Loop: Header=BB0_56 Depth=2
	fadd.s	fa3, fa3, fa2
	lw	a3, 300(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(a6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(a7)
	fcvt.w.s	ra, fa3, rtz
	fcvt.s.w	fa3, ra
	fmadd.s	fa5, fa3, fa2, fa5
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	fa5, fa3, fa1, fa5
	flw	fa3, %pcrel_lo(.Lpcrel_hi8)(t1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t2)
	fmadd.s	fa0, fa5, ft0, fa0
	fmadd.s	fa2, fa5, fa0, fa2
	fmadd.s	fa3, fa5, fa2, fa3
	fmadd.s	fa3, fa5, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	s11
	slti	a3, ra, 128
	xori	a3, a3, 1
	fmadd.s	fa3, fa5, fa3, fa2
	fmadd.s	fa4, fa5, fa3, fa4
	fmadd.s	fa4, fa5, fa4, fs6
	fmadd.s	fa5, fa5, fa4, fs6
	vx_split_n	s11, a3
	beqz	a3, .LBB0_63
# %bb.51:                               #   in Loop: Header=BB0_56 Depth=2
	fmul.s	fa5, fa5, fs7
	fadd.s	fa4, fa5, fa5
	lw	ra, 232(sp)                     # 4-byte Folded Reload
.LBB0_52:                               # %join_stub211
                                        #   in Loop: Header=BB0_56 Depth=2
	vx_join	s11
	lw	s11, 228(sp)                    # 4-byte Folded Reload
.LBB0_53:                               # %join_stub212
                                        #   in Loop: Header=BB0_56 Depth=2
	vx_join	s10
	lw	s10, 244(sp)                    # 4-byte Folded Reload
.LBB0_54:                               # %join_stub213
                                        #   in Loop: Header=BB0_56 Depth=2
	vx_join	s9
	fmv.s	fa5, fa4
.LBB0_55:                               # %join_stub218
                                        #   in Loop: Header=BB0_56 Depth=2
	vx_join	s8
	fsw	fa5, 0(s2)
	add	s3, s3, s4
	add	s2, s2, s5
	add	s0, s0, s5
	sltiu	a3, s3, 512
	xori	a3, a3, 1
	vx_pred_n	a3, t6
	bnez	a3, .LBB0_67
.LBB0_56:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a3, s3, 31
	srli	s8, s3, 5
	lw	s9, 308(sp)                     # 4-byte Folded Reload
	or	a3, a3, s9
	or	s9, s8, ra
	slt	a3, s9, a3
	xori	a3, a3, 1
	and	a3, a0, a3
	vx_split_n	s9, a3
	fmv.s	fa5, fs1
	beqz	a3, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_56 Depth=2
	flw	fa5, 0(s0)
	fmul.s	fa5, fa5, fs2
.LBB0_58:                               # %join_stub219
                                        #   in Loop: Header=BB0_56 Depth=2
	vx_join	s9
	slli	s8, s8, 2
	add	a3, a4, s8
	add	s8, s11, s8
	flw	fa4, 0(a3)
	flw	fa3, 0(s8)
	fmax.s	fa4, fa4, fa3
	fsub.s	fa5, fa5, fa4
	feq.s	a3, fa5, fa5
	xori	a3, a3, 1
	vx_split	s8, a3
	bnez	a3, .LBB0_55
# %bb.59:                               #   in Loop: Header=BB0_56 Depth=2
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a1)
	flt.s	a3, fa4, fa5
	vx_split	s9, a3
	fmv.s	fa4, fs3
	bnez	a3, .LBB0_54
# %bb.60:                               #   in Loop: Header=BB0_56 Depth=2
	flw	fa4, %pcrel_lo(.Lpcrel_hi1)(a2)
	flt.s	a3, fa5, fa4
	vx_split	s10, a3
	fmv.w.x	fa4, zero
	bnez	a3, .LBB0_53
# %bb.61:                               #   in Loop: Header=BB0_56 Depth=2
	lw	a3, 304(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi2)(a3)
	fmv.w.x	fa2, zero
	fmul.s	fa3, fa5, fa4
	fle.s	a3, fa2, fa3
	lui	s11, 258048
	fmv.w.x	fa4, s11
	xor	a3, a3, zero
	snez	a3, a3
	vx_split	s11, a3
	fmv.s	fa2, fa4
	bnez	a3, .LBB0_50
# %bb.62:                               #   in Loop: Header=BB0_56 Depth=2
	lui	a3, 782336
	fmv.w.x	fa2, a3
	j	.LBB0_50
.LBB0_63:                               #   in Loop: Header=BB0_56 Depth=2
	slti	a4, ra, -126
	slli	ra, ra, 23
	vx_split_n	a3, a4
	beqz	a4, .LBB0_65
# %bb.64:                               #   in Loop: Header=BB0_56 Depth=2
	lui	a4, 309248
	add	ra, ra, a4
	fmv.w.x	fa4, ra
	fmul.s	fa5, fa5, fa4
	flw	fa4, 40(sp)                     # 4-byte Folded Reload
	fmul.s	fa4, fa5, fa4
	lw	a4, 188(sp)                     # 4-byte Folded Reload
	j	.LBB0_66
.LBB0_65:                               #   in Loop: Header=BB0_56 Depth=2
	lui	a4, 260096
	add	ra, ra, a4
	fmv.w.x	fa4, ra
	fmul.s	fa4, fa5, fa4
	lw	a4, 188(sp)                     # 4-byte Folded Reload
.LBB0_66:                               # %join_stub210
                                        #   in Loop: Header=BB0_56 Depth=2
	vx_join	a3
	lw	ra, 232(sp)                     # 4-byte Folded Reload
	j	.LBB0_52
.LBB0_67:                               # %.loopexit22.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s3, 240(sp)                     # 4-byte Folded Reload
.LBB0_68:                               # %join_stub220
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	a6, 220(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_71
# %bb.69:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	lw	a3, 60(sp)                      # 4-byte Folded Reload
	mv	a4, s3
.LBB0_70:                               # %.preheader20
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -124(a2)
	flw	fa4, -120(a2)
	flw	fa3, -116(a2)
	flw	fa2, -112(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	flw	fa4, -108(a2)
	flw	fa3, -104(a2)
	flw	fa2, -100(a2)
	flw	fa1, -96(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -92(a2)
	flw	fa3, -88(a2)
	flw	fa2, -84(a2)
	flw	fa1, -80(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -76(a2)
	flw	fa3, -72(a2)
	flw	fa2, -68(a2)
	flw	fa1, -64(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -60(a2)
	flw	fa3, -56(a2)
	flw	fa2, -52(a2)
	flw	fa1, -48(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -44(a2)
	flw	fa3, -40(a2)
	flw	fa2, -36(a2)
	flw	fa1, -32(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -28(a2)
	flw	fa3, -24(a2)
	flw	fa2, -20(a2)
	flw	fa1, -16(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	flw	fa4, -12(a2)
	flw	fa3, -8(a2)
	flw	fa2, -4(a2)
	flw	fa1, 0(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	add	a4, a4, s4
	add	a2, a2, s10
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_70
.LBB0_71:                               # %join_stub217
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	lw	s10, 116(sp)                    # 4-byte Folded Reload
	bnez	a0, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a6, a0
	#NO_APP
	#APP
	csrr	a0, 3288
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 6
	slli	a1, a1, 7
	lw	a2, 308(sp)                     # 4-byte Folded Reload
	add	a1, a1, a2
	lw	t6, 72(sp)                      # 4-byte Folded Reload
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_73:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a6, s6
	#NO_APP
	vx_split_n	s0, t4
	beqz	t4, .LBB0_76
# %bb.74:                               # %.preheader18.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	s2, tmask
	lw	s3, 176(sp)                     # 4-byte Folded Reload
	lw	s8, 44(sp)                      # 4-byte Folded Reload
	lw	s9, 240(sp)                     # 4-byte Folded Reload
.LBB0_75:                               # %.preheader18
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s3)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s9, s9, s4
	add	s3, s3, s5
	sh	a0, 0(s8)
	add	s8, s8, s10
	sltiu	a0, s9, 512
	vx_pred	a0, s2
	bnez	a0, .LBB0_75
.LBB0_76:                               # %join_stub216
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	lw	a7, 208(sp)                     # 4-byte Folded Reload
	add	a1, a7, a1
	slli	a6, a7, 6
	lw	t3, 152(sp)                     # 4-byte Folded Reload
	lw	t1, 200(sp)                     # 4-byte Folded Reload
	add	a2, t3, t1
	lw	t6, 148(sp)                     # 4-byte Folded Reload
	add	a3, t6, t1
	lw	s8, 144(sp)                     # 4-byte Folded Reload
	add	a4, s8, t1
	lw	s3, 140(sp)                     # 4-byte Folded Reload
	add	a5, s3, t1
	slli	a7, a7, 8
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	lw	t0, 224(sp)                     # 4-byte Folded Reload
	sub	a0, a0, t0
	or	t0, a6, t1
	add	a2, a2, a6
	slli	a1, a1, 2
	add	a3, a3, a6
	add	a4, a4, a6
	add	a5, a5, a6
	lw	t1, 160(sp)                     # 4-byte Folded Reload
	add	t1, t1, a6
	lw	a6, 204(sp)                     # 4-byte Folded Reload
	or	t2, a7, a6
	lw	a6, 136(sp)                     # 4-byte Folded Reload
	add	a6, a6, a1
	addi	s9, t0, 8
	addi	s10, t0, 128
	addi	s11, t0, 136
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	add	a1, t1, a1
	lw	t0, 124(sp)                     # 4-byte Folded Reload
	add	a7, t0, t2
	add	t0, t0, t2
	add	t1, t3, s9
	add	t2, t3, s10
	add	t3, t3, s11
	add	t4, t6, s9
	add	t5, t6, s10
	add	t6, t6, s11
	add	s0, s8, s9
	add	s2, s8, s10
	add	s8, s8, s11
	add	s9, s3, s9
	add	s10, s3, s10
	add	s11, s3, s11
	slli	a1, a1, 2
	lw	ra, 156(sp)                     # 4-byte Folded Reload
	add	ra, ra, a1
	li	s3, -8
	lui	s4, 1024
.LBB0_77:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(ra)
	flw	fs8, 0(a2)
	flw	fa4, 0(a6)
	flw	fa3, -528(a7)
	flw	fa2, -520(a7)
	flw	fa1, -512(a7)
	flw	fa0, -24(a7)
	flw	ft3, -16(a7)
	flw	ft5, -8(a7)
	flw	ft7, 0(a7)
	flw	fa6, 8(a6)
	flw	fs9, 0(t1)
	fmul.s	ft0, fa5, fa4
	fmul.s	ft2, fa4, fa3
	fmul.s	ft4, fa4, fa2
	fmul.s	ft6, fa4, fa1
	flw	fs10, 0(t2)
	flw	fs11, 0(t3)
	fmul.s	ft1, fa0, fa6
	fmul.s	ft3, fa6, ft3
	fmul.s	ft5, fa6, ft5
	fmul.s	ft7, fa6, ft7
	addi	a1, a0, -48
	or	a1, a1, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a3)
	flw	fs9, 0(t4)
	flw	fs10, 0(t5)
	flw	fs11, 0(t6)
	addi	a1, a0, -32
	or	a1, a1, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a4)
	flw	fs9, 0(s0)
	flw	fs10, 0(s2)
	flw	fs11, 0(s8)
	addi	a1, a0, -16
	or	a1, a1, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	flw	fs8, 0(a5)
	flw	fs9, 0(s9)
	flw	fs10, 0(s10)
	flw	fs11, 0(s11)
	or	a1, a0, s4
	addi	s3, s3, 8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	fsw	ft0, -536(t0)
	fsw	ft2, -528(t0)
	fsw	ft4, -520(t0)
	fsw	ft6, -512(t0)
	fsw	ft1, -24(t0)
	fsw	ft3, -16(t0)
	fsw	ft5, -8(t0)
	fsw	ft7, 0(t0)
	addi	ra, ra, 32
	addi	a7, a7, 32
	addi	a0, a0, 512
	addi	t0, t0, 32
	li	a1, 56
	bltu	s3, a1, .LBB0_77
# %bb.78:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_83
# %bb.79:                               # %.preheader17.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 196(sp)                     # 4-byte Folded Reload
	lw	a3, 56(sp)                      # 4-byte Folded Reload
	lw	a4, 172(sp)                     # 4-byte Folded Reload
	lw	t5, 240(sp)                     # 4-byte Folded Reload
	mv	a5, t5
	lw	t4, 232(sp)                     # 4-byte Folded Reload
	lw	s4, 108(sp)                     # 4-byte Folded Reload
.LBB0_80:                               # %.preheader17
                                        #   Parent Loop BB0_14 Depth=1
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
	bnez	a6, .LBB0_80
# %bb.81:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	csrr	a1, tmask
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	lw	a4, 168(sp)                     # 4-byte Folded Reload
	mv	a5, t5
.LBB0_82:                               #   Parent Loop BB0_14 Depth=1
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
	bnez	a6, .LBB0_82
	j	.LBB0_84
.LBB0_83:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	t5, 240(sp)                     # 4-byte Folded Reload
	lw	t4, 232(sp)                     # 4-byte Folded Reload
	lw	s4, 108(sp)                     # 4-byte Folded Reload
.LBB0_84:                               # %join_stub215
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	lw	a6, 220(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_12
# %bb.85:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 172(sp)                     # 4-byte Folded Reload
	lw	a3, 196(sp)                     # 4-byte Folded Reload
	mv	a4, t5
.LBB0_86:                               # %.preheader
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s4
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_86
# %bb.87:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s6
	#NO_APP
	csrr	a1, tmask
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	mv	a4, t5
.LBB0_88:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s4
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_88
	j	.LBB0_13
.LBB0_89:
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_94
# %bb.90:
	#APP
	csrr	a3, 3288
	#NO_APP
	lw	a1, 0(sp)                       # 4-byte Folded Reload
	slli	a1, a1, 10
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	lw	a4, 8(sp)                       # 4-byte Folded Reload
	add	a2, a4, a2
	lw	a4, 24(sp)                      # 4-byte Folded Reload
	add	a2, a4, a2
	slli	a3, a3, 6
	csrr	a4, tmask
	lw	t2, 12(sp)                      # 4-byte Folded Reload
	lw	t3, 4(sp)                       # 4-byte Folded Reload
	j	.LBB0_92
.LBB0_91:                               # %join_stub
                                        #   in Loop: Header=BB0_92 Depth=1
	vx_join	a6
	add	t5, t5, s4
	add	a2, a2, s5
	sltiu	a5, t5, 1024
	xori	a5, a5, 1
	vx_pred_n	a5, a4
	bnez	a5, .LBB0_94
.LBB0_92:                               # =>This Inner Loop Header: Depth=1
	srli	a7, t5, 6
	andi	a5, t5, 63
	or	a6, a7, t4
	or	a5, a5, a3
	slti	a6, a6, 128
	slti	t0, a5, 64
	and	t0, a6, t0
	vx_split_n	a6, t0
	beqz	t0, .LBB0_91
# %bb.93:                               #   in Loop: Header=BB0_92 Depth=1
	flw	fa5, 0(a2)
	slli	a7, a7, 2
	lw	t0, 24(t2)
	andi	t1, t5, 960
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
	j	.LBB0_91
.LBB0_94:                               # %join_stub205
	vx_join	a0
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
