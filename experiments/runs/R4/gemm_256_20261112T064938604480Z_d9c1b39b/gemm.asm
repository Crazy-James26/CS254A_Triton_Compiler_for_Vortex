	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -160
	sw	ra, 156(sp)                     # 4-byte Folded Spill
	sw	a0, 84(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	s0, 3289
	#NO_APP
	#APP
	csrr	a1, 3295
	#NO_APP
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	sltiu	a6, a4, 128
	slli	a5, a4, 2
	vx_split_n	a1, a6
	slli	s1, s0, 2
	beqz	a6, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	add	a2, a2, a5
	csrr	a3, tmask
	mv	t0, a4
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	t0, t0, s0
	add	a2, a2, s1
	sltiu	t1, t0, 128
	vx_pred	t1, a3
	bnez	t1, .LBB0_2
.LBB0_3:                                # %join_stub21
	vx_join	a1
	#APP
	csrr	a1, 3280
	#NO_APP
	#APP
	csrr	t2, 3282
	#NO_APP
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a1, t2
	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 31
	li	a2, 31
	bge	a2, a1, .LBB0_13
# %bb.4:
	#APP
	csrr	a2, 3281
	#NO_APP
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	addi	t3, a1, 256
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	addi	t4, a1, 512
	addi	a3, a1, 2047
	sw	a2, 32(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_6
# %bb.5:                                # %._crit_edge
	slli	a1, t3, 4
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_6:
	li	a1, 0
	mv	t6, t4
	lui	t0, 524288
	addi	t0, t0, 2
	#APP
	.insn r 11, 6, 0, t0, t3, t0
	#NO_APP
	#APP
	csrr	t0, 3286
	#NO_APP
	slli	a2, t3, 4
	slli	t0, t0, 4
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, t0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	t0, 3287
	#NO_APP
	addi	t6, a3, 513
	sw	a2, 28(sp)                      # 4-byte Folded Spill
	addi	a2, a2, 1
	slli	t0, t0, 3
	sw	a2, 24(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a2, t0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 31
	li	t0, 32
	blt	a1, t0, .LBB0_13
.LBB0_7:
	sw	a6, 4(sp)                       # 4-byte Folded Spill
	sw	a5, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 16(sp)                      # 4-byte Folded Spill
	li	a1, 0
	addi	a2, a3, 513
	sw	a2, 76(sp)                      # 4-byte Folded Spill
	lui	a3, 131072
	srli	t0, a4, 2
	li	a7, 32
	lui	t1, 524288
	addi	a3, a3, -4
	slli	t0, t0, 7
	addi	t1, t1, 2
	sw	t1, 20(sp)                      # 4-byte Folded Spill
	and	a3, a4, a3
	sw	a3, 56(sp)                      # 4-byte Folded Spill
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	add	a2, a2, t0
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	addi	s4, t0, 8
	addi	s1, t0, 16
	addi	a3, t0, 24
	slli	t0, t0, 1
	sw	t0, 48(sp)                      # 4-byte Folded Spill
	slli	s4, s4, 1
	sw	s4, 44(sp)                      # 4-byte Folded Spill
	slli	s1, s1, 1
	sw	s1, 40(sp)                      # 4-byte Folded Spill
	slli	a3, a3, 1
	sw	a3, 36(sp)                      # 4-byte Folded Spill
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	sw	t2, 64(sp)                      # 4-byte Folded Spill
	sw	t4, 60(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_8:                                #   in Loop: Header=BB0_9 Depth=1
	#APP
	csrr	a3, tid
	#NO_APP
	andi	a1, a1, 1
	slli	t1, a1, 9
	slli	s10, a1, 10
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	add	a1, a1, t1
	add	s10, t4, s10
	lw	ra, 48(sp)                      # 4-byte Folded Reload
	add	ra, s10, ra
	lw	s8, 44(sp)                      # 4-byte Folded Reload
	add	s8, s10, s8
	lw	s9, 40(sp)                      # 4-byte Folded Reload
	add	s9, s10, s9
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	add	s10, s10, a0
	srli	t1, a3, 1
	andi	t0, a3, 1
	slli	t2, a3, 2
	slli	a3, a3, 4
	lw	t4, 56(sp)                      # 4-byte Folded Reload
	add	t4, t1, t4
	addi	t6, t0, 2
	addi	s4, t0, 4
	addi	s1, t0, 6
	andi	t2, t2, 4
	slli	t1, t1, 6
	andi	s0, a3, -32
	slli	t4, t4, 3
	or	a3, t1, t2
	add	s5, ra, t2
	add	s7, s8, t2
	add	s6, s9, t2
	add	t2, s10, t2
	or	t5, t4, t0
	addi	s2, t4, 16
	mv	a0, t3
	or	t3, t4, t6
	or	a6, t4, s4
	or	a5, t4, s1
	add	s11, s5, t1
	addi	a2, a3, 8
	addi	s5, a3, 128
	addi	t4, a3, 136
	add	s7, s7, t1
	add	s6, s6, t1
	add	t1, t2, t1
	slli	t5, t5, 2
	or	a3, s2, t0
	slli	t3, t3, 2
	or	t2, s2, t6
	slli	a6, a6, 2
	or	t6, s2, s4
	slli	a5, a5, 2
	or	s1, s2, s1
	add	s2, ra, a2
	lw	s4, 80(sp)                      # 4-byte Folded Reload
	add	t5, s4, t5
	slli	a3, a3, 2
	add	t3, s4, t3
	slli	t2, t2, 2
	add	a3, s4, a3
	add	t2, s4, t2
	flw	ft0, 0(t5)
	flw	ft1, 0(a3)
	flw	ft2, 0(t3)
	mv	t3, a0
	flw	ft3, 0(t2)
	add	a3, ra, s5
	add	ra, ra, t4
	add	a6, s4, a6
	slli	t6, t6, 2
	add	a5, s4, a5
	slli	s1, s1, 2
	add	t6, s4, t6
	add	s1, s4, s1
	flw	ft4, 0(a6)
	flw	ft5, 0(t6)
	flw	ft6, 0(a5)
	flw	ft7, 0(s1)
	#APP
	csrr	a5, ng
	#NO_APP
	flw	fs8, 0(s11)
	flw	fs9, 0(s2)
	flw	fs10, 0(a3)
	flw	fs11, 0(ra)
	add	a6, s8, a2
	add	t2, s8, s5
	sub	a3, a1, a5
	add	s8, s8, t4
	mv	a1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s7)
	flw	fs9, 0(a6)
	flw	fs10, 0(t2)
	flw	fs11, 0(s8)
	add	a5, s9, a2
	add	a6, s9, s5
	addi	a1, a3, 128
	add	s9, s9, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s6)
	flw	fs9, 0(a5)
	flw	fs10, 0(a6)
	flw	fs11, 0(s9)
	add	a2, s10, a2
	add	s5, s10, s5
	addi	a1, a3, 256
	add	t4, s10, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t1)
	flw	fs9, 0(a2)
	flw	fs10, 0(s5)
	flw	fs11, 0(t4)
	lw	t4, 60(sp)                      # 4-byte Folded Reload
	slli	t0, t0, 2
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	add	s0, a0, s0
	addi	a1, a3, 384
	add	t0, s0, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	fsw	ft0, 0(t0)
	fsw	ft2, 8(t0)
	fsw	ft4, 16(t0)
	fsw	ft6, 24(t0)
	fsw	ft1, 64(t0)
	fsw	ft3, 72(t0)
	fsw	ft5, 80(t0)
	fsw	ft7, 88(t0)
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	lw	t2, 64(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, t2
	#NO_APP
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	lw	a1, 32(a0)
	addi	a1, a1, 31
	srai	a2, a1, 31
	srli	a2, a2, 27
	add	a1, a1, a2
	srai	a2, a1, 5
	addi	a7, a7, 32
	mv	a1, s3
	bge	s3, a2, .LBB0_12
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, t2
	#NO_APP
	lw	a3, 32(a0)
	addi	s3, a1, 1
	addi	a3, a3, 31
	srai	t1, a3, 31
	srli	t1, t1, 27
	add	a3, a3, t1
	srai	a3, a3, 5
	bge	s3, a3, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_8
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a0, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a3, t3, a0
	#NO_APP
	#APP
	csrr	a3, 3286
	#NO_APP
	andi	t1, s3, 1
	slli	t6, t1, 10
	add	t6, t4, t6
	slli	a3, a3, 4
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, a7, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	slli	t1, t1, 9
	lw	t6, 76(sp)                      # 4-byte Folded Reload
	add	t6, t6, t1
	slli	a3, a3, 3
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, a3, a7
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_8
.LBB0_12:                               # %.loopexit7.loopexit
	lw	s0, 16(sp)                      # 4-byte Folded Reload
	lw	s1, 12(sp)                      # 4-byte Folded Reload
	lw	a5, 8(sp)                       # 4-byte Folded Reload
	lw	a6, 4(sp)                       # 4-byte Folded Reload
.LBB0_13:                               # %.loopexit7
	vx_split_n	a1, a6
	beqz	a6, .LBB0_18
# %bb.14:
	#APP
	csrr	t0, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	lw	a7, 80(sp)                      # 4-byte Folded Reload
	add	a7, a7, a5
	slli	t0, t0, 4
	slli	t1, t1, 3
	csrr	t2, tmask
	j	.LBB0_16
.LBB0_15:                               # %join_stub
                                        #   in Loop: Header=BB0_16 Depth=1
	vx_join	t4
	add	a4, a4, s0
	add	a7, a7, s1
	sltiu	a5, a4, 128
	xori	a5, a5, 1
	vx_pred_n	a5, t2
	bnez	a5, .LBB0_18
.LBB0_16:                               # =>This Inner Loop Header: Depth=1
	srli	a6, a4, 3
	andi	a5, a4, 7
	or	t5, a6, t0
	or	t3, a5, t1
	slt	a6, t5, a2
	slt	a5, t3, a3
	and	a5, a6, a5
	vx_split_n	t4, a5
	beqz	a5, .LBB0_15
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=1
	lw	a6, 16(a0)
	flw	fa5, 0(a7)
	mul	a5, t5, a3
	slli	a5, a5, 2
	add	a5, a6, a5
	slli	t3, t3, 2
	add	a5, a5, t3
	fsw	fa5, 0(a5)
	j	.LBB0_15
.LBB0_18:                               # %join_stub20
	vx_join	a1
	lw	ra, 156(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 160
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
