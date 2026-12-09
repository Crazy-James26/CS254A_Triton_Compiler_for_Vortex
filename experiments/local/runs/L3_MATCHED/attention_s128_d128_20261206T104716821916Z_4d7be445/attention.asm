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
	sw	a0, 296(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t4, 24(a0)
	sw	a1, 292(sp)
	sw	a2, 288(sp)
	sw	a3, 284(sp)
	sw	t4, 280(sp)
	#APP
	csrr	a2, 3286
	#NO_APP
	sw	a2, 276(sp)
	#APP
	csrr	t5, 3287
	#NO_APP
	sw	t5, 272(sp)
	#APP
	csrr	a0, 3288
	#NO_APP
	sw	a0, 268(sp)
	#APP
	csrr	s1, 3283
	#NO_APP
	#APP
	csrr	a1, 3295
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	s7, 3281
	#NO_APP
	slli	a3, t5, 7
	sw	a3, 100(sp)                     # 4-byte Folded Spill
	addi	s11, a7, 256
	slli	s4, a2, 4
	slli	s0, s11, 4
	bnez	s7, .LBB0_2
# %bb.1:
	li	a2, 0
	lw	a3, 100(sp)                     # 4-byte Folded Reload
	add	a3, a3, s4
	lui	a5, 524288
	addi	a5, a5, 1
	#APP
	.insn r 11, 6, 0, a5, s11, a5
	#NO_APP
	mv	t6, a1
	#APP
	.insn r4 43, 0, 0, t6, s0, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	lui	a5, 1
	#APP
	.insn r 11, 4, 0, zero, s11, a6
	#NO_APP
	slli	t6, s1, 2
	li	t0, 2047
	addi	a2, a5, 64
	add	a3, t6, a1
	sub	t0, t0, s1
	add	a5, a3, a5
	srli	t0, t0, 4
	add	t1, a3, a2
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
	lui	a5, 3
	lui	t1, 1046528
	add	a4, a3, a5
	addi	t0, a5, 64
	sw	a4, 252(sp)                     # 4-byte Folded Spill
	sw	t1, 0(a4)
	add	t0, a1, t0
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	add	a4, t0, t6
	sw	a4, 204(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	addi	t3, s4, 16
	blez	t3, .LBB0_80
# %bb.5:
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	sw	t5, 20(sp)                      # 4-byte Folded Spill
	sw	t4, 24(sp)                      # 4-byte Folded Spill
	sw	zero, 76(sp)                    # 4-byte Folded Spill
	slti	t4, t3, 128
	li	t5, 128
	lui	t0, 4
	sw	t6, 264(sp)                     # 4-byte Folded Spill
	slli	t6, s1, 3
	slli	t2, s1, 5
	fmv.w.x	fa5, t1
	lui	t1, 797408
	czero.nez	t5, t5, t4
	czero.eqz	t3, t3, t4
	addi	t4, t0, -1920
	andi	t6, t6, 96
	sw	a0, 260(sp)                     # 4-byte Folded Spill
	mv	a0, s0
	add	s0, a1, t2
	mv	a4, a3
	mv	a3, s1
	addi	s1, t0, -1916
	addi	s2, t0, -1912
	addi	s3, t0, -1908
	sw	s4, 32(sp)                      # 4-byte Folded Spill
	addi	s4, t0, -1904
	addi	s5, t0, -1900
	addi	s6, t0, -1896
	sw	s7, 248(sp)                     # 4-byte Folded Spill
	addi	s7, t0, -1892
	addi	s8, t0, -1280
	addi	s9, t0, -1276
	addi	s10, t0, -1272
	sw	s11, 92(sp)                     # 4-byte Folded Spill
	addi	s11, t0, -1268
	addi	ra, t0, -1264
	addi	a5, t0, -1260
	fmv.w.x	fa4, t1
	addi	t1, t0, -1256
	or	t3, t3, t5
	sw	t3, 200(sp)                     # 4-byte Folded Spill
	addi	t3, t0, -1252
	add	t4, a1, t4
	add	s1, s0, s1
	sw	s1, 88(sp)                      # 4-byte Folded Spill
	add	s2, s0, s2
	sw	s2, 68(sp)                      # 4-byte Folded Spill
	add	s3, s0, s3
	sw	s3, 64(sp)                      # 4-byte Folded Spill
	add	s4, s0, s4
	sw	s4, 60(sp)                      # 4-byte Folded Spill
	add	s5, s0, s5
	sw	s5, 56(sp)                      # 4-byte Folded Spill
	add	s6, s0, s6
	sw	s6, 52(sp)                      # 4-byte Folded Spill
	add	s7, s0, s7
	sw	s7, 48(sp)                      # 4-byte Folded Spill
	add	s8, s0, s8
	sw	s8, 196(sp)                     # 4-byte Folded Spill
	add	s9, s0, s9
	sw	s9, 192(sp)                     # 4-byte Folded Spill
	add	s10, s0, s10
	sw	s10, 188(sp)                    # 4-byte Folded Spill
	add	s11, s0, s11
	sw	s11, 184(sp)                    # 4-byte Folded Spill
	lw	s11, 92(sp)                     # 4-byte Folded Reload
	add	ra, s0, ra
	sw	ra, 180(sp)                     # 4-byte Folded Spill
	add	a5, s0, a5
	sw	a5, 176(sp)                     # 4-byte Folded Spill
	add	t1, s0, t1
	sw	t1, 172(sp)                     # 4-byte Folded Spill
	add	t3, s0, t3
	sw	t3, 168(sp)                     # 4-byte Folded Spill
	slli	a5, t6, 2
	add	a5, t4, a5
	sw	a5, 164(sp)                     # 4-byte Folded Spill
	add	t2, t4, t2
	sw	t2, 44(sp)                      # 4-byte Folded Spill
	slli	a5, a3, 28
	srli	a5, a5, 30
	slli	t1, a5, 11
	add	a2, a2, t1
	slli	t6, t6, 1
	add	t6, a1, t6
	addi	t1, t0, -704
	add	t1, t6, t1
	sw	t1, 160(sp)                     # 4-byte Folded Spill
	lui	t1, 3
	addi	t1, t1, 128
	add	t5, a1, t1
	slli	t1, a3, 1
	add	t1, t1, a1
	addi	t2, t0, -1344
	add	t6, a1, t2
	slli	a5, a5, 10
	srli	t2, a3, 3
	slli	t3, t2, 2
	add	t3, t3, a1
	add	a5, a5, a1
	add	a1, a2, a1
	addi	a2, a0, 1
	sw	a2, 40(sp)                      # 4-byte Folded Spill
	addi	a2, a0, 2
	sw	a2, 36(sp)                      # 4-byte Folded Spill
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 7
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	fmv.w.x	fa3, zero
	addi	a0, t0, -1408
	addi	a2, t0, -768
	addi	t4, t0, -448
	lw	s3, 32(sp)                      # 4-byte Folded Reload
	add	t2, t2, s3
	sw	t2, 148(sp)                     # 4-byte Folded Spill
	li	t0, 127
	sub	t0, t0, a3
	lui	t2, 524288
	addi	t2, t2, 1
	sw	t2, 96(sp)                      # 4-byte Folded Spill
	lui	t2, 782336
	fmv.w.x	fa2, t2
	lui	t2, 258048
	fmv.w.x	fa1, t2
	lui	ra, 260096
	fmv.w.x	fa0, ra
	lui	s4, 32769
	addi	s4, s4, -1
	lui	t2, 208896
	addi	s0, t2, 1
	lui	t2, 8
	addi	t2, t2, -512
	sw	t2, 212(sp)                     # 4-byte Folded Spill
	li	t2, 31
	slli	t2, t2, 10
	sw	t2, 208(sp)                     # 4-byte Folded Spill
	add	t1, t1, a0
	add	t3, t3, a0
	sw	t3, 140(sp)                     # 4-byte Folded Spill
	add	t2, a4, a0
	add	s2, a4, a2
	sw	a4, 12(sp)                      # 4-byte Folded Spill
	add	a4, a4, t4
	sw	a4, 132(sp)                     # 4-byte Folded Spill
	srli	a0, t0, 4
	sw	t6, 152(sp)                     # 4-byte Folded Spill
	lw	a2, 264(sp)                     # 4-byte Folded Reload
	add	t6, t6, a2
	sw	t6, 240(sp)                     # 4-byte Folded Spill
	slli	a2, a0, 5
	add	a2, t1, a2
	addi	a4, t1, 704
	sw	a4, 128(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 6
	addi	a4, a5, 512
	sw	a4, 124(sp)                     # 4-byte Folded Spill
	add	a0, t2, a0
	addi	a1, a1, 960
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	addi	s8, a0, 192
	addi	s1, a2, 736
	andi	a0, a3, 12
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	andi	a0, a3, 7
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	sw	a3, 28(sp)                      # 4-byte Folded Spill
	or	a5, a3, s3
	csrr	a0, tmask
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	lui	t0, 4096
	li	s6, 120
	sw	t2, 244(sp)                     # 4-byte Folded Spill
	addi	a0, t2, 128
	sw	a0, 236(sp)                     # 4-byte Folded Spill
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	sw	t5, 156(sp)                     # 4-byte Folded Spill
	sw	s0, 144(sp)                     # 4-byte Folded Spill
	sw	s2, 136(sp)                     # 4-byte Folded Spill
	sw	a5, 108(sp)                     # 4-byte Folded Spill
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_46 Depth 2
                                        #     Child Loop BB0_69 Depth 2
                                        #     Child Loop BB0_77 Depth 2
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	add	a0, s3, a0
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, s11, a1
	#NO_APP
	mv	t6, t5
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s11, a6
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a2, ng
	#NO_APP
	srli	t1, a0, 1
	slli	a1, a0, 1
	sw	a2, 232(sp)                     # 4-byte Folded Spill
	sub	a2, t5, a2
	slli	a3, a0, 2
	andi	a1, a1, 2
	sw	a1, 220(sp)                     # 4-byte Folded Spill
	slli	a1, t1, 8
	andi	a3, a3, 4
	sw	a3, 224(sp)                     # 4-byte Folded Spill
	or	a3, a1, a3
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	add	a3, a1, a3
	li	a4, -8
	fmv.s	ft0, fa3
	fmv.s	ft1, fa3
	fmv.s	ft2, fa3
	fmv.s	ft3, fa3
	fmv.s	ft4, fa3
	fmv.s	ft5, fa3
	fmv.s	ft6, fa3
	fmv.s	ft7, fa3
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -512(a3)
	flw	fs9, -504(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a2, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a4, s6, .LBB0_9
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	andi	a0, a0, 1
	slli	a1, t1, 5
	lw	a2, 164(sp)                     # 4-byte Folded Reload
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
	slt	a1, a5, s3
	vx_split	a0, a1
.Lpcrel_hi0:
	auipc	t6, %pcrel_hi(.LCPI0_0)
	fmv.s	ft0, fa5
	bnez	a1, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a1)
	flw	ft1, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	ft0, ft0, ft1
.LBB0_12:                               # %join_stub153
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a1, t1, 3
	sw	a1, 216(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a1, s3, a5
	vx_split_n	a0, a1
	fmv.s	ft2, fa5
	beqz	a1, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	flw	ft2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	ft2, ft1, ft2
.LBB0_14:                               # %join_stub152
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	addi	a0, s3, 2
	slt	a1, a5, a0
	vx_split	a0, a1
	fmv.s	ft1, fa5
	bnez	a1, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	flw	ft3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	ft1, ft1, ft3
.LBB0_16:                               # %join_stub151
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft0, ft2
	vx_join	a0
	addi	a0, s3, 3
	slt	a1, a5, a0
	vx_split	a0, a1
	fmv.s	ft0, fa5
	bnez	a1, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a1)
	flw	ft3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	ft0, ft0, ft3
.LBB0_18:                               # %join_stub150
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a0
	addi	a0, s3, 4
	slt	a1, a5, a0
	vx_split	a0, a1
	fmv.s	ft1, fa5
	bnez	a1, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	flw	ft3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	ft1, ft1, ft3
.LBB0_20:                               # %join_stub149
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft0
	vx_join	a0
	addi	a0, s3, 5
	slt	a1, a5, a0
	vx_split	a0, a1
	fmv.s	ft0, fa5
	bnez	a1, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	flw	ft0, 0(a1)
	flw	ft3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	ft0, ft0, ft3
.LBB0_22:                               # %join_stub148
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft2, ft2, ft1
	vx_join	a0
	addi	a0, s3, 6
	slt	a1, a5, a0
	vx_split	a0, a1
	fmv.s	ft1, fa5
	bnez	a1, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	flw	ft1, 0(a1)
	flw	ft3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	ft1, ft1, ft3
.LBB0_24:                               # %join_stub147
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	ft0, ft2, ft0
	vx_join	a0
	addi	a0, s3, 7
	slt	a1, a5, a0
	vx_split	a0, a1
	fmv.s	ft2, fa5
	bnez	a1, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	flw	ft2, 0(a1)
	flw	ft3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	ft2, ft2, ft3
.LBB0_26:                               # %join_stub146
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	t1, 228(sp)                     # 4-byte Folded Spill
	fmax.s	ft0, ft0, ft1
	vx_join	a0
	fmax.s	ft0, ft0, ft2
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 264(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 260(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	t2, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	t5, %pcrel_hi(.LCPI0_4)
	lw	a2, 244(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a1, 252(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a1)
	flw	ft1, 0(a2)
.Lpcrel_hi5:
	auipc	a0, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	s9, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	t0, %pcrel_hi(.LCPI0_7)
	fmax.s	ft0, ft0, ft1
	fsw	ft0, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	flw	ft0, 0(a1)
	flw	ft1, 0(a2)
.Lpcrel_hi8:
	auipc	s0, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	a5, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t4, %pcrel_hi(.LCPI0_10)
	fsub.s	ft0, ft0, ft1
	fle.s	a1, fa4, ft0
	fle.s	a2, ft0, fa3
	and	a2, a1, a2
	vx_split_n	a1, a2
.Lpcrel_hi11:
	auipc	a4, %pcrel_hi(.LCPI0_11)
	beqz	a2, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	flw	ft1, %pcrel_lo(.Lpcrel_hi3)(t2)
	flw	ft2, %pcrel_lo(.Lpcrel_hi4)(t5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi5)(a0)
	flw	ft4, %pcrel_lo(.Lpcrel_hi6)(s9)
	fmadd.s	ft1, ft0, ft1, fa2
	fcvt.w.s	a2, ft1, rtz
	fcvt.s.w	ft1, a2
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi8)(s0)
	flw	ft3, %pcrel_lo(.Lpcrel_hi9)(a5)
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi10)(t4)
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi11)(a4)
	fmadd.s	ft1, ft0, ft1, ft4
	slli	a2, a2, 23
	add	a2, a2, ra
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa1
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft0, ft0, ft1, fa0
	fmv.w.x	ft1, a2
	fmul.s	ft0, ft0, ft1
	j	.LBB0_43
.LBB0_28:                               #   in Loop: Header=BB0_6 Depth=1
	feq.s	a2, ft0, ft0
	xori	a3, a2, 1
	vx_split	a2, a3
	bnez	a3, .LBB0_42
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 264(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi1)(a3)
	lui	a3, 522240
	fmv.w.x	ft1, a3
	flt.s	t1, ft2, ft0
	vx_split	a3, t1
	bnez	t1, .LBB0_41
# %bb.30:                               #   in Loop: Header=BB0_6 Depth=1
	lw	t1, 260(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(t1)
	flt.s	t3, ft0, ft1
	vx_split	t1, t3
	fmv.w.x	ft1, zero
	bnez	t3, .LBB0_40
# %bb.31:                               #   in Loop: Header=BB0_6 Depth=1
	mv	s7, s3
	flw	ft1, %pcrel_lo(.Lpcrel_hi3)(t2)
	fmul.s	ft1, ft0, ft1
	fmv.w.x	ft2, zero
	fle.s	t3, ft2, ft1
	xor	t3, t3, zero
	snez	s2, t3
	vx_split	t3, s2
	fmv.s	ft2, fa1
	bnez	s2, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_6 Depth=1
	fmv.s	ft2, fa2
.LBB0_33:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	ft1, ft1, ft2
	flw	ft2, %pcrel_lo(.Lpcrel_hi4)(t5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi5)(a0)
	flw	ft4, %pcrel_lo(.Lpcrel_hi6)(s9)
	flw	ft5, %pcrel_lo(.Lpcrel_hi7)(t0)
	fcvt.w.s	s2, ft1, rtz
	fcvt.s.w	ft1, s2
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi8)(s0)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi9)(a5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi10)(t4)
	fmadd.s	ft4, ft0, ft5, ft4
	fmadd.s	ft2, ft0, ft4, ft2
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi11)(a4)
	vx_join	t3
	slti	t3, s2, 128
	xori	s3, t3, 1
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa1
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft0, ft0, ft1, fa0
	vx_split_n	t3, s3
	beqz	s3, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_6 Depth=1
	lui	s2, 520192
	fmv.w.x	ft1, s2
	fmul.s	ft0, ft0, ft1
	fadd.s	ft1, ft0, ft0
	mv	s3, s7
	j	.LBB0_39
.LBB0_35:                               #   in Loop: Header=BB0_6 Depth=1
	slti	s5, s2, -126
	slli	s3, s2, 23
	vx_split_n	s2, s5
	beqz	s5, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_6 Depth=1
	lui	s5, 309248
	add	s3, s3, s5
	fmv.w.x	ft1, s3
	fmul.s	ft0, ft0, ft1
	lui	s3, 210944
	fmv.w.x	ft1, s3
	fmul.s	ft1, ft0, ft1
	j	.LBB0_38
.LBB0_37:                               #   in Loop: Header=BB0_6 Depth=1
	add	s3, s3, ra
	fmv.w.x	ft1, s3
	fmul.s	ft1, ft0, ft1
.LBB0_38:                               # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s2
	mv	s3, s7
.LBB0_39:                               # %join_stub130
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t3
.LBB0_40:                               # %join_stub131
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t1
.LBB0_41:                               # %join_stub132
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a3
	fmv.s	ft0, ft1
.LBB0_42:                               # %join_stub133
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
.LBB0_43:                               # %join_stub145
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	sw	s3, 256(sp)                     # 4-byte Folded Spill
	or	a1, s3, a1
	csrr	s3, tmask
	lw	s2, 148(sp)                     # 4-byte Folded Reload
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	lw	a2, 236(sp)                     # 4-byte Folded Reload
	j	.LBB0_46
.LBB0_44:                               #   in Loop: Header=BB0_46 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi3)(t2)
	flw	ft2, %pcrel_lo(.Lpcrel_hi4)(t5)
	flw	ft3, %pcrel_lo(.Lpcrel_hi5)(a0)
	flw	ft4, %pcrel_lo(.Lpcrel_hi6)(s9)
	fmadd.s	ft1, ft0, ft1, fa2
	fcvt.w.s	t3, ft1, rtz
	fcvt.s.w	ft1, t3
	fmadd.s	ft0, ft1, ft2, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t0)
	fmadd.s	ft0, ft1, ft3, ft0
	flw	ft1, %pcrel_lo(.Lpcrel_hi8)(s0)
	flw	ft3, %pcrel_lo(.Lpcrel_hi9)(a5)
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft4, %pcrel_lo(.Lpcrel_hi10)(t4)
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, ft3
	flw	ft2, %pcrel_lo(.Lpcrel_hi11)(a4)
	fmadd.s	ft1, ft0, ft1, ft4
	slli	t3, t3, 23
	add	t3, t3, ra
	fmadd.s	ft1, ft0, ft1, ft2
	fmadd.s	ft1, ft0, ft1, fa1
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft0, ft0, ft1, fa0
	fmv.w.x	ft1, t3
	fmul.s	ft0, ft0, ft1
