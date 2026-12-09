	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -288
	sw	ra, 284(sp)                     # 4-byte Folded Spill
	sw	a0, 216(sp)
	lw	a2, 0(a0)
	lw	a1, 8(a0)
	lw	t0, 16(a0)
	lw	ra, 24(a0)
	lw	s9, 28(a0)
	lw	a7, 32(a0)
	sw	a2, 80(sp)                      # 4-byte Folded Spill
	sw	a2, 212(sp)
	sw	a1, 208(sp)
	sw	t0, 204(sp)
	sw	ra, 200(sp)
	sw	s9, 196(sp)
	sw	a7, 192(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 188(sp)
	#APP
	csrr	a2, 3287
	#NO_APP
	sw	a2, 184(sp)
	#APP
	csrr	s6, 3283
	#NO_APP
	#APP
	csrr	a5, 3295
	#NO_APP
	li	a3, 127
	slli	s1, s6, 2
	sub	a4, a3, s6
	add	a3, a5, s1
	srli	a4, a4, 4
	sw	a5, 84(sp)                      # 4-byte Folded Spill
	add	a5, s1, a5
	slli	a4, a4, 6
	add	a4, a4, a5
	addi	a4, a4, 64
	csrr	a5, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	a6, a3, a4
	seqz	a6, a6
	vx_pred_n	a6, a5
	beqz	a6, .LBB0_1
# %bb.2:
	#APP
	csrr	t2, 3280
	#NO_APP
	#APP
	csrr	t3, 3282
	#NO_APP
	addi	a4, a7, 63
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	slli	t4, a2, 3
	li	a3, 63
	andi	s5, s6, 7
	srli	s10, s6, 3
	bge	a3, a4, .LBB0_75
# %bb.3:
	sw	t0, 24(sp)                      # 4-byte Folded Spill
	sw	zero, 124(sp)                   # 4-byte Folded Spill
	srai	t1, a4, 31
	lw	a3, 84(sp)                      # 4-byte Folded Reload
	addi	s0, a3, 1536
	srai	a6, ra, 31
	mv	a3, a1
	slti	t5, ra, 0
	lui	t6, 32768
	srli	t0, a0, 28
	slli	a1, a0, 4
	andi	a5, a7, 1
	sw	a5, 176(sp)                     # 4-byte Folded Spill
	andi	a5, s6, 12
	slli	s2, s6, 5
	sw	s2, 172(sp)                     # 4-byte Folded Spill
	sw	s1, 16(sp)                      # 4-byte Folded Spill
	andi	s2, s1, 4
	lw	s1, 80(sp)                      # 4-byte Folded Reload
	andi	s1, s1, 3
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	t2, 132(sp)                     # 4-byte Folded Spill
	or	t2, s5, t4
	srli	s4, s5, 1
	slli	s5, s5, 1
	addi	t4, s6, 48
	slli	a2, a2, 4
	slli	s1, s9, 7
	sw	s1, 72(sp)                      # 4-byte Folded Spill
	slli	s7, s9, 4
	mul	s1, s9, s10
	addi	s3, s6, 32
	sw	s10, 128(sp)                    # 4-byte Folded Spill
	mv	s10, s6
	slli	s6, s6, 1
	addi	s8, s10, 16
	srli	t1, t1, 26
	not	t5, t5
	addi	t6, t6, -1
	sw	s9, 32(sp)                      # 4-byte Folded Spill
	addi	s9, a1, 16
	srli	s11, t4, 3
	slli	s1, s1, 1
	srli	s3, s3, 3
	srli	s8, s8, 3
	add	a4, a4, t1
	sw	a4, 168(sp)                     # 4-byte Folded Spill
	sltu	a0, a0, t6
	sltu	t1, s9, a1
	lw	t4, 32(sp)                      # 4-byte Folded Reload
	mul	t4, t4, s11
	add	s1, s1, a2
	and	a4, t5, a0
	lw	t5, 32(sp)                      # 4-byte Folded Reload
	mul	t5, t5, s3
	add	t0, t0, t1
	xor	t1, t0, a6
	sltu	a6, a6, t0
	lw	t0, 32(sp)                      # 4-byte Folded Reload
	mul	t0, t0, s8
	slli	t4, t4, 1
	slli	t5, t5, 1
	slli	t0, t0, 1
	add	a0, t4, a2
	add	t5, t5, a2
	add	a2, t0, a2
	addi	t0, s10, -16
	sw	t0, 180(sp)                     # 4-byte Folded Spill
	sltu	t0, ra, s9
	lw	s9, 32(sp)                      # 4-byte Folded Reload
	czero.eqz	a6, a6, t1
	czero.nez	t0, t0, t1
	lw	t1, 128(sp)                     # 4-byte Folded Reload
	slli	t1, t1, 4
	add	t4, a3, s1
	mv	s1, s3
	mv	t6, s11
	add	s3, a3, a0
	add	t5, a3, t5
	add	s11, a3, a2
	li	a0, 511
	or	a2, t0, a6
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	sw	a5, 76(sp)                      # 4-byte Folded Spill
	or	t0, a5, a1
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	andi	a5, a1, 384
	lw	a3, 84(sp)                      # 4-byte Folded Reload
	add	s6, s6, a3
	or	a6, t1, s5
	sw	s10, 20(sp)                     # 4-byte Folded Spill
	sub	a1, a0, s10
	lw	s10, 128(sp)                    # 4-byte Folded Reload
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	seqz	a0, a0
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	add	a5, a3, a5
	mv	t1, a3
	sw	a5, 60(sp)                      # 4-byte Folded Spill
	lw	a3, 124(sp)                     # 4-byte Folded Reload
	xori	a2, a2, 1
	and	a2, a4, a2
	sw	a2, 56(sp)                      # 4-byte Folded Spill
	mv	a4, s11
	mv	a2, s8
	sw	t0, 68(sp)                      # 4-byte Folded Spill
	addi	t0, t0, 2
	sw	t0, 28(sp)                      # 4-byte Folded Spill
	addi	a0, s6, 608
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	add	a6, a6, t1
	mv	s11, t2
	lw	t2, 132(sp)                     # 4-byte Folded Reload
	srli	a1, a1, 3
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	srai	a0, a0, 6
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	addi	a0, a6, 512
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	andi	a1, a1, -8
	add	a1, s10, a1
	addi	a1, a1, 8
	sw	a1, 40(sp)                      # 4-byte Folded Spill
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
	mv	s6, s10
	j	.LBB0_6
.LBB0_4:                                # %.loopexit.loopexit203
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	s9, 32(sp)                      # 4-byte Folded Reload
	lw	t4, 108(sp)                     # 4-byte Folded Reload
	lw	s3, 104(sp)                     # 4-byte Folded Reload
	lw	t5, 100(sp)                     # 4-byte Folded Reload
	lw	a4, 96(sp)                      # 4-byte Folded Reload
.LBB0_5:                                # %.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	slli	a0, a0, 4
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	slli	a1, a1, 2
	lw	a3, 124(sp)                     # 4-byte Folded Reload
	addi	a3, a3, 1
	addi	s6, s6, 64
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	add	s3, s3, a2
	lw	t6, 120(sp)                     # 4-byte Folded Reload
	addi	t6, t6, 64
	add	t4, t4, a2
	andi	a0, a0, -32
	lw	a5, 60(sp)                      # 4-byte Folded Reload
	add	a0, a5, a0
	add	a0, a0, a1
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	add	t5, t5, a2
	lw	s1, 116(sp)                     # 4-byte Folded Reload
	addi	s1, s1, 64
	add	a4, a4, a2
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 64
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	beq	a3, a0, .LBB0_76
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
                                        #     Child Loop BB0_25 Depth 2
                                        #       Child Loop BB0_26 Depth 3
                                        #     Child Loop BB0_19 Depth 2
                                        #       Child Loop BB0_20 Depth 3
	sw	a3, 124(sp)                     # 4-byte Folded Spill
	slli	a5, a3, 6
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	add	a0, a0, a5
	csrr	a1, tmask
	sw	a2, 112(sp)                     # 4-byte Folded Spill
	sw	a4, 96(sp)                      # 4-byte Folded Spill
	mv	a3, a4
	lw	a4, 52(sp)                      # 4-byte Folded Reload
	sw	s1, 116(sp)                     # 4-byte Folded Spill
	mv	a6, s1
	sw	t5, 100(sp)                     # 4-byte Folded Spill
	mv	t0, t5
	sw	t4, 108(sp)                     # 4-byte Folded Spill
	sw	t6, 120(sp)                     # 4-byte Folded Spill
	mv	t1, t6
	sw	s3, 104(sp)                     # 4-byte Folded Spill
	mv	t6, s3
	sw	s6, 176(sp)                     # 4-byte Folded Spill
	mv	s1, s6
	j	.LBB0_8
.LBB0_7:                                # %join_stub266
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	t5
	sh	s6, 0(a4)
	addi	s1, s1, 8
	add	t6, t6, s7
	addi	t1, t1, 8
	add	t4, t4, s7
	add	t0, t0, s7
	addi	a6, a6, 8
	addi	a4, a4, 128
	add	a3, a3, s7
	addi	a2, a2, 8
	xor	t5, s1, a0
	seqz	t5, t5
	vx_pred_n	t5, a1
	bnez	t5, .LBB0_16
.LBB0_8:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s3, 0
	slt	t5, s11, s9
	slt	s6, s1, a7
	and	s8, t5, s6
	vx_split_n	s6, s8
	beqz	s8, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=2
	add	s3, t4, s5
	lh	s3, 0(s3)
.LBB0_10:                               # %join_stub269
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	s6
	li	s6, 0
	sh	s3, -96(a4)
	slt	s3, a2, a7
	and	s8, t5, s3
	vx_split_n	s3, s8
	beqz	s8, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_8 Depth=2
	add	s6, a3, s5
	lh	s6, 0(s6)
.LBB0_12:                               # %join_stub268
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	s3
	li	s3, 0
	sh	s6, -64(a4)
	slt	s6, a6, a7
	and	s8, t5, s6
	vx_split_n	s6, s8
	beqz	s8, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_8 Depth=2
	add	s3, t0, s5
	lh	s3, 0(s3)
.LBB0_14:                               # %join_stub267
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	s6
	li	s6, 0
	sh	s3, -32(a4)
	slt	s3, t1, a7
	and	s3, t5, s3
	vx_split_n	t5, s3
	beqz	s3, .LBB0_7
# %bb.15:                               #   in Loop: Header=BB0_8 Depth=2
	add	s3, t6, s5
	lh	s6, 0(s3)
	j	.LBB0_7
.LBB0_16:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a0, 124(sp)                     # 4-byte Folded Reload
	srli	a0, a0, 26
	addi	a1, a5, 64
	sltu	a2, a1, a5
	sltu	a1, a7, a1
	#APP
	csrr	s1, tid
	#NO_APP
	add	a0, a0, a2
	not	a1, a1
	seqz	a0, a0
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	and	a1, a2, a1
	and	a1, a1, a0
	srli	a0, s1, 1
	andi	t6, s1, 1
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	add	a2, a0, a2
	addi	a3, t6, 2
	addi	a4, t6, 4
	addi	a6, t6, 6
	slli	a2, a2, 3
	or	t0, a2, t6
	addi	t1, a2, 16
	or	t4, a2, a3
	or	t5, a2, a4
	or	a2, a2, a6
	slli	t0, t0, 2
	or	a3, t1, a3
	or	a4, t1, a4
	or	a6, t1, a6
	sw	t6, 88(sp)                      # 4-byte Folded Spill
	or	t1, t1, t6
	slli	t4, t4, 2
	lw	t6, 84(sp)                      # 4-byte Folded Reload
	add	t0, t6, t0
	slli	t1, t1, 2
	add	t4, t6, t4
	slli	a3, a3, 2
	add	t1, t6, t1
	add	a3, t6, a3
	flw	ft0, 0(t0)
	flw	ft1, 0(t1)
	flw	ft2, 0(t4)
	flw	ft3, 0(a3)
	lw	a3, 56(sp)                      # 4-byte Folded Reload
	and	a1, a3, a1
	slli	t5, t5, 2
	slli	a2, a2, 2
	add	t5, t6, t5
	slli	a4, a4, 2
	add	a2, t6, a2
	slli	a6, a6, 2
	add	a4, t6, a4
	add	a6, t6, a6
	flw	ft4, 0(t5)
	flw	ft5, 0(a4)
	flw	ft6, 0(a2)
	flw	ft7, 0(a6)
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	add	a3, a0, a2
	sw	s1, 92(sp)                      # 4-byte Folded Spill
	slli	a2, s1, 1
	andi	a2, a2, 2
	sw	a3, 172(sp)                     # 4-byte Folded Spill
	mul	a3, a3, a7
	beqz	a1, .LBB0_23
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	bnez	a1, .LBB0_23
# %bb.18:                               #   in Loop: Header=BB0_6 Depth=1
	slli	a3, a3, 1
	lw	a4, 28(sp)                      # 4-byte Folded Reload
	add	a4, a4, a0
	lw	a6, 80(sp)                      # 4-byte Folded Reload
	add	a0, a6, a3
	mul	a3, a4, a7
	slli	a3, a3, 1
	add	a3, a6, a3
	lw	a4, 44(sp)                      # 4-byte Folded Reload
	lw	s6, 176(sp)                     # 4-byte Folded Reload
.LBB0_19:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_20 Depth 3
	mv	a6, a1
	csrr	a1, tmask
	mv	t0, a4
	mv	t1, s10
	lw	t4, 180(sp)                     # 4-byte Folded Reload
.LBB0_20:                               #   Parent Loop BB0_6 Depth=1
                                        #     Parent Loop BB0_19 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	t5, 0(t0)
	andi	t6, t1, 4
	andi	s1, t1, 3
	addi	t4, t4, 16
	addi	t1, t1, 2
	addi	t0, t0, 32
	or	t6, t6, s4
	or	s1, s1, s2
	slli	t6, t6, 3
	or	t6, t6, s1
	sltiu	s1, t4, 48
	slli	t6, t6, 1
	add	t6, s0, t6
	sh	t5, 0(t6)
	vx_pred	s1, a1
	bnez	s1, .LBB0_20
# %bb.21:                               #   in Loop: Header=BB0_19 Depth=2
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	add	a1, a6, a5
	or	a1, a1, a2
	slli	a1, a1, 1
	add	t0, a0, a1
	addi	t1, a1, 8
	add	a1, a3, a1
	add	t4, a0, t1
	add	t1, a3, t1
	flw	fs8, 0(t0)
	flw	fs9, 0(t4)
	flw	fs10, 0(a1)
	flw	fs11, 0(t1)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, s0, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	addi	a1, a6, 8
	addi	a4, a4, 128
	li	t0, 56
	bltu	a6, t0, .LBB0_19
# %bb.22:                               # %.loopexit.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	t4, 108(sp)                     # 4-byte Folded Reload
	lw	s3, 104(sp)                     # 4-byte Folded Reload
	lw	t5, 100(sp)                     # 4-byte Folded Reload
	lw	a4, 96(sp)                      # 4-byte Folded Reload
	j	.LBB0_5
.LBB0_23:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	addi	a4, a5, 1
	slli	a0, a3, 1
	addi	a3, a2, 4
	lw	a6, 172(sp)                     # 4-byte Folded Reload
	addi	a6, a6, 2
	or	t0, a2, a5
	sw	t0, 164(sp)                     # 4-byte Folded Spill
	lw	t0, 80(sp)                      # 4-byte Folded Reload
	add	a0, t0, a0
	sw	a6, 168(sp)                     # 4-byte Folded Spill
	mul	a6, a6, a7
	or	a2, a2, a4
	sw	a2, 160(sp)                     # 4-byte Folded Spill
	or	a5, a3, a5
	sw	a5, 156(sp)                     # 4-byte Folded Spill
	slli	a5, a6, 1
	add	a5, t0, a5
	or	a3, a3, a4
	sw	a3, 152(sp)                     # 4-byte Folded Spill
	lw	s9, 44(sp)                      # 4-byte Folded Reload
	j	.LBB0_25
.LBB0_24:                               # %join_stub
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a2
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, s0, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	addi	a1, s1, 8
	addi	s9, s9, 128
	li	a2, 56
	bgeu	s1, a2, .LBB0_4
.LBB0_25:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_26 Depth 3
	mv	s1, a1
	csrr	a1, tmask
	mv	a2, s9
	mv	a3, s10
	lw	a4, 180(sp)                     # 4-byte Folded Reload
.LBB0_26:                               #   Parent Loop BB0_6 Depth=1
                                        #     Parent Loop BB0_25 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lh	a6, 0(a2)
	andi	t0, a3, 4
	andi	t1, a3, 3
	addi	a4, a4, 16
	addi	a3, a3, 2
	addi	a2, a2, 32
	or	t0, t0, s4
	or	t1, t1, s2
	slli	t0, t0, 3
	or	t0, t0, t1
	sltiu	t1, a4, 48
	slli	t0, t0, 1
	add	t0, s0, t0
	sh	a6, 0(t0)
	vx_pred	t1, a1
	bnez	t1, .LBB0_26
# %bb.27:                               #   in Loop: Header=BB0_25 Depth=2
	li	a3, 0
	li	a6, 0
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	slt	t6, a1, ra
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	or	t0, s1, a1
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	or	a1, s1, a1
	li	t5, 1
	slt	a2, t0, a7
	slt	a4, a1, a7
	and	t4, t6, a2
	vx_split_n	t1, t4
	slli	t0, t0, 1
	beqz	t4, .LBB0_33
# %bb.28:                               #   in Loop: Header=BB0_25 Depth=2
	li	a3, 0
	xori	t4, a4, 1
	vx_split_n	a6, a4
	beqz	a4, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_25 Depth=2
	add	a3, a0, t0
	sw	a3, 148(sp)                     # 4-byte Folded Spill
	andi	a3, a3, 3
	snez	t4, a3
	li	a3, 1
.LBB0_30:                               # %join_stub263
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a6
	li	t5, 0
	li	a6, 0
	vx_split_n	s3, t4
	beqz	t4, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_25 Depth=2
	li	a3, 0
	add	a6, a0, t0
	lhu	a6, 0(a6)
	li	t5, 1
.LBB0_32:                               # %join_stub262
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	s3
.LBB0_33:                               # %join_stub264
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t1
	vx_split_n	t1, t5
                                        # implicit-def: $f24_f
	beqz	t5, .LBB0_37
# %bb.34:                               #   in Loop: Header=BB0_25 Depth=2
	li	t5, 0
	and	s3, t6, a4
	vx_split_n	t4, s3
	beqz	s3, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_25 Depth=2
	slli	t5, a1, 1
	add	t5, a0, t5
	lh	t5, 0(t5)
	slli	t5, t5, 16
.LBB0_36:                               # %join_stub260
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t4
	or	a6, t5, a6
	fmv.w.x	fs8, a6
.LBB0_37:                               # %join_stub261
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t1
	vx_split_n	a6, a3
	beqz	a3, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_25 Depth=2
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a3)
.LBB0_39:                               # %join_stub259
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a6
	mv	t2, s11
	li	t1, 0
	li	s8, 0
	lw	a3, 156(sp)                     # 4-byte Folded Reload
	or	a3, s1, a3
	lw	a6, 152(sp)                     # 4-byte Folded Reload
	or	s3, s1, a6
	li	t4, 1
	slt	s6, a3, a7
	slt	a6, s3, a7
	and	s11, t6, s6
	vx_split_n	t5, s11
	slli	a3, a3, 1
	beqz	s11, .LBB0_45
