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
	sw	a0, 160(sp)
	lw	a1, 0(a0)
	lw	a5, 8(a0)
	lw	a7, 16(a0)
	lw	a3, 24(a0)
	lw	a6, 28(a0)
	lw	a4, 32(a0)
	lw	a2, 36(a0)
	sw	a1, 156(sp)
	sw	a5, 152(sp)
	sw	a7, 12(sp)                      # 4-byte Folded Spill
	sw	a7, 148(sp)
	sw	a3, 96(sp)                      # 4-byte Folded Spill
	sw	a3, 144(sp)
	sw	a6, 16(sp)                      # 4-byte Folded Spill
	sw	a6, 140(sp)
	sw	a4, 136(sp)
	sw	a2, 132(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 128(sp)
	#APP
	csrr	a1, 3287
	#NO_APP
	sw	a1, 124(sp)
	#APP
	csrr	a3, 3283
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	li	a5, 127
	slli	t0, a3, 2
	sw	a3, 20(sp)                      # 4-byte Folded Spill
	sub	a6, a5, a3
	add	a5, a7, t0
	srli	a6, a6, 4
	sw	t0, 8(sp)                       # 4-byte Folded Spill
	add	t0, t0, a7
	slli	a6, a6, 6
	add	a6, a6, t0
	addi	a6, a6, 64
	csrr	t0, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	addi	a5, a5, 64
	xor	t1, a5, a6
	seqz	t1, t1
	vx_pred_n	t1, t0
	beqz	t1, .LBB0_1
# %bb.2:
	#APP
	csrr	a3, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	addi	a4, a4, 63
	srai	a5, a4, 31
	srli	a5, a5, 26
	add	a4, a4, a5
	#APP
	.insn r 11, 4, 0, zero, a3, a6
	#NO_APP
	srai	a4, a4, 6
	slt	a5, a4, a2
	czero.eqz	a4, a4, a5
	czero.nez	a2, a2, a5
	or	a2, a4, a2
	sw	a2, 88(sp)                      # 4-byte Folded Spill
	sgtz	a2, a2
	vx_split_n	a4, a2
	beqz	a2, .LBB0_5
# %bb.3:
	#APP
	csrr	a2, 3281
	#NO_APP
	addi	t0, a3, 256
	addi	s0, a7, 512
	sw	a2, 44(sp)                      # 4-byte Folded Spill
	sw	a4, 4(sp)                       # 4-byte Folded Spill
	beqz	a2, .LBB0_6
# %bb.4:                                # %._crit_edge
	slli	a0, a0, 4
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	slli	a0, t0, 4
	slli	a1, a1, 3
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:
	slli	a0, a0, 4
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	slli	a1, a1, 3
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	j	.LBB0_13
.LBB0_6:
	mv	t6, s0
	lui	a4, 524288
	slli	a5, a0, 4
	slli	t2, t0, 4
	addi	a4, a4, 2
	#APP
	.insn r 11, 6, 0, a0, t0, a4
	#NO_APP
	sw	a5, 40(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, t2, a2, a5
	#NO_APP
	li	a0, 9
	slli	a4, a1, 3
	slli	a0, a0, 9
	sw	t2, 32(sp)                      # 4-byte Folded Spill
	addi	t2, t2, 1
	add	a1, a7, a0
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	sw	a4, 36(sp)                      # 4-byte Folded Spill
	sw	t2, 28(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, t2, a4, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_7:
	li	a5, 0
	li	a0, 9
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	andi	a1, a2, 12
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	slli	a1, a2, 6
	slli	a2, a2, 5
	lw	a4, 88(sp)                      # 4-byte Folded Reload
	neg	a4, a4
	sw	a4, 60(sp)                      # 4-byte Folded Spill
	li	t2, 1
	li	t3, 64
	csrr	a4, tmask
	sw	a4, 56(sp)                      # 4-byte Folded Spill
	lui	a4, 524288
	slli	a0, a0, 9
	andi	a1, a1, 768
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	andi	a1, a2, 384
	add	a0, a7, a0
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	sw	a7, 84(sp)                      # 4-byte Folded Spill
	add	a1, a7, a1
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	addi	a4, a4, 2
	sw	a4, 24(sp)                      # 4-byte Folded Spill
	sw	a3, 80(sp)                      # 4-byte Folded Spill
	sw	a6, 76(sp)                      # 4-byte Folded Spill
	sw	t0, 72(sp)                      # 4-byte Folded Spill
	sw	s0, 68(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_8:                                # %join_stub40
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	a0
	#APP
	csrr	a1, tid
	#NO_APP
	andi	a4, t1, 1024
	addi	t1, t1, 1024
	addi	t2, t2, 1
	sw	t2, 120(sp)                     # 4-byte Folded Spill
	addi	t3, t3, 64
	sw	t3, 116(sp)                     # 4-byte Folded Spill
	lw	s4, 92(sp)                      # 4-byte Folded Reload
	add	s9, s4, a4
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	or	a0, a4, a0
	slli	a0, a0, 1
	add	a0, s0, a0
	srli	a4, a1, 1
	andi	s4, a1, 1
	slli	a5, a1, 2
	addi	ra, a0, 16
	addi	t3, a0, 32
	addi	s10, a0, 48
	addi	t5, a0, 64
	addi	t2, a0, 80
	addi	s2, a0, 96
	sw	s2, 100(sp)                     # 4-byte Folded Spill
	addi	a2, a0, 112
	sw	a2, 104(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 4
	lw	a6, 64(sp)                      # 4-byte Folded Reload
	add	a6, a4, a6
	addi	s3, s4, 2
	addi	t6, s4, 4
	addi	a3, s4, 6
	andi	a5, a5, 4
	slli	a4, a4, 7
	andi	a1, a1, -32
	sw	a1, 112(sp)                     # 4-byte Folded Spill
	slli	a6, a6, 3
	or	a1, a4, a5
	add	t4, a0, a5
	add	s1, ra, a5
	add	s11, t3, a5
	add	s7, s10, a5
	add	s6, t5, a5
	add	s0, t2, a5
	add	s2, s2, a5
	add	a5, a2, a5
	or	t0, a6, s4
	addi	s5, a6, 16
	or	a7, a6, s3
	add	s8, t4, a4
	add	s1, s1, a4
	add	s11, s11, a4
	add	s7, s7, a4
	add	s6, s6, a4
	add	s0, s0, a4
	add	s2, s2, a4
	add	a4, a5, a4
	sw	a4, 108(sp)                     # 4-byte Folded Spill
	or	a5, a6, t6
	or	a4, a6, a3
	slli	t0, t0, 2
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	add	t0, a2, t0
	flw	ft0, 0(t0)
	addi	t4, a1, 8
	or	t0, s5, s3
	or	t6, s5, t6
	or	a3, s5, a3
	or	a6, s5, s4
	slli	a6, a6, 2
	add	a6, a2, a6
	flw	ft1, 0(a6)
	addi	a6, a1, 256
	addi	s3, a1, 264
	slli	a7, a7, 2
	slli	a5, a5, 2
	slli	a4, a4, 2
	add	a7, a2, a7
	flw	ft2, 0(a7)
	add	a1, a0, t4
	slli	t0, t0, 2
	add	t0, a2, t0
	flw	ft3, 0(t0)
	add	a7, a0, a6
	add	a0, a0, s3
	add	a5, a2, a5
	slli	t6, t6, 2
	add	a4, a2, a4
	slli	a3, a3, 2
	add	t6, a2, t6
	add	a3, a2, a3
	flw	ft4, 0(a5)
	mv	a5, t1
	flw	ft5, 0(t6)
	flw	ft6, 0(a4)
	flw	ft7, 0(a3)
	#APP
	csrr	a2, ng
	#NO_APP
	flw	fs8, 0(s8)
	flw	fs9, 0(a1)
	flw	fs10, 0(a7)
	flw	fs11, 0(a0)
	add	a0, ra, t4
	add	a3, ra, a6
	sub	a2, s9, a2
	add	ra, ra, s3
	mv	a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s1)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(ra)
	add	a0, t3, t4
	add	a3, t3, a6
	addi	a1, a2, 128
	add	t3, t3, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s11)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(t3)
	lw	t3, 116(sp)                     # 4-byte Folded Reload
	add	a0, s10, t4
	add	a3, s10, a6
	addi	a1, a2, 256
	add	s10, s10, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s7)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(s10)
	add	a0, t5, t4
	add	a3, t5, a6
	addi	a1, a2, 384
	add	t5, t5, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s6)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(t5)
	add	a0, t2, t4
	add	a3, t2, a6
	addi	a1, a2, 512
	add	t1, t2, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s0)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(t1)
	lw	s0, 68(sp)                      # 4-byte Folded Reload
	lw	s9, 100(sp)                     # 4-byte Folded Reload
	add	a0, s9, t4
	add	a3, s9, a6
	addi	a1, a2, 640
	add	s9, s9, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s2)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(s9)
	lw	a0, 104(sp)                     # 4-byte Folded Reload
	add	t4, a0, t4
	add	a6, a0, a6
	addi	a1, a2, 768
	add	s3, a0, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	flw	fs9, 0(t4)
	flw	fs10, 0(a6)
	flw	fs11, 0(s3)
	slli	t2, s4, 2
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	add	a0, a0, a1
	addi	a1, a2, 896
	add	a0, a0, t2
	lw	t2, 120(sp)                     # 4-byte Folded Reload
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
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	lw	a6, 76(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a3, a6
	#NO_APP
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	add	a0, a0, t2
	addi	a0, a0, -1
	seqz	a0, a0
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	vx_pred_n	a0, a1
	lw	t0, 72(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_12
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	mv	t1, a5
	#APP
	.insn r 11, 4, 0, zero, t0, a6
	#NO_APP
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	slt	a1, t2, a0
	vx_split_n	a0, a1
	beqz	a1, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	bnez	a1, .LBB0_8
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	andi	a1, t2, 1
	slli	t6, a1, 11
	add	t6, s0, t6
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, t0, a2
	#NO_APP
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	lw	a4, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a4, t3, a2
	#NO_APP
	slli	a1, a1, 10
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	add	a1, a2, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, t3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_8
.LBB0_12:                               # %.loopexit.loopexit
	lw	a7, 84(sp)                      # 4-byte Folded Reload
	lw	a4, 4(sp)                       # 4-byte Folded Reload
.LBB0_13:                               # %join_stub41
	vx_join	a4
	lw	a3, 20(sp)                      # 4-byte Folded Reload
	andi	a0, a3, 7
	lw	a1, 8(sp)                       # 4-byte Folded Reload
	add	a7, a7, a1
	srli	a1, a3, 3
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	or	a6, a2, a0
	li	a2, 127
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	add	a0, a0, a1
	sub	a5, a2, a3
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	mul	a1, a3, a0
	slli	a2, a6, 2
	slli	a1, a1, 2
	add	a2, a1, a2
	slli	a1, a3, 3
	lw	a4, 12(sp)                      # 4-byte Folded Reload
	add	a2, a4, a2
	csrr	a4, tmask
	srli	a5, a5, 3
	andi	a5, a5, -2
	add	a5, a0, a5
	addi	a5, a5, 2
	slt	a6, a6, a3
	j	.LBB0_15
.LBB0_14:                               # %join_stub
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	t0
	addi	a7, a7, 64
	add	a2, a2, a1
	addi	a0, a0, 2
	xor	a3, a0, a5
	seqz	a3, a3
	vx_pred_n	a3, a4
	bnez	a3, .LBB0_17
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	slt	a3, a0, a3
	and	a3, a6, a3
	vx_split_n	t0, a3
	beqz	a3, .LBB0_14
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=1
	flw	fa5, 0(a7)
	fsw	fa5, 0(a2)
	j	.LBB0_14
.LBB0_17:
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
