	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -112
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	sw	a0, 56(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a4, 16(a0)
	lw	a3, 24(a0)
	lw	a5, 28(a0)
	lw	a0, 32(a0)
	sw	a1, 52(sp)
	sw	a2, 48(sp)
	sw	a4, 44(sp)
	sw	a3, 40(sp)
	sw	a5, 36(sp)
	sw	a0, 32(sp)
	#APP
	csrr	t5, 3286
	#NO_APP
	sw	t5, 28(sp)
	#APP
	csrr	a7, 3287
	#NO_APP
	sw	a7, 24(sp)
	#APP
	csrr	a6, 3283
	#NO_APP
	#APP
	csrr	t0, 3295
	#NO_APP
	li	a1, 127
	slli	t1, a6, 2
	sub	a2, a1, a6
	add	a1, t0, t1
	srli	a2, a2, 4
	add	t2, t1, t0
	slli	a2, a2, 6
	add	a2, a2, t2
	addi	a2, a2, 64
	csrr	t2, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a1)
	addi	a1, a1, 64
	xor	t3, a1, a2
	seqz	t3, t3
	vx_pred_n	t3, t2
	beqz	t3, .LBB0_1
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
	addi	a1, a0, 7
	li	a0, 7
	bge	a0, a1, .LBB0_8
# %bb.3:
	sw	t1, 0(sp)                       # 4-byte Folded Spill
	sw	a5, 12(sp)                      # 4-byte Folded Spill
	sw	a4, 16(sp)                      # 4-byte Folded Spill
	li	s0, 0
	srai	t6, a1, 31
	addi	a0, t0, 512
	addi	s1, t3, 256
	#APP
	csrr	s2, 3281
	#NO_APP
	slli	t5, t5, 4
	addi	a2, t0, 768
	sw	a7, 4(sp)                       # 4-byte Folded Spill
	slli	t2, a7, 3
	andi	s3, a6, 12
	sw	a6, 8(sp)                       # 4-byte Folded Spill
	slli	s5, a6, 3
	lui	s9, 524288
	srli	t6, t6, 29
	slli	s4, s1, 4
	andi	s6, s5, 96
	add	a1, a1, t6
	addi	a4, s4, 1
	sw	a4, 20(sp)                      # 4-byte Folded Spill
	slli	s7, s6, 1
	slli	s8, s6, 2
	srai	s6, a1, 3
	mv	s5, a0
	add	a0, a0, s7
	add	s8, t0, s8
	addi	s9, s9, 1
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
	csrr	s10, tid
	#NO_APP
	srli	t1, s10, 1
	andi	a7, s10, 1
	slli	s10, s10, 2
	add	s11, t1, s3
	addi	ra, a7, 2
	addi	t6, a7, 4
	addi	a4, a7, 6
	andi	s10, s10, 4
	slli	a1, t1, 4
	slli	s11, s11, 3
	add	s7, a0, s10
	or	s10, a1, s10
	or	a6, s11, a7
	addi	a5, s11, 16
	add	a1, s7, a1
	or	s7, s11, ra
	add	s10, s10, a0
	flw	fs8, 0(a1)
	flw	fs9, 8(s10)
	flw	fs10, 32(s10)
	flw	fs11, 40(s10)
	or	a1, s11, t6
	or	s10, s11, a4
	slli	a6, a6, 2
	or	s11, a5, ra
	or	t6, a5, t6
	or	a4, a5, a4
	or	a5, a5, a7
	slli	s7, s7, 2
	slli	a1, a1, 2
	slli	s10, s10, 2
	add	a6, t0, a6
	slli	a5, a5, 2
	add	s7, t0, s7
	slli	s11, s11, 2
	add	a1, t0, a1
	slli	t6, t6, 2
	add	s10, t0, s10
	slli	a4, a4, 2
	add	a5, t0, a5
	add	s11, t0, s11
	add	t6, t0, t6
	add	a4, t0, a4
	flw	ft0, 0(a6)
	flw	ft1, 0(a5)
	flw	ft2, 0(s7)
	flw	ft3, 0(s11)
	flw	ft4, 0(a1)
	flw	ft5, 0(t6)
	flw	ft6, 0(s10)
	flw	ft7, 0(a4)
	#APP
	csrr	a1, ng
	#NO_APP
	slli	t1, t1, 5
	slli	a7, a7, 2
	add	t1, s8, t1
	sub	a1, a2, a1
	add	a7, t1, a7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	fsw	ft0, 0(a7)
	fsw	ft2, 8(a7)
	fsw	ft4, 16(a7)
	fsw	ft6, 24(a7)
	fsw	ft1, 64(a7)
	fsw	ft3, 72(a7)
	fsw	ft5, 80(a7)
	fsw	ft7, 88(a7)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	addi	s6, s6, -1
	addi	s0, s0, 8
	beqz	s6, .LBB0_9
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	bnez	s2, .LBB0_4
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 6, 0, a1, s1, s9
	#NO_APP
	mv	t6, s5
	#APP
	.insn r4 43, 0, 0, t6, s4, s0, t5
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, t4
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, s1, s9
	#NO_APP
	mv	t6, a2
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a1, t2, s0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_5
.LBB0_8:
	slli	t5, t5, 4
	slli	t2, a7, 3
	j	.LBB0_10
.LBB0_9:                                # %.loopexit.loopexit
	lw	a4, 16(sp)                      # 4-byte Folded Reload
	lw	a5, 12(sp)                      # 4-byte Folded Reload
	lw	a6, 8(sp)                       # 4-byte Folded Reload
	lw	a7, 4(sp)                       # 4-byte Folded Reload
	lw	t1, 0(sp)                       # 4-byte Folded Reload
.LBB0_10:                               # %.loopexit
	andi	a1, a6, 7
	add	t0, t0, t1
	srli	a0, a6, 3
	slli	a7, a7, 5
	add	t5, a0, t5
	li	a0, 127
	sub	a2, a0, a6
	slli	a0, a5, 3
	or	a6, t2, a1
	slli	a1, a1, 2
	add	a1, a7, a1
	mul	a7, a5, t5
	slli	a7, a7, 2
	add	a7, a7, a1
	csrr	a1, tmask
	srli	a2, a2, 3
	andi	a2, a2, -2
	add	a2, t5, a2
	add	a4, a4, a7
	addi	a2, a2, 2
	slt	a5, a6, a5
	j	.LBB0_12
.LBB0_11:                               # %join_stub
                                        #   in Loop: Header=BB0_12 Depth=1
	vx_join	a6
	addi	t0, t0, 64
	add	a4, a4, a0
	addi	t5, t5, 2
	xor	a6, t5, a2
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
	fsw	fa5, 0(a4)
	j	.LBB0_11
.LBB0_14:
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 112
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
