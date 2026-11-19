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
	lw	a1, 0(a0)
	lw	t6, 8(a0)
	lw	s9, 16(a0)
	lw	a5, 24(a0)
	lw	a3, 32(a0)
	lw	s6, 36(a0)
	lw	s2, 40(a0)
	sw	a1, 144(sp)
	sw	t6, 140(sp)
	sw	s9, 136(sp)
	sw	a5, 132(sp)
	sw	a3, 128(sp)
	sw	s6, 124(sp)
	sw	s2, 120(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	s10, 3295
	#NO_APP
	li	a2, 16
	slli	a0, a4, 1
	sw	a4, 20(sp)                      # 4-byte Folded Spill
	srli	a4, a4, 4
	sw	a5, 16(sp)                      # 4-byte Folded Spill
	sw	s6, 12(sp)                      # 4-byte Folded Spill
	sw	s9, 8(sp)                       # 4-byte Folded Spill
	blt	s2, a2, .LBB0_75
# %bb.1:
	li	a2, 32
	blt	s6, a2, .LBB0_75
# %bb.2:
	andi	a2, s6, 1
	bnez	a2, .LBB0_75
# %bb.3:
	andi	a2, t6, 3
	bnez	a2, .LBB0_75
# %bb.4:
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	slli	a2, t2, 2
	addi	a5, t2, -64
	srli	a7, t2, 4
	slli	a6, s6, 3
	addi	t0, t2, 48
	addi	t1, t2, 32
	addi	t2, t2, 16
	mul	a7, s6, a7
	srli	t0, t0, 4
	srli	t1, t1, 4
	srli	t2, t2, 4
	slli	a7, a7, 1
	mul	t0, s6, t0
	mul	t1, s6, t1
	mul	t2, s6, t2
	add	a7, t6, a7
	slli	t0, t0, 1
	slli	t1, t1, 1
	slli	t2, t2, 1
	add	t0, t6, t0
	add	t1, t6, t1
	add	t6, t6, t2
	csrr	t2, tmask
	mv	t3, s10
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	add	t4, a7, a2
	lw	t4, 0(t4)
	add	t5, t3, a2
	sw	t4, 0(t5)
	add	t4, t6, a2
	lw	t4, 0(t4)
	sw	t4, 64(t5)
	add	t4, t1, a2
	lw	t4, 0(t4)
	sw	t4, 128(t5)
	add	t4, t0, a2
	addi	a5, a5, 64
	add	a7, a7, a6
	addi	t3, t3, 256
	lw	t4, 0(t4)
	add	t0, t0, a6
	add	t1, t1, a6
	add	t6, t6, a6
	sw	t4, 192(t5)
	sltiu	t4, a5, 192
	vx_pred	t4, t2
	bnez	t4, .LBB0_5
.LBB0_6:                                # %.loopexit24
	li	s4, 0
	slti	t1, s2, 16
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	addi	t3, s10, 2047
	slti	t4, a3, 16
	andi	t5, s2, 1
	andi	t6, a1, 3
	lw	s3, 20(sp)                      # 4-byte Folded Reload
	andi	t2, s3, 12
	slli	s0, s3, 5
	andi	a7, a2, 4
	srli	t0, s3, 1
	slli	s5, a4, 1
	add	a2, s10, a0
	sw	a2, 64(sp)                      # 4-byte Folded Spill
	slli	a2, a4, 6
	li	s1, 127
	li	s6, 1
	sw	s6, 84(sp)                      # 4-byte Folded Spill
	not	t1, t1
	addi	t3, t3, 1025
	not	t4, t4
	seqz	t5, t5
	seqz	t6, t6
	andi	s0, s0, 384
	sw	s0, 76(sp)                      # 4-byte Folded Spill
	add	a0, a2, a0
	sub	a2, s1, s3
	and	t1, t4, t1
	and	t4, t5, t6
	add	a0, s10, a0
	srli	a2, a2, 3
	and	t1, t1, t4
	sw	t1, 72(sp)                      # 4-byte Folded Spill
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 512
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	andi	a2, a2, -2
	sw	s5, 116(sp)                     # 4-byte Folded Spill
	add	a2, s5, a2
	addi	s6, a2, 2
	srli	a2, a0, 1
	slli	t1, a0, 1
	andi	a0, a0, 1
	slli	t4, a2, 7
	andi	t1, t1, 2
	add	t2, a2, t2
	slli	a0, a0, 2
	sw	s10, 4(sp)                      # 4-byte Folded Spill
	add	t4, s10, t4
	mul	a2, t2, s2
	sw	t2, 92(sp)                      # 4-byte Folded Spill
	addi	t2, t2, 2
	sw	t1, 96(sp)                      # 4-byte Folded Spill
	slli	t1, t1, 1
	add	a0, t4, a0
	slli	a2, a2, 1
	sw	t2, 88(sp)                      # 4-byte Folded Spill
	mul	t2, t2, s2
	addi	t4, t1, 8
	addi	t5, t1, 16
	addi	t6, t1, 24
	addi	a0, a0, 1024
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	add	ra, a1, a2
	slli	a0, t2, 1
	add	a0, a1, a0
	add	a1, ra, t1
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	add	a1, ra, t4
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	add	a1, ra, t5
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	add	a1, ra, t6
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	add	t1, a0, t1
	sw	t1, 36(sp)                      # 4-byte Folded Spill
	add	t4, a0, t4
	sw	t4, 32(sp)                      # 4-byte Folded Spill
	add	t5, a0, t5
	sw	t5, 28(sp)                      # 4-byte Folded Spill
	add	t6, a0, t6
	sw	t6, 24(sp)                      # 4-byte Folded Spill
	fmv.w.x	fa6, zero
                                        # implicit-def: $x11
                                        # kill: killed $x11
                                        # implicit-def: $x11
                                        # kill: killed $x11
                                        # implicit-def: $x11
                                        # kill: killed $x11
                                        # implicit-def: $x11
                                        # kill: killed $x11
	j	.LBB0_8
.LBB0_7:                                # %.loopexit
                                        #   in Loop: Header=BB0_8 Depth=1
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	or	a1, a1, a2
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	andi	a2, a2, 1
	slli	a1, a1, 2
	lw	t1, 68(sp)                      # 4-byte Folded Reload
	add	a1, t1, a1
	fsw	ft0, 0(a1)
	fsw	ft2, 8(a1)
	fsw	ft4, 16(a1)
	fsw	ft6, 24(a1)
	fsw	ft1, 256(a1)
	fsw	ft3, 264(a1)
	fsw	ft5, 272(a1)
	fsw	ft7, 280(a1)
	fsw	fs0, 32(a1)
	fsw	fa0, 40(a1)
	fsw	fa2, 48(a1)
	fsw	fa4, 56(a1)
	fsw	fs1, 288(a1)
	fsw	fa1, 296(a1)
	fsw	fa3, 304(a1)
	fsw	fa5, 312(a1)
	li	s4, 16
	sw	zero, 84(sp)                    # 4-byte Folded Spill
	beqz	a2, .LBB0_66
.LBB0_8:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_16 Depth 2
                                        #       Child Loop BB0_17 Depth 3
                                        #     Child Loop BB0_10 Depth 2
                                        #     Child Loop BB0_12 Depth 2
	sw	s4, 80(sp)                      # 4-byte Folded Spill
	slli	s4, s4, 1
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	beqz	a1, .LBB0_14
# %bb.9:                                # %.preheader22.preheader
                                        #   in Loop: Header=BB0_8 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	add	a1, a1, s4
	csrr	a2, tmask
	mv	t2, a4
	lw	t4, 116(sp)                     # 4-byte Folded Reload
.LBB0_10:                               # %.preheader22
                                        #   Parent Loop BB0_8 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lh	t1, 0(a1)
	andi	t5, t2, 3
	andi	t6, t4, 8
	addi	t4, t4, 2
	addi	t2, t2, 1
	addi	a1, a1, 64
	or	t6, t6, t0
	or	t5, t5, a7
	slli	t6, t6, 3
	or	t5, t6, t5
	xor	t6, t4, s6
	seqz	t6, t6
	slli	t5, t5, 1
	add	t5, t3, t5
	sh	t1, 0(t5)
	vx_pred_n	t6, a2
	beqz	t6, .LBB0_10
# %bb.11:                               #   in Loop: Header=BB0_8 Depth=1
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
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a1)
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a1)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, t3, a1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	add	s4, a2, s4
	csrr	a2, tmask
	mv	t2, a4
	lw	t4, 116(sp)                     # 4-byte Folded Reload
