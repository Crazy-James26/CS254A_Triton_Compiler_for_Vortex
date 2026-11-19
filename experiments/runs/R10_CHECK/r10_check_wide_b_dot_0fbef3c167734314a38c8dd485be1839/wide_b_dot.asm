	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.wide_b_dot,"axR",@progbits
	.globl	wide_b_dot                      # -- Begin function wide_b_dot
	.p2align	2
	.type	wide_b_dot,@function
wide_b_dot:                             # @wide_b_dot
# %bb.0:
	addi	sp, sp, -192
	sw	ra, 188(sp)                     # 4-byte Folded Spill
	sw	a0, 148(sp)
	lw	ra, 0(a0)
	lw	t3, 8(a0)
	lw	a2, 16(a0)
	lw	a1, 24(a0)
	lw	a3, 32(a0)
	lw	s7, 36(a0)
	lw	s2, 40(a0)
	li	a6, 511
	sw	ra, 144(sp)
	sw	t3, 140(sp)
	sw	a2, 12(sp)                      # 4-byte Folded Spill
	sw	a2, 136(sp)
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	sw	a1, 132(sp)
	sw	a3, 128(sp)
	sw	s7, 124(sp)
	sw	s2, 120(sp)
	#APP
	csrr	s8, 3283
	#NO_APP
	slli	a1, s7, 2
	#APP
	csrr	s9, 3295
	#NO_APP
	csrr	a2, tmask
	addi	a4, s8, 16
	slli	a0, s8, 1
	addi	a7, s8, 48
	srli	a5, s8, 5
	addi	t0, s8, 32
	sub	t1, a6, s8
	srli	a6, a7, 5
	srli	a7, t0, 5
	mul	t2, s7, a5
	srli	t0, a4, 5
	srli	t1, t1, 5
	mul	t4, s7, a6
	mul	t5, s7, a7
	slli	t2, t2, 1
	mul	t6, s7, t0
	andi	s0, t1, -2
	slli	t4, t4, 1
	slli	t5, t5, 1
	add	t1, t3, t2
	slli	t6, t6, 1
	add	s0, a6, s0
	add	t4, t4, t3
	add	t2, t3, t5
	add	t6, t6, t3
	addi	t3, s0, 2
	addi	t4, t4, 32
	addi	t5, t6, 32
	slt	t6, s8, s7
	mv	s0, s9
	j	.LBB0_2
.LBB0_1:                                # %join_stub250
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s3
	sh	s5, 96(s1)
	add	t4, t4, a1
	addi	a6, a6, 2
	addi	a5, a5, 2
	add	t2, t2, a1
	addi	a7, a7, 2
	add	t1, t1, a1
	add	t5, t5, a1
	addi	t0, t0, 2
	addi	s0, s0, 128
	xor	s1, a6, t3
	seqz	s1, s1
	vx_pred_n	s1, a2
	bnez	s1, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	s4, 0
	slt	s1, a5, s2
	and	s3, t6, s1
	vx_split_n	s1, s3
	beqz	s3, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	s3, t1, a0
	lh	s4, 0(s3)
.LBB0_4:                                # %join_stub253
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s1
	li	s5, 0
	slt	s3, a4, s7
	add	s1, s0, a0
	slt	s6, t0, s2
	sh	s4, 0(s1)
	and	s6, s3, s6
	vx_split_n	s4, s6
	beqz	s6, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	s5, t5, a0
	lh	s5, 0(s5)
.LBB0_6:                                # %join_stub252
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s4
	li	s4, 0
	sh	s5, 32(s1)
	slt	s5, a7, s2
	and	s6, t6, s5
	vx_split_n	s5, s6
	beqz	s6, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	s4, t2, a0
	lh	s4, 0(s4)
.LBB0_8:                                # %join_stub251
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s5
	li	s5, 0
	sh	s4, 64(s1)
	slt	s4, a6, s2
	and	s4, s3, s4
	vx_split_n	s3, s4
	beqz	s4, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	s4, t4, a0
	lh	s5, 0(s4)
	j	.LBB0_1
