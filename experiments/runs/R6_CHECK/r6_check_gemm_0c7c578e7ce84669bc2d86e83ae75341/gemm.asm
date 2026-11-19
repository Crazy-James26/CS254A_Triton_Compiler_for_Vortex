	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -176
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	sw	a0, 124(sp)
	lw	t4, 0(a0)
	lw	s5, 8(a0)
	lw	t1, 16(a0)
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	lw	a6, 32(a0)
	sw	t4, 120(sp)
	sw	s5, 116(sp)
	sw	t1, 112(sp)
	sw	a2, 108(sp)
	sw	a3, 104(sp)
	sw	a6, 100(sp)
	#APP
	csrr	a7, 3286
	#NO_APP
	sw	a7, 96(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 92(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	a5, 3295
	#NO_APP
	li	a1, 127
	slli	t2, a4, 2
	sw	a4, 80(sp)                      # 4-byte Folded Spill
	sub	a4, a1, a4
	add	a1, a5, t2
	srli	a4, a4, 4
	sw	a5, 52(sp)                      # 4-byte Folded Spill
	add	a5, t2, a5
	slli	a4, a4, 6
	add	a4, a4, a5
	addi	a4, a4, 64
	csrr	a5, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a1)
	addi	a1, a1, 64
	xor	t0, a1, a4
	seqz	t0, t0
	vx_pred_n	t0, a5
	beqz	t0, .LBB0_1
# %bb.2:
	#APP
	csrr	a1, 3280
	#NO_APP
	#APP
	csrr	a4, 3282
	#NO_APP
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	sw	a4, 84(sp)                      # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a1, a4
	#NO_APP
	addi	a1, a6, 15
	li	a4, 15
	lw	t0, 80(sp)                      # 4-byte Folded Reload
	srli	t3, t0, 3
	bge	a4, a1, .LBB0_18
# %bb.3:
	sw	t1, 12(sp)                      # 4-byte Folded Spill
	sw	zero, 72(sp)                    # 4-byte Folded Spill
	srai	a5, a1, 31
	lui	s7, 524288
	lw	s11, 52(sp)                     # 4-byte Folded Reload
	addi	a4, s11, 512
	slli	s9, a7, 4
	addi	t5, s11, 1024
	slli	a7, a0, 3
	addi	t6, s11, 1280
	andi	t1, t0, 12
	sw	t1, 48(sp)                      # 4-byte Folded Spill
	mv	s10, t0
	slli	t0, t0, 5
	andi	s1, s10, 7
	sw	t2, 8(sp)                       # 4-byte Folded Spill
	andi	s2, t2, 4
	slli	t1, s10, 1
	srli	t2, s10, 4
	slli	s4, a6, 1
	mv	ra, t3
	mul	t3, a3, t3
	slli	a0, a0, 4
	slli	s0, a3, 5
	sw	s0, 44(sp)                      # 4-byte Folded Spill
	slli	s6, a3, 2
	li	s0, 127
	srli	a5, a5, 28
	addi	s7, s7, -8
	andi	t0, t0, 384
	or	s3, s1, a7
	srli	s8, s1, 1
	slli	a7, s1, 1
	add	a1, a1, a5
	add	a5, a4, t1
	sw	a5, 40(sp)                      # 4-byte Folded Spill
	sw	s9, 4(sp)                       # 4-byte Folded Spill
	add	s9, t2, s9
	slli	t3, t3, 1
	add	a0, a0, a7
	add	a0, t3, a0
	add	a5, t5, t1
	sw	a5, 32(sp)                      # 4-byte Folded Spill
	li	a5, 255
	sub	a5, a5, s10
	sub	t2, s0, s10
	add	a4, a4, t0
	add	t0, s11, t0
	sw	t0, 24(sp)                      # 4-byte Folded Spill
	add	a7, t5, a7
	add	s5, s5, a0
	sw	s9, 36(sp)                      # 4-byte Folded Spill
	mul	a0, a6, s9
	slli	a5, a5, 1
	slli	t2, t2, 1
	srai	a1, a1, 4
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	slli	a0, a0, 1
	andi	a5, a5, -32
	andi	a1, t2, -32
	add	a0, a0, t1
	add	a5, a5, t1
	add	a1, a1, t1
	sw	a4, 28(sp)                      # 4-byte Folded Spill
	addi	a4, a4, 16
	sw	a4, 16(sp)                      # 4-byte Folded Spill
	addi	a4, a7, 128
	add	a7, t4, a0
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	add	a5, a5, s11
	add	a1, a1, s11
	addi	t3, a5, 544
	addi	s11, a1, 1056
	sw	ra, 76(sp)                      # 4-byte Folded Spill
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #     Child Loop BB0_10 Depth 2
                                        #     Child Loop BB0_13 Depth 2
                                        #     Child Loop BB0_15 Depth 2
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	slli	a0, a0, 4
	lw	t0, 80(sp)                      # 4-byte Folded Reload
	or	a1, a0, t0
	csrr	a0, tmask
	slt	a1, a1, a6
	lw	a5, 36(sp)                      # 4-byte Folded Reload
	sw	a7, 64(sp)                      # 4-byte Folded Spill
	lw	t1, 40(sp)                      # 4-byte Folded Reload
	j	.LBB0_6
.LBB0_5:                                # %join_stub66
                                        #   in Loop: Header=BB0_6 Depth=2
	vx_join	t4
	sh	t2, 0(t1)
	addi	t1, t1, 32
	add	a7, a7, s4
	addi	a5, a5, 1
	xor	t2, t1, t3
	seqz	t2, t2
	vx_pred_n	t2, a0
	bnez	t2, .LBB0_8
.LBB0_6:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t2, 0
	slt	t4, a5, a2
	and	s0, a1, t4
	vx_split_n	t4, s0
	beqz	s0, .LBB0_5
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	lh	t2, 0(a7)
	j	.LBB0_5
.LBB0_8:                                #   in Loop: Header=BB0_4 Depth=1
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	csrr	a0, tmask
	mv	a1, ra
	mv	a5, s5
	lw	a7, 32(sp)                      # 4-byte Folded Reload
	j	.LBB0_10
.LBB0_9:                                # %join_stub65
                                        #   in Loop: Header=BB0_10 Depth=2
	vx_join	t2
	sh	t1, 0(a7)
	addi	a7, a7, 32
	add	a5, a5, s6
	addi	a1, a1, 2
	xor	t1, a7, s11
	seqz	t1, t1
	vx_pred_n	t1, a0
	bnez	t1, .LBB0_12
.LBB0_10:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t1, 0
	slt	t2, s3, a3
	slt	t4, a1, a6
	and	t4, t2, t4
	vx_split_n	t2, t4
	beqz	t4, .LBB0_9
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=2
	lh	t1, 0(a5)
	j	.LBB0_9
.LBB0_12:                               #   in Loop: Header=BB0_4 Depth=1
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s5, 68(sp)                      # 4-byte Folded Spill
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	#APP
	csrr	s0, tid
	#NO_APP
	srli	a0, s0, 1
	andi	s10, s0, 1
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	slli	s0, s0, 1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	add	a1, a0, a1
	addi	a5, s10, 2
	addi	t1, s10, 4
	addi	t2, s10, 6
	andi	s0, s0, 2
	slli	a1, a1, 3
	or	t4, a1, s10
	addi	s5, a1, 16
	or	ra, a1, a5
	or	s9, a1, t1
	or	a1, a1, t2
	slli	t4, t4, 2
	or	a5, s5, a5
	or	t1, s5, t1
	or	t2, s5, t2
	or	s5, s5, s10
	slli	ra, ra, 2
	slli	s9, s9, 2
	slli	a1, a1, 2
	lw	a7, 52(sp)                      # 4-byte Folded Reload
	add	t4, a7, t4
	slli	s5, s5, 2
	add	ra, a7, ra
	slli	a5, a5, 2
	add	s9, a7, s9
	slli	t1, t1, 2
	add	a1, a7, a1
	slli	t2, t2, 2
	add	s5, a7, s5
	add	a5, a7, a5
	add	t1, a7, t1
	add	t2, a7, t2
	flw	ft0, 0(t4)
	flw	ft1, 0(s5)
	flw	ft2, 0(ra)
	flw	ft3, 0(a5)
	flw	ft4, 0(s9)
	flw	ft5, 0(t1)
	flw	ft6, 0(a1)
	flw	ft7, 0(t2)
	slli	a0, a0, 4
	or	t1, a0, s0
	addi	ra, t1, 32
	csrr	a1, tmask
	lw	a5, 76(sp)                      # 4-byte Folded Reload
	mv	t2, t0
.LBB0_13:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a7, t2, s7
	andi	t0, a5, 4
	andi	t4, a5, 3
	or	t0, t0, s8
	or	t4, t4, s2
	slli	t0, t0, 3
	or	t0, t0, t4
	sltiu	t4, t2, 48
	addi	t2, t2, 16
	or	a7, a7, s1
	slli	a7, a7, 1
	add	a7, t5, a7
	lh	a7, 0(a7)
	addi	a5, a5, 2
	slli	t0, t0, 1
	add	t0, t6, t0
	sh	a7, 0(t0)
	vx_pred	t4, a1
	bnez	t4, .LBB0_13
# %bb.14:                               #   in Loop: Header=BB0_4 Depth=1
	slli	a1, t1, 1
	lw	a7, 88(sp)                      # 4-byte Folded Reload
	lw	t0, 84(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	slli	s0, s0, 1
	slli	a0, a0, 1
	slli	t2, ra, 1
	lw	t4, 28(sp)                      # 4-byte Folded Reload
	add	a5, t4, s0
	add	a1, t4, a1
	add	t4, t4, t2
	add	a5, a5, a0
	flw	fs8, 0(a5)
	flw	fs9, 8(a1)
	flw	fs10, 0(t4)
	flw	fs11, 8(t4)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, t6, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	t1, t1, 4
	addi	ra, ra, 4
	csrr	a5, tmask
	lw	t4, 76(sp)                      # 4-byte Folded Reload
	lw	s5, 80(sp)                      # 4-byte Folded Reload
.LBB0_15:                               #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	s9, s5, s7
	andi	t0, t4, 4
	andi	a7, t4, 3
	or	t0, t0, s8
	or	a7, a7, s2
	slli	t0, t0, 3
	or	a7, t0, a7
	sltiu	t0, s5, 48
	addi	s5, s5, 16
	slli	s9, s9, 1
	add	s9, a4, s9
	lh	s9, 0(s9)
	addi	t4, t4, 2
	slli	a7, a7, 1
	add	a7, t6, a7
	sh	s9, 0(a7)
	vx_pred	t0, a5
	bnez	t0, .LBB0_15
# %bb.16:                               #   in Loop: Header=BB0_4 Depth=1
	lw	a7, 88(sp)                      # 4-byte Folded Reload
	lw	t0, 84(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	lw	t4, 16(sp)                      # 4-byte Folded Reload
	add	s0, t4, s0
	slli	t1, t1, 1
	add	t2, t4, t2
	slli	ra, ra, 1
	lw	a5, 56(sp)                      # 4-byte Folded Reload
	slli	a5, a5, 4
	add	a0, s0, a0
	add	t1, t4, t1
	add	ra, t4, ra
	flw	fs8, 0(a0)
	flw	fs9, 0(t1)
	flw	fs10, 0(t2)
	flw	fs11, 0(ra)
	slli	s10, s10, 2
	andi	a5, a5, -32
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	add	a5, a0, a5
	add	a5, a5, s10
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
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
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	addi	a0, a0, 1
	lw	a7, 64(sp)                      # 4-byte Folded Reload
	addi	a7, a7, 32
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	lw	s5, 68(sp)                      # 4-byte Folded Reload
	add	s5, s5, a1
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	addi	ra, ra, 16
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	bne	a0, a1, .LBB0_4
# %bb.17:                               # %.loopexit.loopexit
	lw	t1, 12(sp)                      # 4-byte Folded Reload
	lw	t0, 80(sp)                      # 4-byte Folded Reload
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	lw	t3, 76(sp)                      # 4-byte Folded Reload
	lw	a7, 4(sp)                       # 4-byte Folded Reload
	j	.LBB0_19
.LBB0_18:
	slli	a7, a7, 4
	slli	a0, a0, 3
	andi	a1, t0, 7
	or	s3, a0, a1
.LBB0_19:                               # %.loopexit
	lw	a5, 52(sp)                      # 4-byte Folded Reload
	add	a5, a5, t2
	add	a0, t3, a7
	slli	a1, s3, 2
	li	a4, 127
	sub	a7, a4, t0
	mul	a4, a3, a0
	slli	a4, a4, 2
	add	a4, a4, a1
	slli	a1, a3, 3
	add	a4, t1, a4
	csrr	a6, tmask
	srli	a7, a7, 3
	andi	a7, a7, -2
	add	a7, a0, a7
	addi	a7, a7, 2
	slt	a3, s3, a3
	j	.LBB0_21
.LBB0_20:                               # %join_stub
                                        #   in Loop: Header=BB0_21 Depth=1
	vx_join	t0
	addi	a5, a5, 64
	add	a4, a4, a1
	addi	a0, a0, 2
	xor	t0, a0, a7
	seqz	t0, t0
	vx_pred_n	t0, a6
	bnez	t0, .LBB0_23
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	slt	t0, a0, a2
	and	t1, a3, t0
	vx_split_n	t0, t1
	beqz	t1, .LBB0_20
# %bb.22:                               #   in Loop: Header=BB0_21 Depth=1
	flw	fa5, 0(a5)
	fsw	fa5, 0(a4)
	j	.LBB0_20
.LBB0_23:
	lw	ra, 172(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 176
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
