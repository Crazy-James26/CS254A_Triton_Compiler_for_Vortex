	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -240
	sw	ra, 236(sp)                     # 4-byte Folded Spill
	sw	a0, 188(sp)
	lw	s10, 0(a0)
	lw	t4, 8(a0)
	lw	t2, 16(a0)
	lw	a2, 24(a0)
	lw	s6, 28(a0)
	lw	t0, 32(a0)
	sw	s10, 184(sp)
	sw	t4, 180(sp)
	sw	t2, 176(sp)
	sw	a2, 172(sp)
	sw	s6, 168(sp)
	sw	t0, 164(sp)
	#APP
	csrr	a3, 3286
	#NO_APP
	sw	a3, 160(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 156(sp)
	#APP
	csrr	s3, 3283
	#NO_APP
	#APP
	csrr	a6, 3295
	#NO_APP
	li	a4, 127
	slli	s5, s3, 2
	sub	a5, a4, s3
	add	a4, a6, s5
	srli	a5, a5, 4
	sw	a6, 84(sp)                      # 4-byte Folded Spill
	add	a6, s5, a6
	slli	a5, a5, 6
	add	a5, a5, a6
	addi	a5, a5, 64
	csrr	a6, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	addi	a4, a4, 64
	xor	a7, a4, a5
	seqz	a7, a7
	vx_pred_n	a7, a6
	beqz	a7, .LBB0_1
# %bb.2:
	#APP
	csrr	a4, 3280
	#NO_APP
	#APP
	csrr	a5, 3282
	#NO_APP
	addi	a1, t0, 15
	sw	a5, 136(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	li	a5, 15
	slli	a6, a0, 3
	andi	s1, s3, 7
	srli	t1, s3, 3
	bge	a5, a1, .LBB0_25
# %bb.3:
	sw	t2, 12(sp)                      # 4-byte Folded Spill
	li	s11, 0
	srai	a5, a1, 31
	lw	t2, 84(sp)                      # 4-byte Folded Reload
	addi	a7, t2, 512
	sw	a7, 80(sp)                      # 4-byte Folded Spill
	slli	s9, a3, 4
	addi	s0, t2, 1024
	andi	a3, s3, 12
	sw	a3, 64(sp)                      # 4-byte Folded Spill
	slli	a3, s3, 5
	sw	a3, 152(sp)                     # 4-byte Folded Spill
	or	s7, s1, a6
	srli	s2, s1, 1
	addi	a6, t2, 1152
	sw	a6, 60(sp)                      # 4-byte Folded Spill
	addi	a3, s3, 48
	srli	a7, s3, 4
	addi	t2, s3, 32
	addi	t3, s3, 16
	slli	a6, a0, 4
	mv	a0, t4
	mul	t4, s6, t1
	srli	a5, a5, 28
	srli	t5, a3, 4
	add	a7, a7, s9
	sw	a4, 108(sp)                     # 4-byte Folded Spill
	srli	s8, t2, 4
	srli	t6, t3, 4
	srli	s4, a3, 3
	srli	ra, t2, 3
	srli	a4, t3, 3
	slli	t4, t4, 1
	add	a1, a1, a5
	sw	a1, 148(sp)                     # 4-byte Folded Spill
	add	t5, t5, s9
	add	s8, s8, s9
	sw	a7, 56(sp)                      # 4-byte Folded Spill
	mul	a5, t0, a7
	sw	s9, 4(sp)                       # 4-byte Folded Spill
	add	s9, t6, s9
	mul	a1, s6, s4
	mul	a7, s6, ra
	mul	t2, s6, a4
	add	t4, t4, a6
	sw	t5, 48(sp)                      # 4-byte Folded Spill
	mul	t3, t0, t5
	sw	s8, 44(sp)                      # 4-byte Folded Spill
	mul	t5, t0, s8
	slli	a5, a5, 1
	slli	a1, a1, 1
	slli	a7, a7, 1
	slli	t2, t2, 1
	add	a3, a1, a6
	add	t6, a7, a6
	add	s8, t2, a6
	sw	s9, 40(sp)                      # 4-byte Folded Spill
	mul	a7, t0, s9
	slli	t3, t3, 1
	slli	t5, t5, 1
	add	a5, s10, a5
	slli	a7, a7, 1
	add	t2, s10, t3
	add	t5, s10, t5
	add	a7, s10, a7
	sw	a7, 112(sp)                     # 4-byte Folded Spill
	addi	a7, t1, 2
	slli	s1, s1, 1
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	andi	a1, a1, 384
	add	t4, a0, t4
	sw	t4, 132(sp)                     # 4-byte Folded Spill
	add	a6, a0, a3
	sw	a6, 128(sp)                     # 4-byte Folded Spill
	add	t6, a0, t6
	sw	t6, 124(sp)                     # 4-byte Folded Spill
	add	a0, a0, s8
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	add	a0, a0, a1
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	add	a1, a0, a1
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	srai	a3, a3, 4
	sw	a3, 28(sp)                      # 4-byte Folded Spill
	addi	a0, s3, -64
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	slli	t3, s3, 1
	slli	s9, t0, 3
	sw	s5, 8(sp)                       # 4-byte Folded Spill
	addi	a0, s5, 192
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	slli	a0, s6, 5
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 16
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	slli	a3, s6, 4
	mv	s10, t1
	sw	a4, 140(sp)                     # 4-byte Folded Spill
	sw	a4, 152(sp)                     # 4-byte Folded Spill
	sw	ra, 144(sp)                     # 4-byte Folded Spill
	sw	ra, 148(sp)                     # 4-byte Folded Spill
	sw	s4, 52(sp)                      # 4-byte Folded Spill
	mv	s5, s4
	lw	s4, 112(sp)                     # 4-byte Folded Reload
	sw	s6, 76(sp)                      # 4-byte Folded Spill
	sw	s3, 72(sp)                      # 4-byte Folded Spill
	sw	s7, 68(sp)                      # 4-byte Folded Spill
	j	.LBB0_5
.LBB0_4:                                #   in Loop: Header=BB0_5 Depth=1
	lw	s8, 108(sp)                     # 4-byte Folded Reload
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s8, a0
	#NO_APP
	#APP
	csrr	s11, tid
	#NO_APP
	srli	t6, s11, 1
	andi	ra, s11, 1
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	add	a0, t6, a0
	addi	a1, ra, 2
	addi	a4, ra, 4
	addi	a5, ra, 6
	slli	a0, a0, 3
	or	a6, a0, ra
	addi	t2, a0, 16
	or	t4, a0, a1
	slli	a6, a6, 2
	lw	s4, 84(sp)                      # 4-byte Folded Reload
	add	a6, s4, a6
	flw	ft0, 0(a6)
	or	a6, a0, a4
	or	a0, a0, a5
	or	t5, t2, a1
	or	a4, t2, a4
	or	a5, t2, a5
	or	a1, t2, ra
	slli	a1, a1, 2
	add	a1, s4, a1
	flw	ft1, 0(a1)
	slli	t4, t4, 2
	add	t4, s4, t4
	flw	ft2, 0(t4)
	slli	a1, s11, 2
	andi	a1, a1, 4
	slli	t6, t6, 5
	slli	t5, t5, 2
	add	t5, s4, t5
	flw	ft3, 0(t5)
	or	t2, t6, a1
	slli	a6, a6, 2
	add	a6, s4, a6
	flw	ft4, 0(a6)
	lw	s10, 32(sp)                     # 4-byte Folded Reload
	add	a6, s10, a1
	add	s3, a6, t6
	slli	a4, a4, 2
	add	a4, s4, a4
	flw	ft5, 0(a4)
	addi	a6, t2, 8
	slli	a0, a0, 2
	add	a0, s4, a0
	flw	ft6, 0(a0)
	addi	t4, t2, 64
	addi	t5, t2, 72
	slli	a5, a5, 2
	add	a5, s4, a5
	flw	ft7, 0(a5)
	#APP
	csrr	a4, ng
	#NO_APP
	flw	fs8, 0(s3)
	add	a0, s10, a6
	flw	fs9, 0(a0)
	add	a0, s10, t4
	flw	fs10, 0(a0)
	add	a0, s10, t5
	lw	s10, 116(sp)                    # 4-byte Folded Reload
	flw	fs11, 0(a0)
	lw	a5, 16(sp)                      # 4-byte Folded Reload
	add	a0, a5, a1
	sub	a1, s0, a4
	add	a0, a0, t6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	t2, 136(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s8, t2
	#NO_APP
	flw	fs8, 0(a0)
	add	a6, a5, a6
	flw	fs9, 0(a6)
	add	t4, a5, t4
	flw	fs10, 0(t4)
	add	t5, a5, t5
	flw	fs11, 0(t5)
	slli	s11, s11, 4
	andi	a0, s11, -32
	slli	ra, ra, 2
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a4
	add	a0, a0, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	mv	a4, t2
	#APP
	.insn r 11, 4, 0, zero, s8, t2
	#NO_APP
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	lw	s11, 100(sp)                    # 4-byte Folded Reload
	addi	s11, s11, 1
	lw	t2, 92(sp)                      # 4-byte Folded Reload
	addi	t2, t2, 32
	lw	t5, 88(sp)                      # 4-byte Folded Reload
	addi	t5, t5, 32
	lw	a5, 96(sp)                      # 4-byte Folded Reload
	addi	a5, a5, 32
	lw	s4, 112(sp)                     # 4-byte Folded Reload
	addi	s4, s4, 32
	lw	a0, 128(sp)                     # 4-byte Folded Reload
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	add	a0, a0, a1
	sw	a0, 128(sp)                     # 4-byte Folded Spill
	addi	s5, s5, 16
	lw	a0, 124(sp)                     # 4-byte Folded Reload
	add	a0, a0, a1
	sw	a0, 124(sp)                     # 4-byte Folded Spill
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 16
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, s8, a4
	#NO_APP
	lw	a0, 120(sp)                     # 4-byte Folded Reload
	add	a0, a0, a1
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 16
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	lw	a0, 132(sp)                     # 4-byte Folded Reload
	add	a0, a0, a1
	sw	a0, 132(sp)                     # 4-byte Folded Spill
	addi	s10, s10, 16
	lw	s3, 72(sp)                      # 4-byte Folded Reload
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	beq	s11, a0, .LBB0_26
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_17 Depth 2
	sw	s10, 116(sp)                    # 4-byte Folded Spill
	sw	s11, 100(sp)                    # 4-byte Folded Spill
	slli	a0, s11, 4
	or	a1, a0, s3
	csrr	t4, tmask
	lw	t6, 80(sp)                      # 4-byte Folded Reload
	lw	s3, 40(sp)                      # 4-byte Folded Reload
	sw	s4, 112(sp)                     # 4-byte Folded Spill
	sw	a5, 96(sp)                      # 4-byte Folded Spill
	mv	s8, a5
	lw	s11, 44(sp)                     # 4-byte Folded Reload
	sw	t5, 88(sp)                      # 4-byte Folded Spill
	mv	ra, t5
	lw	a4, 56(sp)                      # 4-byte Folded Reload
	lw	s10, 48(sp)                     # 4-byte Folded Reload
	sw	t2, 92(sp)                      # 4-byte Folded Spill
	mv	a6, t2
	lw	t5, 104(sp)                     # 4-byte Folded Reload
	j	.LBB0_7
.LBB0_6:                                # %join_stub120
                                        #   in Loop: Header=BB0_7 Depth=2
	vx_join	a5
	sh	s7, 96(a0)
	addi	t5, t5, 64
	add	a6, a6, s9
	addi	s10, s10, 4
	addi	a4, a4, 4
	add	ra, ra, s9
	addi	s11, s11, 4
	add	s8, s8, s9
	add	s4, s4, s9
	addi	s3, s3, 4
	addi	t6, t6, 128
	sltiu	a0, t5, 192
	xori	a0, a0, 1
	vx_pred_n	a0, t4
	bnez	a0, .LBB0_15
.LBB0_7:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t2, 0
	slt	a5, a1, t0
	slt	a0, a4, a2
	and	s7, a5, a0
	vx_split_n	a0, s7
	beqz	s7, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=2
	add	t2, s8, t3
	lh	t2, 0(t2)
.LBB0_9:                                # %join_stub123
                                        #   in Loop: Header=BB0_7 Depth=2
	vx_join	a0
	li	s7, 0
	add	a0, t6, t3
	slt	s6, s3, a2
	sh	t2, 0(a0)
	and	s6, a5, s6
	vx_split_n	t2, s6
	beqz	s6, .LBB0_11
# %bb.10:                               #   in Loop: Header=BB0_7 Depth=2
	add	s6, s4, t3
	lh	s7, 0(s6)
.LBB0_11:                               # %join_stub122
                                        #   in Loop: Header=BB0_7 Depth=2
	vx_join	t2
	li	t2, 0
	sh	s7, 32(a0)
	slt	s6, s11, a2
	and	s6, a5, s6
	vx_split_n	s7, s6
	beqz	s6, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_7 Depth=2
	add	t2, ra, t3
	lh	t2, 0(t2)
.LBB0_13:                               # %join_stub121
                                        #   in Loop: Header=BB0_7 Depth=2
	vx_join	s7
	li	s7, 0
	sh	t2, 64(a0)
	slt	t2, s10, a2
	and	t2, a5, t2
	vx_split_n	a5, t2
	beqz	t2, .LBB0_6
# %bb.14:                               #   in Loop: Header=BB0_7 Depth=2
	add	t2, a6, t3
	lh	s7, 0(t2)
	j	.LBB0_6
.LBB0_15:                               #   in Loop: Header=BB0_5 Depth=1
	li	a1, 0
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	lw	a4, 108(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a4, a0
	#NO_APP
	csrr	s11, tmask
	lw	ra, 132(sp)                     # 4-byte Folded Reload
	lw	s8, 120(sp)                     # 4-byte Folded Reload
	lw	s4, 124(sp)                     # 4-byte Folded Reload
	lw	t6, 128(sp)                     # 4-byte Folded Reload
	lw	s3, 24(sp)                      # 4-byte Folded Reload
	lw	t4, 104(sp)                     # 4-byte Folded Reload
	lw	s6, 76(sp)                      # 4-byte Folded Reload
	lw	s7, 68(sp)                      # 4-byte Folded Reload
	lw	t5, 52(sp)                      # 4-byte Folded Reload
	lw	s10, 116(sp)                    # 4-byte Folded Reload
	j	.LBB0_17
.LBB0_16:                               # %join_stub116
                                        #   in Loop: Header=BB0_17 Depth=2
	add	a4, t5, a1
	vx_join	a0
	andi	a4, a4, 12
	andi	a0, s3, 4
	or	a4, a4, s2
	or	a0, a0, a7
	slli	a4, a4, 3
	or	a0, a4, a0
	addi	a4, t4, 64
	addi	s3, s3, 256
	addi	a1, a1, 8
	add	t6, t6, a3
	add	s4, s4, a3
	add	s8, s8, a3
	add	ra, ra, a3
	sltu	a5, a4, t4
	xori	a5, a5, 1
	slli	a0, a0, 1
	add	a0, s0, a0
	sh	a6, 0(a0)
	vx_pred_n	a5, s11
	mv	t4, a4
	bnez	a5, .LBB0_4
.LBB0_17:                               #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a0, 0
	slt	a4, s7, s6
	add	a5, s10, a1
	slt	a5, a5, t0
	and	a6, a4, a5
	vx_split_n	a5, a6
	beqz	a6, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=2
	add	a0, ra, s1
	lh	a0, 0(a0)
.LBB0_19:                               # %join_stub119
                                        #   in Loop: Header=BB0_17 Depth=2
	add	a6, t1, a1
	vx_join	a5
	li	a5, 0
	andi	a6, a6, 12
	addi	t2, s3, -192
	or	a6, a6, s2
	andi	t2, t2, 4
	slli	a6, a6, 3
	or	t2, t2, t1
	or	a6, a6, t2
	slli	a6, a6, 1
	add	a6, s0, a6
	sh	a0, 0(a6)
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	add	a0, a0, a1
	slt	a0, a0, t0
	and	a6, a4, a0
	vx_split_n	a0, a6
	beqz	a6, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_17 Depth=2
	add	a5, s8, s1
	lh	a5, 0(a5)
.LBB0_21:                               # %join_stub118
                                        #   in Loop: Header=BB0_17 Depth=2
	lw	a6, 140(sp)                     # 4-byte Folded Reload
	add	a6, a6, a1
	vx_join	a0
	li	a0, 0
	andi	a6, a6, 12
	addi	t2, s3, -128
	or	a6, a6, s2
	andi	t2, t2, 4
	slli	a6, a6, 3
	or	t2, t2, a7
	or	a6, a6, t2
	slli	a6, a6, 1
	add	a6, s0, a6
	sh	a5, 0(a6)
	lw	a5, 148(sp)                     # 4-byte Folded Reload
	add	a5, a5, a1
	slt	a5, a5, t0
	and	a6, a4, a5
	vx_split_n	a5, a6
	beqz	a6, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_17 Depth=2
	add	a0, s4, s1
	lh	a0, 0(a0)
.LBB0_23:                               # %join_stub117
                                        #   in Loop: Header=BB0_17 Depth=2
	lw	t2, 144(sp)                     # 4-byte Folded Reload
	add	t2, t2, a1
	vx_join	a5
	li	a6, 0
	andi	a5, t2, 12
	add	t2, s5, a1
	slt	t2, t2, t0
	and	a4, a4, t2
	addi	t2, s3, -64
	or	a5, a5, s2
	andi	t2, t2, 4
	slli	a5, a5, 3
	or	t2, t2, t1
	or	a5, a5, t2
	slli	a5, a5, 1
	add	a5, s0, a5
	sh	a0, 0(a5)
	vx_split_n	a0, a4
	beqz	a4, .LBB0_16
# %bb.24:                               #   in Loop: Header=BB0_17 Depth=2
	add	a4, t6, s1
	lh	a6, 0(a4)
	j	.LBB0_16
.LBB0_25:
	slli	a3, a3, 4
	or	s7, a6, s1
	j	.LBB0_27
.LBB0_26:                               # %.loopexit.loopexit
	lw	t2, 12(sp)                      # 4-byte Folded Reload
	lw	s5, 8(sp)                       # 4-byte Folded Reload
	lw	a3, 4(sp)                       # 4-byte Folded Reload
.LBB0_27:                               # %.loopexit
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	add	a0, a0, s5
	add	t1, t1, a3
	slli	a1, s7, 2
	li	a3, 127
	sub	a5, a3, s3
	mul	a3, s6, t1
	slli	a3, a3, 2
	add	a3, a3, a1
	slli	a1, s6, 3
	add	a3, t2, a3
	csrr	a4, tmask
	srli	a5, a5, 3
	andi	a5, a5, -2
	add	a5, t1, a5
	addi	a5, a5, 2
	slt	a6, s7, s6
	j	.LBB0_29
.LBB0_28:                               # %join_stub
                                        #   in Loop: Header=BB0_29 Depth=1
	vx_join	a7
	addi	a0, a0, 64
	add	a3, a3, a1
	addi	t1, t1, 2
	xor	a7, t1, a5
	seqz	a7, a7
	vx_pred_n	a7, a4
	bnez	a7, .LBB0_31
.LBB0_29:                               # =>This Inner Loop Header: Depth=1
	slt	a7, t1, a2
	and	t0, a6, a7
	vx_split_n	a7, t0
	beqz	t0, .LBB0_28
# %bb.30:                               #   in Loop: Header=BB0_29 Depth=1
	flw	fa5, 0(a0)
	fsw	fa5, 0(a3)
	j	.LBB0_28
.LBB0_31:
	lw	ra, 236(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 240
	ret
.Lfunc_end0:
	.size	gemm, .Lfunc_end0-gemm
                                        # -- End function
	.globl	__vx_kentry_gemm
	.type	__vx_kentry_gemm,@function
.set __vx_kentry_gemm, gemm
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym gemm
