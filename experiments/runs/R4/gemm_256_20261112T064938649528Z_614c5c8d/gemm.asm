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
	csrr	a5, 3289
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	sltiu	t4, a4, 128
	slli	t2, a4, 2
	vx_split_n	a1, t4
	slli	a6, a5, 2
	beqz	t4, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	add	a2, a7, t2
	csrr	a3, tmask
	mv	t0, a4
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	t0, t0, a5
	add	a2, a2, a6
	sltiu	t1, t0, 128
	vx_pred	t1, a3
	bnez	t1, .LBB0_2
.LBB0_3:                                # %join_stub21
	vx_join	a1
	#APP
	csrr	a1, 3280
	#NO_APP
	#APP
	csrr	t3, 3282
	#NO_APP
	sw	a1, 76(sp)                      # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a1, t3
	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 63
	li	a2, 63
	bge	a2, a1, .LBB0_13
# %bb.4:
	#APP
	csrr	a2, 3281
	#NO_APP
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	addi	s5, a1, 256
	addi	s3, a7, 512
	sw	a2, 32(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_6
# %bb.5:                                # %._crit_edge
	slli	a1, s5, 4
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_6:
	li	a1, 0
	mv	t6, s3
	lui	a2, 524288
	addi	a2, a2, 2
	#APP
	.insn r 11, 6, 0, a2, s5, a2
	#NO_APP
	#APP
	csrr	a2, 3286
	#NO_APP
	slli	t1, s5, 4
	slli	a2, a2, 4
	#APP
	.insn r4 43, 0, 0, t6, t1, a1, a2
	#NO_APP
	li	a2, 9
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	slli	a2, a2, 9
	sw	t1, 28(sp)                      # 4-byte Folded Spill
	addi	t1, t1, 1
	add	t6, a7, a2
	slli	a3, a3, 3
	sw	t1, 24(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, t1, a3, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 63
	li	a2, 64
	blt	a1, a2, .LBB0_13
.LBB0_7:
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	sw	t2, 16(sp)                      # 4-byte Folded Spill
	li	a1, 0
	li	a2, 9
	lui	a3, 131072
	srli	t1, a4, 2
	li	s2, 64
	lui	t2, 524288
	slli	a2, a2, 9
	addi	a3, a3, -4
	slli	s0, t1, 8
	slli	t1, t1, 7
	addi	t2, t2, 2
	sw	t2, 20(sp)                      # 4-byte Folded Spill
	add	a2, a7, a2
	sw	a2, 80(sp)                      # 4-byte Folded Spill
	and	a3, a4, a3
	sw	a3, 68(sp)                      # 4-byte Folded Spill
	add	t1, a7, t1
	sw	t1, 64(sp)                      # 4-byte Folded Spill
	addi	a2, s0, 8
	addi	a3, s0, 16
	addi	t1, s0, 24
	addi	t2, s0, 32
	addi	t4, s0, 40
	addi	t6, s0, 48
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	addi	s0, s0, 56
	slli	a2, a2, 1
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	slli	a3, a3, 1
	sw	a3, 56(sp)                      # 4-byte Folded Spill
	slli	t1, t1, 1
	sw	t1, 52(sp)                      # 4-byte Folded Spill
	slli	t2, t2, 1
	sw	t2, 48(sp)                      # 4-byte Folded Spill
	slli	t4, t4, 1
	sw	t4, 44(sp)                      # 4-byte Folded Spill
	slli	t6, t6, 1
	sw	t6, 40(sp)                      # 4-byte Folded Spill
	slli	s0, s0, 1
	sw	s0, 36(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_8:                                #   in Loop: Header=BB0_9 Depth=1
	#APP
	csrr	t6, tid
	#NO_APP
	andi	a1, a1, 1
	lw	a3, 72(sp)                      # 4-byte Folded Reload
	slli	a3, a3, 1
	slli	a2, a1, 10
	slli	t2, a1, 11
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	add	a1, a1, a2
	add	t2, s3, t2
	add	a3, t2, a3
	lw	s8, 60(sp)                      # 4-byte Folded Reload
	add	s8, t2, s8
	lw	t1, 56(sp)                      # 4-byte Folded Reload
	add	t1, t2, t1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	add	a2, t2, a2
	lw	s11, 48(sp)                     # 4-byte Folded Reload
	add	s11, t2, s11
	srli	s9, t6, 1
	andi	s0, t6, 1
	lw	t4, 68(sp)                      # 4-byte Folded Reload
	add	t4, s9, t4
	addi	s4, s0, 2
	addi	s7, s0, 4
	addi	s10, s0, 6
	slli	t4, t4, 3
	or	s6, t4, s0
	addi	ra, t4, 16
	or	t0, t4, s4
	slli	s6, s6, 2
	add	s6, a7, s6
	flw	ft0, 0(s6)
	or	t5, t4, s7
	or	s6, t4, s10
	or	t4, ra, s4
	or	s7, ra, s7
	or	s4, ra, s10
	or	s10, ra, s0
	slli	s10, s10, 2
	add	s10, a7, s10
	flw	ft1, 0(s10)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	add	ra, t2, ra
	slli	t0, t0, 2
	add	t0, a7, t0
	flw	ft2, 0(t0)
	slli	t0, t6, 2
	andi	s10, t0, 4
	slli	s9, s9, 7
	slli	t4, t4, 2
	add	t4, a7, t4
	flw	ft3, 0(t4)
	or	t0, s9, s10
	slli	t5, t5, 2
	add	t5, a7, t5
	flw	ft4, 0(t5)
	add	t4, a3, s10
	add	t5, t4, s9
	slli	s7, s7, 2
	add	s7, a7, s7
	flw	ft5, 0(s7)
	addi	t4, t0, 8
	slli	s6, s6, 2
	add	s6, a7, s6
	flw	ft6, 0(s6)
	addi	s7, t0, 256
	addi	s6, t0, 264
	slli	s4, s4, 2
	add	s4, a7, s4
	flw	ft7, 0(s4)
	#APP
	csrr	t0, ng
	#NO_APP
	flw	fs8, 0(t5)
	add	t5, a3, t4
	flw	fs9, 0(t5)
	add	t5, a3, s7
	add	a3, a3, s6
	flw	fs10, 0(t5)
	flw	fs11, 0(a3)
	add	a3, s8, s10
	add	t5, a3, s9
	sub	a3, a1, t0
	add	t0, s8, t4
	mv	a1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t5)
	add	a1, s8, s7
	add	s8, s8, s6
	flw	fs9, 0(t0)
	flw	fs10, 0(a1)
	flw	fs11, 0(s8)
	add	a1, t1, s10
	add	t0, a1, s9
	addi	a1, a3, 128
	add	t5, t1, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t0)
	add	a1, t1, s7
	add	t1, t1, s6
	flw	fs9, 0(t5)
	flw	fs10, 0(a1)
	flw	fs11, 0(t1)
	add	a1, a2, s10
	add	t0, a1, s9
	addi	a1, a3, 256
	add	t1, a2, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t0)
	add	a1, a2, s7
	add	a2, a2, s6
	flw	fs9, 0(t1)
	flw	fs10, 0(a1)
	flw	fs11, 0(a2)
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	add	a2, t2, a2
	add	t0, s11, s10
	addi	a1, a3, 384
	add	t0, t0, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t0)
	add	a1, s11, t4
	flw	fs9, 0(a1)
	add	a1, s11, s7
	add	s11, s11, s6
	flw	fs10, 0(a1)
	flw	fs11, 0(s11)
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	add	t2, t2, a1
	add	t0, ra, s10
	addi	a1, a3, 512
	add	t0, t0, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t0)
	add	a1, ra, t4
	flw	fs9, 0(a1)
	add	a1, ra, s7
	flw	fs10, 0(a1)
	add	a1, a2, s10
	add	ra, ra, s6
	flw	fs11, 0(ra)
	add	s10, t2, s10
	add	t0, a1, s9
	addi	a1, a3, 640
	add	s9, s10, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t0)
	add	a1, a2, t4
	flw	fs9, 0(a1)
	add	a1, a2, s7
	flw	fs10, 0(a1)
	add	a2, a2, s6
	flw	fs11, 0(a2)
	add	t4, t2, t4
	add	s7, t2, s7
	addi	a1, a3, 768
	add	t2, t2, s6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s9)
	flw	fs9, 0(t4)
	flw	fs10, 0(s7)
	flw	fs11, 0(t2)
	slli	t6, t6, 4
	andi	a1, t6, -32
	slli	s0, s0, 2
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	add	a2, a2, a1
	addi	a1, a3, 896
	add	a2, a2, s0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	fsw	ft0, 0(a2)
	fsw	ft2, 8(a2)
	fsw	ft4, 16(a2)
	fsw	ft6, 24(a2)
	fsw	ft1, 64(a2)
	fsw	ft3, 72(a2)
	fsw	ft5, 80(a2)
	fsw	ft7, 88(a2)
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t3
	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 63
	srai	a2, a1, 31
	srli	a2, a2, 26
	add	a1, a1, a2
	srai	a2, a1, 6
	addi	s2, s2, 64
	mv	a1, s1
	bge	s1, a2, .LBB0_12
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	#APP
	.insn r 11, 4, 0, zero, s5, t3
	#NO_APP
	lw	a2, 32(a0)
	addi	s1, a1, 1
	addi	a2, a2, 63
	srai	a3, a2, 31
	srli	a3, a3, 26
	add	a2, a2, a3
	srai	a2, a2, 6
	bge	s1, a2, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	bnez	a2, .LBB0_8
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, s5, a2
	#NO_APP
	#APP
	csrr	a2, 3286
	#NO_APP
	andi	a3, s1, 1
	slli	t6, a3, 11
	add	t6, s3, t6
	slli	a2, a2, 4
	lw	t1, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, t1, s2, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a2, 3287
	#NO_APP
	slli	a3, a3, 10
	lw	t6, 80(sp)                      # 4-byte Folded Reload
	add	t6, t6, a3
	slli	a2, a2, 3
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a2, s2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_8
.LBB0_12:                               # %.loopexit7.loopexit
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	lw	t4, 12(sp)                      # 4-byte Folded Reload
.LBB0_13:                               # %.loopexit7
	vx_split_n	a1, t4
	beqz	t4, .LBB0_18
# %bb.14:
	#APP
	csrr	t0, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	add	a7, a7, t2
	slli	t0, t0, 4
	slli	t1, t1, 3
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
