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
	csrr	t5, 3283
	#NO_APP
	#APP
	csrr	a2, 3289
	#NO_APP
	#APP
	csrr	a1, 3295
	#NO_APP
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	sltiu	a3, t5, 128
	vx_split_n	a1, a3
	slli	a4, a2, 2
	sw	a3, 40(sp)                      # 4-byte Folded Spill
	beqz	a3, .LBB0_3
# %bb.1:                                # %.preheader20.preheader
	slli	a3, t5, 2
	lw	a5, 44(sp)                      # 4-byte Folded Reload
	add	a3, a5, a3
	csrr	a7, tmask
	mv	t0, t5
.LBB0_2:                                # %.preheader20
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	add	t0, t0, a2
	add	a3, a3, a4
	sltiu	t1, t0, 128
	vx_pred	t1, a7
	bnez	t1, .LBB0_2
.LBB0_3:                                # %join_stub57
	slli	s5, t5, 2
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
	lw	s0, 32(a0)
	addi	a1, s0, 15
	li	a3, 16
	blt	a1, a3, .LBB0_23
# %bb.4:
	li	t2, 0
	srli	a1, t5, 2
	lw	a5, 44(sp)                      # 4-byte Folded Reload
	addi	t3, a5, 1280
	lui	a7, 131072
	slli	t4, t5, 1
	slli	a3, a2, 1
	slli	a1, a1, 7
	addi	a7, a7, -4
	add	t4, t4, a5
	add	a1, a5, a1
	and	a6, t5, a7
	sw	a6, 32(sp)                      # 4-byte Folded Spill
	addi	a6, t4, 512
	sw	a6, 16(sp)                      # 4-byte Folded Spill
	addi	s4, t4, 1024
	addi	a5, t4, 1152
	sw	a5, 12(sp)                      # 4-byte Folded Spill
	addi	a5, a1, 512
	sw	a5, 28(sp)                      # 4-byte Folded Spill
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 528
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	sltiu	a1, t5, 256
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	j	.LBB0_6
.LBB0_5:                                # %join_stub51
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s2
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a5, 24(sp)                      # 4-byte Folded Reload
	add	s9, a5, s9
	add	s10, a5, s10
	add	s11, a5, s11
	add	ra, a5, ra
	slli	s7, s7, 4
	add	s8, s9, s8
	flw	fs8, 0(s8)
	flw	fs9, 0(s10)
	flw	fs10, 0(s11)
	flw	fs11, 0(ra)
	slli	s6, s6, 2
	andi	a6, s7, -32
	lw	a7, 36(sp)                      # 4-byte Folded Reload
	add	s6, a7, s6
	add	a6, s6, a6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	fsw	ft0, 0(a6)
	fsw	ft2, 8(a6)
	fsw	ft4, 16(a6)
	fsw	ft6, 24(a6)
	fsw	ft1, 64(a6)
	fsw	ft3, 72(a6)
	fsw	ft5, 80(a6)
	fsw	ft7, 88(a6)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	s0, 32(a0)
	addi	t2, t2, 1
	addi	a1, s0, 15
	srai	a6, a1, 31
	srli	a6, a6, 28
	add	a1, a1, a6
	srai	a1, a1, 4
	bge	t2, a1, .LBB0_23
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_14 Depth 2
                                        #     Child Loop BB0_18 Depth 2
                                        #     Child Loop BB0_21 Depth 2
	lw	a5, 20(sp)                      # 4-byte Folded Reload
	vx_split_n	s2, a5
	slli	a1, t2, 4
	beqz	a5, .LBB0_11
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	s8, 3286
	#NO_APP
	lw	s6, 24(a0)
	csrr	s7, tmask
	slli	s8, s8, 4
	lw	s9, 16(sp)                      # 4-byte Folded Reload
	mv	s10, t5
	j	.LBB0_9