.LBB0_45:                               # %join_stub143
                                        #   in Loop: Header=BB0_46 Depth=2
	vx_join	t1
	fsw	ft0, 0(a2)
	addi	a2, a2, 64
	addi	a3, a3, 8
	addi	s2, s2, 2
	xor	t1, a2, s8
	seqz	t1, t1
	vx_pred_n	t1, s3
	bnez	t1, .LBB0_64
.LBB0_46:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	t3, s2, a1
	vx_split	t1, t3
	fmv.s	ft0, fa5
	bnez	t3, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_46 Depth=2
	flw	ft0, -640(a2)
	flw	ft1, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	ft0, ft0, ft1
.LBB0_48:                               # %join_stub144
                                        #   in Loop: Header=BB0_46 Depth=2
	vx_join	t1
	flw	ft1, 0(a3)
	fsub.s	ft0, ft0, ft1
	fle.s	t1, fa4, ft0
	fle.s	t3, ft0, fa3
	and	t3, t1, t3
	vx_split	t1, t3
	bnez	t3, .LBB0_44
# %bb.49:                               #   in Loop: Header=BB0_46 Depth=2
	feq.s	t3, ft0, ft0
	xori	s5, t3, 1
	vx_split	t3, s5
	bnez	s5, .LBB0_63
