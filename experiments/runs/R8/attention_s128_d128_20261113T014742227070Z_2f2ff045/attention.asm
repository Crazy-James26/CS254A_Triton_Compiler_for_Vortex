	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0                          # -- Begin function attention_transposed
.LCPI0_0:
	.word	0x3db504f3                      # float 0.0883883461
.LCPI0_1:
	.word	0x42b17218                      # float 88.7228394
.LCPI0_2:
	.word	0xc2cff1b5                      # float -103.972084
.LCPI0_3:
	.word	0x3fb8aa3b                      # float 1.44269502
.LCPI0_4:
	.word	0xbf317200                      # float -0.693145751
.LCPI0_5:
	.word	0xb5bfbe8e                      # float -1.42860677E-6
.LCPI0_6:
	.word	0x39500d01                      # float 1.98412701E-4
.LCPI0_7:
	.word	0x37d00d01                      # float 2.48015876E-5
.LCPI0_8:
	.word	0x3ab60b61                      # float 0.00138888892
.LCPI0_9:
	.word	0x3c088889                      # float 0.00833333377
.LCPI0_10:
	.word	0x3d2aaaab                      # float 0.0416666679
.LCPI0_11:
	.word	0x3e2aaaab                      # float 0.166666672
	.section	.text.attention_transposed,"axR",@progbits
	.globl	attention_transposed
	.p2align	2
	.type	attention_transposed,@function
