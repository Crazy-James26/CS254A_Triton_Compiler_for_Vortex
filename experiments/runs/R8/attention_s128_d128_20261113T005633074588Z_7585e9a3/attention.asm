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
	csrr	a1, 3288
	#NO_APP
	sw	a1, 252(sp)
	#APP
	csrr	t4, 3283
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
	sw	a4, 72(sp)                      # 4-byte Folded Spill
	addi	s7, s6, 256
	slli	s0, a2, 4
	slli	a2, s7, 4
	sw	a3, 228(sp)                     # 4-byte Folded Spill
	bnez	a3, .LBB0_2
# %bb.1:
	lw	a4, 72(sp)                      # 4-byte Folded Reload
	add	a4, a4, s0
	lui	a5, 524288
	addi	a5, a5, 1
	#APP
	.insn r 11, 6, 0, a5, s7, a5
	#NO_APP
	mv	t6, a0
	#APP
	.insn r4 43, 0, 0, t6, a2, a3, a4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	lui	a5, 1
	#APP
	.insn r 11, 4, 0, zero, s7, s5
	#NO_APP
	slli	s4, t4, 2
	li	a6, 2047
	addi	a4, a5, 64
	add	a3, s4, a0
	sub	a6, a6, t4
	add	a5, a3, a5
	srli	a6, a6, 4
	add	a7, a3, a4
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
	lui	a6, 3
	lui	a7, 1046528
	add	a5, a3, a6
	addi	a6, a6, 64
	sw	a5, 224(sp)                     # 4-byte Folded Spill
	sw	a7, 0(a5)
	add	t0, a0, a6
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	add	a5, t0, s4
	sw	a5, 184(sp)                     # 4-byte Folded Spill
	sw	zero, 0(a5)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	addi	t1, s0, 16
	blez	t1, .LBB0_72
# %bb.5:
	sw	t0, 4(sp)                       # 4-byte Folded Spill
	sw	t3, 8(sp)                       # 4-byte Folded Spill
	sw	t2, 12(sp)                      # 4-byte Folded Spill
	sw	zero, 60(sp)                    # 4-byte Folded Spill
	slti	t2, t1, 128
	li	t3, 128
	lui	a6, 4
	sw	t4, 188(sp)                     # 4-byte Folded Spill
	lw	t4, 188(sp)                     # 4-byte Folded Reload
	slli	t4, t4, 3
	lw	t0, 188(sp)                     # 4-byte Folded Reload
	slli	t0, t0, 5
	fmv.w.x	fs2, a7
	czero.nez	a7, t3, t2
	czero.eqz	t1, t1, t2
	addi	t2, a6, -1920
	andi	t3, t4, 96
	add	t4, a0, t0
	addi	t5, a6, -1916
	addi	t6, a6, -1912
	sw	s0, 16(sp)                      # 4-byte Folded Spill
	addi	s0, a6, -1908
	addi	s1, a6, -1904
	addi	s2, a6, -1900
	addi	s3, a6, -1896
	sw	s4, 248(sp)                     # 4-byte Folded Spill
	addi	s4, a6, -1892
	sw	s7, 232(sp)                     # 4-byte Folded Spill
	addi	s7, a6, -1280
	addi	s8, a6, -1276
	addi	s9, a6, -1272
	addi	s10, a6, -1268
	addi	s11, a6, -1264
	addi	ra, a6, -1260
	addi	a5, a6, -1256
	or	a7, t1, a7
	sw	a7, 180(sp)                     # 4-byte Folded Spill
	addi	a7, a6, -1252
	add	t2, a0, t2
	add	t5, t4, t5
	sw	t5, 64(sp)                      # 4-byte Folded Spill
	add	t6, t4, t6
	sw	t6, 52(sp)                      # 4-byte Folded Spill
	add	s0, t4, s0
	sw	s0, 48(sp)                      # 4-byte Folded Spill
	add	s1, t4, s1
	sw	s1, 44(sp)                      # 4-byte Folded Spill
	add	s2, t4, s2
	sw	s2, 40(sp)                      # 4-byte Folded Spill
	add	s3, t4, s3
	sw	s3, 36(sp)                      # 4-byte Folded Spill
	add	s4, t4, s4
	sw	s4, 32(sp)                      # 4-byte Folded Spill
	add	s7, t4, s7
	sw	s7, 176(sp)                     # 4-byte Folded Spill
	lw	t5, 232(sp)                     # 4-byte Folded Reload
	add	s8, t4, s8
	sw	s8, 172(sp)                     # 4-byte Folded Spill
	add	s9, t4, s9
	sw	s9, 168(sp)                     # 4-byte Folded Spill
	add	s10, t4, s10
	sw	s10, 164(sp)                    # 4-byte Folded Spill
	add	s11, t4, s11
	sw	s11, 160(sp)                    # 4-byte Folded Spill
	add	ra, t4, ra
	sw	ra, 156(sp)                     # 4-byte Folded Spill
	add	a5, t4, a5
	sw	a5, 152(sp)                     # 4-byte Folded Spill
	add	a7, t4, a7
	sw	a7, 148(sp)                     # 4-byte Folded Spill
	lw	t4, 188(sp)                     # 4-byte Folded Reload
	slli	a5, t3, 2
	add	a5, t2, a5
	sw	a5, 144(sp)                     # 4-byte Folded Spill
	add	t0, t2, t0
	sw	t0, 28(sp)                      # 4-byte Folded Spill
	slli	a5, t4, 28
	srli	a5, a5, 30
	slli	a7, a5, 11
	add	a4, a4, a7
	slli	t3, t3, 1
	add	t3, a0, t3
	addi	a7, a6, -704
	add	a7, t3, a7
	sw	a7, 140(sp)                     # 4-byte Folded Spill
	lui	a7, 3
	addi	s0, a7, 128
	add	s0, a0, s0
