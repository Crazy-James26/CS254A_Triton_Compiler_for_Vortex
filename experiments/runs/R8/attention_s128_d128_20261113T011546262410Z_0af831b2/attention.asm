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
	csrr	a2, 3286
	#NO_APP
	sw	a2, 268(sp)
	#APP
	csrr	a1, 3287
	#NO_APP
	sw	a1, 264(sp)
	#APP
	csrr	t4, 3288
	#NO_APP
	sw	t4, 260(sp)
	#APP
	csrr	s0, 3283
	#NO_APP
	#APP
	csrr	t5, 3295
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
	slli	a4, a1, 7
	sw	a4, 80(sp)                      # 4-byte Folded Spill
	addi	s11, s6, 256
	slli	s1, a2, 4
	slli	s2, s11, 4
	sw	a3, 228(sp)                     # 4-byte Folded Spill
	bnez	a3, .LBB0_2
# %bb.1:
	lw	a4, 80(sp)                      # 4-byte Folded Reload
	add	a4, a4, s1
	lui	a5, 524288
	addi	a5, a5, 1
	#APP
	.insn r 11, 6, 0, a5, s11, a5
	#NO_APP
	mv	t6, t5
	#APP
	.insn r4 43, 0, 0, t6, s2, a3, a4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	lui	a5, 1
	#APP
	.insn r 11, 4, 0, zero, s11, s5
	#NO_APP
	slli	s4, s0, 2
	li	a6, 2047
	addi	a4, a5, 64
	add	a2, s4, t5
	sub	a6, a6, s0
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
	lui	t0, 1046528
	add	a0, a2, a5
	addi	a6, a5, 64
	sw	a0, 224(sp)                     # 4-byte Folded Spill
	sw	t0, 0(a0)
	add	t3, t5, a6
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	add	a0, t3, s4
	sw	a0, 188(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	t2, s1, 16
	blez	t2, .LBB0_72
# %bb.5:
	sw	t3, 8(sp)                       # 4-byte Folded Spill
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	sw	t1, 16(sp)                      # 4-byte Folded Spill
	sw	zero, 68(sp)                    # 4-byte Folded Spill
	slti	t3, t2, 128
	sw	t4, 256(sp)                     # 4-byte Folded Spill
	li	t4, 128
	lui	a6, 4
	andi	a0, s0, 3
	sw	a0, 252(sp)                     # 4-byte Folded Spill
	slli	t1, s0, 5
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE5pairs)
	fmv.w.x	fs2, t0
	czero.nez	t0, t4, t3
	czero.eqz	t2, t2, t3
	add	t3, t5, t1
	addi	t4, a6, -1916
	addi	t6, a6, -1912
	mv	a3, s0
	addi	s0, a6, -1908
	sw	s1, 24(sp)                      # 4-byte Folded Spill
	addi	s1, a6, -1904
	mv	a7, s2
	addi	s2, a6, -1900
	addi	s3, a6, -1896
	sw	s4, 248(sp)                     # 4-byte Folded Spill
	addi	s4, a6, -1892
	addi	s7, a6, -1280
	addi	s8, a6, -1276
	addi	s9, a6, -1272
	addi	s10, a6, -1268
	sw	s11, 192(sp)                    # 4-byte Folded Spill
	addi	s11, a6, -1264
	addi	ra, a6, -1260
	mv	a0, a2
	addi	a2, a6, -1256
	or	t0, t2, t0
	sw	t0, 184(sp)                     # 4-byte Folded Spill
	addi	t0, a6, -1252
	add	t4, t3, t4
	sw	t4, 72(sp)                      # 4-byte Folded Spill
	add	t6, t3, t6
	sw	t6, 60(sp)                      # 4-byte Folded Spill
	add	s0, t3, s0
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	add	s1, t3, s1
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	add	s2, t3, s2
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	add	s3, t3, s3
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	add	s4, t3, s4
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	add	s7, t3, s7
	sw	s7, 180(sp)                     # 4-byte Folded Spill
	add	s8, t3, s8
	sw	s8, 176(sp)                     # 4-byte Folded Spill
	add	s9, t3, s9
	sw	s9, 172(sp)                     # 4-byte Folded Spill
	add	s10, t3, s10
	sw	s10, 168(sp)                    # 4-byte Folded Spill
	add	s11, t3, s11
	sw	s11, 164(sp)                    # 4-byte Folded Spill
	lw	s11, 192(sp)                    # 4-byte Folded Reload
	add	ra, t3, ra
	sw	ra, 160(sp)                     # 4-byte Folded Spill
	add	a2, t3, a2
	sw	a2, 156(sp)                     # 4-byte Folded Spill
	add	t0, t3, t0
	sw	t0, 152(sp)                     # 4-byte Folded Spill
	lw	t6, 252(sp)                     # 4-byte Folded Reload
	slli	a2, t6, 1
	addi	t0, a1, %pcrel_lo(.Lpcrel_hi0)
	add	t3, t0, a2
	slli	a2, a3, 3
	andi	a2, a2, 96
	addi	t0, a6, -1920
	add	t0, t5, t0
	slli	t2, a2, 2
	add	t2, t0, t2
	sw	t2, 144(sp)                     # 4-byte Folded Spill
	add	t0, t0, t1
	sw	t0, 36(sp)                      # 4-byte Folded Spill
	srli	s9, a3, 2
	andi	t0, s9, 3
	slli	t1, t0, 11
	add	a4, a4, t1
	slli	a2, a2, 1
	add	a2, t5, a2
	addi	t1, a6, -704
	add	a2, a2, t1
	sw	a2, 136(sp)                     # 4-byte Folded Spill
	addi	s2, a5, 128
	addi	s8, a5, 132
	add	s2, t5, s2
	add	s8, t5, s8
	slli	a2, a3, 1
	add	a2, a2, t5
	addi	a5, a6, -1344
	add	t4, t5, a5
	slli	t0, t0, 10
	srli	a5, a3, 3
	slli	t1, a5, 2
	add	t1, t1, t5
	add	t0, t0, t5
	add	t5, a4, t5
	addi	a1, a7, 1
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 2
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	lw	a1, 256(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 7
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs3, zero
	slli	a7, t6, 2
	addi	a1, a6, -1408
	addi	a4, a6, -768
	addi	a6, a6, -448
	lw	t6, 24(sp)                      # 4-byte Folded Reload
	add	a5, a5, t6
	sw	a5, 128(sp)                     # 4-byte Folded Spill
	li	a5, 127
	sub	a5, a5, a3
	lui	t2, 524288
	addi	t2, t2, 1
	sw	t2, 76(sp)                      # 4-byte Folded Spill
	add	s0, s2, a7
	add	a2, a2, a1
	add	t1, t1, a1
	sw	t1, 124(sp)                     # 4-byte Folded Spill
	add	a7, a0, a1
	add	a4, a0, a4
	sw	a4, 220(sp)                     # 4-byte Folded Spill
	sw	a0, 4(sp)                       # 4-byte Folded Spill
	add	a0, a0, a6
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	srli	a5, a5, 4
	sw	t4, 132(sp)                     # 4-byte Folded Spill
	lw	s4, 248(sp)                     # 4-byte Folded Reload
	add	s4, t4, s4
	slli	a1, a5, 5
	add	a1, a2, a1
	addi	a0, a2, 704
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	slli	a5, a5, 6
	addi	a0, t0, 512
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	add	a5, a7, a5
	addi	a0, t5, 960
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	addi	s3, a5, 192
	addi	s10, a1, 736
	andi	a0, a3, 12
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	andi	a0, a3, 7
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	sw	a3, 20(sp)                      # 4-byte Folded Spill
	or	t0, a3, t6
	csrr	a0, tmask
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	li	t1, 120
	lui	s7, 522240
	sw	s9, 140(sp)                     # 4-byte Folded Spill
	slli	s9, s9, 6
	addi	a0, a7, 128
	sw	a0, 216(sp)                     # 4-byte Folded Spill
	sw	t3, 148(sp)                     # 4-byte Folded Spill
	addi	s1, t3, 56
	lw	t5, 68(sp)                      # 4-byte Folded Reload
	sw	a7, 120(sp)                     # 4-byte Folded Spill
	sw	s4, 112(sp)                     # 4-byte Folded Spill
	sw	t0, 88(sp)                      # 4-byte Folded Spill
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #       Child Loop BB0_10 Depth 3
                                        #     Child Loop BB0_13 Depth 2
                                        #     Child Loop BB0_15 Depth 2
                                        #     Child Loop BB0_53 Depth 2
                                        #     Child Loop BB0_67 Depth 2
                                        #     Child Loop BB0_69 Depth 2
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	add	a0, t5, a0
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, s11, a1
	#NO_APP
	mv	t6, s2
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	lw	a2, 32(sp)                      # 4-byte Folded Reload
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
	csrr	a0, tmask
	lw	a1, 140(sp)                     # 4-byte Folded Reload
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_10 Depth 3
.Lpcrel_hi1:
	auipc	a2, %pcrel_hi(_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE6cycles)
	addi	a2, a2, %pcrel_lo(.Lpcrel_hi1)
	add	a2, a2, a1
	lbu	a2, 0(a2)
	slli	a3, a2, 6
	add	a3, s0, a3
	flw	fa5, 0(a3)
	flw	fa4, 16(a3)
	flw	fa3, 32(a3)
	flw	fa2, 48(a3)
	csrr	a3, tmask
	mv	a4, a2
.LBB0_10:                               #   Parent Loop BB0_6 Depth=1
                                        #     Parent Loop BB0_9 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	slli	a5, a4, 3
	srli	a4, a4, 2
	andi	a5, a5, 24
	add	a4, a5, a4
	slli	a5, a4, 6
	add	a5, s0, a5
	flw	fa1, 0(a5)
	flw	fa0, 16(a5)
	flw	ft0, 32(a5)
	flw	ft1, 48(a5)
	fsw	fa5, 0(a5)
	fsw	fa4, 16(a5)
	fsw	fa3, 32(a5)
	fsw	fa2, 48(a5)
	xor	a5, a4, a2
	seqz	a5, a5
	vx_pred_n	a5, a3
	fmv.s	fa5, fa1
	fmv.s	fa4, fa0
	fmv.s	fa3, ft0
	fmv.s	fa2, ft1
	beqz	a5, .LBB0_10
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=2
	sltiu	a2, a1, 2
	addi	a1, a1, 4
	xori	a2, a2, 1
	vx_pred_n	a2, a0
	beqz	a2, .LBB0_9
# %bb.12:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	csrr	a0, tmask
	lw	a1, 148(sp)                     # 4-byte Folded Reload
.LBB0_13:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lhu	a2, 0(a1)
	addi	a1, a1, 8
	xor	a3, a1, s1
	seqz	a3, a3
	andi	a4, a2, 63
	srli	a2, a2, 6
	or	a4, a4, s9
	add	a2, a2, s9
	slli	a4, a4, 3
	slli	a2, a2, 3
	add	a5, s2, a4
	add	a6, s2, a2
	add	a2, s8, a2
	flw	fa5, 0(a5)
	flw	fa4, 0(a6)
	flw	fa3, 0(a2)
	add	a4, s8, a4
	flw	fa2, 0(a4)
	fsw	fa4, 0(a5)
	fsw	fa3, 0(a4)
	fsw	fa5, 0(a6)
	fsw	fa2, 0(a2)
	vx_pred_n	a3, a0
	beqz	a3, .LBB0_13
# %bb.14:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	#APP
	csrr	a2, tid
	#NO_APP
	#APP
	csrr	a0, ng
	#NO_APP
	srli	a5, a2, 1
	slli	a1, a2, 1
	sw	a0, 212(sp)                     # 4-byte Folded Spill
	sub	a0, s2, a0
	slli	a3, a2, 2
	andi	a1, a1, 2
	sw	a1, 200(sp)                     # 4-byte Folded Spill
	slli	a1, a5, 8
	andi	a3, a3, 4
	sw	a3, 204(sp)                     # 4-byte Folded Spill
	or	a3, a1, a3
	lw	a1, 104(sp)                     # 4-byte Folded Reload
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
.LBB0_15:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mv	a1, a0
	flw	fs8, -512(a3)
	flw	fs9, -504(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	addi	a4, a4, 8
	addi	a0, a0, 128
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	addi	a3, a3, 16
	bltu	a4, t1, .LBB0_15
# %bb.16:                               #   in Loop: Header=BB0_6 Depth=1
	andi	a2, a2, 1
	slli	a0, a5, 5
	lw	a1, 144(sp)                     # 4-byte Folded Reload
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
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	slt	a2, t0, t5
	vx_split	a1, a2
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_0)
	fmv.s	fa5, fs2
	bnez	a2, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa4, %pcrel_lo(.Lpcrel_hi2)(a0)
	fmul.s	fa5, fa5, fa4
.LBB0_18:                               # %join_stub172
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a2, a5, 3
	sw	a2, 196(sp)                     # 4-byte Folded Spill
	vx_join	a1
	slt	a2, t5, t0
	vx_split_n	a1, a2
	fmv.s	fa3, fs2
	beqz	a2, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a0)
	fmul.s	fa3, fa4, fa3
