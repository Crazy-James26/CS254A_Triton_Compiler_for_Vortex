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
	csrr	t5, 3287
	#NO_APP
	sw	t5, 280(sp)
	#APP
	csrr	a1, 3288
	#NO_APP
	sw	a1, 276(sp)
	#APP
	csrr	t4, 3283
	#NO_APP
	#APP
	csrr	s1, 3295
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
	addi	s0, a7, 256
	slli	t2, a0, 4
	slli	a5, s0, 4
	sw	a2, 96(sp)                      # 4-byte Folded Spill
	bnez	a2, .LBB0_2
# %bb.1:
	li	a0, 0
	slli	a2, t5, 10
	lui	a3, 524288
	add	a2, a2, t2
	addi	a3, a3, 1
	#APP
	.insn r 11, 6, 0, a3, s0, a3
	#NO_APP
	mv	t6, s1
	#APP
	.insn r4 43, 0, 0, t6, a5, a0, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	slli	a0, t5, 10
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	li	a0, 1
	#APP
	.insn r 11, 4, 0, zero, s0, a6
	#NO_APP
	slli	a3, t4, 2
	li	a2, 1023
	slli	t6, a0, 11
	sub	a2, a2, t4
	add	a0, a3, t6
	srli	a4, a2, 4
	add	a2, s1, a0
	slli	a4, a4, 6
	add	t0, a0, s1
	add	a4, t0, a4
	addi	a4, a4, 64
	csrr	t0, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	addi	a2, a2, 64
	xor	t1, a2, a4
	seqz	t1, t1
	vx_pred_n	t1, t0
	beqz	t1, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	add	a4, s1, a3
	li	a2, 3
	lui	t0, 1046528
	lui	t1, 2
	slli	a2, a2, 11
	addi	t1, t1, -1984
	add	a2, a4, a2
	add	t1, s1, t1
	sw	a2, 268(sp)                     # 4-byte Folded Spill
	sw	t0, 0(a2)
	add	a2, t1, a3
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	sw	a2, 204(sp)                     # 4-byte Folded Spill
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
	slti	t1, t0, 1024
	li	a2, 1024
	czero.nez	a2, a2, t1
	czero.eqz	t0, t0, t1
	sw	t2, 24(sp)                      # 4-byte Folded Spill
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	sw	s0, 212(sp)                     # 4-byte Folded Spill
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	sw	t5, 12(sp)                      # 4-byte Folded Spill
	sw	a4, 272(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_8
# %bb.6:                                # %._crit_edge
	addi	a0, a5, 1
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	slli	a1, a1, 6
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	addi	a5, a5, 2
	sw	a5, 36(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_7:
	slli	t0, a1, 6
	j	.LBB0_83
.LBB0_8:
	li	t1, 0
	lui	t2, 524288
	lui	t3, 2
	slli	t5, t5, 10
	addi	t2, t2, 2
	addi	t6, t3, -1920
	#APP
	.insn r 11, 6, 0, t2, s0, t2
	#NO_APP
	add	t6, s1, t6
	addi	a0, a5, 1
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a0, t1, t5
	#NO_APP
	slli	a0, a1, 6
	addi	a5, a5, 2
	addi	a1, t3, 1344
	add	a1, s1, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	sw	t5, 44(sp)                      # 4-byte Folded Spill
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	sw	a5, 36(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a5, a0, t5
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_9:
	sw	zero, 48(sp)                    # 4-byte Folded Spill
	or	a0, t0, a2
	sw	a0, 208(sp)                     # 4-byte Folded Spill
	lui	a1, 2
	slli	a2, t4, 3
	slli	t0, t4, 5
	slli	t2, t4, 28
	slli	t1, t4, 1
	fmv.w.x	fa5, zero
	lui	t3, 1046528
	mv	a5, t4
	lui	t4, 253952
	lui	t5, 797408
	addi	t6, a1, 128
	andi	s0, a2, 96
	mv	a2, s1
	add	s1, s1, t0
	addi	s2, a1, 132
	addi	s3, a1, 136
	addi	s4, a1, 140
	addi	s5, a1, 144
	addi	s6, a1, 148
	addi	s7, a1, 152
	addi	s8, a1, 156
	addi	s9, a1, 768
	addi	s10, a1, 772
	addi	s11, a1, 776
	addi	ra, a1, 780
	addi	a0, a1, 784
	fmv.w.x	fa4, t3
	addi	t3, a1, 788
	fmv.w.x	fa3, t4
	addi	t4, a1, 792
	fmv.w.x	fa2, t5
	addi	t5, a1, 796
	srli	a4, t2, 30
	add	t6, a2, t6
	add	s2, s1, s2
	sw	s2, 92(sp)                      # 4-byte Folded Spill
	add	s3, s1, s3
	sw	s3, 80(sp)                      # 4-byte Folded Spill
	add	s4, s1, s4
	sw	s4, 76(sp)                      # 4-byte Folded Spill
	add	s5, s1, s5
	sw	s5, 72(sp)                      # 4-byte Folded Spill
	add	s6, s1, s6
	sw	s6, 68(sp)                      # 4-byte Folded Spill
	add	s7, s1, s7
	sw	s7, 64(sp)                      # 4-byte Folded Spill
	add	s8, s1, s8
	sw	s8, 60(sp)                      # 4-byte Folded Spill
	add	s9, s1, s9
	sw	s9, 200(sp)                     # 4-byte Folded Spill
	add	s10, s1, s10
	sw	s10, 196(sp)                    # 4-byte Folded Spill
	add	s11, s1, s11
	sw	s11, 192(sp)                    # 4-byte Folded Spill
	add	ra, s1, ra
	sw	ra, 188(sp)                     # 4-byte Folded Spill
	add	a0, s1, a0
	sw	a0, 184(sp)                     # 4-byte Folded Spill
	add	t3, s1, t3
	sw	t3, 180(sp)                     # 4-byte Folded Spill
	add	t4, s1, t4
	sw	t4, 176(sp)                     # 4-byte Folded Spill
	add	t5, s1, t5
	sw	t5, 172(sp)                     # 4-byte Folded Spill
	slli	a0, s0, 2
	add	a0, t6, a0
	sw	a0, 168(sp)                     # 4-byte Folded Spill
	add	t0, t6, t0
	sw	t0, 56(sp)                      # 4-byte Folded Spill
	slli	a0, a4, 10
	lw	t0, 264(sp)                     # 4-byte Folded Reload
	add	a0, t0, a0
	lui	t5, 3
	addi	t0, t5, -704
	slli	s0, s0, 1
	add	t1, t1, t0
	add	s0, a2, s0
	add	t0, s0, t0
	sw	t0, 164(sp)                     # 4-byte Folded Spill
	addi	t0, a1, -1920
	addi	t2, a1, 1344
	addi	t3, a1, 704
	addi	t4, a1, 640
	addi	a1, a1, 1280
	addi	s1, t5, -448
	srli	t5, a5, 3
	slli	t6, t5, 2
	lw	s2, 24(sp)                      # 4-byte Folded Reload
	add	t5, t5, s2
	sw	t5, 160(sp)                     # 4-byte Folded Spill
	li	t5, 127
	sub	t5, t5, a5
	lui	s0, 524288
	addi	s0, s0, 2
	sw	s0, 32(sp)                      # 4-byte Folded Spill
	lui	s0, 782336
	fmv.w.x	fa1, s0
	lui	s0, 258048
	fmv.w.x	fa0, s0
	lui	s0, 260096
	fmv.w.x	fa6, s0
	lui	s9, 32769
	addi	s9, s9, -1
	lui	s0, 208896
	addi	s4, s0, 1
	lui	s0, 8
	addi	s0, s0, -512
	sw	s0, 228(sp)                     # 4-byte Folded Spill
	li	s0, 31
	slli	s0, s0, 10
	sw	s0, 224(sp)                     # 4-byte Folded Spill
	add	t0, a2, t0
	sw	t0, 220(sp)                     # 4-byte Folded Spill
	add	t2, a2, t2
	sw	t2, 28(sp)                      # 4-byte Folded Spill
	add	t3, a2, t3
	lw	s5, 272(sp)                     # 4-byte Folded Reload
	add	s0, s5, a1
	add	s1, s5, s1
	sw	s1, 144(sp)                     # 4-byte Folded Spill
	add	s5, s5, t4
	slli	a4, a4, 9
	add	t4, a2, t4
	srli	a1, t5, 4
	add	t0, a4, a2
	slli	a4, a1, 6
	add	a4, a4, a3
	sw	t3, 152(sp)                     # 4-byte Folded Spill
	add	s11, t3, a3
	add	a3, t4, a3
	add	t6, t4, t6
	sw	t6, 132(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 5
	add	a1, t1, a1
	add	t1, a2, t1
	sw	t1, 128(sp)                     # 4-byte Folded Spill
	add	a4, t4, a4
	addi	t1, t4, 704
	sw	t1, 124(sp)                     # 4-byte Folded Spill
	addi	t0, t0, 256
	sw	t0, 120(sp)                     # 4-byte Folded Spill
	addi	a3, a3, 128
	sw	a3, 264(sp)                     # 4-byte Folded Spill
	add	a0, a0, a2
	addi	a0, a0, 512
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	sw	a2, 8(sp)                       # 4-byte Folded Spill
	add	a1, a1, a2
	addi	s8, a4, 192
	addi	s7, a1, 32
	lw	a1, 208(sp)                     # 4-byte Folded Reload
	andi	a0, a5, 12
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	andi	a0, a5, 7
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	sw	a5, 20(sp)                      # 4-byte Folded Spill
	or	t0, a5, s2
	csrr	a0, tmask
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	lui	t4, 2048
	li	s3, 56
	lw	s1, 48(sp)                      # 4-byte Folded Reload
	mv	a5, s1
	lw	t6, 212(sp)                     # 4-byte Folded Reload
	sw	s4, 156(sp)                     # 4-byte Folded Spill
	sw	s0, 148(sp)                     # 4-byte Folded Spill
	sw	s5, 140(sp)                     # 4-byte Folded Spill
	sw	s11, 136(sp)                    # 4-byte Folded Spill
	sw	t0, 104(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	s10, %pcrel_hi(.LCPI0_3)
.LBB0_10:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_14 Depth 2
                                        #     Child Loop BB0_51 Depth 2
                                        #     Child Loop BB0_72 Depth 2
                                        #     Child Loop BB0_80 Depth 2
	#APP
	.insn r 11, 4, 0, zero, t6, a6
	#NO_APP
	addi	t1, s1, 8
	sltu	a1, t1, a1
	vx_split_n	a0, a1
	beqz	a1, .LBB0_13
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	bnez	a1, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, t6, a1
	#NO_APP
	not	a1, s1
	slli	a1, a1, 7
	andi	a1, a1, 1024
	lw	t6, 220(sp)                     # 4-byte Folded Reload
	add	t6, t6, a1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	add	a2, t1, a2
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
.LBB0_13:                               # %join_stub165
                                        #   in Loop: Header=BB0_10 Depth=1
	sw	t1, 256(sp)                     # 4-byte Folded Spill
	sw	a5, 260(sp)                     # 4-byte Folded Spill
	slli	a1, a5, 31
	srli	a1, a1, 21
	vx_join	a0
	lui	t1, 260096
	#APP
	csrr	a2, tid
	#NO_APP
	#APP
	csrr	a3, ng
	#NO_APP
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	sw	a1, 252(sp)                     # 4-byte Folded Spill
	add	a0, a0, a1
	srli	t2, a2, 1
	slli	a1, a2, 1
	sw	a3, 248(sp)                     # 4-byte Folded Spill
	sub	a3, a0, a3
	slli	a0, a2, 2
	andi	a1, a1, 2
	sw	a1, 236(sp)                     # 4-byte Folded Spill
	slli	a1, t2, 7
	andi	a0, a0, 4
	sw	a0, 244(sp)                     # 4-byte Folded Spill
	or	a4, a1, a0
	lw	a0, 120(sp)                     # 4-byte Folded Reload
	add	a4, a0, a4
	li	a5, -8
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
	flw	fs8, -256(a4)
	flw	fs9, -248(a4)
	flw	fs10, 0(a4)
	flw	fs11, 8(a4)
	or	a1, a3, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	addi	a5, a5, 8
	addi	a3, a3, 16
	addi	a4, a4, 16
	bltu	a5, s3, .LBB0_14
# %bb.15:                               #   in Loop: Header=BB0_10 Depth=1
	andi	a2, a2, 1
	slli	a0, t2, 5
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	slli	a2, a2, 2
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
	fmv.s	ft0, fa4
	bnez	a1, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a1)
	fmul.s	ft0, ft0, fa3
.LBB0_17:                               # %join_stub164
                                        #   in Loop: Header=BB0_10 Depth=1
	slli	a1, t2, 3
	sw	a1, 232(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a1, s1, t0
	vx_split_n	a0, a1
	fmv.s	ft2, fa4
	beqz	a1, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	fmul.s	ft2, ft1, fa3
.LBB0_19:                               # %join_stub163
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a0
	addi	a0, s1, 2
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.s	ft1, fa4
	bnez	a1, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	fmul.s	ft1, ft1, fa3
.LBB0_21:                               # %join_stub162
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	ft2, ft0, ft2
	vx_join	a0
	addi	a0, s1, 3
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.s	ft0, fa4
	bnez	a1, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a1)
	fmul.s	ft0, ft0, fa3
.LBB0_23:                               # %join_stub161
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a0
	addi	a0, s1, 4
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.s	ft1, fa4
	bnez	a1, .LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	fmul.s	ft1, ft1, fa3
.LBB0_25:                               # %join_stub160
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	ft2, ft2, ft0
	vx_join	a0
	addi	a0, s1, 5
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.s	ft0, fa4
	bnez	a1, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a1)
	fmul.s	ft0, ft0, fa3
.LBB0_27:                               # %join_stub159
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a0
	addi	a0, s1, 6
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.s	ft1, fa4
	bnez	a1, .LBB0_29
# %bb.28:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	fmul.s	ft1, ft1, fa3
.LBB0_29:                               # %join_stub158
                                        #   in Loop: Header=BB0_10 Depth=1
	fmax.s	ft0, ft2, ft0
	vx_join	a0
	addi	a0, s1, 7
	slt	a1, t0, a0
	vx_split	a0, a1
	fmv.s	ft2, fa4
	bnez	a1, .LBB0_31
# %bb.30:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	flw	ft2, 0(a1)
	fmul.s	ft2, ft2, fa3
.LBB0_31:                               # %join_stub157
                                        #   in Loop: Header=BB0_10 Depth=1
	sw	t2, 240(sp)                     # 4-byte Folded Spill
	fmax.s	ft0, ft0, ft1
	vx_join	a0
	fmax.s	ft0, ft0, ft2
.Lpcrel_hi0:
	auipc	t2, %pcrel_hi(.LCPI0_0)
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 272(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	s0, %pcrel_hi(.LCPI0_2)
	fsw	ft0, 0(s5)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	flw	ft1, 0(s5)
.Lpcrel_hi4:
	auipc	s4, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	t6, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	t0, %pcrel_hi(.LCPI0_6)
	fmax.s	ft0, ft0, ft1
	fsw	ft0, 0(s5)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	flw	ft0, 0(a0)
	flw	ft1, 0(s5)
.Lpcrel_hi7:
	auipc	s6, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	a5, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	s2, %pcrel_hi(.LCPI0_9)
	fsub.s	ft0, ft0, ft1
	fle.s	a0, fa2, ft0
	fle.s	a1, ft0, fa5
	and	a0, a0, a1
	vx_split_n	a1, a0
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_10)
	beqz	a0, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_10 Depth=1
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s0)
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(s10)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(s4)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(t6)
	fmadd.s	ft1, ft0, ft1, fa1
	fcvt.w.s	a0, ft1, rtz
	fcvt.s.w	ft1, a0
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(t0)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(s6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi8)(a5)
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(s2)
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(t3)
	fmadd.s	ft1, ft0, ft1, ft4
	slli	a0, a0, 23
	add	a0, a0, t1
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	fmv.w.x	ft1, a0
	fmul.s	ft0, ft0, ft1
	j	.LBB0_48
.LBB0_33:                               #   in Loop: Header=BB0_10 Depth=1
	feq.s	a0, ft0, ft0
	xori	a0, a0, 1
	vx_split	a2, a0
	bnez	a0, .LBB0_47
# %bb.34:                               #   in Loop: Header=BB0_10 Depth=1
	flw	ft2, %pcrel_lo(.Lpcrel_hi0)(t2)
	lui	a0, 522240
	fmv.w.x	ft1, a0
	flt.s	a0, ft2, ft0
	vx_split	a3, a0
	bnez	a0, .LBB0_46
# %bb.35:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi1)(a0)
	flt.s	a4, ft0, ft1
	vx_split	a0, a4
	fmv.w.x	ft1, zero
	bnez	a4, .LBB0_45
# %bb.36:                               #   in Loop: Header=BB0_10 Depth=1
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s0)
	fmul.s	ft1, ft0, ft1
	fmv.w.x	ft2, zero
	fle.s	a4, ft2, ft1
	xor	a4, a4, zero
	snez	t1, a4
	vx_split	a4, t1
	fmv.s	ft2, fa0
	bnez	t1, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_10 Depth=1
	fmv.s	ft2, fa1
.LBB0_38:                               #   in Loop: Header=BB0_10 Depth=1
	fadd.s	ft1, ft1, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(s10)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(s4)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(t6)
	flw	ft5, %pcrel_lo(.Lpcrel_hi6)(t0)
	fcvt.w.s	s5, ft1, rtz
	fcvt.s.w	ft1, s5
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(s6)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi8)(a5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi9)(s2)
	fmadd.s	ft4, ft0, ft5, ft4
	fmadd.s	ft2, ft0, ft4, ft2
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	a4
	slti	a4, s5, 128
	xori	a4, a4, 1
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	vx_split_n	t5, a4
	lui	t1, 260096
	beqz	a4, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_10 Depth=1
	lui	a4, 520192
	fmv.w.x	ft1, a4
	fmul.s	ft0, ft0, ft1
	fadd.s	ft1, ft0, ft0
	j	.LBB0_44