.Lpcrel_hi0:
	auipc	a7, %pcrel_hi(_ZZ20attention_transposedE6cycles)
	addi	a7, a7, %pcrel_lo(.Lpcrel_hi0)
	slli	t0, t4, 1
	add	t2, a7, t0
	add	t0, t0, a0
	addi	a7, a6, -1344
	add	t3, a0, a7
	slli	a5, a5, 10
	srli	a7, t4, 3
	slli	t1, a7, 2
	add	t1, t1, a0
	add	a5, a5, a0
	add	a0, a4, a0
	addi	a4, a2, 1
	sw	a4, 24(sp)                      # 4-byte Folded Spill
	addi	a2, a2, 2
	sw	a2, 20(sp)                      # 4-byte Folded Spill
	slli	a1, a1, 7
	sw	a1, 56(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs3, zero
	addi	a1, a6, -1408
	addi	a2, a6, -768
	addi	a4, a6, -448
	lw	t6, 16(sp)                      # 4-byte Folded Reload
	add	a7, a7, t6
	sw	a7, 132(sp)                     # 4-byte Folded Spill
	li	a6, 127
	sub	a6, a6, t4
	lui	a7, 524288
	addi	a7, a7, 1
	sw	a7, 68(sp)                      # 4-byte Folded Spill
	lui	a7, 522240
	fmv.w.x	fs4, a7
	lui	a7, 782336
	fmv.w.x	fa5, a7
	fsw	fa5, 76(sp)                     # 4-byte Folded Spill
	lui	a7, 258048
	fmv.w.x	fs6, a7
	add	t0, t0, a1
	add	t1, t1, a1
	sw	t1, 128(sp)                     # 4-byte Folded Spill
	add	s1, a3, a1
	add	a2, a3, a2
	sw	a2, 220(sp)                     # 4-byte Folded Spill
	sw	a3, 0(sp)                       # 4-byte Folded Spill
	add	a3, a3, a4
	sw	a3, 120(sp)                     # 4-byte Folded Spill
	srli	a1, a6, 4
	sw	t3, 136(sp)                     # 4-byte Folded Spill
	lw	s4, 248(sp)                     # 4-byte Folded Reload
	add	s4, t3, s4
	slli	a2, a1, 5
	add	a2, t0, a2
	addi	a3, t0, 704
	sw	a3, 112(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 6
	addi	a3, a5, 512
	sw	a3, 108(sp)                     # 4-byte Folded Spill
	add	a1, s1, a1
	addi	a0, a0, 960
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	addi	s3, a1, 192
	addi	s2, a2, 736
	andi	a0, t4, 12
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	andi	a0, t4, 7
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	or	s7, t4, t6
	addi	a0, t4, -16
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	li	s10, 120
	lui	s9, 256
	li	s11, 112
	sw	t2, 192(sp)                     # 4-byte Folded Spill
	addi	t2, t2, 16
	sw	t2, 80(sp)                      # 4-byte Folded Spill
	addi	a0, s1, 128
	sw	a0, 216(sp)                     # 4-byte Folded Spill
	lw	s8, 60(sp)                      # 4-byte Folded Reload
	sw	s1, 124(sp)                     # 4-byte Folded Spill
	sw	s4, 116(sp)                     # 4-byte Folded Spill
	sw	s7, 92(sp)                      # 4-byte Folded Spill
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_13 Depth 2
                                        #     Child Loop BB0_15 Depth 2
                                        #     Child Loop BB0_53 Depth 2
                                        #     Child Loop BB0_67 Depth 2
                                        #     Child Loop BB0_69 Depth 2
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	add	a0, s8, a0
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, t5, a1
	#NO_APP
	mv	t6, s0
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, s5
	#NO_APP
	sltiu	a1, t4, 2
	vx_split_n	a0, a1
	beqz	a1, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	lhu	a1, 0(a1)
	slli	a2, a1, 1
	srli	a3, a1, 7
	andi	a4, a2, 124
	or	a3, a4, a3
	srli	a4, a1, 4
	slli	a1, a1, 2
	andi	a4, a4, 4
	andi	a2, a2, 2
	add	a1, s0, a1
	or	a2, a4, a2
	slli	a3, a3, 3
	or	a2, a3, a2
	slli	a2, a2, 1
	add	a2, s0, a2
	flw	fa5, 0(a1)
	flw	fa4, 0(a2)
	fsw	fa5, 0(a2)
	fsw	fa4, 0(a1)
.LBB0_10:                               # %join_stub170
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	sltiu	a1, t4, 6
	vx_split_n	a0, a1
	beqz	a1, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	lhu	a1, 4(a1)
	slli	a2, a1, 1
	srli	a3, a1, 7
	srli	a4, a1, 4
	srli	a5, a1, 1
	andi	a6, a2, 124
	andi	a4, a4, 4
	andi	a5, a5, 4
	or	a3, a6, a3
	srli	a6, a6, 5
	slli	a3, a3, 3
	or	a3, a3, a4
	andi	a4, a3, 124
	or	a6, a4, a6
	slli	a6, a6, 3
	or	a5, a6, a5
	srli	a6, a1, 6
	slli	a1, a1, 2
	andi	a2, a2, 2
	andi	a6, a6, 4
	add	a1, s0, a1
	or	a6, a6, a2
	or	a3, a3, a2
	srli	a4, a4, 5
	slli	a3, a3, 1
	add	a3, s0, a3
	or	a2, a5, a2
	andi	a5, a5, 124
	or	a4, a5, a4
	slli	a2, a2, 1
	slli	a4, a4, 3
	add	a2, s0, a2
	or	a4, a4, a6
	slli	a4, a4, 1
	add	a4, s0, a4
	flw	fa5, 0(a1)
	flw	fa4, 0(a3)
	flw	fa3, 0(a2)
	flw	fa2, 0(a4)
	fsw	fa5, 0(a3)
	fsw	fa4, 0(a2)
	fsw	fa3, 0(a4)
	fsw	fa2, 0(a1)
.LBB0_12:                               # %join_stub169
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	csrr	a0, tmask
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	lw	a2, 88(sp)                      # 4-byte Folded Reload
.LBB0_13:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lhu	a3, 0(a1)
	addi	a2, a2, 16
	addi	a1, a1, 32
	slli	a4, a3, 1
	srli	a5, a3, 7
	srli	a6, a3, 4
	srli	a7, a3, 1
	srli	t0, a3, 6
	srli	t1, a3, 3
	srli	t2, a3, 5
	andi	t3, a4, 124
	andi	a6, a6, 4
	andi	a7, a7, 4
	andi	t0, t0, 4
	andi	t1, t1, 4
	andi	t2, t2, 4
	or	a5, t3, a5
	srli	t3, t3, 5
	slli	t4, a5, 3
	srli	a5, a5, 1
	or	a6, t4, a6
	andi	a5, a5, 4
	andi	t4, a6, 124
	or	t3, t4, t3
	srli	t4, t4, 5
	slli	t3, t3, 3
	or	a7, t3, a7
	andi	t3, a7, 124
	or	t4, t3, t4
	srli	t3, t3, 5
	slli	t4, t4, 3
	or	t0, t4, t0
	andi	t4, t0, 124
	or	t3, t4, t3
	srli	t4, t4, 5
	slli	t3, t3, 3
	or	t1, t3, t1
	andi	t3, t1, 124
	or	t4, t3, t4
	srli	t3, t3, 5
	slli	t4, t4, 3
	or	a5, t4, a5
	andi	t4, a5, 124
	or	t3, t4, t3
	slli	t3, t3, 3
	or	t2, t3, t2
	srli	t3, a3, 2
	andi	a4, a4, 2
	andi	t3, t3, 4
	or	t3, t3, a4
	or	a6, a6, a4
	or	a7, a7, a4
	or	t0, t0, a4
	or	t1, t1, a4
	or	a5, a5, a4
	srli	t4, t4, 5
	or	a4, t2, a4
	andi	t2, t2, 124
	or	t2, t2, t4
	sltiu	t4, a2, 44
	slli	a3, a3, 2
	add	a3, s0, a3
	slli	a6, a6, 1
	add	a6, s0, a6
	slli	a7, a7, 1
	add	a7, s0, a7
	slli	t0, t0, 1
	add	t0, s0, t0
	flw	fa5, 0(a3)
	flw	fa4, 0(a6)
	flw	fa3, 0(a7)
	flw	fa2, 0(t0)
	slli	t1, t1, 1
	add	t1, s0, t1
	slli	a5, a5, 1
	add	a5, s0, a5
	slli	a4, a4, 1
	slli	t2, t2, 3
	add	a4, s0, a4
	or	t2, t2, t3
	slli	t2, t2, 1
	add	t2, s0, t2
	flw	fa1, 0(t1)
	flw	fa0, 0(a5)
	flw	ft0, 0(a4)
	flw	ft1, 0(t2)
	fsw	fa5, 0(a6)
	fsw	fa4, 0(a7)
	fsw	fa3, 0(t0)
	fsw	fa2, 0(t1)
	fsw	fa1, 0(a5)
	fsw	fa0, 0(a4)
	fsw	ft0, 0(t2)
	fsw	ft1, 0(a3)
	vx_pred	t4, a0
	bnez	t4, .LBB0_13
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
	sub	a0, s0, a0
	slli	a3, a2, 2
	andi	a1, a1, 2
	sw	a1, 200(sp)                     # 4-byte Folded Spill
	slli	a1, a5, 8
	andi	a3, a3, 4
	sw	a3, 204(sp)                     # 4-byte Folded Spill
	or	a3, a1, a3
	lw	a1, 108(sp)                     # 4-byte Folded Reload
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
	bltu	a4, s10, .LBB0_15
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
	slt	a2, s7, s8
	vx_split	a1, a2
.Lpcrel_hi1:
	auipc	a0, %pcrel_hi(.LCPI0_0)
	fmv.s	fa5, fs2
	bnez	a2, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa4, %pcrel_lo(.Lpcrel_hi1)(a0)
	fmul.s	fa5, fa5, fa4
.LBB0_18:                               # %join_stub168
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a2, a5, 3
	sw	a2, 196(sp)                     # 4-byte Folded Spill
	vx_join	a1
	slt	a2, s8, s7
	vx_split_n	a1, a2
	fmv.s	fa3, fs2
	beqz	a2, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa3, %pcrel_lo(.Lpcrel_hi1)(a0)
	fmul.s	fa3, fa4, fa3
.LBB0_20:                               # %join_stub167
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	addi	a1, s8, 2
	slt	a2, s7, a1
	vx_split	a1, a2
	fmv.s	fa4, fs2
	bnez	a2, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_22:                               # %join_stub166
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa5, fa3
	vx_join	a1
	addi	a1, s8, 3
	slt	a2, s7, a1
	vx_split	a1, a2
	fmv.s	fa5, fs2
	bnez	a2, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a0)
	fmul.s	fa5, fa5, fa2
.LBB0_24:                               # %join_stub165
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, s8, 4
	slt	a2, s7, a1
	vx_split	a1, a2
	fmv.s	fa4, fs2
	bnez	a2, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_26:                               # %join_stub164
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa5
	vx_join	a1
	addi	a1, s8, 5
	slt	a2, s7, a1
	vx_split	a1, a2
	fmv.s	fa5, fs2
	bnez	a2, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	fa5, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a0)
	fmul.s	fa5, fa5, fa2
