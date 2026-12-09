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
	lw	s4, 0(a0)
	lw	s9, 8(a0)
	lw	t1, 16(a0)
	lw	a1, 24(a0)
	lw	a2, 32(a0)
	lw	a3, 36(a0)
	lw	a6, 40(a0)
	lw	a0, 44(a0)
	li	a5, 511
	sw	s4, 152(sp)
	sw	s9, 148(sp)
	sw	t1, 144(sp)
	sw	a1, 140(sp)
	sw	a2, 136(sp)
	sw	a3, 120(sp)                     # 4-byte Folded Spill
	sw	a3, 132(sp)
	sw	a6, 128(sp)
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	sw	a0, 124(sp)
	#APP
	csrr	s5, 3283
	#NO_APP
	slli	a4, a6, 2
	#APP
	csrr	s11, 3295
	#NO_APP
	csrr	a3, tmask
	addi	a1, s5, 16
	slli	a0, s5, 1
	addi	t0, s5, 48
	srli	t2, s5, 5
	addi	a7, s5, 32
	sub	a5, a5, s5
	srli	t3, t0, 5
	srli	t4, a7, 5
	mul	t6, a6, t2
	srli	t5, a1, 5
	srli	a5, a5, 5
	mul	s0, a6, t3
	mul	s1, a6, t4
	slli	t6, t6, 1
	mul	s2, a6, t5
	andi	a5, a5, -2
	slli	s0, s0, 1
	slli	s1, s1, 1
	add	t6, s4, t6
	slli	s2, s2, 1
	add	a5, t3, a5
	add	s3, s0, s4
	add	s0, s4, s1
	sw	s4, 72(sp)                      # 4-byte Folded Spill
	add	s4, s2, s4
	addi	s1, a5, 2
	addi	s2, s3, 32
	addi	s3, s4, 32
	sw	s5, 104(sp)                     # 4-byte Folded Spill
	slt	s4, s5, a6
	mv	s5, s11
	j	.LBB0_2
.LBB0_1:                                # %join_stub139
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s7
	sh	a5, 96(s6)
	add	s2, s2, a4
	addi	t3, t3, 2
	addi	t2, t2, 2
	add	s0, s0, a4
	addi	t4, t4, 2
	add	t6, t6, a4
	add	s3, s3, a4
	addi	t5, t5, 2
	addi	s5, s5, 128
	xor	a5, t3, s1
	seqz	a5, a5
	vx_pred_n	a5, a3
	bnez	a5, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	s8, 0
	slt	a5, t2, a2
	and	s6, s4, a5
	vx_split_n	a5, s6
	beqz	s6, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	s6, t6, a0
	lh	s8, 0(s6)
.LBB0_4:                                # %join_stub142
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a5
	li	s10, 0
	slt	s7, a1, a6
	add	s6, s5, a0
	slt	a5, t5, a2
	sh	s8, 0(s6)
	and	s8, s7, a5
	vx_split_n	a5, s8
	beqz	s8, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	s8, s3, a0
	lh	s10, 0(s8)
.LBB0_6:                                # %join_stub141
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a5
	li	s8, 0
	sh	s10, 32(s6)
	slt	a5, t4, a2
	and	s10, s4, a5
	vx_split_n	a5, s10
	beqz	s10, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	s8, s0, a0
	lh	s8, 0(s8)
.LBB0_8:                                # %join_stub140
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a5
	li	a5, 0
	sh	s8, 64(s6)
	slt	s8, t3, a2
	and	s8, s7, s8
	vx_split_n	s7, s8
	beqz	s8, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	a5, s2, a0
	lh	a5, 0(a5)
	j	.LBB0_1
