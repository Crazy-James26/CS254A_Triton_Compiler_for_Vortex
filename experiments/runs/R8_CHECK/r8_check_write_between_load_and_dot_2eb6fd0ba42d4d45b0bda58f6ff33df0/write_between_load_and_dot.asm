	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.write_between_load_and_dot,"axR",@progbits
	.globl	write_between_load_and_dot      # -- Begin function write_between_load_and_dot
	.p2align	2
	.type	write_between_load_and_dot,@function
write_between_load_and_dot:             # @write_between_load_and_dot
# %bb.0:
	addi	sp, sp, -240
	sw	ra, 236(sp)                     # 4-byte Folded Spill
	sw	a0, 196(sp)
	lw	a3, 0(a0)
	lw	ra, 8(a0)
	lw	a5, 16(a0)
	lw	t0, 24(a0)
	lw	a2, 32(a0)
	lw	a4, 36(a0)
	lw	t5, 40(a0)
	lw	a0, 44(a0)
	sw	a3, 192(sp)
	sw	ra, 188(sp)
	sw	a5, 184(sp)
	sw	t0, 180(sp)
	sw	a2, 176(sp)
	sw	a4, 160(sp)                     # 4-byte Folded Spill
	sw	a4, 172(sp)
	sw	t5, 168(sp)
	sw	a0, 128(sp)                     # 4-byte Folded Spill
	sw	a0, 164(sp)
	#APP
	csrr	s9, 3283
	#NO_APP
	#APP
	csrr	a6, 3295
	#NO_APP
	li	a0, 127
	slli	s5, s9, 2
	sub	a4, a0, s9
	add	a0, a6, s5
	srli	a4, a4, 4
	sw	a6, 132(sp)                     # 4-byte Folded Spill
	add	a6, s5, a6
	slli	a4, a4, 6
	add	a4, a4, a6
	addi	a4, a4, 64
	csrr	a6, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a0)
	addi	a0, a0, 64
	xor	a7, a0, a4
	seqz	a7, a7
	vx_pred_n	a7, a6
	beqz	a7, .LBB0_1
# %bb.2:
	#APP
	csrr	s11, 3280
	#NO_APP
	#APP
	csrr	s8, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s11, s8
	#NO_APP
	srli	t1, s9, 3
	lw	a0, 128(sp)                     # 4-byte Folded Reload
	blez	a0, .LBB0_34
