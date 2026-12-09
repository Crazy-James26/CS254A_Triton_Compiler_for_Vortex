	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -128
	sw	ra, 124(sp)                     # 4-byte Folded Spill
	sw	a0, 72(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a5, 16(a0)
	lw	a3, 24(a0)
	lw	t1, 28(a0)
	lw	a0, 32(a0)
	sw	a1, 68(sp)
	sw	a2, 64(sp)
	sw	a5, 60(sp)
	sw	a3, 56(sp)
	sw	t1, 52(sp)
	sw	a0, 48(sp)
	#APP
	csrr	t5, 3286
	#NO_APP
	sw	t5, 44(sp)
	#APP
	csrr	a7, 3287
	#NO_APP
	sw	a7, 40(sp)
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
	csrr	t2, 3280
	#NO_APP
	#APP
	csrr	t3, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	addi	a1, a0, 127
	li	a0, 127
	bge	a0, a1, .LBB0_11
# %bb.3:
	sw	t6, 12(sp)                      # 4-byte Folded Spill
	sw	t1, 24(sp)                      # 4-byte Folded Spill
	sw	a5, 28(sp)                      # 4-byte Folded Spill
	li	s0, 0
	srai	a2, a1, 31
	addi	a0, t0, 512
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	addi	s1, t2, 256
	#APP
	csrr	s2, 3281
	#NO_APP
	slli	t5, t5, 4
	li	a4, 9
	sw	a7, 16(sp)                      # 4-byte Folded Spill
	slli	t4, a7, 3
	andi	s3, a6, 12
	sw	a6, 20(sp)                      # 4-byte Folded Spill
	slli	t6, a6, 5
	lui	s5, 524288
	srli	a2, a2, 25
	slli	s4, s1, 4
	slli	a4, a4, 9
	andi	s7, t6, 384
	slli	t6, s3, 8
	addi	s5, s5, 1
	add	a1, a1, a2
	add	a2, t0, a4
	addi	a0, s4, 1
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	add	s7, t0, s7
	add	t6, t6, t0
	srai	s8, a1, 7
	addi	s9, t6, 520
	li	s10, 120
.LBB0_4:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
	beqz	s2, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s1, t3
	#NO_APP
	j	.LBB0_7
.LBB0_6:                                #   in Loop: Header=BB0_4 Depth=1
	slli	a1, s0, 7
	#APP
	.insn r 11, 6, 0, a4, s1, s5
	#NO_APP
	lw	t6, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, s4, a1, t5
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, t3
	#NO_APP
	#APP
	.insn r 11, 6, 0, a4, s1, s5
	#NO_APP
	mv	t6, a2
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, t4, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_7:                                #   in Loop: Header=BB0_4 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s1, t3
	#NO_APP
	#APP
	csrr	t6, tid
	#NO_APP
	srli	a1, t6, 1
	andi	a7, t6, 1
	add	a4, a1, s3
	addi	ra, a7, 2
	addi	t1, a7, 4
	addi	s11, a7, 6
	slli	a4, a4, 3
	or	a5, a4, a7
	addi	a6, a4, 16
	or	a0, a4, ra
	or	s6, a4, t1
	or	a4, a4, s11
	slli	a5, a5, 2
	or	ra, a6, ra
	or	t1, a6, t1
	or	s11, a6, s11
	or	a6, a6, a7
	slli	a0, a0, 2
	add	a5, t0, a5
	slli	a6, a6, 2
	add	a0, t0, a0
	slli	ra, ra, 2
	add	a6, t0, a6
	add	ra, t0, ra
	flw	ft0, 0(a5)
	flw	ft1, 0(a6)
	flw	ft2, 0(a0)
	flw	ft3, 0(ra)
	slli	a1, a1, 8
	slli	s6, s6, 2
	slli	a4, a4, 2
	add	s6, t0, s6
	slli	t1, t1, 2
	add	a4, t0, a4
	slli	s11, s11, 2
	add	t1, t0, t1
	add	s11, t0, s11
	flw	ft4, 0(s6)
	flw	ft5, 0(t1)
	flw	ft6, 0(a4)
	flw	ft7, 0(s11)
	#APP
	csrr	a0, ng
	#NO_APP
	slli	s11, a7, 2
	or	ra, a1, s11
	add	ra, s9, ra
	sub	a1, a2, a0
	li	a4, -8
.LBB0_8:                                #   Parent Loop BB0_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fs8, -8(ra)
	flw	fs9, 0(ra)
	flw	fs10, 504(ra)
	flw	fs11, 512(ra)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	addi	a4, a4, 8
	addi	a1, a1, 128
	addi	ra, ra, 16
	bltu	a4, s10, .LBB0_8
# %bb.9:                                #   in Loop: Header=BB0_4 Depth=1
	slli	t6, t6, 4
	add	s11, s7, s11
	andi	a0, t6, -32
	add	a0, s11, a0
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
	addi	s0, s0, 1
	bne	s0, s8, .LBB0_4
# %bb.10:                               # %.loopexit.loopexit
	lw	a5, 28(sp)                      # 4-byte Folded Reload
	lw	t1, 24(sp)                      # 4-byte Folded Reload
	lw	a6, 20(sp)                      # 4-byte Folded Reload
	lw	a7, 16(sp)                      # 4-byte Folded Reload
	lw	t6, 12(sp)                      # 4-byte Folded Reload
	j	.LBB0_12
.LBB0_11:
	slli	t5, t5, 4
	slli	t4, a7, 3
.LBB0_12:                               # %.loopexit
	andi	a1, a6, 7
	add	t0, t0, t6
	srli	a0, a6, 3
	slli	a7, a7, 5
	add	t5, a0, t5
	li	a0, 127
	sub	a2, a0, a6
	slli	a0, t1, 3
	or	a6, t4, a1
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
	j	.LBB0_14
.LBB0_13:                               # %join_stub
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a6
	addi	t0, t0, 64
	add	a2, a2, a0
	addi	t5, t5, 2
	xor	a6, t5, a4
	seqz	a6, a6
	vx_pred_n	a6, a1
	bnez	a6, .LBB0_16
.LBB0_14:                               # =>This Inner Loop Header: Depth=1
	slt	a6, t5, a3
	and	a7, a5, a6
	vx_split_n	a6, a7
	beqz	a7, .LBB0_13
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa5, 0(t0)
	fsw	fa5, 0(a2)
	j	.LBB0_13
.LBB0_16:
	lw	ra, 124(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 128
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
