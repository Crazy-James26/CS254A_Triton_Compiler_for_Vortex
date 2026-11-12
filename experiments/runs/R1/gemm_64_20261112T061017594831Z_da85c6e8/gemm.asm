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
	sw	a0, 48(sp)
	#APP
	csrr	a2, 3283
	#NO_APP
	#APP
	csrr	a3, 3289
	#NO_APP
	#APP
	csrr	a1, 3295
	#NO_APP
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	sltiu	a6, a2, 128
	vx_split_n	a1, a6
	slli	a4, a3, 2
	sw	a6, 36(sp)                      # 4-byte Folded Spill
	beqz	a6, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	slli	a7, a2, 2
	lw	a5, 40(sp)                      # 4-byte Folded Reload
	add	a7, a5, a7
	csrr	t0, tmask
	mv	t1, a2
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a7)
	add	t1, t1, a3
	add	a7, a7, a4
	sltiu	t2, t1, 128
	vx_pred	t2, t0
	bnez	t2, .LBB0_2
.LBB0_3:                                # %join_stub39
	slli	a6, a2, 2
	sw	a6, 8(sp)                       # 4-byte Folded Spill
	vx_join	a1
	#APP
	csrr	t0, 3280
	#NO_APP
	#APP
	csrr	t1, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	s5, 32(a0)
	addi	a1, s5, 15
	li	a7, 16
	blt	a1, a7, .LBB0_16
# %bb.4:
	li	t2, 0
	lw	a5, 40(sp)                      # 4-byte Folded Reload
	addi	s2, a5, 512
	addi	t3, a5, 1024
	lui	a1, 131072
	srli	a7, a2, 2
	addi	a6, a5, 1152
	sw	a6, 32(sp)                      # 4-byte Folded Spill
	slli	t4, a2, 1
	slli	t5, a3, 1
	addi	a1, a1, -4
	slli	a7, a7, 7
	add	t4, s2, t4
	sw	t4, 4(sp)                       # 4-byte Folded Spill
	and	a1, a2, a1
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	add	a1, a5, a7
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	add	a1, s2, a7
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 16
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	sltiu	a1, a2, 256
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	j	.LBB0_6
.LBB0_5:                                # %join_stub36
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	t2, 44(sp)                      # 4-byte Folded Spill
	vx_join	s5
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	#APP
	csrr	s6, tid
	#NO_APP
	srli	a1, s6, 1
	andi	s5, s6, 1
	slli	s7, s6, 2
	slli	s6, s6, 4
	lw	a7, 28(sp)                      # 4-byte Folded Reload
	add	a7, a1, a7
	addi	t4, s5, 2
	addi	t6, s5, 4
	addi	s0, s5, 6
	andi	s1, s7, 4
	slli	a1, a1, 5
	andi	s6, s6, -32
	slli	a7, a7, 3
	or	s7, a1, s1
	lw	s8, 16(sp)                      # 4-byte Folded Reload
	add	s2, s8, s1
	lw	a6, 20(sp)                      # 4-byte Folded Reload
	add	s1, a6, s1
	or	s9, a7, s5
	addi	s10, a7, 16
	or	s11, a7, t4
	or	ra, a7, t6
	or	a7, a7, s0
	mv	a5, t1
	mv	t1, t0
	add	t0, s2, a1
	addi	s2, s7, 8
	addi	s4, s7, 64
	addi	s3, s7, 72
	add	s7, s1, a1
	slli	s9, s9, 2
	or	t2, s10, s5
	slli	s11, s11, 2
	or	t4, s10, t4
	slli	ra, ra, 2
	or	t6, s10, t6
	slli	a7, a7, 2
	or	s0, s10, s0
	add	s1, s8, s2
	add	s10, s8, s4
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	add	s9, a1, s9
	slli	t2, t2, 2
	add	s11, a1, s11
	slli	t4, t4, 2
	add	t2, a1, t2
	add	t4, a1, t4
	flw	ft0, 0(s9)
	flw	ft1, 0(t2)
	flw	ft2, 0(s11)
	flw	ft3, 0(t4)
	add	s8, s8, s3
	add	ra, a1, ra
	slli	t6, t6, 2
	add	a7, a1, a7
	slli	s0, s0, 2
	add	t6, a1, t6
	add	s0, a1, s0
	flw	ft4, 0(ra)
	flw	ft5, 0(t6)
	flw	ft6, 0(a7)
	flw	ft7, 0(s0)
	#APP
	csrr	a7, ng
	#NO_APP
	flw	fs8, 0(t0)
	mv	t0, t1
	mv	t1, a5
	flw	fs9, 0(s1)
	flw	fs10, 0(s10)
	flw	fs11, 0(s8)
	add	s2, a6, s2
	add	s4, a6, s4
	sub	a1, t3, a7
	add	s3, a6, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a5
	#NO_APP
	flw	fs8, 0(s7)
	flw	fs9, 0(s2)
	flw	fs10, 0(s4)
	flw	fs11, 0(s3)
	slli	s5, s5, 2
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	add	s6, a1, s6
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a7
	add	s5, s6, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, a5
	#NO_APP
	fsw	ft0, 0(s5)
	fsw	ft2, 8(s5)
	fsw	ft4, 16(s5)
	fsw	ft6, 24(s5)
	fsw	ft1, 64(s5)
	fsw	ft3, 72(s5)
	fsw	ft5, 80(s5)
	fsw	ft7, 88(s5)
	#APP
	.insn r 11, 4, 0, zero, t0, a5
	#NO_APP
	lw	s5, 32(a0)
	lw	t2, 44(sp)                      # 4-byte Folded Reload
	addi	t2, t2, 1
	addi	a1, s5, 15
	srai	a6, a1, 31
	srli	a6, a6, 28
	add	a1, a1, a6
	srai	a1, a1, 4
	bge	t2, a1, .LBB0_16
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_14 Depth 2
	lw	a5, 12(sp)                      # 4-byte Folded Reload
	vx_split_n	s6, a5
	slli	a1, t2, 4
	beqz	a5, .LBB0_11
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	s9, 3286
	#NO_APP
	lw	s7, 24(a0)
	csrr	s8, tmask
	slli	s9, s9, 4
	lw	s10, 4(sp)                      # 4-byte Folded Reload
	mv	s11, a2
	j	.LBB0_9
