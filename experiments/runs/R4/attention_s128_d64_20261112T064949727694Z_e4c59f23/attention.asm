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
	addi	sp, sp, -576
	sw	ra, 572(sp)                     # 4-byte Folded Spill
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	sw	a0, 380(sp)
	#APP
	csrr	s8, 3283
	#NO_APP
	#APP
	csrr	s1, 3289
	#NO_APP
	#APP
	csrr	s9, 3295
	#NO_APP
	#APP
	csrr	s10, 3282
	#NO_APP
	#APP
	csrr	s11, 3280
	#NO_APP
	#APP
	csrr	a0, 3281
	#NO_APP
	addi	a4, s11, 256
	slli	a1, a4, 4
	sw	a0, 324(sp)                     # 4-byte Folded Spill
	bnez	a0, .LBB0_2
# %bb.1:
	lui	a2, 524288
	addi	a2, a2, 1
	#APP
	.insn r 11, 6, 0, a2, a4, a2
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
	mv	t6, s9
	#APP
	.insn r4 43, 0, 0, t6, a1, a0, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	li	a0, 1
	sw	a4, 244(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a4, s10
	#NO_APP
	sltiu	a2, s8, 1024
	slli	a0, a0, 11
	sw	a0, 212(sp)                     # 4-byte Folded Spill
	vx_split_n	a0, a2
	slli	t0, s8, 2
	slli	s4, s1, 2
	sw	a2, 16(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_5
# %bb.3:                                # %.preheader27.preheader
	lw	a2, 212(sp)                     # 4-byte Folded Reload
	add	a2, t0, a2
	add	a2, s9, a2
	csrr	a3, tmask
	mv	a4, s8
.LBB0_4:                                # %.preheader27
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s4
	sltiu	a5, a4, 1024
	vx_pred	a5, a3
	bnez	a5, .LBB0_4
.LBB0_5:                                # %join_stub215
	vx_join	a0
	li	a0, 3
	#APP
	.insn r 11, 4, 0, zero, s11, s10
	#NO_APP
	slli	a0, a0, 11
	sltiu	a3, s8, 16
	vx_split_n	a2, a3
	sw	a3, 328(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_8
# %bb.6:                                # %.preheader25.preheader
	add	a4, t0, a0
	csrr	a3, tmask
	add	a4, s9, a4
	lui	a5, 1046528
	mv	a6, s8
.LBB0_7:                                # %.preheader25
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s1
	add	a4, a4, s4
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_7
.LBB0_8:                                # %join_stub214
	add	t1, s9, a0
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s11, s10
	#NO_APP
	lui	a2, 2
	addi	a3, a2, -1984
	lw	a4, 328(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a4
	beqz	a4, .LBB0_11
# %bb.9:                                # %.preheader23.preheader
	add	a4, a0, t0
	add	a4, a4, s9
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, s8
.LBB0_10:                               # %.preheader23
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s1
	add	a4, a4, s4
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub213
	sw	t1, 208(sp)                     # 4-byte Folded Spill
	add	a3, s9, a3
	sw	a3, 8(sp)                       # 4-byte Folded Spill
	vx_join	a2
	sw	zero, 32(sp)                    # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, s11, s10
	#NO_APP
	lui	a2, 2
	addi	a3, a1, 1
	sw	a3, 24(sp)                      # 4-byte Folded Spill
	srli	a3, s8, 2
	slli	a4, s8, 6
	addi	a1, a1, 2
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	lui	a1, 3
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	add	a5, t0, s9
	slli	a6, s8, 1
	fmv.w.x	fs0, zero
	lui	a7, 253952
	addi	t0, a2, -1920
	slli	t1, a3, 6
	addi	t2, a2, 1152
	sw	t2, 376(sp)                     # 4-byte Folded Spill
	addi	t3, a2, 1216
	addi	t4, a2, 128
	addi	t5, a2, -896
	addi	t6, a2, 160
	addi	s0, a1, -1728
	addi	s2, a1, -1712
	addi	s3, a2, -1904
	addi	s5, a2, -1888
	addi	s6, a2, -1872
	addi	s7, a2, -1856
	sw	s8, 248(sp)                     # 4-byte Folded Spill
	addi	s8, a2, -1840
	sw	s9, 216(sp)                     # 4-byte Folded Spill
	addi	s9, a2, -1824
	sw	s10, 64(sp)                     # 4-byte Folded Spill
	addi	s10, a2, -1808
	sw	s11, 240(sp)                    # 4-byte Folded Spill
	addi	s11, a2, -880
	fmv.w.x	fs1, a7
	addi	a7, a2, 188
	lw	ra, 216(sp)                     # 4-byte Folded Reload
	add	a4, a4, ra
	add	ra, a5, a0
	addi	a0, a1, -1792
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	add	a6, a6, a1
	add	t2, a4, a7
	add	a7, a5, a7
	add	a5, a5, a0
	add	a0, a6, a0
	slli	a1, t1, 2
	lw	a4, 216(sp)                     # 4-byte Folded Reload
	add	a1, a4, a1
	add	t4, a1, t4
	sw	t4, 204(sp)                     # 4-byte Folded Spill
	add	a1, a1, t6
	sw	a1, 200(sp)                     # 4-byte Folded Spill
	addi	a1, a2, -864
	slli	t1, t1, 1
	lw	a4, 216(sp)                     # 4-byte Folded Reload
	add	t1, a4, t1
	add	s0, t1, s0
	sw	s0, 196(sp)                     # 4-byte Folded Spill
	add	t1, t1, s2
	sw	t1, 192(sp)                     # 4-byte Folded Spill
	addi	a4, a2, -848
	addi	s0, a2, -832
	addi	a6, a2, -816
	addi	t1, a2, -800
	addi	a2, a2, -784
	slli	t4, a3, 9
	slli	t6, a3, 8
	sw	t6, 188(sp)                     # 4-byte Folded Spill
	slli	a3, a3, 10
	lui	t6, 524288
	addi	t6, t6, 1
	sw	t6, 68(sp)                      # 4-byte Folded Spill
	lui	t6, 1046528
	fmv.w.x	fs2, t6
	lw	t6, 216(sp)                     # 4-byte Folded Reload
	add	t0, t6, t0
	sw	t0, 252(sp)                     # 4-byte Folded Spill
	lw	t0, 216(sp)                     # 4-byte Folded Reload
	lw	t6, 376(sp)                     # 4-byte Folded Reload
	add	t6, t0, t6
	lw	t0, 216(sp)                     # 4-byte Folded Reload
	add	t0, t0, t3
	sw	t0, 180(sp)                     # 4-byte Folded Spill
	lw	t0, 216(sp)                     # 4-byte Folded Reload
	add	t0, t0, t5
	sw	t0, 176(sp)                     # 4-byte Folded Spill
	lw	t0, 216(sp)                     # 4-byte Folded Reload
	add	t0, t0, s3
	sw	t0, 172(sp)                     # 4-byte Folded Spill
	lw	t0, 216(sp)                     # 4-byte Folded Reload
	add	t4, t0, t4
	lw	t0, 216(sp)                     # 4-byte Folded Reload
	add	t0, t0, s5
	sw	t0, 164(sp)                     # 4-byte Folded Spill
	lw	t0, 216(sp)                     # 4-byte Folded Reload
	add	t0, t0, s6
	sw	t0, 160(sp)                     # 4-byte Folded Spill
	lw	t0, 216(sp)                     # 4-byte Folded Reload
	add	t0, t0, s7
	sw	t0, 156(sp)                     # 4-byte Folded Spill
	lw	t0, 216(sp)                     # 4-byte Folded Reload
	add	t0, t0, s8
	sw	t0, 152(sp)                     # 4-byte Folded Spill
	lw	t3, 248(sp)                     # 4-byte Folded Reload
	lw	t0, 216(sp)                     # 4-byte Folded Reload
	add	t0, t0, s9
	sw	t0, 148(sp)                     # 4-byte Folded Spill
	lw	s9, 216(sp)                     # 4-byte Folded Reload
	add	s10, s9, s10
	sw	s10, 144(sp)                    # 4-byte Folded Spill
	lw	s10, 64(sp)                     # 4-byte Folded Reload
	add	s11, s9, s11
	sw	s11, 140(sp)                    # 4-byte Folded Spill
	add	a1, s9, a1
	sw	a1, 136(sp)                     # 4-byte Folded Spill
	add	a4, s9, a4
	sw	a4, 132(sp)                     # 4-byte Folded Spill
	add	s0, s9, s0
	sw	s0, 128(sp)                     # 4-byte Folded Spill
	add	a6, s9, a6
	sw	a6, 124(sp)                     # 4-byte Folded Spill
	add	t1, s9, t1
	sw	t1, 120(sp)                     # 4-byte Folded Spill
	add	a2, s9, a2
	sw	a2, 116(sp)                     # 4-byte Folded Spill
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	add	a3, a1, a3
	addi	a1, a7, 964
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 1028
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 1092
	sw	a1, 232(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 64
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	addi	a0, a3, 536
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 512
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	andi	a0, t3, -4
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	slli	s2, s1, 6
	slli	a6, s1, 1
	lw	a0, 208(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 128
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	ra, 256(sp)                     # 4-byte Folded Spill
	addi	a1, ra, 64
	mv	ra, t3
	sw	a1, 228(sp)                     # 4-byte Folded Spill
	addi	a1, t4, 16
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	addi	a1, t4, 32
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	addi	a1, t4, 48
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	addi	a1, t4, 64
	sw	a1, 84(sp)                      # 4-byte Folded Spill
	addi	a1, t4, 80
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	addi	a1, t4, 96
	sw	a1, 76(sp)                      # 4-byte Folded Spill
	sw	t4, 168(sp)                     # 4-byte Folded Spill
	addi	a1, t4, 112
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	sw	t2, 60(sp)                      # 4-byte Folded Spill
	addi	a1, t2, 1152
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	addi	a1, a5, 576
	sw	a1, 224(sp)                     # 4-byte Folded Spill
	sw	a5, 56(sp)                      # 4-byte Folded Spill
	addi	a1, a5, 640
	sw	a1, 220(sp)                     # 4-byte Folded Spill
	sw	a0, 4(sp)                       # 4-byte Folded Spill
	slli	a0, a0, 4
	sw	a0, 372(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 16
	sw	a0, 236(sp)                     # 4-byte Folded Spill
	lw	s8, 32(sp)                      # 4-byte Folded Reload
	lw	s11, 244(sp)                    # 4-byte Folded Reload
	sw	t6, 184(sp)                     # 4-byte Folded Spill
	sw	s2, 368(sp)                     # 4-byte Folded Spill
	sw	a6, 40(sp)                      # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
.LBB0_13:                               # %join_stub188
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	addi	s8, s8, 16
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_22 Depth 2
                                        #     Child Loop BB0_61 Depth 2
                                        #     Child Loop BB0_80 Depth 2
                                        #     Child Loop BB0_93 Depth 2
                                        #     Child Loop BB0_98 Depth 2
                                        #     Child Loop BB0_101 Depth 2
                                        #     Child Loop BB0_104 Depth 2
                                        #     Child Loop BB0_106 Depth 2
                                        #     Child Loop BB0_110 Depth 2
                                        #     Child Loop BB0_112 Depth 2
	li	a0, 128
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 236(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	blt	s8, a0, .LBB0_17
	j	.LBB0_113
.LBB0_17:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 324(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, s11, a0
	#NO_APP
	#APP
	csrr	a0, 3287
	#NO_APP
	slli	a0, a0, 7
	add	a0, a0, s8
	lw	t6, 252(sp)                     # 4-byte Folded Reload
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	lw	a2, 24(sp)                      # 4-byte Folded Reload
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
	.insn r 11, 4, 0, zero, s11, s10
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	t4, ng
	#NO_APP
	srli	s6, a0, 1
	sw	s6, 332(sp)                     # 4-byte Folded Spill
	slli	a1, a0, 1
	lw	a2, 252(sp)                     # 4-byte Folded Reload
	sub	a2, a2, t4
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	sub	a3, a3, t4
	lw	a4, 164(sp)                     # 4-byte Folded Reload
	sub	a5, a4, t4
	lw	a4, 160(sp)                     # 4-byte Folded Reload
	sub	a6, a4, t4
	lw	a4, 156(sp)                     # 4-byte Folded Reload
	sub	a7, a4, t4
	lw	a4, 152(sp)                     # 4-byte Folded Reload
	sub	a4, a4, t4
	sw	a4, 364(sp)                     # 4-byte Folded Spill
	andi	ra, a0, 1
	andi	t0, a1, 2
	slli	s6, s6, 7
	lui	s11, 2048
	or	a1, a2, s11
	or	a0, a3, s11
	or	t2, a5, s11
	or	t3, a6, s11
	or	s5, a7, s11
	slli	a4, t0, 1
	lw	a6, 168(sp)                     # 4-byte Folded Reload
	add	a7, a6, s6
	lw	t0, 96(sp)                      # 4-byte Folded Reload
	add	t1, t0, s6
	lw	t5, 92(sp)                      # 4-byte Folded Reload
	add	t6, t5, s6
	sw	s8, 376(sp)                     # 4-byte Folded Spill
	lw	s8, 88(sp)                      # 4-byte Folded Reload
	add	a2, s8, s6
	or	a5, s6, a4
	add	s2, a7, a4
	sw	s2, 264(sp)                     # 4-byte Folded Spill
	addi	s0, a5, 8
	addi	a7, a5, 256
	addi	a3, a5, 264
	add	s3, a6, s0
	sw	s3, 260(sp)                     # 4-byte Folded Spill
	add	a5, a6, a7
	add	a6, a6, a3
	flw	fs8, 0(s2)
	flw	fs9, 0(s3)
	flw	fs10, 0(a5)
	flw	fs11, 0(a6)
	add	t1, t1, a4
	add	s2, t0, s0
	sw	s2, 272(sp)                     # 4-byte Folded Spill
	add	s3, t0, a7
	sw	s3, 268(sp)                     # 4-byte Folded Spill
	add	t0, t0, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	s7, 240(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	flw	fs8, 0(t1)
	flw	fs9, 0(s2)
	flw	fs10, 0(s3)
	flw	fs11, 0(t0)
	add	s3, t6, a4
	sw	s3, 284(sp)                     # 4-byte Folded Spill
	add	t6, t5, s0
	add	s2, t5, a7
	sw	s2, 280(sp)                     # 4-byte Folded Spill
	add	t5, t5, a3
	sw	t5, 276(sp)                     # 4-byte Folded Spill
	mv	a1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	flw	fs8, 0(s3)
	flw	fs9, 0(t6)
	flw	fs10, 0(s2)
	flw	fs11, 0(t5)
	add	a2, a2, a4
	sw	a2, 300(sp)                     # 4-byte Folded Spill
	add	a0, s8, s0
	sw	a0, 296(sp)                     # 4-byte Folded Spill
	add	t5, s8, a7
	sw	t5, 292(sp)                     # 4-byte Folded Spill
	add	s2, s8, a3
	sw	s2, 288(sp)                     # 4-byte Folded Spill
	lw	s8, 376(sp)                     # 4-byte Folded Reload
	mv	a1, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	flw	fs8, 0(a2)
	flw	fs9, 0(a0)
	flw	fs10, 0(t5)
	flw	fs11, 0(s2)
	lw	a0, 364(sp)                     # 4-byte Folded Reload
	or	s3, a0, s11
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	add	a1, a0, s6
	add	t2, a1, a4
	sw	t2, 304(sp)                     # 4-byte Folded Spill
	add	a2, a0, s0
	sw	a2, 364(sp)                     # 4-byte Folded Spill
	mv	a1, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	flw	fs8, 0(t2)
	flw	fs9, 0(a2)
	add	a1, a0, a7
	sw	a1, 360(sp)                     # 4-byte Folded Spill
	flw	fs10, 0(a1)
	add	a0, a0, a3
	sw	a0, 356(sp)                     # 4-byte Folded Spill
	flw	fs11, 0(a0)
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t4
	or	a2, a1, s11
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	add	a1, a0, s6
	add	t3, a1, a4
	sw	t3, 352(sp)                     # 4-byte Folded Spill
	mv	a1, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	flw	fs8, 0(t3)
	add	a1, a0, s0
	sw	a1, 348(sp)                     # 4-byte Folded Spill
	flw	fs9, 0(a1)
	add	a1, a0, a7
	sw	a1, 344(sp)                     # 4-byte Folded Spill
	flw	fs10, 0(a1)
	add	a0, a0, a3
	sw	a0, 340(sp)                     # 4-byte Folded Spill
	flw	fs11, 0(a0)
	lw	a0, 144(sp)                     # 4-byte Folded Reload
	sub	a0, a0, t4
	or	a0, a0, s11
	lw	t3, 76(sp)                      # 4-byte Folded Reload
	add	a1, t3, s6
	lw	t5, 72(sp)                      # 4-byte Folded Reload
	add	s6, t5, s6
	add	s5, a1, a4
	sw	s5, 336(sp)                     # 4-byte Folded Spill
	mv	a1, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	flw	fs8, 0(s5)
	add	a1, t3, s0
	sw	a1, 320(sp)                     # 4-byte Folded Spill
	flw	fs9, 0(a1)
	add	a1, t3, a7
	sw	a1, 308(sp)                     # 4-byte Folded Spill
	flw	fs10, 0(a1)
	add	s5, t3, a3
	flw	fs11, 0(s5)
	sw	a4, 312(sp)                     # 4-byte Folded Spill
	add	s6, s6, a4
	add	s0, t5, s0
	add	s2, t5, a7
	add	t5, t5, a3
	mv	a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	flw	fs8, 0(s6)
	flw	fs9, 0(s0)
	flw	fs10, 0(s2)
	flw	fs11, 0(t5)
	lw	t3, 332(sp)                     # 4-byte Folded Reload
	slli	t3, t3, 6
	sw	ra, 316(sp)                     # 4-byte Folded Spill
	slli	t2, ra, 2
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	add	a1, a1, t3
	add	a2, a1, t2
	mv	a1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	fsw	ft0, 0(a2)
	fsw	ft2, 8(a2)
	fsw	ft4, 16(a2)
	fsw	ft6, 24(a2)
	fsw	ft1, 128(a2)
	fsw	ft3, 136(a2)
	fsw	ft5, 144(a2)
	fsw	ft7, 152(a2)
	lw	a0, 264(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a0)
	flw	fs10, 0(a5)
	flw	fs11, 0(a6)
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	sub	a0, a0, t4
	or	a1, a0, s11
	fmv.s	ft0, fs0
	fmv.s	ft1, fs0
	fmv.s	ft2, fs0
	fmv.s	ft3, fs0
	fmv.s	ft4, fs0
	fmv.s	ft5, fs0
	fmv.s	ft6, fs0
	fmv.s	ft7, fs0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	flw	fs8, 0(t1)
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a0)
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a0)
	flw	fs11, 0(t0)
	lw	a0, 140(sp)                     # 4-byte Folded Reload
	sub	a0, a0, t4
	or	a1, a0, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a0, 284(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	flw	fs9, 0(t6)
	lw	a0, 280(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a0)
	lw	a0, 276(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a0)
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	sub	a0, a0, t4
	or	a1, a0, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a0, 300(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 296(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a0)
	lw	a0, 292(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a0)
	lw	a0, 288(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a0)
	lw	a0, 132(sp)                     # 4-byte Folded Reload
	sub	a0, a0, t4
	or	a1, a0, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a0, 304(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	sltiu	a0, s8, 128
	lw	a1, 364(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 360(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	lw	a1, 356(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a1)
.Lpcrel_hi0:
	auipc	a2, %pcrel_hi(.LCPI0_0)
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t4
	or	a1, a1, s11
.Lpcrel_hi1:
	auipc	a3, %pcrel_hi(.LCPI0_1)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a1, 352(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
.Lpcrel_hi2:
	auipc	a1, %pcrel_hi(.LCPI0_2)
	sw	a1, 364(sp)                     # 4-byte Folded Spill
	lw	a1, 348(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 344(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	lw	a1, 340(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a1)
.Lpcrel_hi3:
	auipc	a1, %pcrel_hi(.LCPI0_3)
	sw	a1, 360(sp)                     # 4-byte Folded Spill
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t4
	or	a1, a1, s11
.Lpcrel_hi4:
	auipc	a4, %pcrel_hi(.LCPI0_4)
	sw	a4, 356(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a1, 336(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
.Lpcrel_hi5:
	auipc	a1, %pcrel_hi(.LCPI0_5)
	sw	a1, 352(sp)                     # 4-byte Folded Spill
	lw	a1, 320(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 308(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	flw	fs11, 0(s5)
.Lpcrel_hi6:
	auipc	a1, %pcrel_hi(.LCPI0_6)
	sw	a1, 348(sp)                     # 4-byte Folded Spill
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	sub	a1, a1, t4
	or	a1, a1, s11
.Lpcrel_hi7:
	auipc	a4, %pcrel_hi(.LCPI0_7)
	sw	a4, 344(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	flw	fs8, 0(s6)
.Lpcrel_hi8:
	auipc	a1, %pcrel_hi(.LCPI0_8)
	sw	a1, 340(sp)                     # 4-byte Folded Spill
	flw	fs9, 0(s0)
	flw	fs10, 0(s2)
	flw	fs11, 0(t5)
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	sw	t4, 320(sp)                     # 4-byte Folded Spill
	sub	a1, a1, t4
	or	a1, a1, s11
	lw	a4, 200(sp)                     # 4-byte Folded Reload
	sw	t3, 304(sp)                     # 4-byte Folded Spill
	add	a4, a4, t3
	sw	t2, 308(sp)                     # 4-byte Folded Spill
	add	a4, a4, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	fsw	ft0, 0(a4)
	fsw	ft2, 8(a4)
	fsw	ft4, 16(a4)
	fsw	ft6, 24(a4)
	fsw	ft1, 128(a4)
	fsw	ft3, 136(a4)
	fsw	ft5, 144(a4)
	fsw	ft7, 152(a4)
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	s6, 328(sp)                     # 4-byte Folded Reload
	vx_split_n	a4, s6
.Lpcrel_hi9:
	auipc	a1, %pcrel_hi(.LCPI0_9)
	sw	a1, 336(sp)                     # 4-byte Folded Spill
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_10)
	lui	a1, 260096
	fmv.w.x	fa5, a1
	lui	a1, 520192
	fmv.w.x	fa4, a1
	beqz	s6, .LBB0_71
# %bb.20:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a4, 300(sp)                     # 4-byte Folded Spill
	addi	a7, s8, 2
	addi	t4, s8, 3
	addi	t5, s8, 4
	addi	t6, s8, 5
	addi	s11, s8, 6
	addi	ra, s8, 7
	addi	s0, s8, 8
	addi	s2, s8, 9
	addi	s9, s8, 10
	addi	s3, s8, 11
	mv	a4, s8
	addi	s8, s8, 12
	addi	s10, a4, 13
	addi	a6, a4, 14
	addi	a4, a4, 15
	csrr	a5, tmask
	lw	t0, 60(sp)                      # 4-byte Folded Reload
	lw	s5, 52(sp)                      # 4-byte Folded Reload
	lw	s6, 248(sp)                     # 4-byte Folded Reload
	j	.LBB0_22
.LBB0_21:                               # %join_stub196
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa3, fa2, fa3
	vx_join	t1
	fmax.s	fa3, fa3, fa1
	add	s6, s6, s1
	lw	a1, 368(sp)                     # 4-byte Folded Reload
	add	t0, t0, a1
	fsw	fa3, 0(s5)
	add	s5, s5, s4
	sltiu	t1, s6, 16
	xori	t1, t1, 1
	vx_pred_n	t1, a5
	bnez	t1, .LBB0_54
.LBB0_22:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s7, 372(sp)                     # 4-byte Folded Reload
	add	s7, s7, s6
	lw	a1, 376(sp)                     # 4-byte Folded Reload
	slt	t1, s7, a1
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa3, fs2
	beqz	t2, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -60(t0)
	fmul.s	fa3, fa3, fs1
.LBB0_24:                               # %join_stub211
                                        #   in Loop: Header=BB0_22 Depth=2
	vx_join	t1
	lw	a1, 376(sp)                     # 4-byte Folded Reload
	slt	t1, a1, s7
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa1, fs2
	beqz	t2, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa2, -56(t0)
	fmul.s	fa1, fa2, fs1
.LBB0_26:                               # %join_stub210
                                        #   in Loop: Header=BB0_22 Depth=2
	vx_join	t1
	slt	t1, s7, a7
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa2, fs2
	beqz	t2, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa2, -52(t0)
	fmul.s	fa2, fa2, fs1
.LBB0_28:                               # %join_stub209
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	t1
	slt	t1, s7, t4
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa3, fs2
	beqz	t2, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -48(t0)
	fmul.s	fa3, fa3, fs1
.LBB0_30:                               # %join_stub208
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	slt	t1, s7, t5
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa2, fs2
	beqz	t2, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa2, -44(t0)
	fmul.s	fa2, fa2, fs1
.LBB0_32:                               # %join_stub207
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	slt	t1, s7, t6
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa3, fs2
	beqz	t2, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -40(t0)
	fmul.s	fa3, fa3, fs1
.LBB0_34:                               # %join_stub206
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	slt	t1, s7, s11
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa2, fs2
	beqz	t2, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa2, -36(t0)
	fmul.s	fa2, fa2, fs1
.LBB0_36:                               # %join_stub205
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	slt	t1, s7, ra
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa3, fs2
	beqz	t2, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -32(t0)
	fmul.s	fa3, fa3, fs1
.LBB0_38:                               # %join_stub204
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	slt	t1, s7, s0
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa2, fs2
	beqz	t2, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa2, -28(t0)
	fmul.s	fa2, fa2, fs1
.LBB0_40:                               # %join_stub203
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	slt	t1, s7, s2
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa3, fs2
	beqz	t2, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -24(t0)
	fmul.s	fa3, fa3, fs1
.LBB0_42:                               # %join_stub202
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa1, fa1, fa2
	vx_join	t1
	slt	t1, s7, s9
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa2, fs2
	beqz	t2, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa2, -20(t0)
	fmul.s	fa2, fa2, fs1
.LBB0_44:                               # %join_stub201
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa1, fa1, fa3
	vx_join	t1
	slt	t1, s7, s3
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa3, fs2
	beqz	t2, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -16(t0)
	fmul.s	fa3, fa3, fs1
.LBB0_46:                               # %join_stub200
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa1, fa2
	vx_join	t1
	slt	t1, s7, s8
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa1, fs2
	beqz	t2, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa1, -12(t0)
	fmul.s	fa1, fa1, fs1
.LBB0_48:                               # %join_stub199
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa3, fa2, fa3
	vx_join	t1
	slt	t1, s7, s10
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.s	fa2, fs2
	beqz	t2, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa2, -8(t0)
	fmul.s	fa2, fa2, fs1
.LBB0_50:                               # %join_stub198
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa1, fa3, fa1
	vx_join	t1
	slt	t1, s7, a6
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	lui	a1, 1046528
	fmv.w.x	fa3, a1
	beqz	t2, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa3, -4(t0)
	fmul.s	fa3, fa3, fs1
.LBB0_52:                               # %join_stub197
                                        #   in Loop: Header=BB0_22 Depth=2
	fmax.s	fa2, fa1, fa2
	vx_join	t1
	slt	t1, s7, a4
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	fmv.w.x	fa1, a1
	beqz	t2, .LBB0_21
# %bb.53:                               #   in Loop: Header=BB0_22 Depth=2
	flw	fa1, 0(t0)
	fmul.s	fa1, fa1, fs1
	j	.LBB0_21
.LBB0_54:                               #   in Loop: Header=BB0_14 Depth=1
	lw	s10, 64(sp)                     # 4-byte Folded Reload
	lw	s7, 240(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	csrr	a4, tmask
	lw	a5, 256(sp)                     # 4-byte Folded Reload
	lw	a6, 48(sp)                      # 4-byte Folded Reload
	lw	ra, 248(sp)                     # 4-byte Folded Reload
	mv	a7, ra
	lw	s9, 216(sp)                     # 4-byte Folded Reload
	lw	s11, 244(sp)                    # 4-byte Folded Reload
	lw	s6, 328(sp)                     # 4-byte Folded Reload
	lw	s3, 208(sp)                     # 4-byte Folded Reload
	lw	s5, 184(sp)                     # 4-byte Folded Reload
	lui	a1, 522240
	lw	s8, 376(sp)                     # 4-byte Folded Reload
	j	.LBB0_61
.LBB0_55:                               #   in Loop: Header=BB0_61 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	t1, 360(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(t1)
	lw	t1, 356(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(t1)
	lw	t1, 352(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(t1)
	lw	t1, 348(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(t1)
	fcvt.w.s	s0, fa1, rtz
	fcvt.s.w	fa1, s0
	fmadd.s	fa3, fa1, fa0, fa3
	lw	t1, 344(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(t1)
	fmadd.s	fa3, fa1, ft0, fa3
	lw	t1, 340(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t1)
	lw	t1, 336(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(t1)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	t6
	slti	t1, s0, 128
	xori	t1, t1, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	t6, t1
	beqz	t1, .LBB0_66
# %bb.56:                               #   in Loop: Header=BB0_61 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_57:                               # %join_stub181
                                        #   in Loop: Header=BB0_61 Depth=2
	vx_join	t6
.LBB0_58:                               # %join_stub182
                                        #   in Loop: Header=BB0_61 Depth=2
	vx_join	t5
.LBB0_59:                               # %join_stub183
                                        #   in Loop: Header=BB0_61 Depth=2
	vx_join	t4
	fmv.s	fa3, fa2
.LBB0_60:                               # %join_stub195
                                        #   in Loop: Header=BB0_61 Depth=2
	vx_join	t0
	fsw	fa3, 0(a6)
	add	a7, a7, s1
	add	a6, a6, s4
	add	a5, a5, s4
	sltiu	t0, a7, 16
	xori	t0, t0, 1
	vx_pred_n	t0, a4
	bnez	t0, .LBB0_70
.LBB0_61:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa3, 0(a5)
	flw	fa2, -64(a6)
	fmax.s	fa2, fa3, fa2
	fsub.s	fa3, fa3, fa2
	feq.s	t0, fa3, fa3
	xori	t1, t0, 1
	vx_split	t0, t1
	bnez	t1, .LBB0_60
# %bb.62:                               #   in Loop: Header=BB0_61 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	t1, fa2, fa3
	vx_split	t4, t1
	fmv.w.x	fa2, a1
	bnez	t1, .LBB0_59
# %bb.63:                               #   in Loop: Header=BB0_61 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	t1, fa3, fa2
	vx_split	t5, t1
	fmv.w.x	fa2, zero
	bnez	t1, .LBB0_58
# %bb.64:                               #   in Loop: Header=BB0_61 Depth=2
	lw	t1, 364(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(t1)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	t1, fa0, fa1
	lui	t2, 258048
	fmv.w.x	fa2, t2
	xor	t1, t1, zero
	snez	t1, t1
	vx_split	t6, t1
	fmv.s	fa0, fa2
	bnez	t1, .LBB0_55
# %bb.65:                               #   in Loop: Header=BB0_61 Depth=2
	lui	t1, 782336
	fmv.w.x	fa0, t1
	j	.LBB0_55
.LBB0_66:                               #   in Loop: Header=BB0_61 Depth=2
	slti	t2, s0, -126
	slli	t1, s0, 23
	vx_split_n	s0, t2
	beqz	t2, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_61 Depth=2
	lui	t2, 309248
	add	t1, t1, t2
	fmv.w.x	fa2, t1
	fmul.s	fa3, fa3, fa2
	lui	t1, 210944
	fmv.w.x	fa2, t1
	fmul.s	fa2, fa3, fa2
	j	.LBB0_69
.LBB0_68:                               #   in Loop: Header=BB0_61 Depth=2
	lui	t2, 260096
	add	t1, t1, t2
	fmv.w.x	fa2, t1
	fmul.s	fa2, fa3, fa2
.LBB0_69:                               # %join_stub180
                                        #   in Loop: Header=BB0_61 Depth=2
	vx_join	s0
	j	.LBB0_57
.LBB0_70:                               # %.loopexit22.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	a4, 300(sp)                     # 4-byte Folded Reload
	j	.LBB0_72
.LBB0_71:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	s11, 244(sp)                    # 4-byte Folded Reload
	lw	s3, 208(sp)                     # 4-byte Folded Reload
	lw	s5, 184(sp)                     # 4-byte Folded Reload
	lui	a1, 522240
	lw	ra, 248(sp)                     # 4-byte Folded Reload
.LBB0_72:                               # %join_stub212
                                        #   in Loop: Header=BB0_14 Depth=1
	fmv.w.x	fa3, a1
	lui	a1, 782336
	fmv.w.x	fa2, a1
	lui	a1, 258048
	fmv.w.x	fa1, a1
	vx_join	a4
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	sltiu	a4, ra, 256
	vx_split_n	a5, a4
	beqz	a4, .LBB0_91
# %bb.73:                               # %.preheader166
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a6, tmask
	lw	a7, 232(sp)                     # 4-byte Folded Reload
	mv	t0, ra
	j	.LBB0_80
.LBB0_74:                               #   in Loop: Header=BB0_80 Depth=2
	fadd.s	ft0, ft0, ft1
	lw	a1, 360(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi3)(a1)
	lw	a1, 356(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi4)(a1)
	lw	a1, 352(sp)                     # 4-byte Folded Reload
	flw	ft3, %pcrel_lo(.Lpcrel_hi5)(a1)
	lw	a1, 348(sp)                     # 4-byte Folded Reload
	flw	ft4, %pcrel_lo(.Lpcrel_hi6)(a1)
	fcvt.w.s	s2, ft0, rtz
	fcvt.s.w	ft0, s2
	fmadd.s	fa0, ft0, ft1, fa0
	lw	a1, 344(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(a1)
	fmadd.s	fa0, ft0, ft2, fa0
	lw	a1, 340(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi8)(a1)
	lw	a1, 336(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi9)(a1)
	fmadd.s	ft3, fa0, ft4, ft3
	fmadd.s	ft1, fa0, ft3, ft1
	fmadd.s	ft0, fa0, ft1, ft0
	fmadd.s	ft0, fa0, ft0, ft2
	flw	ft1, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	s0
	slti	t1, s2, 128
	xori	t1, t1, 1
	fmadd.s	ft0, fa0, ft0, ft1
	fmadd.s	ft0, fa0, ft0, fa1
	fmadd.s	ft0, fa0, ft0, fa5
	fmadd.s	fa0, fa0, ft0, fa5
	vx_split_n	s0, t1
	beqz	t1, .LBB0_87
# %bb.75:                               #   in Loop: Header=BB0_80 Depth=2
	fmul.s	fa0, fa0, fa4
	fadd.s	ft0, fa0, fa0
.LBB0_76:                               # %join_stub185
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	s0
.LBB0_77:                               # %join_stub186
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	t6
.LBB0_78:                               # %join_stub187
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	t5
	fmv.s	fa0, ft0
.LBB0_79:                               # %join_stub192
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	t4
	fsw	fa0, 0(a7)
	add	t0, t0, s1
	add	a7, a7, s4
	sltiu	t1, t0, 256
	xori	t1, t1, 1
	vx_pred_n	t1, a6
	bnez	t1, .LBB0_91
.LBB0_80:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	t1, t0, 15
	srli	t4, t0, 4
	or	t1, t1, s8
	lw	t2, 372(sp)                     # 4-byte Folded Reload
	or	t2, t4, t2
	slt	t1, t2, t1
	xori	t1, t1, 1
	and	t2, a0, t1
	vx_split_n	t1, t2
	lui	a1, 1046528
	fmv.w.x	fa0, a1
	beqz	t2, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_80 Depth=2
	flw	fa0, -1152(a7)
	fmul.s	fa0, fa0, fs1
.LBB0_82:                               # %join_stub193
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	t1
	slli	t4, t4, 2
	add	t1, s3, t4
	add	t4, s5, t4
	flw	ft0, 0(t1)
	flw	ft1, 0(t4)
	fmax.s	ft0, ft0, ft1
	fsub.s	fa0, fa0, ft0
	feq.s	t1, fa0, fa0
	xori	t1, t1, 1
	vx_split	t4, t1
	bnez	t1, .LBB0_79
# %bb.83:                               #   in Loop: Header=BB0_80 Depth=2
	flw	ft0, %pcrel_lo(.Lpcrel_hi0)(a2)
	flt.s	t1, ft0, fa0
	vx_split	t5, t1
	fmv.s	ft0, fa3
	bnez	t1, .LBB0_78
# %bb.84:                               #   in Loop: Header=BB0_80 Depth=2
	flw	ft0, %pcrel_lo(.Lpcrel_hi1)(a3)
	flt.s	t1, fa0, ft0
	vx_split	t6, t1
	fmv.s	ft0, fs0
	bnez	t1, .LBB0_77
# %bb.85:                               #   in Loop: Header=BB0_80 Depth=2
	lw	a1, 364(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi2)(a1)
	fmul.s	ft0, fa0, ft0
	fmv.w.x	ft1, zero
	fle.s	t1, ft1, ft0
	xor	t1, t1, zero
	snez	t1, t1
	vx_split	s0, t1
	fmv.s	ft1, fa1
	bnez	t1, .LBB0_74
# %bb.86:                               #   in Loop: Header=BB0_80 Depth=2
	fmv.s	ft1, fa2
	j	.LBB0_74
.LBB0_87:                               #   in Loop: Header=BB0_80 Depth=2
	slti	t2, s2, -126
	slli	t1, s2, 23
	vx_split_n	s2, t2
	beqz	t2, .LBB0_89
# %bb.88:                               #   in Loop: Header=BB0_80 Depth=2
	lui	a1, 309248
	add	t1, t1, a1
	fmv.w.x	ft0, t1
	fmul.s	fa0, fa0, ft0
	lui	a1, 210944
	fmv.w.x	ft0, a1
	fmul.s	ft0, fa0, ft0
	j	.LBB0_90
.LBB0_89:                               #   in Loop: Header=BB0_80 Depth=2
	lui	a1, 260096
	add	t1, t1, a1
	fmv.w.x	ft0, t1
	fmul.s	ft0, fa0, ft0
.LBB0_90:                               # %join_stub184
                                        #   in Loop: Header=BB0_80 Depth=2
	vx_join	s2
	j	.LBB0_76
.LBB0_91:                               # %join_stub194
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a5
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	vx_split_n	a0, s6
	lw	s2, 368(sp)                     # 4-byte Folded Reload
	beqz	s6, .LBB0_94
# %bb.92:                               # %.preheader19.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	lw	a3, 56(sp)                      # 4-byte Folded Reload
	mv	a5, ra
.LBB0_93:                               # %.preheader19
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -60(a2)
	flw	fa4, -56(a2)
	flw	fa3, -52(a2)
	flw	fa2, -48(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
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
	add	a5, a5, s1
	add	a2, a2, s2
	sltiu	a6, a5, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a6, a1
	bnez	a6, .LBB0_93
.LBB0_94:                               # %join_stub191
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a0, 324(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_96
# %bb.95:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, s11, a0
	#NO_APP
	#APP
	csrr	a0, 3288
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 6
	slli	a1, a1, 7
	add	a1, a1, s8
	lw	t6, 252(sp)                     # 4-byte Folded Reload
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_96:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s11, s10
	#NO_APP
	vx_split_n	s0, a4
	beqz	a4, .LBB0_100
# %bb.97:                               # %.preheader17.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	s2, tmask
	lw	s3, 232(sp)                     # 4-byte Folded Reload
	lw	s5, 44(sp)                      # 4-byte Folded Reload
	mv	s11, ra
	mv	s6, ra
	lw	s8, 40(sp)                      # 4-byte Folded Reload
.LBB0_98:                               # %.preheader17
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s3)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s6, s6, s1
	add	s3, s3, s4
	sh	a0, 0(s5)
	add	s5, s5, s8
	sltiu	a0, s6, 256
	vx_pred	a0, s2
	bnez	a0, .LBB0_98
# %bb.99:                               # %.loopexit18.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s8, 376(sp)                     # 4-byte Folded Reload
	mv	ra, s11
	lw	s11, 244(sp)                    # 4-byte Folded Reload
.LBB0_100:                              # %join_stub190
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	lw	a6, 332(sp)                     # 4-byte Folded Reload
	add	a1, a6, a1
	slli	a3, a6, 5
	lw	t1, 196(sp)                     # 4-byte Folded Reload
	lw	t0, 312(sp)                     # 4-byte Folded Reload
	add	a2, t1, t0
	lw	t6, 192(sp)                     # 4-byte Folded Reload
	add	a4, t6, t0
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	lw	a0, 304(sp)                     # 4-byte Folded Reload
	add	a5, a5, a0
	slli	a6, a6, 8
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	lw	a7, 320(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a7
	or	a7, a3, t0
	add	a2, a2, a3
	slli	a1, a1, 2
	add	a3, a4, a3
	lw	a4, 316(sp)                     # 4-byte Folded Reload
	add	a5, a5, a4
	lw	t0, 112(sp)                     # 4-byte Folded Reload
	add	t0, t0, a6
	lw	a4, 108(sp)                     # 4-byte Folded Reload
	add	a6, a4, a6
	lw	a4, 180(sp)                     # 4-byte Folded Reload
	add	a4, a4, a1
	addi	t2, a7, 8
	addi	t3, a7, 64
	addi	t4, a7, 72
	slli	t5, a5, 2
	lw	a1, 308(sp)                     # 4-byte Folded Reload
	add	a5, t0, a1
	add	a6, a6, a1
	add	a7, t1, t2
	add	t0, t1, t3
	add	t1, t1, t4
	add	t2, t6, t2
	add	t3, t6, t3
	add	t4, t6, t4
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	add	t5, t5, a1
	li	t6, -8
	lui	s3, 512
	li	s6, 56
.LBB0_101:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	a1, s9, t5
	add	s0, s9, a5
	flw	fs8, 0(a2)
	flw	fa5, 0(a4)
	flw	fa4, 8(a4)
	flw	fs9, 0(a7)
	flw	fs10, 0(t0)
	flw	fs11, 0(t1)
	flw	fa3, 0(a1)
	flw	fa2, -528(s0)
	flw	fa1, -520(s0)
	flw	fa0, -512(s0)
	fmul.s	ft0, fa3, fa5
	fmul.s	ft2, fa5, fa2
	fmul.s	ft4, fa5, fa1
	fmul.s	ft6, fa5, fa0
	flw	fa5, -24(s0)
	flw	fa3, -16(s0)
	flw	fa2, -8(s0)
	flw	fa1, 0(s0)
	fmul.s	ft1, fa5, fa4
	fmul.s	ft3, fa4, fa3
	fmul.s	ft5, fa4, fa2
	fmul.s	ft7, fa4, fa1
	or	a1, a0, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	flw	fs8, 0(a3)
	flw	fs9, 0(t2)
	flw	fs10, 0(t3)
	flw	fs11, 0(t4)
	addi	a1, a0, 16
	add	s0, s9, a6
	or	a1, a1, s3
	addi	t6, t6, 8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	fsw	ft0, -512(s0)
	fsw	ft2, -504(s0)
	fsw	ft4, -496(s0)
	fsw	ft6, -488(s0)
	fsw	ft1, 0(s0)
	fsw	ft3, 8(s0)
	fsw	ft5, 16(s0)
	fsw	ft7, 24(s0)
	addi	t5, t5, 32
	addi	a5, a5, 32
	addi	a0, a0, 256
	addi	a6, a6, 32
	bltu	t6, s6, .LBB0_101
# %bb.102:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	lw	a7, 328(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a7
	beqz	a7, .LBB0_107
# %bb.103:                              # %.preheader16.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 256(sp)                     # 4-byte Folded Reload
	lw	a3, 224(sp)                     # 4-byte Folded Reload
	mv	a4, ra
.LBB0_104:                              # %.preheader16
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, -1728(a3)
	add	a4, a4, s1
	add	a2, a2, s4
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_104
# %bb.105:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	csrr	a1, tmask
	lw	a2, 228(sp)                     # 4-byte Folded Reload
	lw	a3, 220(sp)                     # 4-byte Folded Reload
	mv	a4, ra
.LBB0_106:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -1728(a3)
	flw	fa4, 0(a2)
	flw	fa3, -640(a3)
	add	a4, a4, s1
	add	a2, a2, s4
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_106
	j	.LBB0_108
.LBB0_107:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
.LBB0_108:                              # %join_stub189
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	vx_split	a0, a7
	bnez	a7, .LBB0_109
	j	.LBB0_12
.LBB0_109:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 224(sp)                     # 4-byte Folded Reload
	lw	a3, 256(sp)                     # 4-byte Folded Reload
	mv	a4, ra
.LBB0_110:                              # %.preheader
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s4
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_110
# %bb.111:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s7, s10
	#NO_APP
	csrr	a1, tmask
	lw	a2, 220(sp)                     # 4-byte Folded Reload
	lw	a3, 228(sp)                     # 4-byte Folded Reload
	mv	a4, ra
.LBB0_112:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s4
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s4
	vx_pred	a5, a1
	bnez	a5, .LBB0_112
	j	.LBB0_13
.LBB0_113:
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_118
# %bb.114:
	#APP
	csrr	a3, 3288
	#NO_APP
	lw	a1, 4(sp)                       # 4-byte Folded Reload
	slli	a1, a1, 10
	lw	a2, 212(sp)                     # 4-byte Folded Reload
	lw	a4, 12(sp)                      # 4-byte Folded Reload
	add	a2, a4, a2
	add	a2, s9, a2
	slli	a3, a3, 6
	csrr	a4, tmask
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_116
.LBB0_115:                              # %join_stub
                                        #   in Loop: Header=BB0_116 Depth=1
	vx_join	a6
	add	ra, ra, s1
	add	a2, a2, s4
	sltiu	a5, ra, 1024
	xori	a5, a5, 1
	vx_pred_n	a5, a4
	bnez	a5, .LBB0_118
.LBB0_116:                              # =>This Inner Loop Header: Depth=1
	srli	a7, ra, 6
	andi	a5, ra, 63
	lw	a6, 372(sp)                     # 4-byte Folded Reload
	or	a6, a7, a6
	or	a5, a5, a3
	slti	a6, a6, 128
	slti	t0, a5, 64
	and	t0, a6, t0
	vx_split_n	a6, t0
	beqz	t0, .LBB0_115
# %bb.117:                              #   in Loop: Header=BB0_116 Depth=1
	flw	fa5, 0(a2)
	slli	a7, a7, 2
	lw	t0, 28(sp)                      # 4-byte Folded Reload
	lw	t0, 24(t0)
	andi	t1, ra, 960
	add	a7, t2, a7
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
	j	.LBB0_115
.LBB0_118:                              # %join_stub179
	vx_join	a0
	lw	ra, 572(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 576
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
