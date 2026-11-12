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
	sw	a0, 28(sp)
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
# %bb.1:                                # %.preheader8.preheader
	add	a2, a7, t0
	csrr	a3, tmask
	mv	t2, a4
.LBB0_2:                                # %.preheader8
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	t2, t2, a5
	add	a2, a2, a6
	sltiu	t3, t2, 128
	vx_pred	t3, a3
	bnez	t3, .LBB0_2
.LBB0_3:                                # %join_stub28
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
	addi	a1, a1, 7
	li	a2, 8
	blt	a1, a2, .LBB0_16
# %bb.4:
	li	t4, 0
	addi	a2, a7, 512
	addi	t5, t2, 256
	#APP
	csrr	s0, 3281
	#NO_APP
	addi	a3, a7, 768
	slli	a1, a4, 3
	lui	t6, 131072
	sw	t0, 8(sp)                       # 4-byte Folded Spill
	add	s1, a7, t0
	lui	s8, 524288
	slli	t0, t5, 4
	andi	a1, a1, -32
	addi	t6, t6, -4
	addi	s2, s1, 1408
	sw	s2, 24(sp)                      # 4-byte Folded Spill
	sw	t0, 16(sp)                      # 4-byte Folded Spill
	addi	t0, t0, 1
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	slli	s6, a1, 2
	and	s5, a4, t6
	slli	a1, a1, 1
	add	t6, a7, s6
	sw	a2, 20(sp)                      # 4-byte Folded Spill
	add	a2, a2, a1
	addi	s7, t6, 896
	addi	s8, s8, 1
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
.LBB0_6:                                # %join_stub27
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a1, 32(a0)
	addi	t4, t4, 1
	addi	a1, a1, 7
	srai	t0, a1, 31
	srli	t0, t0, 29
	add	a1, a1, t0
	srai	a1, a1, 3
	bge	t4, a1, .LBB0_15
.LBB0_7:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_12 Depth 2
                                        #     Child Loop BB0_14 Depth 2
	beqz	s0, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	j	.LBB0_10
.LBB0_9:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 6, 0, a1, t5, s8
	#NO_APP
	#APP
	csrr	a1, 3286
	#NO_APP
	slli	s9, t4, 3
	slli	a1, a1, 4
	lw	t6, 20(sp)                      # 4-byte Folded Reload
	lw	t0, 16(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, t0, s9, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, t5, s8
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a1, a1, 3
	mv	t6, a3
	lw	t0, 12(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, t0, a1, s9
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_10:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	#APP
	csrr	s9, tid
	#NO_APP
	srli	s4, s9, 1
	andi	t0, s9, 1
	slli	s9, s9, 2
	add	s10, s4, s5
	addi	s11, t0, 2
	addi	ra, t0, 4
	addi	t6, t0, 6
	andi	s9, s9, 4
	slli	a1, s4, 4
	slli	s10, s10, 3
	add	s6, a2, s9
	or	s9, a1, s9
	or	s2, s10, t0
	addi	s3, s10, 16
	add	a1, s6, a1
	or	s6, s10, s11
	add	s9, s9, a2
	flw	fs8, 0(a1)
	flw	fs9, 8(s9)
	flw	fs10, 32(s9)
	flw	fs11, 40(s9)
	or	a1, s10, ra
	or	s9, s10, t6
	slli	s2, s2, 2
	or	s10, s3, s11
	or	s11, s3, ra
	or	t6, s3, t6
	or	s3, s3, t0
	slli	s6, s6, 2
	slli	a1, a1, 2
	slli	s9, s9, 2
	add	s2, a7, s2
	slli	s3, s3, 2
	add	s6, a7, s6
	slli	s10, s10, 2
	add	a1, a7, a1
	slli	s11, s11, 2
	add	s9, a7, s9
	slli	t6, t6, 2
	add	s3, a7, s3
	add	s10, a7, s10
	add	s11, a7, s11
	add	t6, a7, t6
	flw	ft0, 0(s2)
	flw	ft1, 0(s3)
	flw	ft2, 0(s6)
	flw	ft3, 0(s10)
	flw	ft4, 0(a1)
	flw	ft5, 0(s11)
	flw	ft6, 0(s9)
	flw	ft7, 0(t6)
	#APP
	csrr	a1, ng
	#NO_APP
	slli	s4, s4, 5
	slli	t0, t0, 2
	add	s4, s7, s4
	sub	a1, a3, a1
	add	t0, s4, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	fsw	ft0, 0(t0)
	fsw	ft2, 8(t0)
	fsw	ft4, 16(t0)
	fsw	ft6, 24(t0)
	fsw	ft1, 64(t0)
	fsw	ft3, 72(t0)
	fsw	ft5, 80(t0)
	fsw	ft7, 88(t0)
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	vx_split_n	a1, t1
	beqz	t1, .LBB0_5
# %bb.11:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_7 Depth=1
	csrr	t6, tmask
	lw	s9, 24(sp)                      # 4-byte Folded Reload
	mv	s10, a4
.LBB0_12:                               # %.preheader
                                        #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -512(s9)
	add	s10, s10, a5
	sltiu	t0, s10, 128
	fsw	fa5, 0(s9)
	add	s9, s9, a6
	vx_pred	t0, t6
	bnez	t0, .LBB0_12
# %bb.13:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	csrr	t6, tmask
	mv	s9, s1
	mv	s10, a4
.LBB0_14:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 1408(s9)
	add	s10, s10, a5
	sltiu	t0, s10, 128
	fsw	fa5, 0(s9)
	add	s9, s9, a6
	vx_pred	t0, t6
	bnez	t0, .LBB0_14
	j	.LBB0_6
.LBB0_15:                               # %.loopexit7.loopexit
	lw	t0, 8(sp)                       # 4-byte Folded Reload
.LBB0_16:                               # %.loopexit7
	vx_split_n	a1, t1
	beqz	t1, .LBB0_21
# %bb.17:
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
	j	.LBB0_19
.LBB0_18:                               # %join_stub
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	t4
	add	a4, a4, a5
	add	a7, a7, a6
	sltiu	t3, a4, 128
	xori	t3, t3, 1
	vx_pred_n	t3, t2
	bnez	t3, .LBB0_21
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	srli	t3, a4, 3
	andi	t4, a4, 7
	or	t5, t3, t0
	or	t3, t4, t1
	slt	t4, t5, a2
	slt	t6, t3, a3
	and	t6, t4, t6
	vx_split_n	t4, t6
	beqz	t6, .LBB0_18
# %bb.20:                               #   in Loop: Header=BB0_19 Depth=1
	lw	t6, 16(a0)
	flw	fa5, 0(a7)
	mul	t5, t5, a3
	slli	t5, t5, 2
	add	t5, t6, t5
	slli	t3, t3, 2
	add	t3, t5, t3
	fsw	fa5, 0(t3)
	j	.LBB0_18
.LBB0_21:                               # %join_stub26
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
