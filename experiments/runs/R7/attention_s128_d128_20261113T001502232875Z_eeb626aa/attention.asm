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
	lw	t2, 24(a0)
	sw	a1, 292(sp)
	sw	a2, 288(sp)
	sw	a3, 284(sp)
	sw	t2, 280(sp)
	#APP
	csrr	a2, 3286
	#NO_APP
	sw	a2, 276(sp)
	#APP
	csrr	t3, 3287
	#NO_APP
	sw	t3, 272(sp)
	#APP
	csrr	t4, 3288
	#NO_APP
	sw	t4, 268(sp)
	#APP
	csrr	s0, 3283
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
	sw	a4, 84(sp)                      # 4-byte Folded Spill
	addi	s4, s6, 256
	slli	s2, a2, 4
	slli	t5, s4, 4
	sw	a3, 240(sp)                     # 4-byte Folded Spill
	bnez	a3, .LBB0_2
# %bb.1:
	lw	a4, 84(sp)                      # 4-byte Folded Reload
	add	a4, a4, s2
	lui	a5, 524288
	addi	a5, a5, 1
	#APP
	.insn r 11, 6, 0, a5, s4, a5
	#NO_APP
	mv	t6, a0
	#APP
	.insn r4 43, 0, 0, t6, t5, a3, a4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	lui	a4, 1
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	slli	s10, s0, 2
	li	a6, 2047
	addi	a5, a4, 64
	add	a2, s10, a0
	sub	a6, a6, s0
	add	a4, a2, a4
	srli	a6, a6, 4
	add	a7, a2, a5
	slli	a6, a6, 6
	add	a6, a7, a6
	csrr	a7, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	addi	a4, a4, 64
	xor	t0, a4, a6
	seqz	t0, t0
	vx_pred_n	t0, a7
	beqz	t0, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lui	a3, 3
	lui	a7, 1046528
	add	a1, a2, a3
	addi	a6, a3, 64
	sw	a1, 236(sp)                     # 4-byte Folded Spill
	sw	a7, 0(a1)
	add	t0, a0, a6
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	add	a1, t0, s10
	sw	a1, 200(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	t1, s2, 16
	blez	t1, .LBB0_66
# %bb.5:
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	sw	t2, 20(sp)                      # 4-byte Folded Spill
	sw	zero, 72(sp)                    # 4-byte Folded Spill
	slti	t2, t1, 128
	li	t3, 128
	lui	a6, 4
	sw	t4, 264(sp)                     # 4-byte Folded Spill
	slli	t4, s0, 3
	slli	t0, s0, 5
	fmv.w.x	fs2, a7
	czero.nez	t3, t3, t2
	czero.eqz	t1, t1, t2
	addi	a7, a6, -1920
	andi	t2, t4, 96
	add	t4, a0, t0
	mv	a3, t5
	addi	t5, a6, -1916
	addi	t6, a6, -1912
	addi	a1, a6, -1908
	addi	s1, a6, -1904
	sw	s2, 28(sp)                      # 4-byte Folded Spill
	addi	s2, a6, -1900
	addi	s3, a6, -1896
	sw	s4, 208(sp)                     # 4-byte Folded Spill
	addi	s4, a6, -1892
	addi	s7, a6, -1280
	addi	s8, a6, -1276
	addi	s9, a6, -1272
	sw	s10, 260(sp)                    # 4-byte Folded Spill
	addi	s10, a6, -1268
	addi	s11, a6, -1264
	addi	ra, a6, -1260
	addi	a4, a6, -1256
	or	t1, t1, t3
	sw	t1, 196(sp)                     # 4-byte Folded Spill
	addi	t1, a6, -1252
	add	t5, t4, t5
	sw	t5, 76(sp)                      # 4-byte Folded Spill
	add	t6, t4, t6
	sw	t6, 64(sp)                      # 4-byte Folded Spill
	add	a1, t4, a1
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	add	s1, t4, s1
	sw	s1, 56(sp)                      # 4-byte Folded Spill
	add	s2, t4, s2
	sw	s2, 52(sp)                      # 4-byte Folded Spill
	add	s3, t4, s3
	sw	s3, 48(sp)                      # 4-byte Folded Spill
	add	s4, t4, s4
	sw	s4, 44(sp)                      # 4-byte Folded Spill
	lw	s4, 208(sp)                     # 4-byte Folded Reload
	add	s7, t4, s7
	sw	s7, 192(sp)                     # 4-byte Folded Spill
	add	s8, t4, s8
	sw	s8, 188(sp)                     # 4-byte Folded Spill
	add	s9, t4, s9
	sw	s9, 184(sp)                     # 4-byte Folded Spill
	add	s10, t4, s10
	sw	s10, 180(sp)                    # 4-byte Folded Spill
	add	s11, t4, s11
	sw	s11, 176(sp)                    # 4-byte Folded Spill
	add	ra, t4, ra
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	add	a4, t4, a4
	sw	a4, 168(sp)                     # 4-byte Folded Spill
	add	t1, t4, t1
	sw	t1, 164(sp)                     # 4-byte Folded Spill
	add	a4, a0, a7
	slli	t1, t2, 2
	add	t1, a4, t1
	sw	t1, 160(sp)                     # 4-byte Folded Spill
	add	a4, a4, t0
	sw	a4, 40(sp)                      # 4-byte Folded Spill
	slli	a4, s0, 28
	srli	a4, a4, 30
	slli	t0, a4, 11
	add	a5, a5, t0
	slli	t2, t2, 1
	add	t2, a0, t2
	addi	t0, a6, -704
	add	t0, t2, t0
	sw	t0, 156(sp)                     # 4-byte Folded Spill
	lui	s2, 3
	addi	t0, s2, 128
	add	t5, a0, t0
	slli	t0, s0, 1
	add	t0, t0, a0
	addi	t1, a6, -1344
	add	t6, a0, t1
	slli	a4, a4, 10
	srli	t1, s0, 3
	slli	t2, t1, 2
	add	t2, t2, a0
	add	a4, a4, a0
	add	a0, a5, a0
	addi	a1, a3, 1
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	addi	a1, a3, 2
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	lw	a1, 264(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 7
	sw	a1, 68(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs3, zero
	addi	a1, a6, -1408
	addi	t4, a6, -768
	addi	a5, a6, -448
	addi	a6, a6, -384
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	add	s1, t1, a3
	li	t1, 127
	sub	t1, t1, s0
	lui	t3, 524288
	addi	t3, t3, 1
	sw	t3, 80(sp)                      # 4-byte Folded Spill
	lui	t3, 522240
	fmv.w.x	fs4, t3
	lui	t3, 782336
	fmv.w.x	fs5, t3
	add	t3, a2, a1
	add	t4, a2, t4
	sw	t4, 232(sp)                     # 4-byte Folded Spill
	add	a5, a2, a5
	sw	a5, 140(sp)                     # 4-byte Folded Spill
	add	a6, a2, a6
	sw	a6, 136(sp)                     # 4-byte Folded Spill
	add	t0, t0, a7
	add	a1, t2, s2
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	add	t2, t2, a7
	sw	a2, 8(sp)                       # 4-byte Folded Spill
	add	a7, a2, a7
	srli	a1, t1, 4
	sw	t6, 152(sp)                     # 4-byte Folded Spill
	lw	s10, 260(sp)                    # 4-byte Folded Reload
	add	s10, t6, s10
	slli	a2, a1, 5
	add	a2, t0, a2
	addi	a5, t0, 1216
	sw	a5, 120(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 1
	addi	a4, a4, 512
	sw	a4, 116(sp)                     # 4-byte Folded Spill
	addi	a4, t2, 512
	sw	a4, 112(sp)                     # 4-byte Folded Spill
	sw	s1, 148(sp)                     # 4-byte Folded Spill
	add	a1, s1, a1
	addi	a0, a0, 960
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	addi	s2, a1, 2
	addi	s7, a2, 1248
	andi	a0, s0, 12
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	andi	a0, s0, 7
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	or	a5, s0, a3
	csrr	a0, tmask
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	lui	s3, 4096
	li	s9, 120
	lui	s11, 256
	li	s0, 112
	sw	a7, 128(sp)                     # 4-byte Folded Spill
	addi	a0, a7, 640
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	lw	s8, 72(sp)                      # 4-byte Folded Reload
	sw	t5, 204(sp)                     # 4-byte Folded Spill
	sw	t3, 144(sp)                     # 4-byte Folded Spill
	sw	s10, 124(sp)                    # 4-byte Folded Spill
	sw	a5, 96(sp)                      # 4-byte Folded Spill
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_47 Depth 2
                                        #     Child Loop BB0_61 Depth 2
                                        #     Child Loop BB0_63 Depth 2
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	add	a0, s8, a0
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, s4, a1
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
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a2, ng
	#NO_APP
	srli	a6, a0, 1
	slli	a1, a0, 1
	sw	a2, 228(sp)                     # 4-byte Folded Spill
	sub	a2, t5, a2
	slli	a3, a0, 2
	andi	a1, a1, 2
	sw	a1, 216(sp)                     # 4-byte Folded Spill
	slli	a1, a6, 8
	andi	a3, a3, 4
	sw	a3, 220(sp)                     # 4-byte Folded Spill
	or	a3, a1, a3
	lw	a1, 116(sp)                     # 4-byte Folded Reload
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
	or	a1, a2, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a4, s9, .LBB0_9
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	andi	a0, a0, 1
	slli	a1, a6, 5
	lw	a2, 160(sp)                     # 4-byte Folded Reload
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
	slt	a2, a5, s8
	vx_split	a1, a2
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(.LCPI0_0)
	fmv.s	fa5, fs2
	bnez	a2, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa5, fa5, fa4
.LBB0_12:                               # %join_stub165
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a2, a6, 3
	sw	a2, 212(sp)                     # 4-byte Folded Spill
	vx_join	a1
	slt	a2, s8, a5
	vx_split_n	a1, a2
	fmv.s	fa3, fs2
	beqz	a2, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa4, fa3
.LBB0_14:                               # %join_stub164
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	addi	a1, s8, 2
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa4, fs2
	bnez	a2, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_16:                               # %join_stub163
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a1
	addi	a1, s8, 3
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa5, fs2
	bnez	a2, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa5, fa5, fa2
.LBB0_18:                               # %join_stub162
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, s8, 4
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa4, fs2
	bnez	a2, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_20:                               # %join_stub161
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a1
	addi	a1, s8, 5
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa5, fs2
	bnez	a2, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa5, fa5, fa2
.LBB0_22:                               # %join_stub160
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, s8, 6
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa4, fs2
	bnez	a2, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_24:                               # %join_stub159
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a1
	addi	a1, s8, 7
	slt	a2, a5, a1
	vx_split	a1, a2
	fmv.s	fa3, fs2
	bnez	a2, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa3, fa2
.LBB0_26:                               # %join_stub158
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	a6, 224(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	vx_join	a1
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi2:
	auipc	a2, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi3:
	auipc	a3, %pcrel_hi(.LCPI0_3)
	sw	a3, 264(sp)                     # 4-byte Folded Spill
.Lpcrel_hi4:
	auipc	a3, %pcrel_hi(.LCPI0_4)
	sw	a3, 260(sp)                     # 4-byte Folded Spill
.Lpcrel_hi5:
	auipc	a3, %pcrel_hi(.LCPI0_5)
	sw	a3, 256(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a3, %pcrel_hi(.LCPI0_6)
	sw	a3, 252(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	a3, %pcrel_hi(.LCPI0_7)
	sw	a3, 248(sp)                     # 4-byte Folded Spill
.Lpcrel_hi8:
	auipc	a3, %pcrel_hi(.LCPI0_8)
	sw	a3, 244(sp)                     # 4-byte Folded Spill
.Lpcrel_hi9:
	auipc	t1, %pcrel_hi(.LCPI0_9)
	fsw	fa5, 0(t3)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a3, 236(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a3)
	flw	fa3, 0(t3)
.Lpcrel_hi10:
	auipc	t2, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	t3, %pcrel_hi(.LCPI0_11)
	lui	a3, 260096
	fmv.w.x	fa5, a3
	fmax.s	fa3, fa4, fa3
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
	lw	a6, 264(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a6)
	lui	a6, 258048
	fmv.w.x	fa2, a6
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	a6, fa0, fa1
	xor	a6, a6, zero
	snez	a7, a6
	vx_split	a6, a7
	fmv.s	fa0, fa2
	bnez	a7, .LBB0_31
# %bb.30:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a7, 782336
	fmv.w.x	fa0, a7
.LBB0_31:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	fa1, fa1, fa0
	lw	a7, 260(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(a7)
	lw	a7, 256(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(a7)
	lw	a7, 252(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(a7)
	lw	a7, 248(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(a7)
	fcvt.w.s	a7, fa1, rtz
	fcvt.s.w	fa1, a7
	fmadd.s	fa3, fa1, fa0, fa3
	lw	t0, 244(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(t0)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t2)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	vx_join	a6
	slti	a6, a7, 128
	xori	t0, a6, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	a6, t0
	beqz	t0, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_6 Depth=1
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
	j	.LBB0_37
.LBB0_33:                               #   in Loop: Header=BB0_6 Depth=1
	slti	t4, a7, -126
	slli	t0, a7, 23
	vx_split_n	a7, t4
	beqz	t4, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_6 Depth=1
	lui	t4, 309248
	add	t0, t0, t4
	fmv.w.x	fa2, t0
	fmul.s	fa3, fa3, fa2
	lui	t0, 210944
	fmv.w.x	fa2, t0
	fmul.s	fa2, fa3, fa2
	j	.LBB0_36
.LBB0_35:                               #   in Loop: Header=BB0_6 Depth=1
	lui	t4, 260096
	add	t0, t0, t4
	fmv.w.x	fa2, t0
	fmul.s	fa2, fa3, fa2
.LBB0_36:                               # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a7
.LBB0_37:                               # %join_stub147
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
.LBB0_38:                               # %join_stub148
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_39:                               # %join_stub149
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	fmv.s	fa3, fa2
.LBB0_40:                               # %join_stub157
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a3
	fsw	fa3, 0(s10)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a3, 100(sp)                     # 4-byte Folded Reload
	or	t4, s8, a3
	csrr	t5, tmask
	lw	t6, 132(sp)                     # 4-byte Folded Reload
	lw	ra, 112(sp)                     # 4-byte Folded Reload
	lw	a3, 128(sp)                     # 4-byte Folded Reload
	lw	a4, 148(sp)                     # 4-byte Folded Reload
	j	.LBB0_47
.LBB0_41:                               #   in Loop: Header=BB0_47 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	t0, 260(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi4)(t0)
	lw	t0, 256(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi5)(t0)
	lw	t0, 252(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi6)(t0)
	lw	t0, 248(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi7)(t0)
	fcvt.w.s	t0, fa1, rtz
	fcvt.s.w	fa1, t0
	fmadd.s	fa3, fa1, fa0, fa3
	lw	s1, 244(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi8)(s1)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(t1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi10)(t2)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(t3)
	vx_join	a7
	slti	a7, t0, 128
	xori	s1, a7, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	a7, s1
	beqz	s1, .LBB0_54
# %bb.42:                               #   in Loop: Header=BB0_47 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_43:                               # %join_stub151
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	a7
.LBB0_44:                               # %join_stub152
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	s10
.LBB0_45:                               # %join_stub153
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	a6
	fmv.s	fa3, fa2
.LBB0_46:                               # %join_stub155
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	a5
	fsw	fa3, 640(a3)
	addi	a4, a4, 2
	addi	a3, a3, 64
	addi	ra, ra, 8
	addi	t6, t6, 8
	xor	a5, a4, s2
	seqz	a5, a5
	vx_pred_n	a5, t5
	bnez	a5, .LBB0_58
.LBB0_47:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a6, a4, t4
	vx_split	a5, a6
	fmv.s	fa3, fs2
	bnez	a6, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa3, 0(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a0)
	fmul.s	fa3, fa3, fa2
.LBB0_49:                               # %join_stub156
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	a5
	flw	fa2, 0(t6)
	flw	fa1, 0(ra)
	fmax.s	fa2, fa2, fa1
	fsub.s	fa3, fa3, fa2
	feq.s	a5, fa3, fa3
	xori	a6, a5, 1
	vx_split	a5, a6
	bnez	a6, .LBB0_46
# %bb.50:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a1)
	flt.s	a7, fa2, fa3
	vx_split	a6, a7
	fmv.s	fa2, fs4
	bnez	a7, .LBB0_45
# %bb.51:                               #   in Loop: Header=BB0_47 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a2)
	flt.s	a7, fa3, fa2
	vx_split	s10, a7
	fmv.s	fa2, fs3
	bnez	a7, .LBB0_44
# %bb.52:                               #   in Loop: Header=BB0_47 Depth=2
	lw	a7, 264(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a7)
	fmul.s	fa1, fa3, fa2
	fle.s	a7, fs3, fa1
	lui	t0, 258048
	fmv.w.x	fa2, t0
	xor	a7, a7, zero
	snez	t0, a7
	vx_split	a7, t0
	fmv.s	fa0, fa2
	bnez	t0, .LBB0_41
# %bb.53:                               #   in Loop: Header=BB0_47 Depth=2
	fmv.s	fa0, fs5
	j	.LBB0_41
.LBB0_54:                               #   in Loop: Header=BB0_47 Depth=2
	slti	s4, t0, -126
	slli	s1, t0, 23
	vx_split_n	t0, s4
	beqz	s4, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_47 Depth=2
	lui	s4, 309248
	add	s1, s1, s4
	fmv.w.x	fa2, s1
	fmul.s	fa3, fa3, fa2
	lui	s1, 210944
	fmv.w.x	fa2, s1
	fmul.s	fa2, fa3, fa2
	lw	s4, 208(sp)                     # 4-byte Folded Reload
	j	.LBB0_57
.LBB0_56:                               #   in Loop: Header=BB0_47 Depth=2
	lui	s4, 260096
	add	s1, s1, s4
	fmv.w.x	fa2, s1
	fmul.s	fa2, fa3, fa2
	lw	s4, 208(sp)                     # 4-byte Folded Reload
.LBB0_57:                               # %join_stub150
                                        #   in Loop: Header=BB0_47 Depth=2
	vx_join	t0
	j	.LBB0_43
.LBB0_58:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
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
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	add	a0, s8, a0
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, s4, a1
	#NO_APP
	lw	t6, 204(sp)                     # 4-byte Folded Reload
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_60:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	csrr	s10, tmask
	lw	s4, 88(sp)                      # 4-byte Folded Reload
	lw	s1, 120(sp)                     # 4-byte Folded Reload
.LBB0_61:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s4)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	sh	a0, 0(s1)
	addi	s1, s1, 32
	addi	s4, s4, 64
	xor	a0, s1, s7
	seqz	a0, a0
	vx_pred_n	a0, s10
	beqz	a0, .LBB0_61
# %bb.62:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	lw	a6, 224(sp)                     # 4-byte Folded Reload
	add	a1, a6, a1
	lw	a4, 216(sp)                     # 4-byte Folded Reload
	slli	a2, a4, 1
	lw	a5, 212(sp)                     # 4-byte Folded Reload
	or	a3, a5, a4
	add	a4, a5, a4
	slli	a5, a5, 1
	slli	a6, a6, 9
	lw	t5, 204(sp)                     # 4-byte Folded Reload
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	sub	a0, t5, a0
	lw	a7, 156(sp)                     # 4-byte Folded Reload
	add	a2, a7, a2
	slli	a3, a3, 1
	slli	a4, a4, 1
	slli	a1, a1, 2
	lw	t0, 220(sp)                     # 4-byte Folded Reload
	or	a6, a6, t0
	add	a2, a2, a5
	add	a3, a7, a3
	add	a4, a4, a7
	lw	a5, 152(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	add	a6, a1, a6
	li	a7, -16
.LBB0_63:                               #   Parent Loop BB0_6 Depth=1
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
	or	a1, a0, s11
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
	bltu	a7, s0, .LBB0_63
# %bb.64:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	t3, 144(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(t3)
	fmax.s	fa5, fa5, fa4
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a1, 200(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	s10, 124(sp)                    # 4-byte Folded Reload
	flw	fa4, 0(s10)
	lw	a2, 232(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a2)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 136(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	flw	fa5, 0(a3)
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	s8, s8, 8
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	slt	a0, s8, a0
	xori	a0, a0, 1
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	vx_pred_n	a0, a1
	lw	s4, 208(sp)                     # 4-byte Folded Reload
	lw	a5, 96(sp)                      # 4-byte Folded Reload
	beqz	a0, .LBB0_6
# %bb.65:                               # %.loopexit.loopexit
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s2, 28(sp)                      # 4-byte Folded Reload
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	t0, 12(sp)                      # 4-byte Folded Reload
	lw	a2, 8(sp)                       # 4-byte Folded Reload
	lw	t1, 68(sp)                      # 4-byte Folded Reload
	j	.LBB0_67
.LBB0_66:
	slli	t1, t4, 7
.LBB0_67:                               # %.loopexit
	slli	a0, t3, 16
	add	a0, t2, a0
	lui	a1, 1
	add	a1, a2, a1
	csrr	a2, tmask
	j	.LBB0_69
.LBB0_68:                               # %join_stub154
                                        #   in Loop: Header=BB0_69 Depth=1
	vx_join	a3
	sltiu	a3, s0, 2032
	addi	s0, s0, 16
	addi	a1, a1, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_71
.LBB0_69:                               # =>This Inner Loop Header: Depth=1
	srli	a5, s0, 7
	andi	a3, s0, 127
	or	a6, a5, s2
	or	a4, a3, t1
	slti	a3, a6, 128
	slti	a7, a4, 128
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_68
# %bb.70:                               #   in Loop: Header=BB0_69 Depth=1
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
	j	.LBB0_68
.LBB0_71:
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