.LBB0_12:                               #   Parent Loop BB0_8 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lh	t1, 0(s4)
	andi	t5, t2, 3
	andi	t6, t4, 8
	addi	s4, s4, 64
	addi	t4, t4, 2
	addi	t2, t2, 1
	or	t6, t6, t0
	or	t5, t5, a7
	slli	t6, t6, 3
	or	t5, t6, t5
	xor	t6, t4, s6
	seqz	t6, t6
	slli	t5, t5, 1
	add	t5, t3, t5
	sh	t1, 0(t5)
	vx_pred_n	t6, a2
	beqz	t6, .LBB0_12
# %bb.13:                               #   in Loop: Header=BB0_8 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a2)
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a2)
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a2)
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a2)
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	j	.LBB0_7
.LBB0_14:                               # %.preheader23.preheader
                                        #   in Loop: Header=BB0_8 Depth=1
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	add	s4, a2, s4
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
	j	.LBB0_16
.LBB0_15:                               # %join_stub259
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a2
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, t3, a1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	andi	a2, t6, 1
	li	a1, 8
	li	t6, 0
	beqz	a2, .LBB0_7
.LBB0_16:                               # %.preheader23
                                        #   Parent Loop BB0_8 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_17 Depth 3
	add	a2, a4, a1
	slli	a2, a2, 6
	add	a2, s4, a2
	csrr	t2, tmask
	mv	t4, a4
	lw	t5, 116(sp)                     # 4-byte Folded Reload