.LBB0_10:
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	t2, 3282
	#NO_APP
	addi	a3, s11, 1024
	lw	t3, 104(sp)                     # 4-byte Folded Reload
	slli	t5, t3, 2
	li	a4, 127
	sw	a3, 76(sp)                      # 4-byte Folded Spill
	add	a3, a3, t5
	sub	a4, a4, t3
	srli	a4, a4, 4
	slli	a4, a4, 6
	sw	a5, 116(sp)                     # 4-byte Folded Spill
	sw	t2, 112(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a5, t2
	#NO_APP
	add	a4, a4, t5
	add	a4, a4, s11
	addi	a4, a4, 1088
	csrr	a5, tmask
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	t2, a3, a4
	seqz	t2, t2
	vx_pred_n	t2, a5
	beqz	t2, .LBB0_11
# %bb.12:
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	lw	a4, 112(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	srli	t2, t3, 3
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	blez	a3, .LBB0_38
# %bb.13:
	sw	t2, 12(sp)                      # 4-byte Folded Spill
	sw	t1, 20(sp)                      # 4-byte Folded Spill
	li	s0, 0
	lui	s10, 524288
	addi	s1, s11, 1536
	mv	t4, s11
	addi	s11, s11, 2047
	andi	a3, t3, 12
	sw	a3, 68(sp)                      # 4-byte Folded Spill
	slli	a5, t3, 5
	andi	a4, t3, 7
	sw	t5, 8(sp)                       # 4-byte Folded Spill
	andi	s3, t5, 4
	slli	t2, t3, 6
	addi	a3, t3, -64
	sw	a3, 64(sp)                      # 4-byte Folded Spill
	srli	t5, t0, 3
	lw	t1, 120(sp)                     # 4-byte Folded Reload
	mul	t0, a6, t1
	slli	a3, t1, 4
	srli	t3, t3, 3
	srli	s2, a7, 3
	srli	s4, a1, 3
	add	a0, a0, t4
	addi	s10, s10, -8
	addi	s11, s11, 1
	andi	a1, a5, 384
	srli	ra, a4, 1
	andi	a5, t2, 768
	slli	t6, a4, 1
	sw	t5, 60(sp)                      # 4-byte Folded Spill
	mul	a7, t1, t5
	slli	t0, t0, 1
	sw	t0, 48(sp)                      # 4-byte Folded Spill
	sw	s2, 56(sp)                      # 4-byte Folded Spill
	mul	t0, t1, s2
	sw	t3, 108(sp)                     # 4-byte Folded Spill
	mul	t2, t1, t3
	sw	s4, 52(sp)                      # 4-byte Folded Spill
	mul	t3, t1, s4
	addi	a0, a0, 1632
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	add	a0, a0, a1
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	sw	t4, 16(sp)                      # 4-byte Folded Spill
	add	a5, t4, a5
	add	a1, s1, t6
	slli	a7, a7, 1
	slli	t0, t0, 1
	slli	t2, t2, 1
	slli	t3, t3, 1
	addi	a0, a5, 16
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	addi	a0, a5, 32
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	addi	a0, a1, 128
	add	s6, s9, a7
	add	s8, s9, t0
	add	t1, s9, t2
	add	t2, s9, t3
	addi	s4, a1, 256
	addi	s2, a1, 384
	sw	a5, 36(sp)                      # 4-byte Folded Spill
	addi	a1, a5, 48
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	j	.LBB0_15
.LBB0_14:                               #   in Loop: Header=BB0_15 Depth=1
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	lw	a5, 112(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a5
	#NO_APP
	addi	s0, s0, 1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	lw	s6, 96(sp)                      # 4-byte Folded Reload
	add	s6, s6, a1
	add	s8, s8, a1
	lw	t1, 88(sp)                      # 4-byte Folded Reload
	add	t1, t1, a1
	lw	t2, 84(sp)                      # 4-byte Folded Reload
	add	t2, t2, a1
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	beq	s0, a1, .LBB0_37
.LBB0_15:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_17 Depth 2
                                        #     Child Loop BB0_26 Depth 2
                                        #     Child Loop BB0_28 Depth 2
                                        #     Child Loop BB0_30 Depth 2
                                        #     Child Loop BB0_32 Depth 2
                                        #     Child Loop BB0_35 Depth 2
	sw	s0, 100(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	lw	a7, 44(sp)                      # 4-byte Folded Reload
	lw	t0, 52(sp)                      # 4-byte Folded Reload
	sw	t2, 84(sp)                      # 4-byte Folded Spill
	sw	t1, 88(sp)                      # 4-byte Folded Spill
	mv	s0, t1
	lw	s7, 56(sp)                      # 4-byte Folded Reload
	sw	s8, 92(sp)                      # 4-byte Folded Spill
	lw	s9, 108(sp)                     # 4-byte Folded Reload
	lw	t5, 60(sp)                      # 4-byte Folded Reload
	sw	s6, 96(sp)                      # 4-byte Folded Spill
	lw	t4, 64(sp)                      # 4-byte Folded Reload
	j	.LBB0_17
.LBB0_16:                               # %join_stub135
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	t3
	sh	a5, 0(a7)
	addi	t4, t4, 64
	add	s6, s6, a3
	addi	t5, t5, 8
	addi	s9, s9, 8
	add	s8, s8, a3
	addi	s7, s7, 8
	add	s0, s0, a3
	add	t2, t2, a3
	addi	t0, t0, 8
	addi	a7, a7, 128
	sltiu	a5, t4, 192
	xori	a5, a5, 1
	vx_pred_n	a5, a1
	bnez	a5, .LBB0_25
.LBB0_17:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t3, 0
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	slt	s5, a4, a5
	slt	a5, s9, a6
	and	t1, s5, a5
	vx_split_n	a5, t1
	beqz	t1, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=2
	add	t1, s0, t6
	lh	t3, 0(t1)
.LBB0_19:                               # %join_stub138
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a5
	li	a5, 0
	sh	t3, -96(a7)
	slt	t1, t0, a6
	and	t1, s5, t1
	vx_split_n	t3, t1
	beqz	t1, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_17 Depth=2
	add	a5, t2, t6
	lh	a5, 0(a5)
.LBB0_21:                               # %join_stub137
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	t3
	li	t3, 0
	sh	a5, -64(a7)
	slt	a5, s7, a6
	and	t1, s5, a5
	vx_split_n	a5, t1
	beqz	t1, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_17 Depth=2
	add	t1, s8, t6
	lh	t3, 0(t1)
.LBB0_23:                               # %join_stub136
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a5
	li	a5, 0
	sh	t3, -32(a7)
	slt	t1, t5, a6
	and	t1, s5, t1
	vx_split_n	t3, t1
	beqz	t1, .LBB0_16
# %bb.24:                               #   in Loop: Header=BB0_17 Depth=2
	add	a5, s6, t6
	lh	a5, 0(a5)
	j	.LBB0_16
.LBB0_25:                               #   in Loop: Header=BB0_15 Depth=1
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	lw	a5, 112(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a5
	#NO_APP
	#APP
	csrr	s7, tid
	#NO_APP
	srli	a1, s7, 1
	andi	a7, s7, 1
	slli	a5, s7, 1
	lw	t0, 68(sp)                      # 4-byte Folded Reload
	add	t0, a1, t0
	addi	t3, a7, 2
	addi	t4, a7, 4
	addi	t5, a7, 6
	andi	t2, a5, 2
	slli	t0, t0, 3
	or	a5, t0, a7
	addi	s0, t0, 16
	or	s5, t0, t3
	or	s6, t0, t4
	or	t0, t0, t5
	slli	a5, a5, 2
	or	t3, s0, t3
	or	t4, s0, t4
	or	t5, s0, t5
	or	s0, s0, a7
	slli	s5, s5, 2
	slli	s6, s6, 2
	slli	t0, t0, 2
	lw	t1, 76(sp)                      # 4-byte Folded Reload
	add	a5, t1, a5
	slli	s0, s0, 2
	add	s5, t1, s5
	slli	t3, t3, 2
	add	s6, t1, s6
	slli	t4, t4, 2
	add	t0, t1, t0
	slli	t5, t5, 2
	add	s0, t1, s0
	add	t3, t1, t3
	add	t4, t1, t4
	add	t5, t1, t5
	flw	ft0, 0(a5)
	flw	ft1, 0(s0)
	flw	ft2, 0(s5)
	flw	ft3, 0(t3)
	flw	ft4, 0(s6)
	flw	ft5, 0(t4)
	flw	ft6, 0(t0)
	flw	ft7, 0(t5)
	slli	a1, a1, 5
	or	s8, a1, t2
	addi	s9, s8, 64
	csrr	t0, tmask
	lw	t4, 108(sp)                     # 4-byte Folded Reload
	lw	s5, 104(sp)                     # 4-byte Folded Reload
	mv	t3, s5
.LBB0_26:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a5, t3, s10
	andi	t1, t4, 4
	andi	t5, t4, 3
	or	t1, t1, ra
	or	t5, t5, s3
	slli	t1, t1, 3
	or	t1, t1, t5
	sltiu	t5, t3, 48
	addi	t3, t3, 16
	or	a5, a5, a4
	slli	a5, a5, 1
	add	a5, s1, a5
	lh	a5, 0(a5)
	addi	t4, t4, 2
	slli	t1, t1, 1
	add	t1, s11, t1
	sh	a5, 0(t1)
	vx_pred	t5, t0
	bnez	t5, .LBB0_26
# %bb.27:                               #   in Loop: Header=BB0_15 Depth=1
	slli	a5, s8, 1
	lw	t3, 116(sp)                     # 4-byte Folded Reload
	lw	t4, 112(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	slli	t2, t2, 1
	slli	s0, a1, 1
	slli	t0, s9, 1
	lw	t1, 36(sp)                      # 4-byte Folded Reload
	add	a1, t1, t2
	add	a5, t1, a5
	add	t1, t1, t0
	add	a1, a1, s0
	flw	fs8, 0(a1)
	flw	fs9, 8(a5)
	flw	fs10, 0(t1)
	flw	fs11, 8(t1)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, s11, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	addi	s8, s8, 4
	addi	s9, s9, 4
	csrr	t4, tmask
	lw	t5, 108(sp)                     # 4-byte Folded Reload
	lw	s6, 72(sp)                      # 4-byte Folded Reload
.LBB0_28:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a5, s5, s10
	andi	t1, t5, 4
	andi	t3, t5, 3
	or	t1, t1, ra
	or	t3, t3, s3
	slli	t1, t1, 3
	or	t1, t1, t3
	sltiu	t3, s5, 48
	addi	s5, s5, 16
	slli	a5, a5, 1
	add	a5, a0, a5
	lh	a5, 0(a5)
	addi	t5, t5, 2
	slli	t1, t1, 1
	add	t1, s11, t1
	sh	a5, 0(t1)
	vx_pred	t3, t4
	bnez	t3, .LBB0_28
# %bb.29:                               #   in Loop: Header=BB0_15 Depth=1
	lw	t5, 116(sp)                     # 4-byte Folded Reload
	lw	s5, 112(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t5, s5
	#NO_APP
	lw	t4, 32(sp)                      # 4-byte Folded Reload
	add	a5, t4, t2
	slli	s8, s8, 1
	add	t1, t4, t0
	slli	s9, s9, 1
	add	a5, a5, s0
	add	t3, t4, s8
	add	t4, t4, s9
	flw	fs8, 0(a5)
	flw	fs9, 0(t3)
	flw	fs10, 0(t1)
	flw	fs11, 0(t4)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s5
	#NO_APP
	csrr	t4, tmask
	lw	t5, 108(sp)                     # 4-byte Folded Reload
	lw	s5, 104(sp)                     # 4-byte Folded Reload
.LBB0_30:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a5, s5, s10
	andi	t1, t5, 4
	andi	t3, t5, 3
	or	t1, t1, ra
	or	t3, t3, s3
	slli	t1, t1, 3
	or	t1, t1, t3
	sltiu	t3, s5, 48
	addi	s5, s5, 16
	slli	a5, a5, 1
	add	a5, s4, a5
	lh	a5, 0(a5)
	addi	t5, t5, 2
	slli	t1, t1, 1
	add	t1, s11, t1
	sh	a5, 0(t1)
	vx_pred	t3, t4
	bnez	t3, .LBB0_30
# %bb.31:                               #   in Loop: Header=BB0_15 Depth=1
	lw	t5, 116(sp)                     # 4-byte Folded Reload
	lw	s5, 112(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t5, s5
	#NO_APP
	lw	t4, 28(sp)                      # 4-byte Folded Reload
	add	a5, t4, t2
	add	t1, t4, s8
	add	t3, t4, t0
	add	t4, t4, s9
	add	a5, a5, s0
	flw	fs8, 0(a5)
	flw	fs9, 0(t1)
	flw	fs10, 0(t3)
	flw	fs11, 0(t4)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s5
	#NO_APP
	csrr	t4, tmask
	lw	t5, 108(sp)                     # 4-byte Folded Reload
	lw	s5, 104(sp)                     # 4-byte Folded Reload
.LBB0_32:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a5, s5, s10
	andi	t1, t5, 4
	andi	t3, t5, 3
	or	t1, t1, ra
	or	t3, t3, s3
	slli	t1, t1, 3
	or	t1, t1, t3
	sltiu	t3, s5, 48
	addi	s5, s5, 16
	slli	a5, a5, 1
	add	a5, s2, a5
	lh	a5, 0(a5)
	addi	t5, t5, 2
	slli	t1, t1, 1
	add	t1, s11, t1
	sh	a5, 0(t1)
	vx_pred	t3, t4
	bnez	t3, .LBB0_32
# %bb.33:                               #   in Loop: Header=BB0_15 Depth=1
	lw	t1, 116(sp)                     # 4-byte Folded Reload
	lw	t3, 112(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t1, t3
	#NO_APP
	lw	a5, 24(sp)                      # 4-byte Folded Reload
	add	t2, a5, t2
	add	s8, a5, s8
	add	t0, a5, t0
	add	s9, a5, s9
	slli	s7, s7, 4
	add	t2, t2, s0
	flw	fs8, 0(t2)
	flw	fs9, 0(s8)
	flw	fs10, 0(t0)
	flw	fs11, 0(s9)
	slli	a7, a7, 2
	andi	a5, s7, -32
	lw	t0, 40(sp)                      # 4-byte Folded Reload
	add	a7, t0, a7
	add	a5, a7, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t3
	#NO_APP
	fsw	ft0, 0(a5)
	fsw	ft2, 8(a5)
	fsw	ft4, 16(a5)
	fsw	ft6, 24(a5)
	fsw	ft1, 64(a5)
	fsw	ft3, 72(a5)
	fsw	ft5, 80(a5)
	fsw	ft7, 88(a5)
	#APP
	.insn r 11, 4, 0, zero, t1, t3
	#NO_APP
	csrr	a1, tmask
	lw	t3, 104(sp)                     # 4-byte Folded Reload
	mv	a7, t3
	lw	s0, 100(sp)                     # 4-byte Folded Reload
	lw	s8, 92(sp)                      # 4-byte Folded Reload
	lui	t4, 4
	j	.LBB0_35
.LBB0_34:                               # %join_stub134
                                        #   in Loop: Header=BB0_35 Depth=2
	vx_join	t0
	sltiu	a5, a7, 496
	addi	a7, a7, 16
	xori	a5, a5, 1
	vx_pred_n	a5, a1
	bnez	a5, .LBB0_14
.LBB0_35:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	t2, a7, 5
	andi	a5, a7, 31
	slt	t0, t2, a2
	slt	t1, a5, a6
	and	t1, t0, t1
	vx_split_n	t0, t1
	beqz	t1, .LBB0_34
# %bb.36:                               #   in Loop: Header=BB0_35 Depth=2
	mul	t1, t2, a6
	slli	t1, t1, 1
	add	t1, s6, t1
	slli	a5, a5, 1
	add	a5, t1, a5
	sh	t4, 0(a5)
	j	.LBB0_34
.LBB0_37:                               # %.loopexit.loopexit
	lw	t1, 20(sp)                      # 4-byte Folded Reload
	lw	s11, 16(sp)                     # 4-byte Folded Reload
	lw	t2, 12(sp)                      # 4-byte Folded Reload
	lw	t5, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_39
.LBB0_38:
	andi	a4, t3, 7
.LBB0_39:                               # %.loopexit
	add	a5, t5, s11
	lw	a7, 120(sp)                     # 4-byte Folded Reload
	mul	a0, a7, t2
	li	a1, 127
	sub	a6, a1, t3
	slli	a1, a4, 2
	slli	a0, a0, 2
	add	a1, a0, a1
	slli	a0, a7, 3
	add	a1, t1, a1
	csrr	a3, tmask
	addi	a5, a5, 1024
	srli	a6, a6, 3
	andi	a6, a6, -2
	add	a6, t2, a6
	addi	a6, a6, 2
	slt	a4, a4, a7
	j	.LBB0_41
.LBB0_40:                               # %join_stub
                                        #   in Loop: Header=BB0_41 Depth=1
	vx_join	a7
	addi	a5, a5, 64
	add	a1, a1, a0
	addi	t2, t2, 2
	xor	a7, t2, a6
	seqz	a7, a7
	vx_pred_n	a7, a3
	bnez	a7, .LBB0_43
.LBB0_41:                               # =>This Inner Loop Header: Depth=1
	slt	a7, t2, a2
	and	t0, a4, a7
	vx_split_n	a7, t0
	beqz	t0, .LBB0_40
# %bb.42:                               #   in Loop: Header=BB0_41 Depth=1
	flw	fa5, 0(a5)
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
