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
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a6, 16(a0)
	lw	t0, 24(a0)
	lw	a7, 28(a0)
	lw	a0, 32(a0)
	sw	a1, 140(sp)
	sw	a2, 136(sp)
	sw	a6, 132(sp)
	sw	t0, 128(sp)
	sw	a7, 124(sp)
	sw	a0, 120(sp)
	#APP
	csrr	a1, 3286
	#NO_APP
	sw	a1, 116(sp)
	#APP
	csrr	t2, 3287
	#NO_APP
	sw	t2, 112(sp)
	#APP
	csrr	t1, 3283
	#NO_APP
	#APP
	csrr	t3, 3295
	#NO_APP
	li	a2, 127
	slli	t4, t1, 2
	sub	a3, a2, t1
	add	a2, t3, t4
	srli	a3, a3, 4
	add	a4, t4, t3
	slli	a3, a3, 6
	add	a3, a3, a4
	addi	a3, a3, 64
	csrr	a4, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	addi	a2, a2, 64
	xor	a5, a2, a3
	seqz	a5, a5
	vx_pred_n	a5, a4
	beqz	a5, .LBB0_1
# %bb.2:
	#APP
	csrr	s0, 3280
	#NO_APP
	#APP
	csrr	s1, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, s1
	#NO_APP
	addi	a0, a0, 63
	li	a2, 63
	bge	a2, a0, .LBB0_8