# %bb.40:                               #   in Loop: Header=BB0_25 Depth=2
	mv	s10, ra
	li	t1, 0
	xori	ra, a6, 1
	vx_split_n	t4, a6
	beqz	a6, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_25 Depth=2
	add	t1, a0, a3
	sw	t1, 144(sp)                     # 4-byte Folded Spill
	andi	t1, t1, 3
	snez	ra, t1
	li	t1, 1
.LBB0_42:                               # %join_stub257
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t4
	li	t4, 0
	li	s8, 0
	vx_split_n	s11, ra
	beqz	ra, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_25 Depth=2
	li	t1, 0
	add	t4, a0, a3
	lhu	s8, 0(t4)
	li	t4, 1
.LBB0_44:                               # %join_stub256
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	s11
	mv	ra, s10
	lw	s10, 128(sp)                    # 4-byte Folded Reload
.LBB0_45:                               # %join_stub258
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t5
	vx_split_n	t5, t4
                                        # implicit-def: $f25_f
	beqz	t4, .LBB0_49
# %bb.46:                               #   in Loop: Header=BB0_25 Depth=2
	li	s11, 0
	and	t6, t6, a6
	vx_split_n	t4, t6
	beqz	t6, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_25 Depth=2
	slli	t6, s3, 1
	add	t6, a0, t6
	lh	s11, 0(t6)
	slli	s11, s11, 16