.LBB0_20:                               # %join_stub171
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	addi	a1, t5, 2
	slt	a2, t0, a1
	vx_split	a1, a2
	fmv.s	fa4, fs2
	bnez	a2, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_22:                               # %join_stub170
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a1
	addi	a1, t5, 3
	slt	a2, t0, a1
	vx_split	a1, a2
	fmv.s	fa5, fs2
	bnez	a2, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a0)
	fmul.s	fa5, fa5, fa2
.LBB0_24:                               # %join_stub169
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, t5, 4
	slt	a2, t0, a1
	vx_split	a1, a2
	fmv.s	fa4, fs2
	bnez	a2, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_26:                               # %join_stub168
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a1
	addi	a1, t5, 5
	slt	a2, t0, a1
	vx_split	a1, a2
	fmv.s	fa5, fs2
	bnez	a2, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a0)
	fmul.s	fa5, fa5, fa2
.LBB0_28:                               # %join_stub167
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, t5, 6
	slt	a2, t0, a1
	vx_split	a1, a2
	fmv.s	fa4, fs2
	bnez	a2, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_30:                               # %join_stub166
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a1
	addi	a1, t5, 7
	slt	a2, t0, a1
	vx_split	a1, a2
	fmv.s	fa3, fs2
	bnez	a2, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a0)
	fmul.s	fa3, fa3, fa2