.LBB0_40:                               #   in Loop: Header=BB0_10 Depth=1
	slti	t1, s5, -126
	slli	s5, s5, 23
	vx_split_n	a4, t1
	beqz	t1, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_10 Depth=1
	lui	t1, 309248
	add	s5, s5, t1
	fmv.w.x	ft1, s5
	fmul.s	ft0, ft0, ft1
	lui	t1, 210944
	fmv.w.x	ft1, t1
	fmul.s	ft1, ft0, ft1
	lui	t1, 260096
	j	.LBB0_43
.LBB0_42:                               #   in Loop: Header=BB0_10 Depth=1
	lui	t1, 260096
	add	s5, s5, t1
	fmv.w.x	ft1, s5
	fmul.s	ft1, ft0, ft1
.LBB0_43:                               # %join_stub
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a4
.LBB0_44:                               # %join_stub141
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	t5
.LBB0_45:                               # %join_stub142
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a0
.LBB0_46:                               # %join_stub143
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a3
	fmv.s	ft0, ft1
.LBB0_47:                               # %join_stub144
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a2
.LBB0_48:                               # %join_stub156
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	a1
	fsw	ft0, 0(s11)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	or	s1, s1, a0
	csrr	a1, tmask
	lw	s11, 160(sp)                    # 4-byte Folded Reload
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	lw	s5, 264(sp)                     # 4-byte Folded Reload
	j	.LBB0_51