.LBB0_10:
	sw	s7, 16(sp)                      # 4-byte Folded Spill
	#APP
	csrr	a4, 3280
	#NO_APP
	#APP
	csrr	a5, 3282
	#NO_APP
	addi	a2, s9, 2047
	slti	a6, a3, 16
	slti	t0, s2, 16
	andi	t3, s2, 1
	andi	t4, ra, 3
	andi	a1, s8, 12
	slli	t5, s8, 5
	slli	s0, s8, 2
	srli	a7, s8, 1
	srli	t1, s8, 4
	add	t2, s9, a0
	sw	t2, 64(sp)                      # 4-byte Folded Spill
	li	t6, 127
	fmv.w.x	fa6, zero
	addi	t2, a2, 1025
	not	a2, a6
	not	a6, t0
	seqz	t0, t3
	seqz	t3, t4
	andi	t4, t5, 384
	sw	t4, 80(sp)                      # 4-byte Folded Spill
	sw	s0, 0(sp)                       # 4-byte Folded Spill
	andi	t4, s0, 4
	slli	s0, t1, 1
	slli	t5, t1, 6
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	sub	t6, t6, s8
	and	a2, a6, a2
	and	a6, t0, t3
	add	a0, t5, a0
	srli	t0, t6, 3
	li	t6, 0
	and	a2, a2, a6
	sw	a2, 76(sp)                      # 4-byte Folded Spill
	add	s1, s9, a0
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	andi	a2, t0, -2
	sw	s0, 116(sp)                     # 4-byte Folded Spill
	add	a2, s0, a2
	addi	s6, a2, 2
	srli	a2, a0, 1
	slli	a6, a0, 1
	andi	a0, a0, 1
	slli	t0, a2, 7
	andi	a6, a6, 2
	add	a2, a2, a1
	slli	a0, a0, 2
	sw	s9, 4(sp)                       # 4-byte Folded Spill
	add	t0, s9, t0
	mul	a1, a2, s2
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	addi	t3, a2, 2
	sw	a6, 96(sp)                      # 4-byte Folded Spill
	slli	a2, a6, 1
	add	a0, t0, a0
	slli	a1, a1, 1
	sw	t3, 88(sp)                      # 4-byte Folded Spill
	mul	a6, t3, s2
	addi	t0, a2, 8
	addi	t3, a2, 16
	addi	t5, a2, 24
	addi	a0, a0, 1024
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	add	s11, ra, a1
	slli	a6, a6, 1
	add	ra, ra, a6
	add	a0, s11, a2
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	add	a0, s11, t0
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	add	a0, s11, t3
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	add	a0, s11, t5
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	add	a2, ra, a2
	sw	a2, 40(sp)                      # 4-byte Folded Spill
	add	t0, ra, t0
	sw	t0, 36(sp)                      # 4-byte Folded Spill
	add	t3, ra, t3
	sw	t3, 32(sp)                      # 4-byte Folded Spill
	add	t5, ra, t5
	sw	t5, 28(sp)                      # 4-byte Folded Spill
	sw	s1, 60(sp)                      # 4-byte Folded Spill
	addi	a0, s1, 512
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	li	a2, 1
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
	j	.LBB0_13
.LBB0_11:                               # %.loopexit.loopexit
                                        #   in Loop: Header=BB0_13 Depth=1
	lw	t6, 68(sp)                      # 4-byte Folded Reload
.LBB0_12:                               # %.loopexit
                                        #   in Loop: Header=BB0_13 Depth=1
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	or	a0, t6, a0
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	andi	a1, a1, 1
	slli	a0, a0, 2
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	add	a0, a2, a0
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 256(a0)
	fsw	ft3, 264(a0)
	fsw	ft5, 272(a0)
	fsw	ft7, 280(a0)
	fsw	fs0, 32(a0)
	fsw	fa0, 40(a0)
	fsw	fa2, 48(a0)
	fsw	fa4, 56(a0)
	fsw	fs1, 288(a0)
	fsw	fa1, 296(a0)
	fsw	fa3, 304(a0)
	fsw	fa5, 312(a0)
	li	t6, 16
	li	a2, 0
	beqz	a1, .LBB0_71