.LBB0_8:                                # %join_stub55
                                        #   in Loop: Header=BB0_9 Depth=2
	vx_join	t4
	sh	a7, 0(s9)
	add	s10, s10, a2
	add	s9, s9, a3
	sltiu	a7, s10, 256
	xori	a7, a7, 1
	vx_pred_n	a7, s7
	bnez	a7, .LBB0_11
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a7, 0
	srli	t4, s10, 4
	andi	t6, s10, 15
	or	s11, t4, s8
	or	t6, t6, a1
	slt	t4, s11, s6
	slt	ra, t6, s0
	and	ra, t4, ra
	vx_split_n	t4, ra
	beqz	ra, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=2
	lw	a7, 0(a0)
	mul	s11, s11, s0
	slli	s11, s11, 1
	add	a7, a7, s11
	slli	t6, t6, 1
	add	a7, a7, t6
	lh	a7, 0(a7)
	j	.LBB0_8
.LBB0_11:                               # %join_stub56
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s2
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a6, 40(sp)                      # 4-byte Folded Reload
	vx_split_n	s0, a6
	beqz	a6, .LBB0_16
# %bb.12:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	s7, 3287
	#NO_APP
	lw	s2, 28(a0)
	lw	s6, 32(a0)
	slli	s7, s7, 3
	csrr	s8, tmask
	mv	s9, s4
	mv	s10, t5
	j	.LBB0_14
.LBB0_13:                               # %join_stub53
                                        #   in Loop: Header=BB0_14 Depth=2
	vx_join	t4
	sh	a7, 0(s9)
	add	s10, s10, a2
	add	s9, s9, a3
	sltiu	a7, s10, 128
	xori	a7, a7, 1
	vx_pred_n	a7, s8
	bnez	a7, .LBB0_16
.LBB0_14:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a7, 0
	srli	t4, s10, 3
	andi	t6, s10, 7
	or	s11, t4, a1
	or	t6, t6, s7
	slt	t4, s11, s6
	slt	ra, t6, s2
	and	ra, t4, ra
	vx_split_n	t4, ra
	beqz	ra, .LBB0_13
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=2
	lw	a7, 8(a0)
	mul	s11, s11, s2
	slli	s11, s11, 1
	add	a7, a7, s11
	slli	t6, t6, 1
	add	a7, a7, t6
	lh	a7, 0(a7)
	j	.LBB0_13
.LBB0_16:                               # %join_stub54
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s0
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	#APP
	csrr	s7, tid
	#NO_APP
	srli	a1, s7, 1
	andi	s6, s7, 1
	lw	a7, 32(sp)                      # 4-byte Folded Reload
	add	a7, a1, a7
	addi	t4, s6, 2
	addi	t6, s6, 4
	addi	s0, s6, 6
	slli	a7, a7, 3
	or	s2, a7, s6
	addi	s8, a7, 16
	or	s9, a7, t4
	or	s10, a7, t6
	or	a7, a7, s0
	slli	s2, s2, 2
	or	t4, s8, t4
	or	t6, s8, t6
	or	s0, s8, s0
	or	s8, s8, s6
	slli	s9, s9, 2
	slli	s10, s10, 2
	slli	a7, a7, 2
	lw	a5, 44(sp)                      # 4-byte Folded Reload
	add	s2, a5, s2
	slli	s8, s8, 2
	add	s9, a5, s9
	slli	t4, t4, 2
	add	s10, a5, s10
	slli	t6, t6, 2
	add	a7, a5, a7
	slli	s0, s0, 2
	add	s8, a5, s8
	add	t4, a5, t4
	add	t6, a5, t6
	add	s0, a5, s0
	flw	ft0, 0(s2)
	flw	ft1, 0(s8)
	flw	ft2, 0(s9)
	flw	ft3, 0(t4)
	flw	ft4, 0(s10)
	flw	ft5, 0(t6)
	flw	ft6, 0(a7)
	flw	ft7, 0(s0)
	sltiu	s0, t5, 64
	vx_split_n	s2, s0
	beqz	s0, .LBB0_19
# %bb.17:                               # %.preheader15.preheader
                                        #   in Loop: Header=BB0_6 Depth=1
	csrr	s8, tmask
	mv	s9, s4
	mv	t4, s5
	mv	t6, t5