.LBB0_49:                               #   in Loop: Header=BB0_51 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s0)
	flw	ft2, %pcrel_lo(.Lpcrel_hi3)(s10)
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(s4)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(t6)
	fmadd.s	ft1, ft0, ft1, fa1
	fcvt.w.s	a0, ft1, rtz
	fcvt.s.w	ft1, a0
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi6)(t0)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(s6)
	flw	ft3, %pcrel_lo(.Lpcrel_hi8)(a5)
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(s2)
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi10)(t3)
	fmadd.s	ft1, ft0, ft1, ft4
	slli	a0, a0, 23
	add	a0, a0, t1
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	fmv.w.x	ft1, a0
	fmul.s	ft0, ft0, ft1
.LBB0_50:                               # %join_stub154
                                        #   in Loop: Header=BB0_51 Depth=2
	vx_join	a3
	fsw	ft0, 0(s5)
	addi	s5, s5, 64
	addi	t5, t5, 8
	addi	s11, s11, 2
	xor	a0, s5, s8
	seqz	a0, a0
	vx_pred_n	a0, a1
	bnez	a0, .LBB0_69
.LBB0_51:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a2, s11, s1
	vx_split	a0, a2
	fmv.s	ft0, fa4
	bnez	a2, .LBB0_53
# %bb.52:                               #   in Loop: Header=BB0_51 Depth=2
	flw	ft0, -640(s5)
	fmul.s	ft0, ft0, fa3
