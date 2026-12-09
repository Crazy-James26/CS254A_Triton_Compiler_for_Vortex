	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.bounded_gemm,"axR",@progbits
	.globl	bounded_gemm                    # -- Begin function bounded_gemm
	.p2align	2
	.type	bounded_gemm,@function
bounded_gemm:                           # @bounded_gemm
# %bb.0:
	addi	sp, sp, -224
	sw	ra, 220(sp)                     # 4-byte Folded Spill
	sw	a0, 164(sp)
	lw	a1, 0(a0)
	lw	a4, 8(a0)
	lw	t2, 16(a0)
	lw	t0, 24(a0)
	lw	t1, 28(a0)
	lw	a3, 32(a0)
	lw	a2, 36(a0)
	sw	a1, 160(sp)
	sw	a4, 156(sp)
	sw	t2, 152(sp)
	sw	t0, 148(sp)
	sw	t1, 144(sp)
	sw	a3, 140(sp)
	sw	a2, 136(sp)
	#APP
	csrr	a1, 3286
	#NO_APP
	sw	a1, 132(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 128(sp)
	#APP
	csrr	t3, 3283
	#NO_APP
	#APP
	csrr	t5, 3295
	#NO_APP
	li	a4, 127
	slli	a6, t3, 2
	sub	a5, a4, t3
	add	a4, t5, a6
	srli	a5, a5, 4
	sw	a6, 32(sp)                      # 4-byte Folded Spill
	add	a6, a6, t5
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
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	s2, 3282
	#NO_APP
	addi	a3, a3, 63
	srai	a4, a3, 31
	srli	a4, a4, 26
	add	a3, a3, a4
	#APP
	.insn r 11, 4, 0, zero, a5, s2
	#NO_APP
	srai	a3, a3, 6
	slt	a4, a3, a2
	czero.eqz	a3, a3, a4
	czero.nez	a2, a2, a4
	or	a2, a3, a2
	sw	a2, 96(sp)                      # 4-byte Folded Spill
	sgtz	a2, a2
	vx_split_n	a3, a2
	beqz	a2, .LBB0_5
# %bb.3:
	#APP
	csrr	a2, 3281
	#NO_APP
	sw	a5, 72(sp)                      # 4-byte Folded Spill
	addi	a5, a5, 256
	addi	a6, t5, 512
	sw	a2, 56(sp)                      # 4-byte Folded Spill
	sw	t0, 28(sp)                      # 4-byte Folded Spill
	sw	t1, 24(sp)                      # 4-byte Folded Spill
	sw	t2, 20(sp)                      # 4-byte Folded Spill
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_6
# %bb.4:                                # %._crit_edge
	slli	a1, a1, 4
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	slli	a1, a5, 4
	slli	a0, a0, 3
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:
	slli	a1, a1, 4
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	slli	a0, a0, 3
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	j	.LBB0_13
.LBB0_6:
	mv	t6, a6
	lui	a3, 524288
	slli	a4, a1, 4
	slli	a7, a5, 4
	addi	a3, a3, 2
	#APP
	.insn r 11, 6, 0, a1, a5, a3
	#NO_APP
	sw	a4, 52(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a7, a2, a4
	#NO_APP
	li	a1, 9
	slli	a0, a0, 3
	slli	a1, a1, 9
	sw	a7, 44(sp)                      # 4-byte Folded Spill
	addi	a7, a7, 1
	add	a1, t5, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	sw	a7, 40(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a7, a0, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_7:
	li	a4, 0
	li	a0, 9
	andi	a1, t3, 12
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	slli	a1, t3, 6
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	slli	a2, t3, 5
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	neg	a3, a3
	sw	a3, 76(sp)                      # 4-byte Folded Spill
	li	a7, 1
	li	s1, 64
	csrr	a3, tmask
	sw	a3, 68(sp)                      # 4-byte Folded Spill
	lui	a3, 524288
	slli	a0, a0, 9
	andi	a1, a1, 768
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	andi	a1, a2, 384
	add	a0, t5, a0
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	sw	t5, 92(sp)                      # 4-byte Folded Spill
	add	a1, t5, a1
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	addi	a3, a3, 2
	sw	a3, 36(sp)                      # 4-byte Folded Spill
	sw	a5, 88(sp)                      # 4-byte Folded Spill
	sw	a6, 84(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_8:                                # %join_stub40
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	a0
	#APP
	csrr	a2, tid
	#NO_APP
	#APP
	csrr	a1, ng
	#NO_APP
	andi	a3, a4, 1024
	addi	a4, a4, 1024
	sw	a4, 116(sp)                     # 4-byte Folded Spill
	addi	a7, a7, 1
	addi	s1, s1, 64
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	or	a0, a3, a0
	lw	a5, 100(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	slli	a0, a0, 1
	add	a0, a6, a0
	srli	a5, a2, 1
	slli	a6, a2, 2
	andi	t5, a2, 1
	sub	a1, a3, a1
	addi	a4, a0, 16
	addi	s9, a0, 32
	addi	t1, a0, 48
	addi	s7, a0, 64
	addi	s4, a0, 80
	addi	t2, a0, 96
	addi	t4, a0, 112
	slli	a2, a2, 4
	sw	a2, 124(sp)                     # 4-byte Folded Spill
	andi	a2, a6, 4
	slli	s6, a5, 7
	lw	s0, 80(sp)                      # 4-byte Folded Reload
	add	s0, a5, s0
	addi	s8, t5, 6
	addi	s11, t5, 4
	addi	t6, t5, 2
	addi	t0, a1, 128
	mv	a5, a7
	addi	a7, a1, 256
	addi	a6, a1, 384
	addi	a3, a1, 512
	sw	a3, 104(sp)                     # 4-byte Folded Spill
	addi	a3, a1, 640
	sw	a3, 108(sp)                     # 4-byte Folded Spill
	addi	a3, a1, 768
	sw	a3, 112(sp)                     # 4-byte Folded Spill
	addi	a3, a1, 896
	sw	a3, 120(sp)                     # 4-byte Folded Spill
	or	s3, s6, a2
	slli	a3, s0, 3
	add	s5, a0, a2
	add	s10, s5, s6
	addi	ra, s3, 8
	addi	s5, s3, 256
	flw	fs8, 0(s10)
	add	s10, a0, ra
	flw	fs9, 0(s10)
	add	s10, a0, s5
	flw	fs10, 0(s10)
	addi	s0, a3, 16
	addi	s3, s3, 264
	add	a0, a0, s3
	flw	fs11, 0(a0)
	or	a0, s0, s8
	slli	a0, a0, 2
	lw	t3, 92(sp)                      # 4-byte Folded Reload
	add	a0, t3, a0
	flw	ft7, 0(a0)
	add	a0, a4, a2
	or	s8, a3, s8
	slli	s8, s8, 2
	add	s8, t3, s8
	flw	ft6, 0(s8)
	or	s8, s0, s11
	slli	s8, s8, 2
	add	s8, t3, s8
	flw	ft5, 0(s8)
	add	s10, s9, a2
	or	s8, a3, s11
	slli	s8, s8, 2
	add	s8, t3, s8
	flw	ft4, 0(s8)
	or	s8, s0, t6
	slli	s8, s8, 2
	add	s8, t3, s8
	flw	ft3, 0(s8)
	add	s11, t1, a2
	or	t6, a3, t6
	slli	t6, t6, 2
	add	t6, t3, t6
	flw	ft2, 0(t6)
	add	t6, s7, a2
	or	s0, s0, t5
	slli	s0, s0, 2
	add	s0, t3, s0
	flw	ft1, 0(s0)
	add	s8, s4, a2
	or	a3, a3, t5
	slli	a3, a3, 2
	add	a3, t3, a3
	flw	ft0, 0(a3)
	add	a3, t2, a2
	add	a2, t4, a2
	add	a0, a0, s6
	add	s0, a4, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	t3, 72(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t3, s2
	#NO_APP
	flw	fs8, 0(a0)
	add	a0, a4, s5
	add	a4, a4, s3
	flw	fs9, 0(s0)
	flw	fs10, 0(a0)
	flw	fs11, 0(a4)
	add	s10, s10, s6
	add	a0, s9, ra
	add	a4, s9, s5
	add	s9, s9, s3
	mv	a1, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, s2
	#NO_APP
	flw	fs8, 0(s10)
	flw	fs9, 0(a0)
	flw	fs10, 0(a4)
	flw	fs11, 0(s9)
	add	s11, s11, s6
	add	a0, t1, ra
	add	a4, t1, s5
	add	t1, t1, s3
	mv	a1, a7
	mv	a7, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, s2
	#NO_APP
	flw	fs8, 0(s11)
	flw	fs9, 0(a0)
	flw	fs10, 0(a4)
	flw	fs11, 0(t1)
	add	t6, t6, s6
	add	a0, s7, ra
	add	a4, s7, s5
	add	s7, s7, s3
	mv	a1, a6
	lw	a6, 84(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, s2
	#NO_APP
	flw	fs8, 0(t6)
	flw	fs9, 0(a0)
	flw	fs10, 0(a4)
	flw	fs11, 0(s7)
	add	s8, s8, s6
	add	a0, s4, ra
	add	a4, s4, s5
	add	s4, s4, s3
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, s2
	#NO_APP
	flw	fs8, 0(s8)
	flw	fs9, 0(a0)
	flw	fs10, 0(a4)
	flw	fs11, 0(s4)
	add	a3, a3, s6
	add	a0, t2, ra
	add	a4, t2, s5
	add	t2, t2, s3
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, s2
	#NO_APP
	flw	fs8, 0(a3)
	flw	fs9, 0(a0)
	flw	fs10, 0(a4)
	lw	a4, 116(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(t2)
	add	a2, a2, s6
	add	ra, t4, ra
	add	s5, t4, s5
	add	t4, t4, s3
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, s2
	#NO_APP
	flw	fs8, 0(a2)
	flw	fs9, 0(ra)
	flw	fs10, 0(s5)
	flw	fs11, 0(t4)
	lw	a0, 124(sp)                     # 4-byte Folded Reload
	andi	a0, a0, -32
	slli	t5, t5, 2
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	add	a0, a0, t5
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, s2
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
	.insn r 11, 4, 0, zero, t3, s2
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, s2
	#NO_APP
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	add	a0, a0, a5
	addi	a0, a0, -1
	seqz	a0, a0
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	vx_pred_n	a0, a1
	lw	a5, 88(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_12
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	#APP
	.insn r 11, 4, 0, zero, a5, s2
	#NO_APP
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	slt	a1, a7, a0
	vx_split_n	a0, a1
	beqz	a1, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	bnez	a1, .LBB0_8
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	andi	a1, a7, 1
	slli	t6, a1, 11
	add	t6, a6, t6
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, a5, a2
	#NO_APP
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, s1, a2
	#NO_APP
	slli	a1, a1, 10
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, s1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_8
.LBB0_12:                               # %.loopexit.loopexit
	lw	t0, 28(sp)                      # 4-byte Folded Reload
	lw	t1, 24(sp)                      # 4-byte Folded Reload
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	t5, 92(sp)                      # 4-byte Folded Reload
	lw	a3, 12(sp)                      # 4-byte Folded Reload
.LBB0_13:                               # %join_stub41
	vx_join	a3
	andi	a0, t3, 7
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	add	t5, t5, a1
	srli	a1, t3, 3
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	or	a5, a5, a0
	li	a2, 127
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	add	a0, a0, a1
	sub	a4, a2, t3
	mul	a1, t1, a0
	slli	a2, a5, 2
	slli	a1, a1, 2
	add	a2, a1, a2
	slli	a1, t1, 3
	add	a2, t2, a2
	csrr	a3, tmask
	srli	a4, a4, 3
	andi	a4, a4, -2
	add	a4, a0, a4
	addi	a4, a4, 2
	slt	a5, a5, t1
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
	lw	ra, 220(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 224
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
