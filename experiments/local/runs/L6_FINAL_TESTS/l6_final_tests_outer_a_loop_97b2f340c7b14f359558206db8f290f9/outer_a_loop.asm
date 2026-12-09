	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.outer_a_loop,"axR",@progbits
	.globl	outer_a_loop                    # -- Begin function outer_a_loop
	.p2align	2
	.type	outer_a_loop,@function
outer_a_loop:                           # @outer_a_loop
# %bb.0:
	addi	sp, sp, -208
	sw	ra, 204(sp)                     # 4-byte Folded Spill
	sw	a0, 156(sp)
	lw	a4, 0(a0)
	lw	s6, 8(a0)
	lw	a2, 16(a0)
	lw	a1, 24(a0)
	lw	s11, 32(a0)
	lw	s5, 36(a0)
	lw	a5, 40(a0)
	lw	a0, 44(a0)
	li	t1, 511
	sw	a4, 152(sp)
	sw	s6, 148(sp)
	sw	a2, 20(sp)                      # 4-byte Folded Spill
	sw	a2, 144(sp)
	sw	a1, 140(sp)
	sw	s11, 136(sp)
	sw	s5, 132(sp)
	sw	a5, 128(sp)
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	sw	a0, 124(sp)
	#APP
	csrr	ra, 3283
	#NO_APP
	slli	a6, a5, 2
	#APP
	csrr	s4, 3295
	#NO_APP
	csrr	a7, tmask
	addi	a0, ra, 16
	slli	a1, ra, 1
	addi	a3, ra, 48
	srli	t0, ra, 5
	addi	a2, ra, 32
	sub	t4, t1, ra
	srli	t1, a3, 5
	srli	t2, a2, 5
	mul	t5, a5, t0
	srli	t3, a0, 5
	srli	t4, t4, 5
	mul	t6, a5, t1
	mul	s0, a5, t2
	slli	t5, t5, 1
	mul	s1, a5, t3
	andi	s2, t4, -2
	slli	t6, t6, 1
	slli	s0, s0, 1
	add	t4, a4, t5
	slli	s1, s1, 1
	add	s2, t1, s2
	add	s3, t6, a4
	add	t5, a4, s0
	add	s1, s1, a4
	addi	t6, s2, 2
	addi	s0, s3, 32
	addi	s1, s1, 32
	slt	s2, ra, a5
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	mv	s3, s4
	j	.LBB0_2
.LBB0_1:                                # %join_stub139
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s7
	sh	s9, 96(s4)
	add	s0, s0, a6
	addi	t1, t1, 2
	addi	t0, t0, 2
	add	t5, t5, a6
	addi	t2, t2, 2
	add	t4, t4, a6
	add	s1, s1, a6
	addi	t3, t3, 2
	addi	s3, s3, 128
	xor	s4, t1, t6
	seqz	s4, s4
	vx_pred_n	s4, a7
	bnez	s4, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	s8, 0
	slt	s4, t0, s11
	and	s7, s2, s4
	vx_split_n	s4, s7
	beqz	s7, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	s7, t4, a1
	lh	s8, 0(s7)
.LBB0_4:                                # %join_stub142
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s4
	li	s9, 0
	slt	s7, a0, a5
	add	s4, s3, a1
	slt	s10, t3, s11
	sh	s8, 0(s4)
	and	s10, s7, s10
	vx_split_n	s8, s10
	beqz	s10, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	s9, s1, a1
	lh	s9, 0(s9)
.LBB0_6:                                # %join_stub141
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s8
	li	s8, 0
	sh	s9, 32(s4)
	slt	s9, t2, s11
	and	s10, s2, s9
	vx_split_n	s9, s10
	beqz	s10, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	s8, t5, a1
	lh	s8, 0(s8)
.LBB0_8:                                # %join_stub140
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s9
	li	s9, 0
	sh	s8, 64(s4)
	slt	s8, t1, s11
	and	s8, s7, s8
	vx_split_n	s7, s8
	beqz	s8, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	s8, s0, a1
	lh	s9, 0(s8)
	j	.LBB0_1
