	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -144
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	a0, 96(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a5, 16(a0)
	lw	a3, 24(a0)
	lw	t1, 28(a0)
	lw	a0, 32(a0)
	sw	a1, 92(sp)
	sw	a2, 88(sp)
	sw	a5, 84(sp)
	sw	a3, 80(sp)
	sw	t1, 76(sp)
	sw	a0, 72(sp)
	#APP
	csrr	t5, 3286
	#NO_APP
	sw	t5, 68(sp)
	#APP
	csrr	a7, 3287
	#NO_APP
	sw	a7, 64(sp)
	#APP
	csrr	a6, 3283
	#NO_APP
	#APP
	csrr	t0, 3295
	#NO_APP
	li	a1, 127
	slli	t6, a6, 2
	sub	a2, a1, a6
	add	a1, t0, t6
	srli	a2, a2, 4
	add	a4, t6, t0
	slli	a2, a2, 6
	add	a2, a2, a4
	addi	a2, a2, 64
	csrr	a4, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a1)
	addi	a1, a1, 64
	xor	t2, a1, a2
	seqz	t2, t2
	vx_pred_n	t2, a4
	beqz	t2, .LBB0_1
# %bb.2:
	#APP
	csrr	t3, 3280
	#NO_APP
	#APP
	csrr	t4, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	addi	a1, a0, 15
	li	a0, 15
	bge	a0, a1, .LBB0_8
# %bb.3:
	sw	t6, 8(sp)                       # 4-byte Folded Spill
	sw	t1, 20(sp)                      # 4-byte Folded Spill
	sw	a5, 24(sp)                      # 4-byte Folded Spill
	li	s0, 0
	srai	a4, a1, 31
	addi	s10, t0, 512
	addi	s1, t3, 256
	#APP
	csrr	a0, 3281
	#NO_APP
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	slli	t5, t5, 4
	sw	t5, 44(sp)                      # 4-byte Folded Spill
	addi	a2, t0, 1024
	sw	a7, 12(sp)                      # 4-byte Folded Spill
	slli	a7, a7, 3
	sw	a7, 48(sp)                      # 4-byte Folded Spill
	andi	a0, a6, 12
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	sw	a6, 16(sp)                      # 4-byte Folded Spill
	slli	t6, a6, 5
	addi	a0, t0, 1152
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	lui	s11, 524288
	srli	a4, a4, 28
	slli	a0, s1, 4
	andi	s8, t6, 384
	add	a1, a1, a4
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	add	s7, t0, s8
	sw	s10, 40(sp)                     # 4-byte Folded Spill
	add	s10, s10, s8
	srai	s9, a1, 4
	addi	s4, s10, 16
	addi	s11, s11, 1
	sw	s11, 28(sp)                     # 4-byte Folded Spill
	j	.LBB0_6
.LBB0_4:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s1, t4
	#NO_APP