.LBB0_48:                               # %join_stub254
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t4
	or	t4, s11, s8
	fmv.w.x	fs9, t4
.LBB0_49:                               # %join_stub255
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t5
	vx_split_n	t4, t1
	mv	s11, t2
	beqz	t1, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_25 Depth=2
	lw	t1, 144(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(t1)
.LBB0_51:                               # %join_stub253
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t4
	li	t1, 0
	li	s8, 0
	lw	t4, 168(sp)                     # 4-byte Folded Reload
	slt	t6, t4, ra
	and	t5, t6, a2
	vx_split_n	a2, t5
	li	t4, 1
	beqz	t5, .LBB0_57
# %bb.52:                               #   in Loop: Header=BB0_25 Depth=2
	li	t1, 0
	xori	t5, a4, 1
	vx_split_n	t4, a4
	beqz	a4, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_25 Depth=2
	add	t1, a5, t0
	sw	t1, 140(sp)                     # 4-byte Folded Spill
	andi	t1, t1, 3
	snez	t5, t1
	li	t1, 1
.LBB0_54:                               # %join_stub251
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t4
	li	t4, 0
	li	s8, 0
	vx_split_n	s11, t5
	beqz	t5, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_25 Depth=2
	li	t1, 0
	add	t0, a5, t0
	lhu	s8, 0(t0)
	li	t4, 1
.LBB0_56:                               # %join_stub250
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	s11
	mv	s11, t2
.LBB0_57:                               # %join_stub252
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a2
	vx_split_n	a2, t4
                                        # implicit-def: $f26_f
	lw	t2, 132(sp)                     # 4-byte Folded Reload
	beqz	t4, .LBB0_61
# %bb.58:                               #   in Loop: Header=BB0_25 Depth=2
	li	t0, 0
	and	t4, t6, a4
	vx_split_n	a4, t4
	beqz	t4, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_25 Depth=2
	slli	a1, a1, 1
	add	a1, a5, a1
	lh	t0, 0(a1)
	slli	t0, t0, 16
.LBB0_60:                               # %join_stub248
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a4
	or	a1, t0, s8
	fmv.w.x	fs10, a1
.LBB0_61:                               # %join_stub249
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a2
	vx_split_n	a1, t1
	beqz	t1, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_25 Depth=2
	lw	a2, 140(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a2)
.LBB0_63:                               # %join_stub247
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a1
	li	a1, 0
	li	a4, 0
	and	t1, t6, s6
	vx_split_n	a2, t1
	li	t0, 1
	lw	s6, 176(sp)                     # 4-byte Folded Reload
	beqz	t1, .LBB0_69
# %bb.64:                               #   in Loop: Header=BB0_25 Depth=2
	li	a1, 0
	xori	t1, a6, 1
	vx_split_n	a4, a6
	beqz	a6, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_25 Depth=2
	add	a1, a5, a3
	sw	a1, 136(sp)                     # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	t1, a1
	li	a1, 1
.LBB0_66:                               # %join_stub245
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a4
	li	t0, 0
	li	a4, 0
	vx_split_n	t4, t1
	beqz	t1, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_25 Depth=2
	li	a1, 0
	add	a3, a5, a3
	lhu	a4, 0(a3)
	li	t0, 1
.LBB0_68:                               # %join_stub244
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t4
.LBB0_69:                               # %join_stub246
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a2
	vx_split_n	a2, t0
                                        # implicit-def: $f27_f
	beqz	t0, .LBB0_73
# %bb.70:                               #   in Loop: Header=BB0_25 Depth=2
	li	t0, 0
	and	a6, t6, a6
	vx_split_n	a3, a6
	beqz	a6, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_25 Depth=2
	slli	s3, s3, 1
	add	s3, a5, s3
	lh	t0, 0(s3)
	slli	t0, t0, 16
.LBB0_72:                               # %join_stub242
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a3
	or	a3, t0, a4
	fmv.w.x	fs11, a3
.LBB0_73:                               # %join_stub243
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a2
	vx_split_n	a2, a1
	beqz	a1, .LBB0_24
# %bb.74:                               #   in Loop: Header=BB0_25 Depth=2
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a1)
	j	.LBB0_24