.LBB0_53:                               # %join_stub155
                                        #   in Loop: Header=BB0_51 Depth=2
	vx_join	a0
	flw	ft1, 0(t5)
	fsub.s	ft0, ft0, ft1
	fle.s	a0, fa2, ft0
	fle.s	a2, ft0, fa5
	and	a0, a0, a2
	vx_split	a3, a0
	bnez	a0, .LBB0_49
# %bb.54:                               #   in Loop: Header=BB0_51 Depth=2
	feq.s	a0, ft0, ft0
	xori	a0, a0, 1
	vx_split	a2, a0
	bnez	a0, .LBB0_68
# %bb.55:                               #   in Loop: Header=BB0_51 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi0)(t2)
	flt.s	a0, ft1, ft0
	vx_split	ra, a0
	lui	a4, 522240
	fmv.w.x	ft1, a4
	bnez	a0, .LBB0_67
# %bb.56:                               #   in Loop: Header=BB0_51 Depth=2
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi1)(a0)
	flt.s	a4, ft0, ft1
	vx_split	a0, a4
	fmv.w.x	ft1, zero
	bnez	a4, .LBB0_66
# %bb.57:                               #   in Loop: Header=BB0_51 Depth=2
	sw	t2, 216(sp)                     # 4-byte Folded Spill
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s0)
	fmv.w.x	ft3, zero
	fmul.s	ft2, ft0, ft1
	fle.s	a4, ft3, ft2
	lui	t1, 258048
	fmv.w.x	ft1, t1
	xor	a4, a4, zero
	snez	t1, a4
	vx_split	a4, t1
	fmv.s	ft3, ft1
	bnez	t1, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_51 Depth=2
	lui	t1, 782336
	fmv.w.x	ft3, t1
