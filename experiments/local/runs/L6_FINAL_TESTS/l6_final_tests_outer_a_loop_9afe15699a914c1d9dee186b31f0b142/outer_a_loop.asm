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
	lw	t3, 0(a0)
	lw	s3, 8(a0)
	lw	s10, 16(a0)
	lw	a1, 24(a0)
	lw	s7, 32(a0)
	lw	s4, 36(a0)
	lw	s5, 40(a0)
	lw	a0, 44(a0)
	sw	t3, 152(sp)
	sw	s3, 148(sp)
	sw	s10, 144(sp)
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	sw	a1, 140(sp)
	sw	s7, 136(sp)
	sw	s4, 132(sp)
	sw	s5, 128(sp)
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	sw	a0, 124(sp)
	#APP
	csrr	s1, 3283
	#NO_APP
	li	a6, 511
	slli	a3, s5, 2
	#APP
	csrr	s2, 3295
	#NO_APP
	csrr	a4, tmask
	mv	ra, s1
	addi	a0, s1, 16
	slli	s11, s1, 1
	addi	a2, s1, 48
	srli	a5, s1, 5
	addi	a1, s1, 32
	sub	t1, a6, s1
	srli	a6, a2, 5
	srli	a7, a1, 5
	mul	t2, s5, a5
	srli	t0, a0, 5
	srli	t1, t1, 5
	mul	t4, s5, a6
	mul	t5, s5, a7
	slli	t2, t2, 1
	mul	t6, s5, t0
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
	sw	s1, 16(sp)                      # 4-byte Folded Spill
	slt	t6, s1, s5
	sw	s2, 20(sp)                      # 4-byte Folded Spill
	mv	s0, s2
	j	.LBB0_2
.LBB0_1:                                # %join_stub142
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s2
	sh	s8, 96(s1)
	add	t4, t4, a3
	addi	a6, a6, 2
	addi	a5, a5, 2
	add	t2, t2, a3
	addi	a7, a7, 2
	add	t1, t1, a3
	add	t5, t5, a3
	addi	t0, t0, 2
	addi	s0, s0, 128
	xor	s1, a6, t3
	seqz	s1, s1
	vx_pred_n	s1, a4
	bnez	s1, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	s6, 0
	slt	s1, a5, s7
	and	s2, t6, s1
	vx_split_n	s1, s2
	beqz	s2, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	s2, t1, s11
	lh	s6, 0(s2)
.LBB0_4:                                # %join_stub145
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s1
	li	s8, 0
	slt	s2, a0, s5
	add	s1, s0, s11
	slt	s9, t0, s7
	sh	s6, 0(s1)
	and	s9, s2, s9
	vx_split_n	s6, s9
	beqz	s9, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	s8, t5, s11
	lh	s8, 0(s8)
.LBB0_6:                                # %join_stub144
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s6
	li	s6, 0
	sh	s8, 32(s1)
	slt	s8, a7, s7
	and	s9, t6, s8
	vx_split_n	s8, s9
	beqz	s9, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	s6, t2, s11
	lh	s6, 0(s6)
.LBB0_8:                                # %join_stub143
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s8
	li	s8, 0
	sh	s6, 64(s1)
	slt	s6, a6, s7
	and	s6, s2, s6
	vx_split_n	s2, s6
	beqz	s6, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	s6, t4, s11
	lh	s8, 0(s6)
	j	.LBB0_1
