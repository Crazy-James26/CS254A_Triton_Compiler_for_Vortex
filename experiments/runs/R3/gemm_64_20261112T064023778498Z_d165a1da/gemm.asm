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
	sw	a0, 72(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	a5, 3289
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	sltiu	t5, a4, 128
	slli	t4, a4, 2
	vx_split_n	a1, t5
	slli	a6, a5, 2
	beqz	t5, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	add	a2, a7, t4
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
	csrr	t2, 3280
	#NO_APP
	#APP
	csrr	t3, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 63
	li	a2, 63
	bge	a2, a1, .LBB0_13
# %bb.4:
	#APP
	csrr	a1, 3281
	#NO_APP
	addi	s6, t2, 256
	addi	s4, a7, 512
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	beqz	a1, .LBB0_6
# %bb.5:                                # %._crit_edge
	slli	a1, s6, 4
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_6:
	mv	t6, s4
	lui	a2, 524288
	addi	a2, a2, 2
	#APP
	.insn r 11, 6, 0, a2, s6, a2
	#NO_APP
	#APP
	csrr	a2, 3286
	#NO_APP
	slli	t0, s6, 4
	slli	a2, a2, 4
	#APP
	.insn r4 43, 0, 0, t6, t0, a1, a2
	#NO_APP
	li	a2, 9
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	slli	a2, a2, 9
	sw	t0, 20(sp)                      # 4-byte Folded Spill
	addi	t0, t0, 1
	add	t6, a7, a2
	slli	a3, a3, 3
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, t0, a3, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 63
	li	a2, 64
	blt	a1, a2, .LBB0_13
.LBB0_7:
	sw	t5, 4(sp)                       # 4-byte Folded Spill
	sw	t4, 8(sp)                       # 4-byte Folded Spill
	li	s2, 0
	li	a1, 9
	lui	a2, 131072
	srli	a3, a4, 2
	li	s3, 64
	lui	t0, 524288
	slli	a1, a1, 9
	addi	a2, a2, -4
	slli	t5, a3, 8
	slli	a3, a3, 7
	addi	t0, t0, 2
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	add	a1, a7, a1
	sw	a1, 68(sp)                      # 4-byte Folded Spill
	and	a2, a4, a2
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	add	a3, a7, a3
	sw	a3, 56(sp)                      # 4-byte Folded Spill
	addi	a1, t5, 8
	addi	a2, t5, 16
	addi	a3, t5, 24
	addi	t0, t5, 32
	addi	t1, t5, 40
	addi	t4, t5, 48
	sw	t5, 64(sp)                      # 4-byte Folded Spill
	addi	t5, t5, 56
	slli	a1, a1, 1
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	slli	a2, a2, 1
	sw	a2, 48(sp)                      # 4-byte Folded Spill
	slli	a3, a3, 1
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	slli	t0, t0, 1
	sw	t0, 40(sp)                      # 4-byte Folded Spill
	slli	t1, t1, 1
	sw	t1, 36(sp)                      # 4-byte Folded Spill
	slli	t4, t4, 1
	sw	t4, 32(sp)                      # 4-byte Folded Spill
	slli	t5, t5, 1
	sw	t5, 28(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_8:                                #   in Loop: Header=BB0_9 Depth=1
	#APP
	csrr	t6, tid
	#NO_APP
	#APP
	csrr	a1, ng
	#NO_APP
	andi	a2, a2, 1
	lw	t0, 64(sp)                      # 4-byte Folded Reload
	slli	t0, t0, 1
	slli	s5, a2, 11
	slli	a2, a2, 10
	add	s5, s4, s5
	lw	a3, 68(sp)                      # 4-byte Folded Reload
	add	a3, a3, a2
	add	t0, s5, t0
	lw	s11, 52(sp)                     # 4-byte Folded Reload
	add	s11, s5, s11
	lw	t1, 48(sp)                      # 4-byte Folded Reload
	add	t1, s5, t1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	add	a2, s5, a2
	srli	t4, t6, 1
	slli	t5, t6, 2
	andi	s0, t6, 1
	andi	s10, t5, 4
	slli	s9, t4, 7
	lw	t5, 60(sp)                      # 4-byte Folded Reload
	add	t4, t4, t5
	addi	s1, s0, 6
	or	s8, s9, s10
	slli	ra, t4, 3
	add	t4, t0, s10
	add	t5, t4, s9
	addi	s7, s8, 8
	addi	t4, s8, 256
	flw	fs8, 0(t5)
	add	t5, t0, s7
	flw	fs9, 0(t5)
	add	t5, t0, t4
	flw	fs10, 0(t5)
	addi	t5, ra, 16
	addi	s8, s8, 264
	add	t0, t0, s8
	flw	fs11, 0(t0)
	or	t0, t5, s1
	slli	t0, t0, 2
	add	t0, a7, t0
	flw	ft7, 0(t0)
	addi	t0, s0, 4
	or	s1, ra, s1
	slli	s1, s1, 2
	add	s1, a7, s1
	flw	ft6, 0(s1)
	or	s1, t5, t0
	slli	s1, s1, 2
	add	s1, a7, s1
	flw	ft5, 0(s1)
	addi	s1, s0, 2
	or	t0, ra, t0
	slli	t0, t0, 2
	add	t0, a7, t0
	flw	ft4, 0(t0)
	or	t0, t5, s1
	slli	t0, t0, 2
	add	t0, a7, t0
	flw	ft3, 0(t0)
	lw	t0, 40(sp)                      # 4-byte Folded Reload
	add	t0, s5, t0
	or	s1, ra, s1
	slli	s1, s1, 2
	add	s1, a7, s1
	flw	ft2, 0(s1)
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	add	s1, s5, s1
	or	ra, ra, s0
	or	t5, t5, s0
	slli	ra, ra, 2
	slli	t5, t5, 2
	add	ra, a7, ra
	add	t5, a7, t5
	flw	ft1, 0(t5)
	flw	ft0, 0(ra)
	sub	a3, a3, a1
	add	a1, s11, s10
	add	t5, a1, s9
	add	ra, s11, s7
	mv	a1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t5)
	add	a1, s11, t4
	add	s11, s11, s8
	flw	fs9, 0(ra)
	flw	fs10, 0(a1)
	flw	fs11, 0(s11)
	addi	a1, a3, 128
	add	t5, t1, s10
	add	t5, t5, s9
	add	s11, t1, s7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t5)
	add	a1, t1, t4
	add	t1, t1, s8
	flw	fs9, 0(s11)
	flw	fs10, 0(a1)
	flw	fs11, 0(t1)
	addi	a1, a3, 256
	add	t1, a2, s10
	add	t1, t1, s9
	add	t5, a2, s7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t1)
	add	a1, a2, t4
	add	a2, a2, s8
	flw	fs9, 0(t5)
	flw	fs10, 0(a1)
	flw	fs11, 0(a2)
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	add	a2, s5, a2
	addi	a1, a3, 384
	add	t1, t0, s10
	add	t1, t1, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t1)
	add	a1, t0, s7
	flw	fs9, 0(a1)
	add	a1, t0, t4
	add	t0, t0, s8
	flw	fs10, 0(a1)
	flw	fs11, 0(t0)
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	add	s5, s5, a1
	addi	a1, a3, 512
	add	t0, s1, s10
	add	t0, t0, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t0)
	add	a1, s1, s7
	flw	fs9, 0(a1)
	add	a1, s1, t4
	flw	fs10, 0(a1)
	addi	a1, a3, 640
	add	s1, s1, s8
	flw	fs11, 0(s1)
	add	t0, a2, s10
	add	s10, s5, s10
	add	t0, t0, s9
	add	s9, s10, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t0)
	add	a1, a2, s7
	flw	fs9, 0(a1)
	add	a1, a2, t4
	flw	fs10, 0(a1)
	add	a2, a2, s8
	flw	fs11, 0(a2)
	addi	a1, a3, 768
	add	s7, s5, s7
	add	t4, s5, t4
	add	s5, s5, s8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(s9)
	flw	fs9, 0(s7)
	flw	fs10, 0(t4)
	flw	fs11, 0(s5)
	slli	t6, t6, 4
	addi	a1, a3, 896
	andi	a2, t6, -32
	slli	s0, s0, 2
	lw	a3, 56(sp)                      # 4-byte Folded Reload
	add	a2, a3, a2
	add	a2, a2, s0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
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
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 63
	srai	a2, a1, 31
	srli	a2, a2, 26
	add	a1, a1, a2
	srai	a1, a1, 6
	addi	s3, s3, 64
	bge	s2, a1, .LBB0_12
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, t3
	#NO_APP
	lw	a1, 32(a0)
	mv	a2, s2
	addi	s2, s2, 1
	addi	a1, a1, 63
	srai	a3, a1, 31
	srli	a3, a3, 26
	add	a1, a1, a3
	srai	a1, a1, 6
	bge	s2, a1, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	bnez	a1, .LBB0_8
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, s6, a1
	#NO_APP
	#APP
	csrr	a1, 3286
	#NO_APP
	andi	a3, s2, 1
	slli	t6, a3, 11
	add	t6, s4, t6
	slli	a1, a1, 4
	lw	t0, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, t0, s3, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a3, a3, 10
	lw	t6, 68(sp)                      # 4-byte Folded Reload
	add	t6, t6, a3
	slli	a1, a1, 3
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a1, s3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_8
.LBB0_12:                               # %.loopexit7.loopexit
	lw	t4, 8(sp)                       # 4-byte Folded Reload
	lw	t5, 4(sp)                       # 4-byte Folded Reload
.LBB0_13:                               # %.loopexit7
	vx_split_n	a1, t5
	beqz	t5, .LBB0_18
# %bb.14:
	#APP
	csrr	t0, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	add	a7, a7, t4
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