.LBB0_8:                                # %join_stub37
                                        #   in Loop: Header=BB0_9 Depth=2
	vx_join	t6
	sh	a7, 0(s10)
	add	s11, s11, a3
	add	s10, s10, t5
	sltiu	a7, s11, 256
	xori	a7, a7, 1
	vx_pred_n	a7, s8
	bnez	a7, .LBB0_11
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a7, 0
	srli	t4, s11, 4
	andi	t6, s11, 15
	or	s0, t4, s9
	or	t4, t6, a1
	slt	t6, s0, s7
	slt	s1, t4, s5
	and	s1, t6, s1
	vx_split_n	t6, s1
	beqz	s1, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=2
	lw	a7, 0(a0)
	mul	s0, s0, s5
	slli	s0, s0, 1
	add	a7, a7, s0
	slli	t4, t4, 1
	add	a7, a7, t4
	lh	a7, 0(a7)
	j	.LBB0_8
.LBB0_11:                               # %join_stub38
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s6
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	vx_split_n	s5, a6
	beqz	a6, .LBB0_5
# %bb.12:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	s8, 3287
	#NO_APP
	lw	s6, 28(a0)
	lw	s7, 32(a0)
	slli	s8, s8, 3
	csrr	s9, tmask
	lw	s10, 8(sp)                      # 4-byte Folded Reload
	mv	s11, a2
	j	.LBB0_14
.LBB0_13:                               # %join_stub35
                                        #   in Loop: Header=BB0_14 Depth=2
	vx_join	t4
	andi	a6, t6, 12
	andi	t4, t6, 3
	srli	a7, a7, 1
	or	a6, a6, a7
	andi	a7, s10, 4
	add	s11, s11, a3
	add	s10, s10, a4
	or	a7, a7, t4
	sltiu	t4, s11, 128
	slli	a6, a6, 3
	xori	t4, t4, 1
	or	a6, a6, a7
	slli	a6, a6, 1
	add	a6, t3, a6
	sh	ra, 0(a6)
	vx_pred_n	t4, s9
	bnez	t4, .LBB0_5
.LBB0_14:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	ra, 0
	srli	t6, s11, 3
	andi	a7, s11, 7
	or	s1, t6, a1
	or	s0, a7, s8
	slt	a6, s1, s7
	slt	t4, s0, s6
	and	a6, a6, t4
	vx_split_n	t4, a6
	beqz	a6, .LBB0_13
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=2
	lw	a6, 8(a0)
	mul	s1, s1, s6
	slli	s1, s1, 1
	add	a6, a6, s1
	slli	s0, s0, 1
	add	a6, a6, s0
	lh	ra, 0(a6)
	j	.LBB0_13
.LBB0_16:                               # %.loopexit16
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a6
	beqz	a6, .LBB0_21
# %bb.17:
	#APP
	csrr	a7, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a6, 24(a0)
	lw	t0, 28(a0)
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	lw	a5, 40(sp)                      # 4-byte Folded Reload
	add	a5, a5, t2
	slli	a7, a7, 4
	slli	t1, t1, 3
	csrr	t2, tmask
	j	.LBB0_19
.LBB0_18:                               # %join_stub
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	t4
	add	a2, a2, a3
	add	a5, a5, a4
	sltiu	t3, a2, 128
	xori	t3, t3, 1
	vx_pred_n	t3, t2
	bnez	t3, .LBB0_21
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	srli	t3, a2, 3
	andi	t4, a2, 7
	or	t5, t3, a7
	or	t3, t4, t1
	slt	t4, t5, a6
	slt	t6, t3, t0
	and	t6, t4, t6
	vx_split_n	t4, t6
	beqz	t6, .LBB0_18
# %bb.20:                               #   in Loop: Header=BB0_19 Depth=1
	lw	t6, 16(a0)
	flw	fa5, 0(a5)
	mul	t5, t5, t0
	slli	t5, t5, 2
	add	t5, t6, t5
	slli	t3, t3, 2
	add	t3, t5, t3
	fsw	fa5, 0(t3)
	j	.LBB0_18
.LBB0_21:                               # %join_stub34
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