.LBB0_28:                               # %join_stub163
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa3, fa3, fa4
	vx_join	a1
	addi	a1, s8, 6
	slt	a2, s7, a1
	vx_split	a1, a2
	fmv.s	fa4, fs2
	bnez	a2, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	flw	fa4, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a0)
	fmul.s	fa4, fa4, fa2
.LBB0_30:                               # %join_stub162
                                        #   in Loop: Header=BB0_6 Depth=1
	fmax.s	fa5, fa3, fa5
	vx_join	a1
	addi	a1, s8, 7
	slt	a2, s7, a1
	vx_split	a1, a2
	fmv.s	fa3, fs2
	bnez	a2, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	flw	fa3, 0(a2)
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a0)
	fmul.s	fa3, fa3, fa2
.LBB0_32:                               # %join_stub161
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	a5, 208(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	vx_join	a1
	fmax.s	fa5, fa5, fa3
.Lpcrel_hi2:
	auipc	a1, %pcrel_hi(.LCPI0_1)
.Lpcrel_hi3:
	auipc	a2, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi4:
	auipc	a7, %pcrel_hi(.LCPI0_3)
.Lpcrel_hi5:
	auipc	t0, %pcrel_hi(.LCPI0_4)
.Lpcrel_hi6:
	auipc	t1, %pcrel_hi(.LCPI0_5)
.Lpcrel_hi7:
	auipc	t2, %pcrel_hi(.LCPI0_6)
	fsw	fa5, 0(s1)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a3, 224(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a3)
	flw	fa4, 0(s1)
.Lpcrel_hi8:
	auipc	t3, %pcrel_hi(.LCPI0_7)
.Lpcrel_hi9:
	auipc	a4, %pcrel_hi(.LCPI0_8)
	sw	a4, 248(sp)                     # 4-byte Folded Spill
.Lpcrel_hi10:
	auipc	a4, %pcrel_hi(.LCPI0_9)
	sw	a4, 244(sp)                     # 4-byte Folded Spill
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(s1)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	flw	fa4, 0(a3)
	flw	fa3, 0(s1)
.Lpcrel_hi11:
	auipc	a3, %pcrel_hi(.LCPI0_10)
	sw	a3, 240(sp)                     # 4-byte Folded Spill
.Lpcrel_hi12:
	auipc	a3, %pcrel_hi(.LCPI0_11)
	sw	a3, 236(sp)                     # 4-byte Folded Spill
	lui	a3, 260096
	fmv.w.x	fa5, a3
	fsub.s	fa3, fa4, fa3
	feq.s	a3, fa3, fa3
	xori	a3, a3, 1
	vx_split	t4, a3
	lui	a4, 520192
	fmv.w.x	fa4, a4
	bnez	a3, .LBB0_46
# %bb.33:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a1)
	flt.s	a4, fa2, fa3
	vx_split	a3, a4
	lui	a5, 522240
	fmv.w.x	fa2, a5
	bnez	a4, .LBB0_45
# %bb.34:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a2)
	flt.s	a5, fa3, fa2
	vx_split	a4, a5
	fmv.w.x	fa2, zero
	bnez	a5, .LBB0_44
# %bb.35:                               #   in Loop: Header=BB0_6 Depth=1
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a7)
	fmv.w.x	fa0, zero
	fmul.s	fa1, fa3, fa2
	fle.s	a5, fa0, fa1
	lui	a6, 258048
	fmv.w.x	fa2, a6
	xor	a5, a5, zero
	snez	a6, a5
	vx_split	a5, a6
	fmv.s	fa0, fa2
	bnez	a6, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a6, 782336
	fmv.w.x	fa0, a6