.LBB0_10:
	#APP
	csrr	a6, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	sw	a6, 88(sp)                      # 4-byte Folded Spill
	sw	a7, 120(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	csrr	a6, tmask
	lui	a7, 4
	mv	t2, ra
	lw	t6, 24(sp)                      # 4-byte Folded Reload
	j	.LBB0_12
.LBB0_11:                               # %join_stub138
                                        #   in Loop: Header=BB0_12 Depth=1
	vx_join	t1
	sltiu	t0, t2, 496
	addi	t2, t2, 16
	xori	t0, t0, 1
	vx_pred_n	t0, a6
	bnez	t0, .LBB0_14
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	srli	t3, t2, 5
	andi	t0, t2, 31
	slt	t1, t3, s11
	slt	t4, t0, a5
	and	t4, t1, t4
	vx_split_n	t1, t4
	beqz	t4, .LBB0_11
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=1
	mul	t3, t3, a5
	slli	t3, t3, 1
	add	t3, a4, t3
	slli	t0, t0, 1
	add	t0, t3, t0
	sh	a7, 0(t0)
	j	.LBB0_11
.LBB0_14:
	lw	a4, 88(sp)                      # 4-byte Folded Reload
	lw	a6, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	addi	a4, t6, 1024
	slli	t1, ra, 2
	li	a6, 127
	sw	a4, 80(sp)                      # 4-byte Folded Spill
	add	a4, a4, t1
	sub	a6, a6, ra
	srli	a6, a6, 4
	slli	a6, a6, 6
	add	a6, a6, t1
	add	a6, a6, t6
	addi	a6, a6, 1088
	csrr	a7, tmask
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	addi	a4, a4, 64
	xor	t0, a4, a6
	seqz	t0, t0
	vx_pred_n	t0, a7
	beqz	t0, .LBB0_15
# %bb.16:
	lw	a4, 88(sp)                      # 4-byte Folded Reload
	lw	a6, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	srli	t0, ra, 3
	lw	a4, 84(sp)                      # 4-byte Folded Reload
	blez	a4, .LBB0_38
# %bb.17:
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	sw	s11, 16(sp)                     # 4-byte Folded Spill
	li	t0, 0
	lui	s8, 524288
	addi	s0, t6, 1536
	addi	s9, t6, 2047
	andi	a4, ra, 12
	sw	a4, 72(sp)                      # 4-byte Folded Spill
	slli	a4, ra, 5
	andi	t5, ra, 7
	sw	t1, 8(sp)                       # 4-byte Folded Spill
	andi	s2, t1, 4
	slli	a6, ra, 6
	addi	a7, ra, -64
	sw	a7, 68(sp)                      # 4-byte Folded Spill
	srli	a7, ra, 3
	srli	t1, a3, 3
	mul	a3, a5, s5
	srli	t2, a2, 3
	add	a1, a1, t6
	srli	t3, a0, 3
	addi	s8, s8, -8
	addi	s9, s9, 1
	andi	a0, a4, 384
	srli	s10, t5, 1
	andi	a2, a6, 768
	slli	s11, t5, 1
	sw	t1, 64(sp)                      # 4-byte Folded Spill
	mul	a4, s5, t1
	slli	a3, a3, 1
	sw	a3, 52(sp)                      # 4-byte Folded Spill
	sw	a7, 116(sp)                     # 4-byte Folded Spill
	mul	a3, s5, a7
	sw	t2, 60(sp)                      # 4-byte Folded Spill
	mul	a6, s5, t2
	addi	a1, a1, 1632
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	sw	t3, 56(sp)                      # 4-byte Folded Spill
	mul	a1, s5, t3
	lw	a7, 80(sp)                      # 4-byte Folded Reload
	add	a0, a7, a0
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	add	t6, t6, a2
	add	a2, s0, s11
	slli	a4, a4, 1
	slli	a3, a3, 1
	slli	a6, a6, 1
	slli	a1, a1, 1
	addi	a0, t6, 16
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	addi	a0, t6, 32
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	sw	t6, 40(sp)                      # 4-byte Folded Spill
	addi	a0, t6, 48
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	addi	t3, a2, 128
	add	a4, s6, a4
	add	s4, s6, a3
	add	s3, s6, a6
	add	a7, s6, a1
	addi	a0, a2, 256
	addi	a6, a2, 384
	slli	s7, s5, 4
	sw	ra, 76(sp)                      # 4-byte Folded Spill
.LBB0_18:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_29 Depth 2
                                        #     Child Loop BB0_31 Depth 2
                                        #     Child Loop BB0_33 Depth 2
                                        #     Child Loop BB0_35 Depth 2
	sw	t0, 112(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	sw	a7, 96(sp)                      # 4-byte Folded Spill
	lw	t6, 48(sp)                      # 4-byte Folded Reload
	lw	s1, 60(sp)                      # 4-byte Folded Reload
	sw	s3, 100(sp)                     # 4-byte Folded Spill
	sw	s4, 104(sp)                     # 4-byte Folded Spill
	lw	ra, 64(sp)                      # 4-byte Folded Reload
	sw	a4, 108(sp)                     # 4-byte Folded Spill
	mv	a3, a4
	lw	a4, 116(sp)                     # 4-byte Folded Reload
	lw	s6, 68(sp)                      # 4-byte Folded Reload
	j	.LBB0_20
.LBB0_19:                               # %join_stub134
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t0
	sh	t1, 0(t6)
	addi	s6, s6, 64
	addi	a4, a4, 8
	add	a3, a3, s7
	addi	ra, ra, 8
	add	s4, s4, s7
	add	s3, s3, s7
	addi	s1, s1, 8
	addi	t6, t6, 128
	add	a7, a7, s7
	addi	a2, a2, 8
	sltiu	t0, s6, 192
	xori	t0, t0, 1
	vx_pred_n	t0, a1
	bnez	t0, .LBB0_28
.LBB0_20:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t0, 0
	slt	t4, t5, s5
	slt	t1, a4, a5
	and	t2, t4, t1
	vx_split_n	t1, t2
	beqz	t2, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=2
	add	t0, s4, s11
	lh	t0, 0(t0)
.LBB0_22:                               # %join_stub137
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t1
	li	t1, 0
	sh	t0, -96(t6)
	slt	t0, a2, a5
	and	t2, t4, t0
	vx_split_n	t0, t2
	beqz	t2, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_20 Depth=2
	add	t1, a7, s11
	lh	t1, 0(t1)
.LBB0_24:                               # %join_stub136
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t0
	li	t0, 0
	sh	t1, -64(t6)
	slt	t1, s1, a5
	and	t2, t4, t1
	vx_split_n	t1, t2
	beqz	t2, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_20 Depth=2
	add	t0, s3, s11
	lh	t0, 0(t0)
.LBB0_26:                               # %join_stub135
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	t1
	li	t1, 0
	sh	t0, -32(t6)
	slt	t0, ra, a5
	and	t2, t4, t0
	vx_split_n	t0, t2
	beqz	t2, .LBB0_19
# %bb.27:                               #   in Loop: Header=BB0_20 Depth=2
	add	t1, a3, s11
	lh	t1, 0(t1)
	j	.LBB0_19
.LBB0_28:                               #   in Loop: Header=BB0_18 Depth=1
	lw	s6, 88(sp)                      # 4-byte Folded Reload
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s6, a1
	#NO_APP
	#APP
	csrr	a2, tid
	#NO_APP
	srli	a1, a2, 1
	andi	s1, a2, 1
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	slli	a2, a2, 1
	lw	a3, 72(sp)                      # 4-byte Folded Reload
	add	a3, a1, a3
	addi	a4, s1, 2
	addi	a7, s1, 4
	addi	t0, s1, 6
	andi	s4, a2, 2
	slli	a3, a3, 3
	or	a2, a3, s1
	addi	t1, a3, 16
	or	t4, a3, a4
	or	t6, a3, a7
	or	a3, a3, t0
	slli	a2, a2, 2
	or	a4, t1, a4
	or	a7, t1, a7
	or	t0, t1, t0
	or	t1, t1, s1
	slli	t4, t4, 2
	slli	t6, t6, 2
	slli	a3, a3, 2
	lw	t2, 80(sp)                      # 4-byte Folded Reload
	add	a2, t2, a2
	slli	t1, t1, 2
	add	t4, t2, t4
	slli	a4, a4, 2
	add	t6, t2, t6
	slli	a7, a7, 2
	add	a3, t2, a3
	slli	t0, t0, 2
	add	t1, t2, t1
	add	a4, t2, a4
	add	a7, t2, a7
	add	t0, t2, t0
	flw	ft0, 0(a2)
	flw	ft1, 0(t1)
	flw	ft2, 0(t4)
	flw	ft3, 0(a4)
	flw	ft4, 0(t6)
	flw	ft5, 0(a7)
	flw	ft6, 0(a3)
	flw	ft7, 0(t0)
	slli	a1, a1, 5
	or	a7, a1, s4
	addi	t6, a7, 64
	csrr	a2, tmask
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	mv	a4, ra
.LBB0_29:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	t0, a4, s8
	andi	t1, a3, 4
	andi	t2, a3, 3
	or	t1, t1, s10
	or	t2, t2, s2
	slli	t1, t1, 3
	or	t1, t1, t2
	sltiu	t2, a4, 48
	addi	a4, a4, 16
	or	t0, t0, t5
	slli	t0, t0, 1
	add	t0, s0, t0
	lh	t0, 0(t0)
	addi	a3, a3, 2
	slli	t1, t1, 1
	add	t1, s9, t1
	sh	t0, 0(t1)
	vx_pred	t2, a2
	bnez	t2, .LBB0_29
# %bb.30:                               #   in Loop: Header=BB0_18 Depth=1
	slli	a3, a7, 1
	lw	t0, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s6, t0
	#NO_APP
	slli	s4, s4, 1
	slli	s3, a1, 1
	slli	a2, t6, 1
	lw	a4, 40(sp)                      # 4-byte Folded Reload
	add	a1, a4, s4
	add	a3, a4, a3
	add	a4, a4, a2
	add	a1, a1, s3
	flw	fs8, 0(a1)
	flw	fs9, 8(a3)
	flw	fs10, 0(a4)
	flw	fs11, 8(a4)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, s9, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, t0
	#NO_APP
	addi	a3, a7, 4
	addi	a7, t6, 4
	csrr	a4, tmask
	lw	t4, 116(sp)                     # 4-byte Folded Reload
	mv	t6, ra
.LBB0_31:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	t0, t6, s8
	andi	t1, t4, 4
	andi	t2, t4, 3
	or	t1, t1, s10
	or	t2, t2, s2
	slli	t1, t1, 3
	or	t1, t1, t2
	sltiu	t2, t6, 48
	addi	t6, t6, 16
	slli	t0, t0, 1
	add	t0, t3, t0
	lh	t0, 0(t0)
	addi	t4, t4, 2
	slli	t1, t1, 1
	add	t1, s9, t1
	sh	t0, 0(t1)
	vx_pred	t2, a4
	bnez	t2, .LBB0_31
# %bb.32:                               #   in Loop: Header=BB0_18 Depth=1
	lw	t2, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s6, t2
	#NO_APP
	lw	t1, 36(sp)                      # 4-byte Folded Reload
	add	a4, t1, s4
	slli	t6, a3, 1
	add	a3, t1, a2
	slli	a7, a7, 1
	add	a4, a4, s3
	add	t0, t1, t6
	add	t1, t1, a7
	flw	fs8, 0(a4)
	flw	fs9, 0(t0)
	flw	fs10, 0(a3)
	flw	fs11, 0(t1)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, t2
	#NO_APP
	csrr	a3, tmask
	lw	a4, 116(sp)                     # 4-byte Folded Reload
	mv	t4, ra
.LBB0_33:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	t0, t4, s8
	andi	t1, a4, 4
	andi	t2, a4, 3
	or	t1, t1, s10
	or	t2, t2, s2
	slli	t1, t1, 3
	or	t1, t1, t2
	sltiu	t2, t4, 48
	addi	t4, t4, 16
	slli	t0, t0, 1
	add	t0, a0, t0
	lh	t0, 0(t0)
	addi	a4, a4, 2
	slli	t1, t1, 1
	add	t1, s9, t1
	sh	t0, 0(t1)
	vx_pred	t2, a3
	bnez	t2, .LBB0_33
# %bb.34:                               #   in Loop: Header=BB0_18 Depth=1
	lw	t2, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s6, t2
	#NO_APP
	lw	t1, 32(sp)                      # 4-byte Folded Reload
	add	a3, t1, s4
	add	a4, t1, t6
	add	t0, t1, a2
	add	t1, t1, a7
	add	a3, a3, s3
	flw	fs8, 0(a3)
	flw	fs9, 0(a4)
	flw	fs10, 0(t0)
	flw	fs11, 0(t1)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, t2
	#NO_APP
	csrr	a3, tmask
	lw	a4, 116(sp)                     # 4-byte Folded Reload
	mv	t4, ra
.LBB0_35:                               #   Parent Loop BB0_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	t0, t4, s8
	andi	t1, a4, 4
	andi	t2, a4, 3
	or	t1, t1, s10
	or	t2, t2, s2
	slli	t1, t1, 3
	or	t1, t1, t2
	sltiu	t2, t4, 48
	addi	t4, t4, 16
	slli	t0, t0, 1
	add	t0, a6, t0
	lh	t0, 0(t0)
	addi	a4, a4, 2
	slli	t1, t1, 1
	add	t1, s9, t1
	sh	t0, 0(t1)
	vx_pred	t2, a3
	bnez	t2, .LBB0_35
# %bb.36:                               #   in Loop: Header=BB0_18 Depth=1
	lw	a4, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s6, a4
	#NO_APP
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	add	s4, a3, s4
	add	t6, a3, t6
	add	a2, a3, a2
	add	a7, a3, a7
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	slli	a3, a3, 4
	slli	s1, s1, 2
	add	s3, s4, s3
	flw	fs8, 0(s3)
	flw	fs9, 0(t6)
	flw	fs10, 0(a2)
	flw	fs11, 0(a7)
	lw	t0, 112(sp)                     # 4-byte Folded Reload
	addi	t0, t0, 1
	andi	a3, a3, -32
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	add	s1, a2, s1
	add	a3, s1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, a4
	#NO_APP
	fsw	ft0, 0(a3)
	fsw	ft2, 8(a3)
	fsw	ft4, 16(a3)
	fsw	ft6, 24(a3)
	fsw	ft1, 64(a3)
	fsw	ft3, 72(a3)
	fsw	ft5, 80(a3)
	fsw	ft7, 88(a3)
	#APP
	.insn r 11, 4, 0, zero, s6, a4
	#NO_APP
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	lw	a4, 108(sp)                     # 4-byte Folded Reload
	add	a4, a4, a1
	lw	s4, 104(sp)                     # 4-byte Folded Reload
	add	s4, s4, a1
	lw	s3, 100(sp)                     # 4-byte Folded Reload
	add	s3, s3, a1
	lw	a7, 96(sp)                      # 4-byte Folded Reload
	add	a7, a7, a1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	bne	t0, a1, .LBB0_18
# %bb.37:                               # %.loopexit.loopexit
	lw	s11, 16(sp)                     # 4-byte Folded Reload
	lw	t6, 24(sp)                      # 4-byte Folded Reload
	lw	t0, 12(sp)                      # 4-byte Folded Reload
	lw	t1, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_39
.LBB0_38:
	andi	t5, ra, 7
.LBB0_39:                               # %.loopexit
	add	a3, t1, t6
	mul	a0, s5, t0
	li	a1, 127
	sub	a4, a1, ra
	slli	a1, t5, 2
	slli	a0, a0, 2
	add	a1, a0, a1
	slli	a0, s5, 3
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	add	a1, a2, a1
	csrr	a2, tmask
	addi	a3, a3, 1024
	srli	a4, a4, 3
	andi	a4, a4, -2
	add	a4, t0, a4
	addi	a4, a4, 2
	slt	a5, t5, s5
	j	.LBB0_41
.LBB0_40:                               # %join_stub
                                        #   in Loop: Header=BB0_41 Depth=1
	vx_join	a6
	addi	a3, a3, 64
	add	a1, a1, a0
	addi	t0, t0, 2
	xor	a6, t0, a4
	seqz	a6, a6
	vx_pred_n	a6, a2
	bnez	a6, .LBB0_43
.LBB0_41:                               # =>This Inner Loop Header: Depth=1
	slt	a6, t0, s11
	and	a7, a5, a6
	vx_split_n	a6, a7
	beqz	a7, .LBB0_40
# %bb.42:                               #   in Loop: Header=BB0_41 Depth=1
	flw	fa5, 0(a3)
	fsw	fa5, 0(a1)
	j	.LBB0_40
.LBB0_43:
	lw	ra, 204(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 208
	ret
.Lfunc_end0:
	.size	outer_a_loop, .Lfunc_end0-outer_a_loop
                                        # -- End function
	.globl	__vx_kentry_outer_a_loop
	.type	__vx_kentry_outer_a_loop,@function
.set __vx_kentry_outer_a_loop, outer_a_loop
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym outer_a_loop
