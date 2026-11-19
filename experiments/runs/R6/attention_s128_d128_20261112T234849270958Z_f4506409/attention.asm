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
	addi	sp, sp, -480
	sw	ra, 476(sp)                     # 4-byte Folded Spill
	sw	a0, 304(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t2, 24(a0)
	sw	a1, 300(sp)
	sw	a2, 296(sp)
	sw	a3, 292(sp)
	sw	t2, 288(sp)
	#APP
	csrr	a2, 3286
	#NO_APP
	sw	a2, 284(sp)
	#APP
	csrr	t3, 3287
	#NO_APP
	sw	t3, 280(sp)
	#APP
	csrr	a1, 3288
	#NO_APP
	sw	a1, 276(sp)
	#APP
	csrr	s0, 3283
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	#APP
	csrr	s4, 3282
	#NO_APP
	#APP
	csrr	s5, 3280
	#NO_APP
	#APP
	csrr	a3, 3281
	#NO_APP
	addi	t4, s5, 256
	slli	t1, a2, 4
	slli	a4, t4, 4
	sw	a3, 80(sp)                      # 4-byte Folded Spill
	bnez	a3, .LBB0_2
# %bb.1:
	li	a2, 0
	slli	a3, t3, 7
	lui	a5, 524288
	add	a3, a3, t1
	addi	a5, a5, 1
	#APP
	.insn r 11, 6, 0, a5, t4, a5
	#NO_APP
	mv	t6, a0
	#APP
	.insn r4 43, 0, 0, t6, a4, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	slli	a2, t3, 7
	sw	a2, 36(sp)                      # 4-byte Folded Spill
	lui	a5, 1
	#APP
	.insn r 11, 4, 0, zero, t4, s4
	#NO_APP
	slli	a2, s0, 2
	li	a6, 1023
	addi	t5, a5, 64
	add	a3, a2, a0
	sub	a6, a6, s0
	add	a5, a3, a5
	srli	a6, a6, 4
	add	a7, a3, t5
	slli	a6, a6, 6
	add	a6, a7, a6
	csrr	a7, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	addi	a5, a5, 64
	xor	t0, a5, a6
	seqz	t0, t0
	vx_pred_n	t0, a7
	beqz	t0, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lui	a5, 2
	lui	a6, 1046528
	add	a7, a3, a5
	addi	a5, a5, 64
	sw	a7, 248(sp)                     # 4-byte Folded Spill
	sw	a6, 0(a7)
	add	t0, a0, a5
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	add	a5, t0, a2
	sw	a5, 196(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	addi	a6, t1, 16
	blez	a6, .LBB0_7
# %bb.5:
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	slti	a7, a6, 128
	li	a5, 128
	czero.nez	a5, a5, a7
	czero.eqz	a6, a6, a7
	sw	t1, 16(sp)                      # 4-byte Folded Spill
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	sw	t4, 204(sp)                     # 4-byte Folded Spill
	sw	t2, 8(sp)                       # 4-byte Folded Spill
	sw	t3, 4(sp)                       # 4-byte Folded Spill
	sw	t0, 0(sp)                       # 4-byte Folded Spill
	sw	t5, 272(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_8
# %bb.6:                                # %._crit_edge
	addi	a3, a4, 1
	sw	a3, 32(sp)                      # 4-byte Folded Spill
	slli	a1, a1, 6
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	addi	a4, a4, 2
	sw	a4, 28(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_7:
	slli	t4, a1, 6
	j	.LBB0_69
.LBB0_8:
	li	a7, 0
	lui	t0, 524288
	lui	t1, 2
	slli	t3, t3, 7
	addi	t0, t0, 2
	addi	t6, t1, 128
	#APP
	.insn r 11, 6, 0, t0, t4, t0
	#NO_APP
	add	t6, a0, t6
	addi	a3, a4, 1
	sw	a3, 32(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a3, a7, t3
	#NO_APP
	lui	a7, 3
	slli	a3, a1, 6
	addi	a4, a4, 2
	addi	a1, a7, 1344
	add	a1, a0, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	sw	t3, 36(sp)                      # 4-byte Folded Spill
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	sw	a4, 28(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a4, a3, t3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_9:
	sw	zero, 40(sp)                    # 4-byte Folded Spill
	or	a1, a6, a5
	sw	a1, 200(sp)                     # 4-byte Folded Spill
	lui	a6, 2
	lui	a1, 3
	slli	a7, s0, 3
	lui	a5, 4
	slli	a4, s0, 5
	slli	t0, s0, 1
	lui	t1, 1046528
	andi	a7, a7, 96
	addi	t2, a5, -704
	add	t3, a0, a4
	addi	t4, a1, 132
	addi	t5, a1, 136
	addi	t6, a1, 140
	addi	s1, a1, 144
	addi	s2, a1, 148
	addi	s3, a1, 152
	addi	s6, a1, 156
	addi	s7, a1, 768
	addi	s8, a1, 772
	addi	s9, a1, 776
	addi	s10, a1, 780
	addi	s11, a1, 784
	addi	ra, a1, 788
	addi	a3, a1, 792
	fmv.w.x	fs2, t1
	addi	t1, a1, 796
	add	t4, t3, t4
	sw	t4, 76(sp)                      # 4-byte Folded Spill
	add	t5, t3, t5
	sw	t5, 72(sp)                      # 4-byte Folded Spill
	add	t6, t3, t6
	sw	t6, 68(sp)                      # 4-byte Folded Spill
	add	s1, t3, s1
	sw	s1, 64(sp)                      # 4-byte Folded Spill
	add	s2, t3, s2
	sw	s2, 60(sp)                      # 4-byte Folded Spill
	add	s3, t3, s3
	sw	s3, 56(sp)                      # 4-byte Folded Spill
	add	s6, t3, s6
	sw	s6, 52(sp)                      # 4-byte Folded Spill
	add	s7, t3, s7
	sw	s7, 192(sp)                     # 4-byte Folded Spill
	add	s8, t3, s8
	sw	s8, 188(sp)                     # 4-byte Folded Spill
	add	s9, t3, s9
	sw	s9, 184(sp)                     # 4-byte Folded Spill
	add	s10, t3, s10
	sw	s10, 180(sp)                    # 4-byte Folded Spill
	add	s11, t3, s11
	sw	s11, 176(sp)                    # 4-byte Folded Spill
	add	ra, t3, ra
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	add	a3, t3, a3
	sw	a3, 168(sp)                     # 4-byte Folded Spill
	add	t1, t3, t1
	sw	t1, 164(sp)                     # 4-byte Folded Spill
	slli	a3, a7, 1
	add	t0, t0, t2
	add	a3, a0, a3
	add	a3, a3, t2
	sw	a3, 160(sp)                     # 4-byte Folded Spill
	li	a3, 127
	sub	a3, a3, s0
	addi	t1, a6, 128
	add	t1, a0, t1
	sw	t1, 208(sp)                     # 4-byte Folded Spill
	addi	t1, a1, 1344
	add	t1, a0, t1
	sw	t1, 24(sp)                      # 4-byte Folded Spill
	srli	t1, s0, 3
	slli	t2, t1, 2
	add	t2, t2, a0
	add	a6, t2, a6
	sw	a6, 156(sp)                     # 4-byte Folded Spill
	addi	a6, a1, 128
	add	t2, t2, a6
	add	a6, a0, a6
	addi	t3, a1, 704
	add	t6, a0, t3
	andi	t3, s0, 12
	sw	t3, 148(sp)                     # 4-byte Folded Spill
	slli	t3, t3, 8
	add	t3, t3, a0
	srli	a3, a3, 4
	slli	t4, a3, 5
	add	t4, t0, t4
	add	t0, a0, t0
	sw	t0, 144(sp)                     # 4-byte Folded Spill
	add	a0, t4, a0
	fmv.w.x	fs3, zero
	addi	t0, a1, 640
	addi	a1, a1, 1280
	addi	t4, a5, -448
	addi	a5, a5, -384
	lw	t5, 16(sp)                      # 4-byte Folded Reload
	add	s1, t1, t5
	lui	t1, 524288
	addi	t1, t1, 2
	sw	t1, 20(sp)                      # 4-byte Folded Spill
	lui	t1, 522240
	fmv.w.x	fs4, t1
	lui	t1, 782336
	fmv.w.x	fs5, t1
	slli	a7, a7, 2
	lw	t1, 12(sp)                      # 4-byte Folded Reload
	add	s2, t1, t0
	add	a1, t1, a1
	sw	a1, 244(sp)                     # 4-byte Folded Spill
	add	t4, t1, t4
	sw	t4, 132(sp)                     # 4-byte Folded Spill
	add	a5, t1, a5
	sw	a5, 128(sp)                     # 4-byte Folded Spill
	add	a7, a6, a7
	sw	a7, 124(sp)                     # 4-byte Folded Spill
	add	a1, a6, a4
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	lw	a1, 272(sp)                     # 4-byte Folded Reload
	add	a1, t3, a1
	addi	a5, t3, 512
	sw	a5, 120(sp)                     # 4-byte Folded Spill
	sw	t6, 152(sp)                     # 4-byte Folded Spill
	add	t1, t6, a2
	add	a2, a6, a2
	addi	a5, a6, 1216
	sw	a5, 108(sp)                     # 4-byte Folded Spill
	slli	a3, a3, 1
	addi	a5, t2, 512
	sw	a5, 104(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 448
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	sw	s1, 140(sp)                     # 4-byte Folded Spill
	add	a3, s1, a3
	addi	s8, a3, 2
	addi	s10, a0, 32
	andi	a0, s0, 7
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	or	a6, s0, t5
	csrr	a0, tmask
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	lui	s6, 4096
	li	s1, 120
	lui	s11, 256
	li	s9, 48
	sw	a2, 112(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 640
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	mv	a7, a2
	lw	a3, 204(sp)                     # 4-byte Folded Reload
	sw	s2, 136(sp)                     # 4-byte Folded Spill
	sw	t1, 116(sp)                     # 4-byte Folded Spill
	sw	a6, 92(sp)                      # 4-byte Folded Spill
.LBB0_10:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_14 Depth 2
                                        #     Child Loop BB0_52 Depth 2
                                        #     Child Loop BB0_64 Depth 2
                                        #     Child Loop BB0_66 Depth 2
	#APP
	.insn r 11, 4, 0, zero, a3, s4
	#NO_APP
	addi	t0, a2, 8
	sltu	a0, t0, a1
	vx_split_n	a1, a0
	beqz	a0, .LBB0_13
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a0, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a3, a0
	#NO_APP
	andi	a0, a2, 8
	seqz	a0, a0
	slli	t6, a0, 11
	lw	a3, 208(sp)                     # 4-byte Folded Reload
	add	t6, a3, t6
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	add	a3, t0, a3
	lw	a4, 32(sp)                      # 4-byte Folded Reload
	lw	a5, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a4, a5, a3
	#NO_APP
	slli	a0, a0, 10
	lw	a4, 24(sp)                      # 4-byte Folded Reload
	add	a0, a4, a0
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a0
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	lw	a4, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a4, a0, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_13:                               # %join_stub177
                                        #   in Loop: Header=BB0_10 Depth=1
	andi	a0, a7, 1
	slli	a3, a0, 10
	sw	a3, 232(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 11
	vx_join	a1
	#APP
	csrr	a1, tid
	#NO_APP
	#APP
	csrr	a4, ng
	#NO_APP
	lw	a3, 208(sp)                     # 4-byte Folded Reload
	add	a0, a3, a0
	srli	t2, a1, 1
	slli	a3, a1, 1
	sw	a4, 228(sp)                     # 4-byte Folded Spill
	sub	a0, a0, a4
	andi	a1, a1, 1
	andi	a3, a3, 2
	sw	a3, 220(sp)                     # 4-byte Folded Spill
	slli	a4, t2, 8
	slli	a3, a1, 2
	or	a1, a4, a3
	lw	a4, 120(sp)                     # 4-byte Folded Reload
	sw	a1, 224(sp)                     # 4-byte Folded Spill
	add	a4, a4, a1
	li	a5, -8
	fmv.s	ft0, fs3
	fmv.s	ft1, fs3
	fmv.s	ft2, fs3
	fmv.s	ft3, fs3
	fmv.s	ft4, fs3
	fmv.s	ft5, fs3
	fmv.s	ft6, fs3
	fmv.s	ft7, fs3
.LBB0_14:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -512(a4)
	flw	fs9, -504(a4)
	flw	fs10, 0(a4)
	flw	fs11, 8(a4)
	or	a1, a0, s6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	addi	a5, a5, 8
	addi	a0, a0, 16
	addi	a4, a4, 16
	bltu	a5, s1, .LBB0_14
# %bb.15:                               #   in Loop: Header=BB0_10 Depth=1
	slli	a0, t2, 5
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	add	a0, a0, a3
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	slt	a3, a6, a2
	vx_split	a1, a3
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_0)
	fmv.s	fa5, fs2
	bnez	a3, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a3)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa5, fa5, fa4
.LBB0_17:                               # %join_stub176
                                        #   in Loop: Header=BB0_10 Depth=1
	slli	a3, t2, 3
	sw	a3, 212(sp)                     # 4-byte Folded Spill
	vx_join	a1
	slt	a3, a2, a6
	vx_split_n	a1, a3
	fmv.s	fa3, fs2
	beqz	a3, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a3, 76(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a3)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa4, fa3
.LBB0_19:                               # %join_stub175
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a1
	addi	a1, a2, 2
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.s	fa4, fs2
	bnez	a3, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a3, 72(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_21:                               # %join_stub174
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a1
	addi	a1, a2, 3
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.s	fa5, fs2
	bnez	a3, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a3, 68(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa5, fa5, fa2
.LBB0_23:                               # %join_stub173
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, a2, 4
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.s	fa4, fs2
	bnez	a3, .LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a3, 64(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_25:                               # %join_stub172
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a1
	addi	a1, a2, 5
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.s	fa5, fs2
	bnez	a3, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a3, 60(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa5, fa5, fa2
.LBB0_27:                               # %join_stub171
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, a2, 6
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.s	fa4, fs2
	bnez	a3, .LBB0_29
# %bb.28:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a3, 56(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_29:                               # %join_stub170
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a1
	addi	a1, a2, 7
	slt	a3, a6, a1
	vx_split	a1, a3
	fmv.s	fa3, fs2
	bnez	a3, .LBB0_31
# %bb.30:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a3, 52(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa3, fa2
.LBB0_31:                               # %join_stub169
                                        #   in Loop: Header=BB0_10 Depth=1
	sw	t2, 216(sp)                     # 4-byte Folded Spill
	sw	t0, 236(sp)                     # 4-byte Folded Spill
	sw	a7, 240(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	vx_join	a1
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a3, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a4, %pcrel_hi(.LCPI0_3)
	sw	a4, 272(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a4, %pcrel_hi(.LCPI0_4)
	sw	a4, 268(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a4, %pcrel_hi(.LCPI0_5)
	sw	a4, 264(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a4, %pcrel_hi(.LCPI0_6)
	sw	a4, 260(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	a4, %pcrel_hi(.LCPI0_7)
	sw	a4, 256(sp)                     # 4-byte Folded Spill
.Lpcrel_hi8:
	auipc	a4, %pcrel_hi(.LCPI0_8)
	sw	a4, 252(sp)                     # 4-byte Folded Spill
.Lpcrel_hi9:
	auipc	t2, %pcrel_hi(.LCPI0_9)
	fsw	fa5, 0(s2)
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	a4, 248(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a4)
	flw	fa3, 0(s2)
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	t4, %pcrel_hi(.LCPI0_11)
	lui	a4, 260096
	fmv.w.x	fa5, a4
	fmax.s	fa3, fa4, fa3
	fsub.s	fa3, fa4, fa3
	feq.s	a4, fa3, fa3
	xori	a4, a4, 1
	vx_split	t5, a4
	lui	a5, 520192
	fmv.w.x	fa4, a5
	bnez	a4, .LBB0_45
# %bb.32:                               #   in Loop: Header=BB0_10 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a5, fa2, fa3
	vx_split	a4, a5
	lui	a6, 522240
	fmv.w.x	fa2, a6
	bnez	a5, .LBB0_44
# %bb.33:                               #   in Loop: Header=BB0_10 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a3)
	flt.s	a5, fa3, fa2
	vx_split	t6, a5
	fmv.w.x	fa2, zero
	bnez	a5, .LBB0_43
# %bb.34:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a5, 272(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a5)
	lui	a5, 258048
	fmv.w.x	fa2, a5
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	a5, fa0, fa1
	xor	a5, a5, zero
	snez	a6, a5
	vx_split	a5, a6
	fmv.s	fa0, fa2
	bnez	a6, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_10 Depth=1
	lui	a6, 782336
	fmv.w.x	fa0, a6
.LBB0_36:                               #   in Loop: Header=BB0_10 Depth=1
	fadd.s	fa1, fa1, fa0
	lw	a6, 268(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(a6)
	lw	a6, 264(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(a6)
	lw	a6, 260(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a6)
	lw	a6, 256(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(a6)
	fcvt.w.s	a6, fa1, rtz
	fcvt.s.w	fa1, a6
	fmadd.s	fa3, fa1, fa0, fa3
	lw	a7, 252(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(a7)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t3)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	vx_join	a5
	slti	a5, a6, 128
	xori	a7, a5, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	a5, a7
	beqz	a7, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_10 Depth=1
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
	j	.LBB0_42
.LBB0_38:                               #   in Loop: Header=BB0_10 Depth=1
	slti	t0, a6, -126
	slli	a7, a6, 23
	vx_split_n	a6, t0
	beqz	t0, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_10 Depth=1
	lui	t0, 309248
	add	a7, a7, t0
	fmv.w.x	fa2, a7
	fmul.s	fa3, fa3, fa2
	lui	a7, 210944
	fmv.w.x	fa2, a7
	fmul.s	fa2, fa3, fa2
	j	.LBB0_41
.LBB0_40:                               #   in Loop: Header=BB0_10 Depth=1
	lui	t0, 260096
	add	a7, a7, t0
	fmv.w.x	fa2, a7
	fmul.s	fa2, fa3, fa2
.LBB0_41:                               # %join_stub
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a6
.LBB0_42:                               # %join_stub158
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a5
.LBB0_43:                               # %join_stub159
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	t6
.LBB0_44:                               # %join_stub160
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a4
	fmv.s	fa3, fa2
.LBB0_45:                               # %join_stub168
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	t5
	fsw	fa3, 0(t1)
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	a4, 96(sp)                      # 4-byte Folded Reload
	or	a2, a2, a4
	csrr	t5, tmask
	lw	t6, 156(sp)                     # 4-byte Folded Reload
	lw	ra, 104(sp)                     # 4-byte Folded Reload
	lw	s3, 112(sp)                     # 4-byte Folded Reload
	lw	s7, 140(sp)                     # 4-byte Folded Reload
	j	.LBB0_52
.LBB0_46:                               #   in Loop: Header=BB0_52 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	a7, 268(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(a7)
	lw	a7, 264(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(a7)
	lw	a7, 260(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a7)
	lw	a7, 256(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(a7)
	fcvt.w.s	a7, fa1, rtz
	fcvt.s.w	fa1, a7
	fmadd.s	fa3, fa1, fa0, fa3
	lw	t0, 252(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t0)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t2)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t3)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t4)
	vx_join	a6
	slti	a6, a7, 128
	xori	t0, a6, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	a6, t0
	beqz	t0, .LBB0_59
# %bb.47:                               #   in Loop: Header=BB0_52 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_48:                               # %join_stub162
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	a6
.LBB0_49:                               # %join_stub163
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	a5
.LBB0_50:                               # %join_stub164
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	s2
	fmv.s	fa3, fa2
.LBB0_51:                               # %join_stub166
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	a4
	fsw	fa3, 640(s3)
	addi	s7, s7, 2
	addi	s3, s3, 64
	addi	ra, ra, 8
	addi	t6, t6, 8
	xor	a4, s7, s8
	seqz	a4, a4
	vx_pred_n	a4, t5
	bnez	a4, .LBB0_63
.LBB0_52:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a5, s7, a2
	vx_split	a4, a5
	fmv.s	fa3, fs2
	bnez	a5, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_52 Depth=2
	flw	fa3, 0(s3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa3, fa2
.LBB0_54:                               # %join_stub167
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	a4
	flw	fa2, 0(t6)
	flw	fa1, 0(ra)
	fmax.s	fa2, fa2, fa1
	fsub.s	fa3, fa3, fa2
	feq.s	a4, fa3, fa3
	xori	a5, a4, 1
	vx_split	a4, a5
	bnez	a5, .LBB0_51
# %bb.55:                               #   in Loop: Header=BB0_52 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a5, fa2, fa3
	vx_split	s2, a5
	fmv.s	fa2, fs4
	bnez	a5, .LBB0_50
# %bb.56:                               #   in Loop: Header=BB0_52 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a3)
	flt.s	a6, fa3, fa2
	vx_split	a5, a6
	fmv.s	fa2, fs3
	bnez	a6, .LBB0_49
# %bb.57:                               #   in Loop: Header=BB0_52 Depth=2
	lw	a6, 272(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a6)
	fmul.s	fa1, fa3, fa2
	fle.s	a6, fs3, fa1
	lui	a7, 258048
	fmv.w.x	fa2, a7
	xor	a6, a6, zero
	snez	a7, a6
	vx_split	a6, a7
	fmv.s	fa0, fa2
	bnez	a7, .LBB0_46
# %bb.58:                               #   in Loop: Header=BB0_52 Depth=2
	fmv.s	fa0, fs5
	j	.LBB0_46
.LBB0_59:                               #   in Loop: Header=BB0_52 Depth=2
	slti	t1, a7, -126
	slli	a7, a7, 23
	vx_split_n	t0, t1
	beqz	t1, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_52 Depth=2
	lui	t1, 309248
	add	a7, a7, t1
	fmv.w.x	fa2, a7
	fmul.s	fa3, fa3, fa2
	lui	a7, 210944
	fmv.w.x	fa2, a7
	fmul.s	fa2, fa3, fa2
	j	.LBB0_62
.LBB0_61:                               #   in Loop: Header=BB0_52 Depth=2
	lui	t1, 260096
	add	a7, a7, t1
	fmv.w.x	fa2, a7
	fmul.s	fa2, fa3, fa2
.LBB0_62:                               # %join_stub161
                                        #   in Loop: Header=BB0_52 Depth=2
	vx_join	t0
	j	.LBB0_48
.LBB0_63:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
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
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	csrr	s2, tmask
	lw	s3, 84(sp)                      # 4-byte Folded Reload
	lw	s7, 144(sp)                     # 4-byte Folded Reload
.LBB0_64:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s3)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	sh	a0, 0(s7)
	addi	s7, s7, 32
	addi	s3, s3, 64
	xor	a0, s7, s10
	seqz	a0, a0
	vx_pred_n	a0, s2
	beqz	a0, .LBB0_64
# %bb.65:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	lw	a3, 220(sp)                     # 4-byte Folded Reload
	slli	a1, a3, 1
	lw	a4, 212(sp)                     # 4-byte Folded Reload
	or	a2, a4, a3
	add	a3, a4, a3
	slli	a4, a4, 1
	lw	a5, 108(sp)                     # 4-byte Folded Reload
	lw	a6, 232(sp)                     # 4-byte Folded Reload
	add	a5, a5, a6
	lw	t1, 160(sp)                     # 4-byte Folded Reload
	add	a1, t1, a1
	slli	a6, a2, 1
	slli	a7, a3, 1
	slli	t0, a0, 2
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	sub	a0, a5, a0
	add	a2, a1, a4
	add	a3, t1, a6
	add	a4, a7, t1
	lw	a5, 152(sp)                     # 4-byte Folded Reload
	add	a5, a5, t0
	lw	a6, 100(sp)                     # 4-byte Folded Reload
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	add	a6, a6, a1
	li	a7, -16
.LBB0_66:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(a5)
	flw	fa4, -512(a6)
	flw	fa3, -504(a6)
	flw	fa2, -496(a6)
	flw	fa1, -488(a6)
	flw	ft1, 0(a6)
	flw	ft3, 8(a6)
	flw	ft5, 16(a6)
	flw	ft7, 24(a6)
	flw	fa0, -480(a6)
	flw	fa6, -472(a6)
	flw	fa7, -464(a6)
	flw	ft8, -456(a6)
	flw	ft9, 32(a6)
	flw	ft10, 40(a6)
	flw	ft11, 48(a6)
	flw	fs6, 56(a6)
	flw	fs7, 8(a5)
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
	fmul.s	ft1, ft1, fs7
	fmul.s	ft3, fs7, ft3
	fmul.s	ft5, fs7, ft5
	fmul.s	ft7, fs7, ft7
	fmul.s	fs1, fs7, ft9
	fmul.s	fa1, fs7, ft10
	fmul.s	fa3, fs7, ft11
	fmul.s	fa5, fs7, fs6
	or	a1, a0, s11
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	fsw	ft0, -512(a6)
	fsw	ft2, -504(a6)
	fsw	ft4, -496(a6)
	fsw	ft6, -488(a6)
	fsw	ft1, 0(a6)
	fsw	ft3, 8(a6)
	fsw	ft5, 16(a6)
	fsw	ft7, 24(a6)
	fsw	fs0, -480(a6)
	fsw	fa0, -472(a6)
	fsw	fa2, -464(a6)
	fsw	fa4, -456(a6)
	fsw	fs1, 32(a6)
	fsw	fa1, 40(a6)
	fsw	fa3, 48(a6)
	fsw	fa5, 56(a6)
	addi	a7, a7, 16
	addi	a0, a0, 256
	addi	a6, a6, 64
	bltu	a7, s9, .LBB0_66
# %bb.67:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	s2, 136(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(s2)
	fmax.s	fa5, fa5, fa4
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	t1, 116(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(t1)
	lw	a2, 244(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a2)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	flw	fa5, 0(a3)
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s5, s4
	#NO_APP
	lw	a7, 240(sp)                     # 4-byte Folded Reload
	addi	a7, a7, 1
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	lw	a3, 236(sp)                     # 4-byte Folded Reload
	slt	a0, a3, a1
	xori	a0, a0, 1
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	vx_pred_n	a0, a2
	mv	a2, a3
	lw	a3, 204(sp)                     # 4-byte Folded Reload
	lw	a6, 92(sp)                      # 4-byte Folded Reload
	beqz	a0, .LBB0_10
# %bb.68:                               # %.loopexit.loopexit
	lw	t1, 16(sp)                      # 4-byte Folded Reload
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	lw	t3, 4(sp)                       # 4-byte Folded Reload
	lw	t0, 0(sp)                       # 4-byte Folded Reload
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	lw	t4, 44(sp)                      # 4-byte Folded Reload
.LBB0_69:                               # %.loopexit
	slli	a0, t3, 16
	add	a0, t2, a0
	lui	a1, 1
	add	a1, a3, a1
	csrr	a2, tmask
	j	.LBB0_71
.LBB0_70:                               # %join_stub165
                                        #   in Loop: Header=BB0_71 Depth=1
	vx_join	a3
	sltiu	a3, s0, 1008
	addi	s0, s0, 16
	addi	a1, a1, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_73
.LBB0_71:                               # =>This Inner Loop Header: Depth=1
	srli	a5, s0, 6
	andi	a3, s0, 63
	or	a6, a5, t1
	or	a4, a3, t4
	slti	a3, a6, 128
	slti	a7, a4, 128
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_70
# %bb.72:                               #   in Loop: Header=BB0_71 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 9
	add	a5, t0, a5
	flw	fa5, 0(a1)
	flw	fa4, 0(a5)
	add	a6, a0, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_70
.LBB0_73:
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
