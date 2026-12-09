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
	sw	a0, 160(sp)
	lw	a1, 0(a0)
	lw	a4, 8(a0)
	lw	t2, 16(a0)
	lw	t1, 24(a0)
	lw	a3, 28(a0)
	lw	a2, 32(a0)
	sw	a1, 156(sp)
	sw	a4, 152(sp)
	sw	t2, 148(sp)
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
	csrr	a7, 3295
	#NO_APP
	li	a4, 127
	slli	t4, t3, 2
	sub	a5, a4, t3
	add	a4, a7, t4
	srli	a5, a5, 4
	add	a6, t4, a7
	slli	a5, a5, 6
	add	a5, a5, a6
	addi	a5, a5, 64
	csrr	a6, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	addi	a4, a4, 64
	xor	t0, a4, a5
	seqz	t0, t0
	vx_pred_n	t0, a6
	beqz	t0, .LBB0_1
# %bb.2:
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	addi	a2, a2, 63
	li	a4, 63
	bge	a4, a2, .LBB0_5
# %bb.3:
	addi	t0, a5, 256
	srai	a4, a2, 31
	#APP
	csrr	t5, 3281
	#NO_APP
	srli	a4, a4, 26
	add	a2, a2, a4
	srai	a2, a2, 6
	sw	a2, 84(sp)                      # 4-byte Folded Spill
	addi	s0, a7, 512
	sw	t5, 52(sp)                      # 4-byte Folded Spill
	sw	t1, 28(sp)                      # 4-byte Folded Spill
	sw	a3, 24(sp)                      # 4-byte Folded Spill
	sw	t2, 20(sp)                      # 4-byte Folded Spill
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	beqz	t5, .LBB0_6
# %bb.4:                                # %._crit_edge
	slli	a1, a1, 4
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	slli	a1, t0, 4
	slli	a0, a0, 3
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:
	slli	a4, a1, 4
	slli	a2, a0, 3
	j	.LBB0_13