.LBB0_13:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_21 Depth 2
                                        #       Child Loop BB0_22 Depth 3
                                        #     Child Loop BB0_15 Depth 2
                                        #     Child Loop BB0_17 Depth 2
	sw	a2, 84(sp)                      # 4-byte Folded Spill
	slli	s4, t6, 1
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	beqz	a0, .LBB0_19
# %bb.14:                               # %.preheader22.preheader
                                        #   in Loop: Header=BB0_13 Depth=1
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	add	a0, a0, s4
	csrr	a1, tmask
	mv	a6, t1
	lw	t0, 116(sp)                     # 4-byte Folded Reload
.LBB0_15:                               # %.preheader22
                                        #   Parent Loop BB0_13 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lh	a2, 0(a0)
	andi	t3, a6, 3
	andi	t5, t0, 8
	addi	t0, t0, 2
	addi	a6, a6, 1
	addi	a0, a0, 64
	or	t5, t5, a7
	or	t3, t3, t4
	slli	t5, t5, 3
	or	t3, t5, t3
	xor	t5, t0, s6
	seqz	t5, t5
	slli	t3, t3, 1
	add	t3, t2, t3
	sh	a2, 0(t3)
	vx_pred_n	t5, a1
	beqz	t5, .LBB0_15
# %bb.16:                               #   in Loop: Header=BB0_13 Depth=1
	fmv.s	ft0, fa6
	fmv.s	ft1, fa6
	fmv.s	ft2, fa6
	fmv.s	ft3, fa6
	fmv.s	ft4, fa6
	fmv.s	ft5, fa6
	fmv.s	ft6, fa6
	fmv.s	ft7, fa6
	fmv.s	fs0, fa6
	fmv.s	fs1, fa6
	fmv.s	fa0, fa6
	fmv.s	fa1, fa6
	fmv.s	fa2, fa6
	fmv.s	fa3, fa6
	fmv.s	fa4, fa6
	fmv.s	fa5, fa6
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a0)
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a0)
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a0)
	#APP
	csrr	a0, ng
	#NO_APP
	sub	a1, t2, a0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	add	s4, a0, s4
	csrr	a0, tmask
	mv	a6, t1
	lw	t0, 116(sp)                     # 4-byte Folded Reload
.LBB0_17:                               #   Parent Loop BB0_13 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lh	a2, 0(s4)
	andi	t3, a6, 3
	andi	t5, t0, 8
	addi	s4, s4, 64
	addi	t0, t0, 2
	addi	a6, a6, 1
	or	t5, t5, a7
	or	t3, t3, t4
	slli	t5, t5, 3
	or	t3, t5, t3
	xor	t5, t0, s6
	seqz	t5, t5
	slli	t3, t3, 1
	add	t3, t2, t3
	sh	a2, 0(t3)
	vx_pred_n	t5, a0
	beqz	t5, .LBB0_17
# %bb.18:                               #   in Loop: Header=BB0_13 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a0)
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a0)
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a0)
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a0)
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	j	.LBB0_12
.LBB0_19:                               # %.preheader23.preheader
                                        #   in Loop: Header=BB0_13 Depth=1
	sw	t6, 68(sp)                      # 4-byte Folded Spill
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	add	s4, a1, s4
	li	t6, 1
	fmv.s	fa5, fa6
	fmv.s	fa4, fa6
	fmv.s	fa3, fa6
	fmv.s	fa2, fa6
	fmv.s	fa1, fa6
	fmv.s	fa0, fa6
	fmv.s	fs1, fa6
	fmv.s	fs0, fa6
	fmv.s	ft7, fa6
	fmv.s	ft6, fa6
	fmv.s	ft5, fa6
	fmv.s	ft4, fa6
	fmv.s	ft3, fa6
	fmv.s	ft2, fa6
	fmv.s	ft1, fa6
	fmv.s	ft0, fa6
	j	.LBB0_21
