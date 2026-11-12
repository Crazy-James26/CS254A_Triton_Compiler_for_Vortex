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
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	sw	a0, 92(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	a6, 3289
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	sltiu	t4, a4, 128
	slli	a5, a4, 2
	vx_split_n	a1, t4
	slli	t6, a6, 2
	beqz	t4, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	add	a2, a7, a5
	csrr	a3, tmask
	mv	t0, a4
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	t0, t0, a6
	add	a2, a2, t6
	sltiu	t1, t0, 128
	vx_pred	t1, a3
	bnez	t1, .LBB0_2
.LBB0_3:                                # %join_stub16
	vx_join	a1
	#APP
	csrr	t1, 3280
	#NO_APP
	#APP
	csrr	t3, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t3
	#NO_APP
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	a1, 32(a0)
	addi	a1, a1, 31
	li	a2, 32
	blt	a1, a2, .LBB0_10
# %bb.4:
	sw	t4, 4(sp)                       # 4-byte Folded Spill
	sw	a5, 8(sp)                       # 4-byte Folded Spill
	sw	t6, 12(sp)                      # 4-byte Folded Spill
	sw	a6, 16(sp)                      # 4-byte Folded Spill
	li	t4, 0
	li	t5, 0
	addi	s9, a7, 512
	addi	a0, t1, 256
	#APP
	csrr	a1, 3281
	#NO_APP
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	addi	a3, a7, 1536
	lui	a1, 131072
	srli	a2, a4, 2
	addi	a5, a7, 1664
	sw	a5, 76(sp)                      # 4-byte Folded Spill
	addi	a5, a7, 1792
	sw	a5, 72(sp)                      # 4-byte Folded Spill
	addi	a5, a7, 1920
	sw	a5, 68(sp)                      # 4-byte Folded Spill
	lui	t0, 524288
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	slli	a0, a0, 4
	addi	a1, a1, -4
	slli	s8, a2, 7
	slli	a2, a2, 8
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	and	a1, a4, a1
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	add	s8, a7, s8
	sw	s8, 60(sp)                      # 4-byte Folded Spill
	sw	s9, 32(sp)                      # 4-byte Folded Spill
	add	a2, s9, a2
	addi	a0, a2, 16
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 32
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	sw	a2, 44(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 48
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	addi	t0, t0, 1
	sw	t0, 20(sp)                      # 4-byte Folded Spill
	sw	t1, 40(sp)                      # 4-byte Folded Spill
	sw	a3, 36(sp)                      # 4-byte Folded Spill
	lw	s3, 56(sp)                      # 4-byte Folded Reload
	lw	ra, 52(sp)                      # 4-byte Folded Reload
	lw	s9, 48(sp)                      # 4-byte Folded Reload
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_7 Depth=1
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, t3
	#NO_APP
.LBB0_6:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a0, t3
	#NO_APP
	#APP
	csrr	a1, tid
	#NO_APP
	srli	t1, a1, 1
	andi	s8, a1, 1
	slli	s6, a1, 2
	slli	a1, a1, 4
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	add	a2, t1, a2
	addi	t6, s8, 2
	addi	s4, s8, 4
	addi	s7, s8, 6
	andi	t0, s6, 4
	slli	s6, t1, 6
	andi	t1, a1, -32
	slli	a2, a2, 3
	or	a1, s6, t0
	lw	s1, 44(sp)                      # 4-byte Folded Reload
	add	s10, s1, t0
	add	s11, s3, t0
	add	s2, ra, t0
	add	t0, s9, t0
	or	a6, a2, s8
	addi	a0, a2, 16
	or	a5, a2, t6
	or	s0, a2, s4
	or	a2, a2, s7
	add	s10, s10, s6
	addi	a3, a1, 8
	addi	t2, a1, 128
	addi	s5, a1, 136
	add	s11, s11, s6
	add	s2, s2, s6
	add	s6, t0, s6
	slli	a6, a6, 2
	or	a1, a0, s8
	slli	a5, a5, 2
	or	t0, a0, t6
	slli	s0, s0, 2
	or	t6, a0, s4
	slli	a2, a2, 2
	or	a0, a0, s7
	add	s4, s1, a3
	add	s7, s1, t2
	add	a6, a7, a6
	slli	a1, a1, 2
	add	a5, a7, a5
	slli	t0, t0, 2
	add	a1, a7, a1
	add	t0, a7, t0
	flw	ft0, 0(a6)
	flw	ft1, 0(a1)
	flw	ft2, 0(a5)
	flw	ft3, 0(t0)
	add	a1, s1, s5
	add	s0, a7, s0
	slli	t6, t6, 2
	add	a2, a7, a2
	slli	a0, a0, 2
	add	t6, a7, t6
	add	a0, a7, a0
	flw	ft4, 0(s0)
	flw	ft5, 0(t6)
	flw	ft6, 0(a2)
	flw	ft7, 0(a0)
	#APP
	csrr	a2, ng
	#NO_APP
	flw	fs8, 0(s10)
	flw	fs9, 0(s4)
	flw	fs10, 0(s7)
	flw	fs11, 0(a1)
	add	a0, s3, a3
	add	a5, s3, t2
	lw	t6, 36(sp)                      # 4-byte Folded Reload
	sub	a1, t6, a2
	add	a6, s3, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	t0, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t0, t3
	#NO_APP
	flw	fs8, 0(s11)
	flw	fs9, 0(a0)
	flw	fs10, 0(a5)
	flw	fs11, 0(a6)
	add	a0, ra, a3
	add	a5, ra, t2
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a2
	add	a6, ra, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t3
	#NO_APP
	flw	fs8, 0(s2)
	flw	fs9, 0(a0)
	flw	fs10, 0(a5)
	flw	fs11, 0(a6)
	add	a3, s9, a3
	add	s1, s9, t2
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a2
	add	s5, s9, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t3
	#NO_APP
	flw	fs8, 0(s6)
	flw	fs9, 0(a3)
	flw	fs10, 0(s1)
	flw	fs11, 0(s5)
	slli	s8, s8, 2
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	add	t1, a0, t1
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a2
	add	t1, t1, s8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t3
	#NO_APP
	fsw	ft0, 0(t1)
	fsw	ft2, 8(t1)
	fsw	ft4, 16(t1)
	fsw	ft6, 24(t1)
	fsw	ft1, 64(t1)
	fsw	ft3, 72(t1)
	fsw	ft5, 80(t1)
	fsw	ft7, 88(t1)
	#APP
	.insn r 11, 4, 0, zero, t0, t3
	#NO_APP
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	a0, 32(a0)
	addi	t5, t5, 1
	addi	a0, a0, 31
	srai	a1, a0, 31
	srli	a1, a1, 27
	add	a0, a0, a1
	srai	a0, a0, 5
	addi	t4, t4, 32
	mv	a3, t6
	bge	t5, a0, .LBB0_9
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_5
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	lw	a5, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a0, a5
	#NO_APP
	#APP
	csrr	a1, 3286
	#NO_APP
	slli	a1, a1, 4
	lw	t6, 32(sp)                      # 4-byte Folded Reload
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, t4, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a0, t3
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, a0, a5
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a1, a1, 3
	mv	t6, a3
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, t4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_6
.LBB0_9:                                # %.loopexit6.loopexit
	lw	a6, 16(sp)                      # 4-byte Folded Reload
	lw	t6, 12(sp)                      # 4-byte Folded Reload
	lw	a5, 8(sp)                       # 4-byte Folded Reload
	lw	t4, 4(sp)                       # 4-byte Folded Reload
.LBB0_10:                               # %.loopexit6
	vx_split_n	a1, t4
	beqz	t4, .LBB0_15
# %bb.11:
	#APP
	csrr	t0, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	add	a7, a7, a5
	slli	t0, t0, 4
	slli	t1, t1, 3
	csrr	t2, tmask
	j	.LBB0_13
.LBB0_12:                               # %join_stub
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	t4
	add	a4, a4, a6
	add	a7, a7, t6
	sltiu	a0, a4, 128
	xori	a0, a0, 1
	vx_pred_n	a0, t2
	bnez	a0, .LBB0_15
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	srli	a0, a4, 3
	andi	a5, a4, 7
	or	t5, a0, t0
	or	t3, a5, t1
	slt	a0, t5, a2
	slt	a5, t3, a3
	and	a0, a0, a5
	vx_split_n	t4, a0
	beqz	a0, .LBB0_12
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	a0, 16(a0)
	flw	fa5, 0(a7)
	mul	a5, t5, a3
	slli	a5, a5, 2
	add	a0, a0, a5
	slli	t3, t3, 2
	add	a0, a0, t3
	fsw	fa5, 0(a0)
	j	.LBB0_12
.LBB0_15:                               # %join_stub15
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
