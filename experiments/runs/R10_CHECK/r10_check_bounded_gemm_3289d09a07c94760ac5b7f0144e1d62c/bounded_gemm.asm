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
	sw	a0, 156(sp)
	lw	a4, 0(a0)
	lw	a5, 8(a0)
	lw	t1, 16(a0)
	lw	a3, 24(a0)
	lw	t2, 28(a0)
	lw	a2, 32(a0)
	lw	a1, 36(a0)
	sw	a4, 152(sp)
	sw	a5, 148(sp)
	sw	t1, 144(sp)
	sw	a3, 140(sp)
	sw	t2, 136(sp)
	sw	a2, 132(sp)
	sw	a1, 128(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 124(sp)
	#APP
	csrr	t5, 3287
	#NO_APP
	sw	t5, 120(sp)
	#APP
	csrr	t4, 3283
	#NO_APP
	#APP
	csrr	t0, 3295
	#NO_APP
	li	a4, 127
	slli	t6, t4, 2
	sub	a5, a4, t4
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
	csrr	s2, 3280
	#NO_APP
	#APP
	csrr	t3, 3282
	#NO_APP
	addi	a2, a2, 63
	srai	a4, a2, 31
	srli	a4, a4, 26
	add	a2, a2, a4
	#APP
	.insn r 11, 4, 0, zero, s2, t3
	#NO_APP
	srai	a2, a2, 6
	slt	a4, a2, a1
	czero.eqz	a2, a2, a4
	czero.nez	a1, a1, a4
	or	a1, a2, a1
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	sgtz	a1, a1
	vx_split_n	a2, a1
	beqz	a1, .LBB0_5
# %bb.3:
	sw	t6, 16(sp)                      # 4-byte Folded Spill
	#APP
	csrr	a1, 3281
	#NO_APP
	addi	s6, s2, 256
	addi	s1, t0, 512
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	sw	t1, 32(sp)                      # 4-byte Folded Spill
	sw	t2, 28(sp)                      # 4-byte Folded Spill
	sw	a2, 12(sp)                      # 4-byte Folded Spill
	beqz	a1, .LBB0_6
# %bb.4:                                # %._crit_edge
	slli	a1, s6, 4
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	slli	a0, a0, 4
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:
	slli	a0, a0, 4
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	slli	a0, t5, 3
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	j	.LBB0_15
.LBB0_6:
	slli	a2, a0, 4
	slli	a4, s6, 4
	lui	a0, 524288
	addi	a0, a0, 1
	#APP
	.insn r 11, 6, 0, a0, s6, a0
	#NO_APP
	mv	t6, s1
	sw	a2, 48(sp)                      # 4-byte Folded Spill
	sw	a4, 40(sp)                      # 4-byte Folded Spill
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
	addi	t6, s2, 512
	sw	t5, 20(sp)                      # 4-byte Folded Spill
	slli	t5, t5, 3
	sw	t5, 44(sp)                      # 4-byte Folded Spill
	andi	a2, t4, 12
	sw	a2, 100(sp)                     # 4-byte Folded Spill
	slli	a2, t4, 6
	sw	t4, 24(sp)                      # 4-byte Folded Spill
	slli	a4, t4, 5
	lui	a5, 1
	li	a6, 19
	li	a7, 5
	li	t1, 21
	lw	t2, 104(sp)                     # 4-byte Folded Reload
	neg	t2, t2
	sw	t2, 96(sp)                      # 4-byte Folded Spill
	li	s9, 1
	csrr	t2, tmask
	sw	t2, 92(sp)                      # 4-byte Folded Spill
	lui	t2, 524288
	slli	a1, a1, 9
	sw	t6, 112(sp)                     # 4-byte Folded Spill
	slli	t4, t6, 4
	andi	a2, a2, 768
	sw	a2, 88(sp)                      # 4-byte Folded Spill
	andi	a4, a4, 384
	addi	t6, a5, 640
	slli	a6, a6, 8
	addi	s0, a5, 896
	slli	a7, a7, 10
	addi	s3, a5, 1152
	slli	t1, t1, 8
	addi	s4, a5, 1408
	add	a1, t0, a1
	sw	a1, 108(sp)                     # 4-byte Folded Spill
	addi	t4, t4, 1
	sw	t4, 36(sp)                      # 4-byte Folded Spill
	add	a4, t0, a4
	sw	a4, 84(sp)                      # 4-byte Folded Spill
	add	t6, t0, t6
	sw	t6, 80(sp)                      # 4-byte Folded Spill
	add	a6, t0, a6
	sw	a6, 76(sp)                      # 4-byte Folded Spill
	add	s0, t0, s0
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	add	a7, t0, a7
	sw	a7, 68(sp)                      # 4-byte Folded Spill
	add	s3, t0, s3
	sw	s3, 64(sp)                      # 4-byte Folded Spill
	add	t1, t0, t1
	sw	t1, 60(sp)                      # 4-byte Folded Spill
	add	s4, t0, s4
	sw	s4, 56(sp)                      # 4-byte Folded Spill
	addi	t2, t2, 1
	sw	t2, 52(sp)                      # 4-byte Folded Spill
	j	.LBB0_10
.LBB0_8:                                #   in Loop: Header=BB0_10 Depth=1
	lw	a4, 116(sp)                     # 4-byte Folded Reload
	beqz	a4, .LBB0_13
.LBB0_9:                                # %join_stub36
                                        #   in Loop: Header=BB0_10 Depth=1
	addi	t6, a0, 1024
	addi	s5, s5, 64
	vx_join	a1
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t3
	#NO_APP
	andi	a0, a0, 1024
	#APP
	csrr	a6, tid
	#NO_APP
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	or	a0, a0, a1
	slli	a0, a0, 1
	add	a0, s1, a0
	addi	s3, a0, 16
	addi	a5, a0, 32
	addi	t1, a0, 48
	addi	a7, a0, 64
	addi	t2, a0, 80
	srli	t4, a6, 1
	andi	s7, a6, 1
	slli	a4, a6, 2
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	add	a1, t4, a1
	addi	s0, s7, 2
	addi	s8, s7, 4
	addi	s10, s7, 6
	andi	a4, a4, 4
	slli	t4, t4, 7
	slli	a1, a1, 3
	or	s11, a1, s7
	addi	ra, a1, 16
	or	s4, a1, s0
	slli	s11, s11, 2
	add	s11, t0, s11
	flw	ft0, 0(s11)
	or	s11, a1, s8
	or	a1, a1, s10
	or	s0, ra, s0
	or	t5, ra, s8
	mv	a2, s1
	or	s1, ra, s10
	or	s8, ra, s7
	slli	s8, s8, 2
	add	s8, t0, s8
	flw	ft1, 0(s8)
	or	s10, t4, a4
	slli	s4, s4, 2
	add	s4, t0, s4
	flw	ft2, 0(s4)
	add	s4, a0, a4
	add	s4, s4, t4
	slli	s0, s0, 2
	add	s0, t0, s0
	flw	ft3, 0(s0)
	addi	s8, s10, 8
	slli	s11, s11, 2
	add	s11, t0, s11
	flw	ft4, 0(s11)
	addi	s11, s10, 256
	addi	s10, s10, 264
	slli	a1, a1, 2
	slli	t5, t5, 2
	add	t5, t0, t5
	flw	ft5, 0(t5)
	add	t5, a0, s8
	add	a1, t0, a1
	flw	ft6, 0(a1)
	add	a1, a0, s11
	slli	s1, s1, 2
	add	s1, t0, s1
	flw	ft7, 0(s1)
	#APP
	csrr	s0, ng
	#NO_APP
	flw	fs8, 0(s4)
	add	s1, a0, s10
	flw	fs9, 0(t5)
	flw	fs10, 0(a1)
	flw	fs11, 0(s1)
	add	a1, s3, a4
	add	t5, a1, t4
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s0
	add	s1, s3, s8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t5)
	add	a1, s3, s11
	add	s3, s3, s10
	flw	fs9, 0(s1)
	flw	fs10, 0(a1)
	flw	fs11, 0(s3)
	add	a1, a5, a4
	add	t5, a1, t4
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	add	s1, a5, s8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t5)
	add	a1, a5, s11
	add	a5, a5, s10
	flw	fs9, 0(s1)
	mv	s1, a2
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	add	a1, t1, a4
	add	a5, a1, t4
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	add	t5, t1, s8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a5)
	add	a1, t1, s11
	add	t1, t1, s10
	flw	fs9, 0(t5)
	flw	fs10, 0(a1)
	flw	fs11, 0(t1)
	addi	a5, a0, 96
	add	t1, a7, a4
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	add	t1, t1, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t1)
	add	a1, a7, s8
	flw	fs9, 0(a1)
	add	a1, a7, s11
	add	a7, a7, s10
	flw	fs10, 0(a1)
	flw	fs11, 0(a7)
	addi	a0, a0, 112
	add	a7, t2, a4
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	add	a7, a7, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a7)
	add	a1, t2, s8
	flw	fs9, 0(a1)
	add	a1, t2, s11
	flw	fs10, 0(a1)
	add	a1, a5, a4
	add	t2, t2, s10
	flw	fs11, 0(t2)
	add	a4, a0, a4
	add	a7, a1, t4
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	add	t4, a4, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a7)
	add	a1, a5, s8
	flw	fs9, 0(a1)
	add	a1, a5, s11
	flw	fs10, 0(a1)
	add	a5, a5, s10
	flw	fs11, 0(a5)
	add	s8, a0, s8
	add	s11, a0, s11
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	add	a0, a0, s10
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t4)
	flw	fs9, 0(s8)
	flw	fs10, 0(s11)
	flw	fs11, 0(a0)
	slli	a6, a6, 4
	andi	a0, a6, -32
	slli	s7, s7, 2
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	add	a0, a0, s7
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	addi	s9, s9, 1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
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
	.insn r 11, 4, 0, zero, s2, t3
	#NO_APP
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	add	a0, a0, s9
	addi	a0, a0, -1
	seqz	a1, a0
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	vx_pred_n	a1, a0
	mv	a0, t6
	bnez	a1, .LBB0_14