# %bb.3:
	sw	t1, 12(sp)                      # 4-byte Folded Spill
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	li	s6, 0
	lui	s4, 524288
	lw	s3, 132(sp)                     # 4-byte Folded Reload
	addi	a0, s3, 512
	sw	a0, 124(sp)                     # 4-byte Folded Spill
	addi	a0, s3, 1024
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	slli	a4, s9, 5
	andi	a0, s9, 7
	slli	t6, s9, 1
	addi	a6, s9, 48
	srli	t3, s9, 4
	sw	t3, 152(sp)                     # 4-byte Folded Spill
	addi	s7, s9, 32
	addi	t0, s9, 16
	srli	t4, s9, 3
	li	t1, 255
	lui	t2, 4
	addi	s4, s4, -8
	andi	a7, a4, 384
	srli	s0, a6, 4
	srli	s1, s7, 4
	mul	t3, t5, t3
	srli	a4, t0, 4
	srli	a1, a6, 3
	lw	s2, 160(sp)                     # 4-byte Folded Reload
	sw	t4, 156(sp)                     # 4-byte Folded Spill
	mul	a6, s2, t4
	srli	s10, s7, 3
	add	t4, t6, s3
	sw	t4, 144(sp)                     # 4-byte Folded Spill
	srli	s7, t0, 3
	sub	t0, t1, s9
	addi	t1, t2, 512
	sw	t1, 88(sp)                      # 4-byte Folded Spill
	sw	s0, 112(sp)                     # 4-byte Folded Spill
	mul	t1, t5, s0
	sw	s1, 108(sp)                     # 4-byte Folded Spill
	mul	t2, t5, s1
	slli	t3, t3, 1
	sw	a4, 104(sp)                     # 4-byte Folded Spill
	mul	t4, t5, a4
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	mul	s0, s2, a1
	slli	a6, a6, 1
	sw	s10, 96(sp)                     # 4-byte Folded Spill
	mul	s1, s2, s10
	slli	t1, t1, 1
	slli	t2, t2, 1
	slli	t4, t4, 1
	add	t1, a3, t1
	sw	t1, 84(sp)                      # 4-byte Folded Spill
	add	t2, a3, t2
	sw	t2, 80(sp)                      # 4-byte Folded Spill
	add	t4, a3, t4
	sw	t4, 76(sp)                      # 4-byte Folded Spill
	add	a3, a3, t3
	sw	a3, 72(sp)                      # 4-byte Folded Spill
	add	t3, t3, t6
	add	t3, ra, t3
	sw	t3, 68(sp)                      # 4-byte Folded Spill
	sw	s7, 92(sp)                      # 4-byte Folded Spill
	mul	a3, s2, s7
	slli	s0, s0, 1
	add	a6, a5, a6
	sw	a6, 64(sp)                      # 4-byte Folded Spill
	slli	s1, s1, 1
	slli	a3, a3, 1
	add	s0, a5, s0
	sw	s0, 60(sp)                      # 4-byte Folded Spill
	add	s1, a5, s1
	sw	s1, 56(sp)                      # 4-byte Folded Spill
	add	a3, a5, a3
	sw	a3, 52(sp)                      # 4-byte Folded Spill
	add	a1, s3, a7
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	lw	a4, 124(sp)                     # 4-byte Folded Reload
	add	a4, a4, a7
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 1120
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	srli	a1, t0, 4
	slli	t2, a0, 1
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	add	a3, a3, t2
	addi	a3, a3, 128
	sw	a3, 36(sp)                      # 4-byte Folded Spill
	lw	a3, 152(sp)                     # 4-byte Folded Reload
	add	a1, a3, a1
	addi	a1, a1, 1
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	addi	t1, s3, 1280
	andi	a1, s9, 12
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	sw	s5, 8(sp)                       # 4-byte Folded Spill
	andi	s5, s5, 4
	addi	a1, s9, -64
	sw	a1, 144(sp)                     # 4-byte Folded Spill
	slli	t3, t5, 3
	slli	a1, t5, 1
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	srli	a5, a0, 1
	sw	a4, 44(sp)                      # 4-byte Folded Spill
	addi	a4, a4, 16
	sw	a4, 20(sp)                      # 4-byte Folded Spill
	slli	a3, s2, 4
	sw	s11, 116(sp)                    # 4-byte Folded Spill
	sw	s8, 148(sp)                     # 4-byte Folded Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_29 Depth 2
                                        #     Child Loop BB0_31 Depth 2
	sw	s6, 140(sp)                     # 4-byte Folded Spill
	csrr	s3, tmask
	lw	s10, 124(sp)                    # 4-byte Folded Reload
	lw	ra, 104(sp)                     # 4-byte Folded Reload
	lw	a6, 76(sp)                      # 4-byte Folded Reload
	lw	s6, 72(sp)                      # 4-byte Folded Reload
	lw	t4, 108(sp)                     # 4-byte Folded Reload
	lw	a4, 80(sp)                      # 4-byte Folded Reload
	lw	t0, 152(sp)                     # 4-byte Folded Reload
	lw	s8, 112(sp)                     # 4-byte Folded Reload
	lw	s7, 84(sp)                      # 4-byte Folded Reload
	lw	s2, 144(sp)                     # 4-byte Folded Reload
	j	.LBB0_6
.LBB0_5:                                # %join_stub123
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	s0
	sh	a7, 96(s1)
	addi	s2, s2, 64
	add	s7, s7, t3
	addi	s8, s8, 4
	addi	t0, t0, 4
	add	a4, a4, t3
	addi	t4, t4, 4
	add	s6, s6, t3
	add	a6, a6, t3
	addi	ra, ra, 4
	addi	s10, s10, 128
	sltiu	a7, s2, 192
	xori	a7, a7, 1
	vx_pred_n	a7, s3
	mv	s9, s11
	bnez	a7, .LBB0_14
.LBB0_6:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s0, 0
	slt	a1, s9, t5
	slt	a7, t0, a2
	and	s1, a1, a7
	vx_split_n	a7, s1
	beqz	s1, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	add	s0, s6, t6
	lh	s0, 0(s0)