# %bb.3:
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	sw	a7, 24(sp)                      # 4-byte Folded Spill
	sw	a6, 28(sp)                      # 4-byte Folded Spill
	sw	t0, 32(sp)                      # 4-byte Folded Spill
	li	s3, 0
	srai	a2, a0, 31
	addi	a6, t3, 512
	addi	a7, s0, 256
	#APP
	csrr	a3, 3281
	#NO_APP
	sw	a3, 104(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 4
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	addi	a1, t3, 2047
	sw	t2, 16(sp)                      # 4-byte Folded Spill
	slli	t2, t2, 3
	sw	t2, 56(sp)                      # 4-byte Folded Spill
	andi	a3, t1, 12
	sw	a3, 100(sp)                     # 4-byte Folded Spill
	slli	a3, t1, 5
	sw	t1, 20(sp)                      # 4-byte Folded Spill
	slli	a4, t1, 7
	lui	a5, 524288
	srli	a2, a2, 26
	sw	a7, 108(sp)                     # 4-byte Folded Spill
	slli	a7, a7, 4
	addi	t0, a1, 513
	sw	t0, 96(sp)                      # 4-byte Folded Spill
	andi	a3, a3, 384
	andi	a4, a4, 1536
	addi	t0, a1, 641
	sw	t0, 92(sp)                      # 4-byte Folded Spill
	addi	t0, a1, 769
	sw	t0, 88(sp)                      # 4-byte Folded Spill
	addi	t0, a1, 897
	sw	t0, 84(sp)                      # 4-byte Folded Spill
	addi	t0, a1, 1025
	sw	t0, 80(sp)                      # 4-byte Folded Spill
	addi	t0, a1, 1153
	sw	t0, 76(sp)                      # 4-byte Folded Spill
	addi	t0, a1, 1281
	sw	t0, 72(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1409
	sw	a1, 68(sp)                      # 4-byte Folded Spill
	add	a2, a0, a2
	sw	a7, 44(sp)                      # 4-byte Folded Spill
	addi	a7, a7, 1
	sw	a7, 40(sp)                      # 4-byte Folded Spill
	add	a3, t3, a3
	sw	a3, 64(sp)                      # 4-byte Folded Spill
	sw	a6, 48(sp)                      # 4-byte Folded Spill
	add	a0, a6, a4
	srai	t4, a2, 6
	addi	a1, a0, 16
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	addi	s7, a0, 32
	addi	t5, a0, 48
	addi	s2, a0, 64
	addi	s5, a0, 80
	addi	s6, a0, 96
	addi	s8, a0, 112
	addi	a5, a5, 1
	sw	a5, 36(sp)                      # 4-byte Folded Spill
	j	.LBB0_6
.LBB0_4:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a2, s1
	#NO_APP
	lw	a3, 96(sp)                      # 4-byte Folded Reload
.LBB0_5:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a2, s1
	#NO_APP
	#APP
	csrr	t6, tid
	#NO_APP
	#APP
	csrr	s10, ng
	#NO_APP
	srli	a5, t6, 1
	slli	a7, t6, 2
	andi	t1, t6, 1
	sub	a1, a3, s10
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	sub	a4, a2, s10
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	sub	a3, a2, s10
	andi	t2, a7, 4
	slli	t0, a5, 7
	lw	a2, 100(sp)                     # 4-byte Folded Reload
	add	a2, a5, a2
	addi	a5, t1, 6
	or	s11, t0, t2
	slli	a2, a2, 3
	add	a7, a0, t2
	addi	a6, a2, 16
	add	a7, a7, t0
	addi	s4, s11, 8
	addi	ra, s11, 256
	addi	s11, s11, 264
	flw	fs8, 0(a7)
	add	a7, a0, s4
	flw	fs9, 0(a7)
	add	a7, a0, ra
	flw	fs10, 0(a7)
	add	a7, a0, s11
	flw	fs11, 0(a7)
	or	a7, a6, a5
	slli	a7, a7, 2
	add	a7, t3, a7
	flw	ft7, 0(a7)
	addi	a7, t1, 4
	or	a5, a2, a5
	slli	a5, a5, 2
	add	a5, t3, a5
	flw	ft6, 0(a5)
	or	a5, a6, a7
	slli	a5, a5, 2
	add	a5, t3, a5
	flw	ft5, 0(a5)
	addi	s9, t1, 2
	or	a5, a2, a7
	slli	a5, a5, 2
	add	a5, t3, a5
	flw	ft4, 0(a5)
	or	a5, a6, s9
	slli	a5, a5, 2
	add	a5, t3, a5
	flw	ft3, 0(a5)
	lw	a5, 84(sp)                      # 4-byte Folded Reload
	sub	a5, a5, s10
	or	a7, a2, s9
	or	a2, a2, t1
	slli	a7, a7, 2
	or	a6, a6, t1
	slli	a2, a2, 2
	add	a7, t3, a7
	slli	a6, a6, 2
	add	a2, t3, a2
	add	a6, t3, a6
	flw	ft2, 0(a7)
	flw	ft1, 0(a6)
	flw	ft0, 0(a2)
	lw	s9, 60(sp)                      # 4-byte Folded Reload
	add	a2, s9, t2
	add	a2, a2, t0
	add	a6, s9, s4
	add	a7, s9, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, s1
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, s9, s11
	flw	fs9, 0(a6)
	flw	fs10, 0(a7)
	flw	fs11, 0(a1)
	add	a1, s7, t2
	add	a2, a1, t0
	add	a6, s7, s4
	add	a7, s7, ra
	mv	a1, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, s1
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, s7, s11
	flw	fs9, 0(a6)
	flw	fs10, 0(a7)
	flw	fs11, 0(a1)
	add	a1, t5, t2
	add	a2, a1, t0
	add	a4, t5, s4
	add	a6, t5, ra
	mv	a1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, s1
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, t5, s11
	flw	fs9, 0(a4)
	flw	fs10, 0(a6)
	flw	fs11, 0(a1)
	add	a1, s2, t2
	add	a2, a1, t0
	add	a3, s2, s4
	add	a4, s2, ra
	mv	a1, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, s1
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, s2, s11
	flw	fs9, 0(a3)
	flw	fs10, 0(a4)
	flw	fs11, 0(a1)
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s10
	add	a2, s5, t2
	add	a2, a2, t0
	add	a3, s5, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, s1
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, s5, ra
	flw	fs9, 0(a3)
	add	a2, s5, s11
	flw	fs10, 0(a1)
	flw	fs11, 0(a2)
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s10
	add	a2, s6, t2
	add	a2, a2, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, s1
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, s6, s4
	flw	fs9, 0(a1)
	add	a1, s6, ra
	flw	fs10, 0(a1)
	add	a1, s6, s11
	flw	fs11, 0(a1)
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s10
	add	t2, s8, t2
	add	t0, t2, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, s1
	#NO_APP
	flw	fs8, 0(t0)
	add	s4, s8, s4
	flw	fs9, 0(s4)
	add	ra, s8, ra
	flw	fs10, 0(ra)
	add	s11, s8, s11
	flw	fs11, 0(s11)
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s10
	slli	t6, t6, 4
	andi	a2, t6, -32
	slli	t1, t1, 2
	lw	a3, 64(sp)                      # 4-byte Folded Reload
	add	a2, a3, a2
	add	a2, a2, t1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, s1
	#NO_APP
	fsw	ft0, 0(a2)
	fsw	ft2, 8(a2)
	fsw	ft4, 16(a2)
	fsw	ft6, 24(a2)
	fsw	ft1, 64(a2)
	fsw	ft3, 72(a2)
	fsw	ft5, 80(a2)
	fsw	ft7, 88(a2)
	#APP
	.insn r 11, 4, 0, zero, s0, s1
	#NO_APP
	addi	t4, t4, -1
	addi	s3, s3, 64
	beqz	t4, .LBB0_9
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_4
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	lw	a4, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a2, a4
	#NO_APP
	lw	t6, 48(sp)                      # 4-byte Folded Reload
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, s3, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a2, s1
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, a2, a4
	#NO_APP
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	mv	t6, a3
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	lw	a4, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a4, a1, s3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_5
.LBB0_8:
	slli	a1, a1, 4
	slli	a5, t2, 3
	j	.LBB0_10
.LBB0_9:                                # %.loopexit.loopexit
	lw	t0, 32(sp)                      # 4-byte Folded Reload
	lw	a6, 28(sp)                      # 4-byte Folded Reload
	lw	a7, 24(sp)                      # 4-byte Folded Reload
	lw	t1, 20(sp)                      # 4-byte Folded Reload
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	a5, 56(sp)                      # 4-byte Folded Reload
	lw	a1, 52(sp)                      # 4-byte Folded Reload
.LBB0_10:                               # %.loopexit
	andi	a2, t1, 7
	add	t3, t3, t4
	srli	a0, t1, 3
	slli	a3, t2, 5
	add	a0, a0, a1
	li	a1, 127
	sub	a4, a1, t1
	slli	a1, a7, 3
	or	a5, a5, a2
	slli	a2, a2, 2
	add	a2, a3, a2
	mul	a3, a7, a0
	slli	a3, a3, 2
	add	a3, a3, a2
	csrr	a2, tmask
	srli	a4, a4, 3
	andi	a4, a4, -2
	add	a4, a0, a4
	add	a3, a6, a3
	addi	a4, a4, 2
	slt	a5, a5, a7
	j	.LBB0_12
.LBB0_11:                               # %join_stub
                                        #   in Loop: Header=BB0_12 Depth=1
	vx_join	a6
	addi	t3, t3, 64
	add	a3, a3, a1
	addi	a0, a0, 2
	xor	a6, a0, a4
	seqz	a6, a6
	vx_pred_n	a6, a2
	bnez	a6, .LBB0_14
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	slt	a6, a0, t0
	and	a7, a5, a6
	vx_split_n	a6, a7
	beqz	a7, .LBB0_11
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=1
	flw	fa5, 0(t3)
	fsw	fa5, 0(a3)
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