.LBB0_20:                               # %join_stub
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a1
	#APP
	csrr	a0, ng
	#NO_APP
	sub	a1, t2, a0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	andi	a1, t6, 1
	li	a0, 8
	li	t6, 0
	beqz	a1, .LBB0_11
.LBB0_21:                               # %.preheader23
                                        #   Parent Loop BB0_13 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_22 Depth 3
	add	a1, t1, a0
	slli	a1, a1, 6
	add	a1, s4, a1
	csrr	a6, tmask
	mv	t0, t1
	lw	t3, 116(sp)                     # 4-byte Folded Reload
.LBB0_22:                               #   Parent Loop BB0_13 Depth=1
                                        #     Parent Loop BB0_21 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a2, 0(a1)
	andi	t5, t0, 3
	andi	s0, t3, 8
	addi	t3, t3, 2
	addi	t0, t0, 1
	addi	a1, a1, 64
	or	s0, s0, a7
	or	t5, t5, t4
	slli	s0, s0, 3
	or	t5, s0, t5
	xor	s0, t3, s6
	seqz	s0, s0
	slli	t5, t5, 1
	add	t5, t2, t5
	sh	a2, 0(t5)
	vx_pred_n	s0, a6
	beqz	s0, .LBB0_22
# %bb.23:                               #   in Loop: Header=BB0_21 Depth=2
	li	a6, 0
	li	s5, 0
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	slt	s8, a1, a3
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	or	t3, a0, a1
	li	t5, 1
	slt	s10, t3, s2
	addi	a1, t3, 1
	and	a2, s8, s10
	slt	s1, a1, s2
	vx_split_n	t0, a2
	slli	a0, t3, 1
	beqz	a2, .LBB0_29
# %bb.24:                               #   in Loop: Header=BB0_21 Depth=2
	li	a6, 0
	xori	s0, s1, 1
	vx_split_n	a2, s1
	beqz	s1, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_21 Depth=2
	add	a6, s11, a0
	sw	a6, 112(sp)                     # 4-byte Folded Spill
	andi	a6, a6, 3
	snez	s0, a6
	li	a6, 1
.LBB0_26:                               # %join_stub246
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a2
	li	t5, 0
	li	s5, 0
	vx_split_n	a2, s0
	beqz	s0, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_21 Depth=2
	li	a6, 0
	add	t5, s11, a0
	lhu	s5, 0(t5)
	li	t5, 1
.LBB0_28:                               # %join_stub245
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a2
.LBB0_29:                               # %join_stub247
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t0
	vx_split_n	t0, t5
                                        # implicit-def: $f24_f
	beqz	t5, .LBB0_33
# %bb.30:                               #   in Loop: Header=BB0_21 Depth=2
	li	t5, 0
	and	s0, s8, s1
	vx_split_n	a2, s0
	beqz	s0, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_21 Depth=2
	slli	t5, a1, 1
	add	t5, s11, t5
	lh	t5, 0(t5)
	slli	t5, t5, 16
.LBB0_32:                               # %join_stub243
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a2
	or	a2, t5, s5
	fmv.w.x	fs8, a2
.LBB0_33:                               # %join_stub244
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t0
	vx_split_n	a2, a6
	beqz	a6, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_21 Depth=2
	lw	a6, 112(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a6)
.LBB0_35:                               # %join_stub242
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a2
	li	s9, 0
	li	t5, 0
	addi	a6, t3, 4
	addi	t3, t3, 5
	li	s0, 1
	slt	s7, a6, s2
	slt	s5, t3, s2
	and	a2, s8, s7
	vx_split_n	t0, a2
	slli	a6, a6, 1
	beqz	a2, .LBB0_41
