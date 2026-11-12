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
	sw	a0, 208(sp)
	#APP
	csrr	t4, 3283
	#NO_APP
	#APP
	csrr	s8, 3289
	#NO_APP
	#APP
	csrr	s11, 3295
	#NO_APP
	sltiu	a1, t4, 256
	vx_split_n	a0, a1
	slli	s1, s8, 1
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	beqz	a1, .LBB0_5
# %bb.1:
	#APP
	csrr	a2, 3287
	#NO_APP
	#APP
	csrr	a3, 3286
	#NO_APP
	slli	a1, t4, 1
	add	a1, s11, a1
	slli	a4, a2, 3
	slli	a3, a3, 4
	add	a2, a4, a2
	add	a2, a3, a2
	csrr	a3, tmask
	mv	a4, t4
	j	.LBB0_3
.LBB0_2:                                # %join_stub185
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	a6
	sh	a5, 0(a1)
	add	a4, a4, s8
	add	a1, a1, s1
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
.LBB0_5:                                # %join_stub186
	slli	a1, t4, 1
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	vx_join	a0
	#APP
	csrr	s6, 3280
	#NO_APP
	#APP
	csrr	s7, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	sltiu	a2, t4, 512
	vx_split_n	a0, a2
	slli	a1, t4, 2
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	slli	s5, s8, 2
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_8
# %bb.6:                                # %.preheader32.preheader
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	add	a1, a1, s11
	addi	a1, a1, 512
	csrr	a2, tmask
	mv	a3, t4
.LBB0_7:                                # %.preheader32
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a1)
	add	a3, a3, s8
	add	a1, a1, s5
	sltiu	a4, a3, 512
	vx_pred	a4, a2
	bnez	a4, .LBB0_7