.LBB0_6:
	li	a2, 0
	mv	t6, s0
	lui	a4, 524288
	slli	a3, a1, 4
	slli	t1, t0, 4
	addi	a4, a4, 2
	#APP
	.insn r 11, 6, 0, a1, t0, a4
	#NO_APP
	sw	a3, 48(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, t1, a2, a3
	#NO_APP
	li	a1, 9
	slli	a0, a0, 3
	slli	a1, a1, 9
	sw	t1, 40(sp)                      # 4-byte Folded Spill
	addi	t1, t1, 1
	add	a1, a7, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	sw	t1, 36(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, t1, a0, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_7:
	li	t1, 0
	li	a0, 9
	andi	a1, t3, 12
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	slli	a1, t3, 6
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	slli	a2, t3, 5
	lw	a3, 84(sp)                      # 4-byte Folded Reload
	neg	a3, a3
	sw	a3, 68(sp)                      # 4-byte Folded Spill
	li	a3, 64
	lui	a4, 524288
	slli	a0, a0, 9
	andi	a1, a1, 768
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	andi	a1, a2, 384
	addi	a4, a4, 2
	sw	a4, 32(sp)                      # 4-byte Folded Spill
	add	a0, a7, a0
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	sw	a7, 88(sp)                      # 4-byte Folded Spill
	add	a1, a7, a1
	sw	a1, 56(sp)                      # 4-byte Folded Spill
	li	a4, 1
	sw	a5, 80(sp)                      # 4-byte Folded Spill
	sw	a6, 76(sp)                      # 4-byte Folded Spill
	sw	s0, 64(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_8:                                #   in Loop: Header=BB0_9 Depth=1
	#APP
	csrr	s3, tid
	#NO_APP
	andi	a0, t1, 1024
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	add	a1, a1, a0
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	or	a0, a0, a1
	slli	a0, a0, 1
	add	s2, s0, a0
	srli	t5, s3, 1
	andi	a5, s3, 1
	slli	s7, s3, 2
	addi	s8, s2, 16
	addi	s4, s2, 32
	addi	s11, s2, 48
	addi	s9, s2, 64
	sw	s9, 96(sp)                      # 4-byte Folded Spill
	addi	s1, s2, 80
	sw	s1, 100(sp)                     # 4-byte Folded Spill
	addi	s10, s2, 96
	sw	s10, 104(sp)                    # 4-byte Folded Spill
	addi	a7, s2, 112
	sw	a7, 108(sp)                     # 4-byte Folded Spill
	slli	s3, s3, 4
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	add	a0, t5, a0
	addi	s5, a5, 2
	addi	s6, a5, 4
	addi	t6, a5, 6
	mv	a6, t1
	andi	t1, s7, 4
	slli	t5, t5, 7
	andi	a1, s3, -32
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	slli	s0, a0, 3
	sw	a3, 124(sp)                     # 4-byte Folded Spill
	or	a3, t5, t1
	add	a0, s2, t1
	add	t4, s8, t1
	add	s7, s4, t1
	add	ra, s11, t1
	add	s9, s9, t1
	add	s1, s1, t1
	add	s10, s10, t1
	mv	t2, t0
	add	t0, a7, t1
	or	a1, s0, a5
	addi	t1, s0, 16
	or	a7, s0, s5
	add	t3, a0, t5
	add	s3, t4, t5
	add	s7, s7, t5
	add	ra, ra, t5
	add	s9, s9, t5
	add	s1, s1, t5
	add	s10, s10, t5
	add	t0, t0, t5
	sw	t0, 112(sp)                     # 4-byte Folded Spill
	or	t0, s0, s6
	or	a2, s0, t6
	slli	a1, a1, 2
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	add	a1, a0, a1
	flw	ft0, 0(a1)
	addi	s0, a3, 8
	or	a1, t1, s5
	mv	t4, a4
	or	a4, t1, s6
	or	t6, t1, t6
	or	t1, t1, a5
	mv	t5, a5
	slli	t1, t1, 2
	add	t1, a0, t1
	flw	ft1, 0(t1)
	mv	t1, a6
	addi	s6, a3, 256
	addi	s5, a3, 264
	slli	a7, a7, 2
	slli	t0, t0, 2
	slli	a5, a2, 2
	add	a7, a0, a7
	flw	ft2, 0(a7)
	add	a3, s2, s0
	slli	a1, a1, 2
	add	a1, a0, a1
	flw	ft3, 0(a1)
	add	a1, s2, s6
	add	a2, s2, s5
	add	t0, a0, t0
	slli	a4, a4, 2
	add	a5, a0, a5
	slli	t6, t6, 2
	add	a4, a0, a4
	add	t6, a0, t6
	flw	ft4, 0(t0)
	mv	t0, t2
	flw	ft5, 0(a4)
	flw	ft6, 0(a5)
	flw	ft7, 0(t6)
	#APP
	csrr	a0, ng
	#NO_APP
	flw	fs8, 0(t3)
	flw	fs9, 0(a3)
	flw	fs10, 0(a1)
	flw	fs11, 0(a2)
	add	a3, s8, s0
	add	a4, s8, s6
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	sub	a2, a2, a0
	add	s2, s8, s5
	mv	a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s3)
	flw	fs9, 0(a3)
	flw	fs10, 0(a4)
	flw	fs11, 0(s2)
	add	a0, s4, s0
	add	a3, s4, s6
	addi	a1, a2, 128
	add	a6, s4, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s7)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(a6)
	add	a0, s11, s0
	add	a3, s11, s6
	addi	a1, a2, 256
	add	t3, s11, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(ra)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(t3)
	lw	t2, 96(sp)                      # 4-byte Folded Reload
	add	a0, t2, s0
	add	a3, t2, s6
	addi	a1, a2, 384
	add	t2, t2, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s9)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(t2)
	lw	s4, 100(sp)                     # 4-byte Folded Reload
	add	a0, s4, s0
	add	a3, s4, s6
	addi	a1, a2, 512
	add	s4, s4, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s1)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(s4)
	lw	s8, 104(sp)                     # 4-byte Folded Reload
	add	a0, s8, s0
	add	a3, s8, s6
	addi	a1, a2, 640
	add	s8, s8, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s10)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	lw	a3, 124(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(s8)
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	add	s0, a0, s0
	add	s6, a0, s6
	addi	a1, a2, 768
	add	s5, a0, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	flw	fs9, 0(s0)
	lw	s0, 64(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(s6)
	flw	fs11, 0(s5)
	slli	a0, t5, 2
	lw	s3, 56(sp)                      # 4-byte Folded Reload
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	add	s3, s3, a1
	addi	a1, a2, 896
	add	a0, s3, a0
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
	lw	a5, 80(sp)                      # 4-byte Folded Reload
	lw	a6, 76(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	addi	t1, t1, 1024
	addi	a4, t4, 1
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	add	a0, a0, a4
	addi	a3, a3, 64
	li	a1, 1
	beq	a0, a1, .LBB0_12
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, a6
	#NO_APP
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	bge	a4, a0, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_8
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	andi	a0, a4, 1
	slli	t6, a0, 11
	add	t6, s0, t6
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, t0, a1
	#NO_APP
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a3, a1
	#NO_APP
	slli	a0, a0, 10
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	add	a1, a1, a0
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a1, a0, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_8
.LBB0_12:                               # %.loopexit.loopexit
	lw	t1, 28(sp)                      # 4-byte Folded Reload
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	a7, 88(sp)                      # 4-byte Folded Reload
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	a4, 48(sp)                      # 4-byte Folded Reload
	lw	a2, 44(sp)                      # 4-byte Folded Reload
.LBB0_13:                               # %.loopexit
	andi	a0, t3, 7
	add	a7, a7, t4
	srli	a1, t3, 3
	or	a6, a2, a0
	li	a2, 127
	add	a0, a4, a1
	sub	a5, a2, t3
	mul	a1, a3, a0
	slli	a2, a6, 2
	slli	a1, a1, 2
	add	a2, a1, a2
	slli	a1, a3, 3
	add	a2, t2, a2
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
	slt	a3, a0, t1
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
	.size	gemm, .Lfunc_end0-gemm
                                        # -- End function
	.globl	__vx_kentry_gemm
	.type	__vx_kentry_gemm,@function
.set __vx_kentry_gemm, gemm
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym gemm
