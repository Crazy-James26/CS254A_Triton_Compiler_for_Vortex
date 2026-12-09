	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -192
	sw	ra, 188(sp)                     # 4-byte Folded Spill
	sw	a0, 144(sp)
	lw	a2, 0(a0)
	lw	a4, 8(a0)
	lw	a3, 16(a0)
	lw	t1, 24(a0)
	lw	a7, 28(a0)
	lw	a1, 32(a0)
	sw	a2, 140(sp)
	sw	a4, 136(sp)
	sw	a3, 132(sp)
	sw	t1, 128(sp)
	sw	a7, 124(sp)
	sw	a1, 120(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 116(sp)
	#APP
	csrr	t5, 3287
	#NO_APP
	sw	t5, 112(sp)
	#APP
	csrr	t2, 3283
	#NO_APP
	#APP
	csrr	t0, 3295
	#NO_APP
	li	a2, 127
	slli	t6, t2, 2
	sub	a4, a2, t2
	add	a2, t0, t6
	srli	a4, a4, 4
	add	a5, t6, t0
	slli	a4, a4, 6
	add	a4, a4, a5
	addi	a4, a4, 64
	csrr	a5, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	addi	a2, a2, 64
	xor	a6, a2, a4
	seqz	a6, a6
	vx_pred_n	a6, a5
	beqz	a6, .LBB0_1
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
	addi	a1, a1, 31
	li	a2, 31
	bge	a2, a1, .LBB0_8
# %bb.3:
	sw	t6, 12(sp)                      # 4-byte Folded Spill
	sw	a7, 24(sp)                      # 4-byte Folded Spill
	sw	a3, 28(sp)                      # 4-byte Folded Spill
	sw	t1, 32(sp)                      # 4-byte Folded Spill
	li	s0, 0
	srai	a4, a1, 31
	addi	a2, t0, 512
	addi	a3, t3, 256
	#APP
	csrr	a5, 3281
	#NO_APP
	sw	a5, 104(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 4
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	addi	t1, t0, 1536
	sw	t5, 16(sp)                      # 4-byte Folded Spill
	slli	t5, t5, 3
	sw	t5, 56(sp)                      # 4-byte Folded Spill
	andi	a0, t2, 12
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	slli	a0, t2, 5
	sw	t2, 20(sp)                      # 4-byte Folded Spill
	slli	a5, t2, 6
	addi	a6, t0, 1664
	sw	a6, 96(sp)                      # 4-byte Folded Spill
	addi	a6, t0, 1792
	sw	a6, 92(sp)                      # 4-byte Folded Spill
	addi	a6, t0, 1920
	sw	a6, 88(sp)                      # 4-byte Folded Spill
	lui	a6, 524288
	srli	a4, a4, 27
	sw	a3, 108(sp)                     # 4-byte Folded Spill
	slli	a3, a3, 4
	andi	s9, a0, 384
	andi	s10, a5, 768
	add	a1, a1, a4
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	addi	a3, a3, 1
	sw	a3, 40(sp)                      # 4-byte Folded Spill
	add	s9, t0, s9
	sw	s9, 84(sp)                      # 4-byte Folded Spill
	sw	a2, 48(sp)                      # 4-byte Folded Spill
	add	a2, a2, s10
	srai	s11, a1, 5
	addi	a0, a2, 16
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 32
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 48
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	addi	a6, a6, 1
	sw	a6, 36(sp)                      # 4-byte Folded Spill
	sw	t3, 64(sp)                      # 4-byte Folded Spill
	sw	t1, 60(sp)                      # 4-byte Folded Spill
	lw	t5, 80(sp)                      # 4-byte Folded Reload
	lw	a7, 76(sp)                      # 4-byte Folded Reload
	lw	s10, 72(sp)                     # 4-byte Folded Reload
	j	.LBB0_6
.LBB0_4:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t4
	#NO_APP
.LBB0_5:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a1, t4
	#NO_APP
	#APP
	csrr	a1, tid
	#NO_APP
	srli	a5, a1, 1
	andi	s3, a1, 1
	slli	a6, a1, 2
	slli	a1, a1, 4
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	add	a0, a5, a0
	addi	s8, s3, 2
	addi	t6, s3, 4
	addi	s2, s3, 6
	andi	a6, a6, 4
	slli	a5, a5, 6
	andi	s4, a1, -32
	slli	a0, a0, 3
	or	a1, a5, a6
	lw	t1, 68(sp)                      # 4-byte Folded Reload
	add	t2, t1, a6
	add	s5, t5, a6
	add	a4, a7, a6
	add	a6, s10, a6
	or	s6, a0, s3
	addi	s9, a0, 16
	or	a2, a0, s8
	or	a3, a0, t6
	or	s1, a0, s2
	add	t3, t2, a5
	addi	s7, a1, 8
	addi	ra, a1, 128
	addi	a0, a1, 136
	add	s5, s5, a5
	add	a4, a4, a5
	add	a6, a6, a5
	slli	s6, s6, 2
	or	a1, s9, s3
	slli	a2, a2, 2
	or	a5, s9, s8
	slli	a3, a3, 2
	or	t6, s9, t6
	slli	s1, s1, 2
	or	s2, s9, s2
	add	s9, t1, s7
	add	t2, t1, ra
	add	s6, t0, s6
	slli	a1, a1, 2
	add	a2, t0, a2
	slli	a5, a5, 2
	add	a1, t0, a1
	add	a5, t0, a5
	flw	ft0, 0(s6)
	flw	ft1, 0(a1)
	flw	ft2, 0(a2)
	flw	ft3, 0(a5)
	add	a1, t1, a0
	add	a3, t0, a3
	slli	t6, t6, 2
	add	s1, t0, s1
	slli	s2, s2, 2
	add	t6, t0, t6
	add	s2, t0, s2
	flw	ft4, 0(a3)
	flw	ft5, 0(t6)
	flw	ft6, 0(s1)
	flw	ft7, 0(s2)
	#APP
	csrr	s8, ng
	#NO_APP
	flw	fs8, 0(t3)
	flw	fs9, 0(s9)
	flw	fs10, 0(t2)
	flw	fs11, 0(a1)
	add	a2, t5, s7
	add	a3, t5, ra
	lw	t2, 60(sp)                      # 4-byte Folded Reload
	sub	a1, t2, s8
	add	a5, t5, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	t1, 64(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t1, t4
	#NO_APP
	flw	fs8, 0(s5)
	flw	fs9, 0(a2)
	flw	fs10, 0(a3)
	flw	fs11, 0(a5)
	add	a2, a7, s7
	add	a3, a7, ra
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s8
	add	a5, a7, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t4
	#NO_APP
	flw	fs8, 0(a4)
	flw	fs9, 0(a2)
	flw	fs10, 0(a3)
	flw	fs11, 0(a5)
	add	s7, s10, s7
	add	ra, s10, ra
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s8
	add	a0, s10, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t4
	#NO_APP
	flw	fs8, 0(a6)
	flw	fs9, 0(s7)
	flw	fs10, 0(ra)
	flw	fs11, 0(a0)
	slli	s3, s3, 2
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	add	s4, a0, s4
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	sub	a1, a0, s8
	add	s3, s4, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t4
	#NO_APP
	fsw	ft0, 0(s3)
	fsw	ft2, 8(s3)
	fsw	ft4, 16(s3)
	fsw	ft6, 24(s3)
	fsw	ft1, 64(s3)
	fsw	ft3, 72(s3)
	fsw	ft5, 80(s3)
	fsw	ft7, 88(s3)
	#APP
	.insn r 11, 4, 0, zero, t1, t4
	#NO_APP
	addi	s11, s11, -1
	addi	s0, s0, 32
	mv	t1, t2
	beqz	s11, .LBB0_9
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 104(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_4
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a1, a3
	#NO_APP
	lw	t6, 48(sp)                      # 4-byte Folded Reload
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, s0, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a1, t4
	#NO_APP
	#APP
	.insn r 11, 6, 0, a0, a1, a3
	#NO_APP
	mv	t6, t1
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a0, s0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_5
.LBB0_8:
	slli	a1, a0, 4
	slli	a6, t5, 3
	j	.LBB0_10
.LBB0_9:                                # %.loopexit.loopexit
	lw	t1, 32(sp)                      # 4-byte Folded Reload
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	lw	a7, 24(sp)                      # 4-byte Folded Reload
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	lw	t5, 16(sp)                      # 4-byte Folded Reload
	lw	t6, 12(sp)                      # 4-byte Folded Reload
	lw	a6, 56(sp)                      # 4-byte Folded Reload
	lw	a1, 52(sp)                      # 4-byte Folded Reload
.LBB0_10:                               # %.loopexit
	andi	a2, t2, 7
	add	t0, t0, t6
	srli	a0, t2, 3
	slli	a4, t5, 5
	add	a0, a0, a1
	li	a1, 127
	sub	a5, a1, t2
	slli	a1, a7, 3
	or	a6, a6, a2
	slli	a2, a2, 2
	add	a2, a4, a2
	mul	a4, a7, a0
	slli	a4, a4, 2
	add	a4, a4, a2
	csrr	a2, tmask
	srli	a5, a5, 3
	andi	a5, a5, -2
	add	a5, a0, a5
	add	a4, a3, a4
	addi	a5, a5, 2
	slt	a6, a6, a7
	j	.LBB0_12
.LBB0_11:                               # %join_stub
                                        #   in Loop: Header=BB0_12 Depth=1
	vx_join	a7
	addi	t0, t0, 64
	add	a4, a4, a1
	addi	a0, a0, 2
	xor	a3, a0, a5
	seqz	a3, a3
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_14
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	slt	a3, a0, t1
	and	a3, a6, a3
	vx_split_n	a7, a3
	beqz	a3, .LBB0_11
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=1
	flw	fa5, 0(t0)
	fsw	fa5, 0(a4)
	j	.LBB0_11
.LBB0_14:
	lw	ra, 188(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 192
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