.LBB0_32:                               # %join_stub165
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	a5, 208(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	vx_join	a1
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi3:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi4:
	auipc	a2, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi5:
	auipc	a3, %pcrel_hi(.LCPI0_3)
	sw	a3, 256(sp)                     # 4-byte Folded Spill
.Lpcrel_hi6:
	auipc	a3, %pcrel_hi(.LCPI0_4)
	sw	a3, 252(sp)                     # 4-byte Folded Spill
.Lpcrel_hi7:
	auipc	a3, %pcrel_hi(.LCPI0_5)
	sw	a3, 248(sp)                     # 4-byte Folded Spill
.Lpcrel_hi8:
	auipc	a3, %pcrel_hi(.LCPI0_6)
	sw	a3, 244(sp)                     # 4-byte Folded Spill
	fsw	fa5, 0(a7)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a3, 224(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a3)
	flw	fa4, 0(a7)
.Lpcrel_hi9:
	auipc	a4, %pcrel_hi(.LCPI0_7)
	sw	a4, 240(sp)                     # 4-byte Folded Spill
.Lpcrel_hi10:
	auipc	a4, %pcrel_hi(.LCPI0_8)
	sw	a4, 236(sp)                     # 4-byte Folded Spill
.Lpcrel_hi11:
	auipc	t1, %pcrel_hi(.LCPI0_9)
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a7)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	flw	fa4, 0(a3)
	flw	fa3, 0(a7)
