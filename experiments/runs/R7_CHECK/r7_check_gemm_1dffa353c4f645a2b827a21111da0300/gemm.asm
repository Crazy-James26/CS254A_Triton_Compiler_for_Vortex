	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -272
	sw	ra, 268(sp)                     # 4-byte Folded Spill
	sw	a0, 228(sp)
	lw	a1, 0(a0)
	lw	s5, 8(a0)
	lw	t2, 16(a0)
	lw	t1, 24(a0)
	lw	s8, 28(a0)
	lw	a6, 32(a0)
	sw	a1, 112(sp)                     # 4-byte Folded Spill
	sw	a1, 224(sp)
	sw	s5, 220(sp)
	sw	t2, 216(sp)
	sw	t1, 212(sp)
	sw	s8, 208(sp)
	sw	a6, 204(sp)
	#APP
	csrr	a2, 3286
	#NO_APP
	sw	a2, 200(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 196(sp)
	#APP
	csrr	s11, 3283
	#NO_APP
	#APP
	csrr	a4, 3295
	#NO_APP
	li	a1, 127
	slli	t3, s11, 2
	sub	a3, a1, s11
	add	a1, a4, t3
	srli	a3, a3, 4
	sw	a4, 116(sp)                     # 4-byte Folded Spill
	add	a4, t3, a4
	slli	a3, a3, 6
	add	a3, a3, a4
	addi	a3, a3, 64
	csrr	a4, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a1)
	addi	a1, a1, 64
	xor	a5, a1, a3
	seqz	a5, a5
	vx_pred_n	a5, a4
	beqz	a5, .LBB0_1
