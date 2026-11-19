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
	lw	a2, 0(a0)
	lw	s1, 8(a0)
	lw	s2, 16(a0)
	lw	s0, 24(a0)
	sw	a2, 344(sp)
	sw	s1, 340(sp)
	sw	s2, 336(sp)
	sw	s0, 332(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 328(sp)
	#APP
	csrr	s3, 3287
	#NO_APP
	sw	s3, 324(sp)
	#APP
	csrr	s4, 3288
	#NO_APP
	slli	t6, a0, 4
	sw	s4, 320(sp)
	#APP
	csrr	s5, 3283
	#NO_APP
	#APP
	csrr	a1, 3295
	#NO_APP
	slli	a7, s3, 7
	add	a4, a7, t6
	slli	s6, s5, 1
	add	a0, s6, a1
	addi	a5, a0, 64
	csrr	a6, tmask
	mv	t0, s5
	j	.LBB0_2
.LBB0_1:                                # %join_stub188
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t1
	sh	t2, 32(a5)
	sltiu	t1, t0, 1984
	addi	t0, t0, 64
	addi	a5, a5, 128
	xori	t1, t1, 1
	vx_pred_n	t1, a6
	bnez	t1, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	t1, 0
	srli	t3, t0, 7
	add	t3, t3, a4
	slti	t4, t3, 1024
	vx_split_n	t2, t4
	beqz	t4, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	slli	t3, t3, 8
	andi	t1, t0, 127
	add	t3, a2, t3
	slli	t1, t1, 1
	add	t1, t3, t1
	lh	t1, 0(t1)
.LBB0_4:                                # %join_stub191
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t2
	li	t2, 0
	sh	t1, -64(a5)
	addi	t3, t0, 16
	srli	t4, t3, 7
	add	t4, t4, a4
	slti	t5, t4, 1024
	vx_split_n	t1, t5
	beqz	t5, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	slli	t4, t4, 8
	andi	t2, t3, 127
	add	t4, a2, t4
	slli	t2, t2, 1
	add	t2, t4, t2
	lh	t2, 0(t2)
.LBB0_6:                                # %join_stub190
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t1
	li	t1, 0
	sh	t2, -32(a5)
	addi	t3, t0, 32
	srli	t4, t3, 7
	add	t4, t4, a4
	slti	t5, t4, 1024
	vx_split_n	t2, t5
	beqz	t5, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	slli	t4, t4, 8
	andi	t1, t3, 127
	add	t4, a2, t4
	slli	t1, t1, 1
	add	t1, t4, t1
	lh	t1, 0(t1)
.LBB0_8:                                # %join_stub189
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t2
	li	t2, 0
	sh	t1, 0(a5)
	addi	t3, t0, 48
	srli	t4, t3, 7
	add	t4, t4, a4
	slti	t5, t4, 1024
	vx_split_n	t1, t5
	beqz	t5, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	slli	t4, t4, 8
	andi	t2, t3, 127
	add	t4, a2, t4
	slli	t2, t2, 1
	add	t2, t4, t2
	lh	t2, 0(t2)
	j	.LBB0_1
.LBB0_10:
	#APP
	csrr	s10, 3280
	#NO_APP
	#APP
	csrr	ra, 3282
	#NO_APP
	lui	a5, 1
	slli	a2, s5, 2
	li	a4, 2047
	add	t0, a1, a5
	sub	a6, a4, s5
	sw	t0, 184(sp)                     # 4-byte Folded Spill
	add	a4, t0, a2
	srli	a6, a6, 4
	slli	a6, a6, 6
	#APP
	.insn r 11, 4, 0, zero, s10, ra
	#NO_APP
	add	a6, a6, a2
	addi	a5, a5, 64
	add	a5, a1, a5
	add	a5, a6, a5
	csrr	a6, tmask
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	addi	a4, a4, 64
	xor	t0, a4, a5
	seqz	t0, t0
	vx_pred_n	t0, a6
	beqz	t0, .LBB0_11
# %bb.12:
	#APP
	.insn r 11, 4, 0, zero, s10, ra
	#NO_APP
	add	a3, a1, a2
	lui	a4, 3
	lui	t0, 1046528
	add	a6, a3, a4
	addi	a5, a4, 64
	sw	a6, 220(sp)                     # 4-byte Folded Spill
	sw	t0, 0(a6)
	add	t1, a1, a5
	#APP
	.insn r 11, 4, 0, zero, s10, ra
	#NO_APP
	add	a5, t1, a2
	sw	a5, 180(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, s10, ra
	#NO_APP
	addi	t2, t6, 16
	bgtz	t2, .LBB0_13
	j	.LBB0_106
.LBB0_13:
	sw	t1, 12(sp)                      # 4-byte Folded Spill
	sw	s3, 16(sp)                      # 4-byte Folded Spill
	sw	s2, 172(sp)                     # 4-byte Folded Spill
	sw	s1, 176(sp)                     # 4-byte Folded Spill
	sw	s0, 20(sp)                      # 4-byte Folded Spill
	sw	t6, 28(sp)                      # 4-byte Folded Spill
	li	s0, 0
	slti	t3, t2, 128
	li	t4, 128
	lui	a5, 4
	sw	a3, 24(sp)                      # 4-byte Folded Spill
	slli	a6, s5, 3
	slli	t1, s5, 5
	srli	s2, s5, 4
	fmv.w.x	fa6, t0
	lui	t0, 797408
	czero.nez	t4, t4, t3
	czero.eqz	t2, t2, t3
	add	t3, a1, t1
	addi	t5, a5, -1916
	addi	t6, a5, -1912
	addi	s1, a5, -1908
	addi	s3, a5, -1904
	mv	a3, a0
	mv	a0, s4
	addi	s4, a5, -1900
	mv	s9, s5
	addi	s5, a5, -1896
	mv	a4, s6
	addi	s6, a5, -1892
	addi	s7, a5, -1280
	addi	s8, a5, -1276
	sw	s9, 224(sp)                     # 4-byte Folded Spill
	addi	s9, a5, -1272
	sw	s10, 244(sp)                    # 4-byte Folded Spill
	addi	s10, a5, -1268
	addi	s11, a5, -1264
	sw	ra, 316(sp)                     # 4-byte Folded Spill
	addi	ra, a5, -1260
	fmv.w.x	fa7, t0
	addi	t0, a5, -1256
	or	t2, t2, t4
	sw	t2, 168(sp)                     # 4-byte Folded Spill
	addi	t2, a5, -1252
	add	t5, t3, t5
	sw	t5, 60(sp)                      # 4-byte Folded Spill
	add	t6, t3, t6
	sw	t6, 56(sp)                      # 4-byte Folded Spill
	add	s1, t3, s1
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	add	s3, t3, s3
	sw	s3, 48(sp)                      # 4-byte Folded Spill
	add	s4, t3, s4
	sw	s4, 44(sp)                      # 4-byte Folded Spill
	add	s5, t3, s5
	sw	s5, 40(sp)                      # 4-byte Folded Spill
	add	s6, t3, s6
	sw	s6, 36(sp)                      # 4-byte Folded Spill
	add	s7, t3, s7
	sw	s7, 164(sp)                     # 4-byte Folded Spill
	add	s8, t3, s8
	sw	s8, 160(sp)                     # 4-byte Folded Spill
	add	s9, t3, s9
	sw	s9, 156(sp)                     # 4-byte Folded Spill
	lw	s5, 224(sp)                     # 4-byte Folded Reload
	add	s10, t3, s10
	sw	s10, 152(sp)                    # 4-byte Folded Spill
	lw	s10, 244(sp)                    # 4-byte Folded Reload
	add	s11, t3, s11
	sw	s11, 148(sp)                    # 4-byte Folded Spill
	add	ra, t3, ra
	sw	ra, 144(sp)                     # 4-byte Folded Spill
	lw	t6, 316(sp)                     # 4-byte Folded Reload
	add	t0, t3, t0
	sw	t0, 140(sp)                     # 4-byte Folded Spill
	add	t2, t3, t2
	sw	t2, 136(sp)                     # 4-byte Folded Spill
	slli	t0, s2, 8
	add	t5, t0, a4
	addi	t0, a5, -1920
	andi	a6, a6, 96
	add	t0, a1, t0
	slli	t2, a6, 2
	add	t2, t0, t2
	sw	t2, 132(sp)                     # 4-byte Folded Spill
	add	t0, t0, t1
	sw	t0, 32(sp)                      # 4-byte Folded Spill
	slli	a6, a6, 1
	add	a6, a1, a6
	addi	t0, a5, -704
	add	a6, a6, t0
	sw	a6, 128(sp)                     # 4-byte Folded Spill
	slli	s1, a0, 7
	lui	a0, 3
	addi	a4, a0, 128
	fmv.w.x	ft8, zero
	slli	a6, s5, 7
	andi	a6, a6, 1536
	sw	a6, 236(sp)                     # 4-byte Folded Spill
	addi	a6, a5, -1344
	addi	t0, a5, -448
	addi	t1, a5, -1408
	addi	t2, a5, -768
	addi	a5, a5, -192
	add	s3, a1, a6
	add	t0, a1, t0
	andi	a6, s5, 12
	sw	a6, 120(sp)                     # 4-byte Folded Spill
	slli	a6, a6, 8
	add	a6, a6, a1
	srli	t3, s5, 3
	slli	t4, t3, 2
	add	t4, t4, a1
	add	s4, a1, a4
	add	a4, a3, a4
	lw	s8, 28(sp)                      # 4-byte Folded Reload
	add	t3, t3, s8
	sw	t3, 112(sp)                     # 4-byte Folded Spill
	li	a1, 127
	sub	a1, a1, s5
	lui	t3, 782336
	fmv.w.x	ft9, t3
	lui	t3, 258048
	fmv.w.x	ft10, t3
	lui	s6, 260096
	fmv.w.x	ft11, s6
	lui	t3, 32769
	addi	t3, t3, -1
	sw	t3, 108(sp)                     # 4-byte Folded Spill
	lui	t3, 208896
	addi	t3, t3, 1
	sw	t3, 104(sp)                     # 4-byte Folded Spill
	lui	t3, 8
	addi	t3, t3, -512
	sw	t3, 192(sp)                     # 4-byte Folded Spill
	li	t3, 31
	slli	t3, t3, 10
	sw	t3, 188(sp)                     # 4-byte Folded Spill
	add	a0, a3, t1
	add	t4, t4, t1
	sw	t4, 100(sp)                     # 4-byte Folded Spill
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	add	s7, a3, t1
	add	t2, a3, t2
	sw	t2, 212(sp)                     # 4-byte Folded Spill
	add	a5, a3, a5
	sw	a5, 92(sp)                      # 4-byte Folded Spill
	addi	a4, a4, 96
	sw	a4, 208(sp)                     # 4-byte Folded Spill
	srli	a1, a1, 4
	andi	s11, a2, 4
	sw	s3, 124(sp)                     # 4-byte Folded Spill
	add	a2, s3, a2
	sw	a2, 204(sp)                     # 4-byte Folded Spill
	addi	a2, a6, 512
	sw	a2, 88(sp)                      # 4-byte Folded Spill
	slli	a2, a1, 5
	add	a2, a0, a2
	addi	a0, a0, 704
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	sw	s4, 116(sp)                     # 4-byte Folded Spill
	add	t5, s4, t5
	sw	t5, 80(sp)                      # 4-byte Folded Spill
	slli	a0, a1, 6
	slli	a1, a1, 1
	add	a0, s7, a0
	sw	s2, 240(sp)                     # 4-byte Folded Spill
	slli	a3, s2, 1
	sw	a3, 232(sp)                     # 4-byte Folded Spill
	add	a1, a3, a1
	addi	s2, a0, 192
	addi	a0, a2, 736
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 2
	andi	a1, s5, 7
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	or	t4, s5, s8
	srli	s3, s5, 1
	csrr	a1, tmask
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	lui	t5, 4096
	li	s4, 120
	addi	a1, s7, 128
	sw	a1, 200(sp)                     # 4-byte Folded Spill
	sw	s2, 228(sp)                     # 4-byte Folded Spill
	sw	s1, 216(sp)                     # 4-byte Folded Spill
	sw	s7, 96(sp)                      # 4-byte Folded Spill
	sw	t4, 68(sp)                      # 4-byte Folded Spill
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_25 Depth 2
                                        #     Child Loop BB0_62 Depth 2
                                        #     Child Loop BB0_82 Depth 2
                                        #     Child Loop BB0_93 Depth 2
                                        #     Child Loop BB0_101 Depth 2
                                        #       Child Loop BB0_102 Depth 3
	csrr	a1, tmask
	lw	a2, 208(sp)                     # 4-byte Folded Reload
	mv	a3, s5
	lw	t3, 176(sp)                     # 4-byte Folded Reload
	j	.LBB0_16
.LBB0_15:                               # %join_stub184
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a4
	sh	a5, 0(a2)
	sltiu	a4, a3, 960
	addi	a3, a3, 64
	addi	a2, a2, 128
	xori	a4, a4, 1
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_24
.LBB0_16:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a4, 0
	srli	a5, a3, 7
	or	a5, a5, s0
	add	a6, a5, a7
	slti	t1, a6, 1024
	vx_split_n	a5, t1
	beqz	t1, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=2
	slli	a6, a6, 8
	andi	a4, a3, 127
	add	a6, t3, a6
	slli	a4, a4, 1
	add	a4, a6, a4
	lh	a4, 0(a4)
.LBB0_18:                               # %join_stub187
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a5
	li	a5, 0
	sh	a4, -96(a2)
	addi	a6, a3, 16
	srli	a4, a6, 7
	or	a4, a4, s0
	add	t1, a4, a7
	slti	t2, t1, 1024
	vx_split_n	a4, t2
	beqz	t2, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_16 Depth=2
	slli	t1, t1, 8
	andi	a5, a6, 127
	slli	a5, a5, 1
	add	a5, t3, a5
	add	a5, a5, t1
	lh	a5, 0(a5)
.LBB0_20:                               # %join_stub186
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a5, -64(a2)
	addi	a6, a3, 32
	srli	a5, a6, 7
	or	a5, a5, s0
	add	t1, a5, a7
	slti	t2, t1, 1024
	vx_split_n	a5, t2
	beqz	t2, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_16 Depth=2
	slli	t1, t1, 8
	andi	a4, a6, 127
	slli	a4, a4, 1
	add	a4, t3, a4
	add	a4, a4, t1
	lh	a4, 0(a4)
.LBB0_22:                               # %join_stub185
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a5
	li	a5, 0
	sh	a4, -32(a2)
	addi	a6, a3, 48
	srli	a4, a6, 7
	or	a4, a4, s0
	add	t1, a4, a7
	slti	t2, t1, 1024
	vx_split_n	a4, t2
	beqz	t2, .LBB0_15
# %bb.23:                               #   in Loop: Header=BB0_16 Depth=2
	slli	t1, t1, 8
	andi	a5, a6, 127
	slli	a5, a5, 1
	add	a5, t3, a5
	add	a5, a5, t1
	lh	a5, 0(a5)
	j	.LBB0_15
.LBB0_24:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s10, t6
	#NO_APP
	#APP
	csrr	a1, tid
	#NO_APP
	#APP
	csrr	a4, ng
	#NO_APP
	srli	a6, a1, 1
	slli	a3, a1, 1
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	sw	a4, 196(sp)                     # 4-byte Folded Spill
	sub	a2, a2, a4
	andi	a4, a1, 1
	andi	a3, a3, 2
	sw	a3, 292(sp)                     # 4-byte Folded Spill
	slli	a1, a6, 8
	sw	a4, 312(sp)                     # 4-byte Folded Spill
	slli	a5, a4, 2
	or	a3, a1, a5
	lw	a1, 88(sp)                      # 4-byte Folded Reload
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
.LBB0_25:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -512(a3)
	flw	fs9, -504(a3)
	flw	fs10, 0(a3)
	flw	fs11, 8(a3)
	or	a1, a2, t5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s10, t6
	#NO_APP
	addi	a4, a4, 8
	addi	a2, a2, 16
	addi	a3, a3, 16
	bltu	a4, s4, .LBB0_25
# %bb.26:                               #   in Loop: Header=BB0_14 Depth=1
	slli	a1, a6, 5
	lw	a2, 132(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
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
	.insn r 11, 4, 0, zero, s10, t6
	#NO_APP
	slt	a3, t4, s0
	vx_split	a2, a3
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.LCPI0_0)
	fmv.s	fa5, fa6
	bnez	a3, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a3, 32(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a3)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa4
.LBB0_28:                               # %join_stub183
                                        #   in Loop: Header=BB0_14 Depth=1
	slli	a3, a6, 3
	sw	a3, 288(sp)                     # 4-byte Folded Spill
	vx_join	a2
	slt	a3, s0, t4
	vx_split_n	a2, a3
	fmv.s	fa3, fa6
	beqz	a3, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a3, 60(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a3)
	flw	fa3, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa4, fa3
.LBB0_30:                               # %join_stub182
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a2
	addi	a2, s0, 2
	slt	a3, t4, a2
	vx_split	a2, a3
	fmv.s	fa4, fa6
	bnez	a3, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a3, 56(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_32:                               # %join_stub181
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a2
	addi	a2, s0, 3
	slt	a3, t4, a2
	vx_split	a2, a3
	fmv.s	fa5, fa6
	bnez	a3, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a3, 52(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_34:                               # %join_stub180
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a2
	addi	a2, s0, 4
	slt	a3, t4, a2
	vx_split	a2, a3
	fmv.s	fa4, fa6
	bnez	a3, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_36:                               # %join_stub179
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a2
	addi	a2, s0, 5
	slt	a3, t4, a2
	vx_split	a2, a3
	fmv.s	fa5, fa6
	bnez	a3, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa2
.LBB0_38:                               # %join_stub178
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a2
	addi	a2, s0, 6
	slt	a3, t4, a2
	vx_split	a2, a3
	fmv.s	fa4, fa6
	bnez	a3, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a3, 40(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa4, fa4, fa2
.LBB0_40:                               # %join_stub177
                                        #   in Loop: Header=BB0_14 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a2
	addi	a2, s0, 7
	slt	a3, t4, a2
	vx_split	a2, a3
	fmv.s	fa3, fa6
	bnez	a3, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa3, fa3, fa2
.LBB0_42:                               # %join_stub176
                                        #   in Loop: Header=BB0_14 Depth=1
	sw	a6, 296(sp)                     # 4-byte Folded Spill
	sw	a5, 300(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	vx_join	a2
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi1:
	auipc	a2, %pcrel_hi(.LCPI0_1)
	sw	a2, 308(sp)                     # 4-byte Folded Spill
.Lpcrel_hi2:
	auipc	a2, %pcrel_hi(.LCPI0_2)
	sw	a2, 304(sp)                     # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	s8, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi4:
	auipc	a3, %pcrel_hi(.LCPI0_4)
	fsw	fa5, 0(s7)
	#APP
	.insn r 11, 4, 0, zero, s10, t6
	#NO_APP
	lw	a2, 220(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa4, 0(s7)
.Lpcrel_hi5:
	auipc	s5, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi6:
	auipc	t4, %pcrel_hi(.LCPI0_6)
.Lpcrel_hi7:
	auipc	s4, %pcrel_hi(.LCPI0_7)
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(s7)
	#APP
	.insn r 11, 4, 0, zero, s10, t6
	#NO_APP
	flw	fa5, 0(a2)
	flw	fa4, 0(s7)
.Lpcrel_hi8:
	auipc	s7, %pcrel_hi(.LCPI0_8)
.Lpcrel_hi9:
	auipc	t3, %pcrel_hi(.LCPI0_9)
.Lpcrel_hi10:
	auipc	t5, %pcrel_hi(.LCPI0_10)
	fsub.s	fa5, fa5, fa4
	fle.s	a2, fa7, fa5
	fle.s	a4, fa5, ft8
	and	a4, a2, a4
	vx_split_n	a2, a4
.Lpcrel_hi11:
	auipc	ra, %pcrel_hi(.LCPI0_11)
	beqz	a4, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, %pcrel_lo(.Lpcrel_hi3)(s8)
	flw	fa3, %pcrel_lo(.Lpcrel_hi4)(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi5)(s5)
	flw	fa1, %pcrel_lo(.Lpcrel_hi6)(t4)
	fmadd.s	fa4, fa5, fa4, ft9
	fcvt.w.s	a4, fa4, rtz
	fcvt.s.w	fa4, a4
	fmadd.s	fa5, fa4, fa3, fa5
	flw	fa3, %pcrel_lo(.Lpcrel_hi7)(s4)
	fmadd.s	fa5, fa4, fa2, fa5
	flw	fa4, %pcrel_lo(.Lpcrel_hi8)(s7)
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(t3)
	fmadd.s	fa3, fa5, fa3, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(t5)
	fmadd.s	fa4, fa5, fa3, fa4
	fmadd.s	fa4, fa5, fa4, fa2
	flw	fa3, %pcrel_lo(.Lpcrel_hi11)(ra)
	fmadd.s	fa4, fa5, fa4, fa1
	slli	a4, a4, 23
	add	a4, a4, s6
	fmadd.s	fa4, fa5, fa4, fa3
	fmadd.s	fa4, fa5, fa4, ft10
	fmadd.s	fa4, fa5, fa4, ft11
	fmadd.s	fa5, fa5, fa4, ft11
	fmv.w.x	fa4, a4
	fmul.s	fa5, fa5, fa4
	j	.LBB0_59
.LBB0_44:                               #   in Loop: Header=BB0_14 Depth=1
	feq.s	a4, fa5, fa5
	xori	a5, a4, 1
	vx_split	a4, a5
	bnez	a5, .LBB0_58
# %bb.45:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a5, 308(sp)                     # 4-byte Folded Reload
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a5)
	lui	a5, 522240
	fmv.w.x	fa4, a5
	flt.s	a6, fa3, fa5
	vx_split	a5, a6
	bnez	a6, .LBB0_57
# %bb.46:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a6, 304(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi2)(a6)
	flt.s	t1, fa5, fa4
	vx_split	a6, t1
	fmv.w.x	fa4, zero
	bnez	t1, .LBB0_56
# %bb.47:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa4, %pcrel_lo(.Lpcrel_hi3)(s8)
	fmul.s	fa4, fa5, fa4
	fmv.w.x	fa3, zero
	fle.s	t1, fa3, fa4
	xor	t1, t1, zero
	snez	t2, t1
	vx_split	t1, t2
	fmv.s	fa3, ft10
	bnez	t2, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_14 Depth=1
	fmv.s	fa3, ft9
.LBB0_49:                               #   in Loop: Header=BB0_14 Depth=1
	fadd.s	fa4, fa4, fa3
	flw	fa3, %pcrel_lo(.Lpcrel_hi4)(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi5)(s5)
	flw	fa1, %pcrel_lo(.Lpcrel_hi6)(t4)
	flw	fa0, %pcrel_lo(.Lpcrel_hi7)(s4)
	fcvt.w.s	t2, fa4, rtz
	fcvt.s.w	fa4, t2
	fmadd.s	fa5, fa4, fa3, fa5
	flw	fa3, %pcrel_lo(.Lpcrel_hi8)(s7)
	fmadd.s	fa5, fa4, fa2, fa5
	flw	fa4, %pcrel_lo(.Lpcrel_hi9)(t3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi10)(t5)
	fmadd.s	fa1, fa5, fa0, fa1
	fmadd.s	fa3, fa5, fa1, fa3
	fmadd.s	fa4, fa5, fa3, fa4
	fmadd.s	fa4, fa5, fa4, fa2
	flw	fa3, %pcrel_lo(.Lpcrel_hi11)(ra)
	vx_join	t1
	slti	t1, t2, 128
	xori	t6, t1, 1
	fmadd.s	fa4, fa5, fa4, fa3
	fmadd.s	fa4, fa5, fa4, ft10
	fmadd.s	fa4, fa5, fa4, ft11
	fmadd.s	fa5, fa5, fa4, ft11
	vx_split_n	t1, t6
	beqz	t6, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_14 Depth=1
	lui	t2, 520192
	fmv.w.x	fa4, t2
	fmul.s	fa5, fa5, fa4
	fadd.s	fa4, fa5, fa5
	j	.LBB0_55
.LBB0_51:                               #   in Loop: Header=BB0_14 Depth=1
	slti	s1, t2, -126
	slli	t6, t2, 23
	vx_split_n	t2, s1
	beqz	s1, .LBB0_53
# %bb.52:                               #   in Loop: Header=BB0_14 Depth=1
	lui	s1, 309248
	add	t6, t6, s1
	fmv.w.x	fa4, t6
	fmul.s	fa5, fa5, fa4
	lui	t6, 210944
	fmv.w.x	fa4, t6
	fmul.s	fa4, fa5, fa4
	j	.LBB0_54
.LBB0_53:                               #   in Loop: Header=BB0_14 Depth=1
	add	t6, t6, s6
	fmv.w.x	fa4, t6
	fmul.s	fa4, fa5, fa4
.LBB0_54:                               # %join_stub
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t2
.LBB0_55:                               # %join_stub156
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	t1
.LBB0_56:                               # %join_stub157
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a6
.LBB0_57:                               # %join_stub158
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a5
	fmv.s	fa5, fa4
.LBB0_58:                               # %join_stub159
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a4
.LBB0_59:                               # %join_stub175
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a2
	lw	a2, 204(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	lw	a2, 316(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s10, a2
	#NO_APP
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	or	a2, s0, a2
	csrr	a4, tmask
	lw	a5, 112(sp)                     # 4-byte Folded Reload
	lw	a6, 100(sp)                     # 4-byte Folded Reload
	lw	t1, 200(sp)                     # 4-byte Folded Reload
	j	.LBB0_62
.LBB0_60:                               #   in Loop: Header=BB0_62 Depth=2
	flw	fa4, %pcrel_lo(.Lpcrel_hi3)(s8)
	flw	fa3, %pcrel_lo(.Lpcrel_hi4)(a3)
	flw	fa2, %pcrel_lo(.Lpcrel_hi5)(s5)
	flw	fa1, %pcrel_lo(.Lpcrel_hi6)(t4)
	fmadd.s	fa4, fa5, fa4, ft9
	fcvt.w.s	t6, fa4, rtz
	fcvt.s.w	fa4, t6
	fmadd.s	fa5, fa4, fa3, fa5
	flw	fa3, %pcrel_lo(.Lpcrel_hi7)(s4)
	fmadd.s	fa5, fa4, fa2, fa5
	flw	fa4, %pcrel_lo(.Lpcrel_hi8)(s7)
	flw	fa2, %pcrel_lo(.Lpcrel_hi9)(t3)
	fmadd.s	fa3, fa5, fa3, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(t5)
	fmadd.s	fa4, fa5, fa3, fa4
	fmadd.s	fa4, fa5, fa4, fa2
	flw	fa3, %pcrel_lo(.Lpcrel_hi11)(ra)
	fmadd.s	fa4, fa5, fa4, fa1
	slli	t6, t6, 23
	add	t6, t6, s6
	fmadd.s	fa4, fa5, fa4, fa3
	fmadd.s	fa4, fa5, fa4, ft10
	fmadd.s	fa4, fa5, fa4, ft11
	fmadd.s	fa5, fa5, fa4, ft11
	fmv.w.x	fa4, t6
	fmul.s	fa5, fa5, fa4
.LBB0_61:                               # %join_stub173
                                        #   in Loop: Header=BB0_62 Depth=2
	vx_join	t2
	fsw	fa5, 0(t1)
	addi	t1, t1, 64
	addi	a6, a6, 8
	addi	a5, a5, 2
	xor	t2, t1, s2
	seqz	t2, t2
	vx_pred_n	t2, a4
	bnez	t2, .LBB0_80
.LBB0_62:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	t6, a5, a2
	vx_split	t2, t6
	fmv.s	fa5, fa6
	bnez	t6, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_62 Depth=2
	flw	fa5, -640(t1)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(a1)
	fmul.s	fa5, fa5, fa4
.LBB0_64:                               # %join_stub174
                                        #   in Loop: Header=BB0_62 Depth=2
	vx_join	t2
	flw	fa4, 0(a6)
	fsub.s	fa5, fa5, fa4
	fle.s	t2, fa7, fa5
	fle.s	t6, fa5, ft8
	and	t6, t2, t6
	vx_split	t2, t6
	bnez	t6, .LBB0_60
# %bb.65:                               #   in Loop: Header=BB0_62 Depth=2
	feq.s	t6, fa5, fa5
	xori	s1, t6, 1
	vx_split	t6, s1
	bnez	s1, .LBB0_79
# %bb.66:                               #   in Loop: Header=BB0_62 Depth=2
	lw	s1, 308(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi1)(s1)
	flt.s	s2, fa4, fa5
	vx_split	s1, s2
	lui	s9, 522240
	fmv.w.x	fa4, s9
	bnez	s2, .LBB0_78
# %bb.67:                               #   in Loop: Header=BB0_62 Depth=2
	lw	s2, 304(sp)                     # 4-byte Folded Reload
	flw	fa4, %pcrel_lo(.Lpcrel_hi2)(s2)
	flt.s	s6, fa5, fa4
	vx_split	s2, s6
	fmv.w.x	fa4, zero
	bnez	s6, .LBB0_77
# %bb.68:                               #   in Loop: Header=BB0_62 Depth=2
	flw	fa4, %pcrel_lo(.Lpcrel_hi3)(s8)
	fmv.w.x	fa2, zero
	fmul.s	fa3, fa5, fa4
	fle.s	s6, fa2, fa3
	lui	s9, 258048
	fmv.w.x	fa4, s9
	xor	s6, s6, zero
	snez	s9, s6
	vx_split	s6, s9
	fmv.s	fa2, fa4
	bnez	s9, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_62 Depth=2
	lui	s9, 782336
	fmv.w.x	fa2, s9
.LBB0_70:                               #   in Loop: Header=BB0_62 Depth=2
	fadd.s	fa3, fa3, fa2
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(s5)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(t4)
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(s4)
	fcvt.w.s	s9, fa3, rtz
	fcvt.s.w	fa3, s9
	fmadd.s	fa5, fa3, fa2, fa5
	flw	fa2, %pcrel_lo(.Lpcrel_hi8)(s7)
	fmadd.s	fa5, fa3, fa1, fa5
	flw	fa3, %pcrel_lo(.Lpcrel_hi9)(t3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(t5)
	fmadd.s	fa0, fa5, ft0, fa0
	fmadd.s	fa2, fa5, fa0, fa2
	fmadd.s	fa3, fa5, fa2, fa3
	fmadd.s	fa3, fa5, fa3, fa1
	flw	fa2, %pcrel_lo(.Lpcrel_hi11)(ra)
	vx_join	s6
	slti	s6, s9, 128
	xori	s10, s6, 1
	fmadd.s	fa3, fa5, fa3, fa2
	fmadd.s	fa4, fa5, fa3, fa4
	fmadd.s	fa4, fa5, fa4, ft11
	fmadd.s	fa5, fa5, fa4, ft11
	vx_split_n	s6, s10
	beqz	s10, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_62 Depth=2
	lui	s9, 520192
	fmv.w.x	fa4, s9
	fmul.s	fa5, fa5, fa4
	fadd.s	fa4, fa5, fa5
	lw	s10, 244(sp)                    # 4-byte Folded Reload
	j	.LBB0_76
.LBB0_72:                               #   in Loop: Header=BB0_62 Depth=2
	slti	s10, s9, -126
	slli	s9, s9, 23
	sw	s9, 280(sp)                     # 4-byte Folded Spill
	vx_split_n	s9, s10
	sw	s9, 284(sp)                     # 4-byte Folded Spill
	beqz	s10, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_62 Depth=2
	lui	s10, 309248
	lw	s9, 280(sp)                     # 4-byte Folded Reload
	add	s9, s9, s10
	fmv.w.x	fa4, s9
	fmul.s	fa5, fa5, fa4
	lui	s9, 210944
	fmv.w.x	fa4, s9
	fmul.s	fa4, fa5, fa4
	j	.LBB0_75
.LBB0_74:                               #   in Loop: Header=BB0_62 Depth=2
	lui	s10, 260096
	lw	s9, 280(sp)                     # 4-byte Folded Reload
	add	s9, s9, s10
	fmv.w.x	fa4, s9
	fmul.s	fa4, fa5, fa4
.LBB0_75:                               # %join_stub160
                                        #   in Loop: Header=BB0_62 Depth=2
	lw	s9, 284(sp)                     # 4-byte Folded Reload
	vx_join	s9
	lw	s10, 244(sp)                    # 4-byte Folded Reload
.LBB0_76:                               # %join_stub161
                                        #   in Loop: Header=BB0_62 Depth=2
	vx_join	s6
.LBB0_77:                               # %join_stub162
                                        #   in Loop: Header=BB0_62 Depth=2
	vx_join	s2
	lui	s6, 260096
.LBB0_78:                               # %join_stub163
                                        #   in Loop: Header=BB0_62 Depth=2
	vx_join	s1
	fmv.s	fa5, fa4
	lw	s2, 228(sp)                     # 4-byte Folded Reload
.LBB0_79:                               # %join_stub164
                                        #   in Loop: Header=BB0_62 Depth=2
	vx_join	t6
	j	.LBB0_61
.LBB0_80:                               #   in Loop: Header=BB0_14 Depth=1
	lw	t5, 316(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s10, t5
	#NO_APP
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a1)
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	flw	fa1, 0(a1)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	fadd.s	fa5, fa5, fa1
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s10, t5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 208(sp)                     # 4-byte Folded Reload
	lw	a3, 224(sp)                     # 4-byte Folded Reload
	lw	t3, 172(sp)                     # 4-byte Folded Reload
	lw	t4, 216(sp)                     # 4-byte Folded Reload
	lw	t6, 108(sp)                     # 4-byte Folded Reload
	lw	s1, 104(sp)                     # 4-byte Folded Reload
	lw	s2, 76(sp)                      # 4-byte Folded Reload
	lui	s4, 817152
	li	s5, 126
	lui	s6, 2048
	li	s7, 125
	li	s8, -1
	j	.LBB0_82
.LBB0_81:                               # %join_stub169
                                        #   in Loop: Header=BB0_82 Depth=2
	vx_join	a4
	sh	a5, 0(a2)
	sltiu	a4, a3, 960
	addi	a3, a3, 64
	addi	a2, a2, 128
	xori	a4, a4, 1
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_90
.LBB0_82:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a4, 0
	srli	a5, a3, 7
	andi	a6, a3, 127
	or	a5, a5, s0
	or	a6, a6, t4
	add	t1, a5, a7
	slti	a5, t1, 1024
	slti	t2, a6, 128
	and	t2, t2, a5
	vx_split_n	a5, t2
	beqz	t2, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_82 Depth=2
	slli	t1, t1, 8
	add	t1, t3, t1
	slli	a6, a6, 1
	add	a6, t1, a6
	lh	a4, 0(a6)
.LBB0_84:                               # %join_stub172
                                        #   in Loop: Header=BB0_82 Depth=2
	vx_join	a5
	li	a5, 0
	sh	a4, -96(a2)
	addi	a4, a3, 16
	srli	a6, a4, 7
	andi	a4, a4, 127
	or	t1, a6, s0
	or	a6, a4, t4
	add	t1, t1, a7
	slti	a4, t1, 1024
	slti	t2, a6, 128
	and	t2, t2, a4
	vx_split_n	a4, t2
	beqz	t2, .LBB0_86
# %bb.85:                               #   in Loop: Header=BB0_82 Depth=2
	slli	t1, t1, 8
	slli	a6, a6, 1
	add	a6, t3, a6
	add	a6, a6, t1
	lh	a5, 0(a6)
.LBB0_86:                               # %join_stub171
                                        #   in Loop: Header=BB0_82 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a5, -64(a2)
	addi	a5, a3, 32
	srli	a6, a5, 7
	andi	a5, a5, 127
	or	t1, a6, s0
	or	a6, a5, t4
	add	t1, t1, a7
	slti	a5, t1, 1024
	slti	t2, a6, 128
	and	t2, t2, a5
	vx_split_n	a5, t2
	beqz	t2, .LBB0_88
# %bb.87:                               #   in Loop: Header=BB0_82 Depth=2
	slli	t1, t1, 8
	slli	a6, a6, 1
	add	a6, t3, a6
	add	a6, a6, t1
	lh	a4, 0(a6)
.LBB0_88:                               # %join_stub170
                                        #   in Loop: Header=BB0_82 Depth=2
	vx_join	a5
	li	a5, 0
	sh	a4, -32(a2)
	addi	a4, a3, 48
	srli	a6, a4, 7
	andi	a4, a4, 127
	or	t1, a6, s0
	or	a6, a4, t4
	add	t1, t1, a7
	slti	a4, t1, 1024
	slti	t2, a6, 128
	and	t2, t2, a4
	vx_split_n	a4, t2
	beqz	t2, .LBB0_81
# %bb.89:                               #   in Loop: Header=BB0_82 Depth=2
	slli	t1, t1, 8
	slli	a6, a6, 1
	add	a6, t3, a6
	add	a6, a6, t1
	lh	a5, 0(a6)
	j	.LBB0_81
.LBB0_90:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s10, t5
	#NO_APP
	csrr	a1, tmask
	lw	a2, 200(sp)                     # 4-byte Folded Reload
	lw	a3, 84(sp)                      # 4-byte Folded Reload
	j	.LBB0_93
.LBB0_91:                               #   in Loop: Header=BB0_93 Depth=2
	slli	a6, t2, 18
	srli	a6, a6, 31
	add	t2, t2, t6
	add	a6, t2, a6
	srli	a6, a6, 13
	or	a4, a6, a4
.LBB0_92:                               # %join_stub168
                                        #   in Loop: Header=BB0_93 Depth=2
	vx_join	a5
	sh	a4, 0(a3)
	addi	a3, a3, 32
	addi	a2, a2, 64
	xor	a4, a3, s2
	seqz	a4, a4
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_100
.LBB0_93:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 0(a2)
	slli	a5, a4, 1
	srli	a4, a4, 31
	srli	t2, a5, 1
	slli	a4, a4, 15
	add	a5, t2, s4
	srli	a5, a5, 24
	sltiu	a6, a5, 15
	vx_split	a5, a6
	bnez	a6, .LBB0_91
# %bb.94:                               #   in Loop: Header=BB0_93 Depth=2
	sltu	t1, t2, s1
	vx_split	a6, t1
	bnez	t1, .LBB0_99
# %bb.95:                               #   in Loop: Header=BB0_93 Depth=2
	srli	t3, t2, 23
	sltiu	t4, t3, 113
	vx_split_n	t1, t4
	beqz	t4, .LBB0_97
# %bb.96:                               #   in Loop: Header=BB0_93 Depth=2
	sub	t4, s5, t3
	slli	t2, t2, 9
	sub	t3, s7, t3
	srli	t2, t2, 9
	sll	t3, s8, t3
	or	t2, t2, s6
	not	t3, t3
	add	t3, t2, t3
	srl	t2, t2, t4
	andi	t2, t2, 1
	add	t2, t3, t2
	srl	t2, t2, t4
	or	a4, t2, a4
	j	.LBB0_98
.LBB0_97:                               #   in Loop: Header=BB0_93 Depth=2
	lui	t3, 522240
	sltu	t3, t3, t2
	slli	t2, t2, 10
	srli	t2, t2, 23
	lw	t4, 192(sp)                     # 4-byte Folded Reload
	or	t2, t2, t4
	czero.eqz	t2, t2, t3
	lw	t4, 188(sp)                     # 4-byte Folded Reload
	czero.nez	t3, t4, t3
	or	a4, t3, a4
	or	a4, t2, a4
.LBB0_98:                               # %join_stub165
                                        #   in Loop: Header=BB0_93 Depth=2
	vx_join	t1
.LBB0_99:                               # %join_stub166
                                        #   in Loop: Header=BB0_93 Depth=2
	vx_join	a6
	j	.LBB0_92
.LBB0_100:                              #   in Loop: Header=BB0_14 Depth=1
	li	s5, 0
	#APP
	.insn r 11, 4, 0, zero, s10, t5
	#NO_APP
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	lw	a6, 296(sp)                     # 4-byte Folded Reload
	add	a1, a6, a1
	lw	a5, 292(sp)                     # 4-byte Folded Reload
	slli	a2, a5, 1
	lw	t1, 288(sp)                     # 4-byte Folded Reload
	slli	a3, t1, 1
	or	a4, t1, a5
	add	a5, t1, a5
	slli	a6, a6, 9
	lw	t4, 128(sp)                     # 4-byte Folded Reload
	add	a2, t4, a2
	slli	a4, a4, 1
	slli	a5, a5, 1
	lw	t2, 184(sp)                     # 4-byte Folded Reload
	add	a6, t2, a6
	slli	s4, a1, 9
	slli	t1, a1, 2
	addi	a1, a1, 2
	add	a2, a2, a3
	sw	a2, 308(sp)                     # 4-byte Folded Spill
	add	a4, t4, a4
	sw	a4, 304(sp)                     # 4-byte Folded Spill
	add	t4, a5, t4
	lw	a2, 300(sp)                     # 4-byte Folded Reload
	add	a2, a6, a2
	sw	a2, 300(sp)                     # 4-byte Folded Spill
	add	s4, t2, s4
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	add	t1, a2, t1
	sw	t1, 296(sp)                     # 4-byte Folded Spill
	slli	s7, a1, 9
	slli	a1, a1, 2
	add	s7, t2, s7
	add	a1, a2, a1
	sw	a1, 292(sp)                     # 4-byte Folded Spill
	addi	a1, s4, 8
	sw	a1, 288(sp)                     # 4-byte Folded Spill
	addi	a1, s4, 16
	sw	a1, 284(sp)                     # 4-byte Folded Spill
	addi	a1, s4, 24
	sw	a1, 280(sp)                     # 4-byte Folded Spill
	addi	a1, s4, 32
	sw	a1, 276(sp)                     # 4-byte Folded Spill
	addi	a1, s4, 40
	sw	a1, 272(sp)                     # 4-byte Folded Spill
	addi	a1, s4, 48
	sw	a1, 268(sp)                     # 4-byte Folded Spill
	addi	a1, s4, 56
	sw	a1, 264(sp)                     # 4-byte Folded Spill
	addi	a1, s7, 8
	sw	a1, 260(sp)                     # 4-byte Folded Spill
	addi	a1, s7, 16
	sw	a1, 256(sp)                     # 4-byte Folded Spill
	addi	a1, s7, 24
	sw	a1, 252(sp)                     # 4-byte Folded Spill
	addi	a1, s7, 32
	sw	a1, 248(sp)                     # 4-byte Folded Spill
	addi	s6, s7, 40
	addi	s2, s7, 48
	addi	a3, s7, 56
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	sub	a1, t0, a1
	lw	s8, 80(sp)                      # 4-byte Folded Reload
.LBB0_101:                              #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_102 Depth 3
	mv	t5, s5
	lw	a2, 312(sp)                     # 4-byte Folded Reload
	or	a6, s5, a2
	lw	a2, 296(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a2)
	lw	a2, 292(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	slli	a6, a6, 2
	add	t3, s4, a6
	add	s5, s7, a6
	lw	ra, 288(sp)                     # 4-byte Folded Reload
	add	ra, ra, a6
	lw	s10, 260(sp)                    # 4-byte Folded Reload
	add	s10, s10, a6
	lw	s9, 284(sp)                     # 4-byte Folded Reload
	add	s9, s9, a6
	lw	a4, 256(sp)                     # 4-byte Folded Reload
	add	a4, a4, a6
	lw	t6, 280(sp)                     # 4-byte Folded Reload
	add	t6, t6, a6
	lw	a5, 252(sp)                     # 4-byte Folded Reload
	add	a5, a5, a6
	lw	a2, 276(sp)                     # 4-byte Folded Reload
	add	a2, a2, a6
	lw	t1, 248(sp)                     # 4-byte Folded Reload
	add	t1, t1, a6
	lw	s1, 272(sp)                     # 4-byte Folded Reload
	add	s1, s1, a6
	add	t2, s6, a6
	flw	fa3, 0(t3)
	flw	fa2, 0(s5)
	flw	fa1, 0(ra)
	flw	fa0, 0(s10)
	lw	t3, 268(sp)                     # 4-byte Folded Reload
	add	t3, t3, a6
	flw	ft4, 0(s9)
	flw	ft5, 0(a4)
	flw	ft6, 0(t6)
	flw	ft7, 0(a5)
	add	a4, s2, a6
	flw	fs0, 0(a2)
	flw	fs1, 0(t1)
	flw	fs3, 0(s1)
	flw	fs4, 0(t2)
	lw	a2, 264(sp)                     # 4-byte Folded Reload
	add	a2, a2, a6
	add	a6, a3, a6
	flw	fs5, 0(t3)
	flw	fs6, 0(a4)
	flw	fs7, 0(a2)
	flw	fs2, 0(a6)
	csrr	s5, tmask
	mv	t3, s8
	lw	ra, 240(sp)                     # 4-byte Folded Reload
	lw	a6, 232(sp)                     # 4-byte Folded Reload
.LBB0_102:                              #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_101 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a2, 0(t3)
	andi	a4, ra, 3
	andi	a5, a6, 8
	addi	a6, a6, 2
	addi	ra, ra, 1
	addi	t3, t3, 256
	or	a5, a5, s3
	or	a4, s11, a4
	slli	a5, a5, 3
	or	a4, a5, a4
	xor	a5, a6, a0
	seqz	a5, a5
	slli	a4, a4, 1
	add	a4, t0, a4
	sh	a2, 0(a4)
	vx_pred_n	a5, s5
	beqz	a5, .LBB0_102
# %bb.103:                              #   in Loop: Header=BB0_101 Depth=2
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
	fmul.s	fa0, fa4, fs3
	fmul.s	fa1, fa5, fs4
	fmul.s	fa2, fa4, fs5
	fmul.s	fa3, fa5, fs6
	fmul.s	fa4, fa4, fs7
	lw	s10, 244(sp)                    # 4-byte Folded Reload
	lw	t6, 316(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s10, t6
	#NO_APP
	lw	a2, 308(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a2)
	lw	a2, 304(sp)                     # 4-byte Folded Reload
	flw	fs9, 8(a2)
	flw	fs10, 32(t4)
	flw	fs11, 40(t4)
	fmul.s	fa5, fa5, fs2
	lw	a2, 236(sp)                     # 4-byte Folded Reload
	or	a2, t5, a2
	slli	a2, a2, 2
	lw	s5, 300(sp)                     # 4-byte Folded Reload
	add	s5, s5, a2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s10, t6
	#NO_APP
	fsw	ft0, 0(s5)
	fsw	ft2, 8(s5)
	fsw	ft4, 16(s5)
	fsw	ft6, 24(s5)
	fsw	ft1, 1024(s5)
	fsw	ft3, 1032(s5)
	fsw	ft5, 1040(s5)
	fsw	ft7, 1048(s5)
	fsw	fs0, 32(s5)
	fsw	fa0, 40(s5)
	fsw	fa2, 48(s5)
	fsw	fa4, 56(s5)
	fsw	fs1, 1056(s5)
	fsw	fa1, 1064(s5)
	fsw	fa3, 1072(s5)
	fsw	fa5, 1080(s5)
	addi	s5, t5, 16
	addi	s8, s8, 32
	li	a2, 112
	bltu	t5, a2, .LBB0_101
# %bb.104:                              #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s10, t6
	#NO_APP
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a2)
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a1)
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a1)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	fsw	fa5, 0(a3)
	#APP
	.insn r 11, 4, 0, zero, s10, t6
	#NO_APP
	lw	s7, 96(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(s7)
	lw	a1, 220(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a1)
	#APP
	.insn r 11, 4, 0, zero, s10, t6
	#NO_APP
	flw	fa5, 0(a3)
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, s10, t6
	#NO_APP
	addi	s0, s0, 8
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	slt	a1, s0, a1
	xori	a1, a1, 1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	vx_pred_n	a1, a2
	lw	s5, 224(sp)                     # 4-byte Folded Reload
	lw	s1, 216(sp)                     # 4-byte Folded Reload
	lui	s6, 260096
	lw	s2, 228(sp)                     # 4-byte Folded Reload
	lw	t4, 68(sp)                      # 4-byte Folded Reload
	lui	t5, 4096
	li	s4, 120
	beqz	a1, .LBB0_14
# %bb.105:                              # %.loopexit.loopexit
	lw	t6, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 20(sp)                      # 4-byte Folded Reload
	lw	s3, 16(sp)                      # 4-byte Folded Reload
	lw	t1, 12(sp)                      # 4-byte Folded Reload
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	j	.LBB0_107
.LBB0_106:
	slli	s1, s4, 7
.LBB0_107:                              # %.loopexit
	slli	a0, s3, 16
	add	a0, s0, a0
	lui	a1, 1
	add	a1, a3, a1
	csrr	a2, tmask
	j	.LBB0_109
.LBB0_108:                              # %join_stub167
                                        #   in Loop: Header=BB0_109 Depth=1
	vx_join	a3
	sltiu	a3, s5, 2032
	addi	s5, s5, 16
	addi	a1, a1, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_111
.LBB0_109:                              # =>This Inner Loop Header: Depth=1
	srli	a5, s5, 7
	andi	a3, s5, 127
	or	a6, a5, t6
	or	a4, a3, s1
	slti	a3, a6, 128
	slti	a7, a4, 128
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_108
# %bb.110:                              #   in Loop: Header=BB0_109 Depth=1
	slli	a5, a5, 2
	slli	a6, a6, 9
	add	a5, t1, a5
	flw	fa5, 0(a1)
	flw	fa4, 0(a5)
	add	a6, a0, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fdiv.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	j	.LBB0_108
.LBB0_111:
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
