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
	sw	a0, 304(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t3, 24(a0)
	sw	a1, 300(sp)
	sw	a2, 296(sp)
	sw	a3, 292(sp)
	sw	t3, 288(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 284(sp)
	#APP
	csrr	t4, 3287
	#NO_APP
	sw	t4, 280(sp)
	#APP
	csrr	a1, 3288
	#NO_APP
	sw	a1, 276(sp)
	#APP
	csrr	s3, 3283
	#NO_APP
	#APP
	csrr	s0, 3295
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	a2, 3281
	#NO_APP
	addi	a5, a7, 256
	slli	t2, a0, 4
	slli	a4, a5, 4
	sw	a2, 88(sp)                      # 4-byte Folded Spill
	sw	a5, 92(sp)                      # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	li	a0, 0
	slli	a2, t4, 7
	lui	a3, 524288
	add	a2, a2, t2
	addi	a3, a3, 1
	#APP
	.insn r 11, 6, 0, a3, a5, a3
	#NO_APP
	mv	t6, s0
	#APP
	.insn r4 43, 0, 0, t6, a4, a0, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	lw	a5, 92(sp)                      # 4-byte Folded Reload
.LBB0_2:
	slli	a0, t4, 7
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	li	a3, 1
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	slli	t5, s3, 2
	li	a2, 1023
	slli	t6, a3, 11
	sub	a2, a2, s3
	add	a0, t5, t6
	srli	a2, a2, 4
	add	a5, s0, a0
	slli	a2, a2, 6
	add	t0, a0, s0
	add	a2, t0, a2
	addi	t0, a2, 64
	csrr	t1, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	addi	a5, a5, 64
	xor	a2, a5, t0
	seqz	a2, a2
	vx_pred_n	a2, t1
	beqz	a2, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	add	a3, s0, t5
	li	a2, 3
	lui	a5, 1046528
	lui	t0, 2
	slli	a2, a2, 11
	addi	t0, t0, -1984
	add	a2, a3, a2
	add	t1, s0, t0
	sw	a2, 252(sp)                     # 4-byte Folded Spill
	sw	a5, 0(a2)
	add	a2, t1, t5
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	sw	a2, 188(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	addi	t0, t2, 16
	blez	t0, .LBB0_7
# %bb.5:
	sw	t6, 264(sp)                     # 4-byte Folded Spill
	sw	a0, 0(sp)                       # 4-byte Folded Spill
	sw	t1, 4(sp)                       # 4-byte Folded Spill
	sw	t2, 24(sp)                      # 4-byte Folded Spill
	slti	a2, t0, 128
	li	a5, 128
	czero.nez	a5, a5, a2
	czero.eqz	t0, t0, a2
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	sw	t5, 272(sp)                     # 4-byte Folded Spill
	sw	a3, 268(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_8
# %bb.6:                                # %._crit_edge
	addi	a0, a4, 1
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	slli	a1, a1, 6
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	addi	a4, a4, 2
	sw	a4, 36(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_7:
	slli	t0, a1, 6
	j	.LBB0_77
.LBB0_8:
	li	a2, 0
	lui	t1, 524288
	lui	t2, 2
	slli	t4, t4, 7
	addi	t1, t1, 2
	addi	t6, t2, -1920
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, t1, a0, t1
	#NO_APP
	add	t6, s0, t6
	addi	a0, a4, 1
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a0, a2, t4
	#NO_APP
	slli	a0, a1, 6
	addi	a4, a4, 2
	addi	a1, t2, 1344
	add	a1, s0, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	sw	t4, 44(sp)                      # 4-byte Folded Spill
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	sw	a4, 36(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a4, a0, t4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_9:
	sw	zero, 48(sp)                    # 4-byte Folded Spill
	or	a0, t0, a5
	sw	a0, 192(sp)                     # 4-byte Folded Spill
	lui	a1, 2
	slli	t0, s3, 3
	lui	a4, 3
	slli	a5, s3, 5
	slli	t2, s3, 28
	slli	t1, s3, 1
	fmv.w.x	fa5, zero
	lui	a2, 1046528
	lui	t3, 253952
	addi	t4, a1, 128
	andi	t5, t0, 96
	add	t6, s0, a5
	addi	a0, a1, 132
	addi	s1, a1, 136
	addi	s2, a1, 140
	addi	s4, a1, 144
	addi	s5, a1, 148
	addi	s6, a1, 152
	addi	s7, a1, 156
	addi	s8, a1, 768
	addi	s9, a1, 772
	addi	s10, a1, 776
	addi	s11, a1, 780
	addi	ra, a1, 784
	addi	a3, a1, 788
	fmv.w.x	fa4, a2
	addi	a2, a1, 792
	fmv.w.x	fa3, t3
	addi	t3, a1, 796
	srli	t0, t2, 30
	add	t4, s0, t4
	add	a0, t6, a0
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	add	s1, t6, s1
	sw	s1, 80(sp)                      # 4-byte Folded Spill
	add	s2, t6, s2
	sw	s2, 76(sp)                      # 4-byte Folded Spill
	add	s4, t6, s4
	sw	s4, 72(sp)                      # 4-byte Folded Spill
	add	s5, t6, s5
	sw	s5, 68(sp)                      # 4-byte Folded Spill
	add	s6, t6, s6
	sw	s6, 64(sp)                      # 4-byte Folded Spill
	add	s7, t6, s7
	sw	s7, 60(sp)                      # 4-byte Folded Spill
	add	s8, t6, s8
	sw	s8, 184(sp)                     # 4-byte Folded Spill
	add	s9, t6, s9
	sw	s9, 180(sp)                     # 4-byte Folded Spill
	add	s10, t6, s10
	sw	s10, 176(sp)                    # 4-byte Folded Spill
	add	s11, t6, s11
	sw	s11, 172(sp)                    # 4-byte Folded Spill
	add	ra, t6, ra
	sw	ra, 168(sp)                     # 4-byte Folded Spill
	add	a3, t6, a3
	sw	a3, 164(sp)                     # 4-byte Folded Spill
	add	a2, t6, a2
	sw	a2, 160(sp)                     # 4-byte Folded Spill
	add	t3, t6, t3
	sw	t3, 156(sp)                     # 4-byte Folded Spill
	slli	a2, t5, 2
	add	a2, t4, a2
	sw	a2, 152(sp)                     # 4-byte Folded Spill
	add	a5, t4, a5
	sw	a5, 56(sp)                      # 4-byte Folded Spill
	slli	a3, t0, 10
	lw	a0, 264(sp)                     # 4-byte Folded Reload
	add	a3, a0, a3
	addi	a2, a4, -704
	slli	t5, t5, 1
	add	t1, t1, a2
	add	t5, s0, t5
	add	a2, t5, a2
	sw	a2, 148(sp)                     # 4-byte Folded Spill
	addi	a2, a1, -1920
	addi	a5, a1, 1344
	addi	t2, a1, 704
	addi	t3, a1, 640
	addi	a1, a1, 1280
	addi	a4, a4, -448
	srli	t4, s3, 3
	slli	t5, t4, 2
	lw	s1, 24(sp)                      # 4-byte Folded Reload
	add	t4, t4, s1
	sw	t4, 144(sp)                     # 4-byte Folded Spill
	li	t4, 127
	sub	t4, t4, s3
	lui	t6, 524288
	addi	t6, t6, 2
	sw	t6, 32(sp)                      # 4-byte Folded Spill
	lui	ra, 32769
	addi	ra, ra, -1
	lui	s9, 208896
	addi	s9, s9, 1
	lui	t6, 8
	addi	a0, t6, -512
	sw	a0, 204(sp)                     # 4-byte Folded Spill
	li	t6, 31
	slli	t6, t6, 10
	sw	t6, 200(sp)                     # 4-byte Folded Spill
	lui	s5, 522240
	fmv.w.x	fa2, s5
	lui	a0, 782336
	fmv.w.x	fa1, a0
	lui	a0, 258048
	fmv.w.x	fa0, a0
	add	a2, s0, a2
	sw	a2, 196(sp)                     # 4-byte Folded Spill
	add	a5, s0, a5
	sw	a5, 28(sp)                      # 4-byte Folded Spill
	add	t2, s0, t2
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	add	s2, a0, a1
	add	a4, a0, a4
	sw	a4, 132(sp)                     # 4-byte Folded Spill
	add	a0, a0, t3
	sw	a0, 248(sp)                     # 4-byte Folded Spill
	slli	t0, t0, 9
	add	t3, s0, t3
	srli	a1, t4, 4
	add	t0, t0, s0
	slli	a2, a1, 6
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	add	a2, a2, a0
	sw	t2, 140(sp)                     # 4-byte Folded Spill
	add	t2, t2, a0
	sw	t2, 244(sp)                     # 4-byte Folded Spill
	add	a0, t3, a0
	add	t5, t3, t5
	sw	t5, 128(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 5
	add	a1, t1, a1
	add	t1, s0, t1
	sw	t1, 124(sp)                     # 4-byte Folded Spill
	add	a2, t3, a2
	addi	a4, t3, 704
	sw	a4, 120(sp)                     # 4-byte Folded Spill
	addi	a4, t0, 256
	sw	a4, 116(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 128
	sw	a0, 240(sp)                     # 4-byte Folded Spill
	add	a3, a3, s0
	addi	a0, a3, 512
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	add	a1, a1, s0
	addi	s7, a2, 192
	addi	s8, a1, 32
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	andi	a0, s3, 12
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	andi	a0, s3, 7
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	sw	s3, 20(sp)                      # 4-byte Folded Spill
	or	t3, s3, s1
	csrr	a0, tmask
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	lui	s6, 2048
	li	t1, 56
	lui	s4, 817152
	lui	s3, 256
	lw	t2, 48(sp)                      # 4-byte Folded Reload
	mv	a5, t2
	lw	t6, 92(sp)                      # 4-byte Folded Reload
	sw	s2, 136(sp)                     # 4-byte Folded Spill
	sw	t3, 100(sp)                     # 4-byte Folded Spill
.LBB0_10:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_14 Depth 2
                                        #     Child Loop BB0_52 Depth 2
                                        #     Child Loop BB0_66 Depth 2
                                        #     Child Loop BB0_74 Depth 2
	#APP
	.insn r 11, 4, 0, zero, t6, a6
	#NO_APP
	addi	t0, t2, 8
	sltu	a1, t0, a1
	vx_split_n	a0, a1
	beqz	a1, .LBB0_13
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	bnez	a1, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, t6, a1
	#NO_APP
	not	a1, t2
	slli	a1, a1, 7
	andi	a1, a1, 1024
	lw	t6, 196(sp)                     # 4-byte Folded Reload
	add	t6, t6, a1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	add	a2, t0, a2
	lw	a3, 40(sp)                      # 4-byte Folded Reload
	lw	a4, 48(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a4, a2
	#NO_APP
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	add	a1, a3, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a1, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	lw	t6, 92(sp)                      # 4-byte Folded Reload
.LBB0_13:                               # %join_stub163
                                        #   in Loop: Header=BB0_10 Depth=1
	sw	t0, 232(sp)                     # 4-byte Folded Spill
	sw	a5, 236(sp)                     # 4-byte Folded Spill
	slli	a1, a5, 31
	srli	a2, a1, 21
	vx_join	a0
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a3, ng
	#NO_APP
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	sw	a2, 228(sp)                     # 4-byte Folded Spill
	add	a1, a1, a2
	srli	t4, a0, 1
	slli	a2, a0, 1
	sw	a3, 224(sp)                     # 4-byte Folded Spill
	sub	a4, a1, a3
	slli	a1, a0, 2
	andi	a2, a2, 2
	sw	a2, 212(sp)                     # 4-byte Folded Spill
	slli	a2, t4, 7
	andi	a1, a1, 4
	sw	a1, 220(sp)                     # 4-byte Folded Spill
	or	a5, a2, a1
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	add	a5, a1, a5
	li	t0, -8
	fmv.s	ft0, fa5
	fmv.s	ft1, fa5
	fmv.s	ft2, fa5
	fmv.s	ft3, fa5
	fmv.s	ft4, fa5
	fmv.s	ft5, fa5
	fmv.s	ft6, fa5
	fmv.s	ft7, fa5
.LBB0_14:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -256(a5)
	flw	fs9, -248(a5)
	flw	fs10, 0(a5)
	flw	fs11, 8(a5)
	or	a1, a4, s6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	addi	t0, t0, 8
	addi	a4, a4, 16
	addi	a5, a5, 16
	bltu	t0, t1, .LBB0_14
# %bb.15:                               #   in Loop: Header=BB0_10 Depth=1
	andi	a0, a0, 1
	slli	a1, t4, 5
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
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
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	slt	a1, t3, t2
	vx_split	a0, a1
	fmv.s	ft0, fa4
	bnez	a1, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a1)
	fmul.s	ft0, ft0, fa3
.LBB0_17:                               # %join_stub162
                                        #   in Loop: Header=BB0_10 Depth=1
	slli	a1, t4, 3
	sw	a1, 208(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a1, t2, t3
	vx_split_n	a0, a1
	fmv.s	ft2, fa4
	beqz	a1, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	fmul.s	ft2, ft1, fa3
.LBB0_19:                               # %join_stub161
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a0
	addi	a0, t2, 2
	slt	a1, t3, a0
	vx_split	a0, a1
	fmv.s	ft1, fa4
	bnez	a1, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	fmul.s	ft1, ft1, fa3
.LBB0_21:                               # %join_stub160
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	ft2, ft0, ft2
	vx_join	a0
	addi	a0, t2, 3
	slt	a1, t3, a0
	vx_split	a0, a1
	fmv.s	ft0, fa4
	bnez	a1, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a1)
	fmul.s	ft0, ft0, fa3
.LBB0_23:                               # %join_stub159
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a0
	addi	a0, t2, 4
	slt	a1, t3, a0
	vx_split	a0, a1
	fmv.s	ft1, fa4
	bnez	a1, .LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	fmul.s	ft1, ft1, fa3
.LBB0_25:                               # %join_stub158
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	ft2, ft2, ft0
	vx_join	a0
	addi	a0, t2, 5
	slt	a1, t3, a0
	vx_split	a0, a1
	fmv.s	ft0, fa4
	bnez	a1, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a1)
	fmul.s	ft0, ft0, fa3
.LBB0_27:                               # %join_stub157
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a0
	addi	a0, t2, 6
	slt	a1, t3, a0
	vx_split	a0, a1
	fmv.s	ft1, fa4
	bnez	a1, .LBB0_29
# %bb.28:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	fmul.s	ft1, ft1, fa3
.LBB0_29:                               # %join_stub156
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	ft0, ft2, ft0
	vx_join	a0
	addi	a0, t2, 7
	slt	a1, t3, a0
	vx_split	a0, a1
	fmv.s	ft2, fa4
	bnez	a1, .LBB0_31
# %bb.30:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	flw	ft2, 0(a1)
	fmul.s	ft2, ft2, fa3
.LBB0_31:                               # %join_stub155
                                        #   in Loop: Header=BB0_10 Depth=1
	sw	t4, 216(sp)                     # 4-byte Folded Spill
	fmax.s	ft0, ft0, ft1
	vx_join	a0
	fmax.s	ft0, ft0, ft2
.Lpcrel_hi0:
	auipc	t3, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a5, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 272(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a0, %pcrel_hi(.LCPI0_3)
	sw	a0, 268(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a0, %pcrel_hi(.LCPI0_4)
	sw	a0, 264(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a0, %pcrel_hi(.LCPI0_5)
	sw	a0, 260(sp)                     # 4-byte Folded Spill
	lw	a1, 248(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	flw	ft1, 0(a1)
.Lpcrel_hi6:
	auipc	a2, %pcrel_hi(.LCPI0_6)
	sw	a2, 256(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	t5, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	s1, %pcrel_hi(.LCPI0_8)
	fmax.s	ft0, ft0, ft1
	fsw	ft0, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	flw	ft1, 0(a0)
	flw	ft2, 0(a1)
.Lpcrel_hi9:
	auipc	t0, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	s2, %pcrel_hi(.LCPI0_10)
	lui	a0, 260096
	fmv.w.x	ft0, a0
	fsub.s	ft2, ft1, ft2
	feq.s	a0, ft2, ft2
	xori	a1, a0, 1
	vx_split	a0, a1
	lui	a2, 520192
	fmv.w.x	ft1, a2
	bnez	a1, .LBB0_45
# %bb.32:                               #   in Loop: Header=BB0_10 Depth=1
	flw	ft3, %pcrel_lo(.Lpcrel_hi0)(t3)
	flt.s	a2, ft3, ft2
	vx_split	a1, a2
	fmv.w.x	ft3, s5
	bnez	a2, .LBB0_44
# %bb.33:                               #   in Loop: Header=BB0_10 Depth=1
	flw	ft3, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	a2, ft2, ft3
	vx_split	a4, a2
	fmv.w.x	ft3, zero
	bnez	a2, .LBB0_43
# %bb.34:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a2, 272(sp)                     # 4-byte Folded Reload
	flw	ft3, %pcrel_lo(.Lpcrel_hi2)(a2)
	fmv.w.x	ft5, zero
	fmul.s	ft4, ft2, ft3
	fle.s	a2, ft5, ft4
	lui	a3, 258048
	fmv.w.x	ft3, a3
	xor	a2, a2, zero
	snez	a2, a2
	vx_split	t4, a2
	fmv.s	ft5, ft3
	bnez	a2, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_10 Depth=1
	lui	a2, 782336
	fmv.w.x	ft5, a2
.LBB0_36:                               #   in Loop: Header=BB0_10 Depth=1
	fadd.s	ft4, ft4, ft5
	lw	a2, 268(sp)                     # 4-byte Folded Reload
	flw	ft5, %pcrel_lo(.Lpcrel_hi3)(a2)
	lw	a2, 264(sp)                     # 4-byte Folded Reload
	flw	ft6, %pcrel_lo(.Lpcrel_hi4)(a2)
	lw	a2, 260(sp)                     # 4-byte Folded Reload
	flw	ft7, %pcrel_lo(.Lpcrel_hi5)(a2)
	lw	a2, 256(sp)                     # 4-byte Folded Reload
	flw	fa6, %pcrel_lo(.Lpcrel_hi6)(a2)
	fcvt.w.s	s0, ft4, rtz
	fcvt.s.w	ft4, s0
	fmadd.s	ft2, ft4, ft5, ft2
	flw	ft5, %pcrel_lo(.Lpcrel_hi7)(t5)
	fmadd.s	ft2, ft4, ft6, ft2
	flw	ft4, %pcrel_lo(.Lpcrel_hi8)(s1)
	flw	ft6, %pcrel_lo(.Lpcrel_hi9)(t0)
	fmadd.s	ft7, ft2, fa6, ft7
	fmadd.s	ft5, ft2, ft7, ft5
	fmadd.s	ft4, ft2, ft5, ft4
	fmadd.s	ft4, ft2, ft4, ft6
	flw	ft5, %pcrel_lo(.Lpcrel_hi10)(s2)
	vx_join	t4
	slti	a2, s0, 128
	xori	a2, a2, 1
	fmadd.s	ft4, ft2, ft4, ft5
	fmadd.s	ft3, ft2, ft4, ft3
	fmadd.s	ft3, ft2, ft3, ft0
	fmadd.s	ft2, ft2, ft3, ft0
	vx_split_n	t4, a2
	beqz	a2, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_10 Depth=1
	fmul.s	ft2, ft2, ft1
	fadd.s	ft3, ft2, ft2
	j	.LBB0_42
.LBB0_38:                               #   in Loop: Header=BB0_10 Depth=1
	slti	a2, s0, -126
	slli	s0, s0, 23
	vx_split_n	a3, a2
	beqz	a2, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_10 Depth=1
	lui	a2, 309248
	add	s0, s0, a2
	fmv.w.x	ft3, s0
	fmul.s	ft2, ft2, ft3
	lui	a2, 210944
	fmv.w.x	ft3, a2
	fmul.s	ft3, ft2, ft3
	j	.LBB0_41
.LBB0_40:                               #   in Loop: Header=BB0_10 Depth=1
	lui	a2, 260096
	add	s0, s0, a2
	fmv.w.x	ft3, s0
	fmul.s	ft3, ft2, ft3
.LBB0_41:                               # %join_stub
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a3
.LBB0_42:                               # %join_stub141
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	t4
.LBB0_43:                               # %join_stub142
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a4
.LBB0_44:                               # %join_stub143
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a1
	fmv.s	ft2, ft3
.LBB0_45:                               # %join_stub154
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a0
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	fsw	ft2, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 104(sp)                     # 4-byte Folded Reload
	or	t2, t2, a0
	csrr	s5, tmask
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	lw	t4, 128(sp)                     # 4-byte Folded Reload
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	j	.LBB0_52
.LBB0_46:                               #   in Loop: Header=BB0_52 Depth=2
	fadd.s	ft3, ft3, ft4
	lw	a2, 268(sp)                     # 4-byte Folded Reload
	flw	ft4, %pcrel_lo(.Lpcrel_hi3)(a2)
	lw	a2, 264(sp)                     # 4-byte Folded Reload
	flw	ft5, %pcrel_lo(.Lpcrel_hi4)(a2)
	lw	a2, 260(sp)                     # 4-byte Folded Reload
	flw	ft6, %pcrel_lo(.Lpcrel_hi5)(a2)
	lw	a2, 256(sp)                     # 4-byte Folded Reload
	flw	ft7, %pcrel_lo(.Lpcrel_hi6)(a2)
	fcvt.w.s	a3, ft3, rtz
	fcvt.s.w	ft3, a3
	fmadd.s	ft2, ft3, ft4, ft2
	flw	ft4, %pcrel_lo(.Lpcrel_hi7)(t5)
	fmadd.s	ft2, ft3, ft5, ft2
	flw	ft3, %pcrel_lo(.Lpcrel_hi8)(s1)
	flw	ft5, %pcrel_lo(.Lpcrel_hi9)(t0)
	fmadd.s	ft6, ft2, ft7, ft6
	fmadd.s	ft4, ft2, ft6, ft4
	fmadd.s	ft3, ft2, ft4, ft3
	fmadd.s	ft3, ft2, ft3, ft5
	flw	ft4, %pcrel_lo(.Lpcrel_hi10)(s2)
	vx_join	s10
	slti	a2, a3, 128
	xori	a2, a2, 1
	fmadd.s	ft3, ft2, ft3, ft4
	fmadd.s	ft3, ft2, ft3, fa0
	fmadd.s	ft3, ft2, ft3, ft0
	fmadd.s	ft2, ft2, ft3, ft0
	vx_split_n	s10, a2
	beqz	a2, .LBB0_59
# %bb.47:                               #   in Loop: Header=BB0_52 Depth=2
	fmul.s	ft2, ft2, ft1
	fadd.s	ft3, ft2, ft2
.LBB0_48:                               # %join_stub145
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	s10
.LBB0_49:                               # %join_stub146
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	s0
.LBB0_50:                               # %join_stub147
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	s11
	fmv.s	ft2, ft3
.LBB0_51:                               # %join_stub152
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	a4
	fsw	ft2, 0(a0)
	addi	a0, a0, 64
	addi	t4, t4, 8
	addi	a1, a1, 2
	xor	a2, a0, s7
	seqz	a2, a2
	vx_pred_n	a2, s5
	bnez	a2, .LBB0_63
.LBB0_52:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a2, a1, t2
	vx_split	a3, a2
	fmv.s	ft2, fa4
	bnez	a2, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_52 Depth=2
	flw	ft2, -640(a0)
	fmul.s	ft2, ft2, fa3
.LBB0_54:                               # %join_stub153
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	a3
	flw	ft3, 0(t4)
	fsub.s	ft2, ft2, ft3
	feq.s	a2, ft2, ft2
	xori	a2, a2, 1
	vx_split	a4, a2
	bnez	a2, .LBB0_51
# %bb.55:                               #   in Loop: Header=BB0_52 Depth=2
	flw	ft3, %pcrel_lo(.Lpcrel_hi0)(t3)
	flt.s	a2, ft3, ft2
	vx_split	s11, a2
	fmv.s	ft3, fa2
	bnez	a2, .LBB0_50
# %bb.56:                               #   in Loop: Header=BB0_52 Depth=2
	flw	ft3, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	a2, ft2, ft3
	vx_split	s0, a2
	fmv.s	ft3, fa5
	bnez	a2, .LBB0_49
# %bb.57:                               #   in Loop: Header=BB0_52 Depth=2
	lw	a2, 272(sp)                     # 4-byte Folded Reload
	flw	ft3, %pcrel_lo(.Lpcrel_hi2)(a2)
	fmul.s	ft3, ft2, ft3
	fle.s	a2, fa5, ft3
	xor	a2, a2, zero
	snez	a2, a2
	vx_split	s10, a2
	fmv.s	ft4, fa0
	bnez	a2, .LBB0_46
# %bb.58:                               #   in Loop: Header=BB0_52 Depth=2
	fmv.s	ft4, fa1
	j	.LBB0_46
.LBB0_59:                               #   in Loop: Header=BB0_52 Depth=2
	slti	t6, a3, -126
	slli	a3, a3, 23
	vx_split_n	a2, t6
	beqz	t6, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_52 Depth=2
	lui	t6, 309248
	add	a3, a3, t6
	fmv.w.x	ft3, a3
	fmul.s	ft2, ft2, ft3
	lui	a3, 210944
	fmv.w.x	ft3, a3
	fmul.s	ft3, ft2, ft3
	lw	t6, 92(sp)                      # 4-byte Folded Reload
	j	.LBB0_62
.LBB0_61:                               #   in Loop: Header=BB0_52 Depth=2
	lui	t6, 260096
	add	a3, a3, t6
	fmv.w.x	ft3, a3
	fmul.s	ft3, ft2, ft3
	lw	t6, 92(sp)                      # 4-byte Folded Reload
.LBB0_62:                               # %join_stub144
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	a2
	j	.LBB0_48
.LBB0_63:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a0)
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a0)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a0)
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a0)
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	flw	ft4, 0(a0)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	fadd.s	ft0, ft0, ft4
	lw	s2, 136(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(s2)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	csrr	a0, tmask
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	lw	a4, 124(sp)                     # 4-byte Folded Reload
	lui	s5, 522240
	li	t5, 126
	li	s0, 125
	li	s1, -1
	j	.LBB0_66
.LBB0_64:                               #   in Loop: Header=BB0_66 Depth=2
	slli	a2, a3, 18
	srli	a2, a2, 31
	add	a3, a3, ra
	add	a2, a3, a2
	srli	a2, a2, 13
	or	a5, a2, a5
.LBB0_65:                               # %join_stub151
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	t0
	sh	a5, 0(a4)
	addi	a4, a4, 32
	addi	a1, a1, 64
	xor	a2, a4, s8
	seqz	a2, a2
	vx_pred_n	a2, a0
	bnez	a2, .LBB0_73
.LBB0_66:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a2, 0(a1)
	slli	a3, a2, 1
	srli	a2, a2, 31
	srli	a3, a3, 1
	slli	a5, a2, 15
	add	a2, a3, s4
	srli	a2, a2, 24
	sltiu	a2, a2, 15
	vx_split	t0, a2
	bnez	a2, .LBB0_64
# %bb.67:                               #   in Loop: Header=BB0_66 Depth=2
	sltu	a2, a3, s9
	vx_split	t2, a2
	bnez	a2, .LBB0_72
# %bb.68:                               #   in Loop: Header=BB0_66 Depth=2
	srli	t4, a3, 23
	sltiu	a2, t4, 113
	vx_split_n	t3, a2
	beqz	a2, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_66 Depth=2
	sub	a2, t5, t4
	slli	a3, a3, 9
	sub	t4, s0, t4
	srli	a3, a3, 9
	sll	t4, s1, t4
	or	a3, a3, s6
	not	t4, t4
	add	t4, a3, t4
	srl	a3, a3, a2
	andi	a3, a3, 1
	add	a3, t4, a3
	srl	a2, a3, a2
	or	a5, a2, a5
	j	.LBB0_71
.LBB0_70:                               #   in Loop: Header=BB0_66 Depth=2
	sltu	a2, s5, a3
	slli	a3, a3, 10
	srli	a3, a3, 23
	lw	t4, 204(sp)                     # 4-byte Folded Reload
	or	a3, a3, t4
	czero.eqz	a3, a3, a2
	lw	t4, 200(sp)                     # 4-byte Folded Reload
	czero.nez	a2, t4, a2
	or	a2, a2, a5
	or	a5, a3, a2
.LBB0_71:                               # %join_stub148
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	t3
.LBB0_72:                               # %join_stub149
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	t2
	j	.LBB0_65
.LBB0_73:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	lw	a5, 216(sp)                     # 4-byte Folded Reload
	add	a0, a5, a0
	lw	a3, 212(sp)                     # 4-byte Folded Reload
	slli	a1, a3, 1
	lw	a4, 208(sp)                     # 4-byte Folded Reload
	or	a2, a4, a3
	add	a3, a4, a3
	slli	a4, a4, 1
	slli	a5, a5, 8
	lw	t0, 120(sp)                     # 4-byte Folded Reload
	lw	t2, 228(sp)                     # 4-byte Folded Reload
	add	t0, t0, t2
	lw	t4, 148(sp)                     # 4-byte Folded Reload
	add	a1, t4, a1
	slli	a2, a2, 1
	slli	a3, a3, 1
	slli	t2, a0, 2
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	sub	a0, t0, a0
	lw	t0, 220(sp)                     # 4-byte Folded Reload
	or	t3, a5, t0
	add	a4, a1, a4
	add	a5, t4, a2
	add	t0, a3, t4
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	add	t2, a1, t2
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	add	t3, a1, t3
	li	t4, -8
.LBB0_74:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a4)
	flw	ft1, 0(t2)
	flw	ft0, -512(t3)
	flw	ft2, -504(t3)
	flw	ft3, -496(t3)
	flw	ft5, -488(t3)
	flw	ft7, 0(t3)
	flw	fa6, 8(t3)
	flw	fa7, 16(t3)
	flw	ft8, 24(t3)
	flw	ft9, 8(t2)
	flw	fs9, 8(a5)
	fmul.s	ft0, ft0, ft1
	fmul.s	ft2, ft1, ft2
	fmul.s	ft4, ft1, ft3
	fmul.s	ft6, ft1, ft5
	flw	fs10, 32(t0)
	flw	fs11, 40(t0)
	fmul.s	ft1, ft7, ft9
	fmul.s	ft3, ft9, fa6
	fmul.s	ft5, ft9, fa7
	fmul.s	ft7, ft9, ft8
	or	a1, a0, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	fsw	ft0, -512(t3)
	fsw	ft2, -504(t3)
	fsw	ft4, -496(t3)
	fsw	ft6, -488(t3)
	fsw	ft1, 0(t3)
	fsw	ft3, 8(t3)
	fsw	ft5, 16(t3)
	fsw	ft7, 24(t3)
	addi	t4, t4, 8
	addi	a0, a0, 128
	addi	t3, t3, 32
	bltu	t4, t1, .LBB0_74
# %bb.75:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a1)
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	flw	ft2, 0(s2)
	fmadd.s	ft0, ft1, ft0, ft2
	lw	a2, 132(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	flw	ft0, 0(a2)
	fsw	ft0, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a5, 236(sp)                     # 4-byte Folded Reload
	addi	a5, a5, 1
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	lw	t2, 232(sp)                     # 4-byte Folded Reload
	slt	a0, t2, a1
	xori	a0, a0, 1
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	vx_pred_n	a0, a2
	lw	t3, 100(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_10
# %bb.76:                               # %.loopexit.loopexit
	lw	s3, 20(sp)                      # 4-byte Folded Reload
	lw	t2, 24(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	t1, 4(sp)                       # 4-byte Folded Reload
	lw	a0, 0(sp)                       # 4-byte Folded Reload
	lw	t0, 52(sp)                      # 4-byte Folded Reload
.LBB0_77:                               # %.loopexit
	slli	a1, t4, 15
	add	a0, s0, a0
	add	a1, t3, a1
	csrr	a3, tmask
	j	.LBB0_79
.LBB0_78:                               # %join_stub150
                                        #   in Loop: Header=BB0_79 Depth=1
	vx_join	a4
	sltiu	a2, s3, 1008
	addi	s3, s3, 16
	addi	a0, a0, 64
	xori	a2, a2, 1
	vx_pred_n	a2, a3
	bnez	a2, .LBB0_81
.LBB0_79:                               # =>This Inner Loop Header: Depth=1
	srli	a6, s3, 6
	andi	a2, s3, 63
	or	a7, a6, t2
	or	a5, a2, t0
	slti	a2, a7, 128
	slti	a4, a5, 64
	and	a2, a2, a4
	vx_split_n	a4, a2
	beqz	a2, .LBB0_78
# %bb.80:                               #   in Loop: Header=BB0_79 Depth=1
	slli	a6, a6, 2
	slli	a7, a7, 8
	add	a6, t1, a6
	flw	fa5, 0(a0)
	flw	fa4, 0(a6)
	add	a7, a1, a7
	slli	a5, a5, 2
	add	a5, a7, a5
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a5)
	j	.LBB0_78
.LBB0_81:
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
