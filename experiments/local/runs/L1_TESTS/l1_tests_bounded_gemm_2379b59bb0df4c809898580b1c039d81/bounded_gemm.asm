	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.bounded_gemm,"axR",@progbits
	.globl	bounded_gemm                    # -- Begin function bounded_gemm
	.p2align	2
	.type	bounded_gemm,@function
bounded_gemm:                           # @bounded_gemm
# %bb.0:
	addi	sp, sp, -208
	sw	ra, 204(sp)                     # 4-byte Folded Spill
	sw	a0, 148(sp)
	lw	a4, 0(a0)
	lw	a5, 8(a0)
	lw	t1, 16(a0)
	lw	a3, 24(a0)
	lw	t4, 28(a0)
	lw	a2, 32(a0)
	lw	a1, 36(a0)
	sw	a4, 144(sp)
	sw	a5, 140(sp)
	sw	t1, 136(sp)
	sw	a3, 132(sp)
	sw	t4, 128(sp)
	sw	a2, 124(sp)
	sw	a1, 120(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 116(sp)
	#APP
	csrr	s0, 3287
	#NO_APP
	sw	s0, 112(sp)
	#APP
	csrr	t5, 3283
	#NO_APP
	#APP
	csrr	t0, 3295
	#NO_APP
	li	a4, 127
	slli	t6, t5, 2
	sub	a5, a4, t5
	add	a4, t0, t6
	srli	a5, a5, 4
	add	a6, t6, t0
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
	csrr	t2, 3280
	#NO_APP
	#APP
	csrr	t3, 3282
	#NO_APP
	addi	a2, a2, 63
	srai	a4, a2, 31
	srli	a4, a4, 26
	add	a2, a2, a4
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	srai	a2, a2, 6
	slt	a4, a2, a1
	czero.eqz	a2, a2, a4
	czero.nez	a1, a1, a4
	or	a1, a2, a1
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	sgtz	a1, a1
	vx_split_n	a2, a1
	beqz	a1, .LBB0_5
# %bb.3:
	sw	t6, 12(sp)                      # 4-byte Folded Spill
	#APP
	csrr	a1, 3281
	#NO_APP
	addi	s6, t2, 256
	addi	s2, t0, 512
	sw	a1, 108(sp)                     # 4-byte Folded Spill
	sw	t1, 28(sp)                      # 4-byte Folded Spill
	sw	t4, 24(sp)                      # 4-byte Folded Spill
	sw	a2, 8(sp)                       # 4-byte Folded Spill
	beqz	a1, .LBB0_6
# %bb.4:                                # %._crit_edge
	slli	a1, s6, 4
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	slli	a0, a0, 4
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:
	slli	a0, a0, 4
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	slli	a0, s0, 3
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	j	.LBB0_15
.LBB0_6:
	slli	a2, a0, 4
	slli	a4, s6, 4
	lui	a0, 524288
	addi	a0, a0, 1
	#APP
	.insn r 11, 6, 0, a0, s6, a0
	#NO_APP
	mv	t6, s2
	sw	a2, 44(sp)                      # 4-byte Folded Spill
	sw	a4, 36(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a4, a1, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_7:
	li	s5, 0
	li	a0, 0
	li	a1, 9
	addi	t6, t2, 512
	sw	s0, 16(sp)                      # 4-byte Folded Spill
	slli	s0, s0, 3
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	andi	a2, t5, 12
	sw	a2, 96(sp)                      # 4-byte Folded Spill
	slli	a2, t5, 6
	sw	t5, 20(sp)                      # 4-byte Folded Spill
	slli	a4, t5, 5
	lui	a5, 1
	li	a6, 19
	li	a7, 5
	li	t1, 21
	lw	t4, 100(sp)                     # 4-byte Folded Reload
	neg	t4, t4
	sw	t4, 92(sp)                      # 4-byte Folded Spill
	li	s9, 1
	csrr	t4, tmask
	sw	t4, 88(sp)                      # 4-byte Folded Spill
	lui	t4, 524288
	slli	a1, a1, 9
	sw	t6, 104(sp)                     # 4-byte Folded Spill
	slli	t5, t6, 4
	andi	a2, a2, 768
	sw	a2, 84(sp)                      # 4-byte Folded Spill
	andi	a4, a4, 384
	addi	t6, a5, 640
	slli	a6, a6, 8
	addi	s0, a5, 896
	slli	a7, a7, 10
	addi	s3, a5, 1152
	slli	t1, t1, 8
	addi	a5, a5, 1408
	add	a2, t0, a1
	addi	t5, t5, 1
	sw	t5, 32(sp)                      # 4-byte Folded Spill
	add	a4, t0, a4
	sw	a4, 80(sp)                      # 4-byte Folded Spill
	add	t6, t0, t6
	sw	t6, 76(sp)                      # 4-byte Folded Spill
	add	a6, t0, a6
	sw	a6, 72(sp)                      # 4-byte Folded Spill
	add	s0, t0, s0
	sw	s0, 68(sp)                      # 4-byte Folded Spill
	add	a7, t0, a7
	sw	a7, 64(sp)                      # 4-byte Folded Spill
	add	s3, t0, s3
	sw	s3, 60(sp)                      # 4-byte Folded Spill
	add	t1, t0, t1
	sw	t1, 56(sp)                      # 4-byte Folded Spill
	add	a5, t0, a5
	sw	a5, 52(sp)                      # 4-byte Folded Spill
	addi	t4, t4, 1
	sw	t4, 48(sp)                      # 4-byte Folded Spill
	j	.LBB0_10
.LBB0_8:                                #   in Loop: Header=BB0_10 Depth=1
	lw	a4, 108(sp)                     # 4-byte Folded Reload
	beqz	a4, .LBB0_13
.LBB0_9:                                # %join_stub36
                                        #   in Loop: Header=BB0_10 Depth=1
	addi	t6, a0, 1024
	addi	s5, s5, 64
	vx_join	a1
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t3
	#NO_APP
	andi	a0, a0, 1024
	#APP
	csrr	t5, tid
	#NO_APP
	#APP
	csrr	a6, ng
	#NO_APP
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	or	a0, a0, a1
	slli	a0, a0, 1
	add	a0, s2, a0
	addi	ra, a0, 16
	addi	s3, a0, 32
	addi	a5, a0, 48
	addi	a7, a0, 64
	srli	a1, t5, 1
	slli	a4, t5, 2
	andi	s1, t5, 1
	andi	a4, a4, 4
	slli	s8, a1, 7
	lw	t1, 96(sp)                      # 4-byte Folded Reload
	add	a1, a1, t1
	addi	t1, s1, 6
	or	s0, s8, a4
	slli	a1, a1, 3
	add	s10, a0, a4
	addi	s4, a1, 16
	add	t4, s10, s8
	addi	s11, s0, 8
	addi	s10, s0, 256
	addi	s0, s0, 264
	flw	fs8, 0(t4)
	add	t4, a0, s11
	flw	fs9, 0(t4)
	add	t4, a0, s10
	flw	fs10, 0(t4)
	add	t4, a0, s0
	flw	fs11, 0(t4)
	or	t4, s4, t1
	slli	t4, t4, 2
	add	t4, t0, t4
	flw	ft7, 0(t4)
	addi	t4, s1, 4
	or	t1, a1, t1
	slli	t1, t1, 2
	add	t1, t0, t1
	flw	ft6, 0(t1)
	or	t1, s4, t4
	slli	t1, t1, 2
	add	t1, t0, t1
	flw	ft5, 0(t1)
	addi	s7, s1, 2
	or	t1, a1, t4
	slli	t1, t1, 2
	add	t1, t0, t1
	flw	ft4, 0(t1)
	or	t1, s4, s7
	slli	t1, t1, 2
	add	t1, t0, t1
	flw	ft3, 0(t1)
	addi	t1, a0, 80
	or	t4, a1, s7
	or	a1, a1, s1
	slli	t4, t4, 2
	or	s4, s4, s1
	slli	a1, a1, 2
	add	t4, t0, t4
	slli	s4, s4, 2
	add	a1, t0, a1
	add	s4, t0, s4
	flw	ft2, 0(t4)
	flw	ft1, 0(s4)
	flw	ft0, 0(a1)
	sub	a1, a2, a6
	add	t4, ra, a4
	add	t4, t4, s8
	add	s4, ra, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t4)
	add	a1, ra, s10
	add	ra, ra, s0
	flw	fs9, 0(s4)
	flw	fs10, 0(a1)
	flw	fs11, 0(ra)
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a6
	add	t4, s3, a4
	add	t4, t4, s8
	add	s4, s3, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t4)
	add	a1, s3, s10
	add	s3, s3, s0
	flw	fs9, 0(s4)
	flw	fs10, 0(a1)
	flw	fs11, 0(s3)
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a6
	add	t4, a5, a4
	add	t4, t4, s8
	add	s3, a5, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t4)
	add	a1, a5, s10
	add	a5, a5, s0
	flw	fs9, 0(s3)
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	addi	a5, a0, 96
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a6
	add	t4, a7, a4
	add	t4, t4, s8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t4)
	add	a1, a7, s11
	flw	fs9, 0(a1)
	add	a1, a7, s10
	add	a7, a7, s0
	flw	fs10, 0(a1)
	flw	fs11, 0(a7)
	addi	a0, a0, 112
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a6
	add	a7, t1, a4
	add	a7, a7, s8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(a7)
	add	a1, t1, s11
	flw	fs9, 0(a1)
	add	a1, t1, s10
	flw	fs10, 0(a1)
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a6
	add	t1, t1, s0
	flw	fs11, 0(t1)
	add	a7, a5, a4
	add	a4, a0, a4
	add	a7, a7, s8
	add	t4, a4, s8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(a7)
	add	a1, a5, s11
	flw	fs9, 0(a1)
	add	a1, a5, s10
	flw	fs10, 0(a1)
	add	a5, a5, s0
	flw	fs11, 0(a5)
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a6
	add	s11, a0, s11
	add	s10, a0, s10
	add	a0, a0, s0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t4)
	flw	fs9, 0(s11)
	flw	fs10, 0(s10)
	flw	fs11, 0(a0)
	slli	t5, t5, 4
	andi	a0, t5, -32
	slli	s1, s1, 2
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	add	a0, a0, s1
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a6
	addi	s9, s9, 1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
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
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	add	a0, a0, s9
	addi	a0, a0, -1
	seqz	a1, a0
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	vx_pred_n	a1, a0
	mv	a0, t6
	bnez	a1, .LBB0_14
