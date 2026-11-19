	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.outer_a_loop,"axR",@progbits
	.globl	outer_a_loop                    # -- Begin function outer_a_loop
	.p2align	2
	.type	outer_a_loop,@function
outer_a_loop:                           # @outer_a_loop
# %bb.0:
	addi	sp, sp, -256
	sw	ra, 252(sp)                     # 4-byte Folded Spill
	sw	a0, 204(sp)
	lw	s6, 0(a0)
	lw	s2, 8(a0)
	lw	a5, 16(a0)
	lw	a2, 24(a0)
	lw	a3, 32(a0)
	lw	s4, 36(a0)
	lw	a7, 40(a0)
	lw	a0, 44(a0)
	sw	s6, 200(sp)
	sw	s2, 196(sp)
	sw	a5, 192(sp)
	sw	a2, 188(sp)
	sw	a3, 164(sp)                     # 4-byte Folded Spill
	sw	a3, 184(sp)
	sw	s4, 180(sp)
	sw	a7, 176(sp)
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	sw	a0, 172(sp)
	#APP
	csrr	s7, 3283
	#NO_APP
	#APP
	csrr	a3, 3295
	#NO_APP
	li	a0, 127
	slli	a6, s7, 2
	sub	a2, a0, s7
	add	a0, a3, a6
	srli	a2, a2, 4
	sw	a3, 96(sp)                      # 4-byte Folded Spill
	add	a3, a6, a3
	slli	a2, a2, 6
	add	a2, a2, a3
	addi	a2, a2, 64
	csrr	a3, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a0)
	addi	a0, a0, 64
	xor	a4, a0, a2
	seqz	a4, a4
	vx_pred_n	a4, a3
	beqz	a4, .LBB0_1
# %bb.2:
	#APP
	csrr	ra, 3280
	#NO_APP
	#APP
	csrr	s11, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, ra, s11
	#NO_APP
	srli	t0, s7, 3
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	blez	a0, .LBB0_79
# %bb.3:
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	sw	a5, 16(sp)                      # 4-byte Folded Spill
	li	t6, 0
	lui	s9, 524288
	lw	t4, 96(sp)                      # 4-byte Folded Reload
	addi	s0, t4, 512
	addi	s1, t4, 1024
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	slti	a0, a0, 16
	slti	a2, a7, 32
	andi	a3, a7, 1
	andi	a4, s6, 3
	andi	a1, s7, 12
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	slli	a5, s7, 5
	andi	t5, s7, 7
	sw	a6, 8(sp)                       # 4-byte Folded Spill
	andi	s3, a6, 4
	addi	a6, s7, -64
	sw	a6, 84(sp)                      # 4-byte Folded Spill
	addi	a6, s7, 48
	mul	s8, a7, s4
	slli	s5, s4, 4
	srli	t0, s7, 3
	addi	t1, s7, 32
	addi	t2, s7, 16
	slli	t3, s7, 1
	addi	s10, s7, -16
	sw	s10, 128(sp)                    # 4-byte Folded Spill
	addi	s9, s9, -8
	sw	s9, 36(sp)                      # 4-byte Folded Spill
	not	a0, a0
	not	a2, a2
	seqz	a3, a3
	seqz	a4, a4
	andi	a5, a5, 384
	srli	s9, t5, 1
	slli	s10, t5, 1
	srli	a1, a6, 3
	slli	s8, s8, 1
	sw	s8, 76(sp)                      # 4-byte Folded Spill
	srli	t1, t1, 3
	mul	a6, s4, t0
	srli	t2, t2, 3
	add	t3, t3, t4
	sw	t0, 160(sp)                     # 4-byte Folded Spill
	slli	t0, t0, 4
	and	a0, a2, a0
	and	a3, a3, a4
	add	a5, t4, a5
	sw	a5, 64(sp)                      # 4-byte Folded Spill
	add	a2, s0, s10
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	mul	a4, s4, a1
	sw	t1, 72(sp)                      # 4-byte Folded Spill
	mul	a5, s4, t1
	slli	a6, a6, 1
	sw	t2, 68(sp)                      # 4-byte Folded Spill
	mul	t1, s4, t2
	addi	a1, t3, 608
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	or	t0, t0, s10
	and	a0, a0, a3
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 128
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	slli	a4, a4, 1
	slli	a5, a5, 1
	add	a6, s2, a6
	slli	t1, t1, 1
	add	a3, s2, a4
	add	a5, s2, a5
	add	t1, s2, t1
	mv	s2, a5
	addi	s8, a2, 256
	addi	a4, a2, 384
	mv	a5, t1
	add	t0, s0, t0
	sw	t0, 24(sp)                      # 4-byte Folded Spill
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	addi	a0, a0, 2
	sw	a0, 20(sp)                      # 4-byte Folded Spill
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
	sw	s4, 52(sp)                      # 4-byte Folded Spill
	sw	s6, 48(sp)                      # 4-byte Folded Spill
	sw	s7, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	a4, 28(sp)                      # 4-byte Folded Spill
	j	.LBB0_6
