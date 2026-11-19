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
	addi	sp, sp, -464
	sw	ra, 460(sp)                     # 4-byte Folded Spill
	sw	a0, 280(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t2, 24(a0)
	sw	a1, 276(sp)
	sw	a2, 272(sp)
	sw	a3, 268(sp)
	sw	t2, 264(sp)
	#APP
	csrr	a2, 3286
	#NO_APP
	sw	a2, 260(sp)
	#APP
	csrr	t3, 3287
	#NO_APP
	sw	t3, 256(sp)
	#APP
	csrr	t4, 3288
	#NO_APP
	sw	t4, 252(sp)
	#APP
	csrr	s1, 3283
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	#APP
	csrr	s5, 3282
	#NO_APP
	#APP
	csrr	s6, 3280
	#NO_APP
	#APP
	csrr	a3, 3281
	#NO_APP
	slli	a4, t3, 7
	sw	a4, 88(sp)                      # 4-byte Folded Spill
	addi	s11, s6, 256
	slli	s3, a2, 4
	slli	t5, s11, 4
	sw	a3, 224(sp)                     # 4-byte Folded Spill
	bnez	a3, .LBB0_2
# %bb.1:
	lw	a4, 88(sp)                      # 4-byte Folded Reload
	add	a4, a4, s3
	lui	a5, 524288
	addi	a5, a5, 1
	#APP
	.insn r 11, 6, 0, a5, s11, a5
	#NO_APP
	mv	t6, a0
	#APP
	.insn r4 43, 0, 0, t6, t5, a3, a4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	lui	a5, 1
	#APP
	.insn r 11, 4, 0, zero, s11, s5
	#NO_APP
	slli	a3, s1, 2
	li	a6, 2047
	addi	a4, a5, 64
	add	a2, a3, a0
	sub	a6, a6, s1
	add	a5, a2, a5
	srli	a6, a6, 4
	add	a7, a2, a4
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
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lui	a5, 3
	lui	a7, 1046528
	add	a1, a2, a5
	addi	a6, a5, 64
	sw	a1, 220(sp)                     # 4-byte Folded Spill
	sw	a7, 0(a1)
	add	t0, a0, a6
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	add	a1, t0, a3
	sw	a1, 180(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	t1, s3, 16
	blez	t1, .LBB0_71
# %bb.5:
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	sw	t3, 20(sp)                      # 4-byte Folded Spill
	sw	t2, 24(sp)                      # 4-byte Folded Spill
	sw	zero, 76(sp)                    # 4-byte Folded Spill
	slti	t2, t1, 128
	li	t3, 128
	lui	a6, 4
	sw	t4, 248(sp)                     # 4-byte Folded Spill
	slli	t4, s1, 3
	slli	t0, s1, 5
	fmv.w.x	fs2, a7
	czero.nez	a7, t3, t2
	czero.eqz	t1, t1, t2
	addi	t2, a6, -1920
	andi	t3, t4, 96
	add	t4, a0, t0
	sw	a3, 240(sp)                     # 4-byte Folded Spill
	mv	a3, t5
	addi	t5, a6, -1916
	addi	t6, a6, -1912
	addi	s0, a6, -1908
	addi	a1, a6, -1904
	addi	s2, a6, -1900
	sw	s3, 32(sp)                      # 4-byte Folded Spill
	addi	s3, a6, -1896
	addi	s4, a6, -1892
	addi	s7, a6, -1280
	addi	s8, a6, -1276
	addi	s9, a6, -1272
	addi	s10, a6, -1268
	sw	s11, 184(sp)                    # 4-byte Folded Spill
	addi	s11, a6, -1264
	addi	ra, a6, -1260
	addi	a5, a6, -1256
	or	a7, t1, a7
	sw	a7, 176(sp)                     # 4-byte Folded Spill
	addi	a7, a6, -1252
	add	t2, a0, t2
	add	t5, t4, t5
	sw	t5, 80(sp)                      # 4-byte Folded Spill
	add	t6, t4, t6
	sw	t6, 68(sp)                      # 4-byte Folded Spill
	add	s0, t4, s0
	sw	s0, 64(sp)                      # 4-byte Folded Spill
	add	a1, t4, a1
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	add	s2, t4, s2
	sw	s2, 56(sp)                      # 4-byte Folded Spill
	add	s3, t4, s3
	sw	s3, 52(sp)                      # 4-byte Folded Spill
	add	s4, t4, s4
	sw	s4, 48(sp)                      # 4-byte Folded Spill
	add	s7, t4, s7
	sw	s7, 172(sp)                     # 4-byte Folded Spill
	add	s8, t4, s8
	sw	s8, 168(sp)                     # 4-byte Folded Spill
	add	s9, t4, s9
	sw	s9, 164(sp)                     # 4-byte Folded Spill
	add	s10, t4, s10
	sw	s10, 160(sp)                    # 4-byte Folded Spill
	add	s11, t4, s11
	sw	s11, 156(sp)                    # 4-byte Folded Spill
	lw	s11, 184(sp)                    # 4-byte Folded Reload
	add	ra, t4, ra
	sw	ra, 152(sp)                     # 4-byte Folded Spill
	add	a5, t4, a5
	sw	a5, 148(sp)                     # 4-byte Folded Spill
	add	a7, t4, a7
	sw	a7, 144(sp)                     # 4-byte Folded Spill
	slli	a5, t3, 2
	add	a5, t2, a5
	sw	a5, 140(sp)                     # 4-byte Folded Spill
	add	t0, t2, t0
	sw	t0, 44(sp)                      # 4-byte Folded Spill
	slli	a5, s1, 28
	srli	a5, a5, 30
	slli	a7, a5, 11
	add	a4, a4, a7
	slli	t3, t3, 1
	add	t3, a0, t3
	addi	a7, a6, -704
	add	a7, t3, a7
	sw	a7, 136(sp)                     # 4-byte Folded Spill
	lui	a1, 3
	addi	a7, a1, 128
	add	a7, a0, a7
	sw	a7, 244(sp)                     # 4-byte Folded Spill
	slli	a7, s1, 1
	add	a7, a7, a0
	addi	t0, a6, -1344
	add	t3, a0, t0
	slli	a5, a5, 10
	srli	t0, s1, 3
	slli	t1, t0, 2
	add	t1, t1, a0
	add	a5, a5, a0
	add	a0, a4, a0
	addi	a1, a3, 1
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	addi	a1, a3, 2
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	lw	a1, 248(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 7
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs3, zero
	addi	a1, a6, -1408
	addi	t2, a6, -768
	addi	a4, a6, -448
	lw	a3, 32(sp)                      # 4-byte Folded Reload
	add	t0, t0, a3
	sw	t0, 128(sp)                     # 4-byte Folded Spill
	li	a6, 127
	sub	a6, a6, s1
	lui	t0, 524288
	addi	t0, t0, 1
	sw	t0, 84(sp)                      # 4-byte Folded Spill
	lui	s4, 32769
	addi	s4, s4, -1
	lui	t0, 208896
	addi	t0, t0, 1
	lui	t4, 522240
	fmv.w.x	fs4, t4
	lui	t4, 782336
	fmv.w.x	fs5, t4
	add	a7, a7, a1
	add	t1, t1, a1
	sw	t1, 124(sp)                     # 4-byte Folded Spill
	add	t1, a2, a1
	add	t2, a2, t2
	sw	t2, 212(sp)                     # 4-byte Folded Spill
	sw	a2, 12(sp)                      # 4-byte Folded Spill
	add	a2, a2, a4
	sw	a2, 120(sp)                     # 4-byte Folded Spill
	srli	a1, a6, 4
	sw	t3, 132(sp)                     # 4-byte Folded Spill
	lw	a2, 240(sp)                     # 4-byte Folded Reload
	add	t3, t3, a2
	sw	t3, 208(sp)                     # 4-byte Folded Spill
	slli	a2, a1, 5
	add	a2, a7, a2
	addi	a4, a7, 704
	sw	a4, 116(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 6
	addi	a4, a5, 512
	sw	a4, 112(sp)                     # 4-byte Folded Spill
	add	a1, t1, a1
	addi	a0, a0, 960
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	addi	s3, a1, 192
	addi	s10, a2, 736
	andi	a0, s1, 12
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	andi	a0, s1, 7
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	sw	s1, 28(sp)                      # 4-byte Folded Spill
	or	a5, s1, a3
	csrr	a0, tmask
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	lui	a6, 4096
	li	a7, 120
	li	s9, 112
	sw	t1, 216(sp)                     # 4-byte Folded Spill
	addi	a0, t1, 128
	sw	a0, 204(sp)                     # 4-byte Folded Spill
	lw	s1, 76(sp)                      # 4-byte Folded Reload
	sw	t0, 248(sp)                     # 4-byte Folded Spill
	sw	a5, 96(sp)                      # 4-byte Folded Spill
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_47 Depth 2
                                        #     Child Loop BB0_63 Depth 2
                                        #     Child Loop BB0_68 Depth 2
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	add	a0, s1, a0
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, s11, a1
	#NO_APP
	lw	t6, 244(sp)                     # 4-byte Folded Reload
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
	.insn r 11, 4, 0, zero, s11, s5
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a3, ng
	#NO_APP
	srli	s8, a0, 1
	slli	a1, a0, 1
	lw	a2, 244(sp)                     # 4-byte Folded Reload
	sw	a3, 200(sp)                     # 4-byte Folded Spill
	sub	a2, a2, a3
	slli	a3, a0, 2
	andi	a1, a1, 2
	sw	a1, 192(sp)                     # 4-byte Folded Spill
	slli	a1, s8, 8
	andi	a3, a3, 4
	sw	a3, 196(sp)                     # 4-byte Folded Spill
	or	a3, a1, a3
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	add	a3, a1, a3
	li	a4, -8
	fmv.s	ft0, fs3
	fmv.s	ft1, fs3
	fmv.s	ft2, fs3
	fmv.s	ft3, fs3
	fmv.s	ft4, fs3
	fmv.s	ft5, fs3
	fmv.s	ft6, fs3
	fmv.s	ft7, fs3
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -512(a3)
	flw	fs9, -504(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a2, a6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a4, a7, .LBB0_9
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	andi	a0, a0, 1
	slli	a1, s8, 5
	lw	a2, 140(sp)                     # 4-byte Folded Reload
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
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	slt	a2, a5, s1
	vx_split	a1, a2
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_0)
	fmv.s	fa5, fs2
	bnez	a2, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa5, fa5, fa4
.LBB0_12:                               # %join_stub164
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a2, s8, 3
	sw	a2, 188(sp)                     # 4-byte Folded Spill
	vx_join	a1
	slt	a2, s1, a5
	vx_split_n	a1, a2
	fmv.s	fa3, fs2
	beqz	a2, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa4, fa3
.LBB0_14:                               # %join_stub163
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	addi	a1, s1, 2
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa4, fs2
	bnez	a2, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_16:                               # %join_stub162
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a1
	addi	a1, s1, 3
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa5, fs2
	bnez	a2, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa5, fa5, fa2
.LBB0_18:                               # %join_stub161
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, s1, 4
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa4, fs2
	bnez	a2, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_20:                               # %join_stub160
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a1
	addi	a1, s1, 5
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa5, fs2
	bnez	a2, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa5, fa5, fa2
.LBB0_22:                               # %join_stub159
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, s1, 6
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa4, fs2
	bnez	a2, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_24:                               # %join_stub158
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a1
	addi	a1, s1, 7
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa3, fs2
	bnez	a2, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa3, fa2
.LBB0_26:                               # %join_stub157
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa5, fa5, fa4
	vx_join	a1
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a2, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a7, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	t0, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	t1, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	t2, %pcrel_hi(.LCPI0_6)
	lw	a4, 216(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a3, 220(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a3)
	flw	fa4, 0(a4)
.Lpcrel_hi7:
	auipc	t3, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	a5, %pcrel_hi(.LCPI0_8)
	sw	a5, 240(sp)                     # 4-byte Folded Spill
.Lpcrel_hi9:
	auipc	a5, %pcrel_hi(.LCPI0_9)
	sw	a5, 236(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	flw	fa4, 0(a3)
	flw	fa3, 0(a4)
.Lpcrel_hi10:
	auipc	a3, %pcrel_hi(.LCPI0_10)
	sw	a3, 232(sp)                     # 4-byte Folded Spill
.Lpcrel_hi11:
	auipc	a3, %pcrel_hi(.LCPI0_11)
	sw	a3, 228(sp)                     # 4-byte Folded Spill
	lui	a3, 260096
	fmv.w.x	fa5, a3
	fsub.s	fa3, fa4, fa3
	feq.s	a3, fa3, fa3
	xori	a4, a3, 1
	vx_split	a3, a4
	lui	a5, 520192
	fmv.w.x	fa4, a5
	bnez	a4, .LBB0_40
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a5, fa2, fa3
	vx_split	a4, a5
	lui	a6, 522240
	fmv.w.x	fa2, a6
	bnez	a5, .LBB0_39
# %bb.28:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a2)
	flt.s	a6, fa3, fa2
	vx_split	a5, a6
	fmv.w.x	fa2, zero
	bnez	a6, .LBB0_38
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a7)
	lui	a6, 258048
	fmv.w.x	fa2, a6
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	a6, fa0, fa1
	xor	a6, a6, zero
	snez	t4, a6
	vx_split	a6, t4
	fmv.s	fa0, fa2
	bnez	t4, .LBB0_31
# %bb.30:                               #   in Loop: Header=BB0_6 Depth=1
	lui	t4, 782336
	fmv.w.x	fa0, t4
.LBB0_31:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(t1)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(t2)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t3)
	fcvt.w.s	t4, fa1, rtz
	fcvt.s.w	fa1, t4
	fmadd.s	fa3, fa1, fa0, fa3
	lw	t5, 240(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t5)
	fmadd.s	fa3, fa1, ft0, fa3
	lw	t5, 236(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t5)
	lw	t5, 232(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t5)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	lw	t5, 228(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t5)
	vx_join	a6
	slti	a6, t4, 128
	xori	t5, a6, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	a6, t5
	beqz	t5, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_6 Depth=1
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
	j	.LBB0_37
.LBB0_33:                               #   in Loop: Header=BB0_6 Depth=1
	slti	t6, t4, -126
	slli	t5, t4, 23
	vx_split_n	t4, t6
	beqz	t6, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_6 Depth=1
	lui	t6, 309248
	add	t5, t5, t6
	fmv.w.x	fa2, t5
	fmul.s	fa3, fa3, fa2
	lui	t5, 210944
	fmv.w.x	fa2, t5
	fmul.s	fa2, fa3, fa2
	j	.LBB0_36
.LBB0_35:                               #   in Loop: Header=BB0_6 Depth=1
	lui	t6, 260096
	add	t5, t5, t6
	fmv.w.x	fa2, t5
	fmul.s	fa2, fa3, fa2
.LBB0_36:                               # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t4
.LBB0_37:                               # %join_stub144
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
.LBB0_38:                               # %join_stub145
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_39:                               # %join_stub146
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	fmv.s	fa3, fa2
.LBB0_40:                               # %join_stub156
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a3
	lw	a3, 208(sp)                     # 4-byte Folded Reload
	fsw	fa3, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a3, 100(sp)                     # 4-byte Folded Reload
	or	t4, s1, a3
	csrr	t5, tmask
	lw	t6, 128(sp)                     # 4-byte Folded Reload
	lw	ra, 124(sp)                     # 4-byte Folded Reload
	lw	a3, 204(sp)                     # 4-byte Folded Reload
	j	.LBB0_47
.LBB0_41:                               #   in Loop: Header=BB0_47 Depth=2
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(t1)
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(t2)
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t3)
	fcvt.w.s	s2, fa1, rtz
	fcvt.s.w	fa1, s2
	fmadd.s	fa3, fa1, fa0, fa3
	lw	s7, 240(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s7)
	fmadd.s	fa3, fa1, ft0, fa3
	lw	s7, 236(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(s7)
	lw	s7, 232(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(s7)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	lw	s7, 228(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(s7)
	vx_join	s0
	slti	s0, s2, 128
	xori	s7, s0, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	s0, s7
	beqz	s7, .LBB0_54
# %bb.42:                               #   in Loop: Header=BB0_47 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_43:                               # %join_stub148
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s0
.LBB0_44:                               # %join_stub149
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	a6
.LBB0_45:                               # %join_stub150
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	a5
	fmv.s	fa3, fa2
.LBB0_46:                               # %join_stub154
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	a4
	fsw	fa3, 0(a3)
	addi	a3, a3, 64
	addi	ra, ra, 8
	addi	t6, t6, 2
	xor	a4, a3, s3
	seqz	a4, a4
	vx_pred_n	a4, t5
	bnez	a4, .LBB0_58
.LBB0_47:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a5, t6, t4
	vx_split	a4, a5
	fmv.s	fa3, fs2
	bnez	a5, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa3, -640(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa3, fa2
.LBB0_49:                               # %join_stub155
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	a4
	flw	fa2, 0(ra)
	fsub.s	fa3, fa3, fa2
	feq.s	a4, fa3, fa3
	xori	a5, a4, 1
	vx_split	a4, a5
	bnez	a5, .LBB0_46
# %bb.50:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a6, fa2, fa3
	vx_split	a5, a6
	fmv.s	fa2, fs4
	bnez	a6, .LBB0_45
# %bb.51:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a2)
	flt.s	s0, fa3, fa2
	vx_split	a6, s0
	fmv.s	fa2, fs3
	bnez	s0, .LBB0_44
# %bb.52:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a7)
	fmul.s	fa1, fa3, fa2
	fle.s	s0, fs3, fa1
	lui	s2, 258048
	fmv.w.x	fa2, s2
	xor	s0, s0, zero
	snez	s2, s0
	vx_split	s0, s2
	fmv.s	fa0, fa2
	bnez	s2, .LBB0_41
# %bb.53:                               #   in Loop: Header=BB0_47 Depth=2
	fmv.s	fa0, fs5
	j	.LBB0_41
.LBB0_54:                               #   in Loop: Header=BB0_47 Depth=2
	mv	s9, t3
	mv	t3, t2
	mv	t2, t1
	mv	t1, t0
	mv	t0, a7
	mv	a7, s11
	mv	s11, s8
	slti	s8, s2, -126
	slli	s7, s2, 23
	vx_split_n	s2, s8
	beqz	s8, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_47 Depth=2
	lui	s8, 309248
	add	s7, s7, s8
	fmv.w.x	fa2, s7
	fmul.s	fa3, fa3, fa2
	lui	s7, 210944
	fmv.w.x	fa2, s7
	fmul.s	fa2, fa3, fa2
	j	.LBB0_57
.LBB0_56:                               #   in Loop: Header=BB0_47 Depth=2
	lui	s8, 260096
	add	s7, s7, s8
	fmv.w.x	fa2, s7
	fmul.s	fa2, fa3, fa2
.LBB0_57:                               # %join_stub147
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s2
	mv	s8, s11
	mv	s11, a7
	mv	a7, t0
	mv	t0, t1
	mv	t1, t2
	mv	t2, t3
	mv	t3, s9
	li	s9, 112
	j	.LBB0_43
.LBB0_58:                               #   in Loop: Header=BB0_6 Depth=1
	sw	s8, 240(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 144(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	add	a0, s1, a0
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, s11, a1
	#NO_APP
	lw	t6, 244(sp)                     # 4-byte Folded Reload
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_60:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s11, s5
	#NO_APP
	csrr	s2, tmask
	lw	s11, 204(sp)                    # 4-byte Folded Reload
	lw	s0, 116(sp)                     # 4-byte Folded Reload
	lw	t0, 248(sp)                     # 4-byte Folded Reload
	lui	a3, 817152
	j	.LBB0_63
.LBB0_61:                               #   in Loop: Header=BB0_63 Depth=2
	slli	a2, a1, 18
	srli	a2, a2, 31
	add	a1, a1, s4
	add	a1, a1, a2
	srli	a1, a1, 13
	or	a0, a1, a0
.LBB0_62:                               # %join_stub153
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	s8
	sh	a0, 0(s0)
	addi	s0, s0, 32
	addi	s11, s11, 64
	xor	a0, s0, s10
	seqz	a0, a0
	vx_pred_n	a0, s2
	bnez	a0, .LBB0_67
.LBB0_63:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s11)
	fmv.x.w	a0, fa0
	slli	a1, a0, 1
	srli	a0, a0, 31
	srli	a1, a1, 1
	slli	a0, a0, 15
	add	a2, a1, a3
	srli	a2, a2, 24
	sltiu	a2, a2, 15
	vx_split	s8, a2
	bnez	a2, .LBB0_61
# %bb.64:                               #   in Loop: Header=BB0_63 Depth=2
	sltu	a1, a1, t0
	vx_split	s7, a1
	bnez	a1, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_63 Depth=2
	call	__truncsfhf2
	lui	a3, 817152
	lw	t0, 248(sp)                     # 4-byte Folded Reload
	fmv.x.w	a0, fa0
.LBB0_66:                               # %join_stub151
                                        #   in Loop: Header=BB0_63 Depth=2
	vx_join	s7
	j	.LBB0_62
.LBB0_67:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	lw	a6, 240(sp)                     # 4-byte Folded Reload
	add	a1, a6, a1
	lw	a4, 192(sp)                     # 4-byte Folded Reload
	slli	a2, a4, 1
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	or	a3, a5, a4
	add	a4, a5, a4
	slli	a5, a5, 1
	slli	a6, a6, 9
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	lw	a7, 200(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a7
	lw	a7, 136(sp)                     # 4-byte Folded Reload
	add	a2, a7, a2
	slli	a3, a3, 1
	slli	a4, a4, 1
	slli	a1, a1, 2
	lw	t1, 196(sp)                     # 4-byte Folded Reload
	or	a6, a6, t1
	add	a2, a2, a5
	add	a3, a7, a3
	add	a4, a4, a7
	lw	a5, 132(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	add	a6, a1, a6
	li	a7, -16
	lui	t1, 256
.LBB0_68:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(a5)
	flw	fa4, -1024(a6)
	flw	fa3, -1016(a6)
	flw	fa2, -1008(a6)
	flw	fa1, -1000(a6)
	flw	ft1, 0(a6)
	flw	ft3, 8(a6)
	flw	ft5, 16(a6)
	flw	ft7, 24(a6)
	flw	fa0, -992(a6)
	flw	fa6, -984(a6)
	flw	fa7, -976(a6)
	flw	ft8, -968(a6)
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
	or	a1, a0, t1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	fsw	ft0, -1024(a6)
	fsw	ft2, -1016(a6)
	fsw	ft4, -1008(a6)
	fsw	ft6, -1000(a6)
	fsw	ft1, 0(a6)
	fsw	ft3, 8(a6)
	fsw	ft5, 16(a6)
	fsw	ft7, 24(a6)
	fsw	fs0, -992(a6)
	fsw	fa0, -984(a6)
	fsw	fa2, -976(a6)
	fsw	fa4, -968(a6)
	fsw	fs1, 32(a6)
	fsw	fa1, 40(a6)
	fsw	fa3, 48(a6)
	fsw	fa5, 56(a6)
	addi	a7, a7, 16
	addi	a0, a0, 256
	addi	a6, a6, 64
	bltu	a7, s9, .LBB0_68
# %bb.69:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a0, 208(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	s1, s1, 8
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	slt	a0, s1, a0
	xori	a0, a0, 1
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	vx_pred_n	a0, a1
	lw	s11, 184(sp)                    # 4-byte Folded Reload
	lw	a5, 96(sp)                      # 4-byte Folded Reload
	lui	a6, 4096
	li	a7, 120
	beqz	a0, .LBB0_6
# %bb.70:                               # %.loopexit.loopexit
	lw	s1, 28(sp)                      # 4-byte Folded Reload
	lw	s3, 32(sp)                      # 4-byte Folded Reload
	lw	t2, 24(sp)                      # 4-byte Folded Reload
	lw	t3, 20(sp)                      # 4-byte Folded Reload
	lw	t0, 16(sp)                      # 4-byte Folded Reload
	lw	a2, 12(sp)                      # 4-byte Folded Reload
	lw	t1, 72(sp)                      # 4-byte Folded Reload
	j	.LBB0_72
.LBB0_71:
	slli	t1, t4, 7
.LBB0_72:                               # %.loopexit
	slli	a0, t3, 16
	add	a0, t2, a0
	lui	a1, 1
	add	a1, a2, a1
	csrr	a2, tmask
	j	.LBB0_74
.LBB0_73:                               # %join_stub152
                                        #   in Loop: Header=BB0_74 Depth=1
	vx_join	a3
	sltiu	a3, s1, 2032
	addi	s1, s1, 16
	addi	a1, a1, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_76
.LBB0_74:                               # =>This Inner Loop Header: Depth=1
	srli	a5, s1, 7
	andi	a3, s1, 127
	or	a6, a5, s3
	or	a4, a3, t1
	slti	a3, a6, 128
	slti	a7, a4, 128
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_73
# %bb.75:                               #   in Loop: Header=BB0_74 Depth=1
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
	j	.LBB0_73
.LBB0_76:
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
