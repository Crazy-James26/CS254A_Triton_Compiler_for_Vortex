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
	addi	sp, sp, -528
	sw	ra, 524(sp)                     # 4-byte Folded Spill
	sw	a0, 348(sp)
	lw	a1, 0(a0)
	lw	t1, 8(a0)
	lw	t3, 16(a0)
	lw	t0, 24(a0)
	sw	a1, 344(sp)
	sw	t1, 340(sp)
	sw	t3, 336(sp)
	sw	t0, 332(sp)
	#APP
	csrr	t4, 3286
	#NO_APP
	sw	t4, 328(sp)
	#APP
	csrr	t5, 3287
	#NO_APP
	sw	t5, 324(sp)
	#APP
	csrr	a2, 3288
	#NO_APP
	sw	a2, 320(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	s7, 3295
	#NO_APP
	li	a3, 2047
	slli	a0, a4, 2
	mv	t6, a4
	sub	a4, a3, a4
	add	a3, s7, a0
	srli	a4, a4, 4
	add	a5, a0, s7
	slli	a4, a4, 6
	add	a4, a4, a5
	addi	a4, a4, 64
	csrr	a5, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	a6, a3, a4
	seqz	a6, a6
	vx_pred_n	a6, a5
	beqz	a6, .LBB0_1
# %bb.2:
	#APP
	csrr	s11, 3280
	#NO_APP
	#APP
	csrr	s9, 3282
	#NO_APP
	add	a7, s7, a0
	lui	a4, 2
	lui	a3, 1046528
	add	a5, a7, a4
	addi	a4, a4, 64
	add	t2, s7, a4
	add	a4, t2, a0
	#APP
	.insn r 11, 4, 0, zero, s11, s9
	#NO_APP
	sw	a5, 224(sp)                     # 4-byte Folded Spill
	sw	a3, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, s11, s9
	#NO_APP
	sw	a4, 192(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a4)
	#APP
	.insn r 11, 4, 0, zero, s11, s9
	#NO_APP
	slli	s4, t4, 4
	addi	a5, s4, 16
	bgtz	a5, .LBB0_3
	j	.LBB0_128
.LBB0_3:
	sw	t3, 184(sp)                     # 4-byte Folded Spill
	sw	t2, 8(sp)                       # 4-byte Folded Spill
	sw	t1, 188(sp)                     # 4-byte Folded Spill
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	sw	a7, 16(sp)                      # 4-byte Folded Spill
	li	s0, 0
	slti	a6, a5, 128
	li	t0, 128
	slli	s1, t5, 7
	lui	a4, 3
	srli	t1, t4, 28
	srli	t2, t5, 25
	sw	t5, 4(sp)                       # 4-byte Folded Spill
	slli	t3, t5, 15
	slli	t4, t4, 12
	mv	a3, t6
	slli	a7, t6, 5
	lui	t5, 797408
	czero.nez	t0, t0, a6
	czero.eqz	a6, a5, a6
	add	t1, t2, t1
	add	a5, s1, s4
	add	t3, t3, t4
	add	t2, s7, a7
	addi	t4, a4, -1916
	addi	t6, a4, -1912
	addi	s2, a4, -1908
	sw	a3, 228(sp)                     # 4-byte Folded Spill
	addi	s3, a4, -1904
	sw	s4, 20(sp)                      # 4-byte Folded Spill
	addi	s4, a4, -1900
	addi	s5, a4, -1896
	addi	s6, a4, -1892
	addi	a3, a4, -1280
	addi	s8, a4, -1276
	sw	s9, 316(sp)                     # 4-byte Folded Spill
	addi	s9, a4, -1272
	addi	s10, a4, -1268
	sw	s11, 312(sp)                    # 4-byte Folded Spill
	addi	s11, a4, -1264
	addi	ra, a4, -1260
	fmv.w.x	fa6, t5
	addi	t5, a4, -1256
	or	a6, a6, t0
	sw	a6, 176(sp)                     # 4-byte Folded Spill
	addi	a6, a4, -1252
	add	t4, t2, t4
	sw	t4, 64(sp)                      # 4-byte Folded Spill
	add	t6, t2, t6
	sw	t6, 48(sp)                      # 4-byte Folded Spill
	add	s2, t2, s2
	sw	s2, 44(sp)                      # 4-byte Folded Spill
	add	s3, t2, s3
	sw	s3, 40(sp)                      # 4-byte Folded Spill
	lw	s2, 228(sp)                     # 4-byte Folded Reload
	add	s4, t2, s4
	sw	s4, 36(sp)                      # 4-byte Folded Spill
	add	s5, t2, s5
	sw	s5, 32(sp)                      # 4-byte Folded Spill
	add	s6, t2, s6
	sw	s6, 28(sp)                      # 4-byte Folded Spill
	add	a3, t2, a3
	sw	a3, 172(sp)                     # 4-byte Folded Spill
	add	s8, t2, s8
	sw	s8, 168(sp)                     # 4-byte Folded Spill
	add	s9, t2, s9
	sw	s9, 164(sp)                     # 4-byte Folded Spill
	lw	t6, 316(sp)                     # 4-byte Folded Reload
	add	s10, t2, s10
	sw	s10, 160(sp)                    # 4-byte Folded Spill
	add	s11, t2, s11
	sw	s11, 156(sp)                    # 4-byte Folded Spill
	lw	s11, 312(sp)                    # 4-byte Folded Reload
	add	ra, t2, ra
	sw	ra, 152(sp)                     # 4-byte Folded Spill
	add	t5, t2, t5
	sw	t5, 148(sp)                     # 4-byte Folded Spill
	add	a6, t2, a6
	sw	a6, 144(sp)                     # 4-byte Folded Spill
	sltu	a6, a5, s1
	add	a6, t1, a6
	slli	t0, s2, 3
	andi	t0, t0, 96
	addi	t1, a4, -1920
	add	t1, s7, t1
	slli	t2, t0, 2
	add	t2, t1, t2
	sw	t2, 140(sp)                     # 4-byte Folded Spill
	add	a7, t1, a7
	sw	a7, 24(sp)                      # 4-byte Folded Spill
	sltiu	a7, a5, 1009
	czero.nez	a6, a7, a6
	slli	t0, t0, 1
	add	t0, s7, t0
	addi	a7, a4, -704
	add	a7, t0, a7
	sw	a7, 136(sp)                     # 4-byte Folded Spill
	andi	t4, s2, 12
	slli	a7, t4, 8
	or	a7, t3, a7
	add	t3, t3, a1
	andi	t0, t3, 3
	seqz	t0, t0
	and	a3, a6, t0
	sw	a3, 128(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 7
	sw	a2, 196(sp)                     # 4-byte Folded Spill
	add	t3, a1, a7
	andi	s5, a1, 3
	lui	a1, 2
	addi	a1, a1, 128
	fmv.w.x	fa7, zero
	lui	a2, 1046528
	fmv.w.x	ft8, a2
	slli	a2, s2, 7
	andi	a2, a2, 1536
	sw	a2, 244(sp)                     # 4-byte Folded Spill
	addi	a2, a4, -1344
	addi	t1, a4, -448
	addi	a3, a4, -1408
	addi	a6, a4, -768
	addi	a4, a4, -192
	slli	a7, s2, 1
	srli	t5, s2, 4
	slli	t0, t5, 8
	add	t0, t0, a7
	add	a7, a7, s7
	add	t2, s7, a0
	add	a6, t2, a6
	sw	a6, 220(sp)                     # 4-byte Folded Spill
	add	a4, t2, a4
	sw	a4, 120(sp)                     # 4-byte Folded Spill
	add	s6, t2, a3
	srli	a4, s2, 3
	slli	a6, a4, 2
	add	a6, a6, s7
	add	a6, a6, a3
	sw	a6, 112(sp)                     # 4-byte Folded Spill
	add	a3, a7, a3
	add	a7, a7, a1
	add	a6, s7, a1
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	add	a4, a4, t2
	sw	a4, 104(sp)                     # 4-byte Folded Spill
	li	a1, 127
	sub	a1, a1, s2
	lui	a4, 782336
	fmv.w.x	ft9, a4
	lui	a4, 258048
	fmv.w.x	ft10, a4
	lui	a4, 32769
	addi	a4, a4, -1
	sw	a4, 100(sp)                     # 4-byte Folded Spill
	lui	a4, 208896
	addi	a4, a4, 1
	sw	a4, 96(sp)                      # 4-byte Folded Spill
	lui	a4, 8
	addi	a4, a4, -512
	sw	a4, 204(sp)                     # 4-byte Folded Spill
	li	a4, 31
	slli	a4, a4, 10
	sw	a4, 200(sp)                     # 4-byte Folded Spill
	sw	t4, 132(sp)                     # 4-byte Folded Spill
	or	a4, a5, t4
	sw	a4, 56(sp)                      # 4-byte Folded Spill
	add	a2, s7, a2
	sw	s7, 180(sp)                     # 4-byte Folded Spill
	add	t1, s7, t1
	srli	a1, a1, 4
	andi	s4, a0, 4
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	add	a0, a2, a0
	sw	a0, 216(sp)                     # 4-byte Folded Spill
	addi	a0, a7, 96
	sw	a0, 212(sp)                     # 4-byte Folded Spill
	slli	a0, a1, 5
	add	a0, a3, a0
	addi	a2, a3, 704
	sw	a2, 88(sp)                      # 4-byte Folded Spill
	sw	a6, 108(sp)                     # 4-byte Folded Spill
	add	a6, a6, t0
	mv	a3, s2
	lui	s2, 1046528
	sw	a6, 84(sp)                      # 4-byte Folded Spill
	slli	a2, a1, 6
	slli	a1, a1, 1
	add	a2, s6, a2
	sw	t5, 240(sp)                     # 4-byte Folded Spill
	slli	t5, t5, 1
	sw	t5, 236(sp)                     # 4-byte Folded Spill
	add	a1, t5, a1
	addi	s3, a2, 192
	addi	a0, a0, 736
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	addi	s7, a1, 2
	andi	a0, a3, 7
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	or	s8, a3, t2
	srli	s10, a3, 1
	csrr	a0, tmask
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	lui	s9, 4096
	li	ra, 120
	addi	a0, s6, 128
	sw	a0, 208(sp)                     # 4-byte Folded Spill
	sw	t3, 60(sp)                      # 4-byte Folded Spill
	addi	a0, t3, 520
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	sw	s3, 232(sp)                     # 4-byte Folded Spill
	sw	s5, 124(sp)                     # 4-byte Folded Spill
	sw	s6, 116(sp)                     # 4-byte Folded Spill
	sw	s8, 72(sp)                      # 4-byte Folded Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_84 Depth 2
                                        #     Child Loop BB0_104 Depth 2
                                        #     Child Loop BB0_115 Depth 2
                                        #     Child Loop BB0_123 Depth 2
                                        #       Child Loop BB0_124 Depth 3
	csrr	a0, tmask
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	mv	a2, a3
	lw	t0, 188(sp)                     # 4-byte Folded Reload
	j	.LBB0_6
.LBB0_5:                                # %join_stub277
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a3
	sh	a4, 0(a1)
	sltiu	a3, a2, 960
	addi	a2, a2, 64
	addi	a1, a1, 128
	xori	a3, a3, 1
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_14
.LBB0_6:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a3, 0
	srli	a4, a2, 7
	or	a4, a4, s0
	add	a5, a4, s1
	slti	a6, a5, 1024
	vx_split_n	a4, a6
	beqz	a6, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	slli	a5, a5, 8
	andi	a3, a2, 127
	add	a5, t0, a5
	slli	a3, a3, 1
	add	a3, a5, a3
	lh	a3, 0(a3)
.LBB0_8:                                # %join_stub280
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -96(a1)
	addi	a5, a2, 16
	srli	a3, a5, 7
	or	a3, a3, s0
	add	a6, a3, s1
	slti	a7, a6, 1024
	vx_split_n	a3, a7
	beqz	a7, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=2
	slli	a6, a6, 8
	andi	a4, a5, 127
	slli	a4, a4, 1
	add	a4, t0, a4
	add	a4, a4, a6
	lh	a4, 0(a4)
.LBB0_10:                               # %join_stub279
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a3
	li	a3, 0
	sh	a4, -64(a1)
	addi	a5, a2, 32
	srli	a4, a5, 7
	or	a4, a4, s0
	add	a6, a4, s1
	slti	a7, a6, 1024
	vx_split_n	a4, a7
	beqz	a7, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=2
	slli	a6, a6, 8
	andi	a3, a5, 127
	slli	a3, a3, 1
	add	a3, t0, a3
	add	a3, a3, a6
	lh	a3, 0(a3)
.LBB0_12:                               # %join_stub278
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -32(a1)
	addi	a5, a2, 48
	srli	a3, a5, 7
	or	a3, a3, s0
	add	a6, a3, s1
	slti	a7, a6, 1024
	vx_split_n	a3, a7
	beqz	a7, .LBB0_5
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=2
	slli	a6, a6, 8
	andi	a4, a5, 127
	slli	a4, a4, 1
	add	a4, t0, a4
	add	a4, a4, a6
	lh	a4, 0(a4)
	j	.LBB0_5
.LBB0_14:                               #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s11, t6
	#NO_APP
	#APP
	csrr	t5, tid
	#NO_APP
	#APP
	csrr	a3, ng
	#NO_APP
	srli	a4, t5, 1
	andi	a5, t5, 1
	slli	a1, a4, 8
	lw	a0, 128(sp)                     # 4-byte Folded Reload
	sw	a5, 308(sp)                     # 4-byte Folded Spill
	sw	a4, 288(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_17
# %bb.15:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	sub	a0, a0, a3
	slli	a2, a5, 2
	or	a1, a1, a2
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	add	a2, a2, a1
	li	a3, -8
	fmv.s	ft0, fa7
	fmv.s	ft1, fa7
	fmv.s	ft2, fa7
	fmv.s	ft3, fa7
	fmv.s	ft4, fa7
	fmv.s	ft5, fa7
	fmv.s	ft6, fa7
	fmv.s	ft7, fa7
.LBB0_16:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -520(a2)
	flw	fs9, -512(a2)
	flw	fs10, -8(a2)
	flw	fs11, 0(a2)
	or	a1, a0, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s11, t6
	#NO_APP
	addi	a3, a3, 8
	addi	a0, a0, 16
	addi	a2, a2, 16
	bltu	a3, ra, .LBB0_16
	j	.LBB0_48
.LBB0_17:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	add	a2, a2, a4
	lw	a4, 108(sp)                     # 4-byte Folded Reload
	sub	a3, a4, a3
	slli	a5, a5, 2
	fmv.w.x	ft0, zero
	addi	a4, a2, 2
	or	a1, a1, a5
	lw	a5, 60(sp)                      # 4-byte Folded Reload
	add	a5, a5, a1
	li	a6, -8
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
	j	.LBB0_20
.LBB0_18:                               # %join_stub243
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t4
	or	a1, t3, t2
	fmv.w.x	fs11, a1
.LBB0_19:                               # %join_stub244
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t0
	add	a1, a3, a0
	or	a1, a1, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s11, t6
	#NO_APP
	addi	a6, a6, 8
	addi	a0, a0, 16
	bgeu	a6, ra, .LBB0_47
.LBB0_20:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t2, 0
	slti	a7, a2, 1024
	vx_split_n	t0, a7
	add	a1, a5, a0
	beqz	a7, .LBB0_23
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s5, .LBB0_26
# %bb.22:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t2, 0(a1)
.LBB0_23:                               #   in Loop: Header=BB0_20 Depth=2
	li	t3, 0
	vx_split_n	t4, a7
	beqz	a7, .LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t3, 2(a1)
	slli	t3, t3, 16
.LBB0_25:                               # %join_stub
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t4
	or	t2, t3, t2
	fmv.w.x	fs8, t2
	j	.LBB0_27
.LBB0_26:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs8, 0(a1)
.LBB0_27:                               # %join_stub247
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t0
	li	t2, 0
	vx_split_n	t0, a7
	beqz	a7, .LBB0_30
# %bb.28:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s5, .LBB0_33
# %bb.29:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t2, 8(a1)
.LBB0_30:                               #   in Loop: Header=BB0_20 Depth=2
	li	t3, 0
	vx_split_n	t4, a7
	beqz	a7, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t3, 10(a1)
	slli	t3, t3, 16
.LBB0_32:                               # %join_stub241
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t4
	or	a7, t3, t2
	fmv.w.x	fs9, a7
	j	.LBB0_34
.LBB0_33:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs9, 8(a1)
.LBB0_34:                               # %join_stub246
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t0
	li	t2, 0
	slti	a7, a4, 1024
	vx_split_n	t0, a7
	beqz	a7, .LBB0_37
# %bb.35:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s5, .LBB0_40
# %bb.36:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t2, 512(a1)
.LBB0_37:                               #   in Loop: Header=BB0_20 Depth=2
	li	t3, 0
	vx_split_n	t4, a7
	beqz	a7, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t3, 514(a1)
	slli	t3, t3, 16
.LBB0_39:                               # %join_stub242
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t4
	or	t2, t3, t2
	fmv.w.x	fs10, t2
	j	.LBB0_41
.LBB0_40:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs10, 512(a1)
.LBB0_41:                               # %join_stub245
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t0
	li	t2, 0
	vx_split_n	t0, a7
	beqz	a7, .LBB0_44
# %bb.42:                               #   in Loop: Header=BB0_20 Depth=2
	beqz	s5, .LBB0_46
# %bb.43:                               #   in Loop: Header=BB0_20 Depth=2
	lhu	t2, 520(a1)
.LBB0_44:                               #   in Loop: Header=BB0_20 Depth=2
	li	t3, 0
	vx_split_n	t4, a7
	beqz	a7, .LBB0_18
# %bb.45:                               #   in Loop: Header=BB0_20 Depth=2
	lh	t3, 522(a1)
	slli	t3, t3, 16
	j	.LBB0_18
.LBB0_46:                               #   in Loop: Header=BB0_20 Depth=2
	flw	fs11, 520(a1)
	j	.LBB0_19
.LBB0_47:                               # %.loopexit.loopexit218
                                        #   in Loop: Header=BB0_4 Depth=1
	lw	a5, 308(sp)                     # 4-byte Folded Reload
	lw	a4, 288(sp)                     # 4-byte Folded Reload
.LBB0_48:                               # %.loopexit
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	a0, a4, 5
	slli	a5, a5, 2
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	sw	a5, 284(sp)                     # 4-byte Folded Spill
	add	a0, a0, a5
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, s11, t6
	#NO_APP
	slt	a2, s8, s0
	vx_split	a0, a2
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
	sw	a1, 304(sp)                     # 4-byte Folded Spill
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 304(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa4
.LBB0_50:                               # %join_stub276
                                        #   in Loop: Header=BB0_4 Depth=1
	slli	t5, t5, 1
	slli	a4, a4, 3
	sw	a4, 280(sp)                     # 4-byte Folded Spill
	andi	a1, t5, 2
	sw	a1, 276(sp)                     # 4-byte Folded Spill
	vx_join	a0
	lui	a1, 258048
	slt	a2, s0, s8
	vx_split_n	a0, a2
	fmv.s	fa3, ft8
	beqz	a2, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a2, 304(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a2)
	fmul.s	fa3, fa4, fa3
.LBB0_52:                               # %join_stub275
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	addi	a0, s0, 2
	slt	a2, s8, a0
	vx_split	a0, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a2, 304(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a2)
	fmul.s	fa4, fa4, fa2
.LBB0_54:                               # %join_stub274
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a0
	addi	a0, s0, 3
	slt	a2, s8, a0
	vx_split	a0, a2
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a2, 304(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a2)
	fmul.s	fa5, fa5, fa2
.LBB0_56:                               # %join_stub273
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 4
	slt	a2, s8, a0
	vx_split	a0, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a2, 304(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a2)
	fmul.s	fa4, fa4, fa2
.LBB0_58:                               # %join_stub272
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a0
	addi	a0, s0, 5
	slt	a2, s8, a0
	vx_split	a0, a2
	fmv.s	fa5, ft8
	bnez	a2, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a2, 304(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a2)
	fmul.s	fa5, fa5, fa2
.LBB0_60:                               # %join_stub271
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a0
	addi	a0, s0, 6
	slt	a2, s8, a0
	vx_split	a0, a2
	fmv.s	fa4, ft8
	bnez	a2, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a2, 304(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a2)
	fmul.s	fa4, fa4, fa2
.LBB0_62:                               # %join_stub270
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a0
	addi	a0, s0, 7
	slt	a2, s8, a0
	vx_split	a0, a2
	fmv.s	fa3, ft8
	bnez	a2, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	lw	a2, 304(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a2)
	fmul.s	fa3, fa3, fa2
.LBB0_64:                               # %join_stub269
                                        #   in Loop: Header=BB0_4 Depth=1
	fmax.s	fa5, fa5, fa4
	vx_join	a0
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_1)
	sw	a0, 296(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.LCPI0_2)
	sw	a0, 292(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	t3, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	s8, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi5:
	auipc	t4, %pcrel_hi(.LCPI0_5)
	fsw	fa5, 0(s6)
	#APP
	.insn r 11, 4, 0, zero, s11, t6
	#NO_APP
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	flw	fa4, 0(s6)
.Lpcrel_hi6:
	auipc	t0, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	s5, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi8:
	auipc	a2, %pcrel_hi(.LCPI0_8)
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(s6)
	#APP
	.insn r 11, 4, 0, zero, s11, t6
	#NO_APP
	flw	fa5, 0(a0)
	flw	fa4, 0(s6)
.Lpcrel_hi9:
	auipc	s9, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	s6, %pcrel_hi(.LCPI0_10)
.Lpcrel_hi11:
	auipc	t5, %pcrel_hi(.LCPI0_11)
	fsub.s	fa4, fa5, fa4
	fle.s	a0, fa6, fa4
	fle.s	a3, fa4, fa7
	and	a3, a0, a3
	vx_split_n	a0, a3
	lui	a4, 260096
	fmv.w.x	fa5, a4
	sw	s8, 300(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(t3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(s8)
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(t4)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(t0)
	fmadd.s	fa3, fa4, fa3, ft9
	fcvt.w.s	a3, fa3, rtz
	fcvt.s.w	fa3, a3
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(s5)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi8)(a2)
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(s9)
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(s6)
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmadd.s	fa3, fa4, fa3, fa0
	slli	a3, a3, 23
	lui	ra, 260096
	add	a3, a3, a4
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, ft10
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	fmv.w.x	fa3, a3
	fmul.s	fa4, fa4, fa3
	lui	t6, 782336
	j	.LBB0_81
.LBB0_66:                               #   in Loop: Header=BB0_4 Depth=1
	lui	ra, 260096
	feq.s	a3, fa4, fa4
	xori	a4, a3, 1
	vx_split	a3, a4
	lui	t6, 782336
	bnez	a4, .LBB0_80
# %bb.67:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a4, 296(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a4)
	lui	a4, 522240
	fmv.w.x	fa3, a4
	flt.s	a5, fa2, fa4
	vx_split	a4, a5
	bnez	a5, .LBB0_79
# %bb.68:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a5, 292(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi2)(a5)
	flt.s	a6, fa4, fa3
	vx_split	a5, a6
	fmv.w.x	fa3, zero
	bnez	a6, .LBB0_78
# %bb.69:                               #   in Loop: Header=BB0_4 Depth=1
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(t3)
	fmul.s	fa3, fa4, fa3
	fmv.w.x	fa2, zero
	fle.s	a6, fa2, fa3
	xor	a6, a6, zero
	snez	a7, a6
	vx_split	a6, a7
	fmv.s	fa2, ft10
	bnez	a7, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_4 Depth=1
	fmv.s	fa2, ft9
.LBB0_71:                               #   in Loop: Header=BB0_4 Depth=1
	fadd.s	fa3, fa3, fa2
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(s8)
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(t4)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(s5)
	fcvt.w.s	a7, fa3, rtz
	fcvt.s.w	fa3, a7
	fmadd.s	fa4, fa3, fa2, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(a2)
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(s9)
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(s6)
	fmadd.s	fa0, fa4, ft0, fa0
	fmadd.s	fa2, fa4, fa0, fa2
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(t5)
	vx_join	a6
	slti	a6, a7, 128
	xori	t2, a6, 1
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, ft10
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	vx_split_n	a6, t2
	beqz	t2, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_4 Depth=1
	lui	a7, 520192
	fmv.w.x	fa3, a7
	fmul.s	fa4, fa4, fa3
	fadd.s	fa3, fa4, fa4
	j	.LBB0_77
.LBB0_73:                               #   in Loop: Header=BB0_4 Depth=1
	mv	s8, t3
	slti	t3, a7, -126
	slli	t2, a7, 23
	vx_split_n	a7, t3
	beqz	t3, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_4 Depth=1
	lui	t3, 309248
	add	t2, t2, t3
	fmv.w.x	fa3, t2
	fmul.s	fa4, fa4, fa3
	lui	t2, 210944
	fmv.w.x	fa3, t2
	fmul.s	fa3, fa4, fa3
	j	.LBB0_76
.LBB0_75:                               #   in Loop: Header=BB0_4 Depth=1
	add	t2, t2, ra
	fmv.w.x	fa3, t2
	fmul.s	fa3, fa4, fa3
.LBB0_76:                               # %join_stub248
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a7
	mv	t3, s8
	lw	s8, 300(sp)                     # 4-byte Folded Reload
.LBB0_77:                               # %join_stub249
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a6
.LBB0_78:                               # %join_stub250
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a5
.LBB0_79:                               # %join_stub251
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a4
	fmv.s	fa4, fa3
.LBB0_80:                               # %join_stub252
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a3
.LBB0_81:                               # %join_stub268
                                        #   in Loop: Header=BB0_4 Depth=1
	vx_join	a0
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	fsw	fa4, 0(a0)
	lw	a0, 316(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s11, a0
	#NO_APP
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	or	a0, s0, a0
	csrr	a3, tmask
	lw	a4, 104(sp)                     # 4-byte Folded Reload
	lw	a5, 112(sp)                     # 4-byte Folded Reload
	lw	a6, 208(sp)                     # 4-byte Folded Reload
	j	.LBB0_84
.LBB0_82:                               #   in Loop: Header=BB0_84 Depth=2
	fmv.w.x	fa3, t6
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(t3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(s8)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(t4)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(t0)
	fmadd.s	fa3, fa4, fa2, fa3
	flw	fa2, %pcrel_lo(.Lpcrel_hi7)(s5)
	fcvt.w.s	t2, fa3, rtz
	fcvt.s.w	fa3, t2
	fmadd.s	fa4, fa3, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(a2)
	fmadd.s	fa4, fa3, fa0, fa4
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(s9)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(s6)
	fmadd.s	fa2, fa4, fa2, ft0
	flw	ft0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa0
	fmadd.s	fa3, fa4, fa3, ft0
	fmv.w.x	fa2, a1
	slli	t2, t2, 23
	add	t2, t2, ra
	fmadd.s	fa3, fa4, fa3, fa2
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	fmv.w.x	fa3, t2
	fmul.s	fa4, fa4, fa3
.LBB0_83:                               # %join_stub266
                                        #   in Loop: Header=BB0_84 Depth=2
	vx_join	a7
	fsw	fa4, 0(a6)
	addi	a6, a6, 64
	addi	a5, a5, 8
	addi	a4, a4, 2
	xor	a7, a6, s3
	seqz	a7, a7
	vx_pred_n	a7, a3
	bnez	a7, .LBB0_102
.LBB0_84:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	t2, a4, a0
	vx_split	a7, t2
	fmv.w.x	fa4, s2
	bnez	t2, .LBB0_86
# %bb.85:                               #   in Loop: Header=BB0_84 Depth=2
	flw	fa4, -640(a6)
	lw	t2, 304(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(t2)
	fmul.s	fa4, fa4, fa3
.LBB0_86:                               # %join_stub267
                                        #   in Loop: Header=BB0_84 Depth=2
	vx_join	a7
	flw	fa3, 0(a5)
	fsub.s	fa4, fa4, fa3
	fmv.w.x	fa3, zero
	fle.s	a7, fa6, fa4
	fle.s	t2, fa4, fa3
	and	t2, a7, t2
	vx_split	a7, t2
	bnez	t2, .LBB0_82
# %bb.87:                               #   in Loop: Header=BB0_84 Depth=2
	mv	s8, t3
	feq.s	t2, fa4, fa4
	xori	t3, t2, 1
	vx_split	t2, t3
	bnez	t3, .LBB0_101
# %bb.88:                               #   in Loop: Header=BB0_84 Depth=2
	lui	s3, 258048
	lui	a1, 782336
	lw	t3, 296(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(t3)
	flt.s	t6, fa2, fa4
	vx_split	t3, t6
	lui	s2, 522240
	fmv.w.x	fa2, s2
	lui	s2, 1046528
	bnez	t6, .LBB0_100
# %bb.89:                               #   in Loop: Header=BB0_84 Depth=2
	lw	t6, 292(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(t6)
	flt.s	s2, fa4, fa2
	vx_split	t6, s2
	bnez	s2, .LBB0_99
# %bb.90:                               #   in Loop: Header=BB0_84 Depth=2
	flw	fa3, %pcrel_lo(.Lpcrel_hi3)(s8)
	fmv.w.x	fa1, zero
	fmul.s	fa2, fa4, fa3
	fle.s	s2, fa1, fa2
	fmv.w.x	fa3, s3
	xor	s2, s2, zero
	snez	s3, s2
	vx_split	s2, s3
	fmv.s	fa1, fa3
	bnez	s3, .LBB0_92
# %bb.91:                               #   in Loop: Header=BB0_84 Depth=2
	fmv.w.x	fa1, a1
.LBB0_92:                               #   in Loop: Header=BB0_84 Depth=2
	fadd.s	fa2, fa2, fa1
	lw	a1, 300(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi4)(a1)
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(t4)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(t0)
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(s5)
	fcvt.w.s	s3, fa2, rtz
	fcvt.s.w	fa2, s3
	fmadd.s	fa4, fa2, fa1, fa4
	flw	fa1, %pcrel_lo(.Lpcrel_hi8)(a2)
	fmadd.s	fa4, fa2, fa0, fa4
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(s9)
	flw	fa0, %pcrel_lo(.Lpcrel_hi10)(s6)
	fmadd.s	ft0, fa4, ft1, ft0
	fmadd.s	fa1, fa4, ft0, fa1
	fmadd.s	fa2, fa4, fa1, fa2
	fmadd.s	fa2, fa4, fa2, fa0
	flw	fa1, %pcrel_lo(.Lpcrel_hi11)(t5)
	vx_join	s2
	slti	s2, s3, 128
	xori	s11, s2, 1
	fmadd.s	fa2, fa4, fa2, fa1
	fmadd.s	fa3, fa4, fa2, fa3
	fmadd.s	fa3, fa4, fa3, fa5
	fmadd.s	fa4, fa4, fa3, fa5
	vx_split_n	s2, s11
	beqz	s11, .LBB0_94
# %bb.93:                               #   in Loop: Header=BB0_84 Depth=2
	lui	a1, 520192
	fmv.w.x	fa3, a1
	fmul.s	fa4, fa4, fa3
	fadd.s	fa3, fa4, fa4
	lw	s11, 312(sp)                    # 4-byte Folded Reload
	j	.LBB0_98
.LBB0_94:                               #   in Loop: Header=BB0_84 Depth=2
	slti	s11, s3, -126
	slli	s3, s3, 23
	vx_split_n	a1, s11
	beqz	s11, .LBB0_96
# %bb.95:                               #   in Loop: Header=BB0_84 Depth=2
	mv	s11, a1
	lui	a1, 309248
	add	s3, s3, a1
	fmv.w.x	fa3, s3
	fmul.s	fa4, fa4, fa3
	lui	a1, 210944
	fmv.w.x	fa3, a1
	mv	a1, s11
	fmul.s	fa3, fa4, fa3
	j	.LBB0_97
.LBB0_96:                               #   in Loop: Header=BB0_84 Depth=2
	add	s3, s3, ra
	fmv.w.x	fa3, s3
	fmul.s	fa3, fa4, fa3
.LBB0_97:                               # %join_stub253
                                        #   in Loop: Header=BB0_84 Depth=2
	vx_join	a1
	lw	s11, 312(sp)                    # 4-byte Folded Reload
.LBB0_98:                               # %join_stub254
                                        #   in Loop: Header=BB0_84 Depth=2
	vx_join	s2
.LBB0_99:                               # %join_stub255
                                        #   in Loop: Header=BB0_84 Depth=2
	vx_join	t6
	fmv.s	fa2, fa3
	lui	s2, 1046528
.LBB0_100:                              # %join_stub256
                                        #   in Loop: Header=BB0_84 Depth=2
	vx_join	t3
	fmv.s	fa4, fa2
	lui	t6, 782336
	lui	a1, 258048
	lw	s3, 232(sp)                     # 4-byte Folded Reload
.LBB0_101:                              # %join_stub257
                                        #   in Loop: Header=BB0_84 Depth=2
	vx_join	t2
	mv	t3, s8
	lw	s8, 300(sp)                     # 4-byte Folded Reload
	j	.LBB0_83
.LBB0_102:                              #   in Loop: Header=BB0_4 Depth=1
	lw	t3, 316(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s11, t3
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
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s11, t3
	#NO_APP
	csrr	a0, tmask
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	lw	a2, 228(sp)                     # 4-byte Folded Reload
	lw	t0, 184(sp)                     # 4-byte Folded Reload
	lw	t2, 196(sp)                     # 4-byte Folded Reload
	lw	t4, 100(sp)                     # 4-byte Folded Reload
	lw	t5, 96(sp)                      # 4-byte Folded Reload
	lw	t6, 80(sp)                      # 4-byte Folded Reload
	lui	s2, 817152
	li	s3, 126
	lui	s5, 2048
	li	s6, 125
	li	s8, -1
	j	.LBB0_104
.LBB0_103:                              # %join_stub262
                                        #   in Loop: Header=BB0_104 Depth=2
	vx_join	a3
	sh	a4, 0(a1)
	sltiu	a3, a2, 960
	addi	a2, a2, 64
	addi	a1, a1, 128
	xori	a3, a3, 1
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_112
.LBB0_104:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a3, 0
	srli	a4, a2, 7
	andi	a5, a2, 127
	or	a4, a4, s0
	or	a5, a5, t2
	add	a6, a4, s1
	slti	a4, a6, 1024
	slti	a7, a5, 128
	and	a7, a7, a4
	vx_split_n	a4, a7
	beqz	a7, .LBB0_106
# %bb.105:                              #   in Loop: Header=BB0_104 Depth=2
	slli	a6, a6, 8
	add	a6, t0, a6
	slli	a5, a5, 1
	add	a5, a6, a5
	lh	a3, 0(a5)
.LBB0_106:                              # %join_stub265
                                        #   in Loop: Header=BB0_104 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -96(a1)
	addi	a3, a2, 16
	srli	a5, a3, 7
	andi	a3, a3, 127
	or	a6, a5, s0
	or	a5, a3, t2
	add	a6, a6, s1
	slti	a3, a6, 1024
	slti	a7, a5, 128
	and	a7, a7, a3
	vx_split_n	a3, a7
	beqz	a7, .LBB0_108
# %bb.107:                              #   in Loop: Header=BB0_104 Depth=2
	slli	a6, a6, 8
	slli	a5, a5, 1
	add	a5, t0, a5
	add	a5, a5, a6
	lh	a4, 0(a5)
.LBB0_108:                              # %join_stub264
                                        #   in Loop: Header=BB0_104 Depth=2
	vx_join	a3
	li	a3, 0
	sh	a4, -64(a1)
	addi	a4, a2, 32
	srli	a5, a4, 7
	andi	a4, a4, 127
	or	a6, a5, s0
	or	a5, a4, t2
	add	a6, a6, s1
	slti	a4, a6, 1024
	slti	a7, a5, 128
	and	a7, a7, a4
	vx_split_n	a4, a7
	beqz	a7, .LBB0_110
# %bb.109:                              #   in Loop: Header=BB0_104 Depth=2
	slli	a6, a6, 8
	slli	a5, a5, 1
	add	a5, t0, a5
	add	a5, a5, a6
	lh	a3, 0(a5)
.LBB0_110:                              # %join_stub263
                                        #   in Loop: Header=BB0_104 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -32(a1)
	addi	a3, a2, 48
	srli	a5, a3, 7
	andi	a3, a3, 127
	or	a6, a5, s0
	or	a5, a3, t2
	add	a6, a6, s1
	slti	a3, a6, 1024
	slti	a7, a5, 128
	and	a7, a7, a3
	vx_split_n	a3, a7
	beqz	a7, .LBB0_103
# %bb.111:                              #   in Loop: Header=BB0_104 Depth=2
	slli	a6, a6, 8
	slli	a5, a5, 1
	add	a5, t0, a5
	add	a5, a5, a6
	lh	a4, 0(a5)
	j	.LBB0_103
.LBB0_112:                              #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s11, t3
	#NO_APP
	csrr	a0, tmask
	lw	a1, 208(sp)                     # 4-byte Folded Reload
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	j	.LBB0_115
.LBB0_113:                              #   in Loop: Header=BB0_115 Depth=2
	slli	a5, a7, 18
	srli	a5, a5, 31
	add	a7, a7, t4
	add	a5, a7, a5
	srli	a5, a5, 13
	or	a3, a5, a3
.LBB0_114:                              # %join_stub261
                                        #   in Loop: Header=BB0_115 Depth=2
	vx_join	a4
	sh	a3, 0(a2)
	addi	a2, a2, 32
	addi	a1, a1, 64
	xor	a3, a2, t6
	seqz	a3, a3
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_122
.LBB0_115:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a3, 0(a1)
	slli	a4, a3, 1
	srli	a3, a3, 31
	srli	a7, a4, 1
	slli	a3, a3, 15
	add	a4, a7, s2
	srli	a4, a4, 24
	sltiu	a5, a4, 15
	vx_split	a4, a5
	bnez	a5, .LBB0_113
# %bb.116:                              #   in Loop: Header=BB0_115 Depth=2
	sltu	a6, a7, t5
	vx_split	a5, a6
	bnez	a6, .LBB0_121
# %bb.117:                              #   in Loop: Header=BB0_115 Depth=2
	srli	t0, a7, 23
	sltiu	t2, t0, 113
	vx_split_n	a6, t2
	beqz	t2, .LBB0_119
# %bb.118:                              #   in Loop: Header=BB0_115 Depth=2
	sub	t2, s3, t0
	slli	a7, a7, 9
	sub	t0, s6, t0
	srli	a7, a7, 9
	sll	t0, s8, t0
	or	a7, a7, s5
	not	t0, t0
	add	t0, a7, t0
	srl	a7, a7, t2
	andi	a7, a7, 1
	add	a7, t0, a7
	srl	a7, a7, t2
	or	a3, a7, a3
	j	.LBB0_120
.LBB0_119:                              #   in Loop: Header=BB0_115 Depth=2
	lui	t0, 522240
	sltu	t0, t0, a7
	slli	a7, a7, 10
	srli	a7, a7, 23
	lw	t2, 204(sp)                     # 4-byte Folded Reload
	or	a7, a7, t2
	czero.eqz	a7, a7, t0
	lw	t2, 200(sp)                     # 4-byte Folded Reload
	czero.nez	t0, t2, t0
	or	a3, t0, a3
	or	a3, a7, a3
.LBB0_120:                              # %join_stub258
                                        #   in Loop: Header=BB0_115 Depth=2
	vx_join	a6
.LBB0_121:                              # %join_stub259
                                        #   in Loop: Header=BB0_115 Depth=2
	vx_join	a5
	j	.LBB0_114
.LBB0_122:                              #   in Loop: Header=BB0_4 Depth=1
	li	a1, 0
	#APP
	.insn r 11, 4, 0, zero, s11, t3
	#NO_APP
	lw	a0, 132(sp)                     # 4-byte Folded Reload
	lw	a6, 288(sp)                     # 4-byte Folded Reload
	add	a0, a6, a0
	lw	a7, 276(sp)                     # 4-byte Folded Reload
	slli	a2, a7, 1
	lw	a5, 280(sp)                     # 4-byte Folded Reload
	slli	a3, a5, 1
	or	a4, a5, a7
	add	a5, a5, a7
	slli	a6, a6, 9
	lw	t4, 136(sp)                     # 4-byte Folded Reload
	add	a2, t4, a2
	slli	a4, a4, 1
	slli	a5, a5, 1
	lw	t0, 180(sp)                     # 4-byte Folded Reload
	add	a6, t0, a6
	slli	s5, a0, 9
	slli	a7, a0, 2
	addi	a0, a0, 2
	add	a2, a2, a3
	sw	a2, 304(sp)                     # 4-byte Folded Spill
	add	a4, t4, a4
	sw	a4, 300(sp)                     # 4-byte Folded Spill
	add	t4, a5, t4
	lw	a2, 284(sp)                     # 4-byte Folded Reload
	add	a2, a6, a2
	sw	a2, 296(sp)                     # 4-byte Folded Spill
	add	s5, t0, s5
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	add	a7, a2, a7
	sw	a7, 292(sp)                     # 4-byte Folded Spill
	slli	s8, a0, 9
	slli	a0, a0, 2
	add	s8, t0, s8
	add	a0, a2, a0
	sw	a0, 288(sp)                     # 4-byte Folded Spill
	addi	a0, s5, 8
	sw	a0, 284(sp)                     # 4-byte Folded Spill
	addi	a0, s5, 16
	sw	a0, 280(sp)                     # 4-byte Folded Spill
	addi	a0, s5, 24
	sw	a0, 276(sp)                     # 4-byte Folded Spill
	addi	a0, s5, 32
	sw	a0, 272(sp)                     # 4-byte Folded Spill
	addi	a0, s5, 40
	sw	a0, 268(sp)                     # 4-byte Folded Spill
	addi	a0, s5, 48
	sw	a0, 264(sp)                     # 4-byte Folded Spill
	addi	a0, s5, 56
	sw	a0, 260(sp)                     # 4-byte Folded Spill
	addi	a0, s8, 8
	sw	a0, 256(sp)                     # 4-byte Folded Spill
	addi	a0, s8, 16
	sw	a0, 252(sp)                     # 4-byte Folded Spill
	addi	a0, s8, 24
	sw	a0, 248(sp)                     # 4-byte Folded Spill
	addi	s11, s8, 32
	addi	a0, s8, 40
	addi	s2, s8, 48
	addi	a2, s8, 56
	lw	t0, 84(sp)                      # 4-byte Folded Reload
.LBB0_123:                              #   Parent Loop BB0_4 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_124 Depth 3
	mv	t5, a1
	lw	a1, 308(sp)                     # 4-byte Folded Reload
	or	a1, t5, a1
	lw	a3, 292(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a3)
	lw	a3, 288(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a3)
	slli	a1, a1, 2
	add	s6, s5, a1
	add	s9, s8, a1
	lw	ra, 284(sp)                     # 4-byte Folded Reload
	add	ra, ra, a1
	lw	a5, 256(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a7, 280(sp)                     # 4-byte Folded Reload
	add	a7, a7, a1
	lw	a4, 252(sp)                     # 4-byte Folded Reload
	add	a4, a4, a1
	lw	a3, 276(sp)                     # 4-byte Folded Reload
	add	a3, a3, a1
	lw	a6, 248(sp)                     # 4-byte Folded Reload
	add	a6, a6, a1
	lw	s3, 272(sp)                     # 4-byte Folded Reload
	add	s3, s3, a1
	add	t2, s11, a1
	lw	t6, 268(sp)                     # 4-byte Folded Reload
	add	t6, t6, a1
	add	t3, a0, a1
	flw	fa3, 0(s6)
	flw	fa2, 0(s9)
	flw	fa1, 0(ra)
	flw	fa0, 0(a5)
	lw	a5, 264(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	flw	ft4, 0(a7)
	flw	ft5, 0(a4)
	flw	ft6, 0(a3)
	flw	ft7, 0(a6)
	add	a3, s2, a1
	flw	fs0, 0(s3)
	flw	fs1, 0(t2)
	flw	fs2, 0(t6)
	flw	fs3, 0(t3)
	lw	a4, 260(sp)                     # 4-byte Folded Reload
	add	a4, a4, a1
	add	a1, a2, a1
	flw	fs4, 0(a5)
	flw	fs5, 0(a3)
	flw	fs6, 0(a4)
	flw	ft11, 0(a1)
	csrr	a1, tmask
	mv	s6, t0
	lw	s9, 240(sp)                     # 4-byte Folded Reload
	lw	ra, 236(sp)                     # 4-byte Folded Reload
.LBB0_124:                              #   Parent Loop BB0_4 Depth=1
                                        #     Parent Loop BB0_123 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a3, 0(s6)
	andi	a4, s9, 3
	andi	a5, ra, 8
	addi	ra, ra, 2
	addi	s9, s9, 1
	addi	s6, s6, 256
	or	a5, a5, s10
	or	a4, s4, a4
	slli	a5, a5, 3
	or	a4, a5, a4
	xor	a5, ra, s7
	seqz	a5, a5
	slli	a4, a4, 1
	add	a4, t1, a4
	sh	a3, 0(a4)
	vx_pred_n	a5, a1
	beqz	a5, .LBB0_124
# %bb.125:                              #   in Loop: Header=BB0_123 Depth=2
	fmul.s	ft0, fa3, fa4
	fmul.s	ft1, fa2, fa5
	fmul.s	ft2, fa4, fa1
	fmul.s	ft3, fa5, fa0
	fmul.s	ft4, fa4, ft4
	fmul.s	ft5, fa5, ft5
	fmul.s	ft6, fa4, ft6
	fmul.s	ft7, fa5, ft7
	fmul.s	fs0, fa4, fs0
	fmul.s	fs1, fa5, fs1
	fmul.s	fa0, fa4, fs2
	fmul.s	fa1, fa5, fs3
	fmul.s	fa2, fa4, fs4
	fmul.s	fa3, fa5, fs5
	fmul.s	fa4, fa4, fs6
	lw	a4, 312(sp)                     # 4-byte Folded Reload
	lw	t6, 316(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a4, t6
	#NO_APP
	lw	a1, 304(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 300(sp)                     # 4-byte Folded Reload
	flw	fs9, 8(a1)
	flw	fs10, 32(t4)
	flw	fs11, 40(t4)
	#APP
	csrr	a1, ng
	#NO_APP
	fmul.s	fa5, fa5, ft11
	lw	a3, 244(sp)                     # 4-byte Folded Reload
	or	a3, t5, a3
	slli	a3, a3, 2
	sub	a1, t1, a1
	lw	s6, 296(sp)                     # 4-byte Folded Reload
	add	s6, s6, a3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a4, t6
	#NO_APP
	fsw	ft0, 0(s6)
	fsw	ft2, 8(s6)
	fsw	ft4, 16(s6)
	fsw	ft6, 24(s6)
	fsw	ft1, 1024(s6)
	fsw	ft3, 1032(s6)
	fsw	ft5, 1040(s6)
	fsw	ft7, 1048(s6)
	fsw	fs0, 32(s6)
	fsw	fa0, 40(s6)
	fsw	fa2, 48(s6)
	fsw	fa4, 56(s6)
	fsw	fs1, 1056(s6)
	fsw	fa1, 1064(s6)
	fsw	fa3, 1072(s6)
	fsw	fa5, 1080(s6)
	addi	a1, t5, 16
	addi	t0, t0, 32
	li	a3, 112
	bltu	t5, a3, .LBB0_123
# %bb.126:                              #   in Loop: Header=BB0_4 Depth=1
	lw	s11, 312(sp)                    # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s11, t6
	#NO_APP
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, s11, t6
	#NO_APP
	lw	s6, 116(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(s6)
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s11, t6
	#NO_APP
	flw	fa5, 0(a2)
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s11, t6
	#NO_APP
	addi	s0, s0, 8
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	slt	a0, s0, a0
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	vx_pred	a0, a1
	lw	a3, 228(sp)                     # 4-byte Folded Reload
	lui	s2, 1046528
	lw	s5, 124(sp)                     # 4-byte Folded Reload
	lw	s3, 232(sp)                     # 4-byte Folded Reload
	lw	s8, 72(sp)                      # 4-byte Folded Reload
	lui	s9, 4096
	li	ra, 120
	beqz	a0, .LBB0_127
	j	.LBB0_4
.LBB0_127:                              # %.loopexit30.loopexit
	mv	t6, a3
	lw	a7, 16(sp)                      # 4-byte Folded Reload
	lw	t0, 12(sp)                      # 4-byte Folded Reload
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	lw	t5, 4(sp)                       # 4-byte Folded Reload
	lw	s4, 20(sp)                      # 4-byte Folded Reload
	lw	t1, 196(sp)                     # 4-byte Folded Reload
	j	.LBB0_129
.LBB0_128:
	slli	t1, a2, 7
.LBB0_129:                              # %.loopexit30
	slli	a0, t5, 16
	add	a0, t0, a0
	csrr	a1, tmask
	mv	t0, t6
	j	.LBB0_131
.LBB0_130:                              # %join_stub260
                                        #   in Loop: Header=BB0_131 Depth=1
	vx_join	a2
	sltiu	a2, t0, 2032
	addi	t0, t0, 16
	addi	a7, a7, 64
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_133
.LBB0_131:                              # =>This Inner Loop Header: Depth=1
	srli	a4, t0, 7
	andi	a2, t0, 127
	or	a5, a4, s4
	or	a3, a2, t1
	slti	a2, a5, 128
	slti	a6, a3, 128
	and	a6, a2, a6
	vx_split_n	a2, a6
	beqz	a6, .LBB0_130
# %bb.132:                              #   in Loop: Header=BB0_131 Depth=1
	slli	a4, a4, 2
	slli	a5, a5, 9
	add	a4, t2, a4
	flw	fa5, 0(a7)
	flw	fa4, 0(a4)
	add	a5, a0, a5
	slli	a3, a3, 2
	add	a3, a5, a3
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	j	.LBB0_130
.LBB0_133:
	lw	ra, 524(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 528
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