.LBB0_17:                               #   Parent Loop BB0_8 Depth=1
                                        #     Parent Loop BB0_16 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	t1, 0(a2)
	andi	s0, t4, 3
	andi	s1, t5, 8
	addi	t5, t5, 2
	addi	t4, t4, 1
	addi	a2, a2, 64
	or	s1, s1, t0
	or	s0, s0, a7
	slli	s1, s1, 3
	or	s0, s1, s0
	xor	s1, t5, s6
	seqz	s1, s1
	slli	s0, s0, 1
	add	s0, t3, s0
	sh	t1, 0(s0)
	vx_pred_n	s1, t2
	beqz	s1, .LBB0_17
# %bb.18:                               #   in Loop: Header=BB0_16 Depth=2
	li	t5, 0
	li	s7, 0
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	slt	s9, a2, a3
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	or	t4, a1, a2
	li	s5, 1
	slt	s11, t4, s2
	addi	a1, t4, 1
	and	t1, s9, s11
	slt	s1, a1, s2
	vx_split_n	t2, t1
	slli	a2, t4, 1
	beqz	t1, .LBB0_24
# %bb.19:                               #   in Loop: Header=BB0_16 Depth=2
	li	t5, 0
	xori	s0, s1, 1
	vx_split_n	t1, s1
	beqz	s1, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_16 Depth=2
	add	t5, ra, a2
	sw	t5, 112(sp)                     # 4-byte Folded Spill
	andi	t5, t5, 3
	snez	s0, t5
	li	t5, 1
.LBB0_21:                               # %join_stub281
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t1
	li	s5, 0
	li	s7, 0
	vx_split_n	t1, s0
	beqz	s0, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_16 Depth=2
	li	t5, 0
	add	s0, ra, a2
	lhu	s7, 0(s0)
	li	s5, 1
.LBB0_23:                               # %join_stub280
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t1
.LBB0_24:                               # %join_stub282
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t2
	vx_split_n	t2, s5
                                        # implicit-def: $f24_f
	beqz	s5, .LBB0_28
