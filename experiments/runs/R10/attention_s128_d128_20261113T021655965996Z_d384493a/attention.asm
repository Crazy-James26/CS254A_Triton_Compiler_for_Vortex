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
	addi	sp, sp, -512
	sw	ra, 508(sp)                     # 4-byte Folded Spill
	sw	a0, 328(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t2, 24(a0)
	sw	a1, 324(sp)
	sw	a2, 320(sp)
	sw	a3, 316(sp)
	sw	t2, 312(sp)
	#APP
	csrr	a6, 3286
	#NO_APP
	sw	a6, 308(sp)
	#APP
	csrr	a2, 3287
	#NO_APP
	sw	a2, 304(sp)
	#APP
	csrr	t6, 3288
	#NO_APP
	sw	t6, 300(sp)
	#APP
	csrr	s8, 3283
	#NO_APP
	#APP
	csrr	a3, 3295
	#NO_APP
	li	a4, 2047
	slli	a0, s8, 2
	sub	a5, a4, s8
	add	a4, a3, a0
	srli	a5, a5, 4
	add	a7, a0, a3
	slli	a5, a5, 6
	add	a5, a5, a7
	addi	a5, a5, 64
	csrr	a7, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	addi	a4, a4, 64
	xor	t0, a4, a5
	seqz	t0, t0
	vx_pred_n	t0, a7
	beqz	t0, .LBB0_1
# %bb.2:
	#APP
	csrr	t0, 3280
	#NO_APP
	#APP
	csrr	t1, 3282
	#NO_APP
	add	a7, a3, a0
	lui	a4, 2
	lui	a5, 1046528
	add	t4, a7, a4
	addi	a4, a4, 64
	add	t3, a3, a4
	add	a4, t3, a0
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	sw	a5, 0(t4)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	sw	a4, 224(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	slli	t5, a6, 4
	addi	a5, t5, 16
	bgtz	a5, .LBB0_3
	j	.LBB0_112
.LBB0_3:
	sw	t6, 296(sp)                     # 4-byte Folded Spill
	sw	t4, 232(sp)                     # 4-byte Folded Spill
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	sw	t2, 20(sp)                      # 4-byte Folded Spill
	sw	a7, 24(sp)                      # 4-byte Folded Spill
	addi	t2, t0, 256
	slti	a7, a5, 128
	li	a4, 128
	#APP
	csrr	t3, 3281
	#NO_APP
	czero.nez	a4, a4, a7
	czero.eqz	a5, a5, a7
	slli	s0, a2, 7
	sw	t2, 244(sp)                     # 4-byte Folded Spill
	slli	t2, t2, 4
	sw	t2, 36(sp)                      # 4-byte Folded Spill
	sw	t3, 252(sp)                     # 4-byte Folded Spill
	bnez	t3, .LBB0_5
# %bb.4:
	li	a7, 0
	lui	t2, 2
	lui	t3, 524288
	addi	t6, t2, 128
	addi	t3, t3, 1
	add	t6, a3, t6
	lw	t2, 244(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, t2, t2, t3
	#NO_APP
	lw	t2, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, t2, a7, s0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_5:                                # %._crit_edge
	sw	zero, 40(sp)                    # 4-byte Folded Spill
	or	a4, a5, a4
	sw	a4, 228(sp)                     # 4-byte Folded Spill
	lui	a5, 3
	srli	t2, a6, 28
	srli	t3, a2, 25
	add	a4, s0, t5
	sw	a2, 12(sp)                      # 4-byte Folded Spill
	slli	t4, a2, 15
	sw	t5, 32(sp)                      # 4-byte Folded Spill
	slli	t5, a6, 12
	slli	a6, s8, 3
	slli	a7, s8, 5
	lui	t6, 797408
	add	t2, t3, t2
	sw	s0, 108(sp)                     # 4-byte Folded Spill
	sltu	t3, a4, s0
	add	t4, t4, t5
	add	t5, a3, a7
	addi	s0, a5, 132
	addi	s1, a5, 136
	addi	s2, a5, 140
	addi	s3, a5, 144
	addi	s4, a5, 148
	addi	s5, a5, 152
	addi	s6, a5, 156
	addi	s7, a5, 768
	mv	a2, s8
	addi	s8, a5, 772
	addi	s9, a5, 776
	addi	s10, a5, 780
	addi	s11, a5, 784
	addi	ra, a5, 788
	fmv.w.x	fa6, t6
	addi	t6, a5, 792
	add	t2, t2, t3
	addi	t3, a5, 796
	add	s0, t5, s0
	sw	s0, 112(sp)                     # 4-byte Folded Spill
	add	s1, t5, s1
	sw	s1, 76(sp)                      # 4-byte Folded Spill
	add	s2, t5, s2
	sw	s2, 72(sp)                      # 4-byte Folded Spill
	add	s3, t5, s3
	sw	s3, 68(sp)                      # 4-byte Folded Spill
	add	s4, t5, s4
	sw	s4, 64(sp)                      # 4-byte Folded Spill
	add	s5, t5, s5
	sw	s5, 60(sp)                      # 4-byte Folded Spill
	add	s6, t5, s6
	sw	s6, 56(sp)                      # 4-byte Folded Spill
	add	s7, t5, s7
	sw	s7, 220(sp)                     # 4-byte Folded Spill
	add	s8, t5, s8
	sw	s8, 216(sp)                     # 4-byte Folded Spill
	add	s9, t5, s9
	sw	s9, 212(sp)                     # 4-byte Folded Spill
	add	s10, t5, s10
	sw	s10, 208(sp)                    # 4-byte Folded Spill
	add	s11, t5, s11
	sw	s11, 204(sp)                    # 4-byte Folded Spill
	add	ra, t5, ra
	sw	ra, 200(sp)                     # 4-byte Folded Spill
	add	t6, t5, t6
	sw	t6, 196(sp)                     # 4-byte Folded Spill
	add	t3, t5, t3
	sw	t3, 192(sp)                     # 4-byte Folded Spill
	sltiu	t3, a4, 1009
	czero.nez	t2, t3, t2
	addi	t3, a5, 128
	andi	a6, a6, 96
	add	t3, a3, t3
	slli	t5, a6, 2
	add	t5, t3, t5
	sw	t5, 188(sp)                     # 4-byte Folded Spill
	add	a7, t3, a7
	sw	a7, 52(sp)                      # 4-byte Folded Spill
	slli	a6, a6, 1
	lui	a7, 4
	slli	t3, a2, 1
	addi	t5, a7, -704
	add	t3, t3, t5
	add	a6, a3, a6
	add	a6, a6, t5
	sw	a6, 184(sp)                     # 4-byte Folded Spill
	slli	a6, a2, 28
	srli	a6, a6, 30
	slli	t5, a6, 10
	or	t5, t4, t5
	add	t4, t4, a1
	andi	t4, t4, 3
	seqz	t4, t4
	and	t2, t2, t4
	sw	t2, 180(sp)                     # 4-byte Folded Spill
	lui	t2, 2
	addi	t2, t2, 128
	addi	t4, a5, 704
	addi	t6, a5, 1344
	addi	s0, a5, 640
	addi	a5, a5, 1280
	addi	a7, a7, -448
	li	s1, 127
	sub	s1, s1, a2
	add	t2, a3, t2
	sw	t2, 240(sp)                     # 4-byte Folded Spill
	add	t4, a3, t4
	add	t6, a3, t6
	sw	t6, 48(sp)                      # 4-byte Folded Spill
	add	t2, a3, a0
	add	s2, t2, a5
	add	a7, t2, a7
	sw	a7, 168(sp)                     # 4-byte Folded Spill
	add	s7, t2, s0
	add	s0, a3, s0
	slli	a6, a6, 11
	srli	s1, s1, 4
	slli	a5, s1, 5
	add	a5, t3, a5
	add	t3, a3, t3
	sw	t3, 160(sp)                     # 4-byte Folded Spill
	add	a7, a6, a3
	add	a3, a5, a3
	lw	a5, 228(sp)                     # 4-byte Folded Reload
	lw	a6, 296(sp)                     # 4-byte Folded Reload
	slli	a6, a6, 7
	sw	a6, 80(sp)                      # 4-byte Folded Spill
	add	t2, a1, t5
	andi	a6, a1, 3
	fmv.w.x	fa7, zero
	andi	a1, a2, 12
	sw	a1, 156(sp)                     # 4-byte Folded Spill
	or	a1, a4, a1
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	srli	a1, a2, 3
	slli	a4, a1, 2
	lw	t3, 32(sp)                      # 4-byte Folded Reload
	add	a1, a1, t3
	sw	a1, 152(sp)                     # 4-byte Folded Spill
	lui	a1, 524288
	addi	a1, a1, 1
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	lui	s3, 1046528
	fmv.w.x	ft8, s3
	lui	a1, 782336
	fmv.w.x	ft9, a1
	lui	a1, 258048
	fmv.w.x	ft10, a1
	lui	s8, 32769
	addi	s8, s8, -1
	sw	s8, 116(sp)                     # 4-byte Folded Spill
	lui	a1, 208896
	addi	s4, a1, 1
	lui	a1, 8
	addi	a1, a1, -512
	sw	a1, 260(sp)                     # 4-byte Folded Spill
	li	a1, 31
	slli	a1, a1, 10
	sw	a1, 256(sp)                     # 4-byte Folded Spill
	addi	a1, t0, 512
	sw	a1, 248(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 4
	addi	a1, a1, 1
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	slli	s1, s1, 6
	add	s1, s1, a0
	sw	t4, 176(sp)                     # 4-byte Folded Spill
	add	s9, t4, a0
	add	a0, s0, a0
	add	a4, s0, a4
	sw	a4, 140(sp)                     # 4-byte Folded Spill
	add	s1, s0, s1
	addi	a1, s0, 704
	sw	a1, 136(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 128
	sw	a0, 288(sp)                     # 4-byte Folded Spill
	addi	a0, a7, 1024
	sw	a0, 132(sp)                     # 4-byte Folded Spill
	addi	a0, s1, 192
	addi	t5, a3, 32
	andi	a1, a2, 7
	sw	a1, 128(sp)                     # 4-byte Folded Spill
	sw	a2, 28(sp)                      # 4-byte Folded Spill
	or	s5, a2, t3
	csrr	a1, tmask
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	lui	s6, 4096
	li	s11, 120
	sw	t2, 100(sp)                     # 4-byte Folded Spill
	addi	a1, t2, 520
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	lw	ra, 40(sp)                      # 4-byte Folded Reload
	mv	a7, ra
	lw	s8, 232(sp)                     # 4-byte Folded Reload
	sw	s2, 172(sp)                     # 4-byte Folded Spill
	sw	s7, 164(sp)                     # 4-byte Folded Spill
	sw	s4, 148(sp)                     # 4-byte Folded Spill
	sw	s9, 144(sp)                     # 4-byte Folded Spill
	sw	s5, 124(sp)                     # 4-byte Folded Spill
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_33 Depth 2
                                        #     Child Loop BB0_11 Depth 2
                                        #     Child Loop BB0_78 Depth 2
                                        #     Child Loop BB0_101 Depth 2
                                        #     Child Loop BB0_109 Depth 2
	lw	a1, 244(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t1
	#NO_APP
	addi	t2, ra, 8
	sltu	a2, t2, a5
	vx_split_n	a1, a2
	beqz	a2, .LBB0_9
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 252(sp)                     # 4-byte Folded Reload
	bnez	a2, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_6 Depth=1
	not	a2, ra
	lw	a3, 108(sp)                     # 4-byte Folded Reload
	add	a3, t2, a3
	andi	a2, a2, 8
	slli	a2, a2, 8
	lw	t6, 240(sp)                     # 4-byte Folded Reload
	add	t6, t6, a2
	lw	a2, 244(sp)                     # 4-byte Folded Reload
	lw	a4, 104(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, a2, a4
	#NO_APP
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	lw	a4, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a4, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_9:                                # %join_stub277
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	a7, 284(sp)                     # 4-byte Folded Spill
	slli	a2, a7, 31
	srli	a7, a2, 20
	vx_join	a1
	#APP
	csrr	s4, tid
	#NO_APP
	#APP
	csrr	a1, ng
	#NO_APP
	srli	s10, s4, 1
	andi	a5, s4, 1
	slli	a4, s10, 8
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	sw	t2, 280(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_30
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 240(sp)                     # 4-byte Folded Reload
	add	a2, a2, a7
	sub	a2, a2, a1
	slli	a1, a5, 2
	or	a1, a4, a1
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	add	a3, a3, a1
	li	a4, -8
	fmv.s	ft0, fa7
	fmv.s	ft1, fa7
	fmv.s	ft2, fa7
	fmv.s	ft3, fa7
	fmv.s	ft4, fa7
	fmv.s	ft5, fa7
	fmv.s	ft6, fa7
	fmv.s	ft7, fa7
.LBB0_11:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -520(a3)
	flw	fs9, -512(a3)
	flw	fs10, -8(a3)
	flw	fs11, 0(a3)
	or	a1, a2, s6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a4, s11, .LBB0_11
.LBB0_12:                               # %.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a1, s10, 5
	slli	a5, a5, 2
	lw	a2, 188(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	sw	a5, 272(sp)                     # 4-byte Folded Spill
	add	a1, a1, a5
	fsw	ft0, 0(a1)
	fsw	ft2, 8(a1)
	fsw	ft4, 16(a1)
	fsw	ft6, 24(a1)
	fsw	ft1, 64(a1)
	fsw	ft3, 72(a1)
	fsw	ft5, 80(a1)
	fsw	ft7, 88(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	slt	a2, s5, ra
	vx_split	a1, a2
.Lpcrel_hi0:
	auipc	t6, %pcrel_hi(.LCPI0_0)
	fmv.s	fa5, ft8
	lui	t2, 260096
	bnez	a2, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa4
.LBB0_14:                               # %join_stub276
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	s4, s4, 1
	slli	a2, s10, 3
	sw	a2, 268(sp)                     # 4-byte Folded Spill
	andi	a2, s4, 2
	sw	a2, 264(sp)                     # 4-byte Folded Spill
	vx_join	a1
	slt	a2, ra, s5
	vx_split_n	a1, a2
	fmv.s	fa3, ft8
	beqz	a2, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa4, fa3
.LBB0_16:                               # %join_stub275
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	addi	a1, ra, 2
	slt	a2, s5, a1
	vx_split	a1, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_18:                               # %join_stub274
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a1
	addi	a1, ra, 3
	slt	a2, s5, a1
	vx_split	a1, a2
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa2
.LBB0_20:                               # %join_stub273
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, ra, 4
	slt	a2, s5, a1
	vx_split	a1, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_22:                               # %join_stub272
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a1
	addi	a1, ra, 5
	slt	a2, s5, a1
	vx_split	a1, a2
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa2
.LBB0_24:                               # %join_stub271
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, ra, 6
	slt	a2, s5, a1
	vx_split	a1, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_26:                               # %join_stub270
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a1
	addi	a1, ra, 7
	slt	a2, s5, a1
	vx_split	a1, a2
	fmv.s	fa3, ft8
	bnez	a2, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa3, fa2
.LBB0_28:                               # %join_stub269
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	ra, 292(sp)                     # 4-byte Folded Spill
	sw	s10, 276(sp)                    # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	vx_join	a1
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi1:
	auipc	s10, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a1, %pcrel_hi(.LCPI0_2)
	sw	a1, 296(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a1, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a5, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	s0, %pcrel_hi(.LCPI0_5)
	fsw	fa5, 0(s7)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fa5, 0(s8)
	flw	fa4, 0(s7)
.Lpcrel_hi6:
	auipc	s11, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	s4, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	t4, %pcrel_hi(.LCPI0_8)
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(s7)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fa5, 0(s8)
	flw	fa4, 0(s7)
.Lpcrel_hi9:
	auipc	a3, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	ra, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	a2, %pcrel_hi(.LCPI0_11)
	fsub.s	fa4, fa5, fa4
	fle.s	a4, fa6, fa4
	fle.s	a7, fa4, fa7
	and	a4, a4, a7
	vx_split_n	a7, a4
	fmv.w.x	fa5, t2
	beqz	a4, .LBB0_60
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(s0)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(s11)
	fmadd.s	fa3, fa4, fa3, ft9
	fcvt.w.s	a4, fa3, rtz
	fcvt.s.w	fa3, a4
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(s4)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi8)(t4)
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(a3)
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(ra)
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(a2)
	fmadd.s	fa3, fa4, fa3, fa0
	slli	a4, a4, 23
	add	a4, a4, t2
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, ft10
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	fmv.w.x	fa3, a4
	fmul.s	fa4, fa4, fa3
	j	.LBB0_75
.LBB0_30:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	add	a3, a3, s10
	lw	t2, 240(sp)                     # 4-byte Folded Reload
	add	a7, t2, a7
	slli	t3, a5, 2
	fmv.w.x	ft0, zero
	sub	t2, a7, a1
	addi	t4, a3, 2
	or	t6, a4, t3
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	add	t6, a1, t6
	li	s0, -8
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
	j	.LBB0_33
.LBB0_31:                               # %join_stub247
                                        #   in Loop: Header=BB0_33 Depth=2
	vx_join	s2
	or	a1, s1, t3
	fmv.w.x	fs11, a1
.LBB0_32:                               # %join_stub248
                                        #   in Loop: Header=BB0_33 Depth=2
	vx_join	a7
	add	a1, t2, a2
	or	a1, a1, s6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	addi	s0, s0, 8
	addi	a2, a2, 16
	bgeu	s0, s11, .LBB0_12
.LBB0_33:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t3, 0
	slti	a4, a3, 1024
	vx_split_n	a7, a4
	add	a1, t6, a2
	beqz	a4, .LBB0_36
# %bb.34:                               #   in Loop: Header=BB0_33 Depth=2
	beqz	a6, .LBB0_39
# %bb.35:                               #   in Loop: Header=BB0_33 Depth=2
	lhu	t3, 0(a1)
.LBB0_36:                               #   in Loop: Header=BB0_33 Depth=2
	li	s1, 0
	vx_split_n	s2, a4
	beqz	a4, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_33 Depth=2
	lh	s1, 2(a1)
	slli	s1, s1, 16
.LBB0_38:                               # %join_stub
                                        #   in Loop: Header=BB0_33 Depth=2
	vx_join	s2
	or	t3, s1, t3
	fmv.w.x	fs8, t3
	j	.LBB0_40
.LBB0_39:                               #   in Loop: Header=BB0_33 Depth=2
	flw	fs8, 0(a1)
.LBB0_40:                               # %join_stub251
                                        #   in Loop: Header=BB0_33 Depth=2
	vx_join	a7
	li	t3, 0
	vx_split_n	a7, a4
	beqz	a4, .LBB0_43
# %bb.41:                               #   in Loop: Header=BB0_33 Depth=2
	beqz	a6, .LBB0_46
# %bb.42:                               #   in Loop: Header=BB0_33 Depth=2
	lhu	t3, 8(a1)
.LBB0_43:                               #   in Loop: Header=BB0_33 Depth=2
	li	s1, 0
	vx_split_n	s2, a4
	beqz	a4, .LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_33 Depth=2
	lh	s1, 10(a1)
	slli	s1, s1, 16
.LBB0_45:                               # %join_stub245
                                        #   in Loop: Header=BB0_33 Depth=2
	vx_join	s2
	or	a4, s1, t3
	fmv.w.x	fs9, a4
	j	.LBB0_47
.LBB0_46:                               #   in Loop: Header=BB0_33 Depth=2
	flw	fs9, 8(a1)
.LBB0_47:                               # %join_stub250
                                        #   in Loop: Header=BB0_33 Depth=2
	vx_join	a7
	li	t3, 0
	slti	a4, t4, 1024
	vx_split_n	a7, a4
	beqz	a4, .LBB0_50
# %bb.48:                               #   in Loop: Header=BB0_33 Depth=2
	beqz	a6, .LBB0_53
# %bb.49:                               #   in Loop: Header=BB0_33 Depth=2
	lhu	t3, 512(a1)
.LBB0_50:                               #   in Loop: Header=BB0_33 Depth=2
	li	s1, 0
	vx_split_n	s2, a4
	beqz	a4, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_33 Depth=2
	lh	s1, 514(a1)
	slli	s1, s1, 16
.LBB0_52:                               # %join_stub246
                                        #   in Loop: Header=BB0_33 Depth=2
	vx_join	s2
	or	t3, s1, t3
	fmv.w.x	fs10, t3
	j	.LBB0_54
.LBB0_53:                               #   in Loop: Header=BB0_33 Depth=2
	flw	fs10, 512(a1)
.LBB0_54:                               # %join_stub249
                                        #   in Loop: Header=BB0_33 Depth=2
	vx_join	a7
	li	t3, 0
	vx_split_n	a7, a4
	beqz	a4, .LBB0_57
# %bb.55:                               #   in Loop: Header=BB0_33 Depth=2
	beqz	a6, .LBB0_59
# %bb.56:                               #   in Loop: Header=BB0_33 Depth=2
	lhu	t3, 520(a1)
.LBB0_57:                               #   in Loop: Header=BB0_33 Depth=2
	li	s1, 0
	vx_split_n	s2, a4
	beqz	a4, .LBB0_31
# %bb.58:                               #   in Loop: Header=BB0_33 Depth=2
	lh	s1, 522(a1)
	slli	s1, s1, 16
	j	.LBB0_31
.LBB0_59:                               #   in Loop: Header=BB0_33 Depth=2
	flw	fs11, 520(a1)
	j	.LBB0_32
.LBB0_60:                               #   in Loop: Header=BB0_6 Depth=1
	feq.s	a4, fa4, fa4
	xori	t3, a4, 1
	vx_split	a4, t3
	bnez	t3, .LBB0_74
# %bb.61:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(s10)
	lui	t2, 522240
	fmv.w.x	fa3, t2
	flt.s	t3, fa2, fa4
	vx_split	s2, t3
	bnez	t3, .LBB0_73
# %bb.62:                               #   in Loop: Header=BB0_6 Depth=1
	lw	t2, 296(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(t2)
	flt.s	s1, fa4, fa3
	vx_split	t3, s1
	fmv.w.x	fa3, zero
	bnez	s1, .LBB0_72
# %bb.63:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(a1)
	fmul.s	fa3, fa4, fa3
	fmv.w.x	fa2, zero
	fle.s	s1, fa2, fa3
	xor	s1, s1, zero
	snez	s1, s1
	vx_split	s3, s1
	fmv.s	fa2, ft10
	bnez	s1, .LBB0_65
# %bb.64:                               #   in Loop: Header=BB0_6 Depth=1
	fmv.s	fa2, ft9
.LBB0_65:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	fa3, fa3, fa2
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(s0)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(s11)
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(s4)
	fcvt.w.s	s5, fa3, rtz
	fcvt.s.w	fa3, s5
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(t4)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(a3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(ra)
	fmadd.s	fa0, fa4, ft0, fa0
	fmadd.s	fa2, fa4, fa0, fa2
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(a2)
	vx_join	s3
	slti	s1, s5, 128
	xori	s1, s1, 1
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, ft10
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	vx_split_n	s3, s1
	beqz	s1, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_6 Depth=1
	lui	t2, 520192
	fmv.w.x	fa3, t2
	fmul.s	fa4, fa4, fa3
	fadd.s	fa3, fa4, fa4
	j	.LBB0_71
.LBB0_67:                               #   in Loop: Header=BB0_6 Depth=1
	slti	s6, s5, -126
	slli	s5, s5, 23
	vx_split_n	s1, s6
	beqz	s6, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_6 Depth=1
	lui	t2, 309248
	add	s5, s5, t2
	fmv.w.x	fa3, s5
	fmul.s	fa4, fa4, fa3
	lui	t2, 210944
	fmv.w.x	fa3, t2
	fmul.s	fa3, fa4, fa3
	j	.LBB0_70
.LBB0_69:                               #   in Loop: Header=BB0_6 Depth=1
	lui	t2, 260096
	add	s5, s5, t2
	fmv.w.x	fa3, s5
	fmul.s	fa3, fa4, fa3
.LBB0_70:                               # %join_stub252
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s1
.LBB0_71:                               # %join_stub253
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s3
	lui	s3, 1046528
.LBB0_72:                               # %join_stub254
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t3
.LBB0_73:                               # %join_stub255
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s2
	fmv.s	fa4, fa3
.LBB0_74:                               # %join_stub256
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
.LBB0_75:                               # %join_stub268
                                        #   in Loop: Header=BB0_6 Depth=1
	lui	s8, 260096
	vx_join	a7
	fsw	fa4, 0(s9)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a4, 128(sp)                     # 4-byte Folded Reload
	lw	a7, 292(sp)                     # 4-byte Folded Reload
	or	s6, a7, a4
	csrr	s7, tmask
	lw	s2, 152(sp)                     # 4-byte Folded Reload
	lw	s9, 140(sp)                     # 4-byte Folded Reload
	lw	s5, 288(sp)                     # 4-byte Folded Reload
	j	.LBB0_78
.LBB0_76:                               #   in Loop: Header=BB0_78 Depth=2
	lui	a4, 782336
	fmv.w.x	fa3, a4
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(s0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(s11)
	fmadd.s	fa3, fa4, fa2, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(s4)
	fcvt.w.s	a4, fa3, rtz
	fcvt.s.w	fa3, a4
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t4)
	fmadd.s	fa4, fa3, fa0, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(a3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(ra)
	fmadd.s	fa2, fa4, fa2, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi11)(a2)
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa0
	fmadd.s	fa3, fa4, fa3, ft0
	lui	t2, 258048
	fmv.w.x	fa2, t2
	slli	a4, a4, 23
	add	a4, a4, s8
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	fmv.w.x	fa3, a4
	fmul.s	fa4, fa4, fa3
.LBB0_77:                               # %join_stub266
                                        #   in Loop: Header=BB0_78 Depth=2
	vx_join	a7
	fsw	fa4, 0(s5)
	addi	s5, s5, 64
	addi	s9, s9, 8
	addi	s2, s2, 2
	xor	a4, s5, a0
	seqz	a4, a4
	vx_pred_n	a4, s7
	bnez	a4, .LBB0_96
.LBB0_78:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a7, s2, s6
	vx_split	a4, a7
	fmv.w.x	fa4, s3
	bnez	a7, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_78 Depth=2
	flw	fa4, -640(s5)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa3
.LBB0_80:                               # %join_stub267
                                        #   in Loop: Header=BB0_78 Depth=2
	vx_join	a4
	flw	fa3, 0(s9)
	fsub.s	fa4, fa4, fa3
	fmv.w.x	fa3, zero
	fle.s	a4, fa6, fa4
	fle.s	a7, fa4, fa3
	and	a4, a4, a7
	vx_split	a7, a4
	bnez	a4, .LBB0_76
# %bb.81:                               #   in Loop: Header=BB0_78 Depth=2
	feq.s	a4, fa4, fa4
	xori	t3, a4, 1
	vx_split	a4, t3
	bnez	t3, .LBB0_95
# %bb.82:                               #   in Loop: Header=BB0_78 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(s10)
	flt.s	t3, fa2, fa4
	vx_split	s3, t3
	lui	t2, 522240
	fmv.w.x	fa2, t2
	bnez	t3, .LBB0_94
# %bb.83:                               #   in Loop: Header=BB0_78 Depth=2
	lw	t2, 296(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(t2)
	flt.s	s1, fa4, fa2
	vx_split	t3, s1
	bnez	s1, .LBB0_93
# %bb.84:                               #   in Loop: Header=BB0_78 Depth=2
	sw	s10, 236(sp)                    # 4-byte Folded Spill
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(a1)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	s1, fa1, fa2
	lui	t2, 258048
	fmv.w.x	fa3, t2
	xor	s1, s1, zero
	snez	s1, s1
	vx_split	s10, s1
	fmv.s	fa1, fa3
	bnez	s1, .LBB0_86
# %bb.85:                               #   in Loop: Header=BB0_78 Depth=2
	lui	t2, 782336
	fmv.w.x	fa1, t2
.LBB0_86:                               #   in Loop: Header=BB0_78 Depth=2
	fadd.s	fa2, fa2, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a5)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(s0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(s11)
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(s4)
	fcvt.w.s	s1, fa2, rtz
	fcvt.s.w	fa2, s1
	fmadd.s	fa4, fa2, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(t4)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(ra)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(a2)
	vx_join	s10
	slti	s10, s1, 128
	xori	t2, s10, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	vx_split_n	s10, t2
	beqz	t2, .LBB0_88
# %bb.87:                               #   in Loop: Header=BB0_78 Depth=2
	lui	t2, 520192
	fmv.w.x	fa3, t2
	fmul.s	fa4, fa4, fa3
	fadd.s	fa3, fa4, fa4
	j	.LBB0_92
.LBB0_88:                               #   in Loop: Header=BB0_78 Depth=2
	slti	t2, s1, -126
	slli	s1, s1, 23
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	vx_split_n	s1, t2
	sw	s1, 88(sp)                      # 4-byte Folded Spill
	beqz	t2, .LBB0_90
# %bb.89:                               #   in Loop: Header=BB0_78 Depth=2
	lui	t2, 309248
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	add	s1, s1, t2
	fmv.w.x	fa3, s1
	fmul.s	fa4, fa4, fa3
	lui	t2, 210944
	fmv.w.x	fa3, t2
	fmul.s	fa3, fa4, fa3
	j	.LBB0_91
.LBB0_90:                               #   in Loop: Header=BB0_78 Depth=2
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	add	s1, s1, s8
	fmv.w.x	fa3, s1
	fmul.s	fa3, fa4, fa3
.LBB0_91:                               # %join_stub257
                                        #   in Loop: Header=BB0_78 Depth=2
	lw	t2, 88(sp)                      # 4-byte Folded Reload
	vx_join	t2
.LBB0_92:                               # %join_stub258
                                        #   in Loop: Header=BB0_78 Depth=2
	vx_join	s10
	lw	s10, 236(sp)                    # 4-byte Folded Reload
.LBB0_93:                               # %join_stub259
                                        #   in Loop: Header=BB0_78 Depth=2
	vx_join	t3
	fmv.s	fa2, fa3
.LBB0_94:                               # %join_stub260
                                        #   in Loop: Header=BB0_78 Depth=2
	vx_join	s3
	fmv.s	fa4, fa2
	lui	s3, 1046528
.LBB0_95:                               # %join_stub261
                                        #   in Loop: Header=BB0_78 Depth=2
	vx_join	a4
	j	.LBB0_77
.LBB0_96:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a1, 220(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 208(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	s2, 172(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(s2)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a1, 252(sp)                     # 4-byte Folded Reload
	lw	s7, 164(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_98
# %bb.97:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	lw	a2, 292(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	lw	a3, 248(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, a3, a2
	#NO_APP
	lw	t6, 48(sp)                      # 4-byte Folded Reload
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_98:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 248(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t1
	#NO_APP
	csrr	a1, tmask
	lw	a2, 288(sp)                     # 4-byte Folded Reload
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	lw	s4, 148(sp)                     # 4-byte Folded Reload
	lw	s9, 144(sp)                     # 4-byte Folded Reload
	lw	s5, 124(sp)                     # 4-byte Folded Reload
	lui	s6, 4096
	li	s11, 120
	lw	s0, 116(sp)                     # 4-byte Folded Reload
	lui	s1, 817152
	li	s8, 126
	lui	ra, 2048
	j	.LBB0_101
.LBB0_99:                               #   in Loop: Header=BB0_101 Depth=2
	slli	a7, t3, 18
	srli	a7, a7, 31
	add	t3, t3, s0
	add	a7, t3, a7
	srli	a7, a7, 13
	or	a4, a7, a4
.LBB0_100:                              # %join_stub265
                                        #   in Loop: Header=BB0_101 Depth=2
	vx_join	a5
	sh	a4, 0(a3)
	addi	a3, a3, 32
	addi	a2, a2, 64
	xor	a4, a3, t5
	seqz	a4, a4
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_108
.LBB0_101:                              #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 0(a2)
	slli	a5, a4, 1
	srli	a4, a4, 31
	srli	t3, a5, 1
	slli	a4, a4, 15
	add	a5, t3, s1
	srli	a5, a5, 24
	sltiu	a7, a5, 15
	vx_split	a5, a7
	bnez	a7, .LBB0_99
# %bb.102:                              #   in Loop: Header=BB0_101 Depth=2
	sltu	t2, t3, s4
	vx_split	a7, t2
	bnez	t2, .LBB0_107
# %bb.103:                              #   in Loop: Header=BB0_101 Depth=2
	srli	t4, t3, 23
	sltiu	t6, t4, 113
	vx_split_n	t2, t6
	beqz	t6, .LBB0_105
# %bb.104:                              #   in Loop: Header=BB0_101 Depth=2
	sub	t6, s8, t4
	slli	t3, t3, 9
	li	s10, 125
	sub	t4, s10, t4
	srli	t3, t3, 9
	li	s10, -1
	sll	t4, s10, t4
	or	t3, t3, ra
	not	t4, t4
	add	t4, t3, t4
	srl	t3, t3, t6
	andi	t3, t3, 1
	add	t3, t4, t3
	srl	t3, t3, t6
	or	a4, t3, a4
	j	.LBB0_106
.LBB0_105:                              #   in Loop: Header=BB0_101 Depth=2
	lui	t4, 522240
	sltu	t4, t4, t3
	slli	t3, t3, 10
	srli	t3, t3, 23
	lw	t6, 260(sp)                     # 4-byte Folded Reload
	or	t3, t3, t6
	czero.eqz	t3, t3, t4
	lw	t6, 256(sp)                     # 4-byte Folded Reload
	czero.nez	t4, t6, t4
	or	a4, t4, a4
	or	a4, t3, a4
.LBB0_106:                              # %join_stub262
                                        #   in Loop: Header=BB0_101 Depth=2
	vx_join	t2
.LBB0_107:                              # %join_stub263
                                        #   in Loop: Header=BB0_101 Depth=2
	vx_join	a7
	j	.LBB0_100
.LBB0_108:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	lw	a7, 276(sp)                     # 4-byte Folded Reload
	add	a1, a7, a1
	lw	a4, 264(sp)                     # 4-byte Folded Reload
	slli	a2, a4, 1
	lw	a5, 268(sp)                     # 4-byte Folded Reload
	or	a3, a5, a4
	add	a4, a5, a4
	slli	a5, a5, 1
	slli	a7, a7, 9
	lw	t2, 184(sp)                     # 4-byte Folded Reload
	add	a2, t2, a2
	slli	a3, a3, 1
	slli	a4, a4, 1
	lw	t3, 272(sp)                     # 4-byte Folded Reload
	or	t4, a7, t3
	#APP
	csrr	a7, ng
	#NO_APP
	slli	a1, a1, 2
	add	a2, a2, a5
	add	a3, t2, a3
	add	a5, a4, t2
	lw	t2, 176(sp)                     # 4-byte Folded Reload
	add	t2, t2, a1
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	add	t4, a1, t4
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	sub	t6, a1, a7
	li	s0, -16
	lui	a4, 256
	li	a7, 112
.LBB0_109:                              #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(t2)
	flw	fa4, -1024(t4)
	flw	fa3, -1016(t4)
	flw	fa2, -1008(t4)
	flw	fa1, -1000(t4)
	flw	ft1, 0(t4)
	flw	ft3, 8(t4)
	flw	ft5, 16(t4)
	flw	ft7, 24(t4)
	flw	fa0, -992(t4)
	flw	ft11, -984(t4)
	flw	fs1, -976(t4)
	flw	fs2, -968(t4)
	flw	fs3, 32(t4)
	flw	fs4, 40(t4)
	flw	fs5, 48(t4)
	flw	fs6, 56(t4)
	flw	fs7, 8(t2)
	flw	fs9, 8(a3)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, ft11
	fmul.s	fa2, fa5, fs1
	fmul.s	fa4, fa5, fs2
	flw	fs10, 32(a5)
	flw	fs11, 40(a5)
	fmul.s	ft1, ft1, fs7
	fmul.s	ft3, fs7, ft3
	fmul.s	ft5, fs7, ft5
	fmul.s	ft7, fs7, ft7
	fmul.s	fs1, fs7, fs3
	fmul.s	fa1, fs7, fs4
	fmul.s	fa3, fs7, fs5
	fmul.s	fa5, fs7, fs6
	or	a1, t6, a4
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	fsw	ft0, -1024(t4)
	fsw	ft2, -1016(t4)
	fsw	ft4, -1008(t4)
	fsw	ft6, -1000(t4)
	fsw	ft1, 0(t4)
	fsw	ft3, 8(t4)
	fsw	ft5, 16(t4)
	fsw	ft7, 24(t4)
	fsw	fs0, -992(t4)
	fsw	fa0, -984(t4)
	fsw	fa2, -976(t4)
	fsw	fa4, -968(t4)
	fsw	fs1, 32(t4)
	fsw	fa1, 40(t4)
	fsw	fa3, 48(t4)
	fsw	fa5, 56(t4)
	addi	s0, s0, 16
	addi	t6, t6, 256
	addi	t4, t4, 64
	bltu	s0, a7, .LBB0_109
# %bb.110:                              #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa4, 0(s9)
	flw	fa3, 0(s2)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fa5, 0(s7)
	lw	s8, 232(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(s8)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a7, 284(sp)                     # 4-byte Folded Reload
	addi	a7, a7, 1
	lw	a5, 228(sp)                     # 4-byte Folded Reload
	lw	ra, 280(sp)                     # 4-byte Folded Reload
	slt	a1, ra, a5
	xori	a1, a1, 1
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	vx_pred_n	a1, a2
	beqz	a1, .LBB0_6
# %bb.111:                              # %.loopexit18.loopexit
	lw	s8, 28(sp)                      # 4-byte Folded Reload
	lw	a7, 24(sp)                      # 4-byte Folded Reload
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	a2, 12(sp)                      # 4-byte Folded Reload
	lw	t5, 32(sp)                      # 4-byte Folded Reload
	lw	t0, 80(sp)                      # 4-byte Folded Reload
	j	.LBB0_113
.LBB0_112:
	slli	t0, t6, 7
.LBB0_113:                              # %.loopexit18
	slli	a0, a2, 16
	add	a0, t2, a0
	csrr	a1, tmask
	j	.LBB0_115
.LBB0_114:                              # %join_stub264
                                        #   in Loop: Header=BB0_115 Depth=1
	vx_join	a2
	sltiu	a2, s8, 2032
	addi	s8, s8, 16
	addi	a7, a7, 64
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_117
.LBB0_115:                              # =>This Inner Loop Header: Depth=1
	srli	a4, s8, 7
	andi	a2, s8, 127
	or	a5, a4, t5
	or	a3, a2, t0
	slti	a2, a5, 128
	slti	a6, a3, 128
	and	a6, a2, a6
	vx_split_n	a2, a6
	beqz	a6, .LBB0_114
# %bb.116:                              #   in Loop: Header=BB0_115 Depth=1
	slli	a4, a4, 2
	slli	a5, a5, 9
	add	a4, t3, a4
	flw	fa5, 0(a7)
	flw	fa4, 0(a4)
	add	a5, a0, a5
	slli	a3, a3, 2
	add	a3, a5, a3
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	j	.LBB0_114
.LBB0_117:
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