.LBB0_10:                               # =>This Inner Loop Header: Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, t3
	#NO_APP
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	slt	a4, s9, a1
	vx_split_n	a1, a4
	beqz	a4, .LBB0_8
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a4, 116(sp)                     # 4-byte Folded Reload
	bnez	a4, .LBB0_9
# %bb.12:                               #   in Loop: Header=BB0_10 Depth=1
	addi	a4, a0, 1024
	addi	a5, s5, 64
	andi	a4, a4, 1024
	slli	a4, a4, 1
	add	t6, s1, a4
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a4, s6, a2
	#NO_APP
	lw	a4, 48(sp)                      # 4-byte Folded Reload
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a5, a4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_8
.LBB0_13:                               #   in Loop: Header=BB0_10 Depth=1
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	lw	a4, 52(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a4, a2, a4
	#NO_APP
	lw	t6, 108(sp)                     # 4-byte Folded Reload
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	lw	a4, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a4, a2, s5
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_9
.LBB0_14:                               # %.loopexit.loopexit
	lw	t1, 32(sp)                      # 4-byte Folded Reload
	lw	t2, 28(sp)                      # 4-byte Folded Reload
	lw	t4, 24(sp)                      # 4-byte Folded Reload
	lw	t5, 20(sp)                      # 4-byte Folded Reload
	lw	t6, 16(sp)                      # 4-byte Folded Reload
	lw	a2, 12(sp)                      # 4-byte Folded Reload
.LBB0_15:                               # %join_stub37
	vx_join	a2
	andi	a2, t4, 7
	add	t0, t0, t6
	srli	a0, t4, 3
	slli	a4, t5, 5
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	li	a1, 127
	sub	a5, a1, t4
	slli	a1, t2, 3
	lw	a6, 44(sp)                      # 4-byte Folded Reload
	or	a6, a6, a2
	slli	a2, a2, 2
	add	a2, a4, a2
	mul	a4, t2, a0
	slli	a4, a4, 2
	add	a4, a4, a2
	csrr	a2, tmask
	srli	a5, a5, 3
	andi	a5, a5, -2
	add	a5, a0, a5
	add	a4, t1, a4
	addi	a5, a5, 2
	slt	a6, a6, t2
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
