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
	sw	a0, 164(sp)
	lw	t3, 0(a0)
	lw	s5, 8(a0)
	lw	a1, 16(a0)
	lw	a2, 24(a0)
	lw	s10, 32(a0)
	lw	s11, 36(a0)
	lw	s4, 40(a0)
	lw	a0, 44(a0)
	sw	t3, 160(sp)
	sw	s5, 156(sp)
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	sw	a1, 152(sp)
	sw	a2, 84(sp)                      # 4-byte Folded Spill
	sw	a2, 148(sp)
	sw	s10, 144(sp)
	sw	s11, 140(sp)
	sw	s4, 136(sp)
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	sw	a0, 132(sp)
	#APP
	csrr	s1, 3283
	#NO_APP
	li	a6, 511
	slli	a3, s4, 2
	#APP
	csrr	s2, 3295
	#NO_APP
	csrr	a4, tmask
	mv	ra, s1
	addi	a0, s1, 16
	slli	s7, s1, 1
	addi	a2, s1, 48
	srli	a5, s1, 5
	addi	a1, s1, 32
	sub	t1, a6, s1
	srli	a6, a2, 5
	srli	a7, a1, 5
	mul	t2, s4, a5
	srli	t0, a0, 5
	srli	t1, t1, 5
	mul	t4, s4, a6
	mul	t5, s4, a7
	slli	t2, t2, 1
	mul	t6, s4, t0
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
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	slt	t6, s1, s4
	sw	s2, 24(sp)                      # 4-byte Folded Spill
	mv	s0, s2
	j	.LBB0_2
.LBB0_1:                                # %join_stub142
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s2
	sh	s6, 96(s1)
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
	li	s3, 0
	slt	s1, a5, s10
	and	s2, t6, s1
	vx_split_n	s1, s2
	beqz	s2, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	s2, t1, s7
	lh	s3, 0(s2)
.LBB0_4:                                # %join_stub145
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s1
	li	s6, 0
	slt	s2, a0, s4
	add	s1, s0, s7
	slt	s8, t0, s10
	sh	s3, 0(s1)
	and	s8, s2, s8
	vx_split_n	s3, s8
	beqz	s8, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	s6, t5, s7
	lh	s6, 0(s6)
.LBB0_6:                                # %join_stub144
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s3
	li	s3, 0
	sh	s6, 32(s1)
	slt	s6, a7, s10
	and	s8, t6, s6
	vx_split_n	s6, s8
	beqz	s8, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	s3, t2, s7
	lh	s3, 0(s3)
.LBB0_8:                                # %join_stub143
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s6
	li	s6, 0
	sh	s3, 64(s1)
	slt	s3, a6, s10
	and	s3, s2, s3
	vx_split_n	s2, s3
	beqz	s3, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	s3, t4, s7
	lh	s6, 0(s3)
	j	.LBB0_1