.LBB0_18:                               # %.preheader15
                                        #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	a6, t6, 3
	lh	a7, 0(s9)
	slli	s1, t6, 29
	andi	s3, a6, 4
	srli	s1, s1, 30
	or	s1, s3, s1
	andi	s3, t4, 4
	add	t6, t6, a2
	add	t4, t4, a4
	add	s9, s9, a3
	andi	a6, a6, 3
	or	a6, s3, a6
	sltiu	s3, t6, 64
	slli	s1, s1, 3
	or	a6, s1, a6
	slli	a6, a6, 1
	add	a6, t3, a6
	sh	a7, 0(a6)
	vx_pred	s3, s8
	bnez	s3, .LBB0_18
.LBB0_19:                               # %join_stub52
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a7, s7, 1
	slli	a1, a1, 4
	andi	s9, a7, 2
	or	a7, a1, s9
	addi	s10, a7, 4
	addi	s11, a7, 32
	addi	ra, a7, 36
	vx_join	s2
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	slli	s9, s9, 1
	slli	s8, a1, 1
	slli	s10, s10, 1
	slli	s11, s11, 1
	slli	ra, ra, 1
	lw	t6, 28(sp)                      # 4-byte Folded Reload
	add	a1, t6, s9
	add	a7, t6, s10
	add	t4, t6, s11
	add	t6, t6, ra
	add	a1, a1, s8
	flw	fs8, 0(a1)
	flw	fs9, 0(a7)
	flw	fs10, 0(t4)
	flw	fs11, 0(t6)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, t3, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	vx_split_n	s2, s0
	beqz	s0, .LBB0_5
# %bb.20:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_6 Depth=1
	mv	a5, t1
	mv	t1, t0
	mv	t0, s4
	csrr	s0, tmask
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	mv	s4, s5
	mv	t6, s5
	mv	a7, t5
.LBB0_21:                               # %.preheader
                                        #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	s3, a7, 3
	lh	a6, 0(t4)
	slli	s5, a7, 29
	andi	s1, s3, 4
	srli	s5, s5, 30
	or	s1, s1, s5
	andi	s5, t6, 4
	add	a7, a7, a2
	add	t6, t6, a4
	add	t4, t4, a3
	andi	s3, s3, 3
	or	s3, s5, s3
	sltiu	s5, a7, 64
	slli	s1, s1, 3
	or	s1, s1, s3
	slli	s1, s1, 1
	add	s1, t3, s1
	sh	a6, 0(s1)
	vx_pred	s5, s0
	bnez	s5, .LBB0_21
# %bb.22:                               # %.loopexit14.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	mv	s5, s4
	mv	s4, t0
	mv	t0, t1
	mv	t1, a5
	j	.LBB0_5
.LBB0_23:                               # %.loopexit19
	lw	a3, 40(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a3
	beqz	a3, .LBB0_28
# %bb.24:
	#APP
	csrr	a3, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a6, 24(a0)
	lw	t0, 28(a0)
	lw	a5, 44(sp)                      # 4-byte Folded Reload
	add	a5, a5, s5
	slli	a3, a3, 4
	slli	t1, t1, 3
	csrr	t2, tmask
	j	.LBB0_26
.LBB0_25:                               # %join_stub
                                        #   in Loop: Header=BB0_26 Depth=1
	vx_join	t3
	add	t5, t5, a2
	add	a5, a5, a4
	sltiu	a7, t5, 128
	xori	a7, a7, 1
	vx_pred_n	a7, t2
	bnez	a7, .LBB0_28
.LBB0_26:                               # =>This Inner Loop Header: Depth=1
	srli	a7, t5, 3
	andi	t3, t5, 7
	or	t4, a7, a3
	or	a7, t3, t1
	slt	t3, t4, a6
	slt	t6, a7, t0
	and	t6, t3, t6
	vx_split_n	t3, t6
	beqz	t6, .LBB0_25
# %bb.27:                               #   in Loop: Header=BB0_26 Depth=1
	lw	t6, 16(a0)
	flw	fa5, 0(a5)
	mul	t4, t4, t0
	slli	t4, t4, 2
	add	t4, t6, t4
	slli	a7, a7, 2
	add	a7, t4, a7
	fsw	fa5, 0(a7)
	j	.LBB0_25
.LBB0_28:                               # %join_stub50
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
