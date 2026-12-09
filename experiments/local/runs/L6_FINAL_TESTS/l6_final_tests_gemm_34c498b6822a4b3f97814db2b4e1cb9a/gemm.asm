	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -320
	sw	ra, 316(sp)                     # 4-byte Folded Spill
	sw	a0, 276(sp)
	lw	a2, 0(a0)
	lw	a1, 8(a0)
	lw	t2, 16(a0)
	lw	t0, 24(a0)
	lw	a3, 28(a0)
	lw	a7, 32(a0)
	sw	a2, 180(sp)                     # 4-byte Folded Spill
	sw	a2, 272(sp)
	sw	a1, 268(sp)
	sw	t2, 264(sp)
	sw	t0, 260(sp)
	sw	a3, 240(sp)                     # 4-byte Folded Spill
	sw	a3, 256(sp)
	sw	a7, 252(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 248(sp)
	#APP
	csrr	a2, 3287
	#NO_APP
	sw	a2, 244(sp)
	#APP
	csrr	s2, 3283
	#NO_APP
	#APP
	csrr	a5, 3295
	#NO_APP
	li	a3, 127
	slli	t1, s2, 2
	sub	a4, a3, s2
	add	a3, a5, t1
	srli	a4, a4, 4
	sw	a5, 164(sp)                     # 4-byte Folded Spill
	add	a5, t1, a5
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
	csrr	s11, 3280
	#NO_APP
	#APP
	csrr	ra, 3282
	#NO_APP
	addi	t3, a7, 15
	#APP
	.insn r 11, 4, 0, zero, s11, ra
	#NO_APP
	li	a4, 15
	slli	a3, a2, 3
	andi	s1, s2, 7
	srli	s0, s2, 3
	bge	a4, t3, .LBB0_120
# %bb.3:
	sw	t2, 16(sp)                      # 4-byte Folded Spill
	sw	zero, 220(sp)                   # 4-byte Folded Spill
	srai	t4, t3, 31
	sw	t1, 24(sp)                      # 4-byte Folded Spill
	lw	a4, 164(sp)                     # 4-byte Folded Reload
	addi	t5, a4, 512
	lw	s8, 240(sp)                     # 4-byte Folded Reload
	srai	a4, s8, 31
	sw	a4, 232(sp)                     # 4-byte Folded Spill
	srli	t6, a2, 29
	addi	t1, a3, 8
	mv	s7, t0
	srai	t0, t0, 31
	or	s3, a7, s7
	lui	s4, 32768
	srli	a4, a0, 28
	sw	a4, 228(sp)                     # 4-byte Folded Spill
	slli	a4, a0, 4
	sw	a4, 20(sp)                      # 4-byte Folded Spill
	andi	a4, a7, 1
	sw	a4, 236(sp)                     # 4-byte Folded Spill
	andi	a4, s2, 12
	sw	a4, 156(sp)                     # 4-byte Folded Spill
	andi	s5, s2, 3
	srli	s6, s2, 2
	mv	t2, s2
	slli	s2, a2, 4
	slli	a5, t2, 4
	addi	a4, t2, 48
	addi	s9, t2, 32
	addi	s10, t2, 16
	sw	s11, 184(sp)                    # 4-byte Folded Spill
	mul	s11, s8, s0
	sw	ra, 216(sp)                     # 4-byte Folded Spill
	lui	a6, 65536
	srli	t4, t4, 28
	add	t3, t3, t4
	sw	t3, 224(sp)                     # 4-byte Folded Spill
	sltu	t4, t1, a3
	sltu	t1, s8, t1
	slti	s3, s3, 0
	addi	s4, s4, -1
	add	t4, t6, t4
	slli	t6, s6, 1
	sltu	s4, a0, s4
	slli	a0, s5, 4
	or	a0, a0, t6
	sw	a0, 212(sp)                     # 4-byte Folded Spill
	or	t3, a5, t6
	lw	ra, 20(sp)                      # 4-byte Folded Reload
	addi	t6, ra, 16
	slli	s5, s5, 2
	srli	a4, a4, 3
	srli	s9, s9, 3
	srli	a0, s10, 3
	slli	s11, s11, 1
	addi	a6, a6, -2
	not	s3, s3
	sltu	a2, a6, a2
	sw	a2, 104(sp)                     # 4-byte Folded Spill
	lw	a5, 232(sp)                     # 4-byte Folded Reload
	xor	a2, t4, a5
	sltu	a5, a5, t4
	sltu	t4, t6, ra
	or	s5, s5, s2
	and	s3, s3, s4
	mul	s4, s8, a4
	lw	a6, 228(sp)                     # 4-byte Folded Reload
	add	a6, a6, t4
	mul	t4, s8, s9
	czero.eqz	a5, a5, a2
	czero.nez	a2, t1, a2
	xor	t1, a6, t0
	sltu	a6, t0, a6
	mul	t0, s8, a0
	add	s11, s11, s2
	slli	s4, s4, 1
	slli	t4, t4, 1
	slli	t0, t0, 1
	add	s4, s4, s2
	add	t4, t4, s2
	add	t0, t0, s2
	slli	s2, t2, 5
	or	a2, a2, a5
	lw	a5, 180(sp)                     # 4-byte Folded Reload
	andi	a5, a5, 3
	sw	a5, 120(sp)                     # 4-byte Folded Spill
	sw	s7, 160(sp)                     # 4-byte Folded Spill
	sltu	a5, s7, t6
	czero.eqz	a6, a6, t1
	czero.nez	a5, a5, t1
	andi	t1, a1, 3
	sw	t1, 60(sp)                      # 4-byte Folded Spill
	or	s7, s1, a3
	add	s5, a1, s5
	sw	s5, 52(sp)                      # 4-byte Folded Spill
	add	s10, a1, s11
	lw	s11, 184(sp)                    # 4-byte Folded Reload
	add	s4, a1, s4
	add	t4, a1, t4
	add	t0, a1, t0
	srli	t6, s1, 1
	or	a1, a5, a6
	lw	a6, 164(sp)                     # 4-byte Folded Reload
	addi	a3, a6, 640
	sw	a3, 152(sp)                     # 4-byte Folded Spill
	slli	s1, s1, 1
	andi	a3, s2, 384
	lw	a5, 236(sp)                     # 4-byte Folded Reload
	seqz	a5, a5
	sw	a5, 148(sp)                     # 4-byte Folded Spill
	add	a3, a6, a3
	sw	a3, 144(sp)                     # 4-byte Folded Spill
	lw	a3, 224(sp)                     # 4-byte Folded Reload
	srai	a3, a3, 4
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	lw	a3, 212(sp)                     # 4-byte Folded Reload
	add	a3, t5, a3
	sw	a3, 48(sp)                      # 4-byte Folded Spill
	xori	a1, a1, 1
	and	a1, s3, a1
	sw	a1, 136(sp)                     # 4-byte Folded Spill
	ori	a1, t3, 192
	ori	a3, t3, 200
	mv	t3, t0
	add	a1, t5, a1
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	add	a3, t5, a3
	sw	a3, 40(sp)                      # 4-byte Folded Spill
	or	a1, s8, a2
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	addi	t0, s0, 2
	sw	t2, 12(sp)                      # 4-byte Folded Spill
	addi	a1, t2, -64
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	mv	t2, s4
	lw	t1, 220(sp)                     # 4-byte Folded Reload
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	addi	a1, a1, 192
	sw	a1, 112(sp)                     # 4-byte Folded Spill
	slli	a1, s8, 5
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	lw	a2, 156(sp)                     # 4-byte Folded Reload
	or	a1, a2, ra
	addi	a2, s6, 4
	sw	a2, 36(sp)                      # 4-byte Folded Spill
	addi	a2, s6, 8
	sw	a2, 32(sp)                      # 4-byte Folded Spill
	sw	s6, 56(sp)                      # 4-byte Folded Spill
	addi	s6, s6, 12
	sw	s6, 28(sp)                      # 4-byte Folded Spill
	mv	s6, t4
	lw	t4, 216(sp)                     # 4-byte Folded Reload
	sw	a1, 128(sp)                     # 4-byte Folded Spill
	addi	a1, a1, 2
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	slli	a3, s8, 4
                                        # implicit-def: $x11
                                        # kill: killed $x11
                                        # implicit-def: $x11
                                        # kill: killed $x11
                                        # implicit-def: $x11
                                        # kill: killed $x11
                                        # implicit-def: $x11
                                        # kill: killed $x11
                                        # implicit-def: $x11
                                        # kill: killed $x11
                                        # implicit-def: $x11
                                        # kill: killed $x11
                                        # implicit-def: $x11
                                        # kill: killed $x11
                                        # implicit-def: $x11
                                        # kill: killed $x11
	mv	s3, s0
	mv	s8, a0
	mv	s5, a0
	mv	a0, s9
	mv	s4, s9
	mv	s9, a4
	mv	s2, a4
	j	.LBB0_6
.LBB0_4:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	a4, ng
	#NO_APP
	mul	a5, t3, a7
	lw	t3, 236(sp)                     # 4-byte Folded Reload
	or	a6, a2, t3
	addi	t1, a2, 4
	lw	t2, 96(sp)                      # 4-byte Folded Reload
	add	a1, t2, a1
	addi	t2, t3, 8
	slli	a5, a5, 1
	slli	a6, a6, 1
	or	t3, t1, t3
	mul	a1, a1, a7
	or	a2, a2, t2
	or	t1, t1, t2
	lw	s6, 180(sp)                     # 4-byte Folded Reload
	add	a5, s6, a5
	slli	t3, t3, 1
	slli	a1, a1, 1
	slli	a2, a2, 1
	slli	t1, t1, 1
	add	t2, a5, a6
	add	t4, a5, t3
	add	s6, s6, a1
	add	s10, a5, a2
	add	a6, s6, a6
	add	t3, s6, t3
	flw	fs8, 0(t2)
	flw	fs9, 0(t4)
	flw	fs10, 0(a6)
	flw	fs11, 0(t3)
	add	a5, a5, t1
	sub	a1, t5, a4
	add	a2, s6, a2
	add	t1, s6, t1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	mv	s11, ra
	lw	t4, 216(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, ra, t4
	#NO_APP
	flw	fs8, 0(s10)
	flw	fs9, 0(a5)
	flw	fs10, 0(a2)
	flw	fs11, 0(t1)
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	sub	a1, a1, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, ra, t4
	#NO_APP
	lw	t1, 220(sp)                     # 4-byte Folded Reload
	lw	s10, 212(sp)                    # 4-byte Folded Reload
	lw	t2, 208(sp)                     # 4-byte Folded Reload
	lw	s6, 204(sp)                     # 4-byte Folded Reload
	lw	t3, 200(sp)                     # 4-byte Folded Reload
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	lw	a2, 192(sp)                     # 4-byte Folded Reload
.LBB0_5:                                #   in Loop: Header=BB0_6 Depth=1
	slli	a1, a1, 4
	slli	a2, a2, 2
	addi	t1, t1, 1
	lw	a5, 132(sp)                     # 4-byte Folded Reload
	add	t2, t2, a5
	addi	s2, s2, 16
	add	s6, s6, a5
	addi	s4, s4, 16
	andi	a1, a1, -32
	lw	a4, 144(sp)                     # 4-byte Folded Reload
	add	a1, a4, a1
	add	a1, a1, a2
	fsw	ft0, 0(a1)
	fsw	ft2, 8(a1)
	fsw	ft4, 16(a1)
	fsw	ft6, 24(a1)
	fsw	ft1, 64(a1)
	fsw	ft3, 72(a1)
	fsw	ft5, 80(a1)
	fsw	ft7, 88(a1)
	#APP
	.insn r 11, 4, 0, zero, s11, t4
	#NO_APP
	add	t3, t3, a5
	addi	s5, s5, 16
	add	s10, s10, a5
	addi	s3, s3, 16
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	beq	t1, a1, .LBB0_121
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_12 Depth 2
	srli	ra, t1, 28
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	sw	t1, 220(sp)                     # 4-byte Folded Spill
	sw	s10, 212(sp)                    # 4-byte Folded Spill
	sw	t2, 208(sp)                     # 4-byte Folded Spill
	sw	s6, 204(sp)                     # 4-byte Folded Spill
	sw	t3, 200(sp)                     # 4-byte Folded Spill
	bltz	a1, .LBB0_10
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	slli	a1, t1, 4
	addi	a2, a1, 16
	sw	a1, 236(sp)                     # 4-byte Folded Spill
	sltu	a4, a2, a1
	sltu	a5, a7, a2
	add	a4, ra, a4
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	or	a5, a5, a1
	snez	a6, a4
	or	a5, a5, a6
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	or	a5, a5, a1
	andi	a5, a5, 1
	bnez	a5, .LBB0_10
# %bb.8:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	bnez	a1, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	lw	s6, 236(sp)                     # 4-byte Folded Reload
	or	a1, s6, a1
	lw	a5, 36(sp)                      # 4-byte Folded Reload
	or	a5, s6, a5
	lw	a6, 32(sp)                      # 4-byte Folded Reload
	or	a6, s6, a6
	lw	t2, 240(sp)                     # 4-byte Folded Reload
	mul	a1, a1, t2
	slli	a1, a1, 1
	lw	t3, 52(sp)                      # 4-byte Folded Reload
	add	a1, t3, a1
	lw	a1, 0(a1)
	mul	a5, a5, t2
	slli	a5, a5, 1
	add	a5, t3, a5
	srli	t1, a1, 16
	mv	s10, t4
	lw	t4, 48(sp)                      # 4-byte Folded Reload
	sh	a1, 0(t4)
	sh	t1, 8(t4)
	lw	a1, 0(a5)
	mul	a5, a6, t2
	slli	a5, a5, 1
	add	a5, t3, a5
	srli	a6, a1, 16
	sh	a1, 64(t4)
	sh	a6, 72(t4)
	lw	a1, 0(a5)
	srli	a5, a1, 16
	sh	a1, 128(t4)
	sh	a5, 136(t4)
	mv	a6, s10
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	or	a1, s6, a1
	mul	a1, a1, t2
	slli	a1, a1, 1
	add	a1, t3, a1
	lw	a1, 0(a1)
	lw	a5, 44(sp)                      # 4-byte Folded Reload
	sh	a1, 0(a5)
	srli	a1, a1, 16
	lw	a5, 40(sp)                      # 4-byte Folded Reload
	sh	a1, 0(a5)
	j	.LBB0_21
.LBB0_10:                               #   in Loop: Header=BB0_6 Depth=1
	sw	ra, 232(sp)                     # 4-byte Folded Spill
	li	a2, 0
	slli	t1, t1, 4
	sw	t1, 236(sp)                     # 4-byte Folded Spill
	csrr	a4, tmask
	mv	a5, s10
	mv	s10, t2
	lw	s11, 112(sp)                    # 4-byte Folded Reload
	lw	ra, 116(sp)                     # 4-byte Folded Reload
	j	.LBB0_12
.LBB0_11:                               # %join_stub178
                                        #   in Loop: Header=BB0_12 Depth=2
	add	t1, s9, a2
	vx_join	a6
	andi	a1, t1, 12
	andi	a6, s11, 4
	or	a1, a1, t6
	or	a6, a6, t0
	slli	a1, a1, 3
	or	a1, a1, a6
	addi	a6, ra, 64
	addi	s11, s11, 256
	addi	a2, a2, 8
	add	s10, s10, a3
	add	s6, s6, a3
	add	t3, t3, a3
	add	a5, a5, a3
	sltu	t1, a6, ra
	xori	t1, t1, 1
	slli	a1, a1, 1
	add	a1, t5, a1
	sh	t2, 0(a1)
	vx_pred_n	t1, a4
	mv	ra, a6
	bnez	t1, .LBB0_20
.LBB0_12:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t4, 0
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	slt	a6, s7, a1
	add	t1, s3, a2
	slt	t1, t1, a7
	and	t1, a6, t1
	vx_split_n	t2, t1
	beqz	t1, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=2
	add	t1, a5, s1
	lh	t4, 0(t1)
.LBB0_14:                               # %join_stub181
                                        #   in Loop: Header=BB0_12 Depth=2
	add	t1, s0, a2
	vx_join	t2
	li	t2, 0
	andi	t1, t1, 12
	addi	a1, s11, -192
	or	t1, t1, t6
	andi	a1, a1, 4
	slli	t1, t1, 3
	or	a1, a1, s0
	or	a1, t1, a1
	slli	a1, a1, 1
	add	a1, t5, a1
	sh	t4, 0(a1)
	add	a1, s5, a2
	slt	a1, a1, a7
	and	a1, a6, a1
	vx_split_n	t4, a1
	beqz	a1, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_12 Depth=2
	add	a1, t3, s1
	lh	t2, 0(a1)
.LBB0_16:                               # %join_stub180
                                        #   in Loop: Header=BB0_12 Depth=2
	add	t1, s8, a2
	vx_join	t4
	li	t4, 0
	andi	a1, t1, 12
	addi	t1, s11, -128
	or	a1, a1, t6
	andi	t1, t1, 4
	slli	a1, a1, 3
	or	t1, t1, t0
	or	a1, a1, t1
	slli	a1, a1, 1
	add	a1, t5, a1
	sh	t2, 0(a1)
	add	a1, s4, a2
	slt	a1, a1, a7
	and	a1, a6, a1
	vx_split_n	t2, a1
	beqz	a1, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_12 Depth=2
	add	a1, s6, s1
	lh	t4, 0(a1)
.LBB0_18:                               # %join_stub179
                                        #   in Loop: Header=BB0_12 Depth=2
	add	t1, a0, a2
	vx_join	t2
	li	t2, 0
	andi	a1, t1, 12
	add	t1, s2, a2
	slt	t1, t1, a7
	and	t1, a6, t1
	addi	a6, s11, -64
	or	a1, a1, t6
	andi	a6, a6, 4
	slli	a1, a1, 3
	or	a6, a6, s0
	or	a1, a1, a6
	slli	a1, a1, 1
	add	a1, t5, a1
	sh	t4, 0(a1)
	vx_split_n	a6, t1
	beqz	t1, .LBB0_11
# %bb.19:                               #   in Loop: Header=BB0_12 Depth=2
	add	a1, s10, s1
	lh	t2, 0(a1)
	j	.LBB0_11
.LBB0_20:                               # %.loopexit.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 220(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 4
	addi	a2, a1, 16
	sltu	a4, a2, a1
	lw	a1, 232(sp)                     # 4-byte Folded Reload
	add	a4, a1, a4
	lw	s11, 184(sp)                    # 4-byte Folded Reload
	lw	a6, 216(sp)                     # 4-byte Folded Reload
.LBB0_21:                               # %.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	mv	ra, s11
	#APP
	.insn r 11, 4, 0, zero, s11, a6
	#NO_APP
	sltu	a1, a7, a2
	seqz	a2, a4
	#APP
	csrr	s11, tid
	#NO_APP
	not	a1, a1
	lw	a4, 148(sp)                     # 4-byte Folded Reload
	and	a1, a4, a1
	and	a2, a1, a2
	srli	a1, s11, 1
	andi	s10, s11, 1
	lw	a4, 156(sp)                     # 4-byte Folded Reload
	add	a4, a1, a4
	addi	a5, s10, 2
	addi	a6, s10, 4
	addi	t1, s10, 6
	slli	a4, a4, 3
	or	t2, a4, s10
	addi	t3, a4, 16
	or	t4, a4, a5
	or	s6, a4, a6
	or	a4, a4, t1
	slli	t2, t2, 2
	or	a5, t3, a5
	or	a6, t3, a6
	or	t1, t3, t1
	sw	s10, 192(sp)                    # 4-byte Folded Spill
	or	t3, t3, s10
	slli	t4, t4, 2
	lw	s10, 164(sp)                    # 4-byte Folded Reload
	add	t2, s10, t2
	slli	t3, t3, 2
	add	t4, s10, t4
	slli	a5, a5, 2
	add	t3, s10, t3
	add	a5, s10, a5
	flw	ft0, 0(t2)
	flw	ft1, 0(t3)
	flw	ft2, 0(t4)
	flw	ft3, 0(a5)
	lw	a5, 136(sp)                     # 4-byte Folded Reload
	and	a5, a5, a2
	slli	s6, s6, 2
	slli	a4, a4, 2
	add	s6, s10, s6
	slli	a6, a6, 2
	add	a4, s10, a4
	slli	t1, t1, 2
	add	a6, s10, a6
	add	t1, s10, t1
	flw	ft4, 0(s6)
	flw	ft5, 0(a6)
	flw	ft6, 0(a4)
	flw	ft7, 0(t1)
	lw	t3, 128(sp)                     # 4-byte Folded Reload
	add	t3, a1, t3
	sw	s11, 196(sp)                    # 4-byte Folded Spill
	slli	a2, s11, 1
	andi	a2, a2, 2
	beqz	a5, .LBB0_23
# %bb.22:                               # %.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	a4, 120(sp)                     # 4-byte Folded Reload
	beqz	a4, .LBB0_4
.LBB0_23:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	li	a4, 0
	lw	a6, 236(sp)                     # 4-byte Folded Reload
	addi	t4, a6, 1
	#APP
	csrr	a5, ng
	#NO_APP
	sw	a5, 176(sp)                     # 4-byte Folded Spill
	lw	a5, 160(sp)                     # 4-byte Folded Reload
	slt	t2, t3, a5
	mul	a5, t3, a7
	or	t1, a2, a6
	li	s6, 1
	slli	a5, a5, 1
	slt	s10, t1, a7
	sw	t4, 188(sp)                     # 4-byte Folded Spill
	or	ra, a2, t4
	lw	a6, 180(sp)                     # 4-byte Folded Reload
	add	a5, a6, a5
	sw	a5, 224(sp)                     # 4-byte Folded Spill
	sw	t2, 232(sp)                     # 4-byte Folded Spill
	and	a5, t2, s10
	slt	s11, ra, a7
	vx_split_n	a6, a5
	slli	t1, t1, 1
	sw	t1, 172(sp)                     # 4-byte Folded Spill
	beqz	a5, .LBB0_29
# %bb.24:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	xori	t2, s11, 1
	vx_split_n	a4, s11
	beqz	s11, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	add	a1, a1, a5
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	t2, a1
	li	a1, 1
.LBB0_26:                               # %join_stub175
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	li	s6, 0
	li	a4, 0
	vx_split_n	t4, t2
	beqz	t2, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	lw	a4, 224(sp)                     # 4-byte Folded Reload
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	add	a4, a4, a5
	lhu	a4, 0(a4)
	li	s6, 1
.LBB0_28:                               # %join_stub174
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t4
.LBB0_29:                               # %join_stub176
                                        #   in Loop: Header=BB0_6 Depth=1
	addi	t2, a2, 4
	addi	t3, t3, 2
	mul	a5, t3, a7
	slli	a5, a5, 1
	lw	t1, 180(sp)                     # 4-byte Folded Reload
	add	a5, t1, a5
	sw	a5, 228(sp)                     # 4-byte Folded Spill
	vx_join	a6
	vx_split_n	a6, s6
                                        # implicit-def: $f24_f
	beqz	s6, .LBB0_33
# %bb.30:                               #   in Loop: Header=BB0_6 Depth=1
	li	t4, 0
	lw	a5, 232(sp)                     # 4-byte Folded Reload
	and	t1, a5, s11
	vx_split_n	a5, t1
	beqz	t1, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_6 Depth=1
	slli	t1, ra, 1
	lw	t4, 224(sp)                     # 4-byte Folded Reload
	add	t1, t4, t1
	lh	t4, 0(t1)
	slli	t4, t4, 16
.LBB0_32:                               # %join_stub172
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a4, t4, a4
	fmv.w.x	fs8, a4
.LBB0_33:                               # %join_stub173
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a4, a1
	beqz	a1, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a1)
.LBB0_35:                               # %join_stub171
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	vx_join	a4
	li	a6, 0
	li	a1, 0
	lw	a4, 236(sp)                     # 4-byte Folded Reload
	or	a5, t2, a4
	lw	a4, 188(sp)                     # 4-byte Folded Reload
	or	t1, t2, a4
	li	t2, 1
	slt	a4, a5, a7
	sw	t1, 124(sp)                     # 4-byte Folded Spill
	slt	ra, t1, a7
	lw	t1, 232(sp)                     # 4-byte Folded Reload
	and	t1, t1, a4
	vx_split_n	s6, t1
	slli	a5, a5, 1
	sw	a5, 168(sp)                     # 4-byte Folded Spill
	beqz	t1, .LBB0_41
# %bb.36:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	xori	t4, ra, 1
	vx_split_n	a1, ra
	beqz	ra, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 224(sp)                     # 4-byte Folded Reload
	lw	a6, 168(sp)                     # 4-byte Folded Reload
	add	a5, a5, a6
	sw	a5, 88(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 3
	snez	t4, a5
	li	a6, 1
.LBB0_38:                               # %join_stub169
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	li	t2, 0
	li	a1, 0
	vx_split_n	a5, t4
	beqz	t4, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	lw	t1, 168(sp)                     # 4-byte Folded Reload
	add	a1, a1, t1
	lhu	a1, 0(a1)
	li	t2, 1
.LBB0_40:                               # %join_stub168
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_41:                               # %join_stub170
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s6
	vx_split_n	t4, t2
                                        # implicit-def: $f25_f
	beqz	t2, .LBB0_45
# %bb.42:                               #   in Loop: Header=BB0_6 Depth=1
	li	t2, 0
	lw	a5, 232(sp)                     # 4-byte Folded Reload
	and	t1, a5, ra
	vx_split_n	a5, t1
	beqz	t1, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_6 Depth=1
	lw	t1, 124(sp)                     # 4-byte Folded Reload
	slli	t1, t1, 1
	lw	t2, 224(sp)                     # 4-byte Folded Reload
	add	t1, t2, t1
	lh	t2, 0(t1)
	slli	t2, t2, 16
.LBB0_44:                               # %join_stub166
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a1, t2, a1
	fmv.w.x	fs9, a1
.LBB0_45:                               # %join_stub167
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t4
	vx_split_n	a1, a6
	beqz	a6, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 88(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a5)
.LBB0_47:                               # %join_stub165
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	li	a6, 0
	li	s6, 0
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	slt	t3, t3, a1
	and	a5, t3, s10
	vx_split_n	a1, a5
	li	t2, 1
	beqz	a5, .LBB0_53
# %bb.48:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	xori	t4, s11, 1
	vx_split_n	a5, s11
	beqz	s11, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a6, 228(sp)                     # 4-byte Folded Reload
	lw	t1, 172(sp)                     # 4-byte Folded Reload
	add	a6, a6, t1
	sw	a6, 84(sp)                      # 4-byte Folded Spill
	andi	a6, a6, 3
	snez	t4, a6
	li	a6, 1
.LBB0_50:                               # %join_stub163
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	li	t2, 0
	li	s6, 0
	vx_split_n	a5, t4
	beqz	t4, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	lw	t1, 228(sp)                     # 4-byte Folded Reload
	lw	t2, 172(sp)                     # 4-byte Folded Reload
	add	t1, t1, t2
	lhu	s6, 0(t1)
	li	t2, 1
.LBB0_52:                               # %join_stub162
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_53:                               # %join_stub164
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	vx_split_n	a1, t2
                                        # implicit-def: $f26_f
	beqz	t2, .LBB0_57
# %bb.54:                               #   in Loop: Header=BB0_6 Depth=1
	li	t2, 0
	and	t1, t3, s11
	vx_split_n	a5, t1
	beqz	t1, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_6 Depth=1
	lw	t1, 108(sp)                     # 4-byte Folded Reload
	slli	t1, t1, 1
	lw	t2, 228(sp)                     # 4-byte Folded Reload
	add	t1, t2, t1
	lh	t2, 0(t1)
	slli	t2, t2, 16
.LBB0_56:                               # %join_stub160
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a5, t2, s6
	fmv.w.x	fs10, a5
.LBB0_57:                               # %join_stub161
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	vx_split_n	a1, a6
	lw	t4, 184(sp)                     # 4-byte Folded Reload
	beqz	a6, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 84(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a5)
.LBB0_59:                               # %join_stub159
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	li	a6, 0
	li	s6, 0
	and	a5, t3, a4
	vx_split_n	a1, a5
	li	a4, 1
	beqz	a5, .LBB0_65
# %bb.60:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	xori	t2, ra, 1
	vx_split_n	a4, ra
	beqz	ra, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 228(sp)                     # 4-byte Folded Reload
	lw	a6, 168(sp)                     # 4-byte Folded Reload
	add	a5, a5, a6
	sw	a5, 80(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 3
	snez	t2, a5
	li	a6, 1
.LBB0_62:                               # %join_stub157
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	li	a4, 0
	li	s6, 0
	vx_split_n	a5, t2
	beqz	t2, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	lw	a4, 228(sp)                     # 4-byte Folded Reload
	lw	t1, 168(sp)                     # 4-byte Folded Reload
	add	a4, a4, t1
	lhu	s6, 0(a4)
	li	a4, 1
.LBB0_64:                               # %join_stub156
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_65:                               # %join_stub158
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	vx_split_n	a1, a4
                                        # implicit-def: $f27_f
	beqz	a4, .LBB0_69
# %bb.66:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	and	t1, t3, ra
	vx_split_n	a4, t1
	beqz	t1, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 124(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 1
	lw	t1, 228(sp)                     # 4-byte Folded Reload
	add	a5, t1, a5
	lh	a5, 0(a5)
	slli	a5, a5, 16
.LBB0_68:                               # %join_stub154
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	or	a4, a5, s6
	fmv.w.x	fs11, a4
.LBB0_69:                               # %join_stub155
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	vx_split_n	a1, a6
	beqz	a6, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a4, 80(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a4)
.LBB0_71:                               # %join_stub153
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	li	a4, 0
	li	ra, 0
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	sub	a1, t5, a1
	addi	a5, a2, 8
	li	s10, 1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t4, a1
	#NO_APP
	lw	a1, 236(sp)                     # 4-byte Folded Reload
	or	t1, a5, a1
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	or	t4, a5, a1
	slt	s11, t1, a7
	slt	a1, t4, a7
	lw	a5, 232(sp)                     # 4-byte Folded Reload
	and	a5, a5, s11
	vx_split_n	a6, a5
	slli	s6, t1, 1
	beqz	a5, .LBB0_77
# %bb.72:                               #   in Loop: Header=BB0_6 Depth=1
	li	a4, 0
	xori	t2, a1, 1
	vx_split_n	a5, a1
	beqz	a1, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a4, 224(sp)                     # 4-byte Folded Reload
	add	a4, a4, s6
	sw	a4, 76(sp)                      # 4-byte Folded Spill
	andi	a4, a4, 3
	snez	t2, a4
	li	a4, 1
.LBB0_74:                               # %join_stub151
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	li	s10, 0
	li	ra, 0
	vx_split_n	a5, t2
	beqz	t2, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_6 Depth=1
	li	a4, 0
	lw	t1, 224(sp)                     # 4-byte Folded Reload
	add	t1, t1, s6
	lhu	ra, 0(t1)
	li	s10, 1
.LBB0_76:                               # %join_stub150
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_77:                               # %join_stub152
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a6, s10
                                        # implicit-def: $f24_f
	beqz	s10, .LBB0_81
# %bb.78:                               #   in Loop: Header=BB0_6 Depth=1
	li	t2, 0
	lw	a5, 232(sp)                     # 4-byte Folded Reload
	and	t1, a5, a1
	vx_split_n	a5, t1
	beqz	t1, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_6 Depth=1
	slli	t1, t4, 1
	lw	t2, 224(sp)                     # 4-byte Folded Reload
	add	t1, t2, t1
	lh	t2, 0(t1)
	slli	t2, t2, 16
.LBB0_80:                               # %join_stub148
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a5, t2, ra
	fmv.w.x	fs8, a5
.LBB0_81:                               # %join_stub149
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a5, a4
	beqz	a4, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a4, 76(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a4)
.LBB0_83:                               # %join_stub147
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	s6, 172(sp)                     # 4-byte Folded Spill
	sw	t4, 168(sp)                     # 4-byte Folded Spill
	vx_join	a5
	li	s10, 0
	li	a6, 0
	addi	a2, a2, 12
	li	t2, 1
	lw	a4, 236(sp)                     # 4-byte Folded Reload
	or	a4, a2, a4
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	or	a2, a2, a5
	slt	ra, a4, a7
	sw	a2, 236(sp)                     # 4-byte Folded Spill
	slt	t4, a2, a7
	lw	a2, 232(sp)                     # 4-byte Folded Reload
	and	a2, a2, ra
	vx_split_n	s6, a2
	slli	a4, a4, 1
	beqz	a2, .LBB0_89
# %bb.84:                               #   in Loop: Header=BB0_6 Depth=1
	li	s10, 0
	xori	a2, t4, 1
	vx_split_n	a5, t4
	beqz	t4, .LBB0_86
# %bb.85:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 224(sp)                     # 4-byte Folded Reload
	add	a2, a2, a4
	sw	a2, 72(sp)                      # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	a2, a2
	li	s10, 1
.LBB0_86:                               # %join_stub145
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	li	t2, 0
	li	a6, 0
	vx_split_n	a5, a2
	beqz	a2, .LBB0_88
# %bb.87:                               #   in Loop: Header=BB0_6 Depth=1
	li	s10, 0
	lw	a2, 224(sp)                     # 4-byte Folded Reload
	add	a2, a2, a4
	lhu	a6, 0(a2)
	li	t2, 1
.LBB0_88:                               # %join_stub144
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_89:                               # %join_stub146
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s6
	vx_split_n	s6, t2
                                        # implicit-def: $f25_f
	beqz	t2, .LBB0_93
# %bb.90:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	lw	a2, 232(sp)                     # 4-byte Folded Reload
	and	t1, a2, t4
	vx_split_n	a2, t1
	beqz	t1, .LBB0_92
# %bb.91:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 236(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 1
	lw	t1, 224(sp)                     # 4-byte Folded Reload
	add	a5, t1, a5
	lh	a5, 0(a5)
	slli	a5, a5, 16
.LBB0_92:                               # %join_stub142
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	or	a2, a5, a6
	fmv.w.x	fs9, a2
.LBB0_93:                               # %join_stub143
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s6
	vx_split_n	a2, s10
	beqz	s10, .LBB0_95
# %bb.94:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 72(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a5)
.LBB0_95:                               # %join_stub141
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	li	a6, 0
	li	s10, 0
	and	a2, t3, s11
	vx_split_n	s6, a2
	li	t2, 1
	lw	s11, 184(sp)                    # 4-byte Folded Reload
	beqz	a2, .LBB0_101
# %bb.96:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	xori	a2, a1, 1
	vx_split_n	a5, a1
	beqz	a1, .LBB0_98
# %bb.97:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 228(sp)                     # 4-byte Folded Reload
	lw	a6, 172(sp)                     # 4-byte Folded Reload
	add	a2, a2, a6
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	a2, a2
	li	a6, 1
.LBB0_98:                               # %join_stub139
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	li	t2, 0
	li	s10, 0
	vx_split_n	a5, a2
	beqz	a2, .LBB0_100
# %bb.99:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	lw	a2, 228(sp)                     # 4-byte Folded Reload
	lw	t1, 172(sp)                     # 4-byte Folded Reload
	add	a2, a2, t1
	lhu	s10, 0(a2)
	li	t2, 1
.LBB0_100:                              # %join_stub138
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_101:                              # %join_stub140
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s6
	vx_split_n	s6, t2
                                        # implicit-def: $f26_f
	beqz	t2, .LBB0_105
# %bb.102:                              #   in Loop: Header=BB0_6 Depth=1
	li	a2, 0
	and	a5, t3, a1
	vx_split_n	a1, a5
	beqz	a5, .LBB0_104
# %bb.103:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 1
	lw	a5, 228(sp)                     # 4-byte Folded Reload
	add	a2, a5, a2
	lh	a2, 0(a2)
	slli	a2, a2, 16
.LBB0_104:                              # %join_stub136
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	or	a1, a2, s10
	fmv.w.x	fs10, a1
.LBB0_105:                              # %join_stub137
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s6
	vx_split_n	a1, a6
	lw	s10, 212(sp)                    # 4-byte Folded Reload
	beqz	a6, .LBB0_107
# %bb.106:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a2)
.LBB0_107:                              # %join_stub135
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	li	a1, 0
	li	s6, 0
	and	a2, t3, ra
	vx_split_n	a6, a2
	li	t2, 1
	lw	ra, 216(sp)                     # 4-byte Folded Reload
	beqz	a2, .LBB0_113
# %bb.108:                              #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	xori	a2, t4, 1
	vx_split_n	a5, t4
	beqz	t4, .LBB0_110
# %bb.109:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 228(sp)                     # 4-byte Folded Reload
	add	a1, a1, a4
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	a2, a1
	li	a1, 1
.LBB0_110:                              # %join_stub133
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	li	t2, 0
	li	s6, 0
	vx_split_n	a5, a2
	beqz	a2, .LBB0_112
# %bb.111:                              #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	lw	a2, 228(sp)                     # 4-byte Folded Reload
	add	a4, a2, a4
	lhu	s6, 0(a4)
	li	t2, 1
.LBB0_112:                              # %join_stub132
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_113:                              # %join_stub134
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a4, t2
                                        # implicit-def: $f27_f
	beqz	t2, .LBB0_117
# %bb.114:                              #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	and	a6, t3, t4
	vx_split_n	a2, a6
	beqz	a6, .LBB0_116
# %bb.115:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 236(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 1
	lw	a6, 228(sp)                     # 4-byte Folded Reload
	add	a5, a6, a5
	lh	a5, 0(a5)
	slli	a5, a5, 16
.LBB0_116:                              # %join_stub130
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	or	a2, a5, s6
	fmv.w.x	fs11, a2
.LBB0_117:                              # %join_stub131
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	vx_split_n	a2, a1
	lw	t1, 220(sp)                     # 4-byte Folded Reload
	lw	t2, 208(sp)                     # 4-byte Folded Reload
	lw	s6, 204(sp)                     # 4-byte Folded Reload
	lw	t3, 200(sp)                     # 4-byte Folded Reload
	mv	t4, ra
	beqz	a1, .LBB0_119
# %bb.118:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a1)
.LBB0_119:                              # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	lw	a2, 176(sp)                     # 4-byte Folded Reload
	sub	a1, a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s11, t4
	#NO_APP
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	lw	a2, 192(sp)                     # 4-byte Folded Reload
	j	.LBB0_5
.LBB0_120:
	slli	a1, a0, 4
	or	s7, a3, s1
	j	.LBB0_122
.LBB0_121:                              # %.loopexit29.loopexit
	lw	t0, 160(sp)                     # 4-byte Folded Reload
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	lw	s2, 12(sp)                      # 4-byte Folded Reload
	lw	t1, 24(sp)                      # 4-byte Folded Reload
	lw	a1, 20(sp)                      # 4-byte Folded Reload
.LBB0_122:                              # %.loopexit29
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	add	a0, a0, t1
	add	t1, s0, a1
	slli	a1, s7, 2
	li	a2, 127
	sub	a4, a2, s2
	lw	a5, 240(sp)                     # 4-byte Folded Reload
	mul	a2, a5, t1
	slli	a2, a2, 2
	add	a2, a2, a1
	slli	a1, a5, 3
	add	a2, t2, a2
	csrr	a3, tmask
	srli	a4, a4, 3
	andi	a4, a4, -2
	add	a4, t1, a4
	addi	a4, a4, 2
	slt	a5, s7, a5
	j	.LBB0_124
.LBB0_123:                              # %join_stub177
                                        #   in Loop: Header=BB0_124 Depth=1
	vx_join	a6
	addi	a0, a0, 64
	add	a2, a2, a1
	addi	t1, t1, 2
	xor	a6, t1, a4
	seqz	a6, a6
	vx_pred_n	a6, a3
	bnez	a6, .LBB0_126
.LBB0_124:                              # =>This Inner Loop Header: Depth=1
	slt	a6, t1, t0
	and	a7, a5, a6
	vx_split_n	a6, a7
	beqz	a7, .LBB0_123
# %bb.125:                              #   in Loop: Header=BB0_124 Depth=1
	flw	fa5, 0(a0)
	fsw	fa5, 0(a2)
	j	.LBB0_123
.LBB0_126:
	lw	ra, 316(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 320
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
