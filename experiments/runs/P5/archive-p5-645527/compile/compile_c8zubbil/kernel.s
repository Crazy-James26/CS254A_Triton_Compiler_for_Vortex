	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.attention,"axR",@progbits
	.globl	attention                       # -- Begin function attention
	.p2align	2
	.type	attention,@function
attention:                              # @attention
# %bb.0:
	addi	sp, sp, -352
	sw	ra, 348(sp)                     # 4-byte Folded Spill
	mv	s5, a0
	sw	a0, 168(sp)
	#APP
	csrr	s6, 3283
	#NO_APP
	#APP
	csrr	s8, 3289
	#NO_APP
	#APP
	csrr	s11, 3295
	#NO_APP
	sltiu	a1, s6, 256
	vx_split_n	a0, a1
	slli	s10, s8, 1
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	beqz	a1, .LBB0_5
# %bb.1:
	#APP
	csrr	a2, 3287
	#NO_APP
	#APP
	csrr	a3, 3286
	#NO_APP
	slli	a1, s6, 1
	add	a1, s11, a1
	slli	a4, a2, 3
	slli	a3, a3, 4
	add	a2, a4, a2
	add	a2, a3, a2
	csrr	a3, tmask
	mv	a4, s6
	j	.LBB0_3
.LBB0_2:                                # %join_stub159
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	a6
	sh	a5, 0(a1)
	add	a4, a4, s8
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
	lw	t0, 0(s5)
	slli	a7, a7, 5
	slli	a5, a5, 1
	add	a5, a7, a5
	add	a5, t0, a5
	lh	a5, 0(a5)
	j	.LBB0_2
.LBB0_5:                                # %join_stub160
	slli	a1, s6, 1
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	vx_join	a0
	#APP
	csrr	t6, 3280
	#NO_APP
	#APP
	csrr	s2, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a2
	slli	a0, s6, 2
	slli	s9, s8, 2
	beqz	a2, .LBB0_8
# %bb.6:                                # %.preheader32.preheader
	add	a2, a0, s11
	addi	a2, a2, 512
	csrr	a3, tmask
	mv	a4, s6
.LBB0_7:                                # %.preheader32
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s8
	add	a2, a2, s9
	sltiu	a5, a4, 256
	vx_pred	a5, a3
	bnez	a5, .LBB0_7