.LBB0_59:                               #   in Loop: Header=BB0_51 Depth=2
	fadd.s	ft2, ft2, ft3
	flw	ft3, %pcrel_lo(.Lpcrel_hi3)(s10)
	flw	ft4, %pcrel_lo(.Lpcrel_hi4)(s4)
	flw	ft5, %pcrel_lo(.Lpcrel_hi5)(t6)
	flw	ft6, %pcrel_lo(.Lpcrel_hi6)(t0)
	fcvt.w.s	t1, ft2, rtz
	fcvt.s.w	ft2, t1
	fmadd.s	ft0, ft2, ft3, ft0
	flw	ft3, %pcrel_lo(.Lpcrel_hi7)(s6)
	fmadd.s	ft0, ft2, ft4, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi8)(a5)
	flw	ft4, %pcrel_lo(.Lpcrel_hi9)(s2)
	fmadd.s	ft5, ft0, ft6, ft5
	fmadd.s	ft3, ft0, ft5, ft3
	fmadd.s	ft2, ft0, ft3, ft2
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft3, %pcrel_lo(.Lpcrel_hi10)(t3)
	vx_join	a4
	slti	a4, t1, 128
	xori	t2, a4, 1
	fmadd.s	ft2, ft0, ft2, ft3
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, fa6
	fmadd.s	ft0, ft0, ft1, fa6
	vx_split_n	a4, t2
	beqz	t2, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_51 Depth=2
	lui	t1, 520192
	fmv.w.x	ft1, t1
	fmul.s	ft0, ft0, ft1
	fadd.s	ft1, ft0, ft0
	lui	t1, 260096
	lw	t2, 216(sp)                     # 4-byte Folded Reload
	j	.LBB0_65