# %bb.25:                               #   in Loop: Header=BB0_16 Depth=2
	li	s0, 0
	and	s3, s9, s1
	vx_split_n	t1, s3
	beqz	s3, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_16 Depth=2
	slli	s0, a1, 1
	add	s0, ra, s0
	lh	s0, 0(s0)
	slli	s0, s0, 16
.LBB0_27:                               # %join_stub278
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t1
	or	t1, s0, s7
	fmv.w.x	fs8, t1
.LBB0_28:                               # %join_stub279
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t2
	vx_split_n	t1, t5
	beqz	t5, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_16 Depth=2
	lw	t2, 112(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(t2)
.LBB0_30:                               # %join_stub277
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t1
	li	s10, 0
	li	t2, 0
	addi	t5, t4, 4
	addi	t4, t4, 5
	li	s0, 1
	slt	s7, t5, s2
	slt	s8, t4, s2
	and	t1, s9, s7
	vx_split_n	s5, t1
	slli	t5, t5, 1
	beqz	t1, .LBB0_36
# %bb.31:                               #   in Loop: Header=BB0_16 Depth=2
	li	s10, 0
	xori	t1, s8, 1
	vx_split_n	t2, s8
	beqz	s8, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_16 Depth=2
	add	t1, ra, t5
	sw	t1, 108(sp)                     # 4-byte Folded Spill
	andi	t1, t1, 3
	snez	t1, t1
	li	s10, 1
.LBB0_33:                               # %join_stub275
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t2
	li	s0, 0
	li	t2, 0
	vx_split_n	s3, t1
	beqz	t1, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_16 Depth=2
	li	s10, 0
	add	t1, ra, t5
	lhu	t2, 0(t1)
	li	s0, 1
.LBB0_35:                               # %join_stub274
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s3
.LBB0_36:                               # %join_stub276
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s5
	vx_split_n	s5, s0
                                        # implicit-def: $f25_f
	beqz	s0, .LBB0_40
# %bb.37:                               #   in Loop: Header=BB0_16 Depth=2
	li	s0, 0
	and	s3, s9, s8
	vx_split_n	t1, s3
	beqz	s3, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_16 Depth=2
	slli	s0, t4, 1
	add	s0, ra, s0
	lh	s0, 0(s0)
	slli	s0, s0, 16
.LBB0_39:                               # %join_stub272
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t1
	or	t1, s0, t2
	fmv.w.x	fs9, t1
.LBB0_40:                               # %join_stub273
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s5
	vx_split_n	t1, s10
	beqz	s10, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_16 Depth=2
	lw	t2, 108(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(t2)
.LBB0_42:                               # %join_stub271
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t1
	li	s10, 0
	li	s5, 0
	lw	t1, 88(sp)                      # 4-byte Folded Reload
	slt	s9, t1, a3
	and	t1, s9, s11
	vx_split_n	t2, t1
	li	s0, 1
	beqz	t1, .LBB0_48
# %bb.43:                               #   in Loop: Header=BB0_16 Depth=2
	li	s10, 0
	xori	t1, s1, 1
	vx_split_n	s0, s1
	beqz	s1, .LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_16 Depth=2
	add	t1, a0, a2
	sw	t1, 104(sp)                     # 4-byte Folded Spill
	andi	t1, t1, 3
	snez	t1, t1
	li	s10, 1
.LBB0_45:                               # %join_stub269
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s0
	li	s0, 0
	li	s5, 0
	vx_split_n	s3, t1
	beqz	t1, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_16 Depth=2
	li	s10, 0
	add	a2, a0, a2
	lhu	s5, 0(a2)
	li	s0, 1
.LBB0_47:                               # %join_stub268
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s3
.LBB0_48:                               # %join_stub270
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t2
	vx_split_n	a2, s0
                                        # implicit-def: $f26_f
	beqz	s0, .LBB0_52
# %bb.49:                               #   in Loop: Header=BB0_16 Depth=2
	li	t2, 0
	and	s0, s9, s1
	vx_split_n	t1, s0
	beqz	s0, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_16 Depth=2
	slli	a1, a1, 1
	add	a1, a0, a1
	lh	t2, 0(a1)
	slli	t2, t2, 16
.LBB0_51:                               # %join_stub266
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t1
	or	a1, t2, s5
	fmv.w.x	fs10, a1
.LBB0_52:                               # %join_stub267
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a2
	vx_split_n	a1, s10
	beqz	s10, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_16 Depth=2
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a2)
.LBB0_54:                               # %join_stub265
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a1
	li	a1, 0
	li	t2, 0
	and	t1, s9, s7
	vx_split_n	a2, t1
	li	s0, 1
	beqz	t1, .LBB0_60
# %bb.55:                               #   in Loop: Header=BB0_16 Depth=2
	li	a1, 0
	xori	t1, s8, 1
	vx_split_n	t2, s8
	beqz	s8, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_16 Depth=2
	add	a1, a0, t5
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	t1, a1
	li	a1, 1
.LBB0_57:                               # %join_stub263
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t2
	li	s0, 0
	li	t2, 0
	vx_split_n	s1, t1
	beqz	t1, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_16 Depth=2
	li	a1, 0
	add	t5, a0, t5
	lhu	t2, 0(t5)
	li	s0, 1
.LBB0_59:                               # %join_stub262
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s1
.LBB0_60:                               # %join_stub264
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a2
	vx_split_n	a2, s0
                                        # implicit-def: $f27_f
	beqz	s0, .LBB0_64
# %bb.61:                               #   in Loop: Header=BB0_16 Depth=2
	li	t5, 0
	and	s0, s9, s8
	vx_split_n	t1, s0
	beqz	s0, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_16 Depth=2
	slli	t4, t4, 1
	add	t4, a0, t4
	lh	t5, 0(t4)
	slli	t5, t5, 16
.LBB0_63:                               # %join_stub260
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	t1
	or	t1, t5, t2
	fmv.w.x	fs11, t1
.LBB0_64:                               # %join_stub261
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a2
	vx_split_n	a2, a1
	beqz	a1, .LBB0_15
# %bb.65:                               #   in Loop: Header=BB0_16 Depth=2
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a1)
	j	.LBB0_15