.LBB0_8:                                # %join_stub184
	vx_join	a0
	li	a0, 5
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	slli	a0, a0, 9
	addi	a1, s11, 2047
	sltiu	a3, t4, 16
	vx_split_n	a2, a3
	sw	a3, 108(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_11
# %bb.9:                                # %.preheader30.preheader
	lw	a4, 12(sp)                      # 4-byte Folded Reload
	add	a4, a4, a0
	csrr	a3, tmask
	add	a4, s11, a4
	lui	a5, 1046528
	mv	a6, t4
.LBB0_10:                               # %.preheader30
                                        # =>This Inner Loop Header: Depth=1
	sw	a5, 0(a4)
	add	a6, a6, s8
	add	a4, a4, s5
	sltiu	a7, a6, 16
	vx_pred	a7, a3
	bnez	a7, .LBB0_10
.LBB0_11:                               # %join_stub183
	addi	s2, a1, 513
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	lw	a3, 108(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a3
	beqz	a3, .LBB0_14
# %bb.12:                               # %.preheader28.preheader
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	add	a3, a0, a3
	add	a3, a3, s11
	addi	a3, a3, 64
	csrr	a4, tmask
	mv	a5, t4
.LBB0_13:                               # %.preheader28
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	a5, a5, s8
	add	a3, a3, s5
	sltiu	a6, a5, 16
	vx_pred	a6, a4
	bnez	a6, .LBB0_13
.LBB0_14:                               # %join_stub182
	addi	a3, a1, 577
	sw	a3, 8(sp)                       # 4-byte Folded Spill
	vx_join	a2
	li	t3, 0
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	addi	a2, a1, 641
	sw	a2, 168(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 897
	sw	a2, 112(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 1409
	sw	a2, 148(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 1537
	sw	a2, 144(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 901
	sw	a2, 140(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 905
	sw	a2, 136(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 909
	sw	a2, 132(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 913
	sw	a2, 128(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 917
	sw	a2, 124(sp)                     # 4-byte Folded Spill
	addi	a2, a1, 921
	sw	a2, 120(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 925
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	add	a1, a0, a1
	lw	a4, 12(sp)                      # 4-byte Folded Reload
	add	a2, a4, a0
	slli	a3, t4, 5
	slli	a5, s8, 5
	sw	a5, 164(sp)                     # 4-byte Folded Spill
	add	a7, s11, a4
	li	a4, 3
	lui	t0, 2
	fmv.w.x	fs1, zero
	lui	t1, 1046528
	lui	a5, 256000
	#APP
	csrr	a6, 3286
	#NO_APP
	add	a1, a1, s11
	add	t2, s11, a2
	add	a0, a0, a3
	slli	a4, a4, 11
	add	a2, a7, t0
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	addi	a2, t0, 64
	fmv.w.x	fs2, t1
	fmv.w.x	fs3, a5
	lui	a5, 2
	addi	a3, a1, 128
	sw	a3, 36(sp)                      # 4-byte Folded Spill
	addi	a3, t2, 384
	sw	a3, 32(sp)                      # 4-byte Folded Spill
	addi	a3, t2, 896
	sw	a3, 64(sp)                      # 4-byte Folded Spill
	add	a0, a0, s11
	addi	a3, t2, 960
	sw	a3, 28(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1024
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	add	a4, a7, a4
	sw	a4, 20(sp)                      # 4-byte Folded Spill
	sw	a7, 72(sp)                      # 4-byte Folded Spill
	add	a2, a7, a2
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	sw	t2, 88(sp)                      # 4-byte Folded Spill
	addi	a1, t2, 64
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 412
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	slli	a6, a6, 4
	sw	a6, 176(sp)                     # 4-byte Folded Spill
	addi	a6, a6, 16
	sw	a6, 80(sp)                      # 4-byte Folded Spill
	sw	s8, 172(sp)                     # 4-byte Folded Spill
	sw	s11, 76(sp)                     # 4-byte Folded Spill
	sw	s1, 160(sp)                     # 4-byte Folded Spill
	sw	s6, 100(sp)                     # 4-byte Folded Spill
	sw	s7, 96(sp)                      # 4-byte Folded Spill
	sw	s9, 40(sp)                      # 4-byte Folded Spill
	sw	t4, 104(sp)                     # 4-byte Folded Spill
	sw	s2, 84(sp)                      # 4-byte Folded Spill
	j	.LBB0_17
.LBB0_15:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
.LBB0_16:                               # %join_stub149
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	addi	t3, t3, 8
.LBB0_17:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_23 Depth 2
                                        #     Child Loop BB0_26 Depth 2
                                        #     Child Loop BB0_32 Depth 2
                                        #     Child Loop BB0_50 Depth 2
                                        #     Child Loop BB0_71 Depth 2
                                        #     Child Loop BB0_77 Depth 2
                                        #     Child Loop BB0_94 Depth 2
                                        #     Child Loop BB0_99 Depth 2
                                        #     Child Loop BB0_101 Depth 2
                                        #     Child Loop BB0_106 Depth 2
                                        #     Child Loop BB0_109 Depth 2
                                        #     Child Loop BB0_111 Depth 2
	li	a0, 9
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	bge	a1, a0, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a0, 80(sp)                      # 4-byte Folded Reload
.LBB0_19:                               #   in Loop: Header=BB0_17 Depth=1
	bge	t3, a0, .LBB0_113
# %bb.20:                               #   in Loop: Header=BB0_17 Depth=1
	sltiu	a0, t4, 128
	vx_split_n	s2, a0
	sw	t3, 204(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_28
# %bb.21:                               # %.preheader27.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a0, tmask
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	mv	a2, t4
	j	.LBB0_23
.LBB0_22:                               # %join_stub180
                                        #   in Loop: Header=BB0_23 Depth=2
	vx_join	a3
	sh	a4, 0(a1)
	add	a2, a2, s8
	add	a1, a1, s1
	sltiu	a3, a2, 128
	xori	a3, a3, 1
	vx_pred_n	a3, a0
	bnez	a3, .LBB0_25
.LBB0_23:                               # %.preheader27
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a4, 0
	andi	a3, a2, 7
	or	a5, a3, t3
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
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	csrr	s0, tmask
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 32(sp)                      # 4-byte Folded Reload
	mv	s10, t4
	mv	s6, t4
.LBB0_26:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a0, s3, 240
	slli	a0, a0, 1
	add	s8, s11, a0
	lhu	a0, 0(s8)
	andi	s1, s6, 7
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	s1, s1, 1
	lw	s7, 168(sp)                     # 4-byte Folded Reload
	add	s7, s7, s1
	lhu	a0, 0(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 2(s8)
	fmadd.s	fs4, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 16(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 4(s8)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 32(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 6(s8)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 48(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 8(s8)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 64(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 10(s8)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 80(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 12(s8)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 96(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 14(s8)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 112(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 16(s8)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 128(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 18(s8)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 144(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 20(s8)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 160(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 22(s8)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 176(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 24(s8)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 192(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 26(s8)
	lw	s8, 172(sp)                     # 4-byte Folded Reload
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 208(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s1, s3, 1
	ori	a0, s1, 28
	add	a0, s11, a0
	lhu	a0, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 224(s7)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	ori	a0, s1, 30
	lw	s1, 160(sp)                     # 4-byte Folded Reload
	add	a0, s11, a0
	lhu	a0, 0(a0)
	fmadd.s	fs4, fs0, fa0, fs4
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	a0, s6, 1
	ori	a0, a0, 240
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	lhu	a0, 0(a0)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmadd.s	fa5, fs0, fa0, fs4
	add	s6, s6, s8
	add	s3, s3, s1
	fsw	fa5, 0(s4)
	add	s4, s4, s5
	sltiu	a0, s6, 128
	vx_pred	a0, s0
	bnez	a0, .LBB0_26
# %bb.27:                               # %.loopexit26.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s6, 100(sp)                     # 4-byte Folded Reload
	lw	s7, 96(sp)                      # 4-byte Folded Reload
	lw	t3, 204(sp)                     # 4-byte Folded Reload
	lui	a5, 2
	j	.LBB0_29
.LBB0_28:                               #   in Loop: Header=BB0_17 Depth=1
	mv	s10, t4
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
.LBB0_29:                               # %join_stub181
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	s2
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	vx_split_n	a2, a0
	addi	a1, t3, 1
	sw	a1, 152(sp)                     # 4-byte Folded Spill
	addi	a1, t3, 2
	sw	a1, 200(sp)                     # 4-byte Folded Spill
	addi	a1, t3, 3
	sw	a1, 196(sp)                     # 4-byte Folded Spill
	addi	a1, t3, 4
	sw	a1, 192(sp)                     # 4-byte Folded Spill
	addi	a1, t3, 5
	sw	a1, 188(sp)                     # 4-byte Folded Spill
	addi	a1, t3, 6
	sw	a1, 184(sp)                     # 4-byte Folded Spill
	addi	a1, t3, 7
	sw	a1, 180(sp)                     # 4-byte Folded Spill
	lw	s2, 84(sp)                      # 4-byte Folded Reload
	beqz	a0, .LBB0_67
# %bb.30:                               #   in Loop: Header=BB0_17 Depth=1
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	csrr	a0, tmask
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	mv	a3, s10
	lw	a7, 152(sp)                     # 4-byte Folded Reload
	j	.LBB0_32
.LBB0_31:                               # %join_stub171
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa5, fa5, fa4
	vx_join	a4
	fmax.s	fa5, fa5, fa3
	add	a3, a3, s8
	lw	a4, 164(sp)                     # 4-byte Folded Reload
	add	a1, a1, a4
	fsw	fa5, 0(a2)
	add	a2, a2, s5
	sltiu	a4, a3, 16
	xori	a4, a4, 1
	vx_pred_n	a4, a0
	bnez	a4, .LBB0_48
.LBB0_32:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a4, 176(sp)                     # 4-byte Folded Reload
	add	a4, a4, a3
	slt	a6, a4, t3
	vx_split	a5, a6
	fmv.s	fa5, fs2
	bnez	a6, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa5, -28(a1)
	fmul.s	fa5, fa5, fs3
.LBB0_34:                               # %join_stub178
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	a5
	sltiu	s11, a7, 9
	slt	a5, t3, a4
	and	a6, s11, a5
	vx_split_n	a5, a6
	fmv.s	fa3, fs2
	beqz	a6, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -24(a1)
	fmul.s	fa3, fa4, fs3
.LBB0_36:                               # %join_stub177
                                        #   in Loop: Header=BB0_32 Depth=2
	vx_join	a5
	lw	a5, 200(sp)                     # 4-byte Folded Reload
	sltiu	s6, a5, 9
	slt	a5, a4, a5
	xori	a5, a5, 1
	and	a6, s6, a5
	vx_split_n	a5, a6
	fmv.s	fa4, fs2
	beqz	a6, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -20(a1)
	fmul.s	fa4, fa4, fs3
.LBB0_38:                               # %join_stub176
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa5, fa3
	vx_join	a5
	lw	a5, 196(sp)                     # 4-byte Folded Reload
	sltiu	s7, a5, 9
	slt	a5, a4, a5
	xori	a5, a5, 1
	and	a6, s7, a5
	vx_split_n	a5, a6
	fmv.s	fa5, fs2
	beqz	a6, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa5, -16(a1)
	fmul.s	fa5, fa5, fs3
.LBB0_40:                               # %join_stub175
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	a5
	lw	a5, 192(sp)                     # 4-byte Folded Reload
	sltiu	s3, a5, 9
	slt	a5, a4, a5
	xori	a5, a5, 1
	and	a6, s3, a5
	vx_split_n	a5, a6
	fmv.s	fa4, fs2
	beqz	a6, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -12(a1)
	fmul.s	fa4, fa4, fs3
.LBB0_42:                               # %join_stub174
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa3, fa5
	vx_join	a5
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	sltiu	s4, a5, 9
	slt	a5, a4, a5
	xori	a5, a5, 1
	and	a6, s4, a5
	vx_split_n	a5, a6
	fmv.s	fa5, fs2
	beqz	a6, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa5, -8(a1)
	fmul.s	fa5, fa5, fs3
.LBB0_44:                               # %join_stub173
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa3, fa3, fa4
	vx_join	a5
	lw	a5, 184(sp)                     # 4-byte Folded Reload
	sltiu	s9, a5, 9
	slt	a5, a4, a5
	xori	a5, a5, 1
	and	a6, s9, a5
	vx_split_n	a5, a6
	fmv.s	fa4, fs2
	beqz	a6, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa4, -4(a1)
	fmul.s	fa4, fa4, fs3
.LBB0_46:                               # %join_stub172
                                        #   in Loop: Header=BB0_32 Depth=2
	fmax.s	fa5, fa3, fa5
	vx_join	a5
	lw	a5, 180(sp)                     # 4-byte Folded Reload
	sltiu	s10, a5, 9
	slt	a4, a4, a5
	xori	a4, a4, 1
	and	a5, s10, a4
	vx_split_n	a4, a5
	fmv.s	fa3, fs2
	beqz	a5, .LBB0_31
# %bb.47:                               #   in Loop: Header=BB0_32 Depth=2
	flw	fa3, 0(a1)
	fmul.s	fa3, fa3, fs3
	j	.LBB0_31
.LBB0_48:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	csrr	a0, tmask
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	lw	s2, 28(sp)                      # 4-byte Folded Reload
	lw	s8, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 104(sp)                     # 4-byte Folded Reload
	j	.LBB0_50
.LBB0_49:                               # %join_stub163
                                        #   in Loop: Header=BB0_50 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs4
	call	expf
	fadd.s	fa5, fs0, fa0
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	add	s1, s1, a0
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	add	s8, s8, a0
	fsw	fa5, 0(s2)
	add	s2, s2, s5
	sltiu	a0, s1, 16
	xori	a0, a0, 1
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	vx_pred_n	a0, a1
	lw	t3, 204(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_66
.LBB0_50:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s0, 176(sp)                     # 4-byte Folded Reload
	add	s0, s0, s1
	slt	a1, s0, t3
	vx_split	a0, a1
	fmv.s	fa5, fs2
	bnez	a1, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_50 Depth=2
	flw	fa5, -28(s8)
	fmul.s	fa5, fa5, fs3
.LBB0_52:                               # %join_stub170
                                        #   in Loop: Header=BB0_50 Depth=2
	vx_join	a0
	flw	fa4, -960(s2)
	flw	fa3, -64(s2)
	fmax.s	fs4, fa4, fa3
	fsub.s	fa0, fa5, fs4
	call	expf
	fmv.s	fs0, fa0
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	slt	a0, a0, s0
	and	a1, s11, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs2
	beqz	a1, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_50 Depth=2
	flw	fa5, -24(s8)
	fmul.s	fa5, fa5, fs3
.LBB0_54:                               # %join_stub169
                                        #   in Loop: Header=BB0_50 Depth=2
	vx_join	a0
	fsub.s	fa0, fa5, fs4
	call	expf
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	slt	a0, s0, a0
	xori	a0, a0, 1
	and	a1, s6, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs2
	beqz	a1, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_50 Depth=2
	flw	fa5, -20(s8)
	fmul.s	fa5, fa5, fs3
.LBB0_56:                               # %join_stub168
                                        #   in Loop: Header=BB0_50 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs4
	call	expf
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	slt	a0, s0, a0
	xori	a0, a0, 1
	and	a1, s7, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs2
	beqz	a1, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_50 Depth=2
	flw	fa5, -16(s8)
	fmul.s	fa5, fa5, fs3
.LBB0_58:                               # %join_stub167
                                        #   in Loop: Header=BB0_50 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs4
	call	expf
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	slt	a0, s0, a0
	xori	a0, a0, 1
	and	a1, s3, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs2
	beqz	a1, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_50 Depth=2
	flw	fa5, -12(s8)
	fmul.s	fa5, fa5, fs3
.LBB0_60:                               # %join_stub166
                                        #   in Loop: Header=BB0_50 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs4
	call	expf
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	slt	a0, s0, a0
	xori	a0, a0, 1
	and	a1, s4, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs2
	beqz	a1, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_50 Depth=2
	flw	fa5, -8(s8)
	fmul.s	fa5, fa5, fs3
.LBB0_62:                               # %join_stub165
                                        #   in Loop: Header=BB0_50 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs4
	call	expf
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	slt	a0, s0, a0
	xori	a0, a0, 1
	and	a1, s9, a0
	vx_split_n	a0, a1
	fmv.s	fa5, fs2
	beqz	a1, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_50 Depth=2
	flw	fa5, -4(s8)
	fmul.s	fa5, fa5, fs3
.LBB0_64:                               # %join_stub164
                                        #   in Loop: Header=BB0_50 Depth=2
	fadd.s	fs0, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs4
	call	expf
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	slt	a0, s0, a0
	xori	a0, a0, 1
	and	a1, s10, a0
	vx_split_n	a0, a1
	lui	a2, 1046528
	fmv.w.x	fa5, a2
	beqz	a1, .LBB0_49
# %bb.65:                               #   in Loop: Header=BB0_50 Depth=2
	flw	fa5, 0(s8)
	fmul.s	fa5, fa5, fs3
	j	.LBB0_49
.LBB0_66:                               # %.loopexit25.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s9, 40(sp)                      # 4-byte Folded Reload
	lw	s10, 104(sp)                    # 4-byte Folded Reload
	lw	s8, 172(sp)                     # 4-byte Folded Reload
	lw	s11, 76(sp)                     # 4-byte Folded Reload
	lw	s1, 160(sp)                     # 4-byte Folded Reload
	lw	s6, 100(sp)                     # 4-byte Folded Reload
	lw	s7, 96(sp)                      # 4-byte Folded Reload
	lw	s2, 84(sp)                      # 4-byte Folded Reload
	lui	a5, 2
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	j	.LBB0_68
.LBB0_67:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
.LBB0_68:                               # %join_stub179
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_74
# %bb.69:                               #   in Loop: Header=BB0_17 Depth=1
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
	lw	a4, 24(sp)                      # 4-byte Folded Reload
	mv	a5, s10
	j	.LBB0_71
.LBB0_70:                               # %join_stub161
                                        #   in Loop: Header=BB0_71 Depth=2
	vx_join	a7
	sh	a6, 0(a4)
	add	a5, a5, s8
	add	a4, a4, s1
	sltiu	a6, a5, 256
	xori	a6, a6, 1
	vx_pred_n	a6, a1
	bnez	a6, .LBB0_73
.LBB0_71:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a6, 0
	srli	a7, a5, 5
	andi	t0, a5, 31
	or	t1, a7, t3
	or	t0, t0, a3
	add	t1, t1, a2
	slti	a7, t1, 9
	slti	t2, t0, 16
	and	t2, t2, a7
	vx_split_n	a7, t2
	beqz	t2, .LBB0_70
# %bb.72:                               #   in Loop: Header=BB0_71 Depth=2
	lw	a6, 16(s9)
	slli	t1, t1, 5
	add	a6, a6, t1
	slli	t0, t0, 1
	add	a6, a6, t0
	lh	a6, 0(a6)
	j	.LBB0_70
.LBB0_73:                               # %.loopexit24.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lui	a5, 2
.LBB0_74:                               # %join_stub162
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a0
	beqz	a0, .LBB0_96
# %bb.75:                               #   in Loop: Header=BB0_17 Depth=1
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	sltiu	a0, a0, 9
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	lw	s6, 72(sp)                      # 4-byte Folded Reload
	mv	s11, s10
	j	.LBB0_77
.LBB0_76:                               # %join_stub152
                                        #   in Loop: Header=BB0_77 Depth=2
	fmadd.s	fs5, fs0, fa0, fs5
	vx_join	a0
	fsub.s	fa0, fa5, fs4
	call	expf
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 448(s4)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmadd.s	fa5, fs0, fa0, fs5
	lui	a0, 1
	add	a0, s6, a0
	add	s11, s11, s8
	add	s6, s6, s5
	fsw	fa5, 0(a0)
	sltiu	a0, s11, 512
	xori	a0, a0, 1
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	vx_pred_n	a0, a1
	bnez	a0, .LBB0_93
.LBB0_77:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	s0, s11, 5
	slli	a0, s0, 2
	add	a1, s2, a0
	lw	a2, 148(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	flw	fa5, 0(a1)
	flw	fa4, 0(a0)
	flw	fs0, 512(s6)
	fmax.s	fs4, fa5, fa4
	fsub.s	fa0, fa5, fs4
	call	expf
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	or	s3, s0, a0
	lui	a0, 1046528
	fmv.w.x	fa5, a0
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	slt	a1, s3, a0
	vx_split	a0, a1
	andi	s7, s11, 480
	bnez	a1, .LBB0_79
# %bb.78:                               #   in Loop: Header=BB0_77 Depth=2
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	add	a1, a1, s7
	flw	fa5, 0(a1)
	fmul.s	fa5, fa5, fs3
.LBB0_79:                               # %join_stub159
                                        #   in Loop: Header=BB0_77 Depth=2
	andi	s0, s11, 31
	fmul.s	fs5, fs0, fa0
	vx_join	a0
	fsub.s	fa0, fa5, fs4
	call	expf
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	s0, s0, 1
	lw	s4, 144(sp)                     # 4-byte Folded Reload
	add	s4, s4, s0
	lhu	a0, 0(s4)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lw	a0, 204(sp)                     # 4-byte Folded Reload
	slt	a0, a0, s3
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	and	a1, a1, a0
	vx_split_n	a0, a1
	lui	a2, 1046528
	fmv.w.x	fa5, a2
	beqz	a1, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_77 Depth=2
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	add	a1, a1, s7
	flw	fa5, 0(a1)
	fmul.s	fa5, fa5, fs3
.LBB0_81:                               # %join_stub158
                                        #   in Loop: Header=BB0_77 Depth=2
	fmadd.s	fs5, fs0, fa0, fs5
	vx_join	a0
	lw	s10, 200(sp)                    # 4-byte Folded Reload
	sltiu	s0, s10, 9
	fsub.s	fa0, fa5, fs4
	call	expf
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 64(s4)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slt	a0, s3, s10
	xori	a0, a0, 1
	and	s0, s0, a0
	vx_split_n	a0, s0
	lui	a1, 1046528
	fmv.w.x	fa5, a1
	beqz	s0, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_77 Depth=2
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	add	a1, a1, s7
	flw	fa5, 0(a1)
	fmul.s	fa5, fa5, fs3
.LBB0_83:                               # %join_stub157
                                        #   in Loop: Header=BB0_77 Depth=2
	fmadd.s	fs5, fs0, fa0, fs5
	vx_join	a0
	lw	s10, 196(sp)                    # 4-byte Folded Reload
	sltiu	s0, s10, 9
	fsub.s	fa0, fa5, fs4
	call	expf
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 128(s4)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slt	a0, s3, s10
	xori	a0, a0, 1
	and	s0, s0, a0
	vx_split_n	a0, s0
	lui	a1, 1046528
	fmv.w.x	fa5, a1
	beqz	s0, .LBB0_85
# %bb.84:                               #   in Loop: Header=BB0_77 Depth=2
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	add	a1, a1, s7
	flw	fa5, 0(a1)
	fmul.s	fa5, fa5, fs3
.LBB0_85:                               # %join_stub156
                                        #   in Loop: Header=BB0_77 Depth=2
	fmadd.s	fs5, fs0, fa0, fs5
	vx_join	a0
	lw	s10, 192(sp)                    # 4-byte Folded Reload
	sltiu	s0, s10, 9
	fsub.s	fa0, fa5, fs4
	call	expf
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 192(s4)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slt	a0, s3, s10
	xori	a0, a0, 1
	and	s0, s0, a0
	vx_split_n	a0, s0
	lui	a1, 1046528
	fmv.w.x	fa5, a1
	beqz	s0, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_77 Depth=2
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	add	a1, a1, s7
	flw	fa5, 0(a1)
	fmul.s	fa5, fa5, fs3
.LBB0_87:                               # %join_stub155
                                        #   in Loop: Header=BB0_77 Depth=2
	fmadd.s	fs5, fs0, fa0, fs5
	vx_join	a0
	lw	s10, 188(sp)                    # 4-byte Folded Reload
	sltiu	s0, s10, 9
	fsub.s	fa0, fa5, fs4
	call	expf
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 256(s4)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slt	a0, s3, s10
	xori	a0, a0, 1
	and	s0, s0, a0
	vx_split_n	a0, s0
	lui	a1, 1046528
	fmv.w.x	fa5, a1
	beqz	s0, .LBB0_89
# %bb.88:                               #   in Loop: Header=BB0_77 Depth=2
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	add	a1, a1, s7
	flw	fa5, 0(a1)
	fmul.s	fa5, fa5, fs3
.LBB0_89:                               # %join_stub154
                                        #   in Loop: Header=BB0_77 Depth=2
	fmadd.s	fs5, fs0, fa0, fs5
	vx_join	a0
	lw	s10, 184(sp)                    # 4-byte Folded Reload
	sltiu	s0, s10, 9
	fsub.s	fa0, fa5, fs4
	call	expf
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 320(s4)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slt	a0, s3, s10
	xori	a0, a0, 1
	and	s0, s0, a0
	vx_split_n	a0, s0
	lui	a1, 1046528
	fmv.w.x	fa5, a1
	beqz	s0, .LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_77 Depth=2
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	add	a1, a1, s7
	flw	fa5, 0(a1)
	fmul.s	fa5, fa5, fs3
.LBB0_91:                               # %join_stub153
                                        #   in Loop: Header=BB0_77 Depth=2
	fmadd.s	fs5, fs0, fa0, fs5
	vx_join	a0
	lw	s10, 180(sp)                    # 4-byte Folded Reload
	sltiu	s0, s10, 9
	fsub.s	fa0, fa5, fs4
	call	expf
	call	__truncsfhf2
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 384(s4)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slt	a0, s3, s10
	xori	a0, a0, 1
	and	s0, s0, a0
	vx_split_n	a0, s0
	lui	a1, 1046528
	fmv.w.x	fa5, a1
	beqz	s0, .LBB0_76
# %bb.92:                               #   in Loop: Header=BB0_77 Depth=2
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	add	s7, a1, s7
	flw	fa5, 0(s7)
	fmul.s	fa5, fa5, fs3
	j	.LBB0_76
.LBB0_93:                               #   in Loop: Header=BB0_17 Depth=1
	lw	s6, 100(sp)                     # 4-byte Folded Reload
	lw	s7, 96(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	csrr	a0, tmask
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	lw	s10, 104(sp)                    # 4-byte Folded Reload
	mv	a2, s10
.LBB0_94:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -2048(a1)
	add	a2, a2, s8
	sltiu	a3, a2, 512
	fsw	fa5, 0(a1)
	add	a1, a1, s5
	vx_pred	a3, a0
	bnez	a3, .LBB0_94
# %bb.95:                               # %.loopexit23.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s11, 76(sp)                     # 4-byte Folded Reload
	lw	t3, 204(sp)                     # 4-byte Folded Reload
	lui	a5, 2
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	j	.LBB0_97
.LBB0_96:                               #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
.LBB0_97:                               # %join_stub160
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	vx_split_n	s0, a0
	beqz	a0, .LBB0_103
# %bb.98:                               # %.preheader22.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a0, tmask
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	lw	a3, 68(sp)                      # 4-byte Folded Reload
	mv	a4, s10
.LBB0_99:                               # %.preheader22
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a1)
	flw	fa4, 0(a2)
	add	a4, a4, s8
	add	a2, a2, s5
	add	a1, a1, s5
	sltiu	a5, a4, 16
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a0
	bnez	a5, .LBB0_99
# %bb.100:                              #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	csrr	s1, tmask
	lw	s2, 88(sp)                      # 4-byte Folded Reload
	lw	s3, 60(sp)                      # 4-byte Folded Reload
	mv	s4, s10
.LBB0_101:                              #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(s2)
	flw	fa4, 896(s2)
	fmax.s	fa4, fa5, fa4
	fsub.s	fa0, fa5, fa4
	call	expf
	flw	fa5, 64(s2)
	flw	fa4, 960(s2)
	add	s4, s4, s8
	add	s2, s2, s5
	sltiu	a0, s4, 16
	fmadd.s	fa5, fa0, fa5, fa4
	fsw	fa5, 0(s3)
	add	s3, s3, s5
	vx_pred	a0, s1
	bnez	a0, .LBB0_101
# %bb.102:                              # %.loopexit21.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lw	s1, 160(sp)                     # 4-byte Folded Reload
	lw	t3, 204(sp)                     # 4-byte Folded Reload
	lui	a5, 2
	j	.LBB0_104
.LBB0_103:                              #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
.LBB0_104:                              # %join_stub151
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	lw	t4, 104(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_107
# %bb.105:                              # %.preheader19.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	mv	a3, t4
.LBB0_106:                              # %.preheader19
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	a4, a2, a5
	flw	fa5, -2048(a4)
	add	a3, a3, s8
	sltiu	a4, a3, 512
	fsw	fa5, 512(a2)
	add	a2, a2, s5
	vx_pred	a4, a1
	bnez	a4, .LBB0_106
.LBB0_107:                              # %join_stub150
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_15
# %bb.108:                              # %.preheader.preheader
                                        #   in Loop: Header=BB0_17 Depth=1
	csrr	a1, tmask
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	lw	a3, 88(sp)                      # 4-byte Folded Reload
	mv	a4, t4
.LBB0_109:                              # %.preheader
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s8
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_109
# %bb.110:                              #   in Loop: Header=BB0_17 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	csrr	a1, tmask
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	mv	a4, t4
.LBB0_111:                              #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a2)
	add	a4, a4, s8
	add	a2, a2, s5
	sltiu	a5, a4, 16
	fsw	fa5, 0(a3)
	add	a3, a3, s5
	vx_pred	a5, a1
	bnez	a5, .LBB0_111
# %bb.112:                              # %.loopexit18.loopexit
                                        #   in Loop: Header=BB0_17 Depth=1
	lui	a5, 2
	j	.LBB0_16
.LBB0_113:
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_118
# %bb.114:
	#APP
	csrr	a2, 3288
	#NO_APP
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	add	a1, s11, a1
	addi	a1, a1, 512
	slli	a2, a2, 5
	csrr	a3, tmask
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_116
.LBB0_115:                              # %join_stub
                                        #   in Loop: Header=BB0_116 Depth=1
	vx_join	a4
	add	t4, t4, s8
	add	a1, a1, s5
	sltiu	a4, t4, 512
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_118
.LBB0_116:                              # =>This Inner Loop Header: Depth=1
	srli	a7, t4, 5
	andi	a4, t4, 31
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	or	a5, a7, a5
	or	a6, a4, a2
	slti	a4, a5, 9
	slti	t0, a6, 16
	and	t0, a4, t0
	vx_split_n	a4, t0
	beqz	t0, .LBB0_115
# %bb.117:                              #   in Loop: Header=BB0_116 Depth=1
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
	j	.LBB0_115
.LBB0_118:                              # %join_stub148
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
