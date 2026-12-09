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
	sw	a0, 300(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 16(a0)
	lw	t2, 24(a0)
	sw	a1, 296(sp)
	sw	a2, 292(sp)
	sw	a3, 288(sp)
	sw	t2, 284(sp)
	#APP
	csrr	s0, 3286
	#NO_APP
	sw	s0, 280(sp)
	#APP
	csrr	a3, 3287
	#NO_APP
	sw	a3, 276(sp)
	#APP
	csrr	t5, 3288
	#NO_APP
	sw	t5, 272(sp)
	#APP
	csrr	s1, 3283
	#NO_APP
	#APP
	csrr	a2, 3295
	#NO_APP
	li	a4, 2047
	slli	a0, s1, 2
	sub	a5, a4, s1
	add	a4, a2, a0
	srli	a5, a5, 4
	add	a6, a0, a2
	slli	a5, a5, 6
	add	a5, a5, a6
	addi	a5, a5, 64
	csrr	a6, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	addi	a4, a4, 64
	xor	a7, a4, a5
	seqz	a7, a7
	vx_pred_n	a7, a6
	beqz	a7, .LBB0_1
# %bb.2:
	#APP
	csrr	t0, 3280
	#NO_APP
	#APP
	csrr	t1, 3282
	#NO_APP
	add	a7, a2, a0
	lui	a4, 2
	lui	a6, 1046528
	add	t4, a7, a4
	addi	a5, a4, 64
	add	t3, a2, a5
	add	a5, t3, a0
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	sw	t4, 248(sp)                     # 4-byte Folded Spill
	sw	a6, 0(t4)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	sw	a5, 208(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	slli	s10, s0, 4
	addi	a6, s10, 16
	blez	a6, .LBB0_110
# %bb.3:
	sw	t3, 12(sp)                      # 4-byte Folded Spill
	sw	t2, 16(sp)                      # 4-byte Folded Spill
	sw	a7, 20(sp)                      # 4-byte Folded Spill
	sw	zero, 68(sp)                    # 4-byte Folded Spill
	slti	a7, a6, 256
	li	t2, 256
	slli	a4, a3, 8
	lui	a5, 3
	srli	t4, s0, 28
	sw	t5, 268(sp)                     # 4-byte Folded Spill
	srli	t5, a3, 24
	sw	a3, 8(sp)                       # 4-byte Folded Spill
	sw	a1, 264(sp)                     # 4-byte Folded Spill
	slli	t6, a3, 16
	slli	s0, s0, 12
	slli	t3, s1, 5
	mv	a3, s1
	lui	s1, 797408
	czero.nez	t2, t2, a7
	czero.eqz	a6, a6, a7
	add	t4, t5, t4
	add	t6, t6, s0
	add	a7, a2, t3
	addi	t5, a5, -1916
	addi	s0, a5, -1912
	addi	s2, a5, -1908
	addi	s3, a5, -1904
	addi	s4, a5, -1900
	addi	s5, a5, -1896
	addi	s6, a5, -1892
	addi	s7, a5, -1280
	addi	s8, a5, -1276
	addi	s9, a5, -1272
	mv	a1, s10
	addi	s10, a5, -1268
	addi	s11, a5, -1264
	addi	ra, a5, -1260
	fmv.w.x	fa6, s1
	addi	s1, a5, -1256
	or	a6, a6, t2
	sw	a6, 204(sp)                     # 4-byte Folded Spill
	addi	a6, a5, -1252
	add	t5, a7, t5
	sw	t5, 88(sp)                      # 4-byte Folded Spill
	add	s0, a7, s0
	sw	s0, 60(sp)                      # 4-byte Folded Spill
	add	s2, a7, s2
	sw	s2, 56(sp)                      # 4-byte Folded Spill
	add	s3, a7, s3
	sw	s3, 52(sp)                      # 4-byte Folded Spill
	add	s4, a7, s4
	sw	s4, 48(sp)                      # 4-byte Folded Spill
	add	s5, a7, s5
	sw	s5, 44(sp)                      # 4-byte Folded Spill
	add	s6, a7, s6
	sw	s6, 40(sp)                      # 4-byte Folded Spill
	lui	s6, 1046528
	add	s7, a7, s7
	sw	s7, 200(sp)                     # 4-byte Folded Spill
	add	s8, a7, s8
	sw	s8, 196(sp)                     # 4-byte Folded Spill
	add	s9, a7, s9
	sw	s9, 192(sp)                     # 4-byte Folded Spill
	add	s10, a7, s10
	sw	s10, 188(sp)                    # 4-byte Folded Spill
	add	s11, a7, s11
	sw	s11, 184(sp)                    # 4-byte Folded Spill
	add	ra, a7, ra
	sw	ra, 180(sp)                     # 4-byte Folded Spill
	add	s1, a7, s1
	sw	s1, 176(sp)                     # 4-byte Folded Spill
	add	a6, a7, a6
	sw	a6, 172(sp)                     # 4-byte Folded Spill
	add	a7, a4, a1
	sw	a4, 96(sp)                      # 4-byte Folded Spill
	sltu	a6, a7, a4
	add	a6, t4, a6
	slli	t2, a3, 3
	andi	t4, t2, 96
	addi	t2, a5, -1920
	add	t2, a2, t2
	slli	t5, t4, 2
	add	t5, t2, t5
	sw	t5, 168(sp)                     # 4-byte Folded Spill
	add	t2, t2, t3
	sw	t2, 36(sp)                      # 4-byte Folded Spill
	slli	t2, a3, 1
	add	t2, t2, a2
	add	t3, a2, a0
	addi	t5, a5, -768
	add	s3, t3, t5
	addi	t5, a5, -448
	add	t5, t3, t5
	sw	t5, 164(sp)                     # 4-byte Folded Spill
	addi	t5, a5, -1408
	add	s5, t3, t5
	srli	t3, a3, 3
	slli	s0, t3, 2
	add	s0, s0, a2
	add	t2, t2, t5
	add	t5, s0, t5
	sw	t5, 156(sp)                     # 4-byte Folded Spill
	lui	a4, 2
	addi	a4, a4, 128
	add	s2, a2, a4
	slli	a4, a3, 28
	srli	a4, a4, 30
	addi	t5, a5, -1344
	add	s1, a2, t5
	slli	t4, t4, 1
	add	t4, a2, t4
	slli	t5, a4, 11
	add	s0, t5, a2
	sltiu	t5, a7, 2033
	czero.nez	a6, t5, a6
	addi	a5, a5, -704
	add	a5, t4, a5
	sw	a5, 144(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 10
	or	a4, t6, a4
	lw	t4, 264(sp)                     # 4-byte Folded Reload
	add	t6, t6, t4
	andi	a5, t6, 3
	seqz	a5, a5
	and	a2, a6, a5
	sw	a2, 140(sp)                     # 4-byte Folded Spill
	lw	a2, 268(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 7
	sw	a2, 64(sp)                      # 4-byte Folded Spill
	add	a4, t4, a4
	andi	s10, t4, 3
	fmv.w.x	fa7, zero
	fmv.w.x	ft8, s6
	add	t3, t3, a1
	mv	a5, a1
	sw	t3, 136(sp)                     # 4-byte Folded Spill
	li	a1, 127
	sub	a1, a1, a3
	lui	a2, 524288
	addi	a2, a2, 1
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	lui	a2, 782336
	fmv.w.x	ft9, a2
	lui	s9, 258048
	fmv.w.x	ft10, s9
	lui	a6, 32769
	addi	a6, a6, -1
	lui	a2, 208896
	addi	s8, a2, 1
	lui	a2, 8
	addi	a2, a2, -512
	sw	a2, 216(sp)                     # 4-byte Folded Spill
	li	a2, 31
	slli	a2, a2, 10
	sw	a2, 212(sp)                     # 4-byte Folded Spill
	li	a2, 1
	slli	ra, a2, 11
	andi	a2, a3, 12
	sw	a2, 120(sp)                     # 4-byte Folded Spill
	or	a2, a7, a2
	sw	a2, 80(sp)                      # 4-byte Folded Spill
	srli	a1, a1, 4
	sw	s1, 148(sp)                     # 4-byte Folded Spill
	add	a0, s1, a0
	sw	a0, 240(sp)                     # 4-byte Folded Spill
	slli	a0, a1, 5
	add	a0, t2, a0
	addi	a2, t2, 704
	sw	a2, 116(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 6
	addi	a2, s0, 1024
	sw	a2, 112(sp)                     # 4-byte Folded Spill
	lui	s0, 782336
	add	a1, s5, a1
	addi	s1, a1, 192
	addi	s11, a0, 736
	addi	a0, t0, 256
	#APP
	csrr	a1, 3281
	#NO_APP
	sw	a1, 236(sp)                     # 4-byte Folded Spill
	andi	a1, a3, 7
	sw	a1, 108(sp)                     # 4-byte Folded Spill
	sw	a3, 24(sp)                      # 4-byte Folded Spill
	sw	a5, 4(sp)                       # 4-byte Folded Spill
	or	a1, a3, a5
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	lui	t5, 4096
	li	t6, 120
	sw	a0, 264(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 4
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	addi	a0, s5, 128
	sw	a0, 232(sp)                     # 4-byte Folded Spill
	sw	a4, 84(sp)                      # 4-byte Folded Spill
	addi	a0, a4, 520
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	lw	s4, 68(sp)                      # 4-byte Folded Reload
	sw	s3, 244(sp)                     # 4-byte Folded Spill
	sw	s5, 160(sp)                     # 4-byte Folded Spill
	sw	s2, 152(sp)                     # 4-byte Folded Spill
	sw	a6, 132(sp)                     # 4-byte Folded Spill
	sw	s8, 128(sp)                     # 4-byte Folded Spill
	sw	ra, 124(sp)                     # 4-byte Folded Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_12 Depth 2
                                        #     Child Loop BB0_8 Depth 2
                                        #     Child Loop BB0_76 Depth 2
                                        #     Child Loop BB0_99 Depth 2
                                        #     Child Loop BB0_107 Depth 2
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	add	a0, s4, a0
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	lw	a2, 264(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a2, a1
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
	li	t6, 120
	lui	t5, 4096
.LBB0_6:                                #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 264(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, t1
	#NO_APP
	#APP
	csrr	a5, tid
	#NO_APP
	#APP
	csrr	a3, ng
	#NO_APP
	srli	a7, a5, 1
	andi	a0, a5, 1
	slli	a1, a7, 8
	lw	a2, 140(sp)                     # 4-byte Folded Reload
	sw	a7, 252(sp)                     # 4-byte Folded Spill
	sw	s4, 256(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_9
# %bb.7:                                #   in Loop: Header=BB0_4 Depth=1
	sub	a2, s2, a3
	slli	a3, a0, 2
	or	a1, a1, a3
	lw	a3, 76(sp)                      # 4-byte Folded Reload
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
.LBB0_8:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -520(a3)
	flw	fs9, -512(a3)
	flw	fs10, -8(a3)
	flw	fs11, 0(a3)
	or	a1, a2, t5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a4, t6, .LBB0_8
	j	.LBB0_40
.LBB0_9:                                #   in Loop: Header=BB0_4 Depth=1
	li	s7, 120
	lui	s4, 4096
	lw	a4, 80(sp)                      # 4-byte Folded Reload
	add	a4, a4, a7
	sub	a3, s2, a3
	slli	t2, a0, 2
	fmv.w.x	ft0, zero
	li	a7, -8
	or	s2, a1, t2
	addi	t6, a4, 2
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	add	s2, a1, s2
	slt	s3, a4, ra
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
	j	.LBB0_12
.LBB0_10:                               # %join_stub242
                                        #   in Loop: Header=BB0_12 Depth=2
	vx_join	t5
	or	a1, t4, t3
	fmv.w.x	fs11, a1
.LBB0_11:                               # %join_stub243
                                        #   in Loop: Header=BB0_12 Depth=2
	vx_join	t2
	add	a1, a3, a2
	or	a1, a1, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	addi	a7, a7, 8
	addi	a2, a2, 16
	bgeu	a7, s7, .LBB0_39
.LBB0_12:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t2, 0
	vx_split_n	a4, s3
	add	a1, s2, a2
	beqz	s3, .LBB0_15
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=2
	beqz	s10, .LBB0_18
# %bb.14:                               #   in Loop: Header=BB0_12 Depth=2
	lhu	t2, 0(a1)
.LBB0_15:                               #   in Loop: Header=BB0_12 Depth=2
	li	t3, 0
	vx_split_n	t4, s3
	beqz	s3, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_12 Depth=2
	lh	t3, 2(a1)
	slli	t3, t3, 16
.LBB0_17:                               # %join_stub
                                        #   in Loop: Header=BB0_12 Depth=2
	vx_join	t4
	or	t2, t3, t2
	fmv.w.x	fs8, t2
	j	.LBB0_19
.LBB0_18:                               #   in Loop: Header=BB0_12 Depth=2
	flw	fs8, 0(a1)
.LBB0_19:                               # %join_stub246
                                        #   in Loop: Header=BB0_12 Depth=2
	vx_join	a4
	li	t2, 0
	vx_split_n	a4, s3
	beqz	s3, .LBB0_22
# %bb.20:                               #   in Loop: Header=BB0_12 Depth=2
	beqz	s10, .LBB0_25
# %bb.21:                               #   in Loop: Header=BB0_12 Depth=2
	lhu	t2, 8(a1)
.LBB0_22:                               #   in Loop: Header=BB0_12 Depth=2
	li	t3, 0
	vx_split_n	t4, s3
	beqz	s3, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_12 Depth=2
	lh	t3, 10(a1)
	slli	t3, t3, 16
.LBB0_24:                               # %join_stub240
                                        #   in Loop: Header=BB0_12 Depth=2
	vx_join	t4
	or	t2, t3, t2
	fmv.w.x	fs9, t2
	j	.LBB0_26
.LBB0_25:                               #   in Loop: Header=BB0_12 Depth=2
	flw	fs9, 8(a1)
.LBB0_26:                               # %join_stub245
                                        #   in Loop: Header=BB0_12 Depth=2
	vx_join	a4
	li	t3, 0
	slt	a4, t6, ra
	vx_split_n	t2, a4
	beqz	a4, .LBB0_29
# %bb.27:                               #   in Loop: Header=BB0_12 Depth=2
	beqz	s10, .LBB0_32
# %bb.28:                               #   in Loop: Header=BB0_12 Depth=2
	lhu	t3, 512(a1)
.LBB0_29:                               #   in Loop: Header=BB0_12 Depth=2
	li	t4, 0
	vx_split_n	t5, a4
	beqz	a4, .LBB0_31
# %bb.30:                               #   in Loop: Header=BB0_12 Depth=2
	lh	t4, 514(a1)
	slli	t4, t4, 16
.LBB0_31:                               # %join_stub241
                                        #   in Loop: Header=BB0_12 Depth=2
	vx_join	t5
	or	t3, t4, t3
	fmv.w.x	fs10, t3
	j	.LBB0_33
.LBB0_32:                               #   in Loop: Header=BB0_12 Depth=2
	flw	fs10, 512(a1)
.LBB0_33:                               # %join_stub244
                                        #   in Loop: Header=BB0_12 Depth=2
	vx_join	t2
	li	t3, 0
	vx_split_n	t2, a4
	beqz	a4, .LBB0_36
# %bb.34:                               #   in Loop: Header=BB0_12 Depth=2
	beqz	s10, .LBB0_38
# %bb.35:                               #   in Loop: Header=BB0_12 Depth=2
	lhu	t3, 520(a1)
.LBB0_36:                               #   in Loop: Header=BB0_12 Depth=2
	li	t4, 0
	vx_split_n	t5, a4
	beqz	a4, .LBB0_10
# %bb.37:                               #   in Loop: Header=BB0_12 Depth=2
	lh	t4, 522(a1)
	slli	t4, t4, 16
	j	.LBB0_10
.LBB0_38:                               #   in Loop: Header=BB0_12 Depth=2
	flw	fs11, 520(a1)
	j	.LBB0_11
.LBB0_39:                               # %.loopexit.loopexit220
                                        #   in Loop: Header=BB0_4 Depth=1
	lw	s4, 256(sp)                     # 4-byte Folded Reload
	lw	a7, 252(sp)                     # 4-byte Folded Reload
.LBB0_40:                               # %.loopexit
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a1, a7, 5
	slli	a2, a0, 2
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	add	a1, a0, a1
	sw	a2, 228(sp)                     # 4-byte Folded Spill
	add	a1, a1, a2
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
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	slt	a1, a2, s4
	vx_split	a0, a1
.Lpcrel_hi0:
	auipc	t6, %pcrel_hi(.LCPI0_0)
	fmv.s	fa5, ft8
	bnez	a1, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa4
.LBB0_42:                               # %join_stub271
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a5, a5, 1
	slli	a7, a7, 3
	sw	a7, 224(sp)                     # 4-byte Folded Spill
	andi	a5, a5, 2
	sw	a5, 220(sp)                     # 4-byte Folded Spill
	vx_join	a0
	slt	a1, s4, a2
	vx_split_n	a0, a1
	fmv.s	fa3, ft8
	beqz	a1, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa4, fa3
.LBB0_44:                               # %join_stub270
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	addi	a0, s4, 2
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.s	fa4, ft8
	bnez	a1, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_46:                               # %join_stub269
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, s4, 3
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.s	fa5, ft8
	bnez	a1, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa2
.LBB0_48:                               # %join_stub268
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s4, 4
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.s	fa4, ft8
	bnez	a1, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_50:                               # %join_stub267
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s4, 5
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.s	fa5, ft8
	bnez	a1, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa5, fa5, fa2
.LBB0_52:                               # %join_stub266
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s4, 6
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.s	fa4, ft8
	bnez	a1, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa2
.LBB0_54:                               # %join_stub265
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, s4, 7
	slt	a1, a2, a0
	vx_split	a0, a1
	fmv.s	fa3, ft8
	bnez	a1, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa3, fa3, fa2
.LBB0_56:                               # %join_stub264
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa5, fa4
	vx_join	a0
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 268(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 260(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a1, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	s2, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	a5, %pcrel_hi(.LCPI0_5)
	fsw	fa5, 0(s5)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a2, 248(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa4, 0(s5)
.Lpcrel_hi6:
	auipc	s3, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	a0, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	a3, %pcrel_hi(.LCPI0_8)
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(s5)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fa5, 0(a2)
	flw	fa4, 0(s5)
.Lpcrel_hi9:
	auipc	s7, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	a2, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	ra, %pcrel_hi(.LCPI0_11)
	fsub.s	fa4, fa5, fa4
	fle.s	a4, fa6, fa4
	fle.s	t2, fa4, fa7
	and	t2, a4, t2
	vx_split_n	a4, t2
	lui	a6, 260096
	fmv.w.x	fa5, a6
	beqz	t2, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(a1)
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(s2)
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(s3)
	fmadd.s	fa3, fa4, fa3, ft9
	fcvt.w.s	t2, fa3, rtz
	fcvt.s.w	fa3, t2
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(a0)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi8)(a3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(s7)
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(ra)
	fmadd.s	fa3, fa4, fa3, fa0
	slli	t2, t2, 23
	add	t2, t2, a6
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, ft10
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	fmv.w.x	fa3, t2
	fmul.s	fa4, fa4, fa3
	j	.LBB0_73
.LBB0_58:                               #   in Loop: Header=BB0_4 Depth=1
	feq.s	t2, fa4, fa4
	xori	t3, t2, 1
	vx_split	t2, t3
	bnez	t3, .LBB0_72
# %bb.59:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a7, 268(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a7)
	lui	a7, 522240
	fmv.w.x	fa3, a7
	flt.s	t3, fa2, fa4
	vx_split	t4, t3
	bnez	t3, .LBB0_71
# %bb.60:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a7, 260(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a7)
	flt.s	t3, fa4, fa3
	vx_split	t5, t3
	fmv.w.x	fa3, zero
	bnez	t3, .LBB0_70
# %bb.61:                               #   in Loop: Header=BB0_4 Depth=1
	mv	s8, s4
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(a1)
	fmul.s	fa3, fa4, fa3
	fmv.w.x	fa2, zero
	fle.s	t3, fa2, fa3
	xor	t3, t3, zero
	snez	t3, t3
	vx_split	s0, t3
	fmv.s	fa2, ft10
	bnez	t3, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_4 Depth=1
	fmv.s	fa2, ft9
.LBB0_63:                               #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa3, fa3, fa2
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(s2)
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(s3)
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(a0)
	fcvt.w.s	s4, fa3, rtz
	fcvt.s.w	fa3, s4
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(a3)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(s7)
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	fa0, fa4, ft0, fa0
	fmadd.s	fa2, fa4, fa0, fa2
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(ra)
	vx_join	s0
	slti	t3, s4, 128
	xori	t3, t3, 1
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, ft10
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	vx_split_n	s0, t3
	beqz	t3, .LBB0_65
# %bb.64:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a7, 520192
	fmv.w.x	fa3, a7
	fmul.s	fa4, fa4, fa3
	fadd.s	fa3, fa4, fa4
	mv	s4, s8
	j	.LBB0_69
.LBB0_65:                               #   in Loop: Header=BB0_4 Depth=1
	slti	s5, s4, -126
	slli	s4, s4, 23
	vx_split_n	t3, s5
	beqz	s5, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a7, 309248
	add	s4, s4, a7
	fmv.w.x	fa3, s4
	fmul.s	fa4, fa4, fa3
	lui	a7, 210944
	fmv.w.x	fa3, a7
	fmul.s	fa3, fa4, fa3
	j	.LBB0_68
.LBB0_67:                               #   in Loop: Header=BB0_4 Depth=1
	add	s4, s4, a6
	fmv.w.x	fa3, s4
	fmul.s	fa3, fa4, fa3
.LBB0_68:                               # %join_stub247
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t3
	mv	s4, s8
.LBB0_69:                               # %join_stub248
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	s0
	lui	s0, 782336
.LBB0_70:                               # %join_stub249
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t5
.LBB0_71:                               # %join_stub250
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t4
	fmv.s	fa4, fa3
.LBB0_72:                               # %join_stub251
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	t2
.LBB0_73:                               # %join_stub263
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a4
	lw	a4, 240(sp)                     # 4-byte Folded Reload
	fsw	fa4, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a4, 108(sp)                     # 4-byte Folded Reload
	or	a4, s4, a4
	csrr	s5, tmask
	lw	t5, 136(sp)                     # 4-byte Folded Reload
	lw	t2, 156(sp)                     # 4-byte Folded Reload
	lw	s4, 232(sp)                     # 4-byte Folded Reload
	j	.LBB0_76
.LBB0_74:                               #   in Loop: Header=BB0_76 Depth=2
	fmv.w.x	fa3, s0
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a1)
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(s2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(s3)
	fmadd.s	fa3, fa4, fa2, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(a0)
	fcvt.w.s	a7, fa3, rtz
	fcvt.s.w	fa3, a7
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(a3)
	fmadd.s	fa4, fa3, fa0, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(s7)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	fa2, fa4, fa2, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi11)(ra)
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa0
	fmadd.s	fa3, fa4, fa3, ft0
	fmv.w.x	fa2, s9
	slli	a7, a7, 23
	add	a7, a7, a6
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	fmv.w.x	fa3, a7
	fmul.s	fa4, fa4, fa3
.LBB0_75:                               # %join_stub261
                                        #   in Loop: Header=BB0_76 Depth=2
	vx_join	t4
	fsw	fa4, 0(s4)
	addi	s4, s4, 64
	addi	t2, t2, 8
	addi	t5, t5, 2
	xor	a7, s4, s1
	seqz	a7, a7
	vx_pred_n	a7, s5
	bnez	a7, .LBB0_94
.LBB0_76:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	t4, t5, a4
	vx_split	t3, t4
	fmv.w.x	fa4, s6
	bnez	t4, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_76 Depth=2
	flw	fa4, -640(s4)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(t6)
	fmul.s	fa4, fa4, fa3
.LBB0_78:                               # %join_stub262
                                        #   in Loop: Header=BB0_76 Depth=2
	vx_join	t3
	flw	fa3, 0(t2)
	fsub.s	fa4, fa4, fa3
	fmv.w.x	fa3, zero
	fle.s	t3, fa6, fa4
	fle.s	t4, fa4, fa3
	and	t3, t3, t4
	vx_split	t4, t3
	bnez	t3, .LBB0_74
# %bb.79:                               #   in Loop: Header=BB0_76 Depth=2
	feq.s	t3, fa4, fa4
	xori	t3, t3, 1
	vx_split	s8, t3
	bnez	t3, .LBB0_93
# %bb.80:                               #   in Loop: Header=BB0_76 Depth=2
	lui	a6, 258048
	lw	a7, 268(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a7)
	flt.s	t3, fa2, fa4
	vx_split	s9, t3
	lui	a7, 522240
	fmv.w.x	fa2, a7
	bnez	t3, .LBB0_92
# %bb.81:                               #   in Loop: Header=BB0_76 Depth=2
	lui	a7, 782336
	lw	t3, 260(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(t3)
	flt.s	t3, fa4, fa2
	vx_split	s0, t3
	bnez	t3, .LBB0_91
# %bb.82:                               #   in Loop: Header=BB0_76 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(a1)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	t3, fa1, fa2
	fmv.w.x	fa3, a6
	xor	t3, t3, zero
	snez	t3, t3
	vx_split	s6, t3
	fmv.s	fa1, fa3
	bnez	t3, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_76 Depth=2
	fmv.w.x	fa1, a7
.LBB0_84:                               #   in Loop: Header=BB0_76 Depth=2
	fadd.s	fa2, fa2, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(s2)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(a5)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(s3)
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(a0)
	fcvt.w.s	t3, fa2, rtz
	fcvt.s.w	fa2, t3
	fmadd.s	fa4, fa2, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(a3)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(s7)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(a2)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(ra)
	vx_join	s6
	slti	s6, t3, 128
	xori	a7, s6, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	vx_split_n	s6, a7
	beqz	a7, .LBB0_86
# %bb.85:                               #   in Loop: Header=BB0_76 Depth=2
	lui	a6, 520192
	fmv.w.x	fa3, a6
	fmul.s	fa4, fa4, fa3
	fadd.s	fa3, fa4, fa4
	j	.LBB0_90
.LBB0_86:                               #   in Loop: Header=BB0_76 Depth=2
	slti	a7, t3, -126
	slli	t3, t3, 23
	vx_split_n	a6, a7
	sw	a6, 72(sp)                      # 4-byte Folded Spill
	beqz	a7, .LBB0_88
# %bb.87:                               #   in Loop: Header=BB0_76 Depth=2
	lui	a6, 309248
	add	t3, t3, a6
	fmv.w.x	fa3, t3
	fmul.s	fa4, fa4, fa3
	lui	a6, 210944
	fmv.w.x	fa3, a6
	fmul.s	fa3, fa4, fa3
	j	.LBB0_89
.LBB0_88:                               #   in Loop: Header=BB0_76 Depth=2
	lui	a6, 260096
	add	t3, t3, a6
	fmv.w.x	fa3, t3
	fmul.s	fa3, fa4, fa3
.LBB0_89:                               # %join_stub252
                                        #   in Loop: Header=BB0_76 Depth=2
	lw	a6, 72(sp)                      # 4-byte Folded Reload
	vx_join	a6
.LBB0_90:                               # %join_stub253
                                        #   in Loop: Header=BB0_76 Depth=2
	vx_join	s6
	lui	s6, 1046528
.LBB0_91:                               # %join_stub254
                                        #   in Loop: Header=BB0_76 Depth=2
	vx_join	s0
	fmv.s	fa2, fa3
	lui	s0, 782336
.LBB0_92:                               # %join_stub255
                                        #   in Loop: Header=BB0_76 Depth=2
	vx_join	s9
	fmv.s	fa4, fa2
	lui	s9, 258048
	lui	a6, 260096
.LBB0_93:                               # %join_stub256
                                        #   in Loop: Header=BB0_76 Depth=2
	vx_join	s8
	j	.LBB0_75
.LBB0_94:                               #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	s7, 152(sp)                     # 4-byte Folded Reload
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	lw	s4, 256(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_96
# %bb.95:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	add	a0, s4, a0
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	lw	a2, 264(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a2, a1
	#NO_APP
	mv	t6, s7
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_96:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 264(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, t1
	#NO_APP
	csrr	a0, tmask
	lw	a1, 232(sp)                     # 4-byte Folded Reload
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	lw	s5, 160(sp)                     # 4-byte Folded Reload
	lw	a6, 132(sp)                     # 4-byte Folded Reload
	lw	s8, 128(sp)                     # 4-byte Folded Reload
	lw	ra, 124(sp)                     # 4-byte Folded Reload
	lui	t5, 4096
	li	t6, 120
	lui	s2, 817152
	j	.LBB0_99
.LBB0_97:                               #   in Loop: Header=BB0_99 Depth=2
	slli	a5, t2, 18
	srli	a5, a5, 31
	add	t2, t2, a6
	add	a5, t2, a5
	srli	a5, a5, 13
	or	a3, a5, a3
.LBB0_98:                               # %join_stub260
                                        #   in Loop: Header=BB0_99 Depth=2
	vx_join	a4
	sh	a3, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a3, a2, s11
	seqz	a3, a3
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_106
.LBB0_99:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a3, 0(a1)
	slli	a4, a3, 1
	srli	a3, a3, 31
	srli	t2, a4, 1
	slli	a3, a3, 15
	add	a4, t2, s2
	srli	a4, a4, 24
	sltiu	a5, a4, 15
	vx_split	a4, a5
	bnez	a5, .LBB0_97
# %bb.100:                              #   in Loop: Header=BB0_99 Depth=2
	sltu	a7, t2, s8
	vx_split	a5, a7
	bnez	a7, .LBB0_105
# %bb.101:                              #   in Loop: Header=BB0_99 Depth=2
	srli	t3, t2, 23
	sltiu	t4, t3, 113
	vx_split_n	a7, t4
	beqz	t4, .LBB0_103
# %bb.102:                              #   in Loop: Header=BB0_99 Depth=2
	li	t4, 126
	sub	t4, t4, t3
	slli	t2, t2, 9
	li	s3, 125
	sub	t3, s3, t3
	srli	t2, t2, 9
	li	s3, -1
	sll	t3, s3, t3
	lui	s3, 2048
	or	t2, t2, s3
	not	t3, t3
	add	t3, t2, t3
	srl	t2, t2, t4
	andi	t2, t2, 1
	add	t2, t3, t2
	srl	t2, t2, t4
	or	a3, t2, a3
	j	.LBB0_104
.LBB0_103:                              #   in Loop: Header=BB0_99 Depth=2
	lui	t3, 522240
	sltu	t3, t3, t2
	slli	t2, t2, 10
	srli	t2, t2, 23
	lw	t4, 216(sp)                     # 4-byte Folded Reload
	or	t2, t2, t4
	czero.eqz	t2, t2, t3
	lw	t4, 212(sp)                     # 4-byte Folded Reload
	czero.nez	t3, t4, t3
	or	a3, t3, a3
	or	a3, t2, a3
.LBB0_104:                              # %join_stub257
                                        #   in Loop: Header=BB0_99 Depth=2
	vx_join	a7
.LBB0_105:                              # %join_stub258
                                        #   in Loop: Header=BB0_99 Depth=2
	vx_join	a5
	j	.LBB0_98
.LBB0_106:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a0, 120(sp)                     # 4-byte Folded Reload
	lw	a5, 252(sp)                     # 4-byte Folded Reload
	add	a0, a5, a0
	lw	a3, 220(sp)                     # 4-byte Folded Reload
	slli	a1, a3, 1
	lw	a4, 224(sp)                     # 4-byte Folded Reload
	or	a2, a4, a3
	add	a3, a4, a3
	slli	a4, a4, 1
	slli	a5, a5, 9
	lw	t3, 144(sp)                     # 4-byte Folded Reload
	add	a1, t3, a1
	slli	a2, a2, 1
	slli	a3, a3, 1
	lw	a7, 228(sp)                     # 4-byte Folded Reload
	or	a5, a5, a7
	#APP
	csrr	a7, ng
	#NO_APP
	slli	t2, a0, 2
	add	a0, a1, a4
	add	a2, t3, a2
	add	a3, a3, t3
	lw	a4, 148(sp)                     # 4-byte Folded Reload
	add	a4, a4, t2
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	add	a5, a1, a5
	mv	s2, s7
	sub	a7, s7, a7
	li	t2, -16
	lui	t3, 256
	li	t4, 112
.LBB0_107:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, 0(a0)
	flw	fa5, 0(a4)
	flw	fa4, -1024(a5)
	flw	fa3, -1016(a5)
	flw	fa2, -1008(a5)
	flw	fa1, -1000(a5)
	flw	ft1, 0(a5)
	flw	ft3, 8(a5)
	flw	ft5, 16(a5)
	flw	ft7, 24(a5)
	flw	fa0, -992(a5)
	flw	ft11, -984(a5)
	flw	fs1, -976(a5)
	flw	fs2, -968(a5)
	flw	fs3, 32(a5)
	flw	fs4, 40(a5)
	flw	fs5, 48(a5)
	flw	fs6, 56(a5)
	flw	fs7, 8(a4)
	flw	fs9, 8(a2)
	fmul.s	ft0, fa4, fa5
	fmul.s	ft2, fa5, fa3
	fmul.s	ft4, fa5, fa2
	fmul.s	ft6, fa5, fa1
	fmul.s	fs0, fa5, fa0
	fmul.s	fa0, fa5, ft11
	fmul.s	fa2, fa5, fs1
	fmul.s	fa4, fa5, fs2
	flw	fs10, 32(a3)
	flw	fs11, 40(a3)
	fmul.s	ft1, ft1, fs7
	fmul.s	ft3, fs7, ft3
	fmul.s	ft5, fs7, ft5
	fmul.s	ft7, fs7, ft7
	fmul.s	fs1, fs7, fs3
	fmul.s	fa1, fs7, fs4
	fmul.s	fa3, fs7, fs5
	fmul.s	fa5, fs7, fs6
	or	a1, a7, t3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	fsw	ft0, -1024(a5)
	fsw	ft2, -1016(a5)
	fsw	ft4, -1008(a5)
	fsw	ft6, -1000(a5)
	fsw	ft1, 0(a5)
	fsw	ft3, 8(a5)
	fsw	ft5, 16(a5)
	fsw	ft7, 24(a5)
	fsw	fs0, -992(a5)
	fsw	fa0, -984(a5)
	fsw	fa2, -976(a5)
	fsw	fa4, -968(a5)
	fsw	fs1, 32(a5)
	fsw	fa1, 40(a5)
	fsw	fa3, 48(a5)
	fsw	fa5, 56(a5)
	addi	t2, t2, 16
	addi	a7, a7, 256
	addi	a5, a5, 64
	bltu	t2, t4, .LBB0_107
# %bb.108:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a1, 208(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	s3, 244(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(s3)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 164(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fa5, 0(s5)
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	addi	s4, s4, 8
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	slt	a0, s4, a0
	xori	a0, a0, 1
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	vx_pred_n	a0, a1
	beqz	a0, .LBB0_4
# %bb.109:                              # %.loopexit18.loopexit
	lw	s1, 24(sp)                      # 4-byte Folded Reload
	lw	a7, 20(sp)                      # 4-byte Folded Reload
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	lw	t3, 12(sp)                      # 4-byte Folded Reload
	lw	a3, 8(sp)                       # 4-byte Folded Reload
	lw	s10, 4(sp)                      # 4-byte Folded Reload
	lw	t0, 64(sp)                      # 4-byte Folded Reload
	j	.LBB0_111
.LBB0_110:
	slli	t0, t5, 7
.LBB0_111:                              # %.loopexit18
	slli	a0, a3, 17
	add	a0, t2, a0
	csrr	a1, tmask
	j	.LBB0_113
.LBB0_112:                              # %join_stub259
                                        #   in Loop: Header=BB0_113 Depth=1
	vx_join	a2
	sltiu	a2, s1, 2032
	addi	s1, s1, 16
	addi	a7, a7, 64
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_115
.LBB0_113:                              # =>This Inner Loop Header: Depth=1
	srli	a4, s1, 7
	andi	a2, s1, 127
	or	a5, a4, s10
	or	a3, a2, t0
	slti	a2, a5, 256
	slti	a6, a3, 128
	and	a6, a2, a6
	vx_split_n	a2, a6
	beqz	a6, .LBB0_112
# %bb.114:                              #   in Loop: Header=BB0_113 Depth=1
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
	j	.LBB0_112
.LBB0_115:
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
