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
	csrr	s0, 3283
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
	slli	a3, t5, 10
	sw	a3, 100(sp)                     # 4-byte Folded Spill
	addi	s2, a7, 256
	slli	s1, a2, 4
	slli	s3, s2, 4
	bnez	s7, .LBB0_2
# %bb.1:
	li	a2, 0
	lw	a3, 100(sp)                     # 4-byte Folded Reload
	add	a3, a3, s1
	lui	a5, 524288
	addi	a5, a5, 1
	#APP
	.insn r 11, 6, 0, a5, s2, a5
	#NO_APP
	mv	t6, a1
	#APP
	.insn r4 43, 0, 0, t6, s3, a2, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	lui	a5, 1
	#APP
	.insn r 11, 4, 0, zero, s2, a6
	#NO_APP
	slli	t6, s0, 2
	li	t0, 2047
	addi	a2, a5, 64
	add	a3, t6, a1
	sub	t0, t0, s0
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
	sw	a4, 256(sp)                     # 4-byte Folded Spill
	sw	t1, 0(a4)
	add	t0, a1, t0
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	add	a4, t0, t6
	sw	a4, 216(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	addi	t3, s1, 16
	blez	t3, .LBB0_80
# %bb.5:
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	sw	t5, 20(sp)                      # 4-byte Folded Spill
	sw	t4, 24(sp)                      # 4-byte Folded Spill
	sw	zero, 76(sp)                    # 4-byte Folded Spill
	slti	t4, t3, 1024
	li	t5, 1024
	lui	t0, 4
	sw	t6, 264(sp)                     # 4-byte Folded Spill
	slli	t6, s0, 3
	slli	t2, s0, 5
	fmv.w.x	fa6, t1
	lui	t1, 797408
	czero.nez	t5, t5, t4
	czero.eqz	t3, t3, t4
	addi	t4, t0, -1920
	andi	t6, t6, 96
	mv	a4, a3
	mv	a3, s0
	add	s0, a1, t2
	sw	s1, 32(sp)                      # 4-byte Folded Spill
	addi	s1, t0, -1916
	sw	s2, 220(sp)                     # 4-byte Folded Spill
	addi	s2, t0, -1912
	sw	a0, 260(sp)                     # 4-byte Folded Spill
	mv	a0, s3
	addi	s3, t0, -1908
	addi	s4, t0, -1904
	addi	s5, t0, -1900
	addi	s6, t0, -1896
	sw	s7, 92(sp)                      # 4-byte Folded Spill
	addi	s7, t0, -1892
	addi	s8, t0, -1280
	addi	s9, t0, -1276
	addi	s10, t0, -1272
	addi	s11, t0, -1268
	addi	ra, t0, -1264
	addi	a5, t0, -1260
	fmv.w.x	fa7, t1
	addi	t1, t0, -1256
	or	t3, t3, t5
	sw	t3, 212(sp)                     # 4-byte Folded Spill
	addi	t3, t0, -1252
	add	t4, a1, t4
	add	s1, s0, s1
	sw	s1, 88(sp)                      # 4-byte Folded Spill
	add	s2, s0, s2
	sw	s2, 68(sp)                      # 4-byte Folded Spill
	lw	t5, 220(sp)                     # 4-byte Folded Reload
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
	lw	s7, 92(sp)                      # 4-byte Folded Reload
	add	s8, s0, s8
	sw	s8, 208(sp)                     # 4-byte Folded Spill
	add	s9, s0, s9
	sw	s9, 204(sp)                     # 4-byte Folded Spill
	add	s10, s0, s10
	sw	s10, 200(sp)                    # 4-byte Folded Spill
	add	s11, s0, s11
	sw	s11, 196(sp)                    # 4-byte Folded Spill
	add	ra, s0, ra
	sw	ra, 192(sp)                     # 4-byte Folded Spill
	add	a5, s0, a5
	sw	a5, 188(sp)                     # 4-byte Folded Spill
	add	t1, s0, t1
	sw	t1, 184(sp)                     # 4-byte Folded Spill
	add	t3, s0, t3
	sw	t3, 180(sp)                     # 4-byte Folded Spill
	slli	a5, t6, 2
	add	a5, t4, a5
	sw	a5, 176(sp)                     # 4-byte Folded Spill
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
	sw	t1, 172(sp)                     # 4-byte Folded Spill
	lui	t1, 3
	addi	t1, t1, 128
	add	s2, a1, t1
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
	fmv.w.x	ft8, zero
	addi	a0, t0, -1408
	addi	a2, t0, -768
	addi	t4, t0, -448
	lw	s0, 32(sp)                      # 4-byte Folded Reload
	add	t2, t2, s0
	sw	t2, 160(sp)                     # 4-byte Folded Spill
	li	t0, 127
	sub	t0, t0, a3
	lui	t2, 524288
	addi	t2, t2, 1
	sw	t2, 96(sp)                      # 4-byte Folded Spill
	lui	t2, 782336
	fmv.w.x	ft9, t2
	lui	t2, 258048
	fmv.w.x	ft10, t2
	lui	s6, 260096
	fmv.w.x	ft11, s6
	lui	s4, 32769
	addi	s4, s4, -1
	lui	t2, 208896
	addi	s3, t2, 1
	lui	t2, 8
	addi	t2, t2, -512
	sw	t2, 228(sp)                     # 4-byte Folded Spill
	li	t2, 31
	slli	t2, t2, 10
	sw	t2, 224(sp)                     # 4-byte Folded Spill
	add	t1, t1, a0
	add	t3, t3, a0
	sw	t3, 148(sp)                     # 4-byte Folded Spill
	add	s5, a4, a0
	add	s9, a4, a2
	sw	a4, 12(sp)                      # 4-byte Folded Spill
	add	a4, a4, t4
	sw	a4, 136(sp)                     # 4-byte Folded Spill
	srli	a0, t0, 4
	sw	t6, 164(sp)                     # 4-byte Folded Spill
	lw	t0, 264(sp)                     # 4-byte Folded Reload
	add	t0, t6, t0
	slli	a2, a0, 5
	add	a2, t1, a2
	addi	a4, t1, 704
	sw	a4, 128(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 6
	addi	a4, a5, 512
	sw	a4, 124(sp)                     # 4-byte Folded Spill
	add	a0, s5, a0
	addi	a1, a1, 960
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	addi	s8, a0, 192
	addi	s1, a2, 736
	andi	a0, a3, 12
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	andi	a0, a3, 7
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	sw	a3, 28(sp)                      # 4-byte Folded Spill
	or	t4, a3, s0
	csrr	a0, tmask
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	lui	s10, 4096
	addi	a0, s5, 128
	sw	a0, 252(sp)                     # 4-byte Folded Spill
	lw	s0, 76(sp)                      # 4-byte Folded Reload
	sw	s2, 168(sp)                     # 4-byte Folded Spill
	fsw	ft9, 156(sp)                    # 4-byte Folded Spill
	sw	s3, 152(sp)                     # 4-byte Folded Spill
	sw	s5, 144(sp)                     # 4-byte Folded Spill
	sw	s9, 140(sp)                     # 4-byte Folded Spill
	sw	t0, 132(sp)                     # 4-byte Folded Spill
	sw	t4, 108(sp)                     # 4-byte Folded Spill
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_46 Depth 2
                                        #     Child Loop BB0_69 Depth 2
                                        #     Child Loop BB0_77 Depth 2
	bnez	s7, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	add	a0, s0, a0
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, t5, a1
	#NO_APP
	mv	t6, s2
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
	.insn r 11, 4, 0, zero, t5, a6
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	#APP
	csrr	a2, ng
	#NO_APP
	srli	t1, a0, 1
	slli	a1, a0, 1
	sw	a2, 248(sp)                     # 4-byte Folded Spill
	sub	a2, s2, a2
	slli	a3, a0, 2
	andi	a1, a1, 2
	sw	a1, 236(sp)                     # 4-byte Folded Spill
	slli	a1, t1, 8
	andi	a3, a3, 4
	sw	a3, 240(sp)                     # 4-byte Folded Spill
	or	a3, a1, a3
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	add	a3, a1, a3
	li	a4, -8
	fmv.s	ft0, ft8
	fmv.s	ft1, ft8
	fmv.s	ft2, ft8
	fmv.s	ft3, ft8
	fmv.s	ft4, ft8
	fmv.s	ft5, ft8
	fmv.s	ft6, ft8
	fmv.s	ft7, ft8
	li	a5, 120
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -512(a3)
	flw	fs9, -504(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a2, s10
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a4, a5, .LBB0_9
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	andi	a0, a0, 1
	slli	a1, t1, 5
	lw	a2, 176(sp)                     # 4-byte Folded Reload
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
	slt	a1, t4, s0
	vx_split	a0, a1
.Lpcrel_hi0:
	auipc	t6, %pcrel_hi(.LCPI0_0)
	fmv.s	fa5, fa6
	bnez	a1, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa4
.LBB0_12:                               # %join_stub169
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a1, t1, 3
	sw	a1, 232(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a1, s0, t4
	vx_split_n	a0, a1
	fmv.s	fa3, fa6
	beqz	a1, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa4, fa3
.LBB0_14:                               # %join_stub168
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	addi	a0, s0, 2
	slt	a1, t4, a0
	vx_split	a0, a1
	fmv.s	fa4, fa6
	bnez	a1, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_16:                               # %join_stub167
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, s0, 3
	slt	a1, t4, a0
	vx_split	a0, a1
	fmv.s	fa5, fa6
	bnez	a1, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa2
.LBB0_18:                               # %join_stub166
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 4
	slt	a1, t4, a0
	vx_split	a0, a1
	fmv.s	fa4, fa6
	bnez	a1, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_20:                               # %join_stub165
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 5
	slt	a1, t4, a0
	vx_split	a0, a1
	fmv.s	fa5, fa6
	bnez	a1, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa2
.LBB0_22:                               # %join_stub164
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 6
	slt	a1, t4, a0
	vx_split	a0, a1
	fmv.s	fa4, fa6
	bnez	a1, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_24:                               # %join_stub163
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, s0, 7
	slt	a1, t4, a0
	vx_split	a0, a1
	fmv.s	fa3, fa6
	bnez	a1, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa3, fa2
.LBB0_26:                               # %join_stub162
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	t1, 244(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	vx_join	a0
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 264(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 260(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	t5, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a0, %pcrel_hi(.LCPI0_4)
	fsw	fa5, 0(s5)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a1, 256(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa4, 0(s5)
.Lpcrel_hi5:
	auipc	s9, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	s3, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	s2, %pcrel_hi(.LCPI0_7)
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(s5)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	flw	fa5, 0(a1)
	flw	fa4, 0(s5)
.Lpcrel_hi8:
	auipc	t4, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	a4, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	s10, %pcrel_hi(.LCPI0_10)
	fsub.s	fa5, fa5, fa4
	fle.s	a1, fa7, fa5
	fle.s	a2, fa5, ft8
	and	a3, a1, a2
	vx_split_n	a2, a3
.Lpcrel_hi11:
	auipc	a1, %pcrel_hi(.LCPI0_11)
	beqz	a3, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, %pcrel_lo(.Lpcrel_hi3)(t5)
	flw	fa3, %pcrel_lo(.Lpcrel_hi4)(a0)
	flw	fa2, %pcrel_lo(.Lpcrel_hi5)(s9)
	flw	fa1, %pcrel_lo(.Lpcrel_hi6)(s3)
	fmadd.s	fa4, fa5, fa4, ft9
	fcvt.w.s	a3, fa4, rtz
	fcvt.s.w	fa4, a3
	fmadd.s	fa5, fa4, fa3, fa5
	flw	fa3, %pcrel_lo(.Lpcrel_hi7)(s2)
	fmadd.s	fa5, fa4, fa2, fa5
	flw	fa4, %pcrel_lo(.Lpcrel_hi8)(t4)
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a4)
	fmadd.s	fa3, fa5, fa3, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(s10)
	fmadd.s	fa4, fa5, fa3, fa4
	fmadd.s	fa4, fa5, fa4, fa2
	flw	fa3, %pcrel_lo(.Lpcrel_hi11)(a1)
	fmadd.s	fa4, fa5, fa4, fa1
	slli	a3, a3, 23
	add	a3, a3, s6
	fmadd.s	fa4, fa5, fa4, fa3
	fmadd.s	fa4, fa5, fa4, ft10
	fmadd.s	fa4, fa5, fa4, ft11
	fmadd.s	fa5, fa5, fa4, ft11
	fmv.w.x	fa4, a3
	fmul.s	fa5, fa5, fa4
	j	.LBB0_43
.LBB0_28:                               #   in Loop: Header=BB0_6 Depth=1
	feq.s	a3, fa5, fa5
	xori	a5, a3, 1
	vx_split	a3, a5
	bnez	a5, .LBB0_42
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 264(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a5)
	lui	a5, 522240
	fmv.w.x	fa4, a5
	flt.s	t1, fa3, fa5
	vx_split	a5, t1
	bnez	t1, .LBB0_41
# %bb.30:                               #   in Loop: Header=BB0_6 Depth=1
	lw	t1, 260(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi2)(t1)
	flt.s	t2, fa5, fa4
	vx_split	t1, t2
	fmv.w.x	fa4, zero
	bnez	t2, .LBB0_40
# %bb.31:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa4, %pcrel_lo(.Lpcrel_hi3)(t5)
	fmul.s	fa4, fa5, fa4
	fmv.w.x	fa3, zero
	fle.s	t2, fa3, fa4
	xor	t2, t2, zero
	snez	t3, t2
	vx_split	t2, t3
	fmv.s	fa3, ft10
	bnez	t3, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_6 Depth=1
	fmv.s	fa3, ft9
.LBB0_33:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	fa4, fa4, fa3
	flw	fa3, %pcrel_lo(.Lpcrel_hi4)(a0)
	flw	fa2, %pcrel_lo(.Lpcrel_hi5)(s9)
	flw	fa1, %pcrel_lo(.Lpcrel_hi6)(s3)
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(s2)
	fcvt.w.s	t3, fa4, rtz
	fcvt.s.w	fa4, t3
	fmadd.s	fa5, fa4, fa3, fa5
	flw	fa3, %pcrel_lo(.Lpcrel_hi8)(t4)
	fmadd.s	fa5, fa4, fa2, fa5
	flw	fa4, %pcrel_lo(.Lpcrel_hi9)(a4)
	flw	fa2, %pcrel_lo(.Lpcrel_hi10)(s10)
	fmadd.s	fa1, fa5, fa0, fa1
	fmadd.s	fa3, fa5, fa1, fa3
	fmadd.s	fa4, fa5, fa3, fa4
	fmadd.s	fa4, fa5, fa4, fa2
	flw	fa3, %pcrel_lo(.Lpcrel_hi11)(a1)
	vx_join	t2
	slti	t2, t3, 128
	xori	s5, t2, 1
	fmadd.s	fa4, fa5, fa4, fa3
	fmadd.s	fa4, fa5, fa4, ft10
	fmadd.s	fa4, fa5, fa4, ft11
	fmadd.s	fa5, fa5, fa4, ft11
	vx_split_n	t2, s5
	beqz	s5, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_6 Depth=1
	lui	t3, 520192
	fmv.w.x	fa4, t3
	fmul.s	fa5, fa5, fa4
	fadd.s	fa4, fa5, fa5
	j	.LBB0_39
.LBB0_35:                               #   in Loop: Header=BB0_6 Depth=1
	slti	s6, t3, -126
	slli	s5, t3, 23
	vx_split_n	t3, s6
	beqz	s6, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_6 Depth=1
	lui	s6, 309248
	add	s5, s5, s6
	fmv.w.x	fa4, s5
	fmul.s	fa5, fa5, fa4
	lui	s5, 210944
	fmv.w.x	fa4, s5
	fmul.s	fa4, fa5, fa4
	lui	s6, 260096
	j	.LBB0_38
.LBB0_37:                               #   in Loop: Header=BB0_6 Depth=1
	lui	s6, 260096
	add	s5, s5, s6
	fmv.w.x	fa4, s5
	fmul.s	fa4, fa5, fa4
.LBB0_38:                               # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t3
.LBB0_39:                               # %join_stub146
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t2
.LBB0_40:                               # %join_stub147
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t1
.LBB0_41:                               # %join_stub148
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	fmv.s	fa5, fa4
.LBB0_42:                               # %join_stub149
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a3
.LBB0_43:                               # %join_stub161
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	fsw	fa5, 0(t0)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	or	t2, s0, a2
	csrr	a5, tmask
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	lw	a2, 148(sp)                     # 4-byte Folded Reload
	lw	t1, 252(sp)                     # 4-byte Folded Reload
	j	.LBB0_46
.LBB0_44:                               #   in Loop: Header=BB0_46 Depth=2
	flw	fa4, %pcrel_lo(.Lpcrel_hi3)(t5)
	flw	fa3, %pcrel_lo(.Lpcrel_hi4)(a0)
	flw	fa2, %pcrel_lo(.Lpcrel_hi5)(s9)
	flw	fa1, %pcrel_lo(.Lpcrel_hi6)(s3)
	fmadd.s	fa4, fa5, fa4, ft9
	fcvt.w.s	t0, fa4, rtz
	fcvt.s.w	fa4, t0
	fmadd.s	fa5, fa4, fa3, fa5
	flw	fa3, %pcrel_lo(.Lpcrel_hi7)(s2)
	fmadd.s	fa5, fa4, fa2, fa5
	flw	fa4, %pcrel_lo(.Lpcrel_hi8)(t4)
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(a4)
	fmadd.s	fa3, fa5, fa3, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(s10)
	fmadd.s	fa4, fa5, fa3, fa4
	fmadd.s	fa4, fa5, fa4, fa2
	flw	fa3, %pcrel_lo(.Lpcrel_hi11)(a1)
	fmadd.s	fa4, fa5, fa4, fa1
	slli	t0, t0, 23
	add	t0, t0, s6
	fmadd.s	fa4, fa5, fa4, fa3
	fmadd.s	fa4, fa5, fa4, ft10
	fmadd.s	fa4, fa5, fa4, ft11
	fmadd.s	fa5, fa5, fa4, ft11
	fmv.w.x	fa4, t0
	fmul.s	fa5, fa5, fa4
.LBB0_45:                               # %join_stub159
                                        #   in Loop: Header=BB0_46 Depth=2
	vx_join	t3
	fsw	fa5, 0(t1)
	addi	t1, t1, 64
	addi	a2, a2, 8
	addi	a3, a3, 2
	xor	t0, t1, s8
	seqz	t0, t0
	vx_pred_n	t0, a5
	bnez	t0, .LBB0_64
.LBB0_46:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	s5, a3, t2
	vx_split	t3, s5
	fmv.s	fa5, fa6
	bnez	s5, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_46 Depth=2
	flw	fa5, -640(t1)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa4
.LBB0_48:                               # %join_stub160
                                        #   in Loop: Header=BB0_46 Depth=2
	vx_join	t3
	flw	fa4, 0(a2)
	fsub.s	fa5, fa5, fa4
	fle.s	t3, fa7, fa5
	fle.s	s5, fa5, ft8
	and	s5, t3, s5
	vx_split	t3, s5
	bnez	s5, .LBB0_44
# %bb.49:                               #   in Loop: Header=BB0_46 Depth=2
	feq.s	s5, fa5, fa5
	xori	s5, s5, 1
	vx_split	s11, s5
	bnez	s5, .LBB0_63
# %bb.50:                               #   in Loop: Header=BB0_46 Depth=2
	lw	t0, 264(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi1)(t0)
	flt.s	s5, fa4, fa5
	vx_split	ra, s5
	lui	t0, 522240
	fmv.w.x	fa4, t0
	bnez	s5, .LBB0_62
# %bb.51:                               #   in Loop: Header=BB0_46 Depth=2
	lw	t0, 260(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi2)(t0)
	flt.s	s5, fa5, fa4
	vx_split	s6, s5
	fmv.w.x	fa4, zero
	bnez	s5, .LBB0_61
# %bb.52:                               #   in Loop: Header=BB0_46 Depth=2
	flw	fa4, %pcrel_lo(.Lpcrel_hi3)(t5)
	fmv.w.x	fa2, zero
	fmul.s	fa3, fa5, fa4
	fle.s	s5, fa2, fa3
	lui	t0, 258048
	fmv.w.x	fa4, t0
	xor	s5, s5, zero
	snez	s7, s5
	vx_split	s5, s7
	fmv.s	fa2, fa4
	bnez	s7, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_46 Depth=2
	lui	t0, 782336
	fmv.w.x	fa2, t0
.LBB0_54:                               #   in Loop: Header=BB0_46 Depth=2
	fadd.s	fa3, fa3, fa2
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a0)
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(s9)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(s3)
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(s2)
	fcvt.w.s	s7, fa3, rtz
	fcvt.s.w	fa3, s7
	fmadd.s	fa5, fa3, fa2, fa5
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(t4)
	fmadd.s	fa5, fa3, fa1, fa5
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(a4)
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(s10)
	fmadd.s	fa0, fa5, ft0, fa0
	fmadd.s	fa2, fa5, fa0, fa2
	fmadd.s	fa3, fa5, fa2, fa3
	fmadd.s	fa3, fa5, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(a1)
	vx_join	s5
	slti	s5, s7, 128
	xori	t0, s5, 1
	fmadd.s	fa3, fa5, fa3, fa2
	fmadd.s	fa4, fa5, fa3, fa4
	fmadd.s	fa4, fa5, fa4, ft11
	fmadd.s	fa5, fa5, fa4, ft11
	vx_split_n	s5, t0
	beqz	t0, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_46 Depth=2
	lui	t0, 520192
	fmv.w.x	fa4, t0
	fmul.s	fa5, fa5, fa4
	fadd.s	fa4, fa5, fa5
	lw	s7, 92(sp)                      # 4-byte Folded Reload
	j	.LBB0_60
.LBB0_56:                               #   in Loop: Header=BB0_46 Depth=2
	sw	s0, 80(sp)                      # 4-byte Folded Spill
	slti	t0, s7, -126
	slli	s7, s7, 23
	vx_split_n	s0, t0
	sw	s0, 84(sp)                      # 4-byte Folded Spill
	beqz	t0, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_46 Depth=2
	lui	t0, 309248
	add	s7, s7, t0
	fmv.w.x	fa4, s7
	fmul.s	fa5, fa5, fa4
	lui	t0, 210944
	fmv.w.x	fa4, t0
	fmul.s	fa4, fa5, fa4
	lw	s0, 80(sp)                      # 4-byte Folded Reload
	j	.LBB0_59
.LBB0_58:                               #   in Loop: Header=BB0_46 Depth=2
	lui	t0, 260096
	add	s7, s7, t0
	fmv.w.x	fa4, s7
	fmul.s	fa4, fa5, fa4
	lw	s0, 80(sp)                      # 4-byte Folded Reload
.LBB0_59:                               # %join_stub150
                                        #   in Loop: Header=BB0_46 Depth=2
	lw	t0, 84(sp)                      # 4-byte Folded Reload
	vx_join	t0
	lw	s7, 92(sp)                      # 4-byte Folded Reload
.LBB0_60:                               # %join_stub151
                                        #   in Loop: Header=BB0_46 Depth=2
	vx_join	s5
.LBB0_61:                               # %join_stub152
                                        #   in Loop: Header=BB0_46 Depth=2
	vx_join	s6
	lui	s6, 260096
.LBB0_62:                               # %join_stub153
                                        #   in Loop: Header=BB0_46 Depth=2
	vx_join	ra
	fmv.s	fa5, fa4
.LBB0_63:                               # %join_stub154
                                        #   in Loop: Header=BB0_46 Depth=2
	vx_join	s11
	j	.LBB0_45
.LBB0_64:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a0, 208(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	s9, 140(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(s9)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	t5, 220(sp)                     # 4-byte Folded Reload
	lw	s2, 168(sp)                     # 4-byte Folded Reload
	bnez	s7, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	add	a0, s0, a0
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, t5, a1
	#NO_APP
	mv	t6, s2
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
	.insn r 11, 4, 0, zero, t5, a6
	#NO_APP
	csrr	a0, tmask
	lw	a1, 252(sp)                     # 4-byte Folded Reload
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	lw	s3, 152(sp)                     # 4-byte Folded Reload
	lw	s5, 144(sp)                     # 4-byte Folded Reload
	lw	t4, 108(sp)                     # 4-byte Folded Reload
	lui	s10, 4096
	lui	t6, 817152
	j	.LBB0_69
.LBB0_67:                               #   in Loop: Header=BB0_69 Depth=2
	slli	a5, t2, 18
	srli	a5, a5, 31
	add	t2, t2, s4
	add	a5, t2, a5
	srli	a5, a5, 13
	or	a3, a5, a3
.LBB0_68:                               # %join_stub158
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
	srli	t2, a4, 1
	slli	a3, a3, 15
	add	a4, t2, t6
	srli	a4, a4, 24
	sltiu	a5, a4, 15
	vx_split	a4, a5
	bnez	a5, .LBB0_67
# %bb.70:                               #   in Loop: Header=BB0_69 Depth=2
	sltu	t0, t2, s3
	vx_split	a5, t0
	bnez	t0, .LBB0_75
# %bb.71:                               #   in Loop: Header=BB0_69 Depth=2
	srli	t3, t2, 23
	sltiu	t0, t3, 113
	vx_split_n	t1, t0
	beqz	t0, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_69 Depth=2
	li	t0, 126
	sub	t0, t0, t3
	slli	t2, t2, 9
	li	s11, 125
	sub	t3, s11, t3
	srli	t2, t2, 9
	li	s11, -1
	sll	t3, s11, t3
	lui	s11, 2048
	or	t2, t2, s11
	not	t3, t3
	add	t3, t2, t3
	srl	t2, t2, t0
	andi	t2, t2, 1
	add	t2, t3, t2
	srl	t0, t2, t0
	or	a3, t0, a3
	j	.LBB0_74
.LBB0_73:                               #   in Loop: Header=BB0_69 Depth=2
	lui	t0, 522240
	sltu	t0, t0, t2
	slli	t2, t2, 10
	srli	t2, t2, 23
	lw	t3, 228(sp)                     # 4-byte Folded Reload
	or	t2, t2, t3
	czero.eqz	t2, t2, t0
	lw	t3, 224(sp)                     # 4-byte Folded Reload
	czero.nez	t0, t3, t0
	or	a3, t0, a3
	or	a3, t2, a3
.LBB0_74:                               # %join_stub155
                                        #   in Loop: Header=BB0_69 Depth=2
	vx_join	t1
.LBB0_75:                               # %join_stub156
                                        #   in Loop: Header=BB0_69 Depth=2
	vx_join	a5
	j	.LBB0_68
.LBB0_76:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	lw	t0, 244(sp)                     # 4-byte Folded Reload
	add	a1, t0, a1
	lw	a4, 236(sp)                     # 4-byte Folded Reload
	slli	a2, a4, 1
	lw	a5, 232(sp)                     # 4-byte Folded Reload
	or	a3, a5, a4
	add	a4, a5, a4
	slli	a5, a5, 1
	slli	t0, t0, 9
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	sub	a0, s2, a0
	lw	t2, 172(sp)                     # 4-byte Folded Reload
	add	a2, t2, a2
	slli	a3, a3, 1
	slli	a4, a4, 1
	slli	a1, a1, 2
	lw	t1, 240(sp)                     # 4-byte Folded Reload
	or	t1, t0, t1
	add	a2, a2, a5
	add	a3, t2, a3
	add	a4, a4, t2
	lw	a5, 164(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	add	t1, a1, t1
	li	t2, -16
	lui	t0, 256
	li	t3, 112
.LBB0_77:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a2)
	flw	fa5, 0(a5)
	flw	fa4, -1024(t1)
	flw	fa3, -1016(t1)
	flw	fa2, -1008(t1)
	flw	fa1, -1000(t1)
	flw	ft1, 0(t1)
	flw	ft3, 8(t1)
	flw	ft5, 16(t1)
	flw	ft7, 24(t1)
	flw	fa0, -992(t1)
	flw	fs1, -984(t1)
	flw	fs2, -976(t1)
	flw	fs3, -968(t1)
	flw	fs4, 32(t1)
	flw	fs5, 40(t1)
	flw	fs6, 48(t1)
	flw	fs7, 56(t1)
	flw	ft9, 8(a5)
	flw	fs9, 8(a3)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, fs1
	fmul.s	fa2, fa5, fs2
	fmul.s	fa4, fa5, fs3
	flw	fs10, 32(a4)
	flw	fs11, 40(a4)
	fmul.s	ft1, ft1, ft9
	fmul.s	ft3, ft9, ft3
	fmul.s	ft5, ft9, ft5
	fmul.s	ft7, ft9, ft7
	fmul.s	fs1, ft9, fs4
	fmul.s	fa1, ft9, fs5
	fmul.s	fa3, ft9, fs6
	fmul.s	fa5, ft9, fs7
	or	a1, a0, t0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	fsw	ft0, -1024(t1)
	fsw	ft2, -1016(t1)
	fsw	ft4, -1008(t1)
	fsw	ft6, -1000(t1)
	fsw	ft1, 0(t1)
	fsw	ft3, 8(t1)
	fsw	ft5, 16(t1)
	fsw	ft7, 24(t1)
	fsw	fs0, -992(t1)
	fsw	fa0, -984(t1)
	fsw	fa2, -976(t1)
	fsw	fa4, -968(t1)
	fsw	fs1, 32(t1)
	fsw	fa1, 40(t1)
	fsw	fa3, 48(t1)
	fsw	fa5, 56(t1)
	addi	t2, t2, 16
	addi	a0, a0, 256
	addi	t1, t1, 64
	bltu	t2, t3, .LBB0_77
# %bb.78:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	t0, 132(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(t0)
	flw	fa3, 0(s9)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 136(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	flw	fa5, 0(s5)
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
	addi	s0, s0, 8
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	slt	a0, s0, a0
	xori	a0, a0, 1
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	vx_pred_n	a0, a1
	flw	ft9, 156(sp)                    # 4-byte Folded Reload
	beqz	a0, .LBB0_6
# %bb.79:                               # %.loopexit.loopexit
	lw	s0, 28(sp)                      # 4-byte Folded Reload
	lw	s1, 32(sp)                      # 4-byte Folded Reload
	lw	t4, 24(sp)                      # 4-byte Folded Reload
	lw	t5, 20(sp)                      # 4-byte Folded Reload
	lw	t0, 16(sp)                      # 4-byte Folded Reload
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	lw	t1, 72(sp)                      # 4-byte Folded Reload
	j	.LBB0_81
.LBB0_80:
	slli	t1, a0, 7
.LBB0_81:                               # %.loopexit
	slli	a0, t5, 19
	add	a0, t4, a0
	lui	a1, 1
	add	a1, a3, a1
	csrr	a2, tmask
	j	.LBB0_83
.LBB0_82:                               # %join_stub157
                                        #   in Loop: Header=BB0_83 Depth=1
	vx_join	a3
	sltiu	a3, s0, 2032
	addi	s0, s0, 16
	addi	a1, a1, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_85
.LBB0_83:                               # =>This Inner Loop Header: Depth=1
	srli	a5, s0, 7
	andi	a3, s0, 127
	or	a6, a5, s1
	or	a4, a3, t1
	slti	a3, a6, 1024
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