# %bb.36:                               #   in Loop: Header=BB0_21 Depth=2
	li	s9, 0
	xori	a2, s5, 1
	vx_split_n	t5, s5
	beqz	s5, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_21 Depth=2
	add	a2, s11, a6
	sw	a2, 108(sp)                     # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	a2, a2
	li	s9, 1
.LBB0_38:                               # %join_stub240
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t5
	li	s0, 0
	li	t5, 0
	vx_split_n	s3, a2
	beqz	a2, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_21 Depth=2
	li	s9, 0
	add	a2, s11, a6
	lhu	t5, 0(a2)
	li	s0, 1
.LBB0_40:                               # %join_stub239
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	s3
.LBB0_41:                               # %join_stub241
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t0
	vx_split_n	t0, s0
                                        # implicit-def: $f25_f
	beqz	s0, .LBB0_45
# %bb.42:                               #   in Loop: Header=BB0_21 Depth=2
	li	s0, 0
	and	s3, s8, s5
	vx_split_n	a2, s3
	beqz	s3, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_21 Depth=2
	slli	s0, t3, 1
	add	s0, s11, s0
	lh	s0, 0(s0)
	slli	s0, s0, 16
.LBB0_44:                               # %join_stub237
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a2
	or	a2, s0, t5
	fmv.w.x	fs9, a2
.LBB0_45:                               # %join_stub238
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t0
	vx_split_n	a2, s9
	beqz	s9, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_21 Depth=2
	lw	t0, 108(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(t0)
.LBB0_47:                               # %join_stub236
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a2
	li	s9, 0
	li	t0, 0
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	slt	s8, a2, a3
	and	a2, s8, s10
	vx_split_n	t5, a2
	li	s0, 1
	beqz	a2, .LBB0_53
# %bb.48:                               #   in Loop: Header=BB0_21 Depth=2
	li	s9, 0
	xori	a2, s1, 1
	vx_split_n	t0, s1
	beqz	s1, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_21 Depth=2
	add	a2, ra, a0
	sw	a2, 104(sp)                     # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	a2, a2
	li	s9, 1
.LBB0_50:                               # %join_stub234
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t0
	li	s0, 0
	li	t0, 0
	vx_split_n	s3, a2
	beqz	a2, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_21 Depth=2
	li	s9, 0
	add	a0, ra, a0
	lhu	t0, 0(a0)
	li	s0, 1
.LBB0_52:                               # %join_stub233
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	s3
.LBB0_53:                               # %join_stub235
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t5
	vx_split_n	a0, s0
                                        # implicit-def: $f26_f
	beqz	s0, .LBB0_57
# %bb.54:                               #   in Loop: Header=BB0_21 Depth=2
	li	t5, 0
	and	s0, s8, s1
	vx_split_n	a2, s0
	beqz	s0, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_21 Depth=2
	slli	a1, a1, 1
	add	a1, ra, a1
	lh	t5, 0(a1)
	slli	t5, t5, 16
.LBB0_56:                               # %join_stub231
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a2
	or	a1, t5, t0
	fmv.w.x	fs10, a1
.LBB0_57:                               # %join_stub232
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	vx_split_n	a0, s9
	beqz	s9, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_21 Depth=2
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
.LBB0_59:                               # %join_stub230
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	li	a0, 0
	li	t0, 0
	and	a2, s8, s7
	vx_split_n	a1, a2
	li	t5, 1
	beqz	a2, .LBB0_65
# %bb.60:                               #   in Loop: Header=BB0_21 Depth=2
	li	a0, 0
	xori	a2, s5, 1
	vx_split_n	t0, s5
	beqz	s5, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_21 Depth=2
	add	a0, ra, a6
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	andi	a0, a0, 3
	snez	a2, a0
	li	a0, 1
.LBB0_62:                               # %join_stub228
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t0
	li	t5, 0
	li	t0, 0
	vx_split_n	s0, a2
	beqz	a2, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_21 Depth=2
	li	a0, 0
	add	a6, ra, a6
	lhu	t0, 0(a6)
	li	t5, 1
.LBB0_64:                               # %join_stub227
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	s0
.LBB0_65:                               # %join_stub229
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a1
	vx_split_n	a1, t5
                                        # implicit-def: $f27_f
	beqz	t5, .LBB0_69
# %bb.66:                               #   in Loop: Header=BB0_21 Depth=2
	li	a6, 0
	and	t5, s8, s5
	vx_split_n	a2, t5
	beqz	t5, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_21 Depth=2
	slli	t3, t3, 1
	add	t3, ra, t3
	lh	a6, 0(t3)
	slli	a6, a6, 16
.LBB0_68:                               # %join_stub225
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a2
	or	a2, a6, t0
	fmv.w.x	fs11, a2
.LBB0_69:                               # %join_stub226
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a1
	vx_split_n	a1, a0
	beqz	a0, .LBB0_20
# %bb.70:                               #   in Loop: Header=BB0_21 Depth=2
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a0)
	j	.LBB0_20