.LBB0_4:                                # %.loopexit.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	s4, 52(sp)                      # 4-byte Folded Reload
	lw	s6, 48(sp)                      # 4-byte Folded Reload
	lw	s7, 44(sp)                      # 4-byte Folded Reload
	lw	t6, 124(sp)                     # 4-byte Folded Reload
	lw	a6, 120(sp)                     # 4-byte Folded Reload
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	lw	s2, 112(sp)                     # 4-byte Folded Reload
.LBB0_5:                                # %.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 104(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 4
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 2
	addi	t6, t6, 1
	andi	a0, a0, -32
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	add	a1, a2, a1
	add	a0, a1, a0
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, ra, s11
	#NO_APP
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	add	a3, a3, a0
	add	s2, s2, a0
	add	a6, a6, a0
	lw	a5, 108(sp)                     # 4-byte Folded Reload
	add	a5, a5, a0
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	beq	t6, a0, .LBB0_78
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
                                        #     Child Loop BB0_28 Depth 2
                                        #       Child Loop BB0_29 Depth 3
                                        #     Child Loop BB0_18 Depth 2
                                        #     Child Loop BB0_20 Depth 2
                                        #     Child Loop BB0_22 Depth 2
                                        #     Child Loop BB0_24 Depth 2
	sw	t6, 124(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	lw	a4, 68(sp)                      # 4-byte Folded Reload
	sw	a5, 108(sp)                     # 4-byte Folded Spill
	sw	a6, 120(sp)                     # 4-byte Folded Spill
	lw	t0, 72(sp)                      # 4-byte Folded Reload
	sw	s2, 112(sp)                     # 4-byte Folded Spill
	mv	t1, s2
	lw	t2, 160(sp)                     # 4-byte Folded Reload
	lw	t6, 80(sp)                      # 4-byte Folded Reload
	sw	a3, 116(sp)                     # 4-byte Folded Spill
	mv	s0, a3
	lw	s2, 84(sp)                      # 4-byte Folded Reload
	j	.LBB0_8
.LBB0_7:                                # %join_stub200
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	a2
	sh	t3, 0(a1)
	addi	s2, s2, 64
	add	s0, s0, s5
	addi	t6, t6, 8
	addi	t2, t2, 8
	add	t1, t1, s5
	addi	t0, t0, 8
	add	a6, a6, s5
	add	a5, a5, s5
	addi	a4, a4, 8
	addi	a1, a1, 128
	sltiu	a2, s2, 192
	xori	a2, a2, 1
	vx_pred_n	a2, a0
	bnez	a2, .LBB0_16
.LBB0_8:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a3, 0
	slt	a2, t5, s4
	slt	t3, t2, a7
	and	t4, a2, t3
	vx_split_n	t3, t4
	beqz	t4, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=2
	add	a3, a6, s10
	lh	a3, 0(a3)
.LBB0_10:                               # %join_stub203
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	t3
	li	t3, 0
	sh	a3, -96(a1)
	slt	a3, a4, a7
	and	t4, a2, a3
	vx_split_n	a3, t4
	beqz	t4, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_8 Depth=2
	add	t3, a5, s10
	lh	t3, 0(t3)
.LBB0_12:                               # %join_stub202
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	a3
	li	a3, 0
	sh	t3, -64(a1)
	slt	t3, t0, a7
	and	t4, a2, t3
	vx_split_n	t3, t4
	beqz	t4, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_8 Depth=2
	add	a3, t1, s10
	lh	a3, 0(a3)
.LBB0_14:                               # %join_stub201
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	t3
	li	t3, 0
	sh	a3, -32(a1)
	slt	a3, t6, a7
	and	a3, a2, a3
	vx_split_n	a2, a3
	beqz	a3, .LBB0_7
# %bb.15:                               #   in Loop: Header=BB0_8 Depth=2
	add	a3, s0, s10
	lh	t3, 0(a3)
	j	.LBB0_7
.LBB0_16:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, ra, s11
	#NO_APP
	#APP
	csrr	t4, tid
	#NO_APP
	srli	a6, t4, 1
	andi	t3, t4, 1
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	add	t6, a6, a0
	addi	a1, t3, 2
	addi	a2, t3, 4
	addi	a3, t3, 6
	slli	a4, t6, 3
	addi	a0, t6, 2
	or	a5, a4, t3
	slli	t0, a0, 3
	or	t1, a4, a1
	or	t2, a4, a2
	or	a4, a4, a3
	slli	a5, a5, 2
	or	a1, t0, a1
	or	a2, t0, a2
	or	a3, t0, a3
	sw	t3, 100(sp)                     # 4-byte Folded Spill
	or	t0, t0, t3
	slli	t1, t1, 2
	lw	t3, 96(sp)                      # 4-byte Folded Reload
	add	a5, t3, a5
	slli	t0, t0, 2
	add	t1, t3, t1
	slli	a1, a1, 2
	add	t0, t3, t0
	add	a1, t3, a1
	flw	ft0, 0(a5)
	flw	ft1, 0(t0)
	flw	ft2, 0(t1)
	flw	ft3, 0(a1)
	slli	t2, t2, 2
	slli	a4, a4, 2
	add	t2, t3, t2
	slli	a2, a2, 2
	add	a4, t3, a4
	slli	a3, a3, 2
	add	a2, t3, a2
	add	a3, t3, a3
	flw	ft4, 0(t2)
	flw	ft5, 0(a2)
	flw	ft6, 0(a4)
	flw	ft7, 0(a3)
	sw	t4, 104(sp)                     # 4-byte Folded Spill
	slli	a1, t4, 1
	andi	a1, a1, 2
	sw	a1, 156(sp)                     # 4-byte Folded Spill
	sw	t6, 152(sp)                     # 4-byte Folded Spill
	mul	a1, t6, a7
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	beqz	a2, .LBB0_26
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	slli	a1, a1, 1
	mul	a0, a0, a7
	add	a4, s6, a1
	csrr	a1, tmask
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	mv	a3, s7
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	t3, 36(sp)                      # 4-byte Folded Reload
.LBB0_18:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a5, a3, t3
	andi	a6, a2, 4
	andi	t0, a2, 3
	or	a6, a6, s9
	or	t0, t0, s3
	slli	a6, a6, 3
	or	a6, a6, t0
	sltiu	t0, a3, 48
	addi	a3, a3, 16
	or	a5, a5, t5
	slli	a5, a5, 1
	add	a5, s0, a5
	lh	a5, 0(a5)
	addi	a2, a2, 2
	slli	a6, a6, 1
	add	a6, s1, a6
	sh	a5, 0(a6)
	vx_pred	t0, a1
	bnez	t0, .LBB0_18
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	slli	a0, a0, 1
	#APP
	.insn r 11, 4, 0, zero, ra, s11
	#NO_APP
	lw	t1, 156(sp)                     # 4-byte Folded Reload
	slli	t1, t1, 1
	add	a6, s6, a0
	add	a0, a4, t1
	addi	a1, t1, 8
	add	a2, a4, a1
	add	a3, a6, t1
	add	a1, a6, a1
	flw	fs8, 0(a0)
	flw	fs9, 0(a2)
	flw	fs10, 0(a3)
	flw	fs11, 0(a1)
	#APP
	csrr	a0, ng
	#NO_APP
	sub	a1, s1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, ra, s11
	#NO_APP
	csrr	a0, tmask
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	mv	a3, s7
	lw	t6, 124(sp)                     # 4-byte Folded Reload
	lw	t4, 32(sp)                      # 4-byte Folded Reload
	lw	s2, 112(sp)                     # 4-byte Folded Reload
.LBB0_20:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a5, a3, t3
	andi	t0, a2, 4
	andi	t2, a2, 3
	or	t0, t0, s9
	or	t2, t2, s3
	slli	t0, t0, 3
	or	t0, t0, t2
	sltiu	t2, a3, 48
	addi	a3, a3, 16
	slli	a5, a5, 1
	add	a5, t4, a5
	lh	a5, 0(a5)
	addi	a2, a2, 2
	slli	t0, t0, 1
	add	t0, s1, t0
	sh	a5, 0(t0)
	vx_pred	t2, a0
	bnez	t2, .LBB0_20
# %bb.21:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, ra, s11
	#NO_APP
	addi	a0, t1, 16
	addi	a2, t1, 24
	add	a3, a4, a0
	add	a5, a4, a2
	add	a0, a6, a0
	add	a2, a6, a2
	flw	fs8, 0(a3)
	flw	fs9, 0(a5)
	flw	fs10, 0(a0)
	flw	fs11, 0(a2)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, ra, s11
	#NO_APP
	csrr	a0, tmask
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	mv	a3, s7
.LBB0_22:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a5, a3, t3
	andi	t0, a2, 4
	andi	t2, a2, 3
	or	t0, t0, s9
	or	t2, t2, s3
	slli	t0, t0, 3
	or	t0, t0, t2
	sltiu	t2, a3, 48
	addi	a3, a3, 16
	slli	a5, a5, 1
	add	a5, s8, a5
	lh	a5, 0(a5)
	addi	a2, a2, 2
	slli	t0, t0, 1
	add	t0, s1, t0
	sh	a5, 0(t0)
	vx_pred	t2, a0
	bnez	t2, .LBB0_22
# %bb.23:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, ra, s11
	#NO_APP
	addi	a0, t1, 32
	addi	a2, t1, 40
	add	a3, a4, a0
	add	a5, a4, a2
	add	a0, a6, a0
	add	a2, a6, a2
	flw	fs8, 0(a3)
	flw	fs9, 0(a5)
	flw	fs10, 0(a0)
	flw	fs11, 0(a2)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, ra, s11
	#NO_APP
	csrr	a0, tmask
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	mv	a3, s7
	lw	t4, 28(sp)                      # 4-byte Folded Reload
.LBB0_24:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a5, a3, t3
	andi	t0, a2, 4
	andi	t2, a2, 3
	or	t0, t0, s9
	or	t2, t2, s3
	slli	t0, t0, 3
	or	t0, t0, t2
	sltiu	t2, a3, 48
	addi	a3, a3, 16
	slli	a5, a5, 1
	add	a5, t4, a5
	lh	a5, 0(a5)
	addi	a2, a2, 2
	slli	t0, t0, 1
	add	t0, s1, t0
	sh	a5, 0(t0)
	vx_pred	t2, a0
	bnez	t2, .LBB0_24
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, ra, s11
	#NO_APP
	addi	a0, t1, 48
	addi	a2, t1, 56
	add	a3, a4, a0
	add	a4, a4, a2
	add	a0, a6, a0
	add	a2, a6, a2
	flw	fs8, 0(a3)
	flw	fs9, 0(a4)
	flw	fs10, 0(a0)
	flw	fs11, 0(a2)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, ra, s11
	#NO_APP
	lw	a6, 120(sp)                     # 4-byte Folded Reload
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	j	.LBB0_5
.LBB0_26:                               #   in Loop: Header=BB0_6 Depth=1
	li	a0, 0
	slli	a1, a1, 1
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	add	a2, a6, a2
	add	a1, s6, a1
	sw	a1, 168(sp)                     # 4-byte Folded Spill
	sw	a2, 148(sp)                     # 4-byte Folded Spill
	mul	a1, a2, a7
	slli	a1, a1, 1
	add	s2, s6, a1
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	j	.LBB0_28
.LBB0_27:                               # %join_stub
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a0
	#APP
	csrr	a0, ng
	#NO_APP
	sub	a1, s1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, ra, s11
	#NO_APP
	addi	a0, s7, 8
	addi	s0, s0, 128
	li	a1, 24
	bgeu	s7, a1, .LBB0_4
.LBB0_28:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_29 Depth 3
	mv	s7, a0
	csrr	a0, tmask
	mv	a1, s0
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	lw	a3, 128(sp)                     # 4-byte Folded Reload
.LBB0_29:                               #   Parent Loop BB0_6 Depth=1
                                        #     Parent Loop BB0_28 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a5, 0(a1)
	andi	a6, a2, 4
	andi	t0, a2, 3
	addi	a3, a3, 16
	addi	a2, a2, 2
	addi	a1, a1, 32
	or	a6, a6, s9
	or	t0, t0, s3
	slli	a6, a6, 3
	or	a6, a6, t0
	sltiu	t0, a3, 48
	slli	a6, a6, 1
	add	a6, s1, a6
	sh	a5, 0(a6)
	vx_pred	t0, a0
	bnez	t0, .LBB0_29
# %bb.30:                               #   in Loop: Header=BB0_28 Depth=2
	li	a0, 0
	li	a3, 0
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	slt	s6, a2, a1
	#APP
	.insn r 11, 4, 0, zero, ra, s11
	#NO_APP
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	or	s4, s7, a1
	li	a5, 1
	slt	t6, s4, a7
	addi	a1, s4, 1
	and	a6, s6, t6
	slt	t2, a1, a7
	vx_split_n	a2, a6
	slli	t0, s4, 1
	beqz	a6, .LBB0_36
# %bb.31:                               #   in Loop: Header=BB0_28 Depth=2
	li	a0, 0
	xori	t1, t2, 1
	vx_split_n	a3, t2
	beqz	t2, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_28 Depth=2
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	add	a0, a0, t0
	sw	a0, 144(sp)                     # 4-byte Folded Spill
	andi	a0, a0, 3
	snez	t1, a0
	li	a0, 1
.LBB0_33:                               # %join_stub197
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a3
	li	a5, 0
	li	a3, 0
	vx_split_n	t3, t1
	beqz	t1, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_28 Depth=2
	li	a0, 0
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	add	a3, a3, t0
	lhu	a3, 0(a3)
	li	a5, 1
.LBB0_35:                               # %join_stub196
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	t3
.LBB0_36:                               # %join_stub198
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a2
	vx_split_n	a2, a5
                                        # implicit-def: $f24_f
	beqz	a5, .LBB0_40
# %bb.37:                               #   in Loop: Header=BB0_28 Depth=2
	li	a6, 0
	and	t1, s6, t2
	vx_split_n	a5, t1
	beqz	t1, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_28 Depth=2
	slli	a6, a1, 1
	lw	a4, 168(sp)                     # 4-byte Folded Reload
	add	a6, a4, a6
	lh	a6, 0(a6)
	slli	a6, a6, 16
.LBB0_39:                               # %join_stub194
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a5
	or	a3, a6, a3
	fmv.w.x	fs8, a3
.LBB0_40:                               # %join_stub195
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a2
	mv	a4, s10
	mv	s10, s8
	mv	s8, t5
	mv	t5, s11
	vx_split_n	a2, a0
	beqz	a0, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_28 Depth=2
	lw	a0, 144(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
.LBB0_42:                               # %join_stub193
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a2
	mv	s11, ra
	li	a3, 0
	li	a2, 0
	addi	a0, s4, 4
	addi	s4, s4, 5
	li	t3, 1
	slt	ra, a0, a7
	slt	a5, s4, a7
	and	a6, s6, ra
	vx_split_n	t1, a6
	slli	a0, a0, 1
	beqz	a6, .LBB0_48
# %bb.43:                               #   in Loop: Header=BB0_28 Depth=2
	li	a3, 0
	xori	t4, a5, 1
	vx_split_n	a2, a5
	beqz	a5, .LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_28 Depth=2
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	add	a3, a3, a0
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	andi	a3, a3, 3
	snez	t4, a3
	li	a3, 1
.LBB0_45:                               # %join_stub191
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a2
	li	t3, 0
	li	a2, 0
	vx_split_n	a6, t4
	beqz	t4, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_28 Depth=2
	li	a3, 0
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	add	a2, a2, a0
	lhu	a2, 0(a2)
	li	t3, 1
.LBB0_47:                               # %join_stub190
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a6
.LBB0_48:                               # %join_stub192
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	t1
	vx_split_n	t1, t3
                                        # implicit-def: $f25_f
	beqz	t3, .LBB0_52
# %bb.49:                               #   in Loop: Header=BB0_28 Depth=2
	li	t3, 0
	and	t4, s6, a5
	vx_split_n	a6, t4
	beqz	t4, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_28 Depth=2
	slli	t3, s4, 1
	lw	t4, 168(sp)                     # 4-byte Folded Reload
	add	t3, t4, t3
	lh	t3, 0(t3)
	slli	t3, t3, 16
.LBB0_51:                               # %join_stub188
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a6
	or	a2, t3, a2
	fmv.w.x	fs9, a2
.LBB0_52:                               # %join_stub189
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	t1
	vx_split_n	a2, a3
	beqz	a3, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_28 Depth=2
	lw	a3, 140(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a3)
.LBB0_54:                               # %join_stub187
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a2
	li	a3, 0
	li	t1, 0
	lw	a2, 164(sp)                     # 4-byte Folded Reload
	lw	a6, 148(sp)                     # 4-byte Folded Reload
	slt	s6, a6, a2
	and	a6, s6, t6
	vx_split_n	a2, a6
	li	t3, 1
	beqz	a6, .LBB0_60
# %bb.55:                               #   in Loop: Header=BB0_28 Depth=2
	li	a3, 0
	xori	t4, t2, 1
	vx_split_n	a6, t2
	beqz	t2, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_28 Depth=2
	add	a3, s2, t0
	sw	a3, 136(sp)                     # 4-byte Folded Spill
	andi	a3, a3, 3
	snez	t4, a3
	li	a3, 1
.LBB0_57:                               # %join_stub185
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a6
	li	t3, 0
	li	t1, 0
	vx_split_n	a6, t4
	beqz	t4, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_28 Depth=2
	li	a3, 0
	add	t0, s2, t0
	lhu	t1, 0(t0)
	li	t3, 1
.LBB0_59:                               # %join_stub184
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a6
.LBB0_60:                               # %join_stub186
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a2
	vx_split_n	a2, t3
                                        # implicit-def: $f26_f
	beqz	t3, .LBB0_64
# %bb.61:                               #   in Loop: Header=BB0_28 Depth=2
	li	t0, 0
	and	t2, s6, t2
	vx_split_n	a6, t2
	beqz	t2, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_28 Depth=2
	slli	a1, a1, 1
	add	a1, s2, a1
	lh	t0, 0(a1)
	slli	t0, t0, 16
.LBB0_63:                               # %join_stub182
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a6
	or	a1, t0, t1
	fmv.w.x	fs10, a1
.LBB0_64:                               # %join_stub183
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a2
	vx_split_n	a1, a3
	beqz	a3, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_28 Depth=2
	lw	a2, 136(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a2)
.LBB0_66:                               # %join_stub181
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a1
	li	a1, 0
	li	a3, 0
	and	a6, s6, ra
	vx_split_n	a2, a6
	li	t0, 1
	mv	ra, s11
	mv	s11, t5
	mv	t5, s8
	mv	s8, s10
	mv	s10, a4
	beqz	a6, .LBB0_72
# %bb.67:                               #   in Loop: Header=BB0_28 Depth=2
	li	a1, 0
	xori	t1, a5, 1
	vx_split_n	a3, a5
	beqz	a5, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_28 Depth=2
	add	a1, s2, a0
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	t1, a1
	li	a1, 1
.LBB0_69:                               # %join_stub179
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a3
	li	t0, 0
	li	a3, 0
	vx_split_n	a6, t1
	beqz	t1, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_28 Depth=2
	li	a1, 0
	add	a0, s2, a0
	lhu	a3, 0(a0)
	li	t0, 1
.LBB0_71:                               # %join_stub178
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a6
.LBB0_72:                               # %join_stub180
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a2
	vx_split_n	a0, t0
                                        # implicit-def: $f27_f
	beqz	t0, .LBB0_76
# %bb.73:                               #   in Loop: Header=BB0_28 Depth=2
	li	a6, 0
	and	a5, s6, a5
	vx_split_n	a2, a5
	beqz	a5, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_28 Depth=2
	slli	s4, s4, 1
	add	s4, s2, s4
	lh	a6, 0(s4)
	slli	a6, a6, 16
.LBB0_75:                               # %join_stub176
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a2
	or	a2, a6, a3
	fmv.w.x	fs11, a2
.LBB0_76:                               # %join_stub177
                                        #   in Loop: Header=BB0_28 Depth=2
	vx_join	a0
	vx_split_n	a0, a1
	beqz	a1, .LBB0_27
# %bb.77:                               #   in Loop: Header=BB0_28 Depth=2
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a1)
	j	.LBB0_27
.LBB0_78:                               # %.loopexit21.loopexit
	lw	a5, 16(sp)                      # 4-byte Folded Reload
	lw	t0, 12(sp)                      # 4-byte Folded Reload
	lw	a6, 8(sp)                       # 4-byte Folded Reload
	j	.LBB0_80
.LBB0_79:
	andi	t5, s7, 7
.LBB0_80:                               # %.loopexit21
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	add	a0, a0, a6
	mul	a1, s4, t0
	li	a2, 127
	sub	a4, a2, s7
	slli	a2, t5, 2
	slli	a1, a1, 2
	add	a2, a1, a2
	slli	a1, s4, 3
	add	a2, a5, a2
	csrr	a3, tmask
	srli	a4, a4, 3
	andi	a4, a4, -2
	add	a4, t0, a4
	addi	a4, a4, 2
	slt	a5, t5, s4
	j	.LBB0_82
.LBB0_81:                               # %join_stub199
                                        #   in Loop: Header=BB0_82 Depth=1
	vx_join	a6
	addi	a0, a0, 64
	add	a2, a2, a1
	addi	t0, t0, 2
	xor	a6, t0, a4
	seqz	a6, a6
	vx_pred_n	a6, a3
	bnez	a6, .LBB0_84
.LBB0_82:                               # =>This Inner Loop Header: Depth=1
	lw	a6, 164(sp)                     # 4-byte Folded Reload
	slt	a6, t0, a6
	and	a7, a5, a6
	vx_split_n	a6, a7
	beqz	a7, .LBB0_81
# %bb.83:                               #   in Loop: Header=BB0_82 Depth=1
	flw	fa5, 0(a0)
	fsw	fa5, 0(a2)
	j	.LBB0_81
.LBB0_84:
	lw	ra, 252(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 256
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
