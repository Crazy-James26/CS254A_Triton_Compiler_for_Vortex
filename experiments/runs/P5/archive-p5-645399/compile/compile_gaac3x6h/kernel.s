	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.attention,"axR",@progbits
	.globl	attention                       # -- Begin function attention
	.p2align	2
	.type	attention,@function
attention:                              # @attention
# %bb.0:
	addi	sp, sp, -480
	sw	ra, 476(sp)                     # 4-byte Folded Spill
	mv	s1, a0
	sw	a0, 268(sp)
	#APP
	csrr	s8, 3283
	#NO_APP
	#APP
	csrr	s0, 3289
	#NO_APP
	#APP
	csrr	t4, 3295
	#NO_APP
	#APP
	csrr	s10, 3282
	#NO_APP
	#APP
	csrr	s9, 3280
	#NO_APP
	#APP
	csrr	a1, 3281
	#NO_APP
	addi	t1, s9, 256
	slli	a0, t1, 4
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	bnez	a1, .LBB0_2
# %bb.1:
	lui	a2, 524288
	addi	a2, a2, 1
	#APP
	.insn r 11, 6, 0, a2, t1, a2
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
	.insn r 11, 4, 0, zero, t1, s10
	#NO_APP
	sltiu	a2, s8, 512
	vx_split_n	a1, a2
	slli	s5, s0, 2
	sw	a2, 152(sp)                     # 4-byte Folded Spill
	beqz	a2, .LBB0_5
# %bb.3:                                # %.preheader33.preheader
	slli	a2, s8, 2
	add	a2, a2, t4
	addi	a2, a2, 512
	csrr	a3, tmask
	mv	a4, s8
.LBB0_4:                                # %.preheader33
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, s0
	add	a2, a2, s5
	sltiu	a5, a4, 512
	vx_pred	a5, a3
	bnez	a5, .LBB0_4
.LBB0_5:                                # %join_stub184
	addi	a2, t4, 512
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	slli	a2, s8, 2
	sw	a2, 168(sp)                     # 4-byte Folded Spill
	vx_join	a1
	li	a1, 5
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	slli	a1, a1, 9
	addi	a2, t4, 2047
	sltiu	a4, s8, 16
	vx_split_n	a3, a4
	sw	a4, 156(sp)                     # 4-byte Folded Spill
	beqz	a4, .LBB0_8
# %bb.6:                                # %.preheader31.preheader
	slli	a5, s8, 2
	csrr	a4, tmask
	add	a5, a5, a1
	add	a5, t4, a5
	lui	a6, 1046528
	mv	a7, s8
.LBB0_7:                                # %.preheader31
                                        # =>This Inner Loop Header: Depth=1
	sw	a6, 0(a5)
	add	a7, a7, s0
	add	a5, a5, s5
	sltiu	t0, a7, 16
	vx_pred	t0, a4
	bnez	t0, .LBB0_7
.LBB0_8:                                # %join_stub183
	addi	s11, a2, 513
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	lw	a4, 156(sp)                     # 4-byte Folded Reload
	vx_split_n	a3, a4
	beqz	a4, .LBB0_11
# %bb.9:                                # %.preheader29.preheader
	slli	a4, s8, 2
	add	a4, a1, a4
	add	a4, a4, t4
	addi	a4, a4, 64
	csrr	a5, tmask
	mv	a6, s8