.LBB0_8:                                # %join_stub158
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	sltiu	a2, s6, 16
	vx_split_n	a1, a2
	sw	a2, 124(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_11
# %bb.9:                                # %.preheader30.preheader
	add	a3, a0, s11
	csrr	a2, tmask
	addi	a3, a3, 1536
	lui	a4, 1046528
	mv	a5, s6
.LBB0_10:                               # %.preheader30
                                        # =>This Inner Loop Header: Depth=1
	sw	a4, 0(a3)
	add	a5, a5, s8
	add	a3, a3, s9
	sltiu	a6, a5, 16
	vx_pred	a6, a2
	bnez	a6, .LBB0_10
.LBB0_11:                               # %join_stub157
	addi	a2, s11, 1536
	sw	a2, 148(sp)                     # 4-byte Folded Spill
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, a2
	beqz	a2, .LBB0_14
# %bb.12:                               # %.preheader28.preheader
	add	a2, a0, s11
	addi	a2, a2, 1600
	csrr	a3, tmask
	mv	a4, s6
.LBB0_13:                               # %.preheader28
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s8
	add	a2, a2, s9
	sltiu	a5, a4, 16
	vx_pred	a5, a3
	bnez	a5, .LBB0_13
.LBB0_14:                               # %join_stub156
	addi	a2, s11, 1600
	sw	a2, 8(sp)                       # 4-byte Folded Spill
	vx_join	a1
	li	s7, 0
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	addi	s0, s11, 1664
	addi	a1, s11, 2047
	add	a6, a0, s11
	li	a0, 19
	slli	a2, s6, 5
	slli	s3, s8, 5
	lui	a3, 1046528
	lui	a4, 256000
	#APP
	csrr	a5, 3286
	#NO_APP
	addi	a7, a1, 385
	sw	a7, 144(sp)                     # 4-byte Folded Spill
	addi	a7, a1, 449
	sw	a7, 140(sp)                     # 4-byte Folded Spill
	addi	a7, a1, 513
	sw	a7, 136(sp)                     # 4-byte Folded Spill
	addi	a7, a1, 517
	sw	a7, 72(sp)                      # 4-byte Folded Spill
	addi	a7, a1, 521
	sw	a7, 132(sp)                     # 4-byte Folded Spill
	addi	a7, a1, 525
	sw	a7, 68(sp)                      # 4-byte Folded Spill
	addi	a7, a1, 529
	sw	a7, 128(sp)                     # 4-byte Folded Spill
	addi	a7, a1, 533
	sw	a7, 64(sp)                      # 4-byte Folded Spill
	addi	a7, a1, 537
	sw	a7, 56(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 541
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	add	a1, s0, a1
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 1920
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	slli	a0, a0, 7
	add	a2, a2, s11
	addi	a1, a6, 512
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 1600
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	fmv.w.x	fs1, a3
	fmv.w.x	fs2, a4
	sw	a6, 4(sp)                       # 4-byte Folded Spill
	add	a6, a6, a0
	addi	a1, a2, 1948
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	add	a0, a2, a0
	addi	a1, a6, 64
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 128
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 640
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 156
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	addi	a0, a6, 768
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	sw	a6, 88(sp)                      # 4-byte Folded Spill
	addi	a0, a6, 704
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	slli	a5, a5, 4
	sw	a5, 164(sp)                     # 4-byte Folded Spill
	addi	a5, a5, 16
	sw	a5, 100(sp)                     # 4-byte Folded Spill
	fmv.w.x	fs3, zero
	sw	s5, 96(sp)                      # 4-byte Folded Spill
	sw	s6, 108(sp)                     # 4-byte Folded Spill
	sw	t6, 120(sp)                     # 4-byte Folded Spill
	sw	s2, 116(sp)                     # 4-byte Folded Spill
	sw	s3, 112(sp)                     # 4-byte Folded Spill
	sw	s11, 76(sp)                     # 4-byte Folded Spill
	sw	s0, 104(sp)                     # 4-byte Folded Spill
	sw	s10, 156(sp)                    # 4-byte Folded Spill
	j	.LBB0_17
.LBB0_15:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
.LBB0_16:                               # %join_stub137
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	addi	s7, s7, 8
.LBB0_17:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_23 Depth 2
                                        #     Child Loop BB0_26 Depth 2
                                        #     Child Loop BB0_32 Depth 2
                                        #     Child Loop BB0_49 Depth 2
                                        #     Child Loop BB0_55 Depth 2
                                        #     Child Loop BB0_60 Depth 2
                                        #     Child Loop BB0_64 Depth 2
                                        #     Child Loop BB0_68 Depth 2
                                        #     Child Loop BB0_72 Depth 2
                                        #     Child Loop BB0_74 Depth 2
                                        #     Child Loop BB0_78 Depth 2
                                        #     Child Loop BB0_80 Depth 2
	li	a0, 9
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a0, 100(sp)                     # 4-byte Folded Reload
.LBB0_19:                               #   in Loop: Header=BB0_17 Depth=1
	bge	s7, a0, .LBB0_81
# %bb.20:                               #   in Loop: Header=BB0_17 Depth=1
	sltiu	a0, s6, 128
	vx_split_n	a1, a0
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_28
# %bb.21:                               # %.preheader27.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	sw	a1, 160(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	mv	a2, s6
	j	.LBB0_23
.LBB0_22:                               # %join_stub154
                                        #   in Loop: Header=BB0_23 Depth=2
	vx_join	a3
	sh	a4, 0(a1)
	add	a2, a2, s8
	add	a1, a1, s10
	sltiu	a3, a2, 128
	xori	a3, a3, 1
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_25
.LBB0_23:                               # %.preheader27
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a4, 0
	andi	a3, a2, 7
	or	a5, a3, s7
	sltiu	a6, a5, 9
	vx_split_n	a3, a6
	beqz	a6, .LBB0_22
# %bb.24:                               #   in Loop: Header=BB0_23 Depth=2
	lw	a4, 8(s5)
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
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	csrr	s1, tmask
	lw	s5, 60(sp)                      # 4-byte Folded Reload
	lw	s6, 48(sp)                      # 4-byte Folded Reload
	lw	s2, 108(sp)                     # 4-byte Folded Reload
.LBB0_26:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a0, s5, 240
	slli	a0, a0, 1
	add	s4, s11, a0
	lhu	a0, 0(s4)
	andi	s3, s2, 7
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	s3, s3, 1
	add	s3, s0, s3
	lhu	a0, 0(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 2(s4)
	fmadd.s	fs4, fs0, fa0, fs3
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 16(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 4(s4)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 32(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 6(s4)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 48(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 8(s4)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 64(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 10(s4)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 80(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 12(s4)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 96(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 14(s4)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 112(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 16(s4)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 128(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 18(s4)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 144(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 20(s4)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 160(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 22(s4)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 176(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 24(s4)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 192(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 26(s4)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 208(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s4, s5, 1
	ori	a0, s4, 28
	add	a0, s11, a0
	lhu	a0, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 224(s3)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	ori	a0, s4, 30
	add	a0, s11, a0
	lhu	a0, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	a0, s2, 1
	ori	a0, a0, 240
	add	a0, s0, a0
	lhu	a0, 0(a0)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmadd.s	fa5, fs0, fa0, fs4
	add	s2, s2, s8
	add	s5, s5, s10
	fsw	fa5, 0(s6)
	add	s6, s6, s9
	sltiu	a0, s2, 128
	vx_pred	a0, s1
	bnez	a0, .LBB0_26
# %bb.27:                               # %.loopexit26.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s5, 96(sp)                      # 4-byte Folded Reload
	lw	s6, 108(sp)                     # 4-byte Folded Reload
	lw	t6, 120(sp)                     # 4-byte Folded Reload
	lw	s2, 116(sp)                     # 4-byte Folded Reload
	lw	s3, 112(sp)                     # 4-byte Folded Reload
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	j	.LBB0_29
.LBB0_28:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
.LBB0_29:                               # %join_stub155
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	lw	a0, 124(sp)                     # 4-byte Folded Reload
	vx_split_n	s1, a0
	beqz	a0, .LBB0_51
# %bb.30:                               #   in Loop: Header=BB0_17 Depth=1
	addi	a7, s7, 1
	addi	a0, s7, 2
	addi	a1, s7, 3
	addi	a2, s7, 4
	addi	a3, s7, 5
	addi	a4, s7, 6
	addi	a5, s7, 7
	csrr	a6, tmask
	sltiu	a7, a7, 9
	lw	t0, 36(sp)                      # 4-byte Folded Reload
	lw	t1, 88(sp)                      # 4-byte Folded Reload
	mv	t2, s6
	j	.LBB0_32
.LBB0_31:                               # %join_stub145
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa5, fa5, fa4
	vx_join	t3
	fmax.s	fa5, fa5, fa3
	add	t2, t2, s8
	add	t0, t0, s3
	fsw	fa5, 0(t1)
	add	t1, t1, s9
	sltiu	t3, t2, 16
	xori	t3, t3, 1
	vx_pred_n	t3, a6
	bnez	t3, .LBB0_48
.LBB0_32:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	t3, 164(sp)                     # 4-byte Folded Reload
	add	t3, t3, t2
	slt	t5, t3, s7
	vx_split	t4, t5
	fmv.s	fa5, fs1
	bnez	t5, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa5, -28(t0)
	fmul.s	fa5, fa5, fs2
.LBB0_34:                               # %join_stub152
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	t4
	slt	t4, s7, t3
	and	t5, a7, t4
	vx_split_n	t4, t5
	fmv.s	fa3, fs1
	beqz	t5, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -24(t0)
	fmul.s	fa3, fa4, fs2
.LBB0_36:                               # %join_stub151
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	t4
	sltiu	t4, a0, 9
	slt	t5, t3, a0
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa4, fs1
	beqz	t5, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -20(t0)
	fmul.s	fa4, fa4, fs2
.LBB0_38:                               # %join_stub150
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa5, fa3
	vx_join	t4
	sltiu	t4, a1, 9
	slt	t5, t3, a1
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa5, fs1
	beqz	t5, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa5, -16(t0)
	fmul.s	fa5, fa5, fs2
.LBB0_40:                               # %join_stub149
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	t4
	sltiu	t4, a2, 9
	slt	t5, t3, a2
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa4, fs1
	beqz	t5, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -12(t0)
	fmul.s	fa4, fa4, fs2
.LBB0_42:                               # %join_stub148
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa3, fa5
	vx_join	t4
	sltiu	t4, a3, 9
	slt	t5, t3, a3
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa5, fs1
	beqz	t5, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa5, -8(t0)
	fmul.s	fa5, fa5, fs2
.LBB0_44:                               # %join_stub147
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	t4
	sltiu	t4, a4, 9
	slt	t5, t3, a4
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa4, fs1
	beqz	t5, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -4(t0)
	fmul.s	fa4, fa4, fs2
.LBB0_46:                               # %join_stub146
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa5, fa3, fa5
	vx_join	t4
	sltiu	t4, a5, 9
	slt	t3, t3, a5
	xori	t3, t3, 1
	and	t4, t4, t3
	vx_split_n	t3, t4
	fmv.s	fa3, fs1
	beqz	t4, .LBB0_31
# %bb.47:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, 0(t0)
	fmul.s	fa3, fa3, fs2
	j	.LBB0_31
.LBB0_48:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	csrr	s2, tmask
	lw	s3, 32(sp)                      # 4-byte Folded Reload
	mv	s4, s6
.LBB0_49:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -960(s3)
	flw	fa4, -64(s3)
	fmax.s	fa4, fa5, fa4
	fsub.s	fa0, fa5, fa4
	call	expf
	fsw	fa0, 0(s3)
	add	s4, s4, s8
	add	s3, s3, s9
	sltiu	a0, s4, 16
	vx_pred	a0, s2
	bnez	a0, .LBB0_49
# %bb.50:                               # %.loopexit25.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	t6, 120(sp)                     # 4-byte Folded Reload
	lw	s2, 116(sp)                     # 4-byte Folded Reload
	lw	s3, 112(sp)                     # 4-byte Folded Reload
	j	.LBB0_52
.LBB0_51:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
.LBB0_52:                               # %join_stub153
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	s1
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	vx_split_n	s1, a0
	beqz	a0, .LBB0_58
# %bb.53:                               # %.preheader23.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	s2, tmask
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	mv	s4, s6
	j	.LBB0_55
.LBB0_54:                               # %join_stub143
                                        #   in Loop: Header=BB0_55 Depth=2
	vx_join	a1
	slli	a0, a0, 2
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	add	a1, a1, a0
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	flw	fa4, 0(a1)
	flw	fa3, 0(a0)
	fmax.s	fa4, fa4, fa3
	fsub.s	fa0, fa5, fa4
	call	expf
	fsw	fa0, 0(s3)
	add	s4, s4, s8
	add	s3, s3, s9
	sltiu	a0, s4, 128
	xori	a0, a0, 1
	vx_pred_n	a0, s2
	bnez	a0, .LBB0_57
.LBB0_55:                               # %.preheader23
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a1, s4, 7
	srli	a0, s4, 3
	or	a1, a1, s7
	lw	a2, 164(sp)                     # 4-byte Folded Reload
	or	a2, a0, a2
	slt	a2, a2, a1
	not	a2, a2
	sltiu	a1, a1, 9
	and	a2, a2, a1
	vx_split_n	a1, a2
	fmv.s	fa5, fs1
	beqz	a2, .LBB0_54
# %bb.56:                               #   in Loop: Header=BB0_55 Depth=2
	flw	fa5, -640(s3)
	fmul.s	fa5, fa5, fs2
	j	.LBB0_54
.LBB0_57:                               # %.loopexit24.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	t6, 120(sp)                     # 4-byte Folded Reload
	lw	s2, 116(sp)                     # 4-byte Folded Reload
	lw	s3, 112(sp)                     # 4-byte Folded Reload
.LBB0_58:                               # %join_stub144
                                        #   in Loop: Header=BB0_17 Depth=1
	sw	s7, 160(sp)                     # 4-byte Folded Spill
	vx_join	s1
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	s10, 72(sp)                     # 4-byte Folded Reload
	lw	t3, 68(sp)                      # 4-byte Folded Reload
	lw	s1, 64(sp)                      # 4-byte Folded Reload
	beqz	a1, .LBB0_61
# %bb.59:                               # %.preheader21.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	mv	a4, s6
.LBB0_60:                               # %.preheader21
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
	add	a4, a4, s8
	add	a2, a2, s3
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s9
	vx_pred	a5, a1
	bnez	a5, .LBB0_60
.LBB0_61:                               # %join_stub142
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	lw	a1, 152(sp)                     # 4-byte Folded Reload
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
	slli	a3, a3, 4
	lw	a4, 92(sp)                      # 4-byte Folded Reload
	mv	a5, s6
	j	.LBB0_64
.LBB0_63:                               # %join_stub140
                                        #   in Loop: Header=BB0_64 Depth=2
	vx_join	a7
	sh	a6, 0(a4)
	add	a5, a5, s8
	lw	a6, 156(sp)                     # 4-byte Folded Reload
	add	a4, a4, a6
	sltiu	a6, a5, 128
	xori	a6, a6, 1
	vx_pred_n	a6, a1
	bnez	a6, .LBB0_66
.LBB0_64:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a6, 0
	srli	a7, a5, 4
	andi	t0, a5, 15
	lw	t1, 160(sp)                     # 4-byte Folded Reload
	or	t1, a7, t1
	or	t0, t0, a3
	add	t1, t1, a2
	slti	a7, t1, 9
	slti	t2, t0, 16
	and	t2, t2, a7
	vx_split_n	a7, t2
	beqz	t2, .LBB0_63
# %bb.65:                               #   in Loop: Header=BB0_64 Depth=2
	lw	a6, 16(s5)
	slli	t1, t1, 5
	add	a6, a6, t1
	slli	t0, t0, 1
	add	a6, a6, t0
	lh	a6, 0(a6)
	j	.LBB0_63
.LBB0_66:                               # %join_stub141
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a0
	beqz	a0, .LBB0_70
# %bb.67:                               # %.preheader18.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	sw	a1, 84(sp)                      # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	mv	s4, s6
	mv	s2, t3
	lw	s0, 104(sp)                     # 4-byte Folded Reload
	lw	s7, 56(sp)                      # 4-byte Folded Reload
	lw	s11, 52(sp)                     # 4-byte Folded Reload
.LBB0_68:                               # %.preheader18
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	s5, s4, 4
	flw	fs4, 0(s3)
	slli	a0, s5, 2
	slli	s5, s5, 5
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	add	a1, a1, s5
	flw	fs5, 0(a0)
	flw	fa0, 0(a1)
	andi	s6, s4, 15
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	s6, s6, 1
	add	s6, s0, s6
	lhu	a0, 0(s6)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s10, s5
	flw	fa5, 0(a0)
	fmul.s	fa4, fs0, fa0
	fmadd.s	fs4, fs4, fs5, fa4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 32(s6)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lw	a0, 132(sp)                     # 4-byte Folded Reload
	add	a0, a0, s5
	flw	fa5, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 64(s6)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s2, s5
	flw	fa5, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 96(s6)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lw	a0, 128(sp)                     # 4-byte Folded Reload
	add	a0, a0, s5
	flw	fa5, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 128(s6)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s1, s5
	flw	fa5, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 160(s6)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	a0, s7, s5
	flw	fa5, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 192(s6)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	add	s5, s11, s5
	flw	fa5, 0(s5)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.s	fa0, fa5
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 224(s6)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmadd.s	fa5, fs0, fa0, fs4
	add	s4, s4, s8
	fsw	fa5, 0(s3)
	add	s3, s3, s9
	sltiu	a0, s4, 256
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	vx_pred	a0, a1
	bnez	a0, .LBB0_68
# %bb.69:                               # %.loopexit19.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s5, 96(sp)                      # 4-byte Folded Reload
	lw	s6, 108(sp)                     # 4-byte Folded Reload
	lw	t6, 120(sp)                     # 4-byte Folded Reload
	lw	s2, 116(sp)                     # 4-byte Folded Reload
	lw	s3, 112(sp)                     # 4-byte Folded Reload
	lw	a1, 84(sp)                      # 4-byte Folded Reload
.LBB0_70:                               # %join_stub139
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	s11, 76(sp)                     # 4-byte Folded Reload
	lw	s10, 156(sp)                    # 4-byte Folded Reload
	lw	s7, 160(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_75
# %bb.71:                               # %.preheader17.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	mv	a3, s6
.LBB0_72:                               # %.preheader17
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -896(a2)
	flw	fa4, 0(a2)
	add	a3, a3, s8
	sltiu	a4, a3, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 704(a2)
	add	a2, a2, s9
	vx_pred	a4, a1
	bnez	a4, .LBB0_72
# %bb.73:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	csrr	a1, tmask
	lw	a2, 16(sp)                      # 4-byte Folded Reload
	mv	a3, s6
	lw	s0, 104(sp)                     # 4-byte Folded Reload
.LBB0_74:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -704(a2)
	flw	fa4, -1600(a2)
	flw	fa3, -128(a2)
	add	a3, a3, s8
	sltiu	a4, a3, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a2)
	add	a2, a2, s9
	vx_pred	a4, a1
	bnez	a4, .LBB0_74
	j	.LBB0_76
.LBB0_75:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	lw	s0, 104(sp)                     # 4-byte Folded Reload
.LBB0_76:                               # %join_stub138
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_15
# %bb.77:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 12(sp)                      # 4-byte Folded Reload
	mv	a3, s6
.LBB0_78:                               # %.preheader
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a3, a3, s8
	sltiu	a4, a3, 16
	fsw	fa5, -1600(a2)
	add	a2, a2, s9
	vx_pred	a4, a1
	bnez	a4, .LBB0_78
# %bb.79:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s2
	#NO_APP
	csrr	a1, tmask
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	mv	a3, s6
.LBB0_80:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 1600(a2)
	add	a3, a3, s8
	sltiu	a4, a3, 16
	fsw	fa5, 0(a2)
	add	a2, a2, s9
	vx_pred	a4, a1
	bnez	a4, .LBB0_80
	j	.LBB0_16
.LBB0_81:
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_86
# %bb.82:
	#APP
	csrr	a2, 3288
	#NO_APP
	lw	a1, 4(sp)                       # 4-byte Folded Reload
	addi	a1, a1, 512
	slli	a2, a2, 4
	csrr	a3, tmask
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_84
.LBB0_83:                               # %join_stub
                                        #   in Loop: Header=BB0_84 Depth=1
	vx_join	a4
	add	s6, s6, s8
	add	a1, a1, s9
	sltiu	a4, s6, 256
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_86
.LBB0_84:                               # =>This Inner Loop Header: Depth=1
	srli	a7, s6, 4
	andi	a4, s6, 15
	lw	a5, 164(sp)                     # 4-byte Folded Reload
	or	a5, a7, a5
	or	a6, a4, a2
	slti	a4, a5, 9
	slti	t0, a6, 16
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_83
# %bb.85:                               #   in Loop: Header=BB0_84 Depth=1
	flw	fa5, 0(a1)
	slli	a7, a7, 2
	lw	t0, 24(s5)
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
	j	.LBB0_83
.LBB0_86:                               # %join_stub136
	vx_join	a0
	lw	ra, 348(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 352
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