.LBB0_10:
	sw	s7, 16(sp)                      # 4-byte Folded Spill
	#APP
	csrr	a6, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	lw	a5, 24(sp)                      # 4-byte Folded Reload
	addi	a3, a5, 1024
	lw	t0, 20(sp)                      # 4-byte Folded Reload
	slli	s7, t0, 2
	li	a4, 127
	sw	a3, 88(sp)                      # 4-byte Folded Spill
	add	a3, a3, s7
	sub	a4, a4, t0
	srli	a4, a4, 4
	slli	a4, a4, 6
	sw	a6, 128(sp)                     # 4-byte Folded Spill
	sw	a7, 124(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	add	a4, a4, s7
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
	lw	a3, 128(sp)                     # 4-byte Folded Reload
	lw	a4, 124(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	andi	s9, t0, 7
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	blez	a3, .LBB0_34
# %bb.13:
	li	t6, 0
	lui	s2, 524288
	lw	t4, 24(sp)                      # 4-byte Folded Reload
	addi	a7, t4, 1536
	addi	s8, t4, 2047
	andi	a3, t0, 12
	sw	a3, 72(sp)                      # 4-byte Folded Spill
	slli	a3, t0, 5
	sw	s7, 8(sp)                       # 4-byte Folded Spill
	andi	t1, s7, 4
	srli	t2, s9, 1
	slli	a4, t0, 6
	slli	t3, s9, 1
	addi	a5, t0, -64
	sw	a5, 68(sp)                      # 4-byte Folded Spill
	srli	a6, t0, 3
	srli	a5, a2, 3
	mul	a2, s4, s11
	slli	s1, s11, 4
	srli	t0, a1, 3
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	add	a1, a1, t4
	srli	t5, a0, 3
	addi	s2, s2, -8
	addi	s8, s8, 1
	andi	a0, a3, 384
	andi	a3, a4, 768
	add	a4, a7, t3
	sw	a5, 64(sp)                      # 4-byte Folded Spill
	mul	a5, s11, a5
	slli	a2, a2, 1
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	sw	a6, 120(sp)                     # 4-byte Folded Spill
	mul	a2, s11, a6
	sw	t0, 60(sp)                      # 4-byte Folded Spill
	mul	a6, s11, t0
	sw	t5, 56(sp)                      # 4-byte Folded Spill
	mul	t5, s11, t5
	lw	t0, 88(sp)                      # 4-byte Folded Reload
	add	a0, t0, a0
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	add	a3, t4, a3
	addi	a0, a4, 128
	addi	t0, a4, 256
	addi	t4, a4, 384
	slli	a5, a5, 1
	slli	a2, a2, 1
	slli	a6, a6, 1
	slli	t5, t5, 1
	addi	a4, a3, 16
	sw	a4, 40(sp)                      # 4-byte Folded Spill
	addi	a4, a3, 32
	sw	a4, 36(sp)                      # 4-byte Folded Spill
	add	a5, s5, a5
	add	s3, s5, a2
	add	s0, s5, a6
	add	a6, s5, t5
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	addi	a2, a3, 48
	sw	a2, 32(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1632
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	sw	s10, 80(sp)                     # 4-byte Folded Spill
	sw	ra, 76(sp)                      # 4-byte Folded Spill
.LBB0_14:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_25 Depth 2
                                        #     Child Loop BB0_27 Depth 2
                                        #     Child Loop BB0_29 Depth 2
                                        #     Child Loop BB0_31 Depth 2
	sw	t6, 116(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	sw	a6, 100(sp)                     # 4-byte Folded Spill
	lw	t5, 28(sp)                      # 4-byte Folded Reload
	lw	t6, 60(sp)                      # 4-byte Folded Reload
	sw	s0, 104(sp)                     # 4-byte Folded Spill
	sw	s3, 108(sp)                     # 4-byte Folded Spill
	lw	s6, 64(sp)                      # 4-byte Folded Reload
	sw	a5, 112(sp)                     # 4-byte Folded Spill
	mv	s10, a5
	lw	ra, 120(sp)                     # 4-byte Folded Reload
	lw	s5, 68(sp)                      # 4-byte Folded Reload
	j	.LBB0_16
.LBB0_15:                               # %join_stub138
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a3
	sh	a4, 0(t5)
	addi	s5, s5, 64
	addi	ra, ra, 8
	add	s10, s10, s1
	addi	s6, s6, 8
	add	s3, s3, s1
	add	s0, s0, s1
	addi	t6, t6, 8
	addi	t5, t5, 128
	add	a6, a6, s1
	addi	a2, a2, 8
	sltiu	a3, s5, 192
	xori	a3, a3, 1
	vx_pred_n	a3, a1
	bnez	a3, .LBB0_24
.LBB0_16:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a3, 0
	slt	a5, s9, s11
	slt	a4, ra, s4
	and	a4, a5, a4
	vx_split_n	s7, a4
	beqz	a4, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=2
	add	a3, s3, t3
	lh	a3, 0(a3)
.LBB0_18:                               # %join_stub141
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	s7
	li	a4, 0
	sh	a3, -96(t5)
	slt	a3, a2, s4
	and	s7, a5, a3
	vx_split_n	a3, s7
	beqz	s7, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_16 Depth=2
	add	a4, a6, t3
	lh	a4, 0(a4)
.LBB0_20:                               # %join_stub140
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a3
	li	a3, 0
	sh	a4, -64(t5)
	slt	a4, t6, s4
	and	s7, a5, a4
	vx_split_n	a4, s7
	beqz	s7, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_16 Depth=2
	add	a3, s0, t3
	lh	a3, 0(a3)
.LBB0_22:                               # %join_stub139
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a4
	li	a4, 0
	sh	a3, -32(t5)
	slt	a3, s6, s4
	and	a5, a5, a3
	vx_split_n	a3, a5
	beqz	a5, .LBB0_15
# %bb.23:                               #   in Loop: Header=BB0_16 Depth=2
	add	a4, s10, t3
	lh	a4, 0(a4)
	j	.LBB0_15
.LBB0_24:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a2
	#NO_APP
	#APP
	csrr	a2, tid
	#NO_APP
	srli	a1, a2, 1
	andi	s3, a2, 1
	sw	a2, 96(sp)                      # 4-byte Folded Spill
	slli	a2, a2, 1
	lw	a3, 72(sp)                      # 4-byte Folded Reload
	add	a3, a1, a3
	addi	a4, s3, 2
	addi	a5, s3, 4
	addi	a6, s3, 6
	andi	t5, a2, 2
	slli	a3, a3, 3
	or	a2, a3, s3
	addi	t6, a3, 16
	or	s0, a3, a4
	or	s5, a3, a5
	or	a3, a3, a6
	slli	a2, a2, 2
	or	a4, t6, a4
	or	a5, t6, a5
	or	a6, t6, a6
	or	t6, t6, s3
	slli	s0, s0, 2
	slli	s5, s5, 2
	slli	a3, a3, 2
	lw	s6, 88(sp)                      # 4-byte Folded Reload
	add	a2, s6, a2
	slli	t6, t6, 2
	add	s0, s6, s0
	slli	a4, a4, 2
	add	s5, s6, s5
	slli	a5, a5, 2
	add	a3, s6, a3
	slli	a6, a6, 2
	add	t6, s6, t6
	add	a4, s6, a4
	add	a5, s6, a5
	add	a6, s6, a6
	flw	ft0, 0(a2)
	flw	ft1, 0(t6)
	flw	ft2, 0(s0)
	flw	ft3, 0(a4)
	flw	ft4, 0(s5)
	flw	ft5, 0(a5)
	flw	ft6, 0(a3)
	flw	ft7, 0(a6)
	slli	a1, a1, 5
	or	a6, a1, t5
	addi	t6, a6, 64
	csrr	a2, tmask
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	mv	a3, ra
.LBB0_25:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a4, a3, s2
	andi	s0, a5, 4
	andi	s5, a5, 3
	or	s0, s0, t2
	or	s5, s5, t1
	slli	s0, s0, 3
	or	s0, s0, s5
	sltiu	s5, a3, 48
	addi	a3, a3, 16
	or	a4, a4, s9
	slli	a4, a4, 1
	add	a4, a7, a4
	lh	a4, 0(a4)
	addi	a5, a5, 2
	slli	s0, s0, 1
	add	s0, s8, s0
	sh	a4, 0(s0)
	vx_pred	s5, a2
	bnez	s5, .LBB0_25
# %bb.26:                               #   in Loop: Header=BB0_14 Depth=1
	slli	a3, a6, 1
	lw	a5, 128(sp)                     # 4-byte Folded Reload
	lw	s5, 124(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a5, s5
	#NO_APP
	slli	t5, t5, 1
	slli	a2, a1, 1
	slli	s0, t6, 1
	lw	a4, 44(sp)                      # 4-byte Folded Reload
	add	a1, a4, t5
	add	a3, a4, a3
	add	a4, a4, s0
	add	a1, a1, a2
	flw	fs8, 0(a1)
	flw	fs9, 8(a3)
	flw	fs10, 0(a4)
	flw	fs11, 8(a4)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, s8, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, s5
	#NO_APP
	addi	a6, a6, 4
	addi	t6, t6, 4
	csrr	a5, tmask
	lw	s5, 120(sp)                     # 4-byte Folded Reload
	mv	s6, ra
	lw	s10, 80(sp)                     # 4-byte Folded Reload
.LBB0_27:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a3, s6, s2
	andi	a4, s5, 4
	andi	s7, s5, 3
	or	a4, a4, t2
	or	s7, s7, t1
	slli	a4, a4, 3
	or	a4, a4, s7
	sltiu	s7, s6, 48
	addi	s6, s6, 16
	slli	a3, a3, 1
	add	a3, a0, a3
	lh	a3, 0(a3)
	addi	s5, s5, 2
	slli	a4, a4, 1
	add	a4, s8, a4
	sh	a3, 0(a4)
	vx_pred	s7, a5
	bnez	s7, .LBB0_27
# %bb.28:                               #   in Loop: Header=BB0_14 Depth=1
	lw	s6, 128(sp)                     # 4-byte Folded Reload
	lw	s7, 124(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	lw	s5, 40(sp)                      # 4-byte Folded Reload
	add	a3, s5, t5
	slli	a6, a6, 1
	add	a4, s5, s0
	slli	t6, t6, 1
	add	a3, a3, a2
	add	a5, s5, a6
	add	s5, s5, t6
	flw	fs8, 0(a3)
	flw	fs9, 0(a5)
	flw	fs10, 0(a4)
	flw	fs11, 0(s5)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	csrr	a5, tmask
	lw	s5, 120(sp)                     # 4-byte Folded Reload
	mv	s6, ra
.LBB0_29:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a3, s6, s2
	andi	a4, s5, 4
	andi	s7, s5, 3
	or	a4, a4, t2
	or	s7, s7, t1
	slli	a4, a4, 3
	or	a4, a4, s7
	sltiu	s7, s6, 48
	addi	s6, s6, 16
	slli	a3, a3, 1
	add	a3, t0, a3
	lh	a3, 0(a3)
	addi	s5, s5, 2
	slli	a4, a4, 1
	add	a4, s8, a4
	sh	a3, 0(a4)
	vx_pred	s7, a5
	bnez	s7, .LBB0_29
# %bb.30:                               #   in Loop: Header=BB0_14 Depth=1
	lw	s6, 128(sp)                     # 4-byte Folded Reload
	lw	s7, 124(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	add	a3, s5, t5
	add	a4, s5, a6
	add	a5, s5, s0
	add	s5, s5, t6
	add	a3, a3, a2
	flw	fs8, 0(a3)
	flw	fs9, 0(a4)
	flw	fs10, 0(a5)
	flw	fs11, 0(s5)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	csrr	a5, tmask
	lw	s5, 120(sp)                     # 4-byte Folded Reload
	mv	s6, ra
.LBB0_31:                               #   Parent Loop BB0_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a3, s6, s2
	andi	a4, s5, 4
	andi	s7, s5, 3
	or	a4, a4, t2
	or	s7, s7, t1
	slli	a4, a4, 3
	or	a4, a4, s7
	sltiu	s7, s6, 48
	addi	s6, s6, 16
	slli	a3, a3, 1
	add	a3, t4, a3
	lh	a3, 0(a3)
	addi	s5, s5, 2
	slli	a4, a4, 1
	add	a4, s8, a4
	sh	a3, 0(a4)
	vx_pred	s7, a5
	bnez	s7, .LBB0_31
# %bb.32:                               #   in Loop: Header=BB0_14 Depth=1
	lw	a4, 128(sp)                     # 4-byte Folded Reload
	lw	a5, 124(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	lw	a3, 32(sp)                      # 4-byte Folded Reload
	add	t5, a3, t5
	add	a6, a3, a6
	add	s0, a3, s0
	add	t6, a3, t6
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	slli	a3, a3, 4
	slli	s3, s3, 2
	add	a2, t5, a2
	flw	fs8, 0(a2)
	flw	fs9, 0(a6)
	flw	fs10, 0(s0)
	flw	fs11, 0(t6)
	lw	t6, 116(sp)                     # 4-byte Folded Reload
	addi	t6, t6, 1
	andi	a3, a3, -32
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	add	s3, a2, s3
	add	a3, s3, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a4, a5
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
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	lw	a5, 112(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	lw	s3, 108(sp)                     # 4-byte Folded Reload
	add	s3, s3, a1
	lw	s0, 104(sp)                     # 4-byte Folded Reload
	add	s0, s0, a1
	lw	a6, 100(sp)                     # 4-byte Folded Reload
	add	a6, a6, a1
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	bne	t6, a1, .LBB0_14
# %bb.33:                               # %.loopexit.preheader.loopexit
	lw	t0, 20(sp)                      # 4-byte Folded Reload
	lw	s7, 8(sp)                       # 4-byte Folded Reload
.LBB0_34:                               # %.loopexit.preheader
	srli	s0, t0, 3
	lw	s1, 24(sp)                      # 4-byte Folded Reload
	lw	a0, 16(sp)                      # 4-byte Folded Reload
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
	slt	a2, a1, s10
	slt	a3, a0, s4
	and	a2, a2, a3
	vx_split_n	s3, a2
	beqz	a2, .LBB0_35
# %bb.37:                               #   in Loop: Header=BB0_36 Depth=1
	mul	a1, a1, s4
	lhu	a2, 0(s1)
	slli	a1, a1, 2
	lw	a3, 84(sp)                      # 4-byte Folded Reload
	add	a1, a3, a1
	slli	a0, a0, 2
	add	s5, a1, a0
	fmv.w.x	fa0, a2
	mv	s6, ra
	call	__extendhfsf2
	mv	ra, s6
	fsw	fa0, 0(s5)
	j	.LBB0_35
.LBB0_38:
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	add	a3, s7, a3
	mul	a0, s11, s0
	li	a1, 127
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	sub	a4, a1, a2
	slli	a1, s9, 2
	slli	a0, a0, 2
	add	a1, a0, a1
	slli	a0, s11, 3
	lw	a2, 12(sp)                      # 4-byte Folded Reload
	add	a1, a2, a1
	csrr	a2, tmask
	addi	a3, a3, 1024
	srli	a4, a4, 3
	andi	a4, a4, -2
	add	a4, s0, a4
	addi	a4, a4, 2
	slt	a5, s9, s11
	j	.LBB0_40
.LBB0_39:                               # %join_stub
                                        #   in Loop: Header=BB0_40 Depth=1
	vx_join	a6
	addi	a3, a3, 64
	add	a1, a1, a0
	addi	s0, s0, 2
	xor	a6, s0, a4
	seqz	a6, a6
	vx_pred_n	a6, a2
	bnez	a6, .LBB0_42
.LBB0_40:                               # =>This Inner Loop Header: Depth=1
	slt	a6, s0, s10
	and	a7, a5, a6
	vx_split_n	a6, a7
	beqz	a7, .LBB0_39
# %bb.41:                               #   in Loop: Header=BB0_40 Depth=1
	flw	fa5, 0(a3)
	fsw	fa5, 0(a1)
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
