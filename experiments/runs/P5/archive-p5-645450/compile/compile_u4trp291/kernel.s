	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.attention,"axR",@progbits
	.globl	attention                       # -- Begin function attention
	.p2align	2
	.type	attention,@function
attention:                              # @attention
# %bb.0:
	addi	sp, sp, -448
	sw	ra, 444(sp)                     # 4-byte Folded Spill
	mv	s3, a0
	sw	a0, 224(sp)
	#APP
	csrr	s11, 3283
	#NO_APP
	#APP
	csrr	s1, 3289
	#NO_APP
	#APP
	csrr	t4, 3295
	#NO_APP
	#APP
	csrr	s9, 3282
	#NO_APP
	#APP
	csrr	s6, 3280
	#NO_APP
	#APP
	csrr	a1, 3281
	#NO_APP
	addi	a6, s6, 256
	slli	a0, a6, 4
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	bnez	a1, .LBB0_2
# %bb.1:
	lui	a2, 524288
	addi	a2, a2, 1
	#APP
	.insn r 11, 6, 0, a2, a6, a2
	#NO_APP
	#APP
	csrr	a2, 3286
	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	slli	a2, a2, 4
	slli	a4, a3, 3
	add	a3, a4, a3
	add	a2, a3, a2
	mv	t6, t4
	#APP
	.insn r4 43, 0, 0, t6, a0, a1, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, a6, s9
	#NO_APP
	sltiu	a2, s11, 512
	vx_split_n	a1, a2
	slli	s8, s1, 2
	sw	a2, 168(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_5
# %bb.3:                                # %.preheader35.preheader
	slli	a2, s11, 2
	add	a2, a2, t4
	addi	a2, a2, 512
	csrr	a3, tmask
	mv	a4, s11
.LBB0_4:                                # %.preheader35
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s8
	sltiu	a5, a4, 512
	vx_pred	a5, a3
	bnez	a5, .LBB0_4
.LBB0_5:                                # %join_stub192
	sw	a6, 96(sp)                      # 4-byte Folded Spill
	addi	a2, t4, 512
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	slli	a2, s11, 2
	sw	a2, 192(sp)                     # 4-byte Folded Spill
	vx_join	a1
	li	a1, 5
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	slli	a1, a1, 9
	addi	a2, t4, 2047
	sltiu	s4, s11, 16
	vx_split_n	a3, s4
	beqz	s4, .LBB0_8
# %bb.6:                                # %.preheader33.preheader
	slli	a5, s11, 2
	csrr	a4, tmask
	add	a5, a5, a1
	add	a5, t4, a5
	lui	a6, 1046528
	mv	a7, s11
.LBB0_7:                                # %.preheader33
                                        # =>This Inner Loop Header: Depth=1
	sw	a6, 0(a5)
	add	a7, a7, s1
	add	a5, a5, s8
	sltiu	t0, a7, 16
	vx_pred	t0, a4
	bnez	t0, .LBB0_7
.LBB0_8:                                # %join_stub191
	addi	a4, a2, 513
	sw	a4, 184(sp)                     # 4-byte Folded Spill
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	vx_split_n	a3, s4
	beqz	s4, .LBB0_11
# %bb.9:                                # %.preheader31.preheader
	slli	a4, s11, 2
	add	a4, a1, a4
	add	a4, a4, t4
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, s11
.LBB0_10:                               # %.preheader31
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s1
	add	a4, a4, s8
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub190
	addi	a4, a2, 577
	sw	a4, 8(sp)                       # 4-byte Folded Spill
	vx_join	a3
	li	s10, 0
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	slli	a3, s11, 3
	addi	s0, a2, 1409
	addi	a4, a2, 1537
	sw	a4, 180(sp)                     # 4-byte Folded Spill
	addi	a2, a2, 1601
	sw	a2, 84(sp)                      # 4-byte Folded Spill
	lui	a2, 1
	addi	a0, a0, 1
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	lui	t6, 2
	andi	a0, s11, -4
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	slli	a0, s11, 5
	slli	a4, s11, 1
	slli	s7, s1, 1
	lw	a6, 192(sp)                     # 4-byte Folded Reload
	add	a5, a6, a1
	slli	a7, s1, 5
	sw	a7, 136(sp)                     # 4-byte Folded Spill
	add	s5, t4, a6
	fmv.w.x	fs0, zero
	lui	a6, 256000
	lui	t0, 524288
	#APP
	csrr	t1, 3286
	#NO_APP
	andi	a3, a3, -32
	addi	t2, a2, 192
	addi	t3, a2, 960
	mv	t5, t4
	addi	s2, t6, -1088
	addi	a2, a2, 704
	andi	ra, a0, -128
	add	a4, a4, t4
	add	a5, t4, a5
	add	a0, a1, a0
	addi	a7, t6, -960
	addi	t4, t6, 1088
	lui	t6, 1046528
	fmv.w.x	fs1, t6
	fmv.w.x	fs2, a6
	addi	t0, t0, 1
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	slli	a6, a3, 2
	add	t2, t5, t2
	sw	t2, 188(sp)                     # 4-byte Folded Spill
	slli	a3, a3, 1
	add	t3, t5, t3
	sw	t3, 76(sp)                      # 4-byte Folded Spill
	add	s2, t5, s2
	sw	ra, 196(sp)                     # 4-byte Folded Spill
	add	ra, t5, ra
	add	a1, a1, a4
	add	a0, a0, t5
	add	a4, a4, a2
	sw	a4, 52(sp)                      # 4-byte Folded Spill
	add	a7, s5, a7
	sw	a7, 48(sp)                      # 4-byte Folded Spill
	add	a4, s5, a2
	sw	s5, 56(sp)                      # 4-byte Folded Spill
	add	t4, s5, t4
	add	a6, t5, a6
	sw	t5, 12(sp)                      # 4-byte Folded Spill
	add	a3, t5, a3
	addi	a7, a1, 128
	sw	a7, 124(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 256
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	add	a2, a3, a2
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	addi	a1, a0, 412
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1180
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	addi	a0, a4, 256
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	addi	a0, a6, 2047
	slli	t1, t1, 4
	addi	a0, a0, 897
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	addi	a0, a5, 1024
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 1088
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	addi	a0, a5, 1152
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 1664
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	sw	a5, 132(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 64
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	sw	ra, 72(sp)                      # 4-byte Folded Spill
	addi	ra, ra, 16
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	t4, 128(sp)                     # 4-byte Folded Spill
	addi	a0, t4, 64
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	sw	t1, 220(sp)                     # 4-byte Folded Spill
	addi	t1, t1, 16
	sw	t1, 140(sp)                     # 4-byte Folded Spill
	sw	s9, 200(sp)                     # 4-byte Folded Spill
	sw	s4, 172(sp)                     # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	sw	s7, 144(sp)                     # 4-byte Folded Spill
	sw	s3, 104(sp)                     # 4-byte Folded Spill
	sw	s6, 212(sp)                     # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
.LBB0_13:                               # %join_stub168
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	addi	s10, s10, 8
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #     Child Loop BB0_27 Depth 2
                                        #     Child Loop BB0_31 Depth 2
                                        #     Child Loop BB0_48 Depth 2
                                        #     Child Loop BB0_54 Depth 2
                                        #     Child Loop BB0_59 Depth 2
                                        #     Child Loop BB0_64 Depth 2
                                        #     Child Loop BB0_68 Depth 2
                                        #       Child Loop BB0_70 Depth 3
                                        #     Child Loop BB0_74 Depth 2
                                        #     Child Loop BB0_77 Depth 2
                                        #     Child Loop BB0_79 Depth 2
                                        #     Child Loop BB0_83 Depth 2
                                        #     Child Loop BB0_86 Depth 2
                                        #     Child Loop BB0_88 Depth 2
	li	a0, 9
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 140(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	bge	s10, a0, .LBB0_89
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	sltiu	s5, s11, 128
	vx_split_n	a0, s5
	beqz	s5, .LBB0_22
# %bb.18:                               # %.preheader29.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	mv	a3, s11
	j	.LBB0_20
.LBB0_19:                               # %join_stub188
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	a4
	sh	a5, 0(a2)
	add	a3, a3, s1
	add	a2, a2, s7
	sltiu	a4, a3, 128
	xori	a4, a4, 1
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_22
.LBB0_20:                               # %.preheader29
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a5, 0
	andi	a4, a3, 7
	or	a6, a4, s10
	sltiu	a7, a6, 9
	vx_split_n	a4, a7
	beqz	a7, .LBB0_19
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=2
	lw	a5, 8(s3)
	#APP
	csrr	a7, 3287
	#NO_APP
	srli	t0, a3, 2
	andi	t0, t0, -2
	add	a6, a7, a6
	slli	a7, a7, 3
	add	a6, a7, a6
	slli	a6, a6, 5
	add	a5, a5, t0
	add	a5, a5, a6
	lh	a5, 0(a5)
	j	.LBB0_19
.LBB0_22:                               # %join_stub189
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	sltiu	a1, s11, 64
	vx_split_n	a0, a1
	sw	a1, 216(sp)                     # 4-byte Folded Spill
	beqz	a1, .LBB0_25
# %bb.23:                               # %.preheader27.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	lw	a3, 192(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_24:                               # %.preheader27
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	a5, a4, 3
	lh	a6, 0(a2)
	slli	a7, a4, 29
	andi	t0, a5, 4
	srli	a7, a7, 30
	or	a7, t0, a7
	andi	t0, a3, 4
	add	a4, a4, s1
	add	a3, a3, s8
	add	a2, a2, s7
	andi	a5, a5, 3
	or	a5, t0, a5
	sltiu	t0, a4, 64
	slli	a7, a7, 3
	or	a5, a7, a5
	slli	a5, a5, 1
	add	a5, s0, a5
	sh	a6, 0(a5)
	vx_pred	t0, a1
	bnez	t0, .LBB0_24
.LBB0_25:                               # %join_stub187
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	#APP
	csrr	a6, tid
	#NO_APP
	srli	a1, a6, 1
	slli	a0, a6, 1
	andi	a4, a0, 2
	slli	a2, a1, 4
	sw	a1, 204(sp)                     # 4-byte Folded Spill
	slli	a0, a1, 5
	slli	a3, a4, 1
	lw	t0, 72(sp)                      # 4-byte Folded Reload
	add	a1, t0, a0
	sw	a4, 156(sp)                     # 4-byte Folded Spill
	or	a4, a4, a2
	sw	a3, 176(sp)                     # 4-byte Folded Spill
	add	a1, a1, a3
	slli	a3, a4, 1
	addi	a5, a4, 32
	add	a7, t0, a3
	slli	a3, a5, 1
	add	a5, t0, a3
	flw	fs8, 0(a1)
	flw	fs9, 8(a7)
	flw	fs10, 0(a5)
	flw	fs11, 8(a5)
	#APP
	csrr	a1, ng
	#NO_APP
	sw	a1, 160(sp)                     # 4-byte Folded Spill
	sub	a1, s0, a1
	fmv.s	ft0, fs0
	fmv.s	ft1, fs0
	fmv.s	ft2, fs0
	fmv.s	ft3, fs0
	fmv.s	ft4, fs0
	fmv.s	ft5, fs0
	fmv.s	ft6, fs0
	fmv.s	ft7, fs0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	lw	a7, 216(sp)                     # 4-byte Folded Reload
	vx_split_n	a5, a7
	beqz	a7, .LBB0_28
# %bb.26:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a7, tmask
	lw	t0, 44(sp)                      # 4-byte Folded Reload
	lw	t1, 192(sp)                     # 4-byte Folded Reload
	mv	t2, s11
.LBB0_27:                               # %.preheader25
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	t3, t2, 3
	lh	t4, 0(t0)
	slli	t5, t2, 29
	andi	t6, t3, 4
	srli	t5, t5, 30
	or	t5, t6, t5
	andi	t6, t1, 4
	add	t2, t2, s1
	add	t1, t1, s8
	add	t0, t0, s7
	andi	t3, t3, 3
	or	t3, t6, t3
	sltiu	t6, t2, 64
	slli	t5, t5, 3
	or	t3, t5, t3
	slli	t3, t3, 1
	add	t3, s0, t3
	sh	t4, 0(t3)
	vx_pred	t6, a7
	bnez	t6, .LBB0_27
.LBB0_28:                               # %join_stub186
                                        #   in Loop: Header=BB0_14 Depth=1
	addi	a7, a4, 4
	addi	a4, a4, 36
	vx_join	a5
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	lw	t0, 60(sp)                      # 4-byte Folded Reload
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	add	a5, t0, a5
	slli	a2, a2, 1
	slli	a7, a7, 1
	add	a3, t0, a3
	slli	a4, a4, 1
	add	a2, a5, a2
	add	a7, t0, a7
	add	a4, t0, a4
	flw	fs8, 0(a2)
	flw	fs9, 0(a7)
	flw	fs10, 0(a3)
	flw	fs11, 0(a4)
	andi	a3, a6, 1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	add	a0, a2, a0
	sw	a3, 208(sp)                     # 4-byte Folded Spill
	slli	a3, a3, 2
	sw	a3, 152(sp)                     # 4-byte Folded Spill
	add	a0, a0, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	vx_split_n	a1, s4
	beqz	s4, .LBB0_50
# %bb.29:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a1, 148(sp)                     # 4-byte Folded Spill
	sw	s5, 164(sp)                     # 4-byte Folded Spill
	addi	a7, s10, 1
	addi	a0, s10, 2
	addi	a1, s10, 3
	addi	a2, s10, 4
	addi	a3, s10, 5
	addi	a4, s10, 6
	addi	a5, s10, 7
	csrr	a6, tmask
	sltiu	a7, a7, 9
	lw	t0, 40(sp)                      # 4-byte Folded Reload
	lw	t1, 120(sp)                     # 4-byte Folded Reload
	mv	t2, s11
	lw	t6, 136(sp)                     # 4-byte Folded Reload
	j	.LBB0_31
.LBB0_30:                               # %join_stub177
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa5, fa5, fa4
	vx_join	t3
	fmax.s	fa5, fa5, fa3
	add	t2, t2, s1
	add	t0, t0, t6
	fsw	fa5, 0(t1)
	add	t1, t1, s8
	sltiu	t3, t2, 16
	xori	t3, t3, 1
	vx_pred_n	t3, a6
	bnez	t3, .LBB0_47
.LBB0_31:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	t3, 220(sp)                     # 4-byte Folded Reload
	add	t3, t3, t2
	slt	t5, t3, s10
	vx_split	t4, t5
	fmv.s	fa5, fs1
	bnez	t5, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa5, -28(t0)
	fmul.s	fa5, fa5, fs2
.LBB0_33:                               # %join_stub184
                                        #   in Loop: Header=BB0_31 Depth=2
	vx_join	t4
	slt	t4, s10, t3
	and	t5, a7, t4
	vx_split_n	t4, t5
	fmv.s	fa3, fs1
	beqz	t5, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa4, -24(t0)
	fmul.s	fa3, fa4, fs2
.LBB0_35:                               # %join_stub183
                                        #   in Loop: Header=BB0_31 Depth=2
	vx_join	t4
	sltiu	t4, a0, 9
	slt	t5, t3, a0
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa4, fs1
	beqz	t5, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa4, -20(t0)
	fmul.s	fa4, fa4, fs2
.LBB0_37:                               # %join_stub182
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa3, fa5, fa3
	vx_join	t4
	sltiu	t4, a1, 9
	slt	t5, t3, a1
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa5, fs1
	beqz	t5, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa5, -16(t0)
	fmul.s	fa5, fa5, fs2
.LBB0_39:                               # %join_stub181
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	t4
	sltiu	t4, a2, 9
	slt	t5, t3, a2
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa4, fs1
	beqz	t5, .LBB0_41
# %bb.40:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa4, -12(t0)
	fmul.s	fa4, fa4, fs2
.LBB0_41:                               # %join_stub180
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa3, fa3, fa5
	vx_join	t4
	sltiu	t4, a3, 9
	slt	t5, t3, a3
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa5, fs1
	beqz	t5, .LBB0_43
# %bb.42:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa5, -8(t0)
	fmul.s	fa5, fa5, fs2
.LBB0_43:                               # %join_stub179
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	t4
	sltiu	t4, a4, 9
	slt	t5, t3, a4
	xori	t5, t5, 1
	and	t5, t4, t5
	vx_split_n	t4, t5
	fmv.s	fa4, fs1
	beqz	t5, .LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa4, -4(t0)
	fmul.s	fa4, fa4, fs2
.LBB0_45:                               # %join_stub178
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa5, fa3, fa5
	vx_join	t4
	sltiu	t4, a5, 9
	slt	t3, t3, a5
	xori	t3, t3, 1
	and	t4, t4, t3
	vx_split_n	t3, t4
	fmv.s	fa3, fs1
	beqz	t4, .LBB0_30
# %bb.46:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa3, 0(t0)
	fmul.s	fa3, fa3, fs2
	j	.LBB0_30
.LBB0_47:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	csrr	s0, tmask
	lw	s4, 28(sp)                      # 4-byte Folded Reload
	mv	s5, s11
.LBB0_48:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -1088(s4)
	flw	fa4, -64(s4)
	fmax.s	fa4, fa5, fa4
	fsub.s	fa0, fa5, fa4
	call	expf
	fsw	fa0, 0(s4)
	add	s5, s5, s1
	add	s4, s4, s8
	sltiu	a0, s5, 16
	vx_pred	a0, s0
	bnez	a0, .LBB0_48
# %bb.49:                               # %.loopexit24.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s4, 172(sp)                     # 4-byte Folded Reload
	lw	s5, 164(sp)                     # 4-byte Folded Reload
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	j	.LBB0_51
.LBB0_50:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
.LBB0_51:                               # %join_stub185
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 3
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	vx_split_n	a0, s5
	beqz	s5, .LBB0_57
# %bb.52:                               # %.preheader22.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	sw	a0, 164(sp)                     # 4-byte Folded Spill
	mv	s4, s5
	csrr	s7, tmask
	lw	s5, 116(sp)                     # 4-byte Folded Reload
	mv	s0, s11
	j	.LBB0_54
.LBB0_53:                               # %join_stub175
                                        #   in Loop: Header=BB0_54 Depth=2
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
	add	s0, s0, s1
	add	s5, s5, s8
	sltiu	a0, s0, 128
	xori	a0, a0, 1
	vx_pred_n	a0, s7
	bnez	a0, .LBB0_56
.LBB0_54:                               # %.preheader22
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a1, s0, 7
	srli	a0, s0, 3
	or	a1, a1, s10
	lw	a2, 220(sp)                     # 4-byte Folded Reload
	or	a2, a0, a2
	slt	a2, a2, a1
	not	a2, a2
	sltiu	a1, a1, 9
	and	a2, a2, a1
	vx_split_n	a1, a2
	fmv.s	fa5, fs1
	beqz	a2, .LBB0_53
# %bb.55:                               #   in Loop: Header=BB0_54 Depth=2
	flw	fa5, -768(s5)
	fmul.s	fa5, fa5, fs2
	j	.LBB0_53
.LBB0_56:                               # %.loopexit23.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s7, 144(sp)                     # 4-byte Folded Reload
	mv	s5, s4
	lw	s4, 172(sp)                     # 4-byte Folded Reload
	lw	a0, 164(sp)                     # 4-byte Folded Reload
.LBB0_57:                               # %join_stub176
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	vx_split_n	a0, s4
	beqz	s4, .LBB0_60
# %bb.58:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	mv	a4, s11
	lw	a6, 136(sp)                     # 4-byte Folded Reload
.LBB0_59:                               # %.preheader20
                                        #   Parent Loop BB0_14 Depth=1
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
	add	a4, a4, s1
	add	a2, a2, a6
	sltiu	a5, a4, 16
	fadd.s	fa5, fa5, fa1
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_59
.LBB0_60:                               # %join_stub174
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 16(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a3, a0
	#NO_APP
	#APP
	csrr	a0, 3288
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 5
	slli	a2, a1, 3
	add	a1, a1, s10
	add	a1, a2, a1
	lw	t6, 188(sp)                     # 4-byte Folded Reload
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_62:                               #   in Loop: Header=BB0_14 Depth=1
	sw	s10, 164(sp)                    # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a3, s9
	#NO_APP
	vx_split_n	s0, s5
	beqz	s5, .LBB0_66
# %bb.63:                               # %.preheader18.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	s4, tmask
	lw	s5, 116(sp)                     # 4-byte Folded Reload
	lw	s9, 52(sp)                      # 4-byte Folded Reload
	mv	s10, s11
.LBB0_64:                               # %.preheader18
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, 0(s5)
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s10, s10, s1
	add	s5, s5, s8
	sh	a0, 0(s9)
	add	s9, s9, s7
	sltiu	a0, s10, 128
	vx_pred	a0, s4
	bnez	a0, .LBB0_64
# %bb.65:                               # %.loopexit19.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s9, 200(sp)                     # 4-byte Folded Reload
.LBB0_66:                               # %join_stub173
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s0
	li	s10, 0
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	lw	a5, 204(sp)                     # 4-byte Folded Reload
	add	a1, a5, a1
	lw	a7, 68(sp)                      # 4-byte Folded Reload
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	add	a0, a7, a0
	lw	a6, 148(sp)                     # 4-byte Folded Reload
	slli	a2, a6, 1
	lw	a4, 156(sp)                     # 4-byte Folded Reload
	or	a3, a6, a4
	add	a4, a6, a4
	slli	a5, a5, 7
	add	a0, a0, a2
	sw	a0, 204(sp)                     # 4-byte Folded Spill
	slli	a2, a3, 1
	slli	a3, a4, 1
	lw	a4, 76(sp)                      # 4-byte Folded Reload
	add	a4, a4, a5
	slli	a5, a1, 7
	slli	a6, a1, 2
	addi	a1, a1, 2
	add	a2, a7, a2
	add	a3, a3, a7
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	add	a4, a4, a0
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	add	a5, a0, a5
	lw	t0, 84(sp)                      # 4-byte Folded Reload
	add	a6, t0, a6
	slli	a7, a1, 7
	slli	a1, a1, 2
	add	a7, a0, a7
	add	t0, t0, a1
	addi	t1, a5, 8
	addi	s6, a5, 16
	addi	t3, a5, 24
	addi	t4, a7, 8
	addi	s7, a7, 16
	addi	t6, a7, 24
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	sub	a1, s2, a0
	j	.LBB0_68
.LBB0_67:                               # %join_stub172
                                        #   in Loop: Header=BB0_68 Depth=2
	fmul.s	ft0, fa3, fa5
	fmul.s	ft1, fa2, fa4
	fmul.s	ft2, fa5, fa1
	fmul.s	ft3, fa4, fa0
	fmul.s	ft4, fa5, ft4
	fmul.s	ft5, fa4, ft5
	fmul.s	ft6, fa5, ft6
	fmul.s	ft7, fa4, ft7
	vx_join	s10
	lw	s9, 200(sp)                     # 4-byte Folded Reload
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, s9
	#NO_APP
	lw	t2, 204(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(t2)
	flw	fs9, 8(a2)
	flw	fs10, 32(a3)
	flw	fs11, 40(a3)
	lw	t2, 196(sp)                     # 4-byte Folded Reload
	or	t2, ra, t2
	slli	t2, t2, 2
	add	t2, a4, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a0, s9
	#NO_APP
	fsw	ft0, 0(t2)
	fsw	ft2, 8(t2)
	fsw	ft4, 16(t2)
	fsw	ft6, 24(t2)
	fsw	ft1, 256(t2)
	fsw	ft3, 264(t2)
	fsw	ft5, 272(t2)
	fsw	ft7, 280(t2)
	addi	s10, ra, 8
	li	a0, 24
	bgeu	ra, a0, .LBB0_72
.LBB0_68:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_70 Depth 3
	mv	ra, s10
	lw	a0, 208(sp)                     # 4-byte Folded Reload
	or	s0, s10, a0
	flw	fa5, 0(a6)
	flw	fa4, 0(t0)
	slli	s0, s0, 2
	add	s4, a5, s0
	add	s5, a7, s0
	add	s9, t1, s0
	add	s10, t4, s0
	add	t2, s6, s0
	add	t5, s7, s0
	flw	fa3, 0(s4)
	flw	fa2, 0(s5)
	flw	fa1, 0(s9)
	flw	fa0, 0(s10)
	add	s4, t3, s0
	add	s0, t6, s0
	flw	ft4, 0(t2)
	flw	ft5, 0(t5)
	flw	ft6, 0(s4)
	flw	ft7, 0(s0)
	lw	a0, 216(sp)                     # 4-byte Folded Reload
	vx_split_n	s10, a0
	beqz	a0, .LBB0_67
# %bb.69:                               #   in Loop: Header=BB0_68 Depth=2
	slli	s0, ra, 1
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	add	s0, a0, s0
	csrr	s5, tmask
	lw	s4, 192(sp)                     # 4-byte Folded Reload
	mv	a0, s11
	mv	s9, s11
.LBB0_70:                               #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_68 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	s3, s9, 3
	andi	t5, s9, 7
	slli	s11, t5, 1
	slli	t2, s3, 6
	or	t2, t2, s11
	andi	s11, s3, 4
	srli	t5, t5, 1
	or	t5, s11, t5
	andi	s11, s4, 4
	add	s9, s9, s1
	add	s4, s4, s8
	andi	s3, s3, 3
	or	s3, s11, s3
	sltiu	s11, s9, 64
	add	t2, s0, t2
	slli	t5, t5, 3
	lh	t2, 0(t2)
	or	t5, t5, s3
	slli	t5, t5, 1
	add	t5, s2, t5
	sh	t2, 0(t5)
	vx_pred	s11, s5
	bnez	s11, .LBB0_70
# %bb.71:                               # %.loopexit10.loopexit
                                        #   in Loop: Header=BB0_68 Depth=2
	mv	s11, a0
	j	.LBB0_67
.LBB0_72:                               #   in Loop: Header=BB0_14 Depth=1
	lw	s6, 212(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	s3, 104(sp)                     # 4-byte Folded Reload
	lw	s4, 172(sp)                     # 4-byte Folded Reload
	lw	s10, 164(sp)                    # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	lui	a7, 2
	lw	s7, 144(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_75
# %bb.73:                               # %.preheader16.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	mv	a4, s11
.LBB0_74:                               # %.preheader16
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s8
	sltiu	a5, a4, 512
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_74
.LBB0_75:                               # %join_stub171
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	vx_split_n	a0, s4
	beqz	s4, .LBB0_80
# %bb.76:                               # %.preheader15.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 132(sp)                     # 4-byte Folded Reload
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	lw	a4, 128(sp)                     # 4-byte Folded Reload
	mv	a5, s11
.LBB0_77:                               # %.preheader15
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	flw	fa4, 0(a3)
	add	a5, a5, s1
	add	a3, a3, s8
	add	a2, a2, s8
	sltiu	a6, a5, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a4)
	add	a4, a4, s8
	vx_pred	a6, a1
	bnez	a6, .LBB0_77
# %bb.78:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	csrr	a1, tmask
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	lw	a3, 108(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_79:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 1024(a2)
	flw	fa4, 0(a2)
	flw	fa3, 1600(a2)
	add	a4, a4, s1
	add	a2, a2, s8
	sltiu	a5, a4, 16
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_79
	j	.LBB0_81
.LBB0_80:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
.LBB0_81:                               # %join_stub170
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_84
# %bb.82:                               # %.preheader12.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	mv	a3, s11
.LBB0_83:                               # %.preheader12
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	a4, a2, a7
	flw	fa5, -960(a4)
	add	a3, a3, s1
	sltiu	a4, a3, 512
	fsw	fa5, 512(a2)
	add	a2, a2, s8
	vx_pred	a4, a1
	bnez	a4, .LBB0_83
.LBB0_84:                               # %join_stub169
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	vx_split_n	a0, s4
	beqz	s4, .LBB0_12
# %bb.85:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_86:                               # %.preheader
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s8
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_86
# %bb.87:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s9
	#NO_APP
	csrr	a1, tmask
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	lw	a3, 112(sp)                     # 4-byte Folded Reload
	mv	a4, s11
.LBB0_88:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s1
	add	a2, a2, s8
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s8
	vx_pred	a5, a1
	bnez	a5, .LBB0_88
	j	.LBB0_13
.LBB0_89:
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_94
# %bb.90:
	#APP
	csrr	a2, 3288
	#NO_APP
	slli	a1, s11, 2
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	add	a1, a1, a3
	addi	a1, a1, 512
	slli	a2, a2, 5
	csrr	a3, tmask
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_92
.LBB0_91:                               # %join_stub
                                        #   in Loop: Header=BB0_92 Depth=1
	vx_join	a4
	add	s11, s11, s1
	add	a1, a1, s8
	sltiu	a4, s11, 512
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_94
.LBB0_92:                               # =>This Inner Loop Header: Depth=1
	srli	a7, s11, 5
	andi	a4, s11, 31
	lw	a5, 220(sp)                     # 4-byte Folded Reload
	or	a5, a7, a5
	or	a6, a4, a2
	slti	a4, a5, 9
	slti	t0, a6, 16
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_91
# %bb.93:                               #   in Loop: Header=BB0_92 Depth=1
	flw	fa5, 0(a1)
	slli	a7, a7, 2
	lw	t0, 24(s3)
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
	j	.LBB0_91
.LBB0_94:                               # %join_stub167
	vx_join	a0
	lw	ra, 444(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 448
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