.LBB0_37:                               #   in Loop: Header=BB0_6 Depth=1
	fadd.s	fa1, fa1, fa0
	flw	fa0, %pcrel_lo(.Lpcrel_hi5)(t0)
	flw	ft0, %pcrel_lo(.Lpcrel_hi6)(t1)
	flw	ft1, %pcrel_lo(.Lpcrel_hi7)(t2)
	flw	ft2, %pcrel_lo(.Lpcrel_hi8)(t3)
	fcvt.w.s	a6, fa1, rtz
	fcvt.s.w	fa1, a6
	fmadd.s	fa3, fa1, fa0, fa3
	lw	t5, 248(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi9)(t5)
	fmadd.s	fa3, fa1, ft0, fa3
	lw	t5, 244(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi10)(t5)
	lw	t5, 240(sp)                     # 4-byte Folded Reload
	flw	ft0, %pcrel_lo(.Lpcrel_hi11)(t5)
	fmadd.s	ft1, fa3, ft2, ft1
	fmadd.s	fa0, fa3, ft1, fa0
	fmadd.s	fa1, fa3, fa0, fa1
	fmadd.s	fa1, fa3, fa1, ft0
	lw	t5, 236(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi12)(t5)
	vx_join	a5
	slti	a5, a6, 128
	xori	t5, a5, 1
	fmadd.s	fa1, fa3, fa1, fa0
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	a5, t5
	beqz	t5, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_6 Depth=1
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
	j	.LBB0_43