.LBB0_5:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s1, t4
	#NO_APP
	#APP
	csrr	ra, tid
	#NO_APP
	srli	a7, ra, 1
	andi	a6, ra, 1
	slli	a4, ra, 2
	slli	ra, ra, 4
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	add	a1, a7, a1
	addi	t6, a6, 2
	addi	t1, a6, 4
	addi	a5, a6, 6
	andi	a4, a4, 4
	slli	a7, a7, 5
	andi	ra, ra, -32
	slli	a1, a1, 3
	or	s6, a7, a4
	add	s8, s10, a4
	add	a4, s4, a4
	or	s5, a1, a6
	addi	t2, a1, 16
	or	t5, a1, t6
	or	s11, a1, t1
	or	a1, a1, a5
	add	s8, s8, a7
	addi	s2, s6, 8
	addi	s3, s6, 64
	addi	s6, s6, 72
	add	a4, a4, a7
	slli	s5, s5, 2
	or	a7, t2, a6
	slli	t5, t5, 2
	or	t6, t2, t6
	slli	s11, s11, 2
	or	t1, t2, t1
	slli	a1, a1, 2
	or	a5, t2, a5
	add	t2, s10, s2
	add	a0, s10, s3
	add	s5, t0, s5
	slli	a7, a7, 2
	add	t5, t0, t5
	slli	t6, t6, 2
	add	a7, t0, a7
	add	t6, t0, t6
	flw	ft0, 0(s5)
	flw	ft1, 0(a7)
	flw	ft2, 0(t5)
	flw	ft3, 0(t6)
	add	a7, s10, s6
	add	s11, t0, s11
	slli	t1, t1, 2
	add	a1, t0, a1
	slli	a5, a5, 2
	add	t1, t0, t1
	add	a5, t0, a5
	flw	ft4, 0(s11)
	flw	ft5, 0(t1)
	flw	ft6, 0(a1)
	flw	ft7, 0(a5)
	#APP
	csrr	a5, ng
	#NO_APP
	flw	fs8, 0(s8)
	flw	fs9, 0(t2)
	flw	fs10, 0(a0)
	flw	fs11, 0(a7)
	add	s2, s4, s2
	add	s3, s4, s3
	sub	a1, a2, a5
	add	s6, s4, s6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fs8, 0(a4)
	flw	fs9, 0(s2)
	flw	fs10, 0(s3)
	flw	fs11, 0(s6)
	slli	a6, a6, 2
	add	ra, s7, ra
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a5
	add	a6, ra, a6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	fsw	ft0, 0(a6)
	fsw	ft2, 8(a6)
	fsw	ft4, 16(a6)
	fsw	ft6, 24(a6)
	fsw	ft1, 64(a6)
	fsw	ft3, 72(a6)
	fsw	ft5, 80(a6)
	fsw	ft7, 88(a6)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	addi	s9, s9, -1
	addi	s0, s0, 16
	beqz	s9, .LBB0_9
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_4
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a4, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, s1, a4
	#NO_APP
	lw	t6, 40(sp)                      # 4-byte Folded Reload
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a1, s0, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, t4
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, s1, a4
	#NO_APP
	mv	t6, a2
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a1, a0, s0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_5
.LBB0_8:
	slli	t5, t5, 4
	slli	a4, a7, 3
	j	.LBB0_10
.LBB0_9:                                # %.loopexit.loopexit
	lw	a5, 24(sp)                      # 4-byte Folded Reload
	lw	t1, 20(sp)                      # 4-byte Folded Reload
	lw	a6, 16(sp)                      # 4-byte Folded Reload
	lw	a7, 12(sp)                      # 4-byte Folded Reload
	lw	t6, 8(sp)                       # 4-byte Folded Reload
	lw	a4, 48(sp)                      # 4-byte Folded Reload
	lw	t5, 44(sp)                      # 4-byte Folded Reload
.LBB0_10:                               # %.loopexit
	andi	a1, a6, 7
	add	t0, t0, t6
	srli	a0, a6, 3
	slli	a7, a7, 5
	add	t5, a0, t5
	li	a0, 127
	sub	a2, a0, a6
	slli	a0, t1, 3
	or	a6, a4, a1
	slli	a1, a1, 2
	add	a1, a7, a1
	mul	a4, t1, t5
	slli	a4, a4, 2
	add	a4, a4, a1
	csrr	a1, tmask
	srli	a2, a2, 3
	andi	a2, a2, -2
	add	a7, t5, a2
	add	a2, a5, a4
	addi	a4, a7, 2
	slt	a5, a6, t1
	j	.LBB0_12
.LBB0_11:                               # %join_stub
                                        #   in Loop: Header=BB0_12 Depth=1
	vx_join	a6
	addi	t0, t0, 64
	add	a2, a2, a0
	addi	t5, t5, 2
	xor	a6, t5, a4
	seqz	a6, a6
	vx_pred_n	a6, a1
	bnez	a6, .LBB0_14
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	slt	a6, t5, a3
	and	a7, a5, a6
	vx_split_n	a6, a7
	beqz	a7, .LBB0_11
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=1
	flw	fa5, 0(t0)
	fsw	fa5, 0(a2)
	j	.LBB0_11
.LBB0_14:
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 144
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