.LBB0_61:                               #   in Loop: Header=BB0_51 Depth=2
	slti	t2, t1, -126
	slli	t1, t1, 23
	sw	t1, 84(sp)                      # 4-byte Folded Spill
	vx_split_n	t1, t2
	sw	t1, 88(sp)                      # 4-byte Folded Spill
	beqz	t2, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_51 Depth=2
	lui	t2, 309248
	lw	t1, 84(sp)                      # 4-byte Folded Reload
	add	t1, t1, t2
	fmv.w.x	ft1, t1
	fmul.s	ft0, ft0, ft1
	lui	t1, 210944
	fmv.w.x	ft1, t1
	fmul.s	ft1, ft0, ft1
	j	.LBB0_64
.LBB0_63:                               #   in Loop: Header=BB0_51 Depth=2
	lui	t2, 260096
	lw	t1, 84(sp)                      # 4-byte Folded Reload
	add	t1, t1, t2
	fmv.w.x	ft1, t1
	fmul.s	ft1, ft0, ft1
.LBB0_64:                               # %join_stub145
                                        #   in Loop: Header=BB0_51 Depth=2
	lw	t1, 88(sp)                      # 4-byte Folded Reload
	vx_join	t1
	lui	t1, 260096
	lw	t2, 216(sp)                     # 4-byte Folded Reload
