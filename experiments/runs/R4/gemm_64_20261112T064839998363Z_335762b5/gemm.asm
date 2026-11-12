	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	a0, 28(sp)
	#APP
	csrr	a5, 3283
	#NO_APP
	#APP
	csrr	a6, 3289
	#NO_APP
	#APP
	csrr	t0, 3295
	#NO_APP
	sltiu	t2, a5, 128
	slli	t1, a5, 2
	vx_split_n	a1, t2
	slli	a7, a6, 2
	beqz	t2, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	add	a2, t0, t1
	csrr	a3, tmask
	mv	a4, a5
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, a6
	add	a2, a2, a7
	sltiu	t3, a4, 128
	vx_pred	t3, a3
	bnez	t3, .LBB0_2
.LBB0_3:                                # %join_stub67
	vx_join	a1
	#APP
	csrr	t3, 3280
	#NO_APP
	#APP
	csrr	t4, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 127
	li	a2, 128
	blt	a1, a2, .LBB0_12
# %bb.4:
	sw	t2, 12(sp)                      # 4-byte Folded Spill
	sw	t1, 16(sp)                      # 4-byte Folded Spill
	li	t5, 0
	addi	a1, t0, 512
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	addi	s0, t3, 256
	#APP
	csrr	s1, 3281
	#NO_APP
	li	a1, 9
	lui	a3, 131072
	srli	a4, a5, 2
	lui	s3, 524288
	slli	s2, s0, 4
	slli	a1, a1, 9
	addi	t6, a3, -4
	slli	s6, a4, 7
	slli	a4, a4, 10
	addi	s3, s3, 1
	add	a3, t0, a1
	addi	a1, s2, 1
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	and	s5, a5, t6
	add	s6, t0, s6
	add	a4, a4, t0
	addi	s7, a4, 520
	li	s8, 120
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
	beqz	s1, .LBB0_7
# %bb.6:                                #   in Loop: Header=BB0_5 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s0, t4
	#NO_APP
	j	.LBB0_8
.LBB0_7:                                #   in Loop: Header=BB0_5 Depth=1
	#APP
	.insn r 11, 6, 0, a1, s0, s3
	#NO_APP
	#APP
	csrr	a1, 3286
	#NO_APP
	slli	a4, t5, 7
	slli	a1, a1, 4
	lw	t6, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, s2, a4, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, t4
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, s0, s3
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a1, a1, 3
	mv	t6, a3
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, a4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_8:                                #   in Loop: Header=BB0_5 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s0, t4
	#NO_APP
	#APP
	csrr	t6, tid
	#NO_APP
	srli	a1, t6, 1
	andi	s9, t6, 1
	add	a4, a1, s5
	addi	s10, s9, 2
	addi	s11, s9, 4
	addi	ra, s9, 6
	slli	a4, a4, 3
	or	t1, a4, s9
	addi	t2, a4, 16
	or	a2, a4, s10
	or	s4, a4, s11
	or	a4, a4, ra
	slli	t1, t1, 2
	or	s10, t2, s10
	or	s11, t2, s11
	or	ra, t2, ra
	or	t2, t2, s9
	slli	a2, a2, 2
	add	t1, t0, t1
	slli	t2, t2, 2
	add	a2, t0, a2
	slli	s10, s10, 2
	add	t2, t0, t2
	add	s10, t0, s10
	flw	ft0, 0(t1)
	flw	ft1, 0(t2)
	flw	ft2, 0(a2)
	flw	ft3, 0(s10)
	slli	a1, a1, 8
	slli	s4, s4, 2
	slli	a4, a4, 2
	add	s4, t0, s4
	slli	s11, s11, 2
	add	a4, t0, a4
	slli	ra, ra, 2
	add	s11, t0, s11
	add	ra, t0, ra
	flw	ft4, 0(s4)
	flw	ft5, 0(s11)
	flw	ft6, 0(a4)
	flw	ft7, 0(ra)
	#APP
	csrr	a2, ng
	#NO_APP
	slli	s9, s9, 2
	or	s10, a1, s9
	add	s10, s7, s10
	sub	a4, a3, a2
	li	s11, -8
.LBB0_9:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mv	a1, a4
	flw	fs8, -8(s10)
	flw	fs9, 0(s10)
	flw	fs10, 504(s10)
	flw	fs11, 512(s10)
	addi	s11, s11, 8
	addi	a4, a4, 128
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	addi	s10, s10, 16
	bltu	s11, s8, .LBB0_9
# %bb.10:                               #   in Loop: Header=BB0_5 Depth=1
	slli	t6, t6, 4
	add	s9, s6, s9
	andi	a1, t6, -32
	add	a1, s9, a1
	fsw	ft0, 0(a1)
	fsw	ft2, 8(a1)
	fsw	ft4, 16(a1)
	fsw	ft6, 24(a1)
	fsw	ft1, 64(a1)
	fsw	ft3, 72(a1)
	fsw	ft5, 80(a1)
	fsw	ft7, 88(a1)
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a1, 32(a0)
	addi	t5, t5, 1
	addi	a1, a1, 127
	srai	a2, a1, 31
	srli	a2, a2, 25
	add	a1, a1, a2
	srai	a1, a1, 7
	blt	t5, a1, .LBB0_5
# %bb.11:                               # %.loopexit6.loopexit
	lw	t1, 16(sp)                      # 4-byte Folded Reload
	lw	t2, 12(sp)                      # 4-byte Folded Reload
.LBB0_12:                               # %.loopexit6
	vx_split_n	a1, t2
	beqz	t2, .LBB0_17
# %bb.13:
	#APP
	csrr	a4, 3286
	#NO_APP
	#APP
	csrr	t2, 3287
	#NO_APP
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	add	t0, t0, t1
	slli	a4, a4, 4
	slli	t1, t2, 3
	csrr	t2, tmask
	j	.LBB0_15
.LBB0_14:                               # %join_stub
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	t4
	add	a5, a5, a6
	add	t0, t0, a7
	sltiu	t3, a5, 128
	xori	t3, t3, 1
	vx_pred_n	t3, t2
	bnez	t3, .LBB0_17
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	srli	t3, a5, 3
	andi	t4, a5, 7
	or	t5, t3, a4
	or	t3, t4, t1
	slt	t4, t5, a2
	slt	t6, t3, a3
	and	t6, t4, t6
	vx_split_n	t4, t6
	beqz	t6, .LBB0_14
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=1
	lw	t6, 16(a0)
	flw	fa5, 0(t0)
	mul	t5, t5, a3
	slli	t5, t5, 2
	add	t5, t6, t5
	slli	t3, t3, 2
	add	t3, t5, t3
	fsw	fa5, 0(t3)
	j	.LBB0_14
.LBB0_17:                               # %join_stub66
	vx_join	a1
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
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