.LBB0_75:
	slli	a1, a0, 4
	or	s11, s5, t4
	j	.LBB0_77
.LBB0_76:                               # %.loopexit22.loopexit
	lw	t0, 24(sp)                      # 4-byte Folded Reload
	lw	s6, 20(sp)                      # 4-byte Folded Reload
	lw	s1, 16(sp)                      # 4-byte Folded Reload
	lw	a1, 12(sp)                      # 4-byte Folded Reload
.LBB0_77:                               # %.loopexit22
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	add	a0, a0, s1
	add	a1, s10, a1
	slli	a2, s11, 2
	li	a3, 127
	sub	a5, a3, s6
	mul	a3, s9, a1
	slli	a3, a3, 2
	add	a3, a3, a2
	slli	a2, s9, 3
	add	a3, t0, a3
	csrr	a4, tmask
	srli	a5, a5, 3
	andi	a5, a5, -2
	add	a5, a1, a5
	addi	a5, a5, 2
	slt	a6, s11, s9
	j	.LBB0_79
.LBB0_78:                               # %join_stub265
                                        #   in Loop: Header=BB0_79 Depth=1
	vx_join	a7
	addi	a0, a0, 64
	add	a3, a3, a2
	addi	a1, a1, 2
	xor	a7, a1, a5
	seqz	a7, a7
	vx_pred_n	a7, a4
	bnez	a7, .LBB0_81
.LBB0_79:                               # =>This Inner Loop Header: Depth=1
	slt	a7, a1, ra
	and	t0, a6, a7
	vx_split_n	a7, t0
	beqz	t0, .LBB0_78
# %bb.80:                               #   in Loop: Header=BB0_79 Depth=1
	flw	fa5, 0(a0)
	fsw	fa5, 0(a3)
	j	.LBB0_78
.LBB0_81:
	lw	ra, 284(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 288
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