.LBB0_39:                               #   in Loop: Header=BB0_6 Depth=1
	mv	ra, a7
	slti	t6, a6, -126
	slli	t5, a6, 23
	vx_split_n	a6, t6
	beqz	t6, .LBB0_41
# %bb.40:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a7, 309248
	add	t5, t5, a7
	fmv.w.x	fa2, t5
	fmul.s	fa3, fa3, fa2
	lui	a7, 210944
	fmv.w.x	fa2, a7
	fmul.s	fa2, fa3, fa2
	j	.LBB0_42
.LBB0_41:                               #   in Loop: Header=BB0_6 Depth=1
	lui	a7, 260096
	add	t5, t5, a7
	fmv.w.x	fa2, t5
	fmul.s	fa2, fa3, fa2
.LBB0_42:                               # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	mv	a7, ra
.LBB0_43:                               # %join_stub150
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_44:                               # %join_stub151
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
.LBB0_45:                               # %join_stub152
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a3
	fmv.s	fa3, fa2
.LBB0_46:                               # %join_stub160
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t4
	fsw	fa3, 0(s4)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	or	t4, s8, a3
	csrr	t5, tmask
	lw	t6, 132(sp)                     # 4-byte Folded Reload
	lw	ra, 128(sp)                     # 4-byte Folded Reload
	lw	s7, 216(sp)                     # 4-byte Folded Reload
	j	.LBB0_53
