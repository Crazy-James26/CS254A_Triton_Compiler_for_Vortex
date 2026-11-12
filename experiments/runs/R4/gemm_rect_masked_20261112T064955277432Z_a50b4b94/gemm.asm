	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -112
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	sw	a0, 36(sp)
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
.LBB0_3:                                # %join_stub74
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
	addi	a1, a1, 127
	li	a2, 127
	bge	a2, a1, .LBB0_15
# %bb.4:
	#APP
	csrr	a1, 3281
	#NO_APP
	addi	t5, t2, 256
	addi	a2, a7, 512
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	beqz	a1, .LBB0_6
# %bb.5:                                # %._crit_edge
	slli	a1, t5, 4
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_6:
	mv	t6, a2
	lui	a3, 524288
	addi	a3, a3, 2
	#APP
	.insn r 11, 6, 0, a3, t5, a3
	#NO_APP
	#APP
	csrr	a3, 3286
	#NO_APP
	slli	t4, t5, 4
	slli	a3, a3, 4
	#APP
	.insn r4 43, 0, 0, t6, t4, a1, a3
	#NO_APP
	li	a3, 17
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	s2, 3287
	#NO_APP
	slli	a3, a3, 9
	sw	t4, 28(sp)                      # 4-byte Folded Spill
	addi	t4, t4, 1
	add	t6, a7, a3
	slli	s2, s2, 3
	sw	t4, 24(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, t4, s2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 127
	li	a3, 128
	blt	a1, a3, .LBB0_15
.LBB0_7:
	sw	a2, 20(sp)                      # 4-byte Folded Spill
	sw	t1, 8(sp)                       # 4-byte Folded Spill
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	li	s2, 0
	li	s3, 0
	li	a1, 17
	lui	a3, 131072
	srli	t6, a4, 2
	lui	s4, 524288
	slli	a1, a1, 9
	addi	a3, a3, -4
	slli	s7, t6, 7
	slli	t6, t6, 10
	addi	s4, s4, 2
	sw	s4, 16(sp)                      # 4-byte Folded Spill
	add	s5, a7, a1
	and	s6, a4, a3
	add	s7, a7, s7
	add	t6, t6, a7
	addi	s8, t6, 520
	li	s9, 120
.LBB0_8:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_12 Depth 2
	#APP
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	lw	a1, 32(a0)
	addi	s3, s3, 1
	addi	a1, a1, 127
	srai	a3, a1, 31
	srli	a3, a3, 25
	add	a1, a1, a3
	srai	a1, a1, 7
	bge	s3, a1, .LBB0_11
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	bnez	a1, .LBB0_11
# %bb.10:                               #   in Loop: Header=BB0_8 Depth=1
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, t5, a1
	#NO_APP
	andi	a1, s3, 1
	#APP
	csrr	a3, 3286
	#NO_APP
	slli	s10, s3, 7
	slli	t6, a1, 12
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	add	t6, a2, t6
	slli	a3, a3, 4
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, s10, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	slli	a1, a1, 11
	add	t6, s5, a1
	slli	a3, a3, 3
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a1, a3, s10
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_11:                               #   in Loop: Header=BB0_8 Depth=1
	#APP
	csrr	t6, tid
	#NO_APP
	andi	a3, s2, 1
	srli	a1, t6, 1
	andi	t0, t6, 1
	add	s11, a1, s6
	addi	ra, t0, 2
	addi	a2, t0, 4
	addi	s10, t0, 6
	slli	s11, s11, 3
	or	s1, s11, t0
	addi	s4, s11, 16
	or	s0, s11, ra
	or	t1, s11, a2
	or	s11, s11, s10
	slli	s1, s1, 2
	or	ra, s4, ra
	or	a2, s4, a2
	or	t4, s4, s10
	or	s4, s4, t0
	slli	s0, s0, 2
	add	s1, a7, s1
	slli	s4, s4, 2
	add	s0, a7, s0
	slli	ra, ra, 2
	add	s4, a7, s4
	add	ra, a7, ra
	flw	ft0, 0(s1)
	flw	ft1, 0(s4)
	flw	ft2, 0(s0)
	flw	ft3, 0(ra)
	slli	s0, a3, 11
	slli	a3, a3, 12
	add	s0, s5, s0
	slli	a1, a1, 8
	slli	s10, t0, 2
	slli	t1, t1, 2
	slli	s11, s11, 2
	add	t1, a7, t1
	slli	a2, a2, 2
	add	s11, a7, s11
	slli	t4, t4, 2
	add	a2, a7, a2
	add	t4, a7, t4
	flw	ft4, 0(t1)
	flw	ft5, 0(a2)
	flw	ft6, 0(s11)
	flw	ft7, 0(t4)
	#APP
	csrr	a2, ng
	#NO_APP
	add	a1, a3, a1
	add	s11, s8, s10
	add	s11, s11, a1
	sub	a3, s0, a2
	li	ra, -8
.LBB0_12:                               #   Parent Loop BB0_8 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mv	a1, a3
	flw	fs8, -8(s11)
	flw	fs9, 0(s11)
	flw	fs10, 504(s11)
	flw	fs11, 512(s11)
	addi	ra, ra, 8
	addi	a3, a3, 128
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	addi	s11, s11, 16
	bltu	ra, s9, .LBB0_12
# %bb.13:                               #   in Loop: Header=BB0_8 Depth=1
	slli	t6, t6, 4
	add	s10, s7, s10
	andi	a1, t6, -32
	add	a1, s10, a1
	fsw	ft0, 0(a1)
	fsw	ft2, 8(a1)
	fsw	ft4, 16(a1)
	fsw	ft6, 24(a1)
	fsw	ft1, 64(a1)
	fsw	ft3, 72(a1)
	fsw	ft5, 80(a1)
	fsw	ft7, 88(a1)
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a1, 32(a0)
	addi	a1, a1, 127
	srai	a2, a1, 31
	srli	a2, a2, 25
	add	a1, a1, a2
	srai	a1, a1, 7
	addi	s2, s2, 1
	blt	s3, a1, .LBB0_8
# %bb.14:                               # %.loopexit7.loopexit
	lw	t0, 12(sp)                      # 4-byte Folded Reload
	lw	t1, 8(sp)                       # 4-byte Folded Reload
.LBB0_15:                               # %.loopexit7
	vx_split_n	a1, t1
	beqz	t1, .LBB0_20
# %bb.16:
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
	j	.LBB0_18
.LBB0_17:                               # %join_stub
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	t4
	add	a4, a4, a5
	add	a7, a7, a6
	sltiu	t3, a4, 128
	xori	t3, t3, 1
	vx_pred_n	t3, t2
	bnez	t3, .LBB0_20
.LBB0_18:                               # =>This Inner Loop Header: Depth=1
	srli	t3, a4, 3
	andi	t4, a4, 7
	or	t5, t3, t0
	or	t3, t4, t1
	slt	t4, t5, a2
	slt	t6, t3, a3
	and	t6, t4, t6
	vx_split_n	t4, t6
	beqz	t6, .LBB0_17
# %bb.19:                               #   in Loop: Header=BB0_18 Depth=1
	lw	t6, 16(a0)
	flw	fa5, 0(a7)
	mul	t5, t5, a3
	slli	t5, t5, 2
	add	t5, t6, t5
	slli	t3, t3, 2
	add	t3, t5, t3
	fsw	fa5, 0(t3)
	j	.LBB0_17
.LBB0_20:                               # %join_stub73
	vx_join	a1
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 112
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