.LBB0_10:                               # =>This Inner Loop Header: Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, t3
	#NO_APP
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	slt	a4, s9, a1
	vx_split_n	a1, a4
	beqz	a4, .LBB0_8
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a4, 108(sp)                     # 4-byte Folded Reload
	bnez	a4, .LBB0_9
# %bb.12:                               #   in Loop: Header=BB0_10 Depth=1
	addi	a4, a0, 1024
	addi	a5, s5, 64
	andi	a4, a4, 1024
	slli	a4, a4, 1
	add	t6, s2, a4
	lw	a4, 48(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a4, s6, a4
	#NO_APP
	lw	a4, 44(sp)                      # 4-byte Folded Reload
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a6, a5, a4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_8
.LBB0_13:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a4, 104(sp)                     # 4-byte Folded Reload
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a4, a4, a5
	#NO_APP
	mv	t6, a2
	lw	a4, 40(sp)                      # 4-byte Folded Reload
	lw	a5, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a5, a4, s5
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_9
.LBB0_14:                               # %.loopexit.loopexit
	lw	t1, 28(sp)                      # 4-byte Folded Reload
	lw	t4, 24(sp)                      # 4-byte Folded Reload
	lw	t5, 20(sp)                      # 4-byte Folded Reload
	lw	s0, 16(sp)                      # 4-byte Folded Reload
	lw	t6, 12(sp)                      # 4-byte Folded Reload
	lw	a2, 8(sp)                       # 4-byte Folded Reload
.LBB0_15:                               # %join_stub37
	vx_join	a2
	andi	a2, t5, 7
	add	t0, t0, t6
	srli	a0, t5, 3
	slli	a4, s0, 5
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	li	a1, 127
	sub	a5, a1, t5
	slli	a1, t4, 3
	lw	a6, 40(sp)                      # 4-byte Folded Reload
	or	a6, a6, a2
	slli	a2, a2, 2
	add	a2, a4, a2
	mul	a4, t4, a0
	slli	a4, a4, 2
	add	a4, a4, a2
	csrr	a2, tmask
	srli	a5, a5, 3
	andi	a5, a5, -2
	add	a5, a0, a5
	add	a4, t1, a4
	addi	a5, a5, 2
	slt	a6, a6, t4
	j	.LBB0_17
.LBB0_16:                               # %join_stub
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a7
	addi	t0, t0, 64
	add	a4, a4, a1
	addi	a0, a0, 2
	xor	a7, a0, a5
	seqz	a7, a7
	vx_pred_n	a7, a2
	bnez	a7, .LBB0_19
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	slt	a7, a0, a3
	and	t1, a6, a7
	vx_split_n	a7, t1
	beqz	t1, .LBB0_16
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	flw	fa5, 0(t0)
	fsw	fa5, 0(a4)
	j	.LBB0_16
.LBB0_19:
	lw	ra, 204(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 208
	ret
.Lfunc_end0:
	.size	bounded_gemm, .Lfunc_end0-bounded_gemm
                                        # -- End function
	.globl	__vx_kentry_bounded_gemm
	.type	__vx_kentry_bounded_gemm,@function
.set __vx_kentry_bounded_gemm, bounded_gemm
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym bounded_gemm