.LBB0_47:                               #   in Loop: Header=BB0_53 Depth=2
	fadd.s	fa2, fa2, fa1
	flw	fa1, %pcrel_lo(.Lpcrel_hi5)(t0)
	flw	fa0, %pcrel_lo(.Lpcrel_hi6)(t1)
	flw	ft0, %pcrel_lo(.Lpcrel_hi7)(t2)
	flw	ft1, %pcrel_lo(.Lpcrel_hi8)(t3)
	fcvt.w.s	s1, fa2, rtz
	fcvt.s.w	fa2, s1
	fmadd.s	fa3, fa2, fa1, fa3
	lw	s4, 248(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi9)(s4)
	fmadd.s	fa3, fa2, fa0, fa3
	lw	s4, 244(sp)                     # 4-byte Folded Reload
	flw	fa2, %pcrel_lo(.Lpcrel_hi10)(s4)
	lw	s4, 240(sp)                     # 4-byte Folded Reload
	flw	fa0, %pcrel_lo(.Lpcrel_hi11)(s4)
	fmadd.s	ft0, fa3, ft1, ft0
	fmadd.s	fa1, fa3, ft0, fa1
	fmadd.s	fa2, fa3, fa1, fa2
	fmadd.s	fa2, fa3, fa2, fa0
	lw	s4, 236(sp)                     # 4-byte Folded Reload
	flw	fa1, %pcrel_lo(.Lpcrel_hi12)(s4)
	vx_join	a6
	slti	a6, s1, 128
	xori	s4, a6, 1
	fmadd.s	fa2, fa3, fa2, fa1
	fmadd.s	fa2, fa3, fa2, fs6
	fmadd.s	fa2, fa3, fa2, fa5
	fmadd.s	fa3, fa3, fa2, fa5
	vx_split_n	a6, s4
	beqz	s4, .LBB0_60
# %bb.48:                               #   in Loop: Header=BB0_53 Depth=2
	fmul.s	fa3, fa3, fa4
	fadd.s	fa2, fa3, fa3
.LBB0_49:                               # %join_stub154
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a6
.LBB0_50:                               # %join_stub155
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a5
.LBB0_51:                               # %join_stub156
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a4
	fmv.s	fa3, fa2
.LBB0_52:                               # %join_stub158
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a3
	fsw	fa3, 0(s7)
	addi	s7, s7, 64
	addi	ra, ra, 8
	addi	t6, t6, 2
	xor	a3, s7, s3
	seqz	a3, a3
	vx_pred_n	a3, t5
	bnez	a3, .LBB0_64
.LBB0_53:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a4, t6, t4
	vx_split	a3, a4
	fmv.s	fa3, fs2
	bnez	a4, .LBB0_55
# %bb.54:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa3, -640(s7)
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(a0)
	fmul.s	fa3, fa3, fa2
.LBB0_55:                               # %join_stub159
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	a3
	flw	fa2, 0(ra)
	fsub.s	fa3, fa3, fa2
	feq.s	a3, fa3, fa3
	xori	a4, a3, 1
	vx_split	a3, a4
	bnez	a4, .LBB0_52
# %bb.56:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi2)(a1)
	flt.s	a5, fa2, fa3
	vx_split	a4, a5
	fmv.s	fa2, fs4
	bnez	a5, .LBB0_51