.Lpcrel_hi12:
	auipc	t2, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi13:
	auipc	t3, %pcrel_hi(.LCPI0_11)
	lui	a3, 260096
	fmv.w.x	fa5, a3
	fsub.s	fa3, fa4, fa3
	feq.s	a3, fa3, fa3
	xori	a4, a3, 1
	vx_split	a3, a4
	lui	a5, 520192
	fmv.w.x	fa4, a5
	bnez	a4, .LBB0_46
# %bb.33:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa1, %pcrel_lo(.Lpcrel_hi3)(a1)
	fmv.w.x	fa2, s7
	flt.s	a5, fa1, fa3
	vx_split	a4, a5
	bnez	a5, .LBB0_45
# %bb.34:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a2)
	flt.s	a6, fa3, fa2
	vx_split	a5, a6
	fmv.w.x	fa2, zero
	bnez	a6, .LBB0_44
# %bb.35:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a6, 256(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(a6)
	lui	a6, 258048
	fmv.w.x	fa2, a6
	fmul.s	fa1, fa3, fa1
	fmv.w.x	fa0, zero
	fle.s	a6, fa0, fa1
	xor	a6, a6, zero
	snez	a7, a6
	vx_split	a6, a7
	fmv.s	fa0, fa2
	bnez	a7, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a7, 782336
	fmv.w.x	fa0, a7