# %bb.50:                               #   in Loop: Header=BB0_46 Depth=2
	lw	s5, 264(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi1)(s5)
	flt.s	s5, ft1, ft0
	vx_split	s10, s5
	lui	s7, 522240
	fmv.w.x	ft1, s7
	bnez	s5, .LBB0_62
# %bb.51:                               #   in Loop: Header=BB0_46 Depth=2
	lw	s5, 260(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi2)(s5)
	flt.s	s5, ft0, ft1
	vx_split	ra, s5
	fmv.w.x	ft1, zero
	bnez	s5, .LBB0_61
# %bb.52:                               #   in Loop: Header=BB0_46 Depth=2
	flw	ft1, %pcrel_lo(.Lpcrel_hi3)(t2)
	fmv.w.x	ft3, zero
	fmul.s	ft2, ft0, ft1
	fle.s	s5, ft3, ft2
	lui	s7, 258048
	fmv.w.x	ft1, s7
	xor	s5, s5, zero
	snez	s7, s5
	vx_split	s5, s7
	fmv.s	ft3, ft1
	bnez	s7, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_46 Depth=2
	lui	s7, 782336
	fmv.w.x	ft3, s7
.LBB0_54:                               #   in Loop: Header=BB0_46 Depth=2
	fadd.s	ft2, ft2, ft3
	flw	ft3, %pcrel_lo(.Lpcrel_hi4)(t5)
	flw	ft4, %pcrel_lo(.Lpcrel_hi5)(a0)
	flw	ft5, %pcrel_lo(.Lpcrel_hi6)(s9)
	flw	ft6, %pcrel_lo(.Lpcrel_hi7)(t0)
	fcvt.w.s	s7, ft2, rtz
	fcvt.s.w	ft2, s7
	fmadd.s	ft0, ft2, ft3, ft0
	flw	ft3, %pcrel_lo(.Lpcrel_hi8)(s0)
	fmadd.s	ft0, ft2, ft4, ft0
	flw	ft2, %pcrel_lo(.Lpcrel_hi9)(a5)
	flw	ft4, %pcrel_lo(.Lpcrel_hi10)(t4)
	fmadd.s	ft5, ft0, ft6, ft5
	fmadd.s	ft3, ft0, ft5, ft3
	fmadd.s	ft2, ft0, ft3, ft2
	fmadd.s	ft2, ft0, ft2, ft4
	flw	ft3, %pcrel_lo(.Lpcrel_hi11)(a4)
	vx_join	s5
	slti	s5, s7, 128
	xori	s11, s5, 1
	fmadd.s	ft2, ft0, ft2, ft3
	fmadd.s	ft1, ft0, ft2, ft1
	fmadd.s	ft1, ft0, ft1, fa0
	fmadd.s	ft0, ft0, ft1, fa0
	vx_split_n	s5, s11
	beqz	s11, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_46 Depth=2
	lui	s7, 520192
	fmv.w.x	ft1, s7
	fmul.s	ft0, ft0, ft1
	fadd.s	ft1, ft0, ft0
	lw	s11, 92(sp)                     # 4-byte Folded Reload
	j	.LBB0_60