.LBB0_65:                               # %join_stub146
                                        #   in Loop: Header=BB0_51 Depth=2
	vx_join	a4
.LBB0_66:                               # %join_stub147
                                        #   in Loop: Header=BB0_51 Depth=2
	vx_join	a0
.LBB0_67:                               # %join_stub148
                                        #   in Loop: Header=BB0_51 Depth=2
	vx_join	ra
	fmv.s	ft0, ft1
.LBB0_68:                               # %join_stub149
                                        #   in Loop: Header=BB0_51 Depth=2
	vx_join	a2
	j	.LBB0_50
.LBB0_69:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a0)
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a0)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a0)
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a0)
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	ft4, 0(a0)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	fadd.s	ft0, ft0, ft4
	lw	s0, 148(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(s0)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	csrr	a0, tmask
	lw	a1, 264(sp)                     # 4-byte Folded Reload
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	lw	t6, 212(sp)                     # 4-byte Folded Reload
	lw	s4, 156(sp)                     # 4-byte Folded Reload
	lw	s5, 140(sp)                     # 4-byte Folded Reload
	lw	s11, 136(sp)                    # 4-byte Folded Reload
	lui	t5, 817152
	li	s1, 126
	li	s2, 125
	li	s6, -1
	j	.LBB0_72
.LBB0_70:                               #   in Loop: Header=BB0_72 Depth=2
	slli	a5, t1, 18
	srli	a5, a5, 31
	add	t1, t1, s9
	add	a5, t1, a5
	srli	a5, a5, 13
	or	a3, a5, a3
.LBB0_71:                               # %join_stub153
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	a4
	sh	a3, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a3, a2, s7
	seqz	a3, a3
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_79
.LBB0_72:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a3, 0(a1)
	slli	a4, a3, 1
	srli	a3, a3, 31
	srli	t1, a4, 1
	slli	a3, a3, 15
	add	a4, t1, t5
	srli	a4, a4, 24
	sltiu	a5, a4, 15
	vx_split	a4, a5
	bnez	a5, .LBB0_70
# %bb.73:                               #   in Loop: Header=BB0_72 Depth=2
	sltu	t0, t1, s4
	vx_split	a5, t0
	bnez	t0, .LBB0_78
# %bb.74:                               #   in Loop: Header=BB0_72 Depth=2
	srli	t3, t1, 23
	sltiu	t2, t3, 113
	vx_split_n	t0, t2
	beqz	t2, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_72 Depth=2
	sub	t2, s1, t3
	slli	t1, t1, 9
	sub	t3, s2, t3
	srli	t1, t1, 9
	sll	t3, s6, t3
	or	t1, t1, t4
	not	t3, t3
	add	t3, t1, t3
	srl	t1, t1, t2
	andi	t1, t1, 1
	add	t1, t3, t1
	srl	t1, t1, t2
	or	a3, t1, a3
	j	.LBB0_77
.LBB0_76:                               #   in Loop: Header=BB0_72 Depth=2
	lui	t2, 522240
	sltu	t2, t2, t1
	slli	t1, t1, 10
	srli	t1, t1, 23
	lw	t3, 228(sp)                     # 4-byte Folded Reload
	or	t1, t1, t3
	czero.eqz	t1, t1, t2
	lw	t3, 224(sp)                     # 4-byte Folded Reload
	czero.nez	t2, t3, t2
	or	a3, t2, a3
	or	a3, t1, a3
.LBB0_77:                               # %join_stub150
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	t0
.LBB0_78:                               # %join_stub151
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	a5
	j	.LBB0_71
.LBB0_79:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	lw	a5, 240(sp)                     # 4-byte Folded Reload
	add	a0, a5, a0
	lw	a3, 236(sp)                     # 4-byte Folded Reload
	slli	a1, a3, 1
	lw	a4, 232(sp)                     # 4-byte Folded Reload
	or	a2, a4, a3
	add	a3, a4, a3
	slli	a4, a4, 1
	slli	a5, a5, 8
	lw	t0, 124(sp)                     # 4-byte Folded Reload
	lw	t1, 252(sp)                     # 4-byte Folded Reload
	add	t0, t0, t1
	lw	t5, 164(sp)                     # 4-byte Folded Reload
	add	a1, t5, a1
	slli	t1, a2, 1
	slli	t2, a3, 1
	slli	a0, a0, 2
	lw	a2, 248(sp)                     # 4-byte Folded Reload
	sub	a3, t0, a2
	lw	a2, 244(sp)                     # 4-byte Folded Reload
	or	t3, a5, a2
	add	a2, a1, a4
	add	a4, t5, t1
	add	a5, t2, t5
	lw	t0, 152(sp)                     # 4-byte Folded Reload
	add	t0, t0, a0
	lw	a0, 116(sp)                     # 4-byte Folded Reload
	add	t3, a0, t3
	li	t5, -8
	lui	a0, 256
.LBB0_80:                               #   Parent Loop BB0_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	ft1, 0(t0)
	flw	ft0, -512(t3)
	flw	ft2, -504(t3)
	flw	ft3, -496(t3)
	flw	ft5, -488(t3)
	flw	ft7, 0(t3)
	flw	fa7, 8(t3)
	flw	ft8, 16(t3)
	flw	ft9, 24(t3)
	flw	ft10, 8(t0)
	flw	fs9, 8(a4)
	fmul.s	ft0, ft0, ft1
	fmul.s	ft2, ft1, ft2
	fmul.s	ft4, ft1, ft3
	fmul.s	ft6, ft1, ft5
	flw	fs10, 32(a5)
	flw	fs11, 40(a5)
	fmul.s	ft1, ft7, ft10
	fmul.s	ft3, ft10, fa7
	fmul.s	ft5, ft10, ft8
	fmul.s	ft7, ft10, ft9
	or	a1, a3, a0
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
	addi	t5, t5, 8
	addi	a3, a3, 128
	addi	t3, t3, 32
	bltu	t5, s3, .LBB0_80
# %bb.81:                               #   in Loop: Header=BB0_10 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a1)
	flw	ft1, 0(s11)
	flw	ft2, 0(s0)
	fmadd.s	ft0, ft1, ft0, ft2
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	flw	ft0, 0(s5)
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	flw	ft0, 0(a2)
	fsw	ft0, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a5, 260(sp)                     # 4-byte Folded Reload
	addi	a5, a5, 1
	lw	a1, 208(sp)                     # 4-byte Folded Reload
	lw	s1, 256(sp)                     # 4-byte Folded Reload
	slt	a0, s1, a1
	xori	a0, a0, 1
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	vx_pred_n	a0, a2
	lw	t0, 104(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_10
# %bb.82:                               # %.loopexit.loopexit
	lw	t4, 20(sp)                      # 4-byte Folded Reload
	lw	t2, 24(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	t5, 12(sp)                      # 4-byte Folded Reload
	lw	s1, 8(sp)                       # 4-byte Folded Reload
	lw	t1, 4(sp)                       # 4-byte Folded Reload
	lw	a0, 0(sp)                       # 4-byte Folded Reload
	lw	t0, 52(sp)                      # 4-byte Folded Reload
.LBB0_83:                               # %.loopexit
	slli	a1, t5, 18
	add	a0, s1, a0
	add	a1, t3, a1
	csrr	a2, tmask
	j	.LBB0_85
.LBB0_84:                               # %join_stub152
                                        #   in Loop: Header=BB0_85 Depth=1
	vx_join	a3
	sltiu	a3, t4, 1008
	addi	t4, t4, 16
	addi	a0, a0, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_87
.LBB0_85:                               # =>This Inner Loop Header: Depth=1
	srli	a5, t4, 6
	andi	a3, t4, 63
	or	a6, a5, t2
	or	a4, a3, t0
	slti	a3, a6, 1024
	slti	a7, a4, 64
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_84
# %bb.86:                               #   in Loop: Header=BB0_85 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 8
	add	a5, t1, a5
	flw	fa5, 0(a0)
	flw	fa4, 0(a5)
	add	a6, a1, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_84
.LBB0_87:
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