.LBB0_66:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	lw	s6, 20(sp)                      # 4-byte Folded Reload
	slli	a0, s6, 2
	lw	a1, 4(sp)                       # 4-byte Folded Reload
	add	a0, a0, a1
	addi	a0, a0, 1024
	csrr	a1, tmask
	mv	a2, s6
	lw	s4, 16(sp)                      # 4-byte Folded Reload
	lw	s5, 12(sp)                      # 4-byte Folded Reload
	lw	t0, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_68
.LBB0_67:                               # %join_stub284
                                        #   in Loop: Header=BB0_68 Depth=1
	vx_join	a5
	sltiu	a4, a2, 496
	addi	a2, a2, 16
	addi	a0, a0, 64
	xori	a4, a4, 1
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_70
.LBB0_68:                               # =>This Inner Loop Header: Depth=1
	srli	a6, a2, 5
	andi	a4, a2, 31
	slt	a5, a6, a3
	slt	a7, a4, s5
	and	a7, a5, a7
	vx_split_n	a5, a7
	beqz	a7, .LBB0_67
# %bb.69:                               #   in Loop: Header=BB0_68 Depth=1
	mul	a6, a6, s5
	flw	fa5, 0(a0)
	slli	a6, a6, 2
	add	a6, t0, a6
	slli	a4, a4, 2
	add	a4, a6, a4
	fsw	fa5, 0(a4)
	j	.LBB0_67
.LBB0_70:                               # %.preheader.preheader
	csrr	s0, tmask
	lw	a4, 64(sp)                      # 4-byte Folded Reload
	j	.LBB0_72
.LBB0_71:                               # %join_stub283
                                        #   in Loop: Header=BB0_72 Depth=1
	vx_join	s1
	sltiu	a0, s6, 496
	addi	s6, s6, 16
	addi	a4, a4, 32
	xori	a0, a0, 1
	vx_pred_n	a0, s0
	bnez	a0, .LBB0_74
.LBB0_72:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	srli	a1, s6, 5
	andi	a0, s6, 31
	slt	a2, a1, s2
	slt	a3, a0, s5
	and	a2, a2, a3
	vx_split_n	s1, a2
	beqz	a2, .LBB0_71