.LBB0_37:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	fa1, fa1, fa0
	lw	a7, 252(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(a7)
	lw	a7, 248(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(a7)
	lw	a7, 244(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi8)(a7)
	lw	a7, 240(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi9)(a7)
	fcvt.w.s	a7, fa1, rtz
	fcvt.s.w	fa1, a7
	fmadd.s	fa3, fa1, fa0, fa3
	lw	t0, 236(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(t0)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi12)(t2)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi13)(t3)
	vx_join	a6
	slti	a6, a7, 128
	xori	t0, a6, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	a6, t0
	beqz	t0, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_6 Depth=1
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
	j	.LBB0_43
.LBB0_39:                               #   in Loop: Header=BB0_6 Depth=1
	slti	t4, a7, -126
	slli	t0, a7, 23
	vx_split_n	a7, t4
	beqz	t4, .LBB0_41
# %bb.40:                               #   in Loop: Header=BB0_6 Depth=1
	lui	t4, 309248
	add	t0, t0, t4
	fmv.w.x	fa2, t0
	fmul.s	fa3, fa3, fa2
	lui	t0, 210944
	fmv.w.x	fa2, t0
	fmul.s	fa2, fa3, fa2
	j	.LBB0_42
.LBB0_41:                               #   in Loop: Header=BB0_6 Depth=1
	lui	t4, 260096
	add	t0, t0, t4
	fmv.w.x	fa2, t0
	fmul.s	fa2, fa3, fa2
.LBB0_42:                               # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a7
.LBB0_43:                               # %join_stub154
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
.LBB0_44:                               # %join_stub155
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_45:                               # %join_stub156
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	fmv.s	fa3, fa2
.LBB0_46:                               # %join_stub164
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a3
	fsw	fa3, 0(s4)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	sw	t5, 232(sp)                     # 4-byte Folded Spill
	or	t4, t5, a3
	csrr	t5, tmask
	lw	t6, 128(sp)                     # 4-byte Folded Reload
	lw	ra, 124(sp)                     # 4-byte Folded Reload
	lw	a3, 216(sp)                     # 4-byte Folded Reload
	j	.LBB0_53
.LBB0_47:                               #   in Loop: Header=BB0_53 Depth=2
	fadd.s	fa1, fa1, fa0
	lw	t0, 252(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(t0)
	lw	t0, 248(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t0)
	lw	t0, 244(sp)                     # 4-byte Folded Reload
	flw	ft1, %pcrel_lo(.Lpcrel_hi8)(t0)
	lw	t0, 240(sp)                     # 4-byte Folded Reload
	flw	ft2, %pcrel_lo(.Lpcrel_hi9)(t0)
	fcvt.w.s	t0, fa1, rtz
	fcvt.s.w	fa1, t0
	fmadd.s	fa3, fa1, fa0, fa3
	lw	s4, 236(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(s4)
	fmadd.s	fa3, fa1, ft0, fa3
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi12)(t2)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	flw	fa0, %pcrel_lo(.Lpcrel_hi13)(t3)
	vx_join	a7
	slti	a7, t0, 128
	xori	s4, a7, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	a7, s4
	beqz	s4, .LBB0_60
# %bb.48:                               #   in Loop: Header=BB0_53 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_49:                               # %join_stub158
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a7
.LBB0_50:                               # %join_stub159
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a6
.LBB0_51:                               # %join_stub160
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a5
	fmv.s	fa3, fa2
.LBB0_52:                               # %join_stub162
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a4
	fsw	fa3, 0(a3)
	addi	a3, a3, 64
	addi	ra, ra, 8
	addi	t6, t6, 2
	xor	a4, a3, s3
	seqz	a4, a4
	vx_pred_n	a4, t5
	bnez	a4, .LBB0_64
.LBB0_53:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a5, t6, t4
	vx_split	a4, a5
	fmv.s	fa3, fs2
	bnez	a5, .LBB0_55
# %bb.54:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa3, -640(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a0)
	fmul.s	fa3, fa3, fa2
.LBB0_55:                               # %join_stub163
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a4
	flw	fa2, 0(ra)
	fsub.s	fa3, fa3, fa2
	feq.s	a4, fa3, fa3
	xori	a5, a4, 1
	vx_split	a4, a5
	bnez	a5, .LBB0_52
# %bb.56:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a1)
	flt.s	a6, fa2, fa3
	vx_split	a5, a6
	fmv.w.x	fa2, s7
	bnez	a6, .LBB0_51
# %bb.57:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a2)
	flt.s	a7, fa3, fa2
	vx_split	a6, a7
	fmv.w.x	fa2, zero
	bnez	a7, .LBB0_50
# %bb.58:                               #   in Loop: Header=BB0_53 Depth=2
	lw	a7, 256(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi5)(a7)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a7, fa0, fa1
	lui	t0, 258048
	fmv.w.x	fa2, t0
	xor	a7, a7, zero
	snez	t0, a7
	vx_split	a7, t0
	fmv.s	fa0, fa2
	bnez	t0, .LBB0_47
# %bb.59:                               #   in Loop: Header=BB0_53 Depth=2
	lui	t0, 782336
	fmv.w.x	fa0, t0
	j	.LBB0_47
.LBB0_60:                               #   in Loop: Header=BB0_53 Depth=2
	slti	s7, t0, -126
	slli	s4, t0, 23
	vx_split_n	t0, s7
	beqz	s7, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_53 Depth=2
	lui	s7, 309248
	add	s4, s4, s7
	fmv.w.x	fa2, s4
	fmul.s	fa3, fa3, fa2
	lui	s4, 210944
	fmv.w.x	fa2, s4
	fmul.s	fa2, fa3, fa2
	lui	s7, 522240
	j	.LBB0_63
.LBB0_62:                               #   in Loop: Header=BB0_53 Depth=2
	lui	s7, 260096
	add	s4, s4, s7
	fmv.w.x	fa2, s4
	fmul.s	fa2, fa3, fa2
	lui	s7, 522240
.LBB0_63:                               # %join_stub157
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	t0
	j	.LBB0_49
.LBB0_64:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	lw	a1, 232(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, s11, a1
	#NO_APP
	mv	t6, s2
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_66:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s11, s5
	#NO_APP
	csrr	s4, tmask
	lw	s7, 216(sp)                     # 4-byte Folded Reload
	lw	s11, 108(sp)                    # 4-byte Folded Reload
.LBB0_67:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s7)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	sh	a0, 0(s11)
	addi	s11, s11, 32
	addi	s7, s7, 64
	xor	a0, s11, s10
	seqz	a0, a0
	vx_pred_n	a0, s4
	beqz	a0, .LBB0_67
# %bb.68:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	lw	a6, 208(sp)                     # 4-byte Folded Reload
	add	a1, a6, a1
	lw	a4, 200(sp)                     # 4-byte Folded Reload
	slli	a2, a4, 1
	lw	a5, 196(sp)                     # 4-byte Folded Reload
	or	a3, a5, a4
	add	a4, a5, a4
	slli	a5, a5, 1
	slli	a6, a6, 9
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	sub	a0, s2, a0
	lw	a7, 136(sp)                     # 4-byte Folded Reload
	add	a2, a7, a2
	slli	a3, a3, 1
	slli	a4, a4, 1
	slli	a1, a1, 2
	lw	t0, 204(sp)                     # 4-byte Folded Reload
	or	a6, a6, t0
	add	a2, a2, a5
	add	a3, a7, a3
	add	a4, a4, a7
	lw	a5, 132(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	add	a6, a1, a6
	li	a7, -16
	lui	t0, 256
	li	t1, 112
.LBB0_69:                               #   Parent Loop BB0_6 Depth=1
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
	flw	fs4, 56(a6)
	flw	fs5, 8(a5)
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
	fmul.s	ft1, ft1, fs5
	fmul.s	ft3, fs5, ft3
	fmul.s	ft5, fs5, ft5
	fmul.s	ft7, fs5, ft7
	fmul.s	fs1, fs5, ft9
	fmul.s	fa1, fs5, ft10
	fmul.s	fa3, fs5, ft11
	fmul.s	fa5, fs5, fs4
	or	a1, a0, t0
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
	bltu	a7, t1, .LBB0_69
# %bb.70:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	s4, 112(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(s4)
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a7, 120(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a7)
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	t5, 232(sp)                     # 4-byte Folded Reload
	addi	t5, t5, 8
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	slt	a0, t5, a0
	xori	a0, a0, 1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	vx_pred_n	a0, a1
	lw	s11, 192(sp)                    # 4-byte Folded Reload
	lw	t0, 88(sp)                      # 4-byte Folded Reload
	li	t1, 120
	lui	s7, 522240
	beqz	a0, .LBB0_6
# %bb.71:                               # %.loopexit.loopexit
	lw	s0, 20(sp)                      # 4-byte Folded Reload
	lw	s1, 24(sp)                      # 4-byte Folded Reload
	lw	t1, 16(sp)                      # 4-byte Folded Reload
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	lw	t3, 8(sp)                       # 4-byte Folded Reload
	lw	a2, 4(sp)                       # 4-byte Folded Reload
	lw	t0, 64(sp)                      # 4-byte Folded Reload
	j	.LBB0_73
.LBB0_72:
	slli	t0, t4, 7
.LBB0_73:                               # %.loopexit
	slli	a0, a1, 16
	add	a0, t1, a0
	lui	a1, 1
	add	a1, a2, a1
	csrr	a2, tmask
	j	.LBB0_75
.LBB0_74:                               # %join_stub161
                                        #   in Loop: Header=BB0_75 Depth=1
	vx_join	a3
	sltiu	a3, s0, 2032
	addi	s0, s0, 16
	addi	a1, a1, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_77
.LBB0_75:                               # =>This Inner Loop Header: Depth=1
	srli	a5, s0, 7
	andi	a3, s0, 127
	or	a6, a5, s1
	or	a4, a3, t0
	slti	a3, a6, 128
	slti	a7, a4, 128
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_74
# %bb.76:                               #   in Loop: Header=BB0_75 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 9
	add	a5, t3, a5
	flw	fa5, 0(a1)
	flw	fa4, 0(a5)
	add	a6, a0, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_74
.LBB0_77:
	lw	ra, 476(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 480
	ret
.Lfunc_end0:
	.size	attention_transposed, .Lfunc_end0-attention_transposed
                                        # -- End function
	.type	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE6cycles,@object # @_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE6cycles
	.section	.rodata._ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE6cycles,"a",@progbits
	.p2align	2, 0x0
_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE6cycles:
	.byte	1                               # 0x1
	.byte	3                               # 0x3
	.byte	5                               # 0x5
	.byte	7                               # 0x7
	.byte	11                              # 0xb
	.byte	15                              # 0xf
	.zero	26
	.word	6                               # 0x6
	.word	32                              # 0x20
	.size	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE6cycles, 40

	.type	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE5pairs,@object # @_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE5pairs
	.section	.rodata._ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE5pairs,"a",@progbits
	.p2align	2, 0x0
_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE5pairs:
	.half	513                             # 0x201
	.half	1026                            # 0x402
	.half	1539                            # 0x603
	.half	2052                            # 0x804
	.half	2565                            # 0xa05
	.half	3078                            # 0xc06
	.half	3591                            # 0xe07
	.half	1098                            # 0x44a
	.half	1611                            # 0x64b
	.half	2124                            # 0x84c
	.half	2637                            # 0xa4d
	.half	3150                            # 0xc4e
	.half	3663                            # 0xe4f
	.half	1683                            # 0x693
	.half	2196                            # 0x894
	.half	2709                            # 0xa95
	.half	3222                            # 0xc96
	.half	3735                            # 0xe97
	.half	2268                            # 0x8dc
	.half	2781                            # 0xadd
	.half	3294                            # 0xcde
	.half	3807                            # 0xedf
	.half	2853                            # 0xb25
	.half	3366                            # 0xd26
	.half	3879                            # 0xf27
	.half	3438                            # 0xd6e
	.half	3951                            # 0xf6f
	.half	4023                            # 0xfb7
	.word	28                              # 0x1c
	.size	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE5pairs, 60

	.globl	__vx_kentry_attention_transposed
	.type	__vx_kentry_attention_transposed,@function
.set __vx_kentry_attention_transposed, attention_transposed
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym attention_transposed