attention_transposed:                   # @attention_transposed
# %bb.0:
	addi	sp, sp, -496
	sw	ra, 492(sp)                     # 4-byte Folded Spill
	sw	a0, 320(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t4, 24(a0)
	sw	a1, 316(sp)
	sw	a2, 312(sp)
	sw	a3, 308(sp)
	sw	t4, 304(sp)
	#APP
	csrr	a2, 3286
	#NO_APP
	sw	a2, 300(sp)
	#APP
	csrr	t5, 3287
	#NO_APP
	sw	t5, 296(sp)
	#APP
	csrr	a1, 3288
	#NO_APP
	sw	a1, 292(sp)
	#APP
	csrr	s1, 3283
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	a3, 3281
	#NO_APP
	addi	s0, a7, 256
	slli	t3, a2, 4
	slli	a2, s0, 4
	sw	a3, 96(sp)                      # 4-byte Folded Spill
	bnez	a3, .LBB0_2
# %bb.1:
	slli	a4, t5, 7
	lui	a5, 524288
	add	a4, a4, t3
	addi	a5, a5, 1
	#APP
	.insn r 11, 6, 0, a5, s0, a5
	#NO_APP
	mv	t6, a0
	#APP
	.insn r4 43, 0, 0, t6, a2, a3, a4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	slli	a3, t5, 7
	sw	a3, 52(sp)                      # 4-byte Folded Spill
	lui	a5, 1
	#APP
	.insn r 11, 4, 0, zero, s0, a6
	#NO_APP
	slli	a3, s1, 2
	li	t0, 1023
	addi	t6, a5, 64
	add	a4, a3, a0
	sub	t0, t0, s1
	add	a5, a4, a5
	srli	t0, t0, 4
	add	t1, a4, t6
	slli	t0, t0, 6
	add	t0, t1, t0
	csrr	t1, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	addi	a5, a5, 64
	xor	t2, a5, t0
	seqz	t2, t2
	vx_pred_n	t2, t1
	beqz	t2, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lui	a5, 2
	lui	t0, 1046528
	add	t1, a4, a5
	addi	a5, a5, 64
	sw	t1, 256(sp)                     # 4-byte Folded Spill
	sw	t0, 0(t1)
	add	t1, a0, a5
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	add	a5, t1, a3
	sw	a5, 196(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	addi	t0, t3, 16
	blez	t0, .LBB0_7
# %bb.5:
	sw	t6, 288(sp)                     # 4-byte Folded Spill
	sw	a4, 28(sp)                      # 4-byte Folded Spill
	sw	t1, 12(sp)                      # 4-byte Folded Spill
	slti	t1, t0, 128
	li	a5, 128
	czero.nez	a5, a5, t1
	czero.eqz	t0, t0, t1
	sw	t3, 32(sp)                      # 4-byte Folded Spill
	lw	a4, 96(sp)                      # 4-byte Folded Reload
	sw	s0, 204(sp)                     # 4-byte Folded Spill
	sw	t4, 20(sp)                      # 4-byte Folded Spill
	sw	t5, 16(sp)                      # 4-byte Folded Spill
	beqz	a4, .LBB0_8
# %bb.6:                                # %._crit_edge
	addi	a4, a2, 1
	sw	a4, 48(sp)                      # 4-byte Folded Spill
	slli	a1, a1, 6
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	addi	a2, a2, 2
	sw	a2, 44(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_7:
	slli	t0, a1, 6
	j	.LBB0_77
.LBB0_8:
	li	t1, 0
	lui	t2, 524288
	lui	t3, 2
	slli	t5, t5, 7
	addi	t2, t2, 2
	addi	t6, t3, 128
	#APP
	.insn r 11, 6, 0, t2, s0, t2
	#NO_APP
	add	t6, a0, t6
	addi	a4, a2, 1
	sw	a4, 48(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a4, t1, t5
	#NO_APP
	lui	t1, 3
	slli	a4, a1, 6
	addi	a2, a2, 2
	addi	a1, t1, 1344
	add	a1, a0, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	sw	t5, 52(sp)                      # 4-byte Folded Spill
	sw	a4, 60(sp)                      # 4-byte Folded Spill
	sw	a2, 44(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a2, a4, t5
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_9:
	sw	zero, 56(sp)                    # 4-byte Folded Spill
	or	a1, t0, a5
	sw	a1, 200(sp)                     # 4-byte Folded Spill
	lui	t0, 2
	lui	a1, 3
	slli	t1, s1, 3
	lui	a2, 4
	slli	a5, s1, 5
	slli	t2, s1, 1
	fmv.w.x	fa6, zero
	lui	t3, 1046528
	addi	t0, t0, 128
	addi	t4, a1, 128
	andi	t1, t1, 96
	add	t5, a0, a5
	addi	t6, a1, 132
	addi	s0, a1, 136
	addi	a4, a1, 140
	addi	s2, a1, 144
	addi	s3, a1, 148
	addi	s4, a1, 152
	addi	s5, a1, 156
	addi	s6, a1, 768
	addi	s7, a1, 772
	addi	s8, a1, 776
	addi	s9, a1, 780
	addi	s10, a1, 784
	addi	s11, a1, 788
	addi	ra, a1, 792
	fmv.w.x	fa7, t3
	addi	t3, a1, 796
	add	t4, a0, t4
	add	t6, t5, t6
	sw	t6, 92(sp)                      # 4-byte Folded Spill
	add	s0, t5, s0
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	add	a4, t5, a4
	sw	a4, 84(sp)                      # 4-byte Folded Spill
	add	s2, t5, s2
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	add	s3, t5, s3
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	add	s4, t5, s4
	sw	s4, 72(sp)                      # 4-byte Folded Spill
	add	s5, t5, s5
	sw	s5, 68(sp)                      # 4-byte Folded Spill
	add	s6, t5, s6
	sw	s6, 192(sp)                     # 4-byte Folded Spill
	add	s7, t5, s7
	sw	s7, 188(sp)                     # 4-byte Folded Spill
	add	s8, t5, s8
	sw	s8, 184(sp)                     # 4-byte Folded Spill
	add	s9, t5, s9
	sw	s9, 180(sp)                     # 4-byte Folded Spill
	add	s10, t5, s10
	sw	s10, 176(sp)                    # 4-byte Folded Spill
	add	s11, t5, s11
	sw	s11, 172(sp)                    # 4-byte Folded Spill
	add	ra, t5, ra
	sw	ra, 168(sp)                     # 4-byte Folded Spill
	add	t3, t5, t3
	sw	t3, 164(sp)                     # 4-byte Folded Spill
	slli	t3, t1, 2
	add	t3, t4, t3
	sw	t3, 160(sp)                     # 4-byte Folded Spill
	add	a5, t4, a5
	sw	a5, 64(sp)                      # 4-byte Folded Spill
	addi	a5, a2, -704
	slli	t1, t1, 1
	add	t2, t2, a5
	add	t1, a0, t1
	add	a5, t1, a5
	sw	a5, 156(sp)                     # 4-byte Folded Spill
	addi	a5, a1, 1344
	addi	t1, a1, 704
	addi	t3, a1, 640
	addi	a1, a1, 1280
	addi	a2, a2, -448
	srli	t4, s1, 3
	slli	t5, t4, 2
	lw	s0, 32(sp)                      # 4-byte Folded Reload
	add	t4, t4, s0
	sw	t4, 152(sp)                     # 4-byte Folded Spill
	li	t4, 127
	sub	t4, t4, s1
	lui	t6, 524288
	addi	t6, t6, 2
	sw	t6, 40(sp)                      # 4-byte Folded Spill
	lui	ra, 32769
	addi	ra, ra, -1
	lui	s9, 208896
	addi	s9, s9, 1
	lui	t6, 8
	addi	a4, t6, -512
	sw	a4, 216(sp)                     # 4-byte Folded Spill
	li	t6, 31
	slli	t6, t6, 10
	sw	t6, 212(sp)                     # 4-byte Folded Spill
	lui	s5, 522240
	fmv.w.x	ft8, s5
	lui	a4, 782336
	fmv.w.x	ft9, a4
	lui	a4, 258048
	fmv.w.x	ft10, a4
	add	t0, a0, t0
	sw	t0, 208(sp)                     # 4-byte Folded Spill
	add	a5, a0, a5
	sw	a5, 36(sp)                      # 4-byte Folded Spill
	add	t6, a0, t1
	andi	a5, s1, 12
	sw	a5, 144(sp)                     # 4-byte Folded Spill
	slli	a5, a5, 8
	add	a5, a5, a0
	srli	t0, t4, 4
	slli	t1, t0, 5
	add	t1, t2, t1
	add	t2, a0, t2
	sw	t2, 140(sp)                     # 4-byte Folded Spill
	add	t1, t1, a0
	add	a0, a0, t3
	lw	a4, 28(sp)                      # 4-byte Folded Reload
	add	s6, a4, t3
	add	s4, a4, a1
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	add	a2, a4, a2
	sw	a2, 128(sp)                     # 4-byte Folded Spill
	lw	a4, 288(sp)                     # 4-byte Folded Reload
	add	a4, a5, a4
	addi	a2, a5, 512
	sw	a2, 124(sp)                     # 4-byte Folded Spill
	slli	t0, t0, 6
	add	t0, t0, a3
	sw	t6, 148(sp)                     # 4-byte Folded Spill
	add	t6, t6, a3
	sw	t6, 252(sp)                     # 4-byte Folded Spill
	add	a3, a0, a3
	add	t5, a0, t5
	sw	t5, 120(sp)                     # 4-byte Folded Spill
	add	t0, a0, t0
	addi	a0, a0, 704
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 128
	sw	a0, 248(sp)                     # 4-byte Folded Spill
	addi	a0, a4, 448
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	addi	s7, t0, 192
	addi	t2, t1, 32
	andi	a0, s1, 7
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	sw	s1, 24(sp)                      # 4-byte Folded Spill
	or	s0, s1, s0
	sw	s0, 104(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	lui	s8, 4096
	li	s2, 120
	lui	t1, 817152
	lui	a4, 256
	li	s11, 48
	lw	s1, 56(sp)                      # 4-byte Folded Reload
	mv	t0, s1
	lw	s3, 204(sp)                     # 4-byte Folded Reload
	sw	s6, 136(sp)                     # 4-byte Folded Spill
	sw	s4, 132(sp)                     # 4-byte Folded Spill
.LBB0_10:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_14 Depth 2
                                        #     Child Loop BB0_52 Depth 2
                                        #     Child Loop BB0_66 Depth 2
                                        #     Child Loop BB0_74 Depth 2
	#APP
	.insn r 11, 4, 0, zero, s3, a6
	#NO_APP
	addi	a0, s1, 8
	sw	a0, 260(sp)                     # 4-byte Folded Spill
	sltu	a0, a0, a1
	vx_split_n	a1, a0
	beqz	a0, .LBB0_13
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, s3, a0
	#NO_APP
	andi	a0, s1, 8
	seqz	a0, a0
	slli	t6, a0, 11
	lw	a2, 208(sp)                     # 4-byte Folded Reload
	add	t6, a2, t6
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	lw	a3, 260(sp)                     # 4-byte Folded Reload
	add	a2, a3, a2
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	lw	a5, 56(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a5, a2
	#NO_APP
	slli	a0, a0, 10
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	add	a0, a3, a0
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a0
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a0, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_13:                               # %join_stub178
                                        #   in Loop: Header=BB0_10 Depth=1
	sw	t0, 244(sp)                     # 4-byte Folded Spill
	andi	a0, t0, 1
	slli	a2, a0, 10
	sw	a2, 240(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 11
	vx_join	a1
	#APP
	csrr	a1, tid
	#NO_APP
	#APP
	csrr	a3, ng
	#NO_APP
	lw	a2, 208(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	srli	t4, a1, 1
	slli	a2, a1, 1
	sw	a3, 236(sp)                     # 4-byte Folded Spill
	sub	a0, a0, a3
	andi	a1, a1, 1
	andi	a2, a2, 2
	sw	a2, 228(sp)                     # 4-byte Folded Spill
	slli	a3, t4, 8
	slli	a2, a1, 2
	or	a1, a3, a2
	lw	a3, 124(sp)                     # 4-byte Folded Reload
	sw	a1, 232(sp)                     # 4-byte Folded Spill
	add	a3, a3, a1
	li	a5, -8
	fmv.s	ft0, fa6
	fmv.s	ft1, fa6
	fmv.s	ft2, fa6
	fmv.s	ft3, fa6
	fmv.s	ft4, fa6
	fmv.s	ft5, fa6
	fmv.s	ft6, fa6
	fmv.s	ft7, fa6
	lw	t0, 104(sp)                     # 4-byte Folded Reload
.LBB0_14:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -512(a3)
	flw	fs9, -504(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a0, s8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	addi	a5, a5, 8
	addi	a0, a0, 16
	addi	a3, a3, 16
	bltu	a5, s2, .LBB0_14
# %bb.15:                               #   in Loop: Header=BB0_10 Depth=1
	slli	a0, t4, 5
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	add	a0, a0, a2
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
	slt	a1, t0, s1
	vx_split	a0, a1
.Lpcrel_hi0:
	auipc	s4, %pcrel_hi(.LCPI0_0)
	fmv.s	fa5, fa7
	bnez	a1, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(s4)
	fmul.s	fa5, fa5, fa4
.LBB0_17:                               # %join_stub177
                                        #   in Loop: Header=BB0_10 Depth=1
	slli	a1, t4, 3
	sw	a1, 220(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a1, s1, t0
	vx_split_n	a0, a1
	fmv.s	fa3, fa7
	beqz	a1, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(s4)
	fmul.s	fa3, fa4, fa3
.LBB0_19:                               # %join_stub176
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a0
	addi	a0, s1, 2
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.s	fa4, fa7
	bnez	a1, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s4)
	fmul.s	fa4, fa4, fa2
.LBB0_21:                               # %join_stub175
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, s1, 3
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.s	fa5, fa7
	bnez	a1, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s4)
	fmul.s	fa5, fa5, fa2
.LBB0_23:                               # %join_stub174
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s1, 4
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.s	fa4, fa7
	bnez	a1, .LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s4)
	fmul.s	fa4, fa4, fa2
.LBB0_25:                               # %join_stub173
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s1, 5
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.s	fa5, fa7
	bnez	a1, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s4)
	fmul.s	fa5, fa5, fa2
.LBB0_27:                               # %join_stub172
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s1, 6
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.s	fa4, fa7
	bnez	a1, .LBB0_29
# %bb.28:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s4)
	fmul.s	fa4, fa4, fa2
.LBB0_29:                               # %join_stub171
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, s1, 7
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.s	fa3, fa7
	bnez	a1, .LBB0_31
# %bb.30:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s4)
	fmul.s	fa3, fa3, fa2
.LBB0_31:                               # %join_stub170
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa5, fa5, fa4
	vx_join	a0
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi1:
	auipc	a5, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	s3, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a0, %pcrel_hi(.LCPI0_3)
	sw	a0, 288(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a0, %pcrel_hi(.LCPI0_4)
	sw	a0, 284(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a0, %pcrel_hi(.LCPI0_5)
	sw	a0, 280(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a0, %pcrel_hi(.LCPI0_6)
	sw	a0, 276(sp)                     # 4-byte Folded Spill
	fsw	fa5, 0(s6)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 256(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	flw	fa4, 0(s6)
.Lpcrel_hi7:
	auipc	a1, %pcrel_hi(.LCPI0_7)
	sw	a1, 272(sp)                     # 4-byte Folded Spill
.Lpcrel_hi8:
	auipc	a1, %pcrel_hi(.LCPI0_8)
	sw	a1, 268(sp)                     # 4-byte Folded Spill
.Lpcrel_hi9:
	auipc	a1, %pcrel_hi(.LCPI0_9)
	sw	a1, 264(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(s6)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	flw	fa4, 0(a0)
	flw	fa3, 0(s6)
.Lpcrel_hi10:
	auipc	s6, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	a1, %pcrel_hi(.LCPI0_11)
	lui	a0, 260096
	fmv.w.x	fa5, a0
	fsub.s	fa3, fa4, fa3
	feq.s	a0, fa3, fa3
	xori	a0, a0, 1
	vx_split	a2, a0
	lui	a3, 520192
	fmv.w.x	fa4, a3
	bnez	a0, .LBB0_45
# %bb.32:                               #   in Loop: Header=BB0_10 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	a0, fa2, fa3
	vx_split	a3, a0
	fmv.w.x	fa2, s5
	bnez	a0, .LBB0_44
# %bb.33:                               #   in Loop: Header=BB0_10 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(s3)
	flt.s	t0, fa3, fa2
	vx_split	a0, t0
	fmv.w.x	fa2, zero
	bnez	t0, .LBB0_43
# %bb.34:                               #   in Loop: Header=BB0_10 Depth=1
	lw	t0, 288(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(t0)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	t0, fa0, fa1
	lui	t3, 258048
	fmv.w.x	fa2, t3
	xor	t0, t0, zero
	snez	t0, t0
	vx_split	t5, t0
	fmv.s	fa0, fa2
	bnez	t0, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_10 Depth=1
	lui	t0, 782336
	fmv.w.x	fa0, t0
.LBB0_36:                               #   in Loop: Header=BB0_10 Depth=1
	fadd.s	fa1, fa1, fa0
	lw	t0, 284(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t0)
	lw	t0, 280(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(t0)
	lw	t0, 276(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(t0)
	lw	t0, 272(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t0)
	fcvt.w.s	t6, fa1, rtz
	fcvt.s.w	fa1, t6
	fmadd.s	fa3, fa1, fa0, fa3
	lw	t0, 268(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t0)
	fmadd.s	fa3, fa1, ft0, fa3
	lw	t0, 264(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s6)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(a1)
	vx_join	t5
	slti	t0, t6, 128
	xori	t0, t0, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	t5, t0
	beqz	t0, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_10 Depth=1
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
	j	.LBB0_42
.LBB0_38:                               #   in Loop: Header=BB0_10 Depth=1
	slti	t3, t6, -126
	slli	t6, t6, 23
	vx_split_n	t0, t3
	beqz	t3, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_10 Depth=1
	lui	t3, 309248
	add	t6, t6, t3
	fmv.w.x	fa2, t6
	fmul.s	fa3, fa3, fa2
	lui	t3, 210944
	fmv.w.x	fa2, t3
	fmul.s	fa2, fa3, fa2
	j	.LBB0_41
.LBB0_40:                               #   in Loop: Header=BB0_10 Depth=1
	lui	t3, 260096
	add	t6, t6, t3
	fmv.w.x	fa2, t6
	fmul.s	fa2, fa3, fa2
.LBB0_41:                               # %join_stub
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	t0
.LBB0_42:                               # %join_stub156
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	t5
.LBB0_43:                               # %join_stub157
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a0
.LBB0_44:                               # %join_stub158
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a3
	fmv.s	fa3, fa2
.LBB0_45:                               # %join_stub169
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a2
	sw	t4, 224(sp)                     # 4-byte Folded Spill
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	or	s1, s1, a0
	csrr	s5, tmask
	lw	t5, 152(sp)                     # 4-byte Folded Reload
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	lw	a2, 248(sp)                     # 4-byte Folded Reload
	j	.LBB0_52
.LBB0_46:                               #   in Loop: Header=BB0_52 Depth=2
	fadd.s	fa2, fa2, fa1
	lw	t0, 284(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(t0)
	lw	t0, 280(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(t0)
	lw	t0, 276(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(t0)
	lw	t0, 272(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(t0)
	fcvt.w.s	t0, fa2, rtz
	fcvt.s.w	fa2, t0
	fmadd.s	fa3, fa2, fa1, fa3
	lw	t3, 268(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t3)
	fmadd.s	fa3, fa2, fa0, fa3
	lw	t3, 264(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(t3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(s6)
	fmadd.s	ft0, fa3, ft1, ft0
	fmadd.s	fa1, fa3, ft0, fa1
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(a1)
	vx_join	t6
	slti	t3, t0, 128
	xori	t3, t3, 1
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, ft10
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	t6, t3
	beqz	t3, .LBB0_59
# %bb.47:                               #   in Loop: Header=BB0_52 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_48:                               # %join_stub160
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	t6
.LBB0_49:                               # %join_stub161
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	s10
.LBB0_50:                               # %join_stub162
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	a0
	fmv.s	fa3, fa2
.LBB0_51:                               # %join_stub167
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	s0
	fsw	fa3, 0(a2)
	addi	a2, a2, 64
	addi	a3, a3, 8
	addi	t5, t5, 2
	xor	a0, a2, s7
	seqz	a0, a0
	vx_pred_n	a0, s5
	bnez	a0, .LBB0_63
.LBB0_52:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	t0, t5, s1
	vx_split	a0, t0
	fmv.s	fa3, fa7
	bnez	t0, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_52 Depth=2
	flw	fa3, -640(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(s4)
	fmul.s	fa3, fa3, fa2
.LBB0_54:                               # %join_stub168
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	a0
	flw	fa2, 0(a3)
	fsub.s	fa3, fa3, fa2
	feq.s	a0, fa3, fa3
	xori	a0, a0, 1
	vx_split	s0, a0
	bnez	a0, .LBB0_51
# %bb.55:                               #   in Loop: Header=BB0_52 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a5)
	flt.s	t0, fa2, fa3
	vx_split	a0, t0
	fmv.s	fa2, ft8
	bnez	t0, .LBB0_50
# %bb.56:                               #   in Loop: Header=BB0_52 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(s3)
	flt.s	t0, fa3, fa2
	vx_split	s10, t0
	fmv.s	fa2, fa6
	bnez	t0, .LBB0_49
# %bb.57:                               #   in Loop: Header=BB0_52 Depth=2
	lw	t0, 288(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(t0)
	fmul.s	fa2, fa3, fa2
	fle.s	t0, fa6, fa2
	xor	t0, t0, zero
	snez	t0, t0
	vx_split	t6, t0
	fmv.s	fa1, ft10
	bnez	t0, .LBB0_46
# %bb.58:                               #   in Loop: Header=BB0_52 Depth=2
	fmv.s	fa1, ft9
	j	.LBB0_46
.LBB0_59:                               #   in Loop: Header=BB0_52 Depth=2
	slti	t4, t0, -126
	slli	t0, t0, 23
	vx_split_n	t3, t4
	beqz	t4, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_52 Depth=2
	lui	t4, 309248
	add	t0, t0, t4
	fmv.w.x	fa2, t0
	fmul.s	fa3, fa3, fa2
	lui	t0, 210944
	fmv.w.x	fa2, t0
	fmul.s	fa2, fa3, fa2
	j	.LBB0_62
.LBB0_61:                               #   in Loop: Header=BB0_52 Depth=2
	lui	t4, 260096
	add	t0, t0, t4
	fmv.w.x	fa2, t0
	fmul.s	fa2, fa3, fa2
.LBB0_62:                               # %join_stub159
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	t3
	j	.LBB0_48
.LBB0_63:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	s4, 132(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(s4)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	csrr	a0, tmask
	lw	a1, 248(sp)                     # 4-byte Folded Reload
	lw	a2, 140(sp)                     # 4-byte Folded Reload
	lw	s3, 204(sp)                     # 4-byte Folded Reload
	lui	s5, 522240
	lw	s6, 136(sp)                     # 4-byte Folded Reload
	li	s0, 126
	lui	s1, 2048
	j	.LBB0_66
.LBB0_64:                               #   in Loop: Header=BB0_66 Depth=2
	slli	t0, t4, 18
	srli	t0, t0, 31
	add	t4, t4, ra
	add	t0, t4, t0
	srli	t0, t0, 13
	or	a3, t0, a3
.LBB0_65:                               # %join_stub166
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	a5
	sh	a3, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a3, a2, t2
	seqz	a3, a3
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_73
.LBB0_66:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a3, 0(a1)
	slli	a5, a3, 1
	srli	a3, a3, 31
	srli	t4, a5, 1
	slli	a3, a3, 15
	add	a5, t4, t1
	srli	a5, a5, 24
	sltiu	t0, a5, 15
	vx_split	a5, t0
	bnez	t0, .LBB0_64
# %bb.67:                               #   in Loop: Header=BB0_66 Depth=2
	sltu	t3, t4, s9
	vx_split	t0, t3
	bnez	t3, .LBB0_72
# %bb.68:                               #   in Loop: Header=BB0_66 Depth=2
	srli	t5, t4, 23
	sltiu	t6, t5, 113
	vx_split_n	t3, t6
	beqz	t6, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_66 Depth=2
	sub	t6, s0, t5
	slli	t4, t4, 9
	li	s10, 125
	sub	t5, s10, t5
	srli	t4, t4, 9
	li	s10, -1
	sll	t5, s10, t5
	or	t4, t4, s1
	not	t5, t5
	add	t5, t4, t5
	srl	t4, t4, t6
	andi	t4, t4, 1
	add	t4, t5, t4
	srl	t4, t4, t6
	or	a3, t4, a3
	j	.LBB0_71
.LBB0_70:                               #   in Loop: Header=BB0_66 Depth=2
	sltu	t5, s5, t4
	slli	t4, t4, 10
	srli	t4, t4, 23
	lw	t6, 216(sp)                     # 4-byte Folded Reload
	or	t4, t4, t6
	czero.eqz	t4, t4, t5
	lw	t6, 212(sp)                     # 4-byte Folded Reload
	czero.nez	t5, t6, t5
	or	a3, t5, a3
	or	a3, t4, a3
.LBB0_71:                               # %join_stub163
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	t3
.LBB0_72:                               # %join_stub164
                                        #   in Loop: Header=BB0_66 Depth=2
	vx_join	t0
	j	.LBB0_65
.LBB0_73:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 144(sp)                     # 4-byte Folded Reload
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	lw	a3, 228(sp)                     # 4-byte Folded Reload
	slli	a1, a3, 1
	lw	a5, 220(sp)                     # 4-byte Folded Reload
	or	a2, a5, a3
	add	a3, a5, a3
	slli	a5, a5, 1
	lw	t0, 116(sp)                     # 4-byte Folded Reload
	lw	t3, 240(sp)                     # 4-byte Folded Reload
	add	t0, t0, t3
	lw	t3, 156(sp)                     # 4-byte Folded Reload
	add	a1, t3, a1
	slli	a2, a2, 1
	slli	a3, a3, 1
	slli	t4, a0, 2
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	sub	a0, t0, a0
	add	a5, a1, a5
	add	t0, t3, a2
	add	t3, a3, t3
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	add	t4, a1, t4
	lw	t6, 112(sp)                     # 4-byte Folded Reload
	lw	a1, 232(sp)                     # 4-byte Folded Reload
	add	t6, t6, a1
	li	s0, -16
.LBB0_74:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a5)
	flw	fa5, 0(t4)
	flw	fa4, -512(t6)
	flw	fa3, -504(t6)
	flw	fa2, -496(t6)
	flw	fa1, -488(t6)
	flw	ft1, 0(t6)
	flw	ft3, 8(t6)
	flw	ft5, 16(t6)
	flw	ft7, 24(t6)
	flw	fa0, -480(t6)
	flw	ft11, -472(t6)
	flw	fs1, -464(t6)
	flw	fs2, -456(t6)
	flw	fs3, 32(t6)
	flw	fs4, 40(t6)
	flw	fs5, 48(t6)
	flw	fs6, 56(t6)
	flw	fs7, 8(t4)
	flw	fs9, 8(t0)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, ft11
	fmul.s	fa2, fa5, fs1
	fmul.s	fa4, fa5, fs2
	flw	fs10, 32(t3)
	flw	fs11, 40(t3)
	fmul.s	ft1, ft1, fs7
	fmul.s	ft3, fs7, ft3
	fmul.s	ft5, fs7, ft5
	fmul.s	ft7, fs7, ft7
	fmul.s	fs1, fs7, fs3
	fmul.s	fa1, fs7, fs4
	fmul.s	fa3, fs7, fs5
	fmul.s	fa5, fs7, fs6
	or	a1, a0, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	fsw	ft0, -512(t6)
	fsw	ft2, -504(t6)
	fsw	ft4, -496(t6)
	fsw	ft6, -488(t6)
	fsw	ft1, 0(t6)
	fsw	ft3, 8(t6)
	fsw	ft5, 16(t6)
	fsw	ft7, 24(t6)
	fsw	fs0, -480(t6)
	fsw	fa0, -472(t6)
	fsw	fa2, -464(t6)
	fsw	fa4, -456(t6)
	fsw	fs1, 32(t6)
	fsw	fa1, 40(t6)
	fsw	fa3, 48(t6)
	fsw	fa5, 56(t6)
	addi	s0, s0, 16
	addi	a0, a0, 256
	addi	t6, t6, 64
	bltu	s0, s11, .LBB0_74
# %bb.75:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	flw	fa3, 0(s4)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	flw	fa5, 0(s6)
	lw	a0, 256(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	t0, 244(sp)                     # 4-byte Folded Reload
	addi	t0, t0, 1
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	lw	s1, 260(sp)                     # 4-byte Folded Reload
	slt	a0, s1, a1
	xori	a0, a0, 1
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	vx_pred_n	a0, a2
	beqz	a0, .LBB0_10
# %bb.76:                               # %.loopexit.loopexit
	lw	s1, 24(sp)                      # 4-byte Folded Reload
	lw	t3, 32(sp)                      # 4-byte Folded Reload
	lw	t4, 20(sp)                      # 4-byte Folded Reload
	lw	t5, 16(sp)                      # 4-byte Folded Reload
	lw	t1, 12(sp)                      # 4-byte Folded Reload
	lw	a4, 28(sp)                      # 4-byte Folded Reload
	lw	t0, 60(sp)                      # 4-byte Folded Reload
.LBB0_77:                               # %.loopexit
	slli	a0, t5, 16
	add	a0, t4, a0
	lui	a1, 1
	add	a1, a4, a1
	csrr	a2, tmask
	j	.LBB0_79
.LBB0_78:                               # %join_stub165
                                        #   in Loop: Header=BB0_79 Depth=1
	vx_join	a3
	sltiu	a3, s1, 1008
	addi	s1, s1, 16
	addi	a1, a1, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_81
.LBB0_79:                               # =>This Inner Loop Header: Depth=1
	srli	a5, s1, 6
	andi	a3, s1, 63
	or	a6, a5, t3
	or	a4, a3, t0
	slti	a3, a6, 128
	slti	a7, a4, 128
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_78
# %bb.80:                               #   in Loop: Header=BB0_79 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 9
	add	a5, t1, a5
	flw	fa5, 0(a1)
	flw	fa4, 0(a5)
	add	a6, a0, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_78
.LBB0_81:
	lw	ra, 492(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 496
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