# %bb.73:                               #   in Loop: Header=BB0_72 Depth=1
	mul	a1, a1, s5
	lhu	a2, 0(a4)
	slli	a1, a1, 2
	add	a1, s4, a1
	slli	a0, a0, 2
	add	s3, a1, a0
	fmv.w.x	fa0, a2
	mv	s7, a4
	call	__extendhfsf2
	mv	a4, s7
	fsw	fa0, 0(s3)
	j	.LBB0_71
.LBB0_74:
	lw	ra, 188(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 192
	ret
.LBB0_75:
	lw	s0, 20(sp)                      # 4-byte Folded Reload
	slli	a2, s0, 2
	addi	s3, s0, 16
	srli	a5, s0, 5
	addi	t1, s0, 48
	slli	a6, s6, 2
	addi	t2, s0, 32
	li	t4, 511
	csrr	a7, tmask
	slt	t0, s0, s6
	srli	t1, t1, 5
	mul	t5, s6, a5
	srli	t2, t2, 5
	srli	t3, s3, 5
	sub	t4, t4, s0
	mul	s0, s6, t1
	slli	t5, t5, 1
	mul	s1, s6, t2
	mul	s4, s6, t3
	srli	s5, t4, 5
	slli	s0, s0, 1
	add	t4, t6, t5
	slli	t5, s1, 1
	slli	s4, s4, 1
	andi	s1, s5, -2
	add	s0, s0, t6
	add	t5, t6, t5
	add	s4, s4, t6
	add	s1, a5, s1
	addi	t6, s0, 32
	addi	s0, s4, 32
	addi	s1, s1, 2
	slt	s3, s3, s6
	mv	s4, s10
	j	.LBB0_77
.LBB0_76:                               # %join_stub
                                        #   in Loop: Header=BB0_77 Depth=1
	vx_join	s6
	sh	s7, 96(s5)
	addi	a5, a5, 2
	add	t6, t6, a6
	addi	t1, t1, 2
	add	t4, t4, a6
	add	t5, t5, a6
	addi	t2, t2, 2
	addi	s4, s4, 128
	add	s0, s0, a6
	addi	t3, t3, 2
	xor	s5, a5, s1
	seqz	s5, s5
	vx_pred_n	s5, a7
	bnez	s5, .LBB0_6
.LBB0_77:                               # =>This Inner Loop Header: Depth=1
	li	s6, 0
	slt	s5, a5, s2
	and	s7, t0, s5
	vx_split_n	s5, s7
	beqz	s7, .LBB0_79
# %bb.78:                               #   in Loop: Header=BB0_77 Depth=1
	add	s6, t4, a0
	lh	s6, 0(s6)
.LBB0_79:                               # %join_stub258
                                        #   in Loop: Header=BB0_77 Depth=1
	vx_join	s5
	li	s7, 0
	add	s5, s4, a0
	slt	s8, t3, s2
	sh	s6, 0(s5)
	and	s8, s3, s8
	vx_split_n	s6, s8
	beqz	s8, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_77 Depth=1
	add	s7, s0, a0
	lh	s7, 0(s7)
.LBB0_81:                               # %join_stub257
                                        #   in Loop: Header=BB0_77 Depth=1
	vx_join	s6
	li	s6, 0
	sh	s7, 32(s5)
	slt	s7, t2, s2
	and	s8, t0, s7
	vx_split_n	s7, s8
	beqz	s8, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_77 Depth=1
	add	s6, t5, a0
	lh	s6, 0(s6)
.LBB0_83:                               # %join_stub256
                                        #   in Loop: Header=BB0_77 Depth=1
	vx_join	s7
	li	s7, 0
	sh	s6, 64(s5)
	slt	s6, t1, s2
	and	s8, s3, s6
	vx_split_n	s6, s8
	beqz	s8, .LBB0_76
# %bb.84:                               #   in Loop: Header=BB0_77 Depth=1
	add	s7, t6, a0
	lh	s7, 0(s7)
	j	.LBB0_76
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