.LBB0_56:                               #   in Loop: Header=BB0_46 Depth=2
	slti	s11, s7, -126
	slli	s7, s7, 23
	sw	s7, 80(sp)                      # 4-byte Folded Spill
	vx_split_n	s7, s11
	sw	s7, 84(sp)                      # 4-byte Folded Spill
	beqz	s11, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_46 Depth=2
	lui	s11, 309248
	lw	s7, 80(sp)                      # 4-byte Folded Reload
	add	s7, s7, s11
	fmv.w.x	ft1, s7
	fmul.s	ft0, ft0, ft1
	lui	s7, 210944
	fmv.w.x	ft1, s7
	fmul.s	ft1, ft0, ft1
	j	.LBB0_59
.LBB0_58:                               #   in Loop: Header=BB0_46 Depth=2
	lui	s11, 260096
	lw	s7, 80(sp)                      # 4-byte Folded Reload
	add	s7, s7, s11
	fmv.w.x	ft1, s7
	fmul.s	ft1, ft0, ft1
.LBB0_59:                               # %join_stub134
                                        #   in Loop: Header=BB0_46 Depth=2
	lw	s7, 84(sp)                      # 4-byte Folded Reload
	vx_join	s7
	lw	s11, 92(sp)                     # 4-byte Folded Reload
