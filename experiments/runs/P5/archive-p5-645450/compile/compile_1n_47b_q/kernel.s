	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.attention,"axR",@progbits
	.globl	attention                       # -- Begin function attention
	.p2align	2
	.type	attention,@function
attention:                              # @attention
# %bb.0:
	addi	sp, sp, -384
	sw	ra, 380(sp)                     # 4-byte Folded Spill
	mv	s9, a0
	sw	a0, 192(sp)
	#APP
	csrr	s11, 3283
	#NO_APP
	#APP
	csrr	s7, 3289
	#NO_APP
	#APP
	csrr	s8, 3295
	#NO_APP
	sltiu	a1, s11, 256
	vx_split_n	a0, a1
	slli	s10, s7, 1
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	beqz	a1, .LBB0_5
# %bb.1:
	#APP
	csrr	a2, 3287
	#NO_APP
	#APP
	csrr	a3, 3286
	#NO_APP
	slli	a1, s11, 1
	add	a1, s8, a1
	slli	a4, a2, 3
	slli	a3, a3, 4
	add	a2, a4, a2
	add	a2, a3, a2
	csrr	a3, tmask
	mv	a4, s11
	j	.LBB0_3
.LBB0_2:                                # %join_stub187
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	a6
	sh	a5, 0(a1)
	add	a4, a4, s7
	add	a1, a1, s10
	sltiu	a5, a4, 256
	xori	a5, a5, 1
	vx_pred_n	a5, a3
	bnez	a5, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	a5, 0
	srli	a7, a4, 4
	add	a7, a2, a7
	slti	t0, a7, 9
	vx_split_n	a6, t0
	beqz	t0, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	andi	a5, a4, 15
	lw	t0, 0(s9)
	slli	a7, a7, 5
	slli	a5, a5, 1
	add	a5, a7, a5
	add	a5, t0, a5
	lh	a5, 0(a5)
	j	.LBB0_2
.LBB0_5:                                # %join_stub188
	slli	a1, s11, 1
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	vx_join	a0
	#APP
	csrr	t6, 3280
	#NO_APP
	#APP
	csrr	s3, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	sltiu	a1, s11, 512
	vx_split_n	a0, a1
	slli	t0, s11, 2
	slli	s2, s7, 2
	sw	a1, 144(sp)                     # 4-byte Folded Spill
	beqz	a1, .LBB0_8
# %bb.6:                                # %.preheader34.preheader
	add	a1, t0, s8
	addi	a1, a1, 512
	csrr	a2, tmask
	mv	a3, s11
.LBB0_7:                                # %.preheader34
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a1)
	add	a3, a3, s7
	add	a1, a1, s2
	sltiu	a4, a3, 512
	vx_pred	a4, a2
	bnez	a4, .LBB0_7