.LBB0_10:                               # %.preheader29
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, s0
	add	a4, a4, s5
	sltiu	a7, a6, 16
	vx_pred	a7, a5
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub182
	sw	t1, 124(sp)                     # 4-byte Folded Spill
	addi	a4, a2, 577
	sw	a4, 12(sp)                      # 4-byte Folded Spill
	vx_join	a3
	li	ra, 0
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	slli	a3, s8, 3
	addi	s2, a2, 1409
	addi	a4, a2, 1537
	sw	a4, 164(sp)                     # 4-byte Folded Spill
	addi	a2, a2, 1665
	sw	a2, 160(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 1
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	lui	a0, 1
	lui	t5, 2
	andi	a2, s8, -4
	sw	a2, 88(sp)                      # 4-byte Folded Spill
	slli	a2, s8, 5
	slli	a4, s8, 1
	slli	s3, s0, 1
	lw	a6, 168(sp)                     # 4-byte Folded Reload
	add	a5, a6, a1
	slli	a7, s0, 5
	sw	a7, 232(sp)                     # 4-byte Folded Spill
	add	t6, t4, a6
	li	a6, 13
	li	a7, 17
	fmv.w.x	fa5, zero
	fsw	fa5, 84(sp)                     # 4-byte Folded Spill
	lui	s6, 1046528
	lui	t0, 256000
	lui	t1, 524288
	#APP
	csrr	t2, 3286
	#NO_APP
	andi	a3, a3, -32
	addi	t3, a0, 384
	addi	s4, t5, -1664
	addi	a0, a0, 128
	andi	t5, a2, -128
	add	a4, a1, a4
	add	a5, t4, a5
	add	a1, a1, a2
	slli	a6, a6, 9
	slli	a7, a7, 9
	fmv.w.x	fs3, s6
	fmv.w.x	fs4, t0
	addi	t1, t1, 1
	sw	t1, 20(sp)                      # 4-byte Folded Spill
	slli	a2, a3, 2
	slli	a3, a3, 1
	add	t3, t4, t3
	sw	t3, 72(sp)                      # 4-byte Folded Spill
	add	s4, t4, s4
	sw	t5, 180(sp)                     # 4-byte Folded Spill
	add	t5, t4, t5
	add	a4, a4, t4
	addi	t0, a5, 1024
	sw	t0, 140(sp)                     # 4-byte Folded Spill
	add	a1, a1, t4
	addi	t0, a5, 384
	sw	t0, 48(sp)                      # 4-byte Folded Spill
	add	a6, t6, a6
	sw	a6, 44(sp)                      # 4-byte Folded Spill
	sw	t6, 52(sp)                      # 4-byte Folded Spill
	add	a7, t6, a7
	add	a2, t4, a2
	sw	t4, 16(sp)                      # 4-byte Folded Spill
	add	a3, t4, a3
	addi	a6, a4, 128
	sw	a6, 116(sp)                     # 4-byte Folded Spill
	add	a0, a3, a0
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	addi	a0, a4, 256
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 412
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	addi	a0, a4, 1664
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 2047
	slli	t2, t2, 4
	addi	a0, a0, 897
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	addi	a0, a5, 1920
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	sw	a5, 144(sp)                     # 4-byte Folded Spill
	addi	a0, a5, 64
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	sw	t5, 68(sp)                      # 4-byte Folded Spill
	addi	t5, t5, 16
	sw	t5, 56(sp)                      # 4-byte Folded Spill
	sw	a7, 120(sp)                     # 4-byte Folded Spill
	addi	a0, a7, 64
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	sw	t2, 244(sp)                     # 4-byte Folded Spill
	addi	t2, t2, 16
	sw	t2, 128(sp)                     # 4-byte Folded Spill
	sw	s8, 176(sp)                     # 4-byte Folded Spill
	sw	s10, 212(sp)                    # 4-byte Folded Spill
	sw	s9, 220(sp)                     # 4-byte Folded Spill
	sw	s11, 136(sp)                    # 4-byte Folded Spill
	sw	s2, 132(sp)                     # 4-byte Folded Spill
	sw	s3, 172(sp)                     # 4-byte Folded Spill
	sw	s1, 100(sp)                     # 4-byte Folded Spill
	fsw	fs3, 80(sp)                     # 4-byte Folded Spill
	fsw	fs4, 76(sp)                     # 4-byte Folded Spill
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
.LBB0_13:                               # %join_stub154
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	addi	ra, ra, 8
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #     Child Loop BB0_27 Depth 2
                                        #     Child Loop BB0_31 Depth 2
                                        #     Child Loop BB0_49 Depth 2
                                        #     Child Loop BB0_72 Depth 2
                                        #     Child Loop BB0_77 Depth 2
                                        #       Child Loop BB0_79 Depth 3
                                        #     Child Loop BB0_82 Depth 2
                                        #     Child Loop BB0_85 Depth 2
                                        #     Child Loop BB0_87 Depth 2
                                        #     Child Loop BB0_92 Depth 2
                                        #     Child Loop BB0_95 Depth 2
                                        #     Child Loop BB0_97 Depth 2
	li	a0, 9
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	bge	a1, a0, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 128(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   in Loop: Header=BB0_14 Depth=1
	bge	ra, a0, .LBB0_98
# %bb.17:                               #   in Loop: Header=BB0_14 Depth=1
	sltiu	s6, s8, 128
	vx_split_n	a0, s6
	beqz	s6, .LBB0_22
# %bb.18:                               # %.preheader27.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	mv	a3, s8
	j	.LBB0_20
.LBB0_19:                               # %join_stub180
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	a4
	sh	a5, 0(a2)
	add	a3, a3, s0
	add	a2, a2, s3
	sltiu	a4, a3, 128
	xori	a4, a4, 1
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_22
.LBB0_20:                               # %.preheader27
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a5, 0
	andi	a4, a3, 7
	or	a6, a4, ra
	sltiu	a7, a6, 9
	vx_split_n	a4, a7
	beqz	a7, .LBB0_19
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=2
	lw	a5, 8(s1)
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
.LBB0_22:                               # %join_stub181
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	sltiu	a1, s8, 64
	vx_split_n	a0, a1
	sw	a1, 216(sp)                     # 4-byte Folded Spill
	beqz	a1, .LBB0_25
# %bb.23:                               # %.preheader25.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	mv	a4, s8
.LBB0_24:                               # %.preheader25
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	a5, a4, 3
	lh	a6, 0(a2)
	slli	a7, a4, 29
	andi	t0, a5, 4
	srli	a7, a7, 30
	or	a7, t0, a7
	andi	t0, a3, 4
	add	a4, a4, s0
	add	a3, a3, s5
	add	a2, a2, s3
	andi	a5, a5, 3
	or	a5, t0, a5
	sltiu	t0, a4, 64
	slli	a7, a7, 3
	or	a5, a7, a5
	slli	a5, a5, 1
	add	a5, s2, a5
	sh	a6, 0(a5)
	vx_pred	t0, a1
	bnez	t0, .LBB0_24
.LBB0_25:                               # %join_stub179
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	srli	s7, a0, 1
	slli	a1, a0, 1
	andi	a5, a1, 2
	slli	a3, s7, 4
	slli	a2, s7, 5
	slli	a4, a5, 1
	lw	t0, 68(sp)                      # 4-byte Folded Reload
	add	a1, t0, a2
	sw	a5, 192(sp)                     # 4-byte Folded Spill
	or	a5, a5, a3
	sw	a4, 200(sp)                     # 4-byte Folded Spill
	add	a1, a1, a4
	slli	a4, a5, 1
	addi	a6, a5, 32
	add	a7, t0, a4
	slli	a4, a6, 1
	add	a6, t0, a4
	flw	fs8, 0(a1)
	flw	fs9, 8(a7)
	flw	fs10, 0(a6)
	flw	fs11, 8(a6)
	#APP
	csrr	a1, ng
	#NO_APP
	sw	a1, 148(sp)                     # 4-byte Folded Spill
	sub	a1, s2, a1
	flw	ft0, 84(sp)                     # 4-byte Folded Reload
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	lw	a7, 216(sp)                     # 4-byte Folded Reload
	vx_split_n	a6, a7
	beqz	a7, .LBB0_28
# %bb.26:                               # %.preheader23.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a7, tmask
	lw	t0, 40(sp)                      # 4-byte Folded Reload
	lw	t1, 168(sp)                     # 4-byte Folded Reload
	mv	t2, s8
.LBB0_27:                               # %.preheader23
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	t3, t2, 3
	lh	t4, 0(t0)
	slli	t5, t2, 29
	andi	t6, t3, 4
	srli	t5, t5, 30
	or	t5, t6, t5
	andi	t6, t1, 4
	add	t2, t2, s0
	add	t1, t1, s5
	add	t0, t0, s3
	andi	t3, t3, 3
	or	t3, t6, t3
	sltiu	t6, t2, 64
	slli	t5, t5, 3
	or	t3, t5, t3
	slli	t3, t3, 1
	add	t3, s2, t3
	sh	t4, 0(t3)
	vx_pred	t6, a7
	bnez	t6, .LBB0_27
.LBB0_28:                               # %join_stub178
                                        #   in Loop: Header=BB0_14 Depth=1
	addi	a7, a5, 4
	addi	a5, a5, 36
	vx_join	a6
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	lw	t0, 56(sp)                      # 4-byte Folded Reload
	lw	a6, 200(sp)                     # 4-byte Folded Reload
	add	a6, t0, a6
	slli	a3, a3, 1
	slli	a7, a7, 1
	add	a4, t0, a4
	slli	a5, a5, 1
	add	a3, a6, a3
	add	a7, t0, a7
	add	a5, t0, a5
	flw	fs8, 0(a3)
	flw	fs9, 0(a7)
	flw	fs10, 0(a4)
	flw	fs11, 0(a5)
	andi	a3, a0, 1
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	add	a2, a0, a2
	sw	a3, 208(sp)                     # 4-byte Folded Spill
	slli	a3, a3, 2
	sw	a3, 188(sp)                     # 4-byte Folded Spill
	add	a2, a2, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	fsw	ft0, 0(a2)
	fsw	ft2, 8(a2)
	fsw	ft4, 16(a2)
	fsw	ft6, 24(a2)
	fsw	ft1, 64(a2)
	fsw	ft3, 72(a2)
	fsw	ft5, 80(a2)
	fsw	ft7, 88(a2)
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, a0
	sw	ra, 248(sp)                     # 4-byte Folded Spill
	sw	s7, 196(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_66
# %bb.29:                               #   in Loop: Header=BB0_14 Depth=1
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	sw	s6, 184(sp)                     # 4-byte Folded Spill
	addi	a0, ra, 1
	addi	a1, ra, 2
	sw	a1, 264(sp)                     # 4-byte Folded Spill
	addi	a1, ra, 3
	sw	a1, 260(sp)                     # 4-byte Folded Spill
	addi	a1, ra, 4
	sw	a1, 256(sp)                     # 4-byte Folded Spill
	addi	a1, ra, 5
	sw	a1, 252(sp)                     # 4-byte Folded Spill
	addi	a1, ra, 6
	sw	a1, 240(sp)                     # 4-byte Folded Spill
	addi	a1, ra, 7
	sw	a1, 236(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	mv	a4, s8
	j	.LBB0_31
.LBB0_30:                               # %join_stub169
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa5, fa5, fa4
	vx_join	a5
	fmax.s	fa5, fa5, fa3
	add	a4, a4, s0
	lw	a5, 232(sp)                     # 4-byte Folded Reload
	add	a2, a2, a5
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	sltiu	a5, a4, 16
	xori	a5, a5, 1
	vx_pred_n	a5, a1
	bnez	a5, .LBB0_47
.LBB0_31:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a5, 244(sp)                     # 4-byte Folded Reload
	add	a5, a5, a4
	slt	a7, a5, ra
	vx_split	a6, a7
	fmv.s	fa5, fs3
	bnez	a7, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa5, -28(a2)
	fmul.s	fa5, fa5, fs4
.LBB0_33:                               # %join_stub176
                                        #   in Loop: Header=BB0_31 Depth=2
	vx_join	a6
	sltiu	a7, a0, 9
	slt	a6, ra, a5
	sw	a7, 228(sp)                     # 4-byte Folded Spill
	and	a7, a7, a6
	vx_split_n	a6, a7
	fmv.s	fa3, fs3
	beqz	a7, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa4, -24(a2)
	fmul.s	fa3, fa4, fs4
.LBB0_35:                               # %join_stub175
                                        #   in Loop: Header=BB0_31 Depth=2
	vx_join	a6
	lw	a6, 264(sp)                     # 4-byte Folded Reload
	sltiu	a7, a6, 9
	slt	a6, a5, a6
	xori	a6, a6, 1
	sw	a7, 224(sp)                     # 4-byte Folded Spill
	and	a7, a7, a6
	vx_split_n	a6, a7
	fmv.s	fa4, fs3
	beqz	a7, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa4, -20(a2)
	fmul.s	fa4, fa4, fs4
.LBB0_37:                               # %join_stub174
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa3, fa5, fa3
	vx_join	a6
	lw	a6, 260(sp)                     # 4-byte Folded Reload
	sltiu	s2, a6, 9
	slt	a6, a5, a6
	xori	a6, a6, 1
	and	a7, s2, a6
	vx_split_n	a6, a7
	fmv.s	fa5, fs3
	beqz	a7, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa5, -16(a2)
	fmul.s	fa5, fa5, fs4
.LBB0_39:                               # %join_stub173
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	a6
	lw	a6, 256(sp)                     # 4-byte Folded Reload
	sltiu	s11, a6, 9
	slt	a6, a5, a6
	xori	a6, a6, 1
	and	a7, s11, a6
	vx_split_n	a6, a7
	fmv.s	fa4, fs3
	beqz	a7, .LBB0_41
# %bb.40:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa4, -12(a2)
	fmul.s	fa4, fa4, fs4
.LBB0_41:                               # %join_stub172
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa3, fa3, fa5
	vx_join	a6
	lw	a6, 252(sp)                     # 4-byte Folded Reload
	sltiu	s10, a6, 9
	slt	a6, a5, a6
	xori	a6, a6, 1
	and	a7, s10, a6
	vx_split_n	a6, a7
	fmv.s	fa5, fs3
	beqz	a7, .LBB0_43
# %bb.42:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa5, -8(a2)
	fmul.s	fa5, fa5, fs4
.LBB0_43:                               # %join_stub171
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	a6
	lw	a6, 240(sp)                     # 4-byte Folded Reload
	sltiu	s1, a6, 9
	slt	a6, a5, a6
	xori	a6, a6, 1
	and	a7, s1, a6
	vx_split_n	a6, a7
	fmv.s	fa4, fs3
	beqz	a7, .LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa4, -4(a2)
	fmul.s	fa4, fa4, fs4
.LBB0_45:                               # %join_stub170
                                        #   in Loop: Header=BB0_31 Depth=2
	fmax.s	fa5, fa3, fa5
	vx_join	a6
	lw	a6, 236(sp)                     # 4-byte Folded Reload
	sltiu	s9, a6, 9
	slt	a5, a5, a6
	xori	a5, a5, 1
	and	a6, s9, a5
	vx_split_n	a5, a6
	fmv.s	fa3, fs3
	beqz	a6, .LBB0_30
# %bb.46:                               #   in Loop: Header=BB0_31 Depth=2
	flw	fa3, 0(a2)
	fmul.s	fa3, fa3, fs4
	j	.LBB0_30
.LBB0_47:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 212(sp)                     # 4-byte Folded Reload
	lw	a1, 220(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a0
	#NO_APP
	csrr	a0, tmask
	sw	a0, 204(sp)                     # 4-byte Folded Spill
	lw	s6, 140(sp)                     # 4-byte Folded Reload
	lw	s7, 112(sp)                     # 4-byte Folded Reload
	lw	s3, 176(sp)                     # 4-byte Folded Reload
	j	.LBB0_49
.LBB0_48:                               # %join_stub161
                                        #   in Loop: Header=BB0_49 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs2
	call	expf
	fadd.s	fa5, fs0, fa0
	add	s3, s3, s0
	lw	a0, 232(sp)                     # 4-byte Folded Reload
	add	s7, s7, a0
	fsw	fa5, 64(s6)
	add	s6, s6, s5
	sltiu	a0, s3, 16
	xori	a0, a0, 1
	lw	a1, 204(sp)                     # 4-byte Folded Reload
	vx_pred_n	a0, a1
	lw	ra, 248(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_65
.LBB0_49:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s8, 244(sp)                     # 4-byte Folded Reload
	add	s8, s8, s3
	slt	a1, s8, ra
	vx_split	a0, a1
	fmv.s	fa5, fs3
	bnez	a1, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_49 Depth=2
	flw	fa5, -28(s7)
	fmul.s	fa5, fa5, fs4
.LBB0_51:                               # %join_stub168
                                        #   in Loop: Header=BB0_49 Depth=2
	vx_join	a0
	flw	fa4, -1024(s6)
	flw	fa3, 0(s6)
	fmax.s	fs2, fa4, fa3
	fsub.s	fa0, fa5, fs2
	call	expf
	fmv.s	fs1, fa0
	lw	a0, 248(sp)                     # 4-byte Folded Reload
	slt	a0, a0, s8
	lw	a1, 228(sp)                     # 4-byte Folded Reload
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs3
	beqz	a1, .LBB0_53
# %bb.52:                               #   in Loop: Header=BB0_49 Depth=2
	flw	fa5, -24(s7)
	fmul.s	fa5, fa5, fs4
.LBB0_53:                               # %join_stub167
                                        #   in Loop: Header=BB0_49 Depth=2
	vx_join	a0
	fsub.s	fa0, fa5, fs2
	call	expf
	lw	a0, 264(sp)                     # 4-byte Folded Reload
	slt	a0, s8, a0
	xori	a0, a0, 1
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	and	a1, a1, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs3
	beqz	a1, .LBB0_55
# %bb.54:                               #   in Loop: Header=BB0_49 Depth=2
	flw	fa5, -20(s7)
	fmul.s	fa5, fa5, fs4
.LBB0_55:                               # %join_stub166
                                        #   in Loop: Header=BB0_49 Depth=2
	fadd.s	fs0, fs1, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs2
	call	expf
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	slt	a0, s8, a0
	xori	a0, a0, 1
	and	a1, s2, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs3
	beqz	a1, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_49 Depth=2
	flw	fa5, -16(s7)
	fmul.s	fa5, fa5, fs4
.LBB0_57:                               # %join_stub165
                                        #   in Loop: Header=BB0_49 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs2
	call	expf
	lw	a0, 256(sp)                     # 4-byte Folded Reload
	slt	a0, s8, a0
	xori	a0, a0, 1
	and	a1, s11, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs3
	beqz	a1, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_49 Depth=2
	flw	fa5, -12(s7)
	fmul.s	fa5, fa5, fs4
.LBB0_59:                               # %join_stub164
                                        #   in Loop: Header=BB0_49 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs2
	call	expf
	lw	a0, 252(sp)                     # 4-byte Folded Reload
	slt	a0, s8, a0
	xori	a0, a0, 1
	and	a1, s10, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs3
	beqz	a1, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_49 Depth=2
	flw	fa5, -8(s7)
	fmul.s	fa5, fa5, fs4
.LBB0_61:                               # %join_stub163
                                        #   in Loop: Header=BB0_49 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs2
	call	expf
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	slt	a0, s8, a0
	xori	a0, a0, 1
	and	a1, s1, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs3
	beqz	a1, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_49 Depth=2
	flw	fa5, -4(s7)
	fmul.s	fa5, fa5, fs4
.LBB0_63:                               # %join_stub162
                                        #   in Loop: Header=BB0_49 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs2
	call	expf
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	slt	a0, s8, a0
	xori	a0, a0, 1
	and	a1, s9, a0
	vx_split_n	a0, a1
	lui	a2, 1046528
	fmv.w.x	fa5, a2
	beqz	a1, .LBB0_48
# %bb.64:                               #   in Loop: Header=BB0_49 Depth=2
	flw	fa5, 0(s7)
	fmul.s	fa5, fa5, fs4
	j	.LBB0_48
.LBB0_65:                               # %.loopexit22.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s10, 212(sp)                    # 4-byte Folded Reload
	lw	s9, 220(sp)                     # 4-byte Folded Reload
	lw	s11, 136(sp)                    # 4-byte Folded Reload
	lw	s6, 184(sp)                     # 4-byte Folded Reload
	lw	s7, 196(sp)                     # 4-byte Folded Reload
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	j	.LBB0_67
.LBB0_66:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
.LBB0_67:                               # %join_stub177
                                        #   in Loop: Header=BB0_14 Depth=1
	slli	s1, s7, 3
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	lw	s8, 176(sp)                     # 4-byte Folded Reload
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 124(sp)                     # 4-byte Folded Reload
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a0, a1
	#NO_APP
	#APP
	csrr	a0, 3288
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a0, a0, 5
	slli	a2, a1, 3
	add	a1, a1, ra
	add	a1, a2, a1
	lw	t6, 160(sp)                     # 4-byte Folded Reload
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_69:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a0, 124(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, s10
	#NO_APP
	vx_split_n	s2, s6
	beqz	s6, .LBB0_75
# %bb.70:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	s3, tmask
	lw	s6, 48(sp)                      # 4-byte Folded Reload
	lw	s7, 36(sp)                      # 4-byte Folded Reload
	j	.LBB0_72
.LBB0_71:                               # %join_stub159
                                        #   in Loop: Header=BB0_72 Depth=2
	vx_join	a1
	slli	a0, a0, 2
	add	a1, s11, a0
	lw	a2, 164(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	flw	fa4, 0(a1)
	flw	fa3, 0(a0)
	fmax.s	fa4, fa4, fa3
	fsub.s	fa0, fa5, fa4
	call	expf
	call	__truncsfhf2
	fmv.x.w	a0, fa0
	add	s8, s8, s0
	add	s6, s6, s5
	sh	a0, 0(s7)
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	add	s7, s7, a0
	sltiu	a0, s8, 128
	xori	a0, a0, 1
	vx_pred_n	a0, s3
	lw	ra, 248(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_74
.LBB0_72:                               # %.preheader20
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a1, s8, 7
	srli	a0, s8, 3
	or	a1, a1, ra
	lw	a2, 244(sp)                     # 4-byte Folded Reload
	or	a2, a0, a2
	slt	a2, a2, a1
	sltiu	a1, a1, 9
	not	a2, a2
	and	a2, a2, a1
	vx_split_n	a1, a2
	lui	a3, 1046528
	fmv.w.x	fa5, a3
	beqz	a2, .LBB0_71
# %bb.73:                               #   in Loop: Header=BB0_72 Depth=2
	flw	fa5, 0(s6)
	fmul.s	fa5, fa5, fs4
	j	.LBB0_71
.LBB0_74:                               # %.loopexit21.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	s7, 196(sp)                     # 4-byte Folded Reload
.LBB0_75:                               # %join_stub160
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s2
	li	a0, 0
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	add	a1, s7, a1
	lw	s2, 64(sp)                      # 4-byte Folded Reload
	lw	a2, 200(sp)                     # 4-byte Folded Reload
	add	a2, s2, a2
	slli	a3, s1, 1
	lw	a5, 192(sp)                     # 4-byte Folded Reload
	or	a4, s1, a5
	add	s1, s1, a5
	slli	a5, s7, 7
	add	a2, a2, a3
	sw	a2, 240(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 1
	slli	s1, s1, 1
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	add	a5, a2, a5
	slli	s6, a1, 7
	slli	a2, a1, 2
	addi	a1, a1, 2
	add	a4, s2, a4
	sw	a4, 236(sp)                     # 4-byte Folded Spill
	add	s2, s1, s2
	lw	a3, 188(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	sw	a3, 228(sp)                     # 4-byte Folded Spill
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	add	s6, a3, s6
	add	a4, s11, a2
	sw	a4, 224(sp)                     # 4-byte Folded Spill
	lw	a4, 164(sp)                     # 4-byte Folded Reload
	add	a2, a4, a2
	sw	a2, 204(sp)                     # 4-byte Folded Spill
	mv	a2, s11
	slli	s11, a1, 7
	slli	a1, a1, 2
	add	s11, a3, s11
	add	a2, a2, a1
	sw	a2, 200(sp)                     # 4-byte Folded Spill
	add	a1, a4, a1
	sw	a1, 196(sp)                     # 4-byte Folded Spill
	addi	a1, s6, 8
	sw	a1, 192(sp)                     # 4-byte Folded Spill
	addi	a1, s6, 16
	sw	a1, 188(sp)                     # 4-byte Folded Spill
	addi	a1, s6, 24
	sw	a1, 184(sp)                     # 4-byte Folded Spill
	addi	s3, s11, 8
	addi	s1, s11, 16
	addi	s7, s11, 24
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	sub	s8, s4, a1
	j	.LBB0_77
.LBB0_76:                               # %join_stub158
                                        #   in Loop: Header=BB0_77 Depth=2
	flw	fa5, 264(sp)                    # 4-byte Folded Reload
	flw	fa4, 260(sp)                    # 4-byte Folded Reload
	fmul.s	ft0, fa5, fa4
	flw	fa5, 256(sp)                    # 4-byte Folded Reload
	fmul.s	ft1, fa5, fs2
	flw	fa5, 252(sp)                    # 4-byte Folded Reload
	fmul.s	ft2, fa5, fs3
	fmul.s	ft3, fs0, fs4
	fmul.s	ft4, fs9, fs5
	fmul.s	ft5, fs1, fs6
	fmul.s	ft6, fs10, fs7
	fmul.s	ft7, fs11, fa0
	vx_join	a0
	lw	s10, 212(sp)                    # 4-byte Folded Reload
	mv	a1, s8
	lw	a2, 220(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a2, s10
	#NO_APP
	lw	a0, 240(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 236(sp)                     # 4-byte Folded Reload
	flw	fs9, 8(a0)
	flw	fs10, 32(s2)
	flw	fs11, 40(s2)
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	or	a0, s9, a0
	slli	a0, a0, 2
	lw	a3, 228(sp)                     # 4-byte Folded Reload
	add	a0, a3, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a2, s10
	#NO_APP
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 256(a0)
	fsw	ft3, 264(a0)
	fsw	ft5, 272(a0)
	fsw	ft7, 280(a0)
	addi	a0, s9, 8
	li	a1, 24
	bgeu	s9, a1, .LBB0_80
.LBB0_77:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_79 Depth 3
	mv	s9, a0
	lw	a0, 208(sp)                     # 4-byte Folded Reload
	or	s10, s9, a0
	lw	a0, 224(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	slli	s10, s10, 2
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	add	a0, s6, s10
	flw	fa3, 0(a0)
	fsw	fa3, 264(sp)                    # 4-byte Folded Spill
	fmax.s	fa4, fa5, fa4
	fsub.s	fs7, fa5, fa4
	fmv.s	fa0, fs7
	call	expf
	fsw	fa0, 260(sp)                    # 4-byte Folded Spill
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	flw	fa5, 0(a0)
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	flw	fa4, 0(a0)
	add	a0, s11, s10
	flw	fa3, 0(a0)
	fsw	fa3, 256(sp)                    # 4-byte Folded Spill
	fmax.s	fa4, fa5, fa4
	fsub.s	fs8, fa5, fa4
	fmv.s	fa0, fs8
	call	expf
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	add	a0, a0, s10
	flw	fa5, 0(a0)
	fsw	fa5, 252(sp)                    # 4-byte Folded Spill
	fmv.s	fs2, fa0
	fmv.s	fa0, fs7
	call	expf
	add	a0, s3, s10
	flw	fs0, 0(a0)
	fmv.s	fs3, fa0
	fmv.s	fa0, fs8
	call	expf
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	add	a0, a0, s10
	flw	fs9, 0(a0)
	fmv.s	fs4, fa0
	fmv.s	fa0, fs7
	call	expf
	add	a0, s1, s10
	flw	fs1, 0(a0)
	fmv.s	fs5, fa0
	fmv.s	fa0, fs8
	call	expf
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	add	a0, a0, s10
	flw	fs10, 0(a0)
	fmv.s	fs6, fa0
	fmv.s	fa0, fs7
	call	expf
	add	s10, s7, s10
	flw	fs11, 0(s10)
	fmv.s	fs7, fa0
	fmv.s	fa0, fs8
	call	expf
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_76
# %bb.78:                               #   in Loop: Header=BB0_77 Depth=2
	slli	a1, s9, 1
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	csrr	a2, tmask
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	lw	a4, 176(sp)                     # 4-byte Folded Reload
.LBB0_79:                               #   Parent Loop BB0_14 Depth=1
                                        #     Parent Loop BB0_77 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	srli	a5, a4, 3
	andi	a6, a4, 7
	slli	a7, a6, 1
	slli	t0, a5, 6
	or	a7, t0, a7
	andi	t0, a5, 4
	srli	a6, a6, 1
	or	a6, t0, a6
	andi	t0, a3, 4
	add	a4, a4, s0
	add	a3, a3, s5
	andi	a5, a5, 3
	or	a5, t0, a5
	sltiu	t0, a4, 64
	add	a7, a1, a7
	slli	a6, a6, 3
	lh	a7, 0(a7)
	or	a5, a6, a5
	slli	a5, a5, 1
	add	a5, s4, a5
	sh	a7, 0(a5)
	vx_pred	t0, a2
	bnez	t0, .LBB0_79
	j	.LBB0_76
.LBB0_80:                               #   in Loop: Header=BB0_14 Depth=1
	lw	s9, 220(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	s8, 176(sp)                     # 4-byte Folded Reload
	lw	s11, 136(sp)                    # 4-byte Folded Reload
	lw	ra, 248(sp)                     # 4-byte Folded Reload
	lw	s2, 132(sp)                     # 4-byte Folded Reload
	lw	s3, 172(sp)                     # 4-byte Folded Reload
	flw	fs3, 80(sp)                     # 4-byte Folded Reload
	flw	fs4, 76(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_83
# %bb.81:                               # %.preheader18.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	mv	a4, s8
.LBB0_82:                               # %.preheader18
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s0
	add	a2, a2, s5
	sltiu	a5, a4, 512
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_82
.LBB0_83:                               # %join_stub157
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	vx_split_n	s1, a0
	beqz	a0, .LBB0_89
# %bb.84:                               # %.preheader17.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a0, tmask
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	lw	a2, 140(sp)                     # 4-byte Folded Reload
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	mv	a4, s8
.LBB0_85:                               # %.preheader17
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a1)
	flw	fa4, 0(a2)
	add	a4, a4, s0
	add	a2, a2, s5
	add	a1, a1, s5
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a0
	bnez	a5, .LBB0_85
# %bb.86:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	csrr	s2, tmask
	lw	s3, 144(sp)                     # 4-byte Folded Reload
	lw	s6, 108(sp)                     # 4-byte Folded Reload
	mv	s7, s8
.LBB0_87:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(s3)
	flw	fa4, 1024(s3)
	fmax.s	fa4, fa5, fa4
	fsub.s	fa0, fa5, fa4
	call	expf
	flw	fa5, 64(s3)
	flw	fa4, 1088(s3)
	add	s7, s7, s0
	add	s3, s3, s5
	sltiu	a0, s7, 16
	fmadd.s	fa5, fa0, fa5, fa4
	fsw	fa5, 0(s6)
	add	s6, s6, s5
	vx_pred	a0, s2
	bnez	a0, .LBB0_87
# %bb.88:                               # %.loopexit16.loopexit
                                        #   in Loop: Header=BB0_14 Depth=1
	lw	ra, 248(sp)                     # 4-byte Folded Reload
	lw	s2, 132(sp)                     # 4-byte Folded Reload
	lw	s3, 172(sp)                     # 4-byte Folded Reload
	j	.LBB0_90
.LBB0_89:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
.LBB0_90:                               # %join_stub156
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	s1
	lui	a5, 2
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	s1, 100(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_93
# %bb.91:                               # %.preheader14.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	mv	a3, s8
.LBB0_92:                               # %.preheader14
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	a4, a2, a5
	flw	fa5, -1536(a4)
	add	a3, a3, s0
	sltiu	a4, a3, 512
	fsw	fa5, 512(a2)
	add	a2, a2, s5
	vx_pred	a4, a1
	bnez	a4, .LBB0_92
.LBB0_93:                               # %join_stub155
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_12
# %bb.94:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_14 Depth=1
	csrr	a1, tmask
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	lw	a3, 144(sp)                     # 4-byte Folded Reload
	mv	a4, s8
.LBB0_95:                               # %.preheader
                                        #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s0
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_95
# %bb.96:                               #   in Loop: Header=BB0_14 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s9, s10
	#NO_APP
	csrr	a1, tmask
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	mv	a4, s8
.LBB0_97:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s0
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_97
	j	.LBB0_13
.LBB0_98:
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_103
# %bb.99:
	#APP
	csrr	a2, 3288
	#NO_APP
	slli	a1, s8, 2
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	add	a1, a1, a3
	addi	a1, a1, 512
	slli	a2, a2, 5
	csrr	a3, tmask
	lw	t2, 12(sp)                      # 4-byte Folded Reload
	j	.LBB0_101
.LBB0_100:                              # %join_stub
                                        #   in Loop: Header=BB0_101 Depth=1
	vx_join	a4
	add	s8, s8, s0
	add	a1, a1, s5
	sltiu	a4, s8, 512
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_103
.LBB0_101:                              # =>This Inner Loop Header: Depth=1
	srli	a7, s8, 5
	andi	a4, s8, 31
	lw	a5, 244(sp)                     # 4-byte Folded Reload
	or	a5, a7, a5
	or	a6, a4, a2
	slti	a4, a5, 9
	slti	t0, a6, 16
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_100
# %bb.102:                              #   in Loop: Header=BB0_101 Depth=1
	flw	fa5, 0(a1)
	slli	a7, a7, 2
	lw	t0, 24(s1)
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
	j	.LBB0_100
.LBB0_103:                              # %join_stub153
	vx_join	a0
	lw	ra, 476(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 480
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