.LBB0_71:
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	lw	a0, 4(sp)                       # 4-byte Folded Reload
	lw	a1, 0(sp)                       # 4-byte Folded Reload
	add	a0, a1, a0
	addi	a0, a0, 1024
	csrr	a1, tmask
	lw	s6, 8(sp)                       # 4-byte Folded Reload
	mv	a2, s6
	lw	s4, 20(sp)                      # 4-byte Folded Reload
	lw	s5, 16(sp)                      # 4-byte Folded Reload
	lw	t0, 12(sp)                      # 4-byte Folded Reload
	lw	s7, 64(sp)                      # 4-byte Folded Reload
	j	.LBB0_73
.LBB0_72:                               # %join_stub249
                                        #   in Loop: Header=BB0_73 Depth=1
	vx_join	a5
	sltiu	a4, a2, 496
	addi	a2, a2, 16
	addi	a0, a0, 64
	xori	a4, a4, 1
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_75
.LBB0_73:                               # =>This Inner Loop Header: Depth=1
	srli	a6, a2, 5
	andi	a4, a2, 31
	slt	a5, a6, a3
	slt	a7, a4, s5
	and	a7, a5, a7
	vx_split_n	a5, a7
	beqz	a7, .LBB0_72
# %bb.74:                               #   in Loop: Header=BB0_73 Depth=1
	mul	a6, a6, s5
	flw	fa5, 0(a0)
	slli	a6, a6, 2
	add	a6, t0, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fsw	fa5, 0(a4)
	j	.LBB0_72
.LBB0_75:                               # %.preheader.preheader
	csrr	s0, tmask
	j	.LBB0_77
.LBB0_76:                               # %join_stub248
                                        #   in Loop: Header=BB0_77 Depth=1
	vx_join	s1
	sltiu	a0, s6, 496
	addi	s6, s6, 16
	addi	s7, s7, 32
	xori	a0, a0, 1
	vx_pred_n	a0, s0
	bnez	a0, .LBB0_79
.LBB0_77:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	srli	a1, s6, 5
	andi	a0, s6, 31
	slt	a2, a1, s2
	slt	a3, a0, s5
	and	a2, a2, a3
	vx_split_n	s1, a2
	beqz	a2, .LBB0_76
# %bb.78:                               #   in Loop: Header=BB0_77 Depth=1
	mul	a1, a1, s5
	lhu	a2, 0(s7)
	slli	a1, a1, 2
	add	a1, s4, a1
	slli	a0, a0, 2
	add	s3, a1, a0
	fmv.w.x	fa0, a2
	call	__extendhfsf2
	fsw	fa0, 0(s3)
	j	.LBB0_76
.LBB0_79:
	lw	ra, 188(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 192
	ret
.Lfunc_end0:
	.size	wide_b_dot, .Lfunc_end0-wide_b_dot
                                        # -- End function
	.globl	__vx_kentry_wide_b_dot
	.type	__vx_kentry_wide_b_dot,@function
.set __vx_kentry_wide_b_dot, wide_b_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym wide_b_dot