.LBB0_10:
	sw	s11, 12(sp)                     # 4-byte Folded Spill
	#APP
	csrr	s9, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	lw	a5, 20(sp)                      # 4-byte Folded Reload
	addi	a3, a5, 1024
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	slli	a7, t2, 2
	li	a4, 127
	sw	a3, 84(sp)                      # 4-byte Folded Spill
	add	a3, a3, a7
	sub	a4, a4, t2
	srli	a4, a4, 4
	slli	a4, a4, 6
	sw	a6, 120(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, s9, a6
	#NO_APP
	sw	a7, 8(sp)                       # 4-byte Folded Spill
	add	a4, a4, a7
	add	a4, a4, a5
	addi	a4, a4, 1088
	csrr	a5, tmask
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	a6, a3, a4
	seqz	a6, a6
	vx_pred_n	a6, a5
	beqz	a6, .LBB0_11
# %bb.12:
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s9, a3
	#NO_APP
	andi	s11, t2, 7
	lw	a3, 88(sp)                      # 4-byte Folded Reload
	blez	a3, .LBB0_34
# %bb.13:
	sw	s10, 0(sp)                      # 4-byte Folded Spill
	sw	s7, 4(sp)                       # 4-byte Folded Spill
	li	t6, 0
	lui	s1, 524288
	lw	a6, 20(sp)                      # 4-byte Folded Reload
	addi	a5, a6, 1536
	addi	s10, a6, 2047
	andi	a3, t2, 12
	sw	a3, 68(sp)                      # 4-byte Folded Spill
	slli	a3, t2, 5
	lw	a4, 8(sp)                       # 4-byte Folded Reload
	andi	a7, a4, 4
	srli	t0, s11, 1
	slli	a4, t2, 6
	slli	t1, s11, 1
	addi	t3, t2, -64
	sw	t3, 64(sp)                      # 4-byte Folded Spill
	srli	t2, t2, 3
	srli	t3, a2, 3
	mul	a2, s5, s4
	slli	s2, s4, 4
	srli	t4, a1, 3
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	add	a1, a1, a6
	srli	t5, a0, 3
	addi	s1, s1, -8
	addi	s10, s10, 1
	andi	a0, a3, 384
	andi	a3, a4, 768
	add	a4, a5, t1
	sw	t3, 60(sp)                      # 4-byte Folded Spill
	mul	t3, s4, t3
	slli	a2, a2, 1
	sw	a2, 48(sp)                      # 4-byte Folded Spill
	sw	t2, 116(sp)                     # 4-byte Folded Spill
	mul	a2, s4, t2
	sw	t4, 56(sp)                      # 4-byte Folded Spill
	mul	t4, s4, t4
	sw	t5, 52(sp)                      # 4-byte Folded Spill
	mul	t5, s4, t5
	lw	t2, 84(sp)                      # 4-byte Folded Reload
	add	a0, t2, a0
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	add	a3, a6, a3
	addi	a0, a4, 128
	addi	a6, a4, 256
	addi	t2, a4, 384
	slli	t3, t3, 1
	slli	a2, a2, 1
	slli	t4, t4, 1
	slli	t5, t5, 1
	addi	a4, a3, 16
	sw	a4, 36(sp)                      # 4-byte Folded Spill
	addi	a4, a3, 32
	sw	a4, 32(sp)                      # 4-byte Folded Spill
	add	s7, s3, t3
	add	s6, s3, a2
	add	s0, s3, t4
	add	a4, s3, t5
	sw	a3, 40(sp)                      # 4-byte Folded Spill
	addi	a2, a3, 48
	sw	a2, 28(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1632
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	s9, 72(sp)                      # 4-byte Folded Spill
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_25 Depth 2
                                        #     Child Loop BB0_27 Depth 2
                                        #     Child Loop BB0_29 Depth 2
                                        #     Child Loop BB0_31 Depth 2
	sw	t6, 112(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	sw	a4, 96(sp)                      # 4-byte Folded Spill
	lw	t3, 24(sp)                      # 4-byte Folded Reload
	lw	t4, 56(sp)                      # 4-byte Folded Reload
	sw	s0, 100(sp)                     # 4-byte Folded Spill
	sw	s6, 104(sp)                     # 4-byte Folded Spill
	mv	s3, s6
	lw	s6, 60(sp)                      # 4-byte Folded Reload
	sw	s7, 108(sp)                     # 4-byte Folded Spill
	mv	t5, s7
	lw	ra, 116(sp)                     # 4-byte Folded Reload
	lw	t6, 64(sp)                      # 4-byte Folded Reload
	j	.LBB0_16
.LBB0_15:                               # %join_stub138
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a3
	sh	s9, 0(t3)
	addi	t6, t6, 64
	addi	ra, ra, 8
	add	t5, t5, s2
	addi	s6, s6, 8
	add	s3, s3, s2
	add	s0, s0, s2
	addi	t4, t4, 8
	addi	t3, t3, 128
	add	a4, a4, s2
	addi	a2, a2, 8
	sltiu	a3, t6, 192
	xori	a3, a3, 1
	vx_pred_n	a3, a1
	bnez	a3, .LBB0_24
.LBB0_16:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s8, 0
	slt	a3, s11, s4
	slt	s9, ra, s5
	and	s7, a3, s9
	vx_split_n	s9, s7
	beqz	s7, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=2
	add	s7, s3, t1
	lh	s8, 0(s7)
.LBB0_18:                               # %join_stub141
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s9
	li	s9, 0
	sh	s8, -96(t3)
	slt	s7, a2, s5
	and	s7, a3, s7
	vx_split_n	s8, s7
	beqz	s7, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_16 Depth=2
	add	s7, a4, t1
	lh	s9, 0(s7)
.LBB0_20:                               # %join_stub140
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s8
	li	s8, 0
	sh	s9, -64(t3)
	slt	s7, t4, s5
	and	s7, a3, s7
	vx_split_n	s9, s7
	beqz	s7, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_16 Depth=2
	add	s7, s0, t1
	lh	s8, 0(s7)
.LBB0_22:                               # %join_stub139
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s9
	li	s9, 0
	sh	s8, -32(t3)
	slt	s7, s6, s5
	and	s7, a3, s7
	vx_split_n	a3, s7
	beqz	s7, .LBB0_15
# %bb.23:                               #   in Loop: Header=BB0_16 Depth=2
	add	s7, t5, t1
	lh	s9, 0(s7)
	j	.LBB0_15
.LBB0_24:                               #   in Loop: Header=BB0_14 Depth=1
	lw	s9, 72(sp)                      # 4-byte Folded Reload
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s9, a1
	#NO_APP
	#APP
	csrr	a2, tid
	#NO_APP
	srli	a1, a2, 1
	andi	s3, a2, 1
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	slli	a2, a2, 1
	lw	a3, 68(sp)                      # 4-byte Folded Reload
	add	a3, a1, a3
	addi	a4, s3, 2
	addi	t4, s3, 4
	addi	t5, s3, 6
	andi	t3, a2, 2
	slli	a3, a3, 3
	or	a2, a3, s3
	addi	t6, a3, 16
	or	s0, a3, a4
	or	s6, a3, t4
	or	a3, a3, t5
	slli	a2, a2, 2
	or	a4, t6, a4
	or	t4, t6, t4
	or	t5, t6, t5
	or	t6, t6, s3
	slli	s0, s0, 2
	slli	s6, s6, 2
	slli	a3, a3, 2
	lw	s7, 84(sp)                      # 4-byte Folded Reload
	add	a2, s7, a2
	slli	t6, t6, 2
	add	s0, s7, s0
	slli	a4, a4, 2
	add	s6, s7, s6
	slli	t4, t4, 2
	add	a3, s7, a3
	slli	t5, t5, 2
	add	t6, s7, t6
	add	a4, s7, a4
	add	t4, s7, t4
	add	t5, s7, t5
	flw	ft0, 0(a2)
	flw	ft1, 0(t6)
	flw	ft2, 0(s0)
	flw	ft3, 0(a4)
	flw	ft4, 0(s6)
	flw	ft5, 0(t4)
	flw	ft6, 0(a3)
	flw	ft7, 0(t5)
	slli	a1, a1, 5
	or	a4, a1, t3
	addi	t4, a4, 64
	csrr	a2, tmask
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	mv	t5, ra
.LBB0_25:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	t6, t5, s1
	andi	s0, a3, 4
	andi	s6, a3, 3
	or	s0, s0, t0
	or	s6, s6, a7
	slli	s0, s0, 3
	or	s0, s0, s6
	sltiu	s6, t5, 48
	addi	t5, t5, 16
	or	t6, t6, s11
	slli	t6, t6, 1
	add	t6, a5, t6
	lh	t6, 0(t6)
	addi	a3, a3, 2
	slli	s0, s0, 1
	add	s0, s10, s0
	sh	t6, 0(s0)
	vx_pred	s6, a2
	bnez	s6, .LBB0_25
# %bb.26:                               #   in Loop: Header=BB0_14 Depth=1
	slli	a3, a4, 1
	lw	t6, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s9, t6
	#NO_APP
	slli	t3, t3, 1
	slli	a2, a1, 1
	slli	s0, t4, 1
	lw	t5, 40(sp)                      # 4-byte Folded Reload
	add	a1, t5, t3
	add	a3, t5, a3
	add	t5, t5, s0
	add	a1, a1, a2
	flw	fs8, 0(a1)
	flw	fs9, 8(a3)
	flw	fs10, 0(t5)
	flw	fs11, 8(t5)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, s10, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, t6
	#NO_APP
	addi	a4, a4, 4
	addi	t4, t4, 4
	csrr	a3, tmask
	lw	t5, 116(sp)                     # 4-byte Folded Reload
	mv	t6, ra
.LBB0_27:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	s6, t6, s1
	andi	s7, t5, 4
	andi	s8, t5, 3
	or	s7, s7, t0
	or	s8, s8, a7
	slli	s7, s7, 3
	or	s7, s7, s8
	sltiu	s8, t6, 48
	addi	t6, t6, 16
	slli	s6, s6, 1
	add	s6, a0, s6
	lh	s6, 0(s6)
	addi	t5, t5, 2
	slli	s7, s7, 1
	add	s7, s10, s7
	sh	s6, 0(s7)
	vx_pred	s8, a3
	bnez	s8, .LBB0_27
# %bb.28:                               #   in Loop: Header=BB0_14 Depth=1
	lw	s7, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s9, s7
	#NO_APP
	lw	s6, 36(sp)                      # 4-byte Folded Reload
	add	a3, s6, t3
	slli	a4, a4, 1
	add	t5, s6, s0
	slli	t4, t4, 1
	add	a3, a3, a2
	add	t6, s6, a4
	add	s6, s6, t4
	flw	fs8, 0(a3)
	flw	fs9, 0(t6)
	flw	fs10, 0(t5)
	flw	fs11, 0(s6)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, s7
	#NO_APP
	csrr	a3, tmask
	lw	t5, 116(sp)                     # 4-byte Folded Reload
	mv	t6, ra
.LBB0_29:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	s6, t6, s1
	andi	s7, t5, 4
	andi	s8, t5, 3
	or	s7, s7, t0
	or	s8, s8, a7
	slli	s7, s7, 3
	or	s7, s7, s8
	sltiu	s8, t6, 48
	addi	t6, t6, 16
	slli	s6, s6, 1
	add	s6, a6, s6
	lh	s6, 0(s6)
	addi	t5, t5, 2
	slli	s7, s7, 1
	add	s7, s10, s7
	sh	s6, 0(s7)
	vx_pred	s8, a3
	bnez	s8, .LBB0_29
# %bb.30:                               #   in Loop: Header=BB0_14 Depth=1
	lw	s7, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s9, s7
	#NO_APP
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	add	a3, s6, t3
	add	t5, s6, a4
	add	t6, s6, s0
	add	s6, s6, t4
	add	a3, a3, a2
	flw	fs8, 0(a3)
	flw	fs9, 0(t5)
	flw	fs10, 0(t6)
	flw	fs11, 0(s6)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, s7
	#NO_APP
	csrr	a3, tmask
	lw	t5, 116(sp)                     # 4-byte Folded Reload
	mv	t6, ra
.LBB0_31:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	s6, t6, s1
	andi	s7, t5, 4
	andi	s8, t5, 3
	or	s7, s7, t0
	or	s8, s8, a7
	slli	s7, s7, 3
	or	s7, s7, s8
	sltiu	s8, t6, 48
	addi	t6, t6, 16
	slli	s6, s6, 1
	add	s6, t2, s6
	lh	s6, 0(s6)
	addi	t5, t5, 2
	slli	s7, s7, 1
	add	s7, s10, s7
	sh	s6, 0(s7)
	vx_pred	s8, a3
	bnez	s8, .LBB0_31
# %bb.32:                               #   in Loop: Header=BB0_14 Depth=1
	lw	t5, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s9, t5
	#NO_APP
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	add	t3, a3, t3
	add	a4, a3, a4
	add	s0, a3, s0
	add	t4, a3, t4
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	slli	a3, a3, 4
	slli	s3, s3, 2
	add	a2, t3, a2
	flw	fs8, 0(a2)
	flw	fs9, 0(a4)
	flw	fs10, 0(s0)
	flw	fs11, 0(t4)
	lw	t6, 112(sp)                     # 4-byte Folded Reload
	addi	t6, t6, 1
	andi	a3, a3, -32
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	add	s3, a2, s3
	add	a3, s3, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, t5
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
	.insn r 11, 4, 0, zero, s9, t5
	#NO_APP
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	lw	s7, 108(sp)                     # 4-byte Folded Reload
	add	s7, s7, a1
	lw	s6, 104(sp)                     # 4-byte Folded Reload
	add	s6, s6, a1
	lw	s0, 100(sp)                     # 4-byte Folded Reload
	add	s0, s0, a1
	lw	a4, 96(sp)                      # 4-byte Folded Reload
	add	a4, a4, a1
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	bne	t6, a1, .LBB0_14
# %bb.33:                               # %.loopexit.preheader.loopexit
	lw	s7, 4(sp)                       # 4-byte Folded Reload
	lw	s10, 0(sp)                      # 4-byte Folded Reload
	lw	t2, 16(sp)                      # 4-byte Folded Reload
.LBB0_34:                               # %.loopexit.preheader
	srli	s0, t2, 3
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	add	s1, s1, a0
	csrr	s2, tmask
	j	.LBB0_36
.LBB0_35:                               # %join_stub137
                                        #   in Loop: Header=BB0_36 Depth=1
	vx_join	s3
	sltiu	a0, ra, 496
	addi	ra, ra, 16
	addi	s1, s1, 32
	xori	a0, a0, 1
	vx_pred_n	a0, s2
	bnez	a0, .LBB0_38
.LBB0_36:                               # %.loopexit
                                        # =>This Inner Loop Header: Depth=1
	srli	a1, ra, 5
	andi	a0, ra, 31
	slt	a2, a1, s7
	slt	a3, a0, s5
	and	a2, a2, a3
	vx_split_n	s3, a2
	beqz	a2, .LBB0_35
# %bb.37:                               #   in Loop: Header=BB0_36 Depth=1
	mul	a1, a1, s5
	lhu	a2, 0(s1)
	slli	a1, a1, 2
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	add	a1, a3, a1
	slli	a0, a0, 2
	add	s6, a1, a0
	fmv.w.x	fa0, a2
	mv	s8, ra
	call	__extendhfsf2
	mv	ra, s8
	fsw	fa0, 0(s6)
	j	.LBB0_35
.LBB0_38:
	lw	a0, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s9, a0
	#NO_APP
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	lw	a0, 8(sp)                       # 4-byte Folded Reload
	add	a2, a0, a2
	mul	a1, s4, s0
	slli	a3, s11, 2
	li	a0, 127
	lw	a4, 16(sp)                      # 4-byte Folded Reload
	sub	a4, a0, a4
	slli	a0, s4, 3
	slli	a1, a1, 2
	add	a3, a1, a3
	csrr	a1, tmask
	addi	a2, a2, 1024
	srli	a4, a4, 3
	add	a3, s10, a3
	andi	a4, a4, -2
	add	a4, s0, a4
	addi	a4, a4, 2
	slt	a5, s11, s4
	j	.LBB0_40
.LBB0_39:                               # %join_stub
                                        #   in Loop: Header=BB0_40 Depth=1
	vx_join	a6
	addi	a2, a2, 64
	add	a3, a3, a0
	addi	s0, s0, 2
	xor	a6, s0, a4
	seqz	a6, a6
	vx_pred_n	a6, a1
	bnez	a6, .LBB0_42
.LBB0_40:                               # =>This Inner Loop Header: Depth=1
	slt	a6, s0, s7
	and	a7, a5, a6
	vx_split_n	a6, a7
	beqz	a7, .LBB0_39
# %bb.41:                               #   in Loop: Header=BB0_40 Depth=1
	flw	fa5, 0(a2)
	fsw	fa5, 0(a3)
	j	.LBB0_39
.LBB0_42:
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
