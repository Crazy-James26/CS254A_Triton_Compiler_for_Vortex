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
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	sw	a0, 60(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	a5, 3289
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	sltiu	t0, a4, 128
	slli	a6, a4, 2
	vx_split_n	a1, t0
	slli	a0, a5, 2
	beqz	t0, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	add	a2, a7, a6
	csrr	a3, tmask
	mv	t2, a4
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	t2, t2, a5
	add	a2, a2, a0
	sltiu	t3, t2, 128
	vx_pred	t3, a3
	bnez	t3, .LBB0_2
.LBB0_3:                                # %join_stub16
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
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	lw	a1, 32(a1)
	addi	a1, a1, 15
	li	a2, 16
	blt	a1, a2, .LBB0_10
# %bb.4:
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	sw	a6, 20(sp)                      # 4-byte Folded Spill
	li	t4, 0
	li	t5, 0
	addi	s3, a7, 512
	addi	s0, t2, 256
	#APP
	csrr	a1, 3281
	#NO_APP
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	addi	a2, a7, 1024
	lui	a1, 131072
	srli	t6, a4, 2
	addi	a0, a7, 1152
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	lui	s9, 524288
	slli	a0, s0, 4
	addi	a1, a1, -4
	slli	t6, t6, 7
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	and	a1, a4, a1
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	add	a0, a7, t6
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	sw	s3, 36(sp)                      # 4-byte Folded Spill
	add	s3, s3, t6
	addi	a6, s3, 16
	addi	s9, s9, 1
	sw	s9, 24(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s0, t3
	#NO_APP
	mv	a0, a2
.LBB0_6:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s0, t3
	#NO_APP
	#APP
	csrr	s10, tid
	#NO_APP
	srli	a1, s10, 1
	andi	s4, s10, 1
	slli	s11, s10, 2
	slli	s10, s10, 4
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	add	ra, a1, ra
	addi	t6, s4, 2
	addi	t0, s4, 4
	addi	t1, s4, 6
	andi	s11, s11, 4
	slli	a1, a1, 5
	andi	s10, s10, -32
	slli	ra, ra, 3
	or	a2, a1, s11
	add	s7, s3, s11
	add	s11, a6, s11
	or	s9, ra, s4
	addi	s1, ra, 16
	or	s2, ra, t6
	or	s5, ra, t0
	or	ra, ra, t1
	add	s7, s7, a1
	addi	s6, a2, 8
	addi	a3, a2, 64
	addi	a2, a2, 72
	add	s11, s11, a1
	slli	s9, s9, 2
	or	a1, s1, s4
	slli	s2, s2, 2
	or	t6, s1, t6
	slli	s5, s5, 2
	or	t0, s1, t0
	slli	ra, ra, 2
	or	t1, s1, t1
	add	s1, s3, s6
	add	s8, s3, a3
	add	s9, a7, s9
	slli	a1, a1, 2
	add	s2, a7, s2
	slli	t6, t6, 2
	add	a1, a7, a1
	add	t6, a7, t6
	flw	ft0, 0(s9)
	flw	ft1, 0(a1)
	flw	ft2, 0(s2)
	flw	ft3, 0(t6)
	add	a1, s3, a2
	add	s5, a7, s5
	slli	t0, t0, 2
	add	ra, a7, ra
	slli	t1, t1, 2
	add	t0, a7, t0
	add	t1, a7, t1
	flw	ft4, 0(s5)
	flw	ft5, 0(t0)
	flw	ft6, 0(ra)
	flw	ft7, 0(t1)
	#APP
	csrr	t0, ng
	#NO_APP
	flw	fs8, 0(s7)
	flw	fs9, 0(s1)
	flw	fs10, 0(s8)
	flw	fs11, 0(a1)
	add	s6, a6, s6
	add	a3, a6, a3
	sub	a1, a0, t0
	add	a2, a6, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(s11)
	flw	fs9, 0(s6)
	flw	fs10, 0(a3)
	flw	fs11, 0(a2)
	slli	s4, s4, 2
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	add	s10, a1, s10
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	sub	a1, a1, t0
	add	s4, s10, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	fsw	ft0, 0(s4)
	fsw	ft2, 8(s4)
	fsw	ft4, 16(s4)
	fsw	ft6, 24(s4)
	fsw	ft1, 64(s4)
	fsw	ft3, 72(s4)
	fsw	ft5, 80(s4)
	fsw	ft7, 88(s4)
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	lw	a1, 32(a1)
	addi	t5, t5, 1
	addi	a1, a1, 15
	srai	a2, a1, 31
	srli	a2, a2, 28
	add	a1, a1, a2
	srai	a1, a1, 4
	addi	t4, t4, 16
	mv	a2, a0
	bge	t5, a1, .LBB0_9
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	bnez	a1, .LBB0_5
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, s0, a3
	#NO_APP
	#APP
	csrr	a1, 3286
	#NO_APP
	slli	a1, a1, 4
	lw	t6, 36(sp)                      # 4-byte Folded Reload
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, t4, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, t3
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, s0, a3
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a1, a1, 3
	mv	t6, a2
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, a1, t4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	a0, a2
	j	.LBB0_6
.LBB0_9:                                # %.loopexit6.loopexit
	lw	a6, 20(sp)                      # 4-byte Folded Reload
	lw	t0, 16(sp)                      # 4-byte Folded Reload
	lw	a0, 12(sp)                      # 4-byte Folded Reload
.LBB0_10:                               # %.loopexit6
	vx_split_n	a1, t0
	beqz	t0, .LBB0_15
# %bb.11:
	#APP
	csrr	t1, 3286
	#NO_APP
	#APP
	csrr	t2, 3287
	#NO_APP
	lw	a3, 56(sp)                      # 4-byte Folded Reload
	lw	a2, 24(a3)
	lw	a3, 28(a3)
	add	a7, a7, a6
	slli	t0, t1, 4
	slli	t1, t2, 3
	csrr	t2, tmask
	j	.LBB0_13
.LBB0_12:                               # %join_stub
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	t4
	add	a4, a4, a5
	add	a7, a7, a0
	sltiu	a6, a4, 128
	xori	a6, a6, 1
	vx_pred_n	a6, t2
	bnez	a6, .LBB0_15
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	srli	a6, a4, 3
	andi	t3, a4, 7
	or	t5, a6, t0
	or	t3, t3, t1
	slt	a6, t5, a2
	slt	t4, t3, a3
	and	a6, a6, t4
	vx_split_n	t4, a6
	beqz	a6, .LBB0_12
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a6, 56(sp)                      # 4-byte Folded Reload
	lw	a6, 16(a6)
	flw	fa5, 0(a7)
	mul	t5, t5, a3
	slli	t5, t5, 2
	add	a6, a6, t5
	slli	t3, t3, 2
	add	a6, a6, t3
	fsw	fa5, 0(a6)
	j	.LBB0_12
.LBB0_15:                               # %join_stub15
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