.LBB0_8:                                # %join_stub186
	vx_join	a0
	li	a0, 5
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	slli	a0, a0, 9
	addi	a1, s8, 2047
	sltiu	a3, s11, 16
	vx_split_n	a2, a3
	sw	a3, 160(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_11
# %bb.9:                                # %.preheader32.preheader
	add	a4, t0, a0
	csrr	a3, tmask
	add	a4, s8, a4
	lui	a5, 1046528
	mv	a6, s11
.LBB0_10:                               # %.preheader32
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s7
	add	a4, a4, s2
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub185
	addi	a3, a1, 513
	sw	a3, 184(sp)                     # 4-byte Folded Spill
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a3
	beqz	a3, .LBB0_14
# %bb.12:                               # %.preheader30.preheader
	add	a3, a0, t0
	add	a3, a3, s8
	addi	a3, a3, 64
	csrr	a4, tmask
	mv	a5, s11
.LBB0_13:                               # %.preheader30
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s7
	add	a3, a3, s2
	sltiu	a6, a5, 16
	vx_pred	a6, a4
	bnez	a6, .LBB0_13
.LBB0_14:                               # %join_stub184
	addi	a3, a1, 577
	sw	a3, 8(sp)                       # 4-byte Folded Spill
	vx_join	a2
	li	s4, 0
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	addi	t1, a1, 641
	addi	a2, a1, 1409
	sw	a2, 180(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 1473
	sw	a2, 176(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 1537
	sw	a2, 172(sp)                     # 4-byte Folded Spill
	lui	t2, 1
	addi	a2, a1, 1541
	sw	a2, 168(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 1545
	sw	a2, 72(sp)                      # 4-byte Folded Spill
	addi	a2, a1, 1549
	sw	a2, 164(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 1553
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	addi	a2, a1, 1557
	sw	a2, 64(sp)                      # 4-byte Folded Spill
	addi	a2, a1, 1561
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1565
	sw	a1, 56(sp)                      # 4-byte Folded Spill
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	add	a1, a0, a1
	add	a2, t0, a0
	slli	a3, s11, 5
	slli	s5, s7, 5
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	add	t0, s8, t0
	lui	t3, 2
	fmv.w.x	fs1, zero
	lui	a4, 1046528
	lui	a5, 256000
	#APP
	csrr	a6, 3286
	#NO_APP
	addi	a7, t2, 64
	add	a1, a1, s8
	add	t4, s8, a2
	add	a0, a0, a3
	add	t2, t0, t2
	sw	t2, 52(sp)                      # 4-byte Folded Spill
	addi	a2, t3, -1472
	addi	a3, t3, 576
	fmv.w.x	fs2, a4
	fmv.w.x	fs3, a5
	add	a7, s8, a7
	sw	a7, 48(sp)                      # 4-byte Folded Spill
	addi	a4, a1, 128
	sw	a4, 44(sp)                      # 4-byte Folded Spill
	addi	a4, t4, 384
	sw	a4, 40(sp)                      # 4-byte Folded Spill
	addi	a4, t4, 896
	sw	a4, 116(sp)                     # 4-byte Folded Spill
	add	a0, a0, s8
	addi	a1, a1, 1600
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	add	a2, t0, a2
	sw	a2, 32(sp)                      # 4-byte Folded Spill
	sw	t0, 124(sp)                     # 4-byte Folded Spill
	add	a3, t0, a3
	addi	a1, a0, 412
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1052
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	slli	s0, a6, 4
	addi	a0, t4, 960
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	addi	a0, t4, 1024
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	sw	a3, 112(sp)                     # 4-byte Folded Spill
	addi	a0, a3, 64
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	addi	a0, s0, 16
	sw	a0, 132(sp)                     # 4-byte Folded Spill
	sw	t4, 120(sp)                     # 4-byte Folded Spill
	addi	a0, t4, 64
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	sw	s9, 128(sp)                     # 4-byte Folded Spill
	sw	s11, 140(sp)                    # 4-byte Folded Spill
	sw	t6, 156(sp)                     # 4-byte Folded Spill
	sw	s3, 152(sp)                     # 4-byte Folded Spill
	sw	t1, 88(sp)                      # 4-byte Folded Spill
	sw	s5, 148(sp)                     # 4-byte Folded Spill
	sw	s0, 136(sp)                     # 4-byte Folded Spill
	sw	s8, 84(sp)                      # 4-byte Folded Spill
	sw	s10, 76(sp)                     # 4-byte Folded Spill
	j	.LBB0_17
.LBB0_15:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
.LBB0_16:                               # %join_stub164
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	addi	s4, s4, 8
.LBB0_17:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_23 Depth 2
                                        #     Child Loop BB0_26 Depth 2
                                        #     Child Loop BB0_32 Depth 2
                                        #     Child Loop BB0_49 Depth 2
                                        #     Child Loop BB0_55 Depth 2
                                        #     Child Loop BB0_60 Depth 2
                                        #     Child Loop BB0_64 Depth 2
                                        #     Child Loop BB0_68 Depth 2
                                        #     Child Loop BB0_70 Depth 2
                                        #     Child Loop BB0_75 Depth 2
                                        #     Child Loop BB0_77 Depth 2
                                        #     Child Loop BB0_81 Depth 2
                                        #     Child Loop BB0_84 Depth 2
                                        #     Child Loop BB0_86 Depth 2
	li	a0, 9
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a0, 132(sp)                     # 4-byte Folded Reload
.LBB0_19:                               #   in Loop: Header=BB0_17 Depth=1
	bge	s4, a0, .LBB0_87
# %bb.20:                               #   in Loop: Header=BB0_17 Depth=1
	sltiu	a0, s11, 128
	vx_split_n	a1, a0
	sw	a0, 188(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_28
# %bb.21:                               # %.preheader29.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	mv	a2, s11
	j	.LBB0_23
.LBB0_22:                               # %join_stub182
                                        #   in Loop: Header=BB0_23 Depth=2
	vx_join	a3
	sh	a4, 0(a1)
	add	a2, a2, s7
	add	a1, a1, s10
	sltiu	a3, a2, 128
	xori	a3, a3, 1
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_25
.LBB0_23:                               # %.preheader29
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a4, 0
	andi	a3, a2, 7
	or	a5, a3, s4
	sltiu	a6, a5, 9
	vx_split_n	a3, a6
	beqz	a6, .LBB0_22
# %bb.24:                               #   in Loop: Header=BB0_23 Depth=2
	lw	a4, 8(s9)
	#APP
	csrr	a6, 3287
	#NO_APP
	srli	a7, a2, 2
	andi	a7, a7, -2
	add	a5, a6, a5
	slli	a6, a6, 3
	add	a5, a6, a5
	slli	a5, a5, 5
	add	a4, a4, a7
	add	a4, a4, a5
	lh	a4, 0(a4)
	j	.LBB0_22
.LBB0_25:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	csrr	s9, tmask
	lw	s5, 80(sp)                      # 4-byte Folded Reload
	lw	s6, 40(sp)                      # 4-byte Folded Reload
	mv	s0, t1
	mv	s1, s11
.LBB0_26:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a0, s5, 240
	slli	a0, a0, 1
	add	s3, s8, a0
	lhu	a0, 0(s3)
	andi	s11, s1, 7
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	s11, s11, 1
	add	s11, s0, s11
	lhu	a0, 0(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 2(s3)
	fmadd.s	fs4, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 16(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 4(s3)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 32(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 6(s3)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 48(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 8(s3)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 64(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 10(s3)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 80(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 12(s3)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 96(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 14(s3)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 112(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 16(s3)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 128(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 18(s3)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 144(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 20(s3)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 160(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 22(s3)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 176(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 24(s3)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 192(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 26(s3)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 208(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s3, s5, 1
	ori	a0, s3, 28
	add	a0, s8, a0
	lhu	a0, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 224(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	ori	a0, s3, 30
	add	a0, s8, a0
	lhu	a0, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	a0, s1, 1
	ori	a0, a0, 240
	add	a0, s0, a0
	lhu	a0, 0(a0)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmadd.s	fa5, fs0, fa0, fs4
	add	s1, s1, s7
	add	s5, s5, s10
	fsw	fa5, 0(s6)
	add	s6, s6, s2
	sltiu	a0, s1, 128
	vx_pred	a0, s9
	bnez	a0, .LBB0_26
# %bb.27:                               # %.loopexit28.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s9, 128(sp)                     # 4-byte Folded Reload
	lw	t6, 156(sp)                     # 4-byte Folded Reload
	lw	s3, 152(sp)                     # 4-byte Folded Reload
	lw	s0, 136(sp)                     # 4-byte Folded Reload
	lw	s5, 148(sp)                     # 4-byte Folded Reload
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	j	.LBB0_29
.LBB0_28:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
.LBB0_29:                               # %join_stub183
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	vx_split_n	s1, a0
	lw	s11, 140(sp)                    # 4-byte Folded Reload
	beqz	a0, .LBB0_51
# %bb.30:                               #   in Loop: Header=BB0_17 Depth=1
	addi	a7, s4, 1
	addi	a0, s4, 2
	addi	a1, s4, 3
	addi	a2, s4, 4
	addi	a3, s4, 5
	addi	a4, s4, 6
	addi	a5, s4, 7
	csrr	a6, tmask
	sltiu	a7, a7, 9
	lw	t0, 28(sp)                      # 4-byte Folded Reload
	lw	t1, 116(sp)                     # 4-byte Folded Reload
	mv	t2, s11
	j	.LBB0_32
.LBB0_31:                               # %join_stub173
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa5, fa5, fa4
	vx_join	t3
	fmax.s	fa5, fa5, fa3
	add	t2, t2, s7
	add	t0, t0, s5
	fsw	fa5, 0(t1)
	add	t1, t1, s2
	sltiu	t3, t2, 16
	xori	t3, t3, 1
	vx_pred_n	t3, a6
	bnez	t3, .LBB0_48
.LBB0_32:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	t3, s0, t2
	slt	t5, t3, s4
	vx_split	t4, t5
	fmv.s	fa5, fs2
	bnez	t5, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa5, -28(t0)
	fmul.s	fa5, fa5, fs3
.LBB0_34:                               # %join_stub180
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	t4
	slt	t4, s4, t3
	and	t5, a7, t4
	vx_split_n	t4, t5
	fmv.s	fa3, fs2
	beqz	t5, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -24(t0)
	fmul.s	fa3, fa4, fs3
.LBB0_36:                               # %join_stub179
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	t4
	sltiu	t4, a0, 9
	slt	t5, t3, a0
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa4, fs2
	beqz	t5, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -20(t0)
	fmul.s	fa4, fa4, fs3
.LBB0_38:                               # %join_stub178
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa5, fa3
	vx_join	t4
	sltiu	t4, a1, 9
	slt	t5, t3, a1
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa5, fs2
	beqz	t5, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa5, -16(t0)
	fmul.s	fa5, fa5, fs3
.LBB0_40:                               # %join_stub177
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	t4
	sltiu	t4, a2, 9
	slt	t5, t3, a2
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa4, fs2
	beqz	t5, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -12(t0)
	fmul.s	fa4, fa4, fs3
.LBB0_42:                               # %join_stub176
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa3, fa5
	vx_join	t4
	sltiu	t4, a3, 9
	slt	t5, t3, a3
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa5, fs2
	beqz	t5, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa5, -8(t0)
	fmul.s	fa5, fa5, fs3
.LBB0_44:                               # %join_stub175
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	t4
	sltiu	t4, a4, 9
	slt	t5, t3, a4
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa4, fs2
	beqz	t5, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -4(t0)
	fmul.s	fa4, fa4, fs3
.LBB0_46:                               # %join_stub174
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa5, fa3, fa5
	vx_join	t4
	sltiu	t4, a5, 9
	slt	t3, t3, a5
	xori	t3, t3, 1
	and	t4, t4, t3
	vx_split_n	t3, t4
	fmv.s	fa3, fs2
	beqz	t4, .LBB0_31
# %bb.47:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, 0(t0)
	fmul.s	fa3, fa3, fs3
	j	.LBB0_31
.LBB0_48:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	csrr	s3, tmask
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	mv	s6, s11
.LBB0_49:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -960(s5)
	flw	fa4, -64(s5)
	fmax.s	fa4, fa5, fa4
	fsub.s	fa0, fa5, fa4
	call	expf
	fsw	fa0, 0(s5)
	add	s6, s6, s7
	add	s5, s5, s2
	sltiu	a0, s6, 16
	vx_pred	a0, s3
	bnez	a0, .LBB0_49
# %bb.50:                               # %.loopexit27.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	t6, 156(sp)                     # 4-byte Folded Reload
	lw	s3, 152(sp)                     # 4-byte Folded Reload
	lw	s5, 148(sp)                     # 4-byte Folded Reload
	j	.LBB0_52
.LBB0_51:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
.LBB0_52:                               # %join_stub181
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	s1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	vx_split_n	s1, a0
	beqz	a0, .LBB0_58
# %bb.53:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	s3, tmask
	lw	s5, 16(sp)                      # 4-byte Folded Reload
	mv	s6, s11
	j	.LBB0_55
.LBB0_54:                               # %join_stub171
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	a1
	slli	a0, a0, 2
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	add	a1, a1, a0
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	flw	fa4, 0(a1)
	flw	fa3, 0(a0)
	fmax.s	fa4, fa4, fa3
	fsub.s	fa0, fa5, fa4
	call	expf
	fsw	fa0, 0(s5)
	add	s6, s6, s7
	add	s5, s5, s2
	sltiu	a0, s6, 128
	xori	a0, a0, 1
	vx_pred_n	a0, s3
	bnez	a0, .LBB0_57
.LBB0_55:                               # %.preheader25
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a1, s6, 7
	srli	a0, s6, 3
	or	a1, a1, s4
	or	a2, a0, s0
	slt	a2, a2, a1
	not	a2, a2
	sltiu	a1, a1, 9
	and	a2, a2, a1
	vx_split_n	a1, a2
	fmv.s	fa5, fs2
	beqz	a2, .LBB0_54
# %bb.56:                               #   in Loop: Header=BB0_55 Depth=2
	flw	fa5, -640(s5)
	fmul.s	fa5, fa5, fs3
	j	.LBB0_54
.LBB0_57:                               # %.loopexit26.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	t6, 156(sp)                     # 4-byte Folded Reload
	lw	s3, 152(sp)                     # 4-byte Folded Reload
	lw	s5, 148(sp)                     # 4-byte Folded Reload
.LBB0_58:                               # %join_stub172
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	s1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_61
# %bb.59:                               # %.preheader23.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	lw	a3, 52(sp)                      # 4-byte Folded Reload
	mv	a4, s11
.LBB0_60:                               # %.preheader23
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -28(a2)
	flw	fa4, -24(a2)
	flw	fa3, -20(a2)
	flw	fa2, -16(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	flw	fa4, -12(a2)
	flw	fa3, -8(a2)
	flw	fa2, -4(a2)
	flw	fa1, 0(a2)
	fadd.s	fa5, fa5, fa4
	fadd.s	fa5, fa5, fa3
	fadd.s	fa5, fa5, fa2
	add	a4, a4, s7
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_60
.LBB0_61:                               # %join_stub170
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_66
# %bb.62:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	csrr	a2, 3287
	#NO_APP
	#APP
	csrr	a3, 3288
	#NO_APP
	csrr	a1, tmask
	slli	a4, a2, 3
	add	a2, a4, a2
	slli	a3, a3, 5
	lw	a4, 36(sp)                      # 4-byte Folded Reload
	mv	a5, s11
	j	.LBB0_64
.LBB0_63:                               # %join_stub168
                                        #   in Loop: Header=BB0_64 Depth=2
	vx_join	a7
	sh	a6, 0(a4)
	add	a5, a5, s7
	add	a4, a4, s10
	sltiu	a6, a5, 256
	xori	a6, a6, 1
	vx_pred_n	a6, a1
	bnez	a6, .LBB0_66
.LBB0_64:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a6, 0
	srli	a7, a5, 5
	andi	t0, a5, 31
	or	t1, a7, s4
	or	t0, t0, a3
	add	t1, t1, a2
	slti	a7, t1, 9
	slti	t2, t0, 16
	and	t2, t2, a7
	vx_split_n	a7, t2
	beqz	t2, .LBB0_63
# %bb.65:                               #   in Loop: Header=BB0_64 Depth=2
	lw	a6, 16(s9)
	slli	t1, t1, 5
	add	a6, a6, t1
	slli	t0, t0, 1
	add	a6, a6, t0
	lh	a6, 0(a6)
	j	.LBB0_63
.LBB0_66:                               # %join_stub169
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	lw	a0, 144(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, a0
	beqz	a0, .LBB0_72
# %bb.67:                               # %.preheader21.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	sw	s4, 100(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 188(sp)                     # 4-byte Folded Spill
	lw	s5, 124(sp)                     # 4-byte Folded Reload
	mv	s6, s11
	lw	s10, 72(sp)                     # 4-byte Folded Reload
	lw	s3, 68(sp)                      # 4-byte Folded Reload
	lw	s1, 64(sp)                      # 4-byte Folded Reload
	lw	s0, 60(sp)                      # 4-byte Folded Reload
	lw	s8, 56(sp)                      # 4-byte Folded Reload
	lw	s4, 48(sp)                      # 4-byte Folded Reload
.LBB0_68:                               # %.preheader21
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs4, 512(s5)
	srli	a0, s6, 3
	andi	s9, s6, 480
	andi	a0, a0, -4
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	add	a1, a1, s9
	lw	a2, 176(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	flw	fs5, 0(a0)
	flw	fa0, 0(a1)
	andi	s11, s6, 31
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	s11, s11, 1
	add	s11, s4, s11
	lhu	a0, 0(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	add	a0, a0, s9
	flw	fa5, 0(a0)
	fmul.s	fa4, fs0, fa0
	fmadd.s	fs4, fs4, fs5, fa4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 64(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s10, s9
	flw	fa5, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 128(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	add	a0, a0, s9
	flw	fa5, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 192(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s3, s9
	flw	fa5, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 256(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s1, s9
	flw	fa5, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 320(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s0, s9
	flw	fa5, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 384(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	s9, s8, s9
	flw	fa5, 0(s9)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 448(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmadd.s	fa5, fs0, fa0, fs4
	lui	a0, 1
	add	a0, s5, a0
	add	s6, s6, s7
	add	s5, s5, s2
	fsw	fa5, 576(a0)
	sltiu	a0, s6, 512
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	bnez	a0, .LBB0_68
# %bb.69:                               #   in Loop: Header=BB0_17 Depth=1
	lw	t6, 156(sp)                     # 4-byte Folded Reload
	lw	s3, 152(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	csrr	a0, tmask
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	lw	s11, 140(sp)                    # 4-byte Folded Reload
	mv	a2, s11
	lw	s8, 84(sp)                      # 4-byte Folded Reload
	lui	a7, 2
	lw	s0, 136(sp)                     # 4-byte Folded Reload
.LBB0_70:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -2048(a1)
	add	a2, a2, s7
	sltiu	a3, a2, 512
	fsw	fa5, 0(a1)
	add	a1, a1, s2
	vx_pred	a3, a0
	bnez	a3, .LBB0_70
# %bb.71:                               # %.loopexit20.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s9, 128(sp)                     # 4-byte Folded Reload
	lw	s10, 76(sp)                     # 4-byte Folded Reload
	lw	s4, 100(sp)                     # 4-byte Folded Reload
	lw	s5, 148(sp)                     # 4-byte Folded Reload
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	j	.LBB0_73
.LBB0_72:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	lw	s8, 84(sp)                      # 4-byte Folded Reload
	lui	a7, 2
	lw	s0, 136(sp)                     # 4-byte Folded Reload
.LBB0_73:                               # %join_stub167
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	t1, 88(sp)                      # 4-byte Folded Reload
	beqz	a1, .LBB0_78
# %bb.74:                               # %.preheader19.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	lw	a4, 112(sp)                     # 4-byte Folded Reload
	mv	a5, s11
.LBB0_75:                               # %.preheader19
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s7
	add	a3, a3, s2
	add	a2, a2, s2
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s2
	vx_pred	a6, a1
	bnez	a6, .LBB0_75
# %bb.76:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	csrr	a1, tmask
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	lw	a3, 108(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_77:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 896(a2)
	flw	fa4, 0(a2)
	flw	fa3, 1472(a2)
	add	a4, a4, s7
	add	a2, a2, s2
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_77
	j	.LBB0_79
.LBB0_78:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
.LBB0_79:                               # %join_stub166
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_82
# %bb.80:                               # %.preheader16.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	mv	a3, s11
.LBB0_81:                               # %.preheader16
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	a4, a2, a7
	flw	fa5, -1472(a4)
	add	a3, a3, s7
	sltiu	a4, a3, 512
	fsw	fa5, 512(a2)
	add	a2, a2, s2
	vx_pred	a4, a1
	bnez	a4, .LBB0_81
.LBB0_82:                               # %join_stub165
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_15
# %bb.83:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_84:                               # %.preheader
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s7
	add	a2, a2, s2
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_84
# %bb.85:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	csrr	a1, tmask
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_86:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s7
	add	a2, a2, s2
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s2
	vx_pred	a5, a1
	bnez	a5, .LBB0_86
	j	.LBB0_16
.LBB0_87:
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_92
# %bb.88:
	#APP
	csrr	a2, 3288
	#NO_APP
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	add	s8, s8, a1
	addi	a1, s8, 512
	slli	a2, a2, 5
	csrr	a3, tmask
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_90
.LBB0_89:                               # %join_stub
                                        #   in Loop: Header=BB0_90 Depth=1
	vx_join	a4
	add	s11, s11, s7
	add	a1, a1, s2
	sltiu	a4, s11, 512
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_92
.LBB0_90:                               # =>This Inner Loop Header: Depth=1
	srli	a7, s11, 5
	andi	a4, s11, 31
	or	a5, a7, s0
	or	a6, a4, a2
	slti	a4, a5, 9
	slti	t0, a6, 16
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_89
# %bb.91:                               #   in Loop: Header=BB0_90 Depth=1
	flw	fa5, 0(a1)
	slli	a7, a7, 2
	lw	t0, 24(s9)
	add	a7, t2, a7
	flw	fa4, 0(a7)
	#APP
	csrr	a7, 3287
	#NO_APP
	slli	a6, a6, 2
	fdiv.s	fa5, fa5, fa4
	slli	t1, a7, 3
	add	a5, a7, a5
	add	a5, t1, a5
	slli	a5, a5, 6
	add	a6, t0, a6
	add	a5, a6, a5
	fsw	fa5, 0(a5)
	j	.LBB0_89
.LBB0_92:                               # %join_stub163
	vx_join	a0
	lw	ra, 380(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 384
	ret
.Lfunc_end0:
	.size	attention, .Lfunc_end0-attention
                                        # -- End function
	.globl	__vx_kentry_attention
	.type	__vx_kentry_attention,@function
.set __vx_kentry_attention, attention
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym attention
