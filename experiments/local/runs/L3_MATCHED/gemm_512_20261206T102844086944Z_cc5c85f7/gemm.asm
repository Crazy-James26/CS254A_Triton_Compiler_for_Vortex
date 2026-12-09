	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -208
	sw	ra, 204(sp)                     # 4-byte Folded Spill
	sw	a0, 148(sp)
	lw	a1, 0(a0)
	lw	a3, 8(a0)
	lw	t1, 16(a0)
	lw	t0, 24(a0)
	lw	a7, 28(a0)
	lw	a2, 32(a0)
	sw	a1, 144(sp)
	sw	a3, 140(sp)
	sw	t1, 136(sp)
	sw	t0, 132(sp)
	sw	a7, 128(sp)
	sw	a2, 124(sp)
	#APP
	csrr	a1, 3286
	#NO_APP
	sw	a1, 120(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 116(sp)
	#APP
	csrr	t2, 3283
	#NO_APP
	#APP
	csrr	t5, 3295
	#NO_APP
	li	a3, 127
	slli	t3, t2, 2
	sub	a4, a3, t2
	add	a3, t5, t3
	srli	a4, a4, 4
	add	a5, t3, t5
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
	csrr	s1, 3280
	#NO_APP
	#APP
	csrr	s2, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	addi	a2, a2, 63
	li	a3, 63
	bge	a3, a2, .LBB0_5
# %bb.3:
	addi	a5, s1, 256
	srai	a3, a2, 31
	#APP
	csrr	a4, 3281
	#NO_APP
	srli	a3, a3, 26
	add	a2, a2, a3
	srai	a2, a2, 6
	sw	a2, 72(sp)                      # 4-byte Folded Spill
	addi	a6, t5, 512
	sw	a4, 44(sp)                      # 4-byte Folded Spill
	sw	t0, 20(sp)                      # 4-byte Folded Spill
	sw	a7, 16(sp)                      # 4-byte Folded Spill
	sw	t1, 12(sp)                      # 4-byte Folded Spill
	sw	t3, 4(sp)                       # 4-byte Folded Spill
	beqz	a4, .LBB0_6
# %bb.4:                                # %._crit_edge
	slli	a1, a1, 4
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	slli	a1, a5, 4
	slli	a0, a0, 3
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:
	slli	a3, a1, 4
	slli	a5, a0, 3
	j	.LBB0_13
.LBB0_6:
	li	a2, 0
	mv	t6, a6
	lui	a3, 524288
	slli	a4, a1, 4
	slli	a7, a5, 4
	addi	a3, a3, 2
	#APP
	.insn r 11, 6, 0, a1, a5, a3
	#NO_APP
	sw	a4, 40(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a7, a2, a4
	#NO_APP
	li	a1, 9
	slli	a0, a0, 3
	slli	a1, a1, 9
	sw	a7, 32(sp)                      # 4-byte Folded Spill
	addi	a7, a7, 1
	add	a1, t5, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	sw	a7, 28(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a7, a0, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_7:
	li	a4, 0
	li	a0, 9
	andi	a1, t2, 12
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	slli	a1, t2, 6
	sw	t2, 8(sp)                       # 4-byte Folded Spill
	slli	a2, t2, 5
	lw	a3, 72(sp)                      # 4-byte Folded Reload
	neg	a3, a3
	sw	a3, 56(sp)                      # 4-byte Folded Spill
	li	a7, 64
	lui	a3, 524288
	slli	a0, a0, 9
	andi	a1, a1, 768
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	andi	a1, a2, 384
	addi	a3, a3, 2
	sw	a3, 24(sp)                      # 4-byte Folded Spill
	add	a0, t5, a0
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	sw	t5, 76(sp)                      # 4-byte Folded Spill
	add	a1, t5, a1
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	li	a3, 1
	sw	a5, 68(sp)                      # 4-byte Folded Spill
	sw	s1, 64(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_8:                                #   in Loop: Header=BB0_9 Depth=1
	#APP
	csrr	t4, tid
	#NO_APP
	#APP
	csrr	a0, ng
	#NO_APP
	andi	a1, a4, 1024
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	or	a2, a1, a2
	sw	a3, 104(sp)                     # 4-byte Folded Spill
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	add	a1, a3, a1
	slli	a2, a2, 1
	sw	a4, 112(sp)                     # 4-byte Folded Spill
	add	a4, a6, a2
	sw	a7, 108(sp)                     # 4-byte Folded Spill
	srli	a7, t4, 1
	slli	a3, t4, 2
	andi	t5, t4, 1
	sub	a1, a1, a0
	addi	a2, a4, 16
	addi	a5, a4, 32
	addi	s10, a4, 48
	addi	s11, a4, 64
	addi	s6, a4, 80
	addi	t3, a4, 96
	addi	s5, a4, 112
	slli	t4, t4, 4
	sw	t4, 96(sp)                      # 4-byte Folded Spill
	andi	a0, a3, 4
	slli	t2, a7, 7
	lw	a3, 60(sp)                      # 4-byte Folded Reload
	add	a3, a7, a3
	addi	s0, t5, 6
	addi	ra, t5, 4
	addi	t6, t5, 2
	addi	t0, a1, 128
	addi	a7, a1, 256
	addi	t4, a1, 384
	addi	t1, a1, 512
	sw	t1, 84(sp)                      # 4-byte Folded Spill
	addi	t1, a1, 640
	sw	t1, 88(sp)                      # 4-byte Folded Spill
	addi	t1, a1, 768
	sw	t1, 92(sp)                      # 4-byte Folded Spill
	addi	t1, a1, 896
	sw	t1, 100(sp)                     # 4-byte Folded Spill
	or	t1, t2, a0
	slli	s3, a3, 3
	add	s4, a4, a0
	add	s9, s4, t2
	addi	s4, t1, 8
	addi	s7, t1, 256
	flw	fs8, 0(s9)
	add	s9, a4, s4
	flw	fs9, 0(s9)
	add	s9, a4, s7
	flw	fs10, 0(s9)
	addi	a3, s3, 16
	addi	t1, t1, 264
	add	a4, a4, t1
	flw	fs11, 0(a4)
	or	a4, a3, s0
	slli	a4, a4, 2
	mv	s1, a6
	lw	a6, 76(sp)                      # 4-byte Folded Reload
	add	a4, a6, a4
	flw	ft7, 0(a4)
	add	s8, a2, a0
	or	a4, s3, s0
	slli	a4, a4, 2
	add	a4, a6, a4
	flw	ft6, 0(a4)
	or	a4, a3, ra
	slli	a4, a4, 2
	add	a4, a6, a4
	flw	ft5, 0(a4)
	add	s9, a5, a0
	or	a4, s3, ra
	slli	a4, a4, 2
	add	a4, a6, a4
	flw	ft4, 0(a4)
	or	a4, a3, t6
	slli	a4, a4, 2
	add	a4, a6, a4
	flw	ft3, 0(a4)
	add	ra, s10, a0
	or	a4, s3, t6
	slli	a4, a4, 2
	add	a4, a6, a4
	flw	ft2, 0(a4)
	add	a4, s11, a0
	or	a3, a3, t5
	slli	a3, a3, 2
	add	a3, a6, a3
	flw	ft1, 0(a3)
	add	t6, s6, a0
	or	a3, s3, t5
	slli	a3, a3, 2
	add	a3, a6, a3
	mv	a6, s1
	flw	ft0, 0(a3)
	add	s0, t3, a0
	add	a0, s5, a0
	add	s8, s8, t2
	add	a3, a2, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	s1, 64(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	flw	fs8, 0(s8)
	add	a1, a2, s7
	add	a2, a2, t1
	flw	fs9, 0(a3)
	flw	fs10, 0(a1)
	flw	fs11, 0(a2)
	add	s9, s9, t2
	add	a2, a5, s4
	add	a3, a5, s7
	add	a5, a5, t1
	mv	a1, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	flw	fs8, 0(s9)
	flw	fs9, 0(a2)
	flw	fs10, 0(a3)
	flw	fs11, 0(a5)
	lw	a5, 68(sp)                      # 4-byte Folded Reload
	add	ra, ra, t2
	add	a2, s10, s4
	add	a3, s10, s7
	add	s10, s10, t1
	mv	a1, a7
	lw	a7, 108(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	flw	fs8, 0(ra)
	flw	fs9, 0(a2)
	flw	fs10, 0(a3)
	flw	fs11, 0(s10)
	add	a4, a4, t2
	add	a2, s11, s4
	add	a3, s11, s7
	add	s11, s11, t1
	mv	a1, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	flw	fs8, 0(a4)
	lw	a4, 112(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a2)
	flw	fs10, 0(a3)
	flw	fs11, 0(s11)
	add	t6, t6, t2
	add	a2, s6, s4
	add	a3, s6, s7
	add	s6, s6, t1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	flw	fs8, 0(t6)
	flw	fs9, 0(a2)
	flw	fs10, 0(a3)
	flw	fs11, 0(s6)
	add	s0, s0, t2
	add	a2, t3, s4
	add	a3, t3, s7
	add	t3, t3, t1
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	flw	fs8, 0(s0)
	flw	fs9, 0(a2)
	flw	fs10, 0(a3)
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(t3)
	add	a0, a0, t2
	add	s4, s5, s4
	add	s7, s5, s7
	add	t1, s5, t1
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	flw	fs8, 0(a0)
	flw	fs9, 0(s4)
	flw	fs10, 0(s7)
	flw	fs11, 0(t1)
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	andi	a0, a0, -32
	slli	t5, t5, 2
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	add	a0, a0, t5
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	addi	a4, a4, 1024
	addi	a3, a3, 1
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	add	a0, a0, a3
	addi	a7, a7, 64
	li	a1, 1
	beq	a0, a1, .LBB0_12
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	#APP
	.insn r 11, 4, 0, zero, a5, s2
	#NO_APP
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	bge	a3, a0, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_8
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	andi	a0, a3, 1
	slli	t6, a0, 11
	add	t6, a6, t6
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a5, a1
	#NO_APP
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a7, a1
	#NO_APP
	slli	a0, a0, 10
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	add	a1, a1, a0
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a1, a0, a7
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_8
.LBB0_12:                               # %.loopexit.loopexit
	lw	t0, 20(sp)                      # 4-byte Folded Reload
	lw	a7, 16(sp)                      # 4-byte Folded Reload
	lw	t1, 12(sp)                      # 4-byte Folded Reload
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	lw	t5, 76(sp)                      # 4-byte Folded Reload
	lw	t3, 4(sp)                       # 4-byte Folded Reload
	lw	a3, 40(sp)                      # 4-byte Folded Reload
	lw	a5, 36(sp)                      # 4-byte Folded Reload
.LBB0_13:                               # %.loopexit
	andi	a0, t2, 7
	add	t5, t5, t3
	srli	a1, t2, 3
	or	a5, a5, a0
	li	a2, 127
	add	a0, a3, a1
	sub	a4, a2, t2
	mul	a1, a7, a0
	slli	a2, a5, 2
	slli	a1, a1, 2
	add	a2, a1, a2
	slli	a1, a7, 3
	add	a2, t1, a2
	csrr	a3, tmask
	srli	a4, a4, 3
	andi	a4, a4, -2
	add	a4, a0, a4
	addi	a4, a4, 2
	slt	a5, a5, a7
	j	.LBB0_15
.LBB0_14:                               # %join_stub
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	a6
	addi	t5, t5, 64
	add	a2, a2, a1
	addi	a0, a0, 2
	xor	a6, a0, a4
	seqz	a6, a6
	vx_pred_n	a6, a3
	bnez	a6, .LBB0_17
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	slt	a6, a0, t0
	and	a7, a5, a6
	vx_split_n	a6, a7
	beqz	a7, .LBB0_14
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=1
	flw	fa5, 0(t5)
	fsw	fa5, 0(a2)
	j	.LBB0_14
.LBB0_17:
	lw	ra, 204(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 208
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