# %bb.57:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi3)(a2)
	flt.s	a6, fa3, fa2
	vx_split	a5, a6
	fmv.s	fa2, fs3
	bnez	a6, .LBB0_50
# %bb.58:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa2, %pcrel_lo(.Lpcrel_hi4)(a7)
	fmul.s	fa2, fa3, fa2
	fle.s	a6, fs3, fa2
	xor	a6, a6, zero
	snez	s1, a6
	vx_split	a6, s1
	fmv.s	fa1, fs6
	bnez	s1, .LBB0_47
# %bb.59:                               #   in Loop: Header=BB0_53 Depth=2
	flw	fa1, 76(sp)                     # 4-byte Folded Reload
	j	.LBB0_47
.LBB0_60:                               #   in Loop: Header=BB0_53 Depth=2
	mv	s10, t3
	mv	t3, t2
	mv	t2, t1
	mv	t1, t0
	mv	t0, a7
	slti	a7, s1, -126
	slli	s4, s1, 23
	vx_split_n	s1, a7
	beqz	a7, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_53 Depth=2
	lui	a7, 309248
	add	s4, s4, a7
	fmv.w.x	fa2, s4
	fmul.s	fa3, fa3, fa2
	lui	a7, 210944
	fmv.w.x	fa2, a7
	fmul.s	fa2, fa3, fa2
	j	.LBB0_63
.LBB0_62:                               #   in Loop: Header=BB0_53 Depth=2
	lui	a7, 260096
	add	s4, s4, a7
	fmv.w.x	fa2, s4
	fmul.s	fa2, fa3, fa2
.LBB0_63:                               # %join_stub153
                                        #   in Loop: Header=BB0_53 Depth=2
	vx_join	s1
	mv	a7, t0
	mv	t0, t1
	mv	t1, t2
	mv	t2, t3
	mv	t3, s10
	li	s10, 120
	j	.LBB0_49
.LBB0_64:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	flw	fa2, 0(a0)
	lw	a0, 148(sp)                     # 4-byte Folded Reload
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
	lw	a2, 232(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	add	a0, s8, a0
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a2, a1
	#NO_APP
	mv	t6, s0
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	lw	a3, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_66:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a2, s5
	#NO_APP
	csrr	s1, tmask
	lw	s7, 216(sp)                     # 4-byte Folded Reload
	lw	s4, 112(sp)                     # 4-byte Folded Reload
.LBB0_67:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s7)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	sh	a0, 0(s4)
	addi	s4, s4, 32
	addi	s7, s7, 64
	xor	a0, s4, s2
	seqz	a0, a0
	vx_pred_n	a0, s1
	beqz	a0, .LBB0_67