.LBB0_60:                               # %join_stub135
                                        #   in Loop: Header=BB0_46 Depth=2
	vx_join	s5
.LBB0_61:                               # %join_stub136
                                        #   in Loop: Header=BB0_46 Depth=2
	vx_join	ra
	lui	ra, 260096
.LBB0_62:                               # %join_stub137
                                        #   in Loop: Header=BB0_46 Depth=2
	vx_join	s10
	fmv.s	ft0, ft1
.LBB0_63:                               # %join_stub138
                                        #   in Loop: Header=BB0_46 Depth=2
	vx_join	t3
	j	.LBB0_45
.LBB0_64:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a0)
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a0)
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a0)
	fadd.s	ft0, ft0, ft1
	fadd.s	ft0, ft0, ft2
	fadd.s	ft0, ft0, ft3
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	flw	ft2, 0(a0)
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	ft3, 0(a0)
	lw	a0, 168(sp)                     # 4-byte Folded Reload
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
	lw	t5, 156(sp)                     # 4-byte Folded Reload
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	lw	a1, 256(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, s11, a1
	#NO_APP
	mv	t6, t5
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_66:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s11, a6
	#NO_APP
	csrr	a0, tmask
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	lw	s0, 144(sp)                     # 4-byte Folded Reload
	lui	t4, 817152
	li	t6, 126
	lui	s3, 2048
	li	s5, 125
	li	s9, -1
	j	.LBB0_69
.LBB0_67:                               #   in Loop: Header=BB0_69 Depth=2
	slli	a5, t1, 18
	srli	a5, a5, 31
	add	t1, t1, s4
	add	a5, t1, a5
	srli	a5, a5, 13
	or	a3, a5, a3
.LBB0_68:                               # %join_stub142
                                        #   in Loop: Header=BB0_69 Depth=2
	vx_join	a4
	sh	a3, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a3, a2, s1
	seqz	a3, a3
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_76
.LBB0_69:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a3, 0(a1)
	slli	a4, a3, 1
	srli	a3, a3, 31
	srli	t1, a4, 1
	slli	a3, a3, 15
	add	a4, t1, t4
	srli	a4, a4, 24
	sltiu	a5, a4, 15
	vx_split	a4, a5
	bnez	a5, .LBB0_67
# %bb.70:                               #   in Loop: Header=BB0_69 Depth=2
	sltu	t0, t1, s0
	vx_split	a5, t0
	bnez	t0, .LBB0_75
# %bb.71:                               #   in Loop: Header=BB0_69 Depth=2
	srli	t2, t1, 23
	sltiu	t3, t2, 113
	vx_split_n	t0, t3
	beqz	t3, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_69 Depth=2
	sub	t3, t6, t2
	slli	t1, t1, 9
	sub	t2, s5, t2
	srli	t1, t1, 9
	sll	t2, s9, t2
	or	t1, t1, s3
	not	t2, t2
	add	t2, t1, t2
	srl	t1, t1, t3
	andi	t1, t1, 1
	add	t1, t2, t1
	srl	t1, t1, t3
	or	a3, t1, a3
	j	.LBB0_74
.LBB0_73:                               #   in Loop: Header=BB0_69 Depth=2
	lui	t2, 522240
	sltu	t2, t2, t1
	slli	t1, t1, 10
	srli	t1, t1, 23
	lw	t3, 212(sp)                     # 4-byte Folded Reload
	or	t1, t1, t3
	czero.eqz	t1, t1, t2
	lw	t3, 208(sp)                     # 4-byte Folded Reload
	czero.nez	t2, t3, t2
	or	a3, t2, a3
	or	a3, t1, a3
.LBB0_74:                               # %join_stub139
                                        #   in Loop: Header=BB0_69 Depth=2
	vx_join	t0
.LBB0_75:                               # %join_stub140
                                        #   in Loop: Header=BB0_69 Depth=2
	vx_join	a5
	j	.LBB0_68
.LBB0_76:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	lw	t0, 228(sp)                     # 4-byte Folded Reload
	add	a1, t0, a1
	lw	a4, 220(sp)                     # 4-byte Folded Reload
	slli	a2, a4, 1
	lw	a5, 216(sp)                     # 4-byte Folded Reload
	or	a3, a5, a4
	add	a4, a5, a4
	slli	a5, a5, 1
	slli	t0, t0, 9
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	sub	a0, t5, a0
	lw	t1, 160(sp)                     # 4-byte Folded Reload
	add	a2, t1, a2
	slli	a3, a3, 1
	slli	a4, a4, 1
	slli	a1, a1, 2
	lw	t2, 224(sp)                     # 4-byte Folded Reload
	or	t0, t0, t2
	add	a2, a2, a5
	add	a3, t1, a3
	add	a4, a4, t1
	lw	a5, 152(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	add	t0, a1, t0
	li	t1, -8
	lui	t2, 256
.LBB0_77:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	ft1, 0(a5)
	flw	ft0, -1024(t0)
	flw	ft2, -1016(t0)
	flw	ft3, -1008(t0)
	flw	ft5, -1000(t0)
	flw	ft7, 0(t0)
	flw	fa6, 8(t0)
	flw	fa7, 16(t0)
	flw	ft8, 24(t0)
	flw	ft9, 8(a5)
	flw	fs9, 8(a3)
	fmul.s	ft0, ft0, ft1
	fmul.s	ft2, ft1, ft2
	fmul.s	ft4, ft1, ft3
	fmul.s	ft6, ft1, ft5
	flw	fs10, 32(a4)
	flw	fs11, 40(a4)
	fmul.s	ft1, ft7, ft9
	fmul.s	ft3, ft9, fa6
	fmul.s	ft5, ft9, fa7
	fmul.s	ft7, ft9, ft8
	or	a1, a0, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	fsw	ft0, -1024(t0)
	fsw	ft2, -1016(t0)
	fsw	ft4, -1008(t0)
	fsw	ft6, -1000(t0)
	fsw	ft1, 0(t0)
	fsw	ft3, 8(t0)
	fsw	ft5, 16(t0)
	fsw	ft7, 24(t0)
	addi	t1, t1, 8
	addi	a0, a0, 128
	addi	t0, t0, 32
	bltu	t1, s6, .LBB0_77
# %bb.78:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	flw	ft0, 0(a1)
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	flw	ft1, 0(a0)
	flw	ft2, 0(s2)
	fmadd.s	ft0, ft1, ft0, ft2
	lw	a2, 132(sp)                     # 4-byte Folded Reload
	fsw	ft0, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 244(sp)                     # 4-byte Folded Reload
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
	lw	s3, 256(sp)                     # 4-byte Folded Reload
	addi	s3, s3, 8
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	slt	a0, s3, a0
	xori	a0, a0, 1
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	vx_pred_n	a0, a1
	lw	a5, 108(sp)                     # 4-byte Folded Reload
	lui	t0, 4096
	beqz	a0, .LBB0_6
# %bb.79:                               # %.loopexit.loopexit
	lw	s1, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 32(sp)                      # 4-byte Folded Reload
	lw	t4, 24(sp)                      # 4-byte Folded Reload
	lw	t5, 20(sp)                      # 4-byte Folded Reload
	lw	t0, 16(sp)                      # 4-byte Folded Reload
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	lw	t1, 72(sp)                      # 4-byte Folded Reload
	j	.LBB0_81
.LBB0_80:
	slli	t1, a0, 7
.LBB0_81:                               # %.loopexit
	slli	a0, t5, 16
	add	a0, t4, a0
	lui	a1, 1
	add	a1, a3, a1
	csrr	a2, tmask
	j	.LBB0_83
.LBB0_82:                               # %join_stub141
                                        #   in Loop: Header=BB0_83 Depth=1
	vx_join	a3
	sltiu	a3, s1, 2032
	addi	s1, s1, 16
	addi	a1, a1, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_85
.LBB0_83:                               # =>This Inner Loop Header: Depth=1
	srli	a5, s1, 7
	andi	a3, s1, 127
	or	a6, a5, s4
	or	a4, a3, t1
	slti	a3, a6, 128
	slti	a7, a4, 128
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_82
# %bb.84:                               #   in Loop: Header=BB0_83 Depth=1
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
	j	.LBB0_82
.LBB0_85:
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
