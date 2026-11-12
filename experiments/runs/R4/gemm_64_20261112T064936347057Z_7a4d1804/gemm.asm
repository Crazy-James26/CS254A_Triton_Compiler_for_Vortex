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
	sw	a0, 52(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	a5, 3289
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	sltiu	t1, a4, 128
	slli	t0, a4, 2
	vx_split_n	a1, t1
	slli	a6, a5, 2
	beqz	t1, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	add	a2, a7, t0
	csrr	a3, tmask
	mv	t2, a4
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	t2, t2, a5
	add	a2, a2, a6
	sltiu	t3, t2, 128
	vx_pred	t3, a3
	bnez	t3, .LBB0_2
.LBB0_3:                                # %join_stub21
	vx_join	a1
	#APP
	csrr	a1, 3280
	#NO_APP
	#APP
	csrr	t3, 3282
	#NO_APP
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a1, t3
	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 15
	li	a2, 15
	bge	a2, a1, .LBB0_13
# %bb.4:
	#APP
	csrr	a2, 3281
	#NO_APP
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	addi	t2, a1, 256
	addi	t5, a7, 512
	addi	t4, a7, 1536
	sw	a2, 24(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_6
# %bb.5:                                # %._crit_edge
	slli	a1, t2, 4
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_6:
	li	a1, 0
	mv	t6, t5
	lui	s0, 524288
	addi	s0, s0, 2
	#APP
	.insn r 11, 6, 0, s0, t2, s0
	#NO_APP
	#APP
	csrr	s1, 3286
	#NO_APP
	slli	a2, t2, 4
	slli	s1, s1, 4
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, s1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	t6, 3287
	#NO_APP
	sw	a2, 20(sp)                      # 4-byte Folded Spill
	addi	a2, a2, 1
	slli	s2, t6, 3
	mv	t6, t4
	sw	a2, 16(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a2, s2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 15
	li	t6, 16
	blt	a1, t6, .LBB0_13
.LBB0_7:
	sw	a6, 0(sp)                       # 4-byte Folded Spill
	sw	t1, 4(sp)                       # 4-byte Folded Spill
	sw	t0, 8(sp)                       # 4-byte Folded Spill
	li	a1, 0
	lui	t6, 131072
	srli	s3, a4, 2
	li	s2, 16
	lui	s4, 524288
	addi	t6, t6, -4
	slli	s6, s3, 6
	slli	s5, s3, 7
	addi	s4, s4, 2
	sw	s4, 12(sp)                      # 4-byte Folded Spill
	and	a2, a4, t6
	sw	a2, 40(sp)                      # 4-byte Folded Spill
	add	s5, a7, s5
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	addi	s7, s6, 8
	slli	s6, s6, 1
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	slli	s7, s7, 1
	sw	s7, 28(sp)                      # 4-byte Folded Spill
	sw	t3, 44(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_8:                                #   in Loop: Header=BB0_9 Depth=1
	#APP
	csrr	t6, tid
	#NO_APP
	andi	a1, a1, 1
	slli	s9, a1, 8
	slli	s10, a1, 9
	add	a1, t4, s9
	add	s11, t5, s10
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	add	s6, s11, s6
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	add	s11, s11, a2
	srli	ra, t6, 1
	andi	t1, t6, 1
	slli	t0, t6, 2
	slli	t6, t6, 4
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	add	s4, ra, s4
	addi	s9, t1, 2
	addi	s3, t1, 4
	addi	s0, t1, 6
	andi	t0, t0, 4
	slli	ra, ra, 5
	andi	t6, t6, -32
	slli	s4, s4, 3
	mv	a6, t4
	or	t4, ra, t0
	add	s10, s6, t0
	add	t0, s11, t0
	or	s1, s4, t1
	addi	s5, s4, 16
	or	a2, s4, s9
	or	a3, s4, s3
	or	s4, s4, s0
	add	s10, s10, ra
	mv	t3, t2
	addi	t2, t4, 8
	addi	s7, t4, 64
	addi	t4, t4, 72
	add	ra, t0, ra
	slli	s1, s1, 2
	or	t0, s5, t1
	slli	a2, a2, 2
	or	s9, s5, s9
	slli	a3, a3, 2
	or	s3, s5, s3
	slli	s4, s4, 2
	or	s0, s5, s0
	add	s5, s6, t2
	add	s1, a7, s1
	slli	t0, t0, 2
	add	a2, a7, a2
	slli	s9, s9, 2
	add	t0, a7, t0
	add	s9, a7, s9
	flw	ft0, 0(s1)
	flw	ft1, 0(t0)
	flw	ft2, 0(a2)
	flw	ft3, 0(s9)
	add	a2, s6, s7
	add	s6, s6, t4
	add	a3, a7, a3
	slli	s3, s3, 2
	add	s4, a7, s4
	slli	s0, s0, 2
	add	s3, a7, s3
	add	s0, a7, s0
	flw	ft4, 0(a3)
	flw	ft5, 0(s3)
	flw	ft6, 0(s4)
	flw	ft7, 0(s0)
	#APP
	csrr	a3, ng
	#NO_APP
	flw	fs8, 0(s10)
	flw	fs9, 0(s5)
	flw	fs10, 0(a2)
	flw	fs11, 0(s6)
	add	t2, s11, t2
	add	s7, s11, s7
	sub	a1, a1, a3
	add	t4, s11, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(ra)
	flw	fs9, 0(t2)
	mv	t2, t3
	flw	fs10, 0(s7)
	flw	fs11, 0(t4)
	mv	t4, a6
	slli	t1, t1, 2
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	add	t6, a2, t6
	addi	a1, a1, 128
	add	t1, t6, t1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	fsw	ft0, 0(t1)
	fsw	ft2, 8(t1)
	fsw	ft4, 16(t1)
	fsw	ft6, 24(t1)
	fsw	ft1, 64(t1)
	fsw	ft3, 72(t1)
	fsw	ft5, 80(t1)
	fsw	ft7, 88(t1)
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	lw	t3, 44(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t3
	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 15
	srai	a2, a1, 31
	srli	a2, a2, 28
	add	a1, a1, a2
	srai	a2, a1, 4
	addi	s2, s2, 16
	mv	a1, s8
	bge	s8, a2, .LBB0_12
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	t6, 32(a0)
	addi	s8, a1, 1
	addi	t6, t6, 15
	srai	s9, t6, 31
	srli	s9, s9, 28
	add	t6, t6, s9
	srai	t6, t6, 4
	bge	s8, t6, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	bnez	a2, .LBB0_8
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a2, 12(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, t6, t2, a2
	#NO_APP
	#APP
	csrr	s9, 3286
	#NO_APP
	andi	s10, s8, 1
	slli	t6, s10, 9
	add	t6, t5, t6
	slli	s9, s9, 4
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, s2, s9
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	s9, 3287
	#NO_APP
	slli	t6, s10, 8
	add	t6, t4, t6
	slli	s9, s9, 3
	lw	a2, 16(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, s9, s2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_8
.LBB0_12:                               # %.loopexit7.loopexit
	lw	t0, 8(sp)                       # 4-byte Folded Reload
	lw	t1, 4(sp)                       # 4-byte Folded Reload
	lw	a6, 0(sp)                       # 4-byte Folded Reload
.LBB0_13:                               # %.loopexit7
	vx_split_n	a1, t1
	beqz	t1, .LBB0_18
# %bb.14:
	#APP
	csrr	t1, 3286
	#NO_APP
	#APP
	csrr	t2, 3287
	#NO_APP
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	add	a7, a7, t0
	slli	t0, t1, 4
	slli	t1, t2, 3
	csrr	t2, tmask
	j	.LBB0_16
.LBB0_15:                               # %join_stub
                                        #   in Loop: Header=BB0_16 Depth=1
	vx_join	t4
	add	a4, a4, a5
	add	a7, a7, a6
	sltiu	t3, a4, 128
	xori	t3, t3, 1
	vx_pred_n	t3, t2
	bnez	t3, .LBB0_18
.LBB0_16:                               # =>This Inner Loop Header: Depth=1
	srli	t3, a4, 3
	andi	t4, a4, 7
	or	t5, t3, t0
	or	t3, t4, t1
	slt	t4, t5, a2
	slt	t6, t3, a3
	and	t6, t4, t6
	vx_split_n	t4, t6
	beqz	t6, .LBB0_15
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=1
	lw	t6, 16(a0)
	flw	fa5, 0(a7)
	mul	t5, t5, a3
	slli	t5, t5, 2
	add	t5, t6, t5
	slli	t3, t3, 2
	add	t3, t5, t3
	fsw	fa5, 0(t3)
	j	.LBB0_15
.LBB0_18:                               # %join_stub20
	vx_join	a1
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