# %bb.68:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a1, 100(sp)                     # 4-byte Folded Reload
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
	sub	a0, s0, a0
	lw	a7, 140(sp)                     # 4-byte Folded Reload
	add	a2, a7, a2
	slli	a3, a3, 1
	slli	a4, a4, 1
	slli	a1, a1, 2
	lw	t0, 204(sp)                     # 4-byte Folded Reload
	or	a6, a6, t0
	add	a2, a2, a5
	add	a3, a7, a3
	add	a4, a4, a7
	lw	a5, 136(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	add	a6, a1, a6
	li	a7, -16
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
	flw	fs7, 56(a6)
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
	fmul.s	fa5, fs5, fs7
	or	a1, a0, s9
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
	bltu	a7, s11, .LBB0_69
# %bb.70:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a1)
	lw	s4, 116(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(s4)
	lw	a0, 220(sp)                     # 4-byte Folded Reload
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa4, fa5, fa3
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	fsw	fa5, 0(a2)
	#APP
	.insn r 11, 4, 0, zero, s6, s5
	#NO_APP
	lw	s1, 124(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(s1)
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
	addi	s8, s8, 8
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	slt	a0, s8, a0
	xori	a0, a0, 1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	vx_pred_n	a0, a1
	lw	t4, 188(sp)                     # 4-byte Folded Reload
	lw	t5, 232(sp)                     # 4-byte Folded Reload
	lw	s7, 92(sp)                      # 4-byte Folded Reload
	beqz	a0, .LBB0_6
# %bb.71:                               # %.loopexit.loopexit
	lw	s0, 16(sp)                      # 4-byte Folded Reload
	lw	t2, 12(sp)                      # 4-byte Folded Reload
	lw	t3, 8(sp)                       # 4-byte Folded Reload
	lw	t0, 4(sp)                       # 4-byte Folded Reload
	lw	a3, 0(sp)                       # 4-byte Folded Reload
	lw	t1, 56(sp)                      # 4-byte Folded Reload
	j	.LBB0_73
.LBB0_72:
	slli	t1, a1, 7
.LBB0_73:                               # %.loopexit
	slli	a0, t3, 16
	add	a0, t2, a0
	lui	a1, 1
	add	a1, a3, a1
	csrr	a2, tmask
	j	.LBB0_75
.LBB0_74:                               # %join_stub157
                                        #   in Loop: Header=BB0_75 Depth=1
	vx_join	a3
	sltiu	a3, t4, 2032
	addi	t4, t4, 16
	addi	a1, a1, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_77
.LBB0_75:                               # =>This Inner Loop Header: Depth=1
	srli	a5, t4, 7
	andi	a3, t4, 127
	or	a6, a5, s0
	or	a4, a3, t1
	slti	a3, a6, 128
	slti	a7, a4, 128
	and	a7, a3, a7
	vx_split_n	a3, a7
	beqz	a7, .LBB0_74
# %bb.76:                               #   in Loop: Header=BB0_75 Depth=1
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
	j	.LBB0_74
.LBB0_77:
	lw	ra, 460(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 464
	ret
.Lfunc_end0:
	.size	attention_transposed, .Lfunc_end0-attention_transposed
                                        # -- End function
	.type	_ZZ20attention_transposedE6cycles,@object # @_ZZ20attention_transposedE6cycles
	.section	.rodata._ZZ20attention_transposedE6cycles,"a",@progbits
	.p2align	2, 0x0
_ZZ20attention_transposedE6cycles:
	.half	170                             # 0xaa
	.half	171                             # 0xab
	.half	34                              # 0x22
	.half	35                              # 0x23
	.half	102                             # 0x66
	.half	103                             # 0x67
	.half	238                             # 0xee
	.half	239                             # 0xef
	.half	2                               # 0x2
	.half	3                               # 0x3
	.half	6                               # 0x6
	.half	7                               # 0x7
	.half	10                              # 0xa
	.half	11                              # 0xb
	.half	14                              # 0xe
	.half	15                              # 0xf
	.half	18                              # 0x12
	.half	19                              # 0x13
	.half	22                              # 0x16
	.half	23                              # 0x17
	.half	26                              # 0x1a
	.half	27                              # 0x1b
	.half	30                              # 0x1e
	.half	31                              # 0x1f
	.half	38                              # 0x26
	.half	39                              # 0x27
	.half	42                              # 0x2a
	.half	43                              # 0x2b
	.half	46                              # 0x2e
	.half	47                              # 0x2f
	.half	50                              # 0x32
	.half	51                              # 0x33
	.half	54                              # 0x36
	.half	55                              # 0x37
	.half	58                              # 0x3a
	.half	59                              # 0x3b
	.half	62                              # 0x3e
	.half	63                              # 0x3f
	.half	74                              # 0x4a
	.half	75                              # 0x4b
	.half	78                              # 0x4e
	.half	79                              # 0x4f
	.half	86                              # 0x56
	.half	87                              # 0x57
	.half	90                              # 0x5a
	.half	91                              # 0x5b
	.half	94                              # 0x5e
	.half	95                              # 0x5f
	.half	106                             # 0x6a
	.half	107                             # 0x6b
	.half	110                             # 0x6e
	.half	111                             # 0x6f
	.half	118                             # 0x76
	.half	119                             # 0x77
	.half	122                             # 0x7a
	.half	123                             # 0x7b
	.half	126                             # 0x7e
	.half	127                             # 0x7f
	.half	174                             # 0xae
	.half	175                             # 0xaf
	.half	182                             # 0xb6
	.half	183                             # 0xb7
	.half	190                             # 0xbe
	.half	191                             # 0xbf
	.half	222                             # 0xde
	.half	223                             # 0xdf
	.half	254                             # 0xfe
	.half	255                             # 0xff
	.zero	888
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	2                               # 0x2
	.half	2                               # 0x2
	.half	8                               # 0x8
	.half	8                               # 0x8
	.half	8                               # 0x8
	.half	8                               # 0x8
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	2                               # 0x2
	.half	0                               # 0x0
	.half	6                               # 0x6
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	60                              # 0x3c
	.word	68                              # 0x44
	.word	512                             # 0x200
	.size	_ZZ20attention_transposedE6cycles, 1068

	.globl	__vx_kentry_attention_transposed
	.type	__vx_kentry_attention_transposed,@function
.set __vx_kentry_attention_transposed, attention_transposed
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym attention_transposed
