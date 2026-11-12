	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -144
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	sw	a0, 76(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	a6, 3289
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	sltiu	t2, a4, 128
	slli	a5, a4, 2
	vx_split_n	a1, t2
	slli	t6, a6, 2
	beqz	t2, .LBB0_3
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
	csrr	a3, 3280
	#NO_APP
	#APP
	csrr	t1, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, t1
	#NO_APP
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	lw	a1, 32(a0)
	addi	a1, a1, 31
	li	a2, 32
	blt	a1, a2, .LBB0_10
# %bb.4:
	sw	t2, 4(sp)                       # 4-byte Folded Spill
	sw	a5, 8(sp)                       # 4-byte Folded Spill
	sw	t6, 12(sp)                      # 4-byte Folded Spill
	sw	a6, 16(sp)                      # 4-byte Folded Spill
	li	t4, 0
	li	t5, 0
	addi	s9, a7, 512
	addi	a0, a3, 256
	#APP
	csrr	a1, 3281
	#NO_APP
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	addi	t3, a7, 1536
	lui	a1, 131072
	srli	a2, a4, 2
	addi	a6, a7, 1664
	sw	a6, 52(sp)                      # 4-byte Folded Spill
	addi	a6, a7, 1792
	sw	a6, 48(sp)                      # 4-byte Folded Spill
	addi	a6, a7, 1920
	sw	a6, 44(sp)                      # 4-byte Folded Spill
	lui	t0, 524288
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	slli	a0, a0, 4
	addi	a1, a1, -4
	slli	s8, a2, 7
	slli	a2, a2, 8
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	and	a1, a4, a1
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	add	s8, a7, s8
	sw	s8, 36(sp)                      # 4-byte Folded Spill
	sw	s9, 32(sp)                      # 4-byte Folded Spill
	add	s9, s9, a2
	addi	s10, s9, 16
	addi	s11, s9, 32
	addi	ra, s9, 48
	addi	t0, t0, 1
	sw	t0, 20(sp)                      # 4-byte Folded Spill
	sw	a3, 68(sp)                      # 4-byte Folded Spill
	sw	t1, 56(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_7 Depth=1
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, t1
	#NO_APP
.LBB0_6:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a0, t1
	#NO_APP
	#APP
	csrr	a1, tid
	#NO_APP
	srli	t1, a1, 1
	andi	s8, a1, 1
	slli	s6, a1, 2
	slli	a1, a1, 4
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	add	a2, t1, a2
	addi	t6, s8, 2
	addi	s4, s8, 4
	addi	s7, s8, 6
	andi	t0, s6, 4
	slli	s6, t1, 6
	andi	t1, a1, -32
	slli	a2, a2, 3
	or	a1, s6, t0
	add	s1, s9, t0
	add	s3, s10, t0
	add	s2, s11, t0
	add	t0, ra, t0
	or	a3, a2, s8
	addi	a6, a2, 16
	or	a0, a2, t6
	or	a5, a2, s4
	or	a2, a2, s7
	add	s0, s1, s6
	addi	t2, a1, 8
	addi	s1, a1, 128
	addi	s5, a1, 136
	add	s3, s3, s6
	add	s2, s2, s6
	add	s6, t0, s6
	slli	a3, a3, 2
	or	a1, a6, s8
	slli	a0, a0, 2
	or	t0, a6, t6
	slli	a5, a5, 2
	or	t6, a6, s4
	slli	a2, a2, 2
	or	a6, a6, s7
	add	s4, s9, t2
	add	s7, s9, s1
	add	a3, a7, a3
	slli	a1, a1, 2
	add	a0, a7, a0
	slli	t0, t0, 2
	add	a1, a7, a1
	add	t0, a7, t0
	flw	ft0, 0(a3)
	flw	ft1, 0(a1)
	flw	ft2, 0(a0)
	flw	ft3, 0(t0)
	add	a0, s9, s5
	add	a5, a7, a5
	slli	t6, t6, 2
	add	a2, a7, a2
	slli	a6, a6, 2
	add	t6, a7, t6
	add	a6, a7, a6
	flw	ft4, 0(a5)
	flw	ft5, 0(t6)
	flw	ft6, 0(a2)
	flw	ft7, 0(a6)
	#APP
	csrr	a2, ng
	#NO_APP
	flw	fs8, 0(s0)
	flw	fs9, 0(s4)
	flw	fs10, 0(s7)
	flw	fs11, 0(a0)
	add	a0, s10, t2
	add	a3, s10, s1
	sub	a1, t3, a2
	add	a5, s10, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s3)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(a5)
	add	a0, s11, t2
	add	a3, s11, s1
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a2
	add	a5, s11, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s2)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(a5)
	add	t2, ra, t2
	add	s1, ra, s1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a2
	add	s5, ra, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s6)
	flw	fs9, 0(t2)
	flw	fs10, 0(s1)
	flw	fs11, 0(s5)
	slli	s8, s8, 2
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	add	t1, a0, t1
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a2
	add	t1, t1, s8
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
	lw	t1, 56(sp)                      # 4-byte Folded Reload
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, t1
	#NO_APP
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	lw	a0, 32(a0)
	addi	t5, t5, 1
	addi	a0, a0, 31
	srai	a1, a0, 31
	srli	a1, a1, 27
	add	a0, a0, a1
	srai	a0, a0, 5
	addi	t4, t4, 32
	bge	t5, a0, .LBB0_9
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_5
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	lw	a3, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a0, a3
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
	.insn r 11, 4, 0, zero, a0, t1
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, a0, a3
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a1, a1, 3
	mv	t6, t3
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
	lw	t2, 4(sp)                       # 4-byte Folded Reload
.LBB0_10:                               # %.loopexit6
	vx_split_n	a1, t2
	beqz	t2, .LBB0_15
# %bb.11:
	#APP
	csrr	t0, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a0, 72(sp)                      # 4-byte Folded Reload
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
	lw	a0, 72(sp)                      # 4-byte Folded Reload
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
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 144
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
