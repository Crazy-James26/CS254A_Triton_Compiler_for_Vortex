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
	sw	a0, 288(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t1, 24(a0)
	sw	a1, 284(sp)
	sw	a2, 280(sp)
	sw	a3, 276(sp)
	sw	t1, 272(sp)
	#APP
	csrr	a1, 3286
	#NO_APP
	sw	a1, 268(sp)
	#APP
	csrr	t2, 3287
	#NO_APP
	sw	t2, 264(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	sw	a0, 260(sp)
	#APP
	csrr	s0, 3283
	#NO_APP
	#APP
	csrr	s1, 3295
	#NO_APP
	#APP
	csrr	s5, 3282
	#NO_APP
	#APP
	csrr	s6, 3280
	#NO_APP
	#APP
	csrr	a2, 3281
	#NO_APP
	addi	t3, s6, 256
	slli	t0, a1, 4
	slli	a4, t3, 4
	sw	a2, 88(sp)                      # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	li	a1, 0
	slli	a2, t2, 7
	lui	a3, 524288
	add	a2, a2, t0
	addi	a3, a3, 1
	#APP
	.insn r 11, 6, 0, a3, t3, a3
	#NO_APP
	mv	t6, s1
	#APP
	.insn r4 43, 0, 0, t6, a4, a1, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	slli	a1, t2, 7
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	li	a3, 1
	#APP
	.insn r 11, 4, 0, zero, t3, s5
	#NO_APP
	slli	a1, s0, 2
	li	a2, 1023
	slli	t5, a3, 11
	sub	a2, a2, s0
	add	a3, a1, t5
	srli	a5, a2, 4
	add	a2, s1, a3
	slli	a5, a5, 6
	add	a6, a3, s1
	add	a5, a6, a5
	addi	a5, a5, 64
	csrr	a6, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	addi	a2, a2, 64
	xor	a7, a2, a5
	seqz	a7, a7
	vx_pred_n	a7, a6
	beqz	a7, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	add	a2, s1, a1
	li	a5, 3
	lui	a6, 1046528
	lui	a7, 2
	slli	a5, a5, 11
	addi	a7, a7, -1984
	add	a5, a2, a5
	add	t4, s1, a7
	sw	a5, 244(sp)                     # 4-byte Folded Spill
	sw	a6, 0(a5)
	add	a5, t4, a1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	sw	a5, 188(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	a6, t0, 16
	blez	a6, .LBB0_7
# %bb.5:
	sw	a3, 0(sp)                       # 4-byte Folded Spill
	slti	a7, a6, 128
	li	a5, 128
	czero.nez	a5, a5, a7
	czero.eqz	a6, a6, a7
	sw	t0, 24(sp)                      # 4-byte Folded Spill
	lw	a3, 88(sp)                      # 4-byte Folded Reload
	sw	t3, 196(sp)                     # 4-byte Folded Spill
	sw	t1, 16(sp)                      # 4-byte Folded Spill
	sw	t2, 12(sp)                      # 4-byte Folded Spill
	sw	t4, 4(sp)                       # 4-byte Folded Spill
	sw	t5, 256(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_8
# %bb.6:                                # %._crit_edge
	addi	a3, a4, 1
	sw	a3, 40(sp)                      # 4-byte Folded Spill
	slli	a0, a0, 6
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	addi	a4, a4, 2
	sw	a4, 36(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_7:
	slli	t3, a0, 6
	j	.LBB0_74
.LBB0_8:
	li	a7, 0
	lui	t0, 524288
	lui	t1, 2
	slli	t2, t2, 7
	addi	t0, t0, 2
	addi	t6, t1, -1920
	#APP
	.insn r 11, 6, 0, t0, t3, t0
	#NO_APP
	add	t6, s1, t6
	addi	a3, a4, 1
	sw	a3, 40(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a3, a7, t2
	#NO_APP
	slli	a3, a0, 6
	addi	a4, a4, 2
	addi	a0, t1, 1344
	add	a0, s1, a0
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a0
	sw	t2, 44(sp)                      # 4-byte Folded Spill
	sw	a3, 52(sp)                      # 4-byte Folded Spill
	sw	a4, 36(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a4, a3, t2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_9:
	sw	zero, 48(sp)                    # 4-byte Folded Spill
	or	a0, a6, a5
	sw	a0, 192(sp)                     # 4-byte Folded Spill
	lui	a0, 2
	slli	a6, s0, 3
	slli	a5, s0, 5
	slli	t0, s0, 28
	slli	a7, s0, 1
	fmv.w.x	fs0, zero
	lui	t1, 1046528
	lui	t2, 253952
	addi	t3, a0, 128
	andi	a6, a6, 96
	add	t4, s1, a5
	addi	t5, a0, 132
	addi	t6, a0, 136
	mv	a4, s0
	addi	s0, a0, 140
	addi	a3, a0, 144
	addi	s2, a0, 148
	addi	s3, a0, 152
	addi	s4, a0, 156
	addi	s7, a0, 768
	addi	s8, a0, 772
	addi	s9, a0, 776
	addi	s10, a0, 780
	addi	s11, a0, 784
	addi	ra, a0, 788
	fmv.w.x	fs1, t1
	addi	t1, a0, 792
	fmv.w.x	fs2, t2
	addi	t2, a0, 796
	srli	t0, t0, 30
	add	t3, s1, t3
	add	t5, t4, t5
	sw	t5, 84(sp)                      # 4-byte Folded Spill
	add	t6, t4, t6
	sw	t6, 80(sp)                      # 4-byte Folded Spill
	add	s0, t4, s0
	sw	s0, 76(sp)                      # 4-byte Folded Spill
	add	a3, t4, a3
	sw	a3, 72(sp)                      # 4-byte Folded Spill
	add	s2, t4, s2
	sw	s2, 68(sp)                      # 4-byte Folded Spill
	add	s3, t4, s3
	sw	s3, 64(sp)                      # 4-byte Folded Spill
	add	s4, t4, s4
	sw	s4, 60(sp)                      # 4-byte Folded Spill
	add	s7, t4, s7
	sw	s7, 184(sp)                     # 4-byte Folded Spill
	add	s8, t4, s8
	sw	s8, 180(sp)                     # 4-byte Folded Spill
	add	s9, t4, s9
	sw	s9, 176(sp)                     # 4-byte Folded Spill
	add	s10, t4, s10
	sw	s10, 172(sp)                    # 4-byte Folded Spill
	add	s11, t4, s11
	sw	s11, 168(sp)                    # 4-byte Folded Spill
	add	ra, t4, ra
	sw	ra, 164(sp)                     # 4-byte Folded Spill
	add	t1, t4, t1
	sw	t1, 160(sp)                     # 4-byte Folded Spill
	add	t2, t4, t2
	sw	t2, 156(sp)                     # 4-byte Folded Spill
	slli	t1, a6, 2
	add	t1, t3, t1
	sw	t1, 152(sp)                     # 4-byte Folded Spill
	add	a5, t3, a5
	sw	a5, 56(sp)                      # 4-byte Folded Spill
	slli	a5, t0, 10
	lw	a3, 256(sp)                     # 4-byte Folded Reload
	add	a3, a3, a5
	lui	t3, 3
	addi	a5, t3, -704
	slli	a6, a6, 1
	add	a7, a7, a5
	add	a6, s1, a6
	add	a5, a6, a5
	sw	a5, 148(sp)                     # 4-byte Folded Spill
	addi	a5, a0, -1920
	addi	a6, a0, 1344
	addi	t1, a0, 704
	addi	t2, a0, 640
	addi	a0, a0, 1280
	addi	t6, t3, -448
	srli	t3, a4, 3
	slli	t4, t3, 2
	lw	s3, 24(sp)                      # 4-byte Folded Reload
	add	t3, t3, s3
	sw	t3, 144(sp)                     # 4-byte Folded Spill
	li	t3, 127
	sub	t3, t3, a4
	lui	t5, 524288
	addi	t5, t5, 2
	sw	t5, 32(sp)                      # 4-byte Folded Spill
	lui	s0, 32769
	addi	s0, s0, -1
	lui	t5, 208896
	addi	ra, t5, 1
	lui	t5, 522240
	fmv.w.x	fs3, t5
	lui	t5, 782336
	fmv.w.x	fs4, t5
	add	a5, s1, a5
	sw	a5, 200(sp)                     # 4-byte Folded Spill
	add	a6, s1, a6
	sw	a6, 28(sp)                      # 4-byte Folded Spill
	add	t1, s1, t1
	add	s11, a2, a0
	add	t6, a2, t6
	sw	t6, 132(sp)                     # 4-byte Folded Spill
	add	s4, a2, t2
	slli	t0, t0, 9
	add	t2, s1, t2
	srli	a0, t3, 4
	add	t0, t0, s1
	slli	a2, a0, 6
	add	a2, a2, a1
	sw	t1, 140(sp)                     # 4-byte Folded Spill
	add	t1, t1, a1
	sw	t1, 240(sp)                     # 4-byte Folded Spill
	add	a1, t2, a1
	add	t4, t2, t4
	sw	t4, 124(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 5
	add	a0, a7, a0
	add	a7, s1, a7
	sw	a7, 120(sp)                     # 4-byte Folded Spill
	add	a2, t2, a2
	addi	a5, t2, 704
	sw	a5, 116(sp)                     # 4-byte Folded Spill
	addi	a5, t0, 256
	sw	a5, 112(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 128
	sw	a1, 236(sp)                     # 4-byte Folded Spill
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	add	a3, a3, s1
	addi	a3, a3, 512
	sw	a3, 108(sp)                     # 4-byte Folded Spill
	sw	s1, 8(sp)                       # 4-byte Folded Spill
	add	a0, a0, s1
	addi	s2, a2, 192
	addi	s8, a0, 32
	andi	a0, a4, 12
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	andi	a0, a4, 7
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	sw	a4, 20(sp)                      # 4-byte Folded Spill
	or	a6, a4, s3
	csrr	a0, tmask
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	lui	a7, 2048
	li	s10, 56
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	mv	t0, a2
	lw	a3, 196(sp)                     # 4-byte Folded Reload
	sw	s11, 136(sp)                    # 4-byte Folded Spill
	sw	s4, 128(sp)                     # 4-byte Folded Spill
	sw	a6, 96(sp)                      # 4-byte Folded Spill
	sw	ra, 256(sp)                     # 4-byte Folded Spill
.LBB0_10:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_14 Depth 2
                                        #     Child Loop BB0_52 Depth 2
                                        #     Child Loop BB0_66 Depth 2
                                        #     Child Loop BB0_71 Depth 2
	#APP
	.insn r 11, 4, 0, zero, a3, s5
	#NO_APP
	addi	t1, a2, 8
	sltu	a0, t1, a1
	vx_split_n	a1, a0
	beqz	a0, .LBB0_13
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a3, a0
	#NO_APP
	not	a0, a2
	slli	a0, a0, 7
	andi	a0, a0, 1024
	lw	t6, 200(sp)                     # 4-byte Folded Reload
	add	t6, t6, a0
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	add	a3, t1, a3
	lw	a4, 40(sp)                      # 4-byte Folded Reload
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a4, a5, a3
	#NO_APP
	lw	a4, 28(sp)                      # 4-byte Folded Reload
	add	a0, a4, a0
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a0
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	lw	a4, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a4, a0, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_13:                               # %join_stub161
                                        #   in Loop: Header=BB0_10 Depth=1
	slli	a0, t0, 31
	srli	a3, a0, 21
	vx_join	a1
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a5, ng
	#NO_APP
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	sw	a3, 224(sp)                     # 4-byte Folded Spill
	add	a1, a1, a3
	srli	s3, a0, 1
	slli	a4, a0, 1
	sw	a5, 220(sp)                     # 4-byte Folded Spill
	sub	a3, a1, a5
	slli	a1, a0, 2
	andi	a4, a4, 2
	sw	a4, 208(sp)                     # 4-byte Folded Spill
	slli	a4, s3, 7
	andi	a1, a1, 4
	sw	a1, 216(sp)                     # 4-byte Folded Spill
	or	a4, a4, a1
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	add	a4, a1, a4
	li	a5, -8
	fmv.s	ft0, fs0
	fmv.s	ft1, fs0
	fmv.s	ft2, fs0
	fmv.s	ft3, fs0
	fmv.s	ft4, fs0
	fmv.s	ft5, fs0
	fmv.s	ft6, fs0
	fmv.s	ft7, fs0
.LBB0_14:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a4)
	flw	fs9, -248(a4)
	flw	fs10, 0(a4)
	flw	fs11, 8(a4)
	or	a1, a3, a7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	a5, a5, 8
	addi	a3, a3, 16
	addi	a4, a4, 16
	bltu	a5, s10, .LBB0_14
# %bb.15:                               #   in Loop: Header=BB0_10 Depth=1
	andi	a0, a0, 1
	slli	a1, s3, 5
	lw	a3, 152(sp)                     # 4-byte Folded Reload
	add	a1, a3, a1
	slli	a0, a0, 2
	add	a0, a1, a0
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	slt	a1, a6, a2
	vx_split	a0, a1
	fmv.s	fa5, fs1
	bnez	a1, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	fmul.s	fa5, fa5, fs2
.LBB0_17:                               # %join_stub160
                                        #   in Loop: Header=BB0_10 Depth=1
	slli	a1, s3, 3
	sw	a1, 204(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a1, a2, a6
	vx_split_n	a0, a1
	fmv.s	fa3, fs1
	beqz	a1, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	fmul.s	fa3, fa4, fs2
.LBB0_19:                               # %join_stub159
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a0
	addi	a0, a2, 2
	slt	a1, a6, a0
	vx_split	a0, a1
	fmv.s	fa4, fs1
	bnez	a1, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	fmul.s	fa4, fa4, fs2
.LBB0_21:                               # %join_stub158
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, a2, 3
	slt	a1, a6, a0
	vx_split	a0, a1
	fmv.s	fa5, fs1
	bnez	a1, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	fmul.s	fa5, fa5, fs2
.LBB0_23:                               # %join_stub157
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, a2, 4
	slt	a1, a6, a0
	vx_split	a0, a1
	fmv.s	fa4, fs1
	bnez	a1, .LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	fmul.s	fa4, fa4, fs2
.LBB0_25:                               # %join_stub156
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, a2, 5
	slt	a1, a6, a0
	vx_split	a0, a1
	fmv.s	fa5, fs1
	bnez	a1, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	fmul.s	fa5, fa5, fs2
.LBB0_27:                               # %join_stub155
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, a2, 6
	slt	a1, a6, a0
	vx_split	a0, a1
	fmv.s	fa4, fs1
	bnez	a1, .LBB0_29
# %bb.28:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	fmul.s	fa4, fa4, fs2
.LBB0_29:                               # %join_stub154
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, a2, 7
	slt	a1, a6, a0
	vx_split	a0, a1
	fmv.s	fa3, fs1
	bnez	a1, .LBB0_31
# %bb.30:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a1)
	fmul.s	fa3, fa3, fs2
.LBB0_31:                               # %join_stub153
                                        #   in Loop: Header=BB0_10 Depth=1
	sw	t1, 228(sp)                     # 4-byte Folded Spill
	sw	t0, 232(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	vx_join	a0
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	s9, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a6, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a7, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	t0, %pcrel_hi(.LCPI0_5)
	fsw	fa5, 0(s4)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a3, 244(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a3)
	flw	fa4, 0(s4)
.Lpcrel_hi6:
	auipc	t1, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t2, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	t3, %pcrel_hi(.LCPI0_8)
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(s4)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	flw	fa4, 0(a3)
	flw	fa3, 0(s4)
.Lpcrel_hi9:
	auipc	a3, %pcrel_hi(.LCPI0_9)
	sw	a3, 252(sp)                     # 4-byte Folded Spill
.Lpcrel_hi10:
	auipc	a3, %pcrel_hi(.LCPI0_10)
	sw	a3, 248(sp)                     # 4-byte Folded Spill
	lui	a3, 260096
	fmv.w.x	fa5, a3
	fsub.s	fa3, fa4, fa3
	feq.s	a3, fa3, fa3
	xori	a3, a3, 1
	vx_split	t4, a3
	lui	a4, 520192
	fmv.w.x	fa4, a4
	bnez	a3, .LBB0_45
# %bb.32:                               #   in Loop: Header=BB0_10 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	a4, fa2, fa3
	vx_split	a3, a4
	lui	a5, 522240
	fmv.w.x	fa2, a5
	bnez	a4, .LBB0_44
# %bb.33:                               #   in Loop: Header=BB0_10 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a5, fa3, fa2
	vx_split	a4, a5
	fmv.w.x	fa2, zero
	bnez	a5, .LBB0_43
# %bb.34:                               #   in Loop: Header=BB0_10 Depth=1
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(s9)
	lui	a5, 258048
	fmv.w.x	fa2, a5
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	a5, fa0, fa1
	xor	a5, a5, zero
	snez	t5, a5
	vx_split	a5, t5
	fmv.s	fa0, fa2
	bnez	t5, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_10 Depth=1
	lui	t5, 782336
	fmv.w.x	fa0, t5
.LBB0_36:                               #   in Loop: Header=BB0_10 Depth=1
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(a6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(t0)
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(t1)
	fcvt.w.s	t5, fa1, rtz
	fcvt.s.w	fa1, t5
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(t2)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t3)
	lw	t6, 252(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(t6)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	lw	t6, 248(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t6)
	vx_join	a5
	slti	a5, t5, 128
	xori	t6, a5, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	a5, t6
	beqz	t6, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_10 Depth=1
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
	j	.LBB0_42
.LBB0_38:                               #   in Loop: Header=BB0_10 Depth=1
	slti	s1, t5, -126
	slli	t6, t5, 23
	vx_split_n	t5, s1
	beqz	s1, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_10 Depth=1
	lui	s1, 309248
	add	t6, t6, s1
	fmv.w.x	fa2, t6
	fmul.s	fa3, fa3, fa2
	lui	t6, 210944
	fmv.w.x	fa2, t6
	fmul.s	fa2, fa3, fa2
	j	.LBB0_41
.LBB0_40:                               #   in Loop: Header=BB0_10 Depth=1
	lui	s1, 260096
	add	t6, t6, s1
	fmv.w.x	fa2, t6
	fmul.s	fa2, fa3, fa2
.LBB0_41:                               # %join_stub
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	t5
.LBB0_42:                               # %join_stub140
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a5
.LBB0_43:                               # %join_stub141
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a4
.LBB0_44:                               # %join_stub142
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a3
	fmv.s	fa3, fa2
.LBB0_45:                               # %join_stub152
                                        #   in Loop: Header=BB0_10 Depth=1
	sw	s3, 212(sp)                     # 4-byte Folded Spill
	vx_join	t4
	lw	a3, 240(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a3, 100(sp)                     # 4-byte Folded Reload
	or	a2, a2, a3
	csrr	t4, tmask
	lw	t5, 144(sp)                     # 4-byte Folded Reload
	lw	t6, 124(sp)                     # 4-byte Folded Reload
	lw	ra, 236(sp)                     # 4-byte Folded Reload
	j	.LBB0_52
.LBB0_46:                               #   in Loop: Header=BB0_52 Depth=2
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi3)(a6)
	flw	ft0, %pcrel_lo(.Lpcrel_hi4)(a7)
	flw	ft1, %pcrel_lo(.Lpcrel_hi5)(t0)
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(t1)
	fcvt.w.s	s4, fa1, rtz
	fcvt.s.w	fa1, s4
	fmadd.s	fa3, fa1, fa0, fa3
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(t2)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t3)
	lw	s3, 252(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi9)(s3)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	lw	s3, 248(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(s3)
	vx_join	s1
	slti	s1, s4, 128
	xori	s7, s1, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	s1, s7
	beqz	s7, .LBB0_59
# %bb.47:                               #   in Loop: Header=BB0_52 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_48:                               # %join_stub144
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	s1
.LBB0_49:                               # %join_stub145
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	a5
.LBB0_50:                               # %join_stub146
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	a4
	fmv.s	fa3, fa2
.LBB0_51:                               # %join_stub150
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	a3
	fsw	fa3, 0(ra)
	addi	ra, ra, 64
	addi	t6, t6, 8
	addi	t5, t5, 2
	xor	a3, ra, s2
	seqz	a3, a3
	vx_pred_n	a3, t4
	bnez	a3, .LBB0_63
.LBB0_52:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a4, t5, a2
	vx_split	a3, a4
	fmv.s	fa3, fs1
	bnez	a4, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_52 Depth=2
	flw	fa3, -640(ra)
	fmul.s	fa3, fa3, fs2
.LBB0_54:                               # %join_stub151
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	a3
	flw	fa2, 0(t6)
	fsub.s	fa3, fa3, fa2
	feq.s	a3, fa3, fa3
	xori	a4, a3, 1
	vx_split	a3, a4
	bnez	a4, .LBB0_51
# %bb.55:                               #   in Loop: Header=BB0_52 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	flt.s	a5, fa2, fa3
	vx_split	a4, a5
	fmv.s	fa2, fs3
	bnez	a5, .LBB0_50
# %bb.56:                               #   in Loop: Header=BB0_52 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	s1, fa3, fa2
	vx_split	a5, s1
	fmv.s	fa2, fs0
	bnez	s1, .LBB0_49
# %bb.57:                               #   in Loop: Header=BB0_52 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(s9)
	fmul.s	fa1, fa3, fa2
	fle.s	s1, fs0, fa1
	lui	s4, 258048
	fmv.w.x	fa2, s4
	xor	s1, s1, zero
	snez	s4, s1
	vx_split	s1, s4
	fmv.s	fa0, fa2
	bnez	s4, .LBB0_46
# %bb.58:                               #   in Loop: Header=BB0_52 Depth=2
	fmv.s	fa0, fs4
	j	.LBB0_46
.LBB0_59:                               #   in Loop: Header=BB0_52 Depth=2
	mv	s3, s0
	mv	s0, a1
	mv	a1, t3
	mv	t3, t2
	mv	t2, t1
	mv	t1, t0
	mv	t0, a7
	mv	a7, a6
	mv	a6, s11
	mv	s11, s9
	slti	s9, s4, -126
	slli	s7, s4, 23
	vx_split_n	s4, s9
	beqz	s9, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_52 Depth=2
	lui	s9, 309248
	add	s7, s7, s9
	fmv.w.x	fa2, s7
	fmul.s	fa3, fa3, fa2
	lui	s7, 210944
	fmv.w.x	fa2, s7
	fmul.s	fa2, fa3, fa2
	j	.LBB0_62
.LBB0_61:                               #   in Loop: Header=BB0_52 Depth=2
	lui	s9, 260096
	add	s7, s7, s9
	fmv.w.x	fa2, s7
	fmul.s	fa2, fa3, fa2
.LBB0_62:                               # %join_stub143
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	s4
	mv	s9, s11
	mv	s11, a6
	mv	a6, a7
	mv	a7, t0
	mv	t0, t1
	mv	t1, t2
	mv	t2, t3
	mv	t3, a1
	mv	a1, s0
	mv	s0, s3
	j	.LBB0_48
.LBB0_63:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(s11)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	s1, tmask
	lw	s9, 236(sp)                     # 4-byte Folded Reload
	lw	s4, 120(sp)                     # 4-byte Folded Reload
	lw	ra, 256(sp)                     # 4-byte Folded Reload
	lui	a3, 817152
	j	.LBB0_66
.LBB0_64:                               #   in Loop: Header=BB0_66 Depth=2
	slli	a2, a1, 18
	srli	a2, a2, 31
	add	a1, a1, s0
	add	a1, a1, a2
	srli	a1, a1, 13
	or	a0, a1, a0
.LBB0_65:                               # %join_stub149
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s11
	sh	a0, 0(s4)
	addi	s4, s4, 32
	addi	s9, s9, 64
	xor	a0, s4, s8
	seqz	a0, a0
	vx_pred_n	a0, s1
	bnez	a0, .LBB0_70
.LBB0_66:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s9)
	fmv.x.w	a0, fa0
	slli	a1, a0, 1
	srli	a0, a0, 31
	srli	a1, a1, 1
	slli	a0, a0, 15
	add	a2, a1, a3
	srli	a2, a2, 24
	sltiu	a2, a2, 15
	vx_split	s11, a2
	bnez	a2, .LBB0_64
# %bb.67:                               #   in Loop: Header=BB0_66 Depth=2
	sltu	a1, a1, ra
	vx_split	s7, a1
	bnez	a1, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_66 Depth=2
	call	__truncsfhf2
	lui	a3, 817152
	lw	ra, 256(sp)                     # 4-byte Folded Reload
	fmv.x.w	a0, fa0
.LBB0_69:                               # %join_stub147
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	s7
	j	.LBB0_65
.LBB0_70:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a0, 104(sp)                     # 4-byte Folded Reload
	lw	a5, 212(sp)                     # 4-byte Folded Reload
	add	a0, a5, a0
	lw	a3, 208(sp)                     # 4-byte Folded Reload
	slli	a1, a3, 1
	lw	a4, 204(sp)                     # 4-byte Folded Reload
	or	a2, a4, a3
	add	a3, a4, a3
	slli	a4, a4, 1
	slli	a5, a5, 8
	lw	a6, 116(sp)                     # 4-byte Folded Reload
	lw	a7, 224(sp)                     # 4-byte Folded Reload
	add	a6, a6, a7
	lw	t2, 148(sp)                     # 4-byte Folded Reload
	add	a1, t2, a1
	slli	a7, a2, 1
	slli	t0, a3, 1
	slli	t1, a0, 2
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	sub	a0, a6, a0
	lw	a2, 216(sp)                     # 4-byte Folded Reload
	or	a6, a5, a2
	add	a2, a1, a4
	add	a3, t2, a7
	add	a4, t0, t2
	lw	a5, 140(sp)                     # 4-byte Folded Reload
	add	a5, a5, t1
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	add	a6, a1, a6
	li	a7, -8
	lui	t0, 256
.LBB0_71:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(a5)
	flw	fa4, -512(a6)
	flw	fa3, -504(a6)
	flw	fa2, -496(a6)
	flw	fa1, -488(a6)
	flw	fa0, 0(a6)
	flw	ft3, 8(a6)
	flw	ft5, 16(a6)
	flw	ft7, 24(a6)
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
	or	a1, a0, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	fsw	ft0, -512(a6)
	fsw	ft2, -504(a6)
	fsw	ft4, -496(a6)
	fsw	ft6, -488(a6)
	fsw	ft1, 0(a6)
	fsw	ft3, 8(a6)
	fsw	ft5, 16(a6)
	fsw	ft7, 24(a6)
	addi	a7, a7, 8
	addi	a0, a0, 128
	addi	a6, a6, 32
	bltu	a7, s10, .LBB0_71
# %bb.72:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	s11, 136(sp)                    # 4-byte Folded Reload
	flw	fa3, 0(s11)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 132(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	s4, 128(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(s4)
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	t0, 232(sp)                     # 4-byte Folded Reload
	addi	t0, t0, 1
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	lw	a3, 228(sp)                     # 4-byte Folded Reload
	slt	a0, a3, a1
	xori	a0, a0, 1
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	vx_pred_n	a0, a2
	mv	a2, a3
	lw	a3, 196(sp)                     # 4-byte Folded Reload
	lw	a6, 96(sp)                      # 4-byte Folded Reload
	lui	a7, 2048
	beqz	a0, .LBB0_10
# %bb.73:                               # %.loopexit.loopexit
	lw	s0, 20(sp)                      # 4-byte Folded Reload
	lw	t0, 24(sp)                      # 4-byte Folded Reload
	lw	t1, 16(sp)                      # 4-byte Folded Reload
	lw	t2, 12(sp)                      # 4-byte Folded Reload
	lw	s1, 8(sp)                       # 4-byte Folded Reload
	lw	t4, 4(sp)                       # 4-byte Folded Reload
	lw	a3, 0(sp)                       # 4-byte Folded Reload
	lw	t3, 52(sp)                      # 4-byte Folded Reload
.LBB0_74:                               # %.loopexit
	slli	a1, t2, 15
	add	a0, s1, a3
	add	a1, t1, a1
	csrr	a2, tmask
	j	.LBB0_76
.LBB0_75:                               # %join_stub148
                                        #   in Loop: Header=BB0_76 Depth=1
	vx_join	a3
	sltiu	a3, s0, 1008
	addi	s0, s0, 16
	addi	a0, a0, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_78
.LBB0_76:                               # =>This Inner Loop Header: Depth=1
	srli	a5, s0, 6
	andi	a3, s0, 63
	or	a6, a5, t0
	or	a4, a3, t3
	slti	a3, a6, 128
	slti	a7, a4, 64
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_75
# %bb.77:                               #   in Loop: Header=BB0_76 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 8
	add	a5, t4, a5
	flw	fa5, 0(a0)
	flw	fa4, 0(a5)
	add	a6, a1, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_75
.LBB0_78:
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
