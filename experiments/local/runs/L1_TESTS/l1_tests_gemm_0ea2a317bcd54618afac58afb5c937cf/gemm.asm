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
	lw	t5, 8(a0)
	lw	t0, 16(a0)
	lw	t2, 24(a0)
	lw	s8, 28(a0)
	lw	a6, 32(a0)
	sw	a1, 112(sp)                     # 4-byte Folded Spill
	sw	a1, 224(sp)
	sw	t5, 220(sp)
	sw	t0, 216(sp)
	sw	t2, 212(sp)
	sw	s8, 208(sp)
	sw	a6, 204(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 200(sp)
	#APP
	csrr	a1, 3287
	#NO_APP
	sw	a1, 196(sp)
	#APP
	csrr	ra, 3283
	#NO_APP
	#APP
	csrr	a4, 3295
	#NO_APP
	li	a2, 127
	slli	s3, ra, 2
	sub	a3, a2, ra
	add	a2, a4, s3
	srli	a3, a3, 4
	sw	a4, 116(sp)                     # 4-byte Folded Spill
	add	a4, s3, a4
	slli	a3, a3, 6
	add	a3, a3, a4
	addi	a3, a3, 64
	csrr	a4, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	addi	a2, a2, 64
	xor	a5, a2, a3
	seqz	a5, a5
	vx_pred_n	a5, a4
	beqz	a5, .LBB0_1
# %bb.2:
	#APP
	csrr	a4, 3280
	#NO_APP
	#APP
	csrr	a5, 3282
	#NO_APP
	addi	a2, a6, 15
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	slli	t6, a1, 3
	li	a3, 15
	andi	t4, ra, 7
	srli	s10, ra, 3
	bge	a3, a2, .LBB0_123
# %bb.3:
	sw	a5, 192(sp)                     # 4-byte Folded Spill
	sw	a4, 164(sp)                     # 4-byte Folded Spill
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	sw	zero, 188(sp)                   # 4-byte Folded Spill
	srai	t1, a2, 31
	lw	t0, 116(sp)                     # 4-byte Folded Reload
	addi	s1, t0, 512
	addi	s2, t0, 768
	srai	a5, t2, 31
	slti	t3, t2, 0
	lui	s0, 32768
	mv	a4, t2
	srli	t2, a0, 28
	slli	a3, a0, 4
	andi	a7, a6, 1
	sw	a7, 184(sp)                     # 4-byte Folded Spill
	andi	a7, ra, 12
	sw	a7, 104(sp)                     # 4-byte Folded Spill
	slli	a7, ra, 5
	sw	a7, 180(sp)                     # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	andi	s4, s3, 4
	lw	a7, 112(sp)                     # 4-byte Folded Reload
	andi	a7, a7, 3
	sw	a7, 56(sp)                      # 4-byte Folded Spill
	or	t6, t4, t6
	srli	s6, t4, 1
	slli	s7, t4, 1
	addi	a7, ra, -64
	sw	a7, 100(sp)                     # 4-byte Folded Spill
	addi	a7, ra, 48
	slli	a1, a1, 4
	mul	s3, s8, s10
	addi	s9, ra, 32
	sw	s10, 172(sp)                    # 4-byte Folded Spill
	addi	s10, ra, 16
	srli	t1, t1, 28
	not	t3, t3
	addi	s0, s0, -1
	addi	s11, a3, 16
	srli	s5, a7, 3
	slli	s3, s3, 1
	srli	s9, s9, 3
	srli	s10, s10, 3
	add	a2, a2, t1
	sltu	a0, a0, s0
	sltu	a7, s11, a3
	mul	t1, s8, s5
	add	s3, s3, a1
	and	a0, t3, a0
	mul	t3, s8, s9
	add	a7, t2, a7
	xor	t2, a7, a5
	sltu	a5, a5, a7
	mul	a7, s8, s10
	slli	t1, t1, 1
	slli	t3, t3, 1
	slli	a7, a7, 1
	add	t1, t1, a1
	add	t3, t3, a1
	add	a1, a7, a1
	slli	a7, s8, 5
	sw	a7, 96(sp)                      # 4-byte Folded Spill
	sw	a4, 108(sp)                     # 4-byte Folded Spill
	sltu	a7, a4, s11
	czero.eqz	a5, a5, t2
	czero.nez	a7, a7, t2
	slli	t2, ra, 1
	lui	a4, 524288
	addi	a4, a4, -8
	add	s3, t5, s3
	add	s0, t5, t1
	mv	t1, s5
	mv	s5, s3
	add	s11, t5, t3
	add	t5, t5, a1
	sw	a3, 8(sp)                       # 4-byte Folded Spill
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	or	a3, a1, a3
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	andi	a1, a1, 384
	or	a5, a7, a5
	add	a7, s1, s7
	add	t2, t2, t0
	lw	t3, 184(sp)                     # 4-byte Folded Reload
	seqz	t3, t3
	sw	t3, 88(sp)                      # 4-byte Folded Spill
	add	a1, t0, a1
	sw	a1, 84(sp)                      # 4-byte Folded Spill
	xori	a1, a5, 1
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	and	a0, a0, a1
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	mv	a1, s10
	sw	a3, 92(sp)                      # 4-byte Folded Spill
	addi	a3, a3, 2
	sw	a3, 52(sp)                      # 4-byte Folded Spill
	addi	s3, a7, 128
	addi	a0, t2, 608
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	srai	a2, a2, 4
	sw	a2, 72(sp)                      # 4-byte Folded Spill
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
	lw	t0, 172(sp)                     # 4-byte Folded Reload
	sw	ra, 168(sp)                     # 4-byte Folded Spill
	j	.LBB0_6
.LBB0_4:                                # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s11, t5
	#NO_APP
.LBB0_5:                                # %.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 4
	slli	a0, a0, 2
	addi	a5, a5, 1
	addi	t0, t0, 16
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	add	s0, s0, a2
	addi	t1, t1, 16
	add	s5, s5, a2
	andi	a1, a1, -32
	lw	a7, 84(sp)                      # 4-byte Folded Reload
	add	a1, a7, a1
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
	.insn r 11, 4, 0, zero, s11, t5
	#NO_APP
	lw	s11, 144(sp)                    # 4-byte Folded Reload
	add	s11, s11, a2
	addi	s9, s9, 16
	lw	t5, 140(sp)                     # 4-byte Folded Reload
	add	t5, t5, a2
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 16
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	beq	a5, a0, .LBB0_124
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
                                        #     Child Loop BB0_24 Depth 2
                                        #     Child Loop BB0_74 Depth 2
                                        #     Child Loop BB0_19 Depth 2
                                        #     Child Loop BB0_21 Depth 2
	sw	a5, 188(sp)                     # 4-byte Folded Spill
	slli	a5, a5, 4
	csrr	a0, tmask
	sw	a1, 152(sp)                     # 4-byte Folded Spill
	sw	t5, 140(sp)                     # 4-byte Folded Spill
	mv	a2, t5
	lw	t2, 76(sp)                      # 4-byte Folded Reload
	sw	s9, 156(sp)                     # 4-byte Folded Spill
	mv	t3, s9
	sw	s11, 144(sp)                    # 4-byte Folded Spill
	mv	s9, s11
	sw	s5, 148(sp)                     # 4-byte Folded Spill
	mv	s10, s5
	sw	t1, 160(sp)                     # 4-byte Folded Spill
	mv	s11, t1
	sw	s0, 180(sp)                     # 4-byte Folded Spill
	mv	ra, s0
	sw	t0, 176(sp)                     # 4-byte Folded Spill
	mv	t1, t0
	lw	t0, 100(sp)                     # 4-byte Folded Reload
	j	.LBB0_8
.LBB0_7:                                # %join_stub214
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	s0
	sh	a7, 0(t2)
	addi	a7, t0, 64
	addi	t1, t1, 8
	add	ra, ra, a3
	addi	s11, s11, 8
	add	s10, s10, a3
	add	s9, s9, a3
	addi	t3, t3, 8
	addi	t2, t2, 128
	add	a2, a2, a3
	sltu	t0, a7, t0
	xori	t5, t0, 1
	addi	a1, a1, 8
	vx_pred_n	t5, a0
	mv	t0, a7
	bnez	t5, .LBB0_16
.LBB0_8:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s0, 0
	slt	s5, t6, s8
	slt	a7, t1, a6
	and	t5, s5, a7
	vx_split_n	a7, t5
	beqz	t5, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=2
	add	t5, s10, s7
	lh	s0, 0(t5)
.LBB0_10:                               # %join_stub217
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	a7
	li	a7, 0
	sh	s0, -96(t2)
	slt	t5, a1, a6
	and	t5, s5, t5
	vx_split_n	s0, t5
	beqz	t5, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_8 Depth=2
	add	a7, a2, s7
	lh	a7, 0(a7)
.LBB0_12:                               # %join_stub216
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	s0
	li	s0, 0
	sh	a7, -64(t2)
	slt	a7, t3, a6
	and	t5, s5, a7
	vx_split_n	a7, t5
	beqz	t5, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_8 Depth=2
	add	t5, s9, s7
	lh	s0, 0(t5)
.LBB0_14:                               # %join_stub215
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	a7
	li	a7, 0
	sh	s0, -32(t2)
	slt	t5, s11, a6
	and	t5, s5, t5
	vx_split_n	s0, t5
	beqz	t5, .LBB0_7
# %bb.15:                               #   in Loop: Header=BB0_8 Depth=2
	add	a7, ra, s7
	lh	a7, 0(a7)
	j	.LBB0_7
.LBB0_16:                               #   in Loop: Header=BB0_6 Depth=1
	lw	s11, 164(sp)                    # 4-byte Folded Reload
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s11, a0
	#NO_APP
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	srli	a0, a0, 28
	addi	a1, a5, 16
	sltu	a2, a1, a5
	sltu	a1, a6, a1
	#APP
	csrr	a7, tid
	#NO_APP
	add	a0, a0, a2
	not	a1, a1
	seqz	a0, a0
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	and	a1, a2, a1
	and	a0, a1, a0
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	and	t0, a1, a0
	srli	a1, a7, 1
	andi	a0, a7, 1
	sw	a7, 136(sp)                     # 4-byte Folded Spill
	slli	a2, a7, 1
	lw	a7, 104(sp)                     # 4-byte Folded Reload
	add	a7, a1, a7
	addi	t1, a0, 2
	addi	t2, a0, 4
	addi	t3, a0, 6
	slli	a7, a7, 3
	or	s0, a7, a0
	addi	s5, a7, 16
	or	s9, a7, t1
	or	s10, a7, t2
	or	a7, a7, t3
	slli	s0, s0, 2
	or	t1, s5, t1
	or	t2, s5, t2
	or	t3, s5, t3
	or	s5, s5, a0
	slli	s9, s9, 2
	lw	t5, 116(sp)                     # 4-byte Folded Reload
	add	s0, t5, s0
	slli	s5, s5, 2
	add	s9, t5, s9
	slli	t1, t1, 2
	add	s5, t5, s5
	add	t1, t5, t1
	flw	ft0, 0(s0)
	flw	ft1, 0(s5)
	flw	ft2, 0(s9)
	flw	ft3, 0(t1)
	lw	t1, 92(sp)                      # 4-byte Folded Reload
	add	t1, a1, t1
	slli	s10, s10, 2
	slli	a7, a7, 2
	add	s10, t5, s10
	slli	t2, t2, 2
	add	a7, t5, a7
	slli	t3, t3, 2
	add	t2, t5, t2
	add	t3, t5, t3
	flw	ft4, 0(s10)
	flw	ft5, 0(t2)
	flw	ft6, 0(a7)
	flw	ft7, 0(t3)
	andi	s9, a2, 2
	mul	t3, t1, a6
	or	s5, s9, a5
	addi	t2, s9, 4
	beqz	t0, .LBB0_23
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	bnez	a2, .LBB0_23
# %bb.18:                               #   in Loop: Header=BB0_6 Depth=1
	csrr	t0, tmask
	lw	s10, 172(sp)                    # 4-byte Folded Reload
	mv	t1, s10
	lw	ra, 168(sp)                     # 4-byte Folded Reload
	mv	a2, ra
.LBB0_19:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a7, a2, a4
	andi	t5, t1, 4
	andi	s0, t1, 3
	or	t5, t5, s6
	or	s0, s0, s4
	slli	t5, t5, 3
	or	t5, t5, s0
	sltiu	s0, a2, 48
	addi	a2, a2, 16
	or	a7, a7, t4
	slli	a7, a7, 1
	add	a7, s1, a7
	lh	a7, 0(a7)
	addi	t1, t1, 2
	slli	t5, t5, 1
	add	t5, s2, t5
	sh	a7, 0(t5)
	vx_pred	s0, t0
	bnez	s0, .LBB0_19
# %bb.20:                               #   in Loop: Header=BB0_6 Depth=1
	slli	a2, t3, 1
	lw	s0, 192(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s11, s0
	#NO_APP
	slli	a7, s5, 1
	or	t0, t2, a5
	lw	t1, 52(sp)                      # 4-byte Folded Reload
	add	a1, t1, a1
	lw	t1, 112(sp)                     # 4-byte Folded Reload
	add	a2, t1, a2
	slli	t0, t0, 1
	mul	a1, a1, a6
	add	t3, a2, a7
	add	t5, a2, t0
	slli	a1, a1, 1
	add	t1, t1, a1
	add	a7, t1, a7
	add	t0, t1, t0
	flw	fs8, 0(t3)
	flw	fs9, 0(t5)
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
	.insn r 11, 4, 0, zero, s11, s0
	#NO_APP
	csrr	t0, tmask
	mv	t3, s10
	mv	s0, ra
.LBB0_21:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a7, s0, a4
	andi	t5, t3, 4
	andi	s5, t3, 3
	or	t5, t5, s6
	or	s5, s5, s4
	slli	t5, t5, 3
	or	t5, t5, s5
	sltiu	s5, s0, 48
	addi	s0, s0, 16
	slli	a7, a7, 1
	add	a7, s3, a7
	lh	a7, 0(a7)
	addi	t3, t3, 2
	slli	t5, t5, 1
	add	t5, s2, t5
	sh	a7, 0(t5)
	vx_pred	s5, t0
	bnez	s5, .LBB0_21
# %bb.22:                               #   in Loop: Header=BB0_6 Depth=1
	lw	t5, 192(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s11, t5
	#NO_APP
	addi	a5, a5, 8
	or	a7, s9, a5
	or	a5, t2, a5
	slli	a7, a7, 1
	slli	a5, a5, 1
	add	t0, a2, a7
	add	a2, a2, a5
	add	a7, t1, a7
	add	a5, t1, a5
	flw	fs8, 0(t0)
	flw	fs9, 0(a2)
	flw	fs10, 0(a7)
	flw	fs11, 0(a5)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s11, t5
	#NO_APP
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	lw	t1, 160(sp)                     # 4-byte Folded Reload
	lw	s9, 156(sp)                     # 4-byte Folded Reload
	lw	s5, 148(sp)                     # 4-byte Folded Reload
	lw	s0, 180(sp)                     # 4-byte Folded Reload
	lw	t0, 176(sp)                     # 4-byte Folded Reload
	j	.LBB0_5
.LBB0_23:                               #   in Loop: Header=BB0_6 Depth=1
	addi	a1, a5, 1
	slli	a2, t3, 1
	addi	t3, t1, 2
	or	s10, t2, a5
	lw	a5, 112(sp)                     # 4-byte Folded Reload
	add	t5, a5, a2
	mul	a2, t3, a6
	or	ra, s9, a1
	or	a1, t2, a1
	sw	a1, 128(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 1
	add	a2, a5, a2
	sw	a2, 184(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	lw	a2, 168(sp)                     # 4-byte Folded Reload
.LBB0_24:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a7, a2, a4
	andi	t0, a5, 4
	andi	t2, a5, 3
	or	t0, t0, s6
	or	t2, t2, s4
	slli	t0, t0, 3
	or	t0, t0, t2
	sltiu	t2, a2, 48
	addi	a2, a2, 16
	or	a7, a7, t4
	slli	a7, a7, 1
	add	a7, s1, a7
	lh	a7, 0(a7)
	addi	a5, a5, 2
	slli	t0, t0, 1
	add	t0, s2, t0
	sh	a7, 0(t0)
	vx_pred	t2, a1
	bnez	t2, .LBB0_24
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	li	t0, 0
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	slt	t2, t1, a1
	lw	s9, 192(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s11, s9
	#NO_APP
	slt	s11, s5, a6
	li	s0, 1
	and	a2, t2, s11
	vx_split_n	t1, a2
	slt	a1, ra, a6
	slli	a7, s5, 1
	sw	a7, 124(sp)                     # 4-byte Folded Spill
	sw	s5, 64(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_31
# %bb.26:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	xori	s5, a1, 1
	vx_split_n	a2, a1
	beqz	a1, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 124(sp)                     # 4-byte Folded Reload
	add	a5, t5, a5
	sw	a5, 48(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 3
	snez	s5, a5
	li	a5, 1
.LBB0_28:                               # %join_stub211
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	li	s0, 0
	li	t0, 0
	vx_split_n	a2, s5
	beqz	s5, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	lw	a7, 124(sp)                     # 4-byte Folded Reload
	add	a7, t5, a7
	lhu	t0, 0(a7)
	li	s0, 1
.LBB0_30:                               # %join_stub210
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
.LBB0_31:                               # %join_stub212
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	t5, 132(sp)                     # 4-byte Folded Spill
	vx_join	t1
	vx_split_n	t1, s0
                                        # implicit-def: $f24_f
	beqz	s0, .LBB0_35
# %bb.32:                               #   in Loop: Header=BB0_6 Depth=1
	li	a7, 0
	and	t5, t2, a1
	vx_split_n	a2, t5
	beqz	t5, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_6 Depth=1
	slli	a7, ra, 1
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	add	a7, t5, a7
	lh	a7, 0(a7)
	slli	a7, a7, 16
.LBB0_34:                               # %join_stub208
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	or	a2, a7, t0
	fmv.w.x	fs8, a2
.LBB0_35:                               # %join_stub209
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t1
	vx_split_n	a2, a5
	lw	a7, 132(sp)                     # 4-byte Folded Reload
	beqz	a5, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a5)
.LBB0_37:                               # %join_stub207
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	ra, 120(sp)                     # 4-byte Folded Spill
	vx_join	a2
	li	t1, 0
	li	t0, 0
	slt	ra, s10, a6
	li	s0, 1
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	slt	a5, a2, a6
	and	a2, t2, ra
	vx_split_n	s5, a2
	sw	s10, 68(sp)                     # 4-byte Folded Spill
	slli	s10, s10, 1
	beqz	a2, .LBB0_43
# %bb.38:                               #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	xori	a2, a5, 1
	vx_split_n	t0, a5
	beqz	a5, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_6 Depth=1
	add	a2, a7, s10
	sw	a2, 44(sp)                      # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	a2, a2
	li	t1, 1
.LBB0_40:                               # %join_stub205
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	li	s0, 0
	li	t0, 0
	vx_split_n	s9, a2
	beqz	a2, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	add	a2, a7, s10
	lhu	t0, 0(a2)
	li	s0, 1
.LBB0_42:                               # %join_stub204
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s9
	lw	s9, 192(sp)                     # 4-byte Folded Reload
.LBB0_43:                               # %join_stub206
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s5
	vx_split_n	s5, s0
                                        # implicit-def: $f25_f
	beqz	s0, .LBB0_47
# %bb.44:                               #   in Loop: Header=BB0_6 Depth=1
	li	a7, 0
	and	t5, t2, a5
	vx_split_n	a2, t5
	beqz	t5, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a7, 128(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 1
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	add	a7, t5, a7
	lh	a7, 0(a7)
	slli	a7, a7, 16
.LBB0_46:                               # %join_stub202
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	or	a2, a7, t0
	fmv.w.x	fs9, a2
.LBB0_47:                               # %join_stub203
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s5
	vx_split_n	a2, t1
	beqz	t1, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a7, 44(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a7)
.LBB0_49:                               # %join_stub201
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	li	t1, 0
	li	s5, 0
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	slt	t3, t3, a2
	and	a2, t3, s11
	vx_split_n	t0, a2
	li	s0, 1
	lw	s11, 164(sp)                    # 4-byte Folded Reload
	beqz	a2, .LBB0_55
# %bb.50:                               #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	xori	a2, a1, 1
	vx_split_n	s0, a1
	beqz	a1, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	lw	a7, 124(sp)                     # 4-byte Folded Reload
	add	a2, a2, a7
	sw	a2, 40(sp)                      # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	a2, a2
	li	t1, 1
.LBB0_52:                               # %join_stub199
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s0
	li	s0, 0
	li	s5, 0
	vx_split_n	s9, a2
	beqz	a2, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	lw	a7, 124(sp)                     # 4-byte Folded Reload
	add	a2, a2, a7
	lhu	s5, 0(a2)
	li	s0, 1
.LBB0_54:                               # %join_stub198
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s9
	lw	s9, 192(sp)                     # 4-byte Folded Reload
.LBB0_55:                               # %join_stub200
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	vx_split_n	t0, s0
                                        # implicit-def: $f26_f
	beqz	s0, .LBB0_59
# %bb.56:                               #   in Loop: Header=BB0_6 Depth=1
	li	a2, 0
	and	a7, t3, a1
	vx_split_n	a1, a7
	beqz	a7, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 1
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	add	a2, a7, a2
	lh	a2, 0(a2)
	slli	a2, a2, 16
.LBB0_58:                               # %join_stub196
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	or	a1, a2, s5
	fmv.w.x	fs10, a1
.LBB0_59:                               # %join_stub197
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	vx_split_n	a1, t1
	beqz	t1, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a2)
.LBB0_61:                               # %join_stub195
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	li	a1, 0
	li	t1, 0
	and	a2, t3, ra
	vx_split_n	t0, a2
	li	s0, 1
	lw	t5, 168(sp)                     # 4-byte Folded Reload
	lw	ra, 120(sp)                     # 4-byte Folded Reload
	beqz	a2, .LBB0_67
# %bb.62:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	xori	a2, a5, 1
	vx_split_n	t1, a5
	beqz	a5, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	add	a1, a1, s10
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	a2, a1
	li	a1, 1
.LBB0_64:                               # %join_stub193
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t1
	li	s0, 0
	li	t1, 0
	vx_split_n	s5, a2
	beqz	a2, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	add	s10, a2, s10
	lhu	t1, 0(s10)
	li	s0, 1
.LBB0_66:                               # %join_stub192
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s5
.LBB0_67:                               # %join_stub194
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	vx_split_n	t0, s0
                                        # implicit-def: $f27_f
	lw	s5, 172(sp)                     # 4-byte Folded Reload
	lw	s10, 68(sp)                     # 4-byte Folded Reload
	beqz	s0, .LBB0_71
# %bb.68:                               #   in Loop: Header=BB0_6 Depth=1
	li	a7, 0
	and	a5, t3, a5
	vx_split_n	a2, a5
	beqz	a5, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 128(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 1
	lw	a7, 184(sp)                     # 4-byte Folded Reload
	add	a5, a7, a5
	lh	a7, 0(a5)
	slli	a7, a7, 16
.LBB0_70:                               # %join_stub190
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	or	a2, a7, t1
	fmv.w.x	fs11, a2
.LBB0_71:                               # %join_stub191
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	vx_split_n	a2, a1
	beqz	a1, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a1)
.LBB0_73:                               # %join_stub189
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, s2, a1
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s11, s9
	#NO_APP
	csrr	a1, tmask
	mv	a5, s5
	mv	t0, t5
.LBB0_74:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a2, t0, a4
	andi	a7, a5, 4
	andi	t1, a5, 3
	or	a7, a7, s6
	or	t1, t1, s4
	slli	a7, a7, 3
	or	a7, a7, t1
	sltiu	t1, t0, 48
	addi	t0, t0, 16
	add	a2, a2, t4
	slli	a2, a2, 1
	add	a2, a2, s1
	lh	a2, 128(a2)
	addi	a5, a5, 2
	slli	a7, a7, 1
	add	a7, s2, a7
	sh	a2, 0(a7)
	vx_pred	t1, a1
	bnez	t1, .LBB0_74
# %bb.75:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	li	a5, 0
	#APP
	.insn r 11, 4, 0, zero, s11, s9
	#NO_APP
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	addi	a2, a2, 8
	addi	ra, ra, 8
	li	t1, 1
	slt	s11, a2, a6
	slt	s9, ra, a6
	and	a7, t2, s11
	vx_split_n	t0, a7
	slli	a2, a2, 1
	sw	a2, 124(sp)                     # 4-byte Folded Spill
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	beqz	a7, .LBB0_81
# %bb.76:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	xori	s0, s9, 1
	vx_split_n	a2, s9
	beqz	s9, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	add	a1, t5, a1
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	s0, a1
	li	a1, 1
.LBB0_78:                               # %join_stub187
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	li	t1, 0
	li	a5, 0
	vx_split_n	s5, s0
	beqz	s0, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	add	a2, t5, a2
	lhu	a5, 0(a2)
	li	t1, 1
.LBB0_80:                               # %join_stub186
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s5
.LBB0_81:                               # %join_stub188
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	vx_split_n	t0, t1
                                        # implicit-def: $f24_f
	beqz	t1, .LBB0_85
# %bb.82:                               #   in Loop: Header=BB0_6 Depth=1
	li	a7, 0
	and	t1, t2, s9
	vx_split_n	a2, t1
	beqz	t1, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_6 Depth=1
	slli	a7, ra, 1
	add	a7, t5, a7
	lh	a7, 0(a7)
	slli	a7, a7, 16
.LBB0_84:                               # %join_stub184
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	or	a2, a7, a5
	fmv.w.x	fs8, a2
.LBB0_85:                               # %join_stub185
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	vx_split_n	a2, a1
	beqz	a1, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a1)
.LBB0_87:                               # %join_stub183
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	ra, 120(sp)                     # 4-byte Folded Spill
	vx_join	a2
	li	t1, 0
	li	t0, 0
	addi	a1, s10, 8
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 8
	li	s0, 1
	slt	ra, a1, a6
	sw	a2, 128(sp)                     # 4-byte Folded Spill
	slt	s10, a2, a6
	and	a2, t2, ra
	vx_split_n	s5, a2
	slli	a1, a1, 1
	beqz	a2, .LBB0_93
# %bb.88:                               #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	xori	a5, s10, 1
	vx_split_n	a2, s10
	beqz	s10, .LBB0_90
# %bb.89:                               #   in Loop: Header=BB0_6 Depth=1
	add	a5, t5, a1
	sw	a5, 28(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 3
	snez	a5, a5
	li	t1, 1
.LBB0_90:                               # %join_stub181
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	li	s0, 0
	li	t0, 0
	vx_split_n	a2, a5
	beqz	a5, .LBB0_92
# %bb.91:                               #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	add	a5, t5, a1
	lhu	t0, 0(a5)
	li	s0, 1
.LBB0_92:                               # %join_stub180
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
.LBB0_93:                               # %join_stub182
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s5
	vx_split_n	s5, s0
                                        # implicit-def: $f25_f
	beqz	s0, .LBB0_97
# %bb.94:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	and	a7, t2, s10
	vx_split_n	a2, a7
	beqz	a7, .LBB0_96
# %bb.95:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 128(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 1
	add	a5, t5, a5
	lh	a5, 0(a5)
	slli	a5, a5, 16
.LBB0_96:                               # %join_stub178
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	or	a2, a5, t0
	fmv.w.x	fs9, a2
.LBB0_97:                               # %join_stub179
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s5
	vx_split_n	a2, t1
	lw	s5, 148(sp)                     # 4-byte Folded Reload
	beqz	t1, .LBB0_99
# %bb.98:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 28(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a5)
.LBB0_99:                               # %join_stub177
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	li	t1, 0
	li	t2, 0
	and	a2, t3, s11
	vx_split_n	t0, a2
	li	s0, 1
	lw	s11, 164(sp)                    # 4-byte Folded Reload
	beqz	a2, .LBB0_105
# %bb.100:                              #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	xori	a5, s9, 1
	vx_split_n	a2, s9
	beqz	s9, .LBB0_102
# %bb.101:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 184(sp)                     # 4-byte Folded Reload
	lw	a7, 124(sp)                     # 4-byte Folded Reload
	add	a5, a5, a7
	sw	a5, 24(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 3
	snez	a5, a5
	li	t1, 1
.LBB0_102:                              # %join_stub175
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	li	s0, 0
	li	t2, 0
	vx_split_n	a2, a5
	beqz	a5, .LBB0_104
# %bb.103:                              #   in Loop: Header=BB0_6 Depth=1
	li	t1, 0
	lw	a5, 184(sp)                     # 4-byte Folded Reload
	lw	a7, 124(sp)                     # 4-byte Folded Reload
	add	a5, a5, a7
	lhu	t2, 0(a5)
	li	s0, 1
.LBB0_104:                              # %join_stub174
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
.LBB0_105:                              # %join_stub176
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	vx_split_n	a2, s0
                                        # implicit-def: $f26_f
	beqz	s0, .LBB0_109
# %bb.106:                              #   in Loop: Header=BB0_6 Depth=1
	li	a7, 0
	and	t0, t3, s9
	vx_split_n	a5, t0
	beqz	t0, .LBB0_108
# %bb.107:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a7, 120(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 1
	lw	t0, 184(sp)                     # 4-byte Folded Reload
	add	a7, t0, a7
	lh	a7, 0(a7)
	slli	a7, a7, 16
.LBB0_108:                              # %join_stub172
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a5, a7, t2
	fmv.w.x	fs10, a5
.LBB0_109:                              # %join_stub173
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	vx_split_n	a2, t1
	lw	t5, 192(sp)                     # 4-byte Folded Reload
	lw	s9, 156(sp)                     # 4-byte Folded Reload
	lw	s0, 180(sp)                     # 4-byte Folded Reload
	beqz	t1, .LBB0_111
# %bb.110:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 24(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a5)
.LBB0_111:                              # %join_stub171
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	li	a2, 0
	li	t1, 0
	and	a5, t3, ra
	vx_split_n	t0, a5
	li	t2, 1
	lw	ra, 168(sp)                     # 4-byte Folded Reload
	beqz	a5, .LBB0_117
# %bb.112:                              #   in Loop: Header=BB0_6 Depth=1
	li	a2, 0
	xori	a5, s10, 1
	vx_split_n	t1, s10
	beqz	s10, .LBB0_114
# %bb.113:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	add	a2, a2, a1
	sw	a2, 20(sp)                      # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	a5, a2
	li	a2, 1
.LBB0_114:                              # %join_stub169
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t1
	li	t2, 0
	li	t1, 0
	vx_split_n	s0, a5
	beqz	a5, .LBB0_116
# %bb.115:                              #   in Loop: Header=BB0_6 Depth=1
	li	a2, 0
	lw	a5, 184(sp)                     # 4-byte Folded Reload
	add	a1, a5, a1
	lhu	t1, 0(a1)
	li	t2, 1
.LBB0_116:                              # %join_stub168
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s0
	lw	s0, 180(sp)                     # 4-byte Folded Reload
.LBB0_117:                              # %join_stub170
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	vx_split_n	a1, t2
                                        # implicit-def: $f27_f
	lw	t0, 176(sp)                     # 4-byte Folded Reload
	beqz	t2, .LBB0_121
# %bb.118:                              #   in Loop: Header=BB0_6 Depth=1
	li	a7, 0
	and	t0, t3, s10
	vx_split_n	a5, t0
	beqz	t0, .LBB0_120
# %bb.119:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a7, 128(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 1
	lw	t0, 184(sp)                     # 4-byte Folded Reload
	add	a7, t0, a7
	lh	a7, 0(a7)
	slli	a7, a7, 16
.LBB0_120:                              # %join_stub166
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a5, a7, t1
	fmv.w.x	fs11, a5
	lw	t0, 176(sp)                     # 4-byte Folded Reload
.LBB0_121:                              # %join_stub167
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	vx_split_n	a1, a2
	lw	s10, 172(sp)                    # 4-byte Folded Reload
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	lw	t1, 160(sp)                     # 4-byte Folded Reload
	beqz	a2, .LBB0_4
# %bb.122:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a2)
	j	.LBB0_4
.LBB0_123:
	slli	a0, a0, 4
	or	t6, t4, t6
	j	.LBB0_125
.LBB0_124:                              # %.loopexit21.loopexit
	lw	t2, 108(sp)                     # 4-byte Folded Reload
	lw	t0, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	a0, 8(sp)                       # 4-byte Folded Reload
.LBB0_125:                              # %.loopexit21
	lw	a7, 116(sp)                     # 4-byte Folded Reload
	add	a7, a7, s3
	add	a0, s10, a0
	slli	a1, t6, 2
	li	a2, 127
	sub	a4, a2, ra
	mul	a2, s8, a0
	slli	a2, a2, 2
	add	a2, a2, a1
	slli	a1, s8, 3
	add	a2, t0, a2
	csrr	a3, tmask
	srli	a4, a4, 3
	andi	a4, a4, -2
	add	a4, a0, a4
	addi	a4, a4, 2
	slt	a5, t6, s8
	j	.LBB0_127
.LBB0_126:                              # %join_stub213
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
	slt	a6, a0, t2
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