# %bb.2:
	#APP
	csrr	a4, 3280
	#NO_APP
	#APP
	csrr	a3, 3282
	#NO_APP
	addi	a7, a6, 15
	sw	a3, 192(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a4, a3
	#NO_APP
	slli	t0, a0, 3
	li	a3, 15
	andi	t4, s11, 7
	srli	ra, s11, 3
	bge	a3, a7, .LBB0_123
# %bb.3:
	sw	a4, 184(sp)                     # 4-byte Folded Spill
	sw	t2, 16(sp)                      # 4-byte Folded Spill
	sw	zero, 188(sp)                   # 4-byte Folded Spill
	srai	a5, a7, 31
	lui	s10, 524288
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	addi	s1, a1, 512
	addi	s2, a1, 768
	slti	s3, t1, 0
	srli	a4, a2, 28
	slli	a2, a2, 4
	andi	a1, a6, 1
	sw	a1, 180(sp)                     # 4-byte Folded Spill
	andi	a1, s11, 12
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	slli	a1, s11, 5
	sw	a1, 176(sp)                     # 4-byte Folded Spill
	sw	t3, 12(sp)                      # 4-byte Folded Spill
	andi	s4, t3, 4
	lw	t2, 112(sp)                     # 4-byte Folded Reload
	andi	t2, t2, 3
	sw	t2, 56(sp)                      # 4-byte Folded Spill
	or	t5, t4, t0
	srli	s6, t4, 1
	slli	s7, t4, 1
	addi	t0, s11, -64
	sw	t0, 100(sp)                     # 4-byte Folded Spill
	addi	t0, s11, 48
	slli	a0, a0, 4
	slli	t2, s8, 5
	sw	t2, 96(sp)                      # 4-byte Folded Spill
	mv	t6, t1
	mul	t1, s8, ra
	addi	t2, s11, 32
	slli	a1, s11, 1
	sw	a1, 172(sp)                     # 4-byte Folded Spill
	addi	s0, s11, 16
	srli	a1, a5, 28
	addi	s10, s10, -8
	not	a3, s3
	addi	s3, a2, 16
	mv	a5, s5
	srli	s5, t0, 3
	slli	t1, t1, 1
	srli	t3, t2, 3
	srli	s9, s0, 3
	add	a1, a7, a1
	sltu	s0, s3, a2
	sw	t6, 108(sp)                     # 4-byte Folded Spill
	sltu	t0, t6, s3
	mul	t2, s8, s5
	add	t1, t1, a0
	add	a4, a4, s0
	mul	t6, s8, t3
	not	t0, t0
	and	a7, a3, t0
	mul	t0, s8, s9
	slli	t2, t2, 1
	slli	t6, t6, 1
	slli	t0, t0, 1
	add	t2, t2, a0
	add	s0, t6, a0
	add	a0, t0, a0
	mv	t0, s5
	sw	a2, 8(sp)                       # 4-byte Folded Spill
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	or	t6, a3, a2
	lw	a2, 176(sp)                     # 4-byte Folded Reload
	andi	a3, a2, 384
	seqz	a4, a4
	and	a2, a7, a4
	sw	a2, 88(sp)                      # 4-byte Folded Spill
	add	a4, s1, s7
	lw	s3, 116(sp)                     # 4-byte Folded Reload
	lw	a7, 172(sp)                     # 4-byte Folded Reload
	add	a7, a7, s3
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	seqz	a2, a2
	sw	a2, 84(sp)                      # 4-byte Folded Spill
	lw	a2, 188(sp)                     # 4-byte Folded Reload
	add	a3, s3, a3
	sw	a3, 80(sp)                      # 4-byte Folded Spill
	add	t1, a5, t1
	add	s5, a5, t2
	mv	t2, t3
	add	t3, a5, s0
	add	a5, a5, a0
	sw	t6, 92(sp)                      # 4-byte Folded Spill
	addi	t6, t6, 2
	sw	t6, 52(sp)                      # 4-byte Folded Spill
	addi	s0, a4, 128
	addi	a0, a7, 608
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	srai	a1, a1, 4
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	mv	a1, s9
	slli	a3, s8, 4
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
	mv	t6, ra
	sw	s11, 124(sp)                    # 4-byte Folded Spill
	sw	ra, 168(sp)                     # 4-byte Folded Spill
	j	.LBB0_6
.LBB0_4:                                # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a7, 192(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s9, a7
	#NO_APP
	lw	a2, 188(sp)                     # 4-byte Folded Reload
.LBB0_5:                                # %.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 4
	slli	a0, a0, 2
	addi	a2, a2, 1
	addi	t6, t6, 16
	lw	a4, 96(sp)                      # 4-byte Folded Reload
	add	s5, s5, a4
	addi	t0, t0, 16
	add	t1, t1, a4
	andi	a1, a1, -32
	lw	a5, 80(sp)                      # 4-byte Folded Reload
	add	a1, a5, a1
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
	.insn r 11, 4, 0, zero, s9, a7
	#NO_APP
	lw	t3, 144(sp)                     # 4-byte Folded Reload
	add	t3, t3, a4
	addi	t2, t2, 16
	lw	a5, 140(sp)                     # 4-byte Folded Reload
	add	a5, a5, a4
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 16
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	beq	a2, a0, .LBB0_124
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #     Child Loop BB0_74 Depth 2
                                        #     Child Loop BB0_19 Depth 2
                                        #     Child Loop BB0_21 Depth 2
	sw	a2, 188(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 4
	csrr	a0, tmask
	sw	a1, 156(sp)                     # 4-byte Folded Spill
	sw	a5, 140(sp)                     # 4-byte Folded Spill
	mv	a4, a5
	lw	a5, 76(sp)                      # 4-byte Folded Reload
	sw	t2, 160(sp)                     # 4-byte Folded Spill
	sw	t3, 144(sp)                     # 4-byte Folded Spill
	sw	t1, 152(sp)                     # 4-byte Folded Spill
	mv	s9, t1
	sw	t0, 164(sp)                     # 4-byte Folded Spill
	mv	s11, t0
	sw	s5, 148(sp)                     # 4-byte Folded Spill
	mv	ra, s5
	sw	t6, 172(sp)                     # 4-byte Folded Spill
	mv	t1, t6
	lw	t0, 100(sp)                     # 4-byte Folded Reload
	j	.LBB0_8
.LBB0_7:                                # %join_stub216
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	s3
	sh	a7, 0(a5)
	addi	a7, t0, 64
	addi	t1, t1, 8
	add	ra, ra, a3
	addi	s11, s11, 8
	add	s9, s9, a3
	add	t3, t3, a3
	addi	t2, t2, 8
	addi	a5, a5, 128
	add	a4, a4, a3
	sltu	t0, a7, t0
	xori	t6, t0, 1
	addi	a1, a1, 8
	vx_pred_n	t6, a0
	mv	t0, a7
	bnez	t6, .LBB0_16
.LBB0_8:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s3, 0
	slt	s5, t5, s8
	slt	a7, t1, a6
	and	t6, s5, a7
	vx_split_n	a7, t6
	beqz	t6, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=2
	add	t6, s9, s7
	lh	s3, 0(t6)
.LBB0_10:                               # %join_stub219
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	a7
	li	a7, 0
	sh	s3, -96(a5)
	slt	t6, a1, a6
	and	t6, s5, t6
	vx_split_n	s3, t6
	beqz	t6, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_8 Depth=2
	add	a7, a4, s7
	lh	a7, 0(a7)
.LBB0_12:                               # %join_stub218
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	s3
	li	s3, 0
	sh	a7, -64(a5)
	slt	a7, t2, a6
	and	t6, s5, a7
	vx_split_n	a7, t6
	beqz	t6, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_8 Depth=2
	add	t6, t3, s7
	lh	s3, 0(t6)
.LBB0_14:                               # %join_stub217
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	a7
	li	a7, 0
	sh	s3, -32(a5)
	slt	t6, s11, a6
	and	t6, s5, t6
	vx_split_n	s3, t6
	beqz	t6, .LBB0_7
# %bb.15:                               #   in Loop: Header=BB0_8 Depth=2
	add	a7, ra, s7
	lh	a7, 0(a7)
	j	.LBB0_7
.LBB0_16:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	lw	ra, 192(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, ra
	#NO_APP
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	srli	a0, a0, 28
	addi	a1, a2, 16
	sltu	a4, a1, a2
	sltu	a1, a6, a1
	#APP
	csrr	a5, tid
	#NO_APP
	add	a0, a0, a4
	not	a1, a1
	seqz	a0, a0
	lw	a4, 84(sp)                      # 4-byte Folded Reload
	and	a1, a4, a1
	and	a0, a1, a0
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	and	t0, a1, a0
	srli	a1, a5, 1
	andi	a0, a5, 1
	sw	a5, 136(sp)                     # 4-byte Folded Spill
	slli	a5, a5, 1
	lw	a4, 104(sp)                     # 4-byte Folded Reload
	add	a4, a1, a4
	addi	a7, a0, 2
	addi	t1, a0, 4
	addi	t2, a0, 6
	slli	a4, a4, 3
	or	t3, a4, a0
	addi	s3, a4, 16
	or	s5, a4, a7
	or	s9, a4, t1
	or	a4, a4, t2
	slli	t3, t3, 2
	or	a7, s3, a7
	or	s11, s3, t1
	or	t2, s3, t2
	or	t1, s3, a0
	slli	s5, s5, 2
	lw	t6, 116(sp)                     # 4-byte Folded Reload
	add	t3, t6, t3
	slli	t1, t1, 2
	add	s5, t6, s5
	slli	a7, a7, 2
	add	t1, t6, t1
	add	a7, t6, a7
	flw	ft0, 0(t3)
	flw	ft1, 0(t1)
	flw	ft2, 0(s5)
	flw	ft3, 0(a7)
	lw	t1, 92(sp)                      # 4-byte Folded Reload
	add	t1, a1, t1
	slli	s9, s9, 2
	slli	a4, a4, 2
	add	s9, t6, s9
	slli	s11, s11, 2
	add	a4, t6, a4
	slli	t2, t2, 2
	add	s11, t6, s11
	add	t2, t6, t2
	flw	ft4, 0(s9)
	flw	ft5, 0(s11)
	flw	ft6, 0(a4)
	flw	ft7, 0(t2)
	andi	a5, a5, 2
	mul	t2, t1, a6
	or	s9, a5, a2
	addi	a4, a5, 4
	beqz	t0, .LBB0_23
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a7, 56(sp)                      # 4-byte Folded Reload
	bnez	a7, .LBB0_23
# %bb.18:                               #   in Loop: Header=BB0_6 Depth=1
	mv	s5, s9
	csrr	t0, tmask
	lw	ra, 168(sp)                     # 4-byte Folded Reload
	mv	t1, ra
	lw	s11, 124(sp)                    # 4-byte Folded Reload
	mv	t3, s11
.LBB0_19:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a7, t3, s10
	andi	t6, t1, 4
	andi	s3, t1, 3
	or	t6, t6, s6
	or	s3, s3, s4
	slli	t6, t6, 3
	or	t6, t6, s3
	sltiu	s3, t3, 48
	addi	t3, t3, 16
	or	a7, a7, t4
	slli	a7, a7, 1
	add	a7, s1, a7
	lh	a7, 0(a7)
	addi	t1, t1, 2
	slli	t6, t6, 1
	add	t6, s2, t6
	sh	a7, 0(t6)
	vx_pred	s3, t0
	bnez	s3, .LBB0_19
# %bb.20:                               #   in Loop: Header=BB0_6 Depth=1
	slli	t1, t2, 1
	lw	s9, 184(sp)                     # 4-byte Folded Reload
	lw	s3, 192(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s9, s3
	#NO_APP
	slli	a7, s5, 1
	or	t0, a4, a2
	lw	t2, 52(sp)                      # 4-byte Folded Reload
	add	a1, t2, a1
	lw	t2, 112(sp)                     # 4-byte Folded Reload
	add	t1, t2, t1
	slli	t0, t0, 1
	mul	a1, a1, a6
	add	t3, t1, a7
	add	t6, t1, t0
	slli	a1, a1, 1
	add	t2, t2, a1
	add	a7, t2, a7
	add	t0, t2, t0
	flw	fs8, 0(t3)
	flw	fs9, 0(t6)
	flw	fs10, 0(a7)
	flw	fs11, 0(t0)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, s2, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, s3
	#NO_APP
	csrr	t0, tmask
	mv	t3, ra
	mv	s3, s11
.LBB0_21:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a7, s3, s10
	andi	t6, t3, 4
	andi	s5, t3, 3
	or	t6, t6, s6
	or	s5, s5, s4
	slli	t6, t6, 3
	or	t6, t6, s5
	sltiu	s5, s3, 48
	addi	s3, s3, 16
	slli	a7, a7, 1
	add	a7, s0, a7
	lh	a7, 0(a7)
	addi	t3, t3, 2
	slli	t6, t6, 1
	add	t6, s2, t6
	sh	a7, 0(t6)
	vx_pred	s5, t0
	bnez	s5, .LBB0_21
# %bb.22:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a7, 192(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s9, a7
	#NO_APP
	addi	a2, a2, 8
	or	a5, a5, a2
	or	a2, a4, a2
	slli	a5, a5, 1
	slli	a2, a2, 1
	add	a4, t1, a5
	add	t1, t1, a2
	add	a5, t2, a5
	add	a2, t2, a2
	flw	fs8, 0(a4)
	flw	fs9, 0(t1)
	flw	fs10, 0(a5)
	flw	fs11, 0(a2)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s9, a7
	#NO_APP
	lw	a2, 188(sp)                     # 4-byte Folded Reload
	lw	t0, 164(sp)                     # 4-byte Folded Reload
	lw	t2, 160(sp)                     # 4-byte Folded Reload
	lw	t1, 152(sp)                     # 4-byte Folded Reload
	lw	s5, 148(sp)                     # 4-byte Folded Reload
	lw	t6, 172(sp)                     # 4-byte Folded Reload
	j	.LBB0_5
.LBB0_23:                               #   in Loop: Header=BB0_6 Depth=1
	addi	a1, a2, 1
	slli	a7, t2, 1
	addi	t2, t1, 2
	or	a2, a4, a2
	sw	a2, 120(sp)                     # 4-byte Folded Spill
	lw	t0, 112(sp)                     # 4-byte Folded Reload
	add	a7, t0, a7
	sw	a7, 176(sp)                     # 4-byte Folded Spill
	mul	a2, t2, a6
	or	a5, a5, a1
	sw	a5, 128(sp)                     # 4-byte Folded Spill
	or	a1, a4, a1
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 1
	add	a2, t0, a2
	sw	a2, 180(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	lw	s11, 124(sp)                    # 4-byte Folded Reload
	mv	a4, s11
.LBB0_24:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a5, a4, s10
	andi	a7, a2, 4
	andi	t0, a2, 3
	or	a7, a7, s6
	or	t0, t0, s4
	slli	a7, a7, 3
	or	a7, a7, t0
	sltiu	t0, a4, 48
	addi	a4, a4, 16
	or	a5, a5, t4
	slli	a5, a5, 1
	add	a5, s1, a5
	lh	a5, 0(a5)
	addi	a2, a2, 2
	slli	a7, a7, 1
	add	a7, s2, a7
	sh	a5, 0(a7)
	vx_pred	t0, a1
	bnez	t0, .LBB0_24
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	slt	a2, t1, a1
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, ra
	#NO_APP
	slt	a4, s9, a6
	li	s3, 1
	and	a7, a2, a4
	vx_split_n	t1, a7
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	slt	a1, a1, a6
	slli	ra, s9, 1
	beqz	a7, .LBB0_31
# %bb.26:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	xori	s5, a1, 1
	vx_split_n	t0, a1
	beqz	a1, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	add	a5, a5, ra
	sw	a5, 48(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 3
	snez	s5, a5
	li	a5, 1
.LBB0_28:                               # %join_stub213
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	li	s3, 0
	li	t0, 0
	vx_split_n	t3, s5
	beqz	s5, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	lw	a7, 176(sp)                     # 4-byte Folded Reload
	add	a7, a7, ra
	lhu	t0, 0(a7)
	li	s3, 1
.LBB0_30:                               # %join_stub212
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t3
.LBB0_31:                               # %join_stub214
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t1
	vx_split_n	t1, s3
                                        # implicit-def: $f24_f
	beqz	s3, .LBB0_35
# %bb.32:                               #   in Loop: Header=BB0_6 Depth=1
	li	t3, 0
	and	t6, a2, a1
	vx_split_n	a7, t6
	beqz	t6, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_6 Depth=1
	lw	t3, 128(sp)                     # 4-byte Folded Reload
	slli	t3, t3, 1
	lw	t6, 176(sp)                     # 4-byte Folded Reload
	add	t3, t6, t3
	lh	t3, 0(t3)
	slli	t3, t3, 16
.LBB0_34:                               # %join_stub210
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a7
	or	a7, t3, t0
	fmv.w.x	fs8, a7
.LBB0_35:                               # %join_stub211
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t1
	vx_split_n	a7, a5
	beqz	a5, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a5)
.LBB0_37:                               # %join_stub209
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	ra, 64(sp)                      # 4-byte Folded Spill
	sw	s9, 68(sp)                      # 4-byte Folded Spill
	vx_join	a7
	li	t1, 0
	li	t0, 0
	lw	ra, 120(sp)                     # 4-byte Folded Reload
	slt	s9, ra, a6
	li	s3, 1
	lw	a5, 132(sp)                     # 4-byte Folded Reload
	slt	a5, a5, a6
	and	a7, a2, s9
	vx_split_n	s5, a7
	slli	ra, ra, 1
	beqz	a7, .LBB0_43
# %bb.38:                               #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	xori	t3, a5, 1
	vx_split_n	t0, a5
	beqz	a5, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a7, 176(sp)                     # 4-byte Folded Reload
	add	a7, a7, ra
	sw	a7, 44(sp)                      # 4-byte Folded Spill
	andi	a7, a7, 3
	snez	t3, a7
	li	t1, 1
.LBB0_40:                               # %join_stub207
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	li	s3, 0
	li	t0, 0
	vx_split_n	s11, t3
	beqz	t3, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	lw	a7, 176(sp)                     # 4-byte Folded Reload
	add	a7, a7, ra
	lhu	t0, 0(a7)
	li	s3, 1
.LBB0_42:                               # %join_stub206
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s11
	lw	s11, 124(sp)                    # 4-byte Folded Reload
.LBB0_43:                               # %join_stub208
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s5
	vx_split_n	s5, s3
                                        # implicit-def: $f25_f
	beqz	s3, .LBB0_47
# %bb.44:                               #   in Loop: Header=BB0_6 Depth=1
	li	t3, 0
	and	t6, a2, a5
	vx_split_n	a7, t6
	beqz	t6, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_6 Depth=1
	lw	t3, 132(sp)                     # 4-byte Folded Reload
	slli	t3, t3, 1
	lw	t6, 176(sp)                     # 4-byte Folded Reload
	add	t3, t6, t3
	lh	t3, 0(t3)
	slli	t3, t3, 16
.LBB0_46:                               # %join_stub204
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a7
	or	a7, t3, t0
	fmv.w.x	fs9, a7
.LBB0_47:                               # %join_stub205
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s5
	vx_split_n	a7, t1
	beqz	t1, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_6 Depth=1
	lw	t0, 44(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(t0)
.LBB0_49:                               # %join_stub203
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a7
	li	t1, 0
	li	t0, 0
	lw	a7, 108(sp)                     # 4-byte Folded Reload
	slt	t2, t2, a7
	and	a7, t2, a4
	vx_split_n	a4, a7
	li	s3, 1
	beqz	a7, .LBB0_55
# %bb.50:                               #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	xori	t3, a1, 1
	vx_split_n	t0, a1
	beqz	a1, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a7, 180(sp)                     # 4-byte Folded Reload
	lw	t1, 64(sp)                      # 4-byte Folded Reload
	add	a7, a7, t1
	sw	a7, 40(sp)                      # 4-byte Folded Spill
	andi	a7, a7, 3
	snez	t3, a7
	li	t1, 1
.LBB0_52:                               # %join_stub201
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	li	s3, 0
	li	t0, 0
	vx_split_n	s5, t3
	beqz	t3, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	lw	a7, 180(sp)                     # 4-byte Folded Reload
	lw	t0, 64(sp)                      # 4-byte Folded Reload
	add	a7, a7, t0
	lhu	t0, 0(a7)
	li	s3, 1
.LBB0_54:                               # %join_stub200
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s5
.LBB0_55:                               # %join_stub202
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	vx_split_n	a4, s3
                                        # implicit-def: $f26_f
	beqz	s3, .LBB0_59
# %bb.56:                               #   in Loop: Header=BB0_6 Depth=1
	li	a7, 0
	and	t3, t2, a1
	vx_split_n	a1, t3
	beqz	t3, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a7, 128(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 1
	lw	t3, 180(sp)                     # 4-byte Folded Reload
	add	a7, t3, a7
	lh	a7, 0(a7)
	slli	a7, a7, 16
.LBB0_58:                               # %join_stub198
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	or	a1, a7, t0
	fmv.w.x	fs10, a1
.LBB0_59:                               # %join_stub199
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	vx_split_n	a1, t1
	beqz	t1, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a4, 40(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a4)
.LBB0_61:                               # %join_stub197
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	li	a1, 0
	li	t0, 0
	and	a7, t2, s9
	vx_split_n	a4, a7
	li	t1, 1
	lw	t6, 184(sp)                     # 4-byte Folded Reload
	lw	s5, 68(sp)                      # 4-byte Folded Reload
	beqz	a7, .LBB0_67
# %bb.62:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	xori	t3, a5, 1
	vx_split_n	t0, a5
	beqz	a5, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	add	a1, a1, ra
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	t3, a1
	li	a1, 1
.LBB0_64:                               # %join_stub195
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	li	t1, 0
	li	t0, 0
	vx_split_n	s3, t3
	beqz	t3, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	lw	a7, 180(sp)                     # 4-byte Folded Reload
	add	ra, a7, ra
	lhu	t0, 0(ra)
	li	t1, 1
.LBB0_66:                               # %join_stub194
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s3
.LBB0_67:                               # %join_stub196
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	vx_split_n	a4, t1
                                        # implicit-def: $f27_f
	lw	t3, 168(sp)                     # 4-byte Folded Reload
	lw	s3, 192(sp)                     # 4-byte Folded Reload
	beqz	t1, .LBB0_71
# %bb.68:                               #   in Loop: Header=BB0_6 Depth=1
	li	a7, 0
	and	t1, t2, a5
	vx_split_n	a5, t1
	beqz	t1, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a7, 132(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 1
	lw	t1, 180(sp)                     # 4-byte Folded Reload
	add	a7, t1, a7
	lh	a7, 0(a7)
	slli	a7, a7, 16
.LBB0_70:                               # %join_stub192
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a5, a7, t0
	fmv.w.x	fs11, a5
.LBB0_71:                               # %join_stub193
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	vx_split_n	a4, a1
	beqz	a1, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a1)
.LBB0_73:                               # %join_stub191
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, s2, a1
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	csrr	a1, tmask
	mv	a4, t3
	mv	a5, s11
.LBB0_74:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a7, a5, s10
	andi	t0, a4, 4
	andi	t1, a4, 3
	or	t0, t0, s6
	or	t1, t1, s4
	slli	t0, t0, 3
	or	t0, t0, t1
	sltiu	t1, a5, 48
	addi	a5, a5, 16
	add	a7, a7, t4
	slli	a7, a7, 1
	add	a7, a7, s1
	lh	a7, 128(a7)
	addi	a4, a4, 2
	slli	t0, t0, 1
	add	t0, s2, t0
	sh	a7, 0(t0)
	vx_pred	t1, a1
	bnez	t1, .LBB0_74
# %bb.75:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	li	a5, 0
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	addi	a7, s5, 8
	lw	a4, 128(sp)                     # 4-byte Folded Reload
	addi	s9, a4, 8
	li	t1, 1
	slt	a4, a7, a6
	slt	t3, s9, a6
	and	t6, a2, a4
	vx_split_n	t0, t6
	slli	a0, a7, 1
	beqz	t6, .LBB0_81
# %bb.76:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	xori	s3, t3, 1
	vx_split_n	a5, t3
	beqz	t3, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	add	a1, a1, a0
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	s3, a1
	li	a1, 1
.LBB0_78:                               # %join_stub189
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	li	t1, 0
	li	a5, 0
	vx_split_n	s5, s3
	beqz	s3, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	add	a5, a5, a0
	lhu	a5, 0(a5)
	li	t1, 1
.LBB0_80:                               # %join_stub188
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s5
.LBB0_81:                               # %join_stub190
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	vx_split_n	t0, t1
                                        # implicit-def: $f24_f
	lw	t6, 172(sp)                     # 4-byte Folded Reload
	beqz	t1, .LBB0_85
# %bb.82:                               #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	and	t6, a2, t3
	vx_split_n	a7, t6
	beqz	t6, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_6 Depth=1
	slli	t1, s9, 1
	lw	t6, 176(sp)                     # 4-byte Folded Reload
	add	t1, t6, t1
	lh	t1, 0(t1)
	slli	t1, t1, 16
.LBB0_84:                               # %join_stub186
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a7
	or	a5, t1, a5
	fmv.w.x	fs8, a5
	lw	t6, 172(sp)                     # 4-byte Folded Reload
.LBB0_85:                               # %join_stub187
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	vx_split_n	a5, a1
	beqz	a1, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a1)
.LBB0_87:                               # %join_stub185
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	s9, 128(sp)                     # 4-byte Folded Spill
	vx_join	a5
	li	t1, 0
	li	t0, 0
	lw	ra, 120(sp)                     # 4-byte Folded Reload
	addi	ra, ra, 8
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 8
	li	s3, 1
	slt	s9, ra, a6
	sw	a1, 172(sp)                     # 4-byte Folded Spill
	slt	a1, a1, a6
	and	a5, a2, s9
	vx_split_n	s5, a5
	slli	ra, ra, 1
	beqz	a5, .LBB0_93
# %bb.88:                               #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	xori	a5, a1, 1
	vx_split_n	t0, a1
	beqz	a1, .LBB0_90
# %bb.89:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	add	a5, a5, ra
	sw	a5, 28(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 3
	snez	a5, a5
	li	t1, 1
.LBB0_90:                               # %join_stub183
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	li	s3, 0
	li	t0, 0
	vx_split_n	s11, a5
	beqz	a5, .LBB0_92
# %bb.91:                               #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	add	a5, a5, ra
	lhu	t0, 0(a5)
	li	s3, 1
.LBB0_92:                               # %join_stub182
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s11
	lw	s11, 124(sp)                    # 4-byte Folded Reload
.LBB0_93:                               # %join_stub184
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s5
	vx_split_n	s5, s3
                                        # implicit-def: $f25_f
	beqz	s3, .LBB0_97
# %bb.94:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	and	a7, a2, a1
	vx_split_n	a2, a7
	beqz	a7, .LBB0_96
# %bb.95:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 1
	lw	a7, 176(sp)                     # 4-byte Folded Reload
	add	a5, a7, a5
	lh	a5, 0(a5)
	slli	a5, a5, 16
.LBB0_96:                               # %join_stub180
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	or	a2, a5, t0
	fmv.w.x	fs9, a2
.LBB0_97:                               # %join_stub181
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s5
	vx_split_n	a2, t1
	lw	s5, 148(sp)                     # 4-byte Folded Reload
	beqz	t1, .LBB0_99
# %bb.98:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 28(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a5)
.LBB0_99:                               # %join_stub179
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	li	a2, 0
	li	t0, 0
	and	a5, t2, a4
	vx_split_n	a4, a5
	li	t1, 1
	beqz	a5, .LBB0_105
# %bb.100:                              #   in Loop: Header=BB0_6 Depth=1
	li	a2, 0
	xori	a5, t3, 1
	vx_split_n	t0, t3
	beqz	t3, .LBB0_102
# %bb.101:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	add	a2, a2, a0
	sw	a2, 24(sp)                      # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	a5, a2
	li	a2, 1
.LBB0_102:                              # %join_stub177
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	li	t1, 0
	li	t0, 0
	vx_split_n	s3, a5
	beqz	a5, .LBB0_104
# %bb.103:                              #   in Loop: Header=BB0_6 Depth=1
	li	a2, 0
	lw	a5, 180(sp)                     # 4-byte Folded Reload
	add	a5, a5, a0
	lhu	t0, 0(a5)
	li	t1, 1
.LBB0_104:                              # %join_stub176
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s3
.LBB0_105:                              # %join_stub178
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	vx_split_n	a4, t1
                                        # implicit-def: $f26_f
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	beqz	t1, .LBB0_109
# %bb.106:                              #   in Loop: Header=BB0_6 Depth=1
	li	a7, 0
	and	t1, t2, t3
	vx_split_n	a5, t1
	beqz	t1, .LBB0_108
# %bb.107:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a7, 128(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 1
	lw	t1, 180(sp)                     # 4-byte Folded Reload
	add	a7, t1, a7
	lh	a7, 0(a7)
	slli	a7, a7, 16
.LBB0_108:                              # %join_stub174
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a5, a7, t0
	fmv.w.x	fs10, a5
.LBB0_109:                              # %join_stub175
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	vx_split_n	a4, a2
	beqz	a2, .LBB0_111
# %bb.110:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a2)
.LBB0_111:                              # %join_stub173
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	li	a2, 0
	li	t0, 0
	and	a5, t2, s9
	vx_split_n	a4, a5
	li	t1, 1
	lw	s9, 184(sp)                     # 4-byte Folded Reload
	beqz	a5, .LBB0_117
# %bb.112:                              #   in Loop: Header=BB0_6 Depth=1
	li	a2, 0
	xori	a5, a1, 1
	vx_split_n	t0, a1
	beqz	a1, .LBB0_114
# %bb.113:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	add	a2, a2, ra
	sw	a2, 20(sp)                      # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	a5, a2
	li	a2, 1
.LBB0_114:                              # %join_stub171
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	li	t1, 0
	li	t0, 0
	vx_split_n	t3, a5
	beqz	a5, .LBB0_116
# %bb.115:                              #   in Loop: Header=BB0_6 Depth=1
	li	a2, 0
	lw	a5, 180(sp)                     # 4-byte Folded Reload
	add	ra, a5, ra
	lhu	t0, 0(ra)
	li	t1, 1
.LBB0_116:                              # %join_stub170
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t3
.LBB0_117:                              # %join_stub172
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	vx_split_n	a4, t1
                                        # implicit-def: $f27_f
	lw	ra, 168(sp)                     # 4-byte Folded Reload
	beqz	t1, .LBB0_121
# %bb.118:                              #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	and	a7, t2, a1
	vx_split_n	a1, a7
	beqz	a7, .LBB0_120
# %bb.119:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 1
	lw	a7, 180(sp)                     # 4-byte Folded Reload
	add	a5, a7, a5
	lh	a5, 0(a5)
	slli	a5, a5, 16
.LBB0_120:                              # %join_stub168
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	or	a1, a5, t0
	fmv.w.x	fs11, a1
.LBB0_121:                              # %join_stub169
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	vx_split_n	a1, a2
	lw	t0, 164(sp)                     # 4-byte Folded Reload
	lw	t2, 160(sp)                     # 4-byte Folded Reload
	lw	t1, 152(sp)                     # 4-byte Folded Reload
	beqz	a2, .LBB0_4
# %bb.122:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a2)
	j	.LBB0_4
.LBB0_123:
	slli	a0, a2, 4
	or	t5, t4, t0
	j	.LBB0_125
.LBB0_124:                              # %.loopexit23.loopexit
	lw	t1, 108(sp)                     # 4-byte Folded Reload
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	lw	t3, 12(sp)                      # 4-byte Folded Reload
	lw	a0, 8(sp)                       # 4-byte Folded Reload
.LBB0_125:                              # %.loopexit23
	lw	a7, 116(sp)                     # 4-byte Folded Reload
	add	a7, a7, t3
	add	a0, ra, a0
	slli	a1, t5, 2
	li	a2, 127
	sub	a4, a2, s11
	mul	a2, s8, a0
	slli	a2, a2, 2
	add	a2, a2, a1
	slli	a1, s8, 3
	add	a2, t2, a2
	csrr	a3, tmask
	srli	a4, a4, 3
	andi	a4, a4, -2
	add	a4, a0, a4
	addi	a4, a4, 2
	slt	a5, t5, s8
	j	.LBB0_127
.LBB0_126:                              # %join_stub215
                                        #   in Loop: Header=BB0_127 Depth=1
	vx_join	a6
	addi	a7, a7, 64
	add	a2, a2, a1
	addi	a0, a0, 2
	xor	a6, a0, a4
	seqz	a6, a6
	vx_pred_n	a6, a3
	bnez	a6, .LBB0_129
.LBB0_127:                              # =>This Inner Loop Header: Depth=1
	slt	a6, a0, t1
	and	t0, a5, a6
	vx_split_n	a6, t0
	beqz	t0, .LBB0_126
# %bb.128:                              #   in Loop: Header=BB0_127 Depth=1
	flw	fa5, 0(a7)
	fsw	fa5, 0(a2)
	j	.LBB0_126
.LBB0_129:
	lw	ra, 268(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 272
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