.LBB0_8:                                # %join_stub126
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a7
	mv	s11, s9
	li	a7, 0
	add	s1, s10, t6
	slt	s9, ra, a2
	sh	s0, 0(s1)
	and	s9, a1, s9
	vx_split_n	s0, s9
	beqz	s9, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=2
	add	a7, a6, t6
	lh	a7, 0(a7)
.LBB0_10:                               # %join_stub125
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	s0
	li	s0, 0
	sh	a7, 32(s1)
	slt	a7, t4, a2
	and	s9, a1, a7
	vx_split_n	a7, s9
	beqz	s9, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=2
	add	s0, a4, t6
	lh	s0, 0(s0)
.LBB0_12:                               # %join_stub124
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	a7
	li	a7, 0
	sh	s0, 64(s1)
	slt	s0, s8, a2
	and	s9, a1, s0
	vx_split_n	s0, s9
	beqz	s9, .LBB0_5
# %bb.13:                               #   in Loop: Header=BB0_6 Depth=2
	add	a7, s7, t6
	lh	a7, 0(a7)
	j	.LBB0_5
.LBB0_14:                               #   in Loop: Header=BB0_4 Depth=1
	lw	s11, 116(sp)                    # 4-byte Folded Reload
	lw	a4, 148(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s11, a4
	#NO_APP
	csrr	a4, tmask
	lw	a6, 152(sp)                     # 4-byte Folded Reload
	lw	t0, 68(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	lw	s1, 32(sp)                      # 4-byte Folded Reload
	lw	s2, 24(sp)                      # 4-byte Folded Reload
	j	.LBB0_16
.LBB0_15:                               # %join_stub122
                                        #   in Loop: Header=BB0_16 Depth=2
	vx_join	a7
	add	t0, t0, s2
	addi	a6, a6, 1
	xor	a7, a6, s1
	seqz	a7, a7
	vx_pred_n	a7, a4
	bnez	a7, .LBB0_18
.LBB0_16:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a7, a6, a2
	and	t4, a1, a7
	vx_split_n	a7, t4
	beqz	t4, .LBB0_15
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=2
	sh	s0, 0(t0)
	j	.LBB0_15
.LBB0_18:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_4 Depth=1
	csrr	a1, tmask
	lw	s3, 92(sp)                      # 4-byte Folded Reload
	lw	s10, 52(sp)                     # 4-byte Folded Reload
	lw	a6, 40(sp)                      # 4-byte Folded Reload
	lw	s6, 96(sp)                      # 4-byte Folded Reload
	lw	t4, 56(sp)                      # 4-byte Folded Reload
	lw	a4, 64(sp)                      # 4-byte Folded Reload
	lw	t0, 100(sp)                     # 4-byte Folded Reload
	lw	s8, 60(sp)                      # 4-byte Folded Reload
	lw	s7, 156(sp)                     # 4-byte Folded Reload
	lw	s2, 144(sp)                     # 4-byte Folded Reload
	j	.LBB0_20
.LBB0_19:                               # %join_stub118
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s0
	sh	a7, 0(a6)
	addi	a7, s2, 64
	addi	s7, s7, 8
	add	s8, s8, a3
	addi	t0, t0, 8
	add	a4, a4, a3
	add	t4, t4, a3
	addi	s6, s6, 8
	addi	a6, a6, 128
	add	s10, s10, a3
	sltu	s0, a7, s2
	xori	s0, s0, 1
	addi	s3, s3, 8
	vx_pred_n	s0, a1
	mv	s2, a7
	bnez	s0, .LBB0_28
.LBB0_20:                               # %.preheader
                                        #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s0, 0
	lw	a7, 160(sp)                     # 4-byte Folded Reload
	slt	ra, a0, a7
	slt	a7, s7, t5
	and	s1, ra, a7
	vx_split_n	a7, s1
	beqz	s1, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=2
	add	s0, a4, t2
	lh	s0, 0(s0)
.LBB0_22:                               # %join_stub121
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	a7
	li	a7, 0
	sh	s0, -96(a6)
	slt	s0, s3, t5
	and	s1, ra, s0
	vx_split_n	s0, s1
	beqz	s1, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_20 Depth=2
	add	a7, s10, t2
	lh	a7, 0(a7)
.LBB0_24:                               # %join_stub120
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	s0
	li	s0, 0
	sh	a7, -64(a6)
	slt	a7, s6, t5
	and	s1, ra, a7
	vx_split_n	a7, s1
	beqz	s1, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_20 Depth=2
	add	s0, t4, t2
	lh	s0, 0(s0)
.LBB0_26:                               # %join_stub119
                                        #   in Loop: Header=BB0_20 Depth=2
	vx_join	a7
	li	a7, 0
	sh	s0, -32(a6)
	slt	s0, t0, t5
	and	s1, ra, s0
	vx_split_n	s0, s1
	beqz	s1, .LBB0_19
# %bb.27:                               #   in Loop: Header=BB0_20 Depth=2
	add	a7, s8, t2
	lh	a7, 0(a7)
	j	.LBB0_19
.LBB0_28:                               #   in Loop: Header=BB0_4 Depth=1
	lw	s8, 148(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s11, s8
	#NO_APP
	#APP
	csrr	a4, tid
	#NO_APP
	srli	a1, a4, 1
	andi	ra, a4, 1
	sw	a4, 136(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 1
	lw	a6, 28(sp)                      # 4-byte Folded Reload
	add	a6, a1, a6
	addi	a7, ra, 2
	addi	t0, ra, 4
	addi	t4, ra, 6
	andi	a4, a4, 2
	slli	a6, a6, 3
	or	s0, a6, ra
	addi	s1, a6, 16
	or	s2, a6, a7
	or	s6, a6, t0
	or	a6, a6, t4
	slli	s0, s0, 2
	or	a7, s1, a7
	or	t0, s1, t0
	or	t4, s1, t4
	or	s1, s1, ra
	slli	s2, s2, 2
	slli	s6, s6, 2
	slli	a6, a6, 2
	lw	s7, 132(sp)                     # 4-byte Folded Reload
	add	s0, s7, s0
	slli	s1, s1, 2
	add	s2, s7, s2
	slli	a7, a7, 2
	add	s6, s7, s6
	slli	t0, t0, 2
	add	a6, s7, a6
	slli	t4, t4, 2
	add	s1, s7, s1
	add	a7, s7, a7
	add	t0, s7, t0
	add	t4, s7, t4
	flw	ft0, 0(s0)
	flw	ft1, 0(s1)
	flw	ft2, 0(s2)
	flw	ft3, 0(a7)
	flw	ft4, 0(s6)
	flw	ft5, 0(t0)
	flw	ft6, 0(a6)
	flw	ft7, 0(t4)
	slli	a1, a1, 4
	or	t0, a1, a4
	addi	t4, t0, 32
	csrr	a6, tmask
	lw	s1, 156(sp)                     # 4-byte Folded Reload
	mv	s0, s9
	lw	s7, 120(sp)                     # 4-byte Folded Reload
.LBB0_29:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a7, s0, s4
	andi	s2, s1, 4
	andi	s6, s1, 3
	or	s2, s2, a5
	or	s6, s6, s5
	slli	s2, s2, 3
	or	s2, s2, s6
	sltiu	s6, s0, 48
	addi	s0, s0, 16
	or	a7, a7, a0
	slli	a7, a7, 1
	add	a7, s7, a7
	lh	a7, 0(a7)
	addi	s1, s1, 2
	slli	s2, s2, 1
	add	s2, t1, s2
	sh	a7, 0(s2)
	vx_pred	s6, a6
	bnez	s6, .LBB0_29
# %bb.30:                               #   in Loop: Header=BB0_4 Depth=1
	slli	a7, t0, 1
	#APP
	.insn r 11, 4, 0, zero, s11, s8
	#NO_APP
	slli	a4, a4, 1
	slli	s10, a1, 1
	slli	a6, t4, 1
	lw	s0, 44(sp)                      # 4-byte Folded Reload
	add	a1, s0, a4
	add	a7, s0, a7
	add	s0, s0, a6
	add	a1, a1, s10
	flw	fs8, 0(a1)
	flw	fs9, 8(a7)
	flw	fs10, 0(s0)
	flw	fs11, 8(s0)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, t1, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	mv	s3, s11
	#APP
	.insn r 11, 4, 0, zero, s11, s8
	#NO_APP
	addi	t0, t0, 4
	addi	t4, t4, 4
	csrr	s1, tmask
	lw	s2, 156(sp)                     # 4-byte Folded Reload
	mv	s6, s9
	lw	s11, 36(sp)                     # 4-byte Folded Reload
.LBB0_31:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a7, s6, s4
	andi	s0, s2, 4
	andi	s7, s2, 3
	or	s0, s0, a5
	or	s7, s7, s5
	slli	s0, s0, 3
	or	s0, s0, s7
	sltiu	s7, s6, 48
	addi	s6, s6, 16
	slli	a7, a7, 1
	add	a7, s11, a7
	lh	a7, 0(a7)
	addi	s2, s2, 2
	slli	s0, s0, 1
	add	s0, t1, s0
	sh	a7, 0(s0)
	vx_pred	s7, s1
	bnez	s7, .LBB0_31
# %bb.32:                               #   in Loop: Header=BB0_4 Depth=1
	mv	s11, s3
	#APP
	.insn r 11, 4, 0, zero, s3, s8
	#NO_APP
	lw	a7, 20(sp)                      # 4-byte Folded Reload
	add	a4, a7, a4
	slli	t0, t0, 1
	add	a6, a7, a6
	slli	t4, t4, 1
	lw	s3, 136(sp)                     # 4-byte Folded Reload
	slli	s3, s3, 4
	add	a4, a4, s10
	add	t0, a7, t0
	add	t4, a7, t4
	flw	fs8, 0(a4)
	flw	fs9, 0(t0)
	flw	fs10, 0(a6)
	flw	fs11, 0(t4)
	slli	ra, ra, 2
	andi	a4, s3, -32
	lw	a6, 48(sp)                      # 4-byte Folded Reload
	add	a4, a6, a4
	add	a4, a4, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s11, s8
	#NO_APP
	fsw	ft0, 0(a4)
	fsw	ft2, 8(a4)
	fsw	ft4, 16(a4)
	fsw	ft6, 24(a4)
	fsw	ft1, 64(a4)
	fsw	ft3, 72(a4)
	fsw	ft5, 80(a4)
	fsw	ft7, 88(a4)
	#APP
	.insn r 11, 4, 0, zero, s11, s8
	#NO_APP
	lw	s6, 140(sp)                     # 4-byte Folded Reload
	addi	s6, s6, 1
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	bne	s6, a1, .LBB0_4
# %bb.33:                               # %.loopexit.loopexit
	lw	t0, 16(sp)                      # 4-byte Folded Reload
	lw	t1, 12(sp)                      # 4-byte Folded Reload
	lw	s5, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_35
.LBB0_34:
	andi	a0, s9, 7
.LBB0_35:                               # %.loopexit
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	add	a1, a1, s5
	lw	a7, 160(sp)                     # 4-byte Folded Reload
	mul	a3, a7, t1
	li	a4, 127
	sub	a6, a4, s9
	slli	a4, a0, 2
	slli	a3, a3, 2
	add	a4, a3, a4
	slli	a3, a7, 3
	add	a4, t0, a4
	csrr	a5, tmask
	srli	a6, a6, 3
	andi	a6, a6, -2
	add	a6, t1, a6
	addi	a6, a6, 2
	slt	a0, a0, a7
	j	.LBB0_37
.LBB0_36:                               # %join_stub
                                        #   in Loop: Header=BB0_37 Depth=1
	vx_join	a7
	addi	a1, a1, 64
	add	a4, a4, a3
	addi	t1, t1, 2
	xor	a7, t1, a6
	seqz	a7, a7
	vx_pred_n	a7, a5
	bnez	a7, .LBB0_39
.LBB0_37:                               # =>This Inner Loop Header: Depth=1
	slt	a7, t1, a2
	and	t0, a0, a7
	vx_split_n	a7, t0
	beqz	t0, .LBB0_36
# %bb.38:                               #   in Loop: Header=BB0_37 Depth=1
	flw	fa5, 0(a1)
	fsw	fa5, 0(a4)
	j	.LBB0_36
.LBB0_39:
	lw	ra, 236(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 240
	ret
.Lfunc_end0:
	.size	write_between_load_and_dot, .Lfunc_end0-write_between_load_and_dot
                                        # -- End function
	.globl	__vx_kentry_write_between_load_and_dot
	.type	__vx_kentry_write_between_load_and_dot,@function
.set __vx_kentry_write_between_load_and_dot, write_between_load_and_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym write_between_load_and_dot
