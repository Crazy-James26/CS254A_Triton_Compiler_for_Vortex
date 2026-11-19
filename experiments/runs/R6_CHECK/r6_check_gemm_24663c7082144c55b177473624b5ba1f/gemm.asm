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
	sw	a0, 104(sp)
	lw	a7, 0(a0)
	lw	t0, 8(a0)
	lw	t6, 16(a0)
	lw	a3, 24(a0)
	lw	a4, 28(a0)
	lw	t1, 32(a0)
	sw	a7, 100(sp)
	sw	t0, 96(sp)
	sw	t6, 92(sp)
	sw	a3, 88(sp)
	sw	a4, 84(sp)
	sw	t1, 80(sp)
	#APP
	csrr	t2, 3286
	#NO_APP
	sw	t2, 76(sp)
	#APP
	csrr	t3, 3287
	#NO_APP
	sw	t3, 72(sp)
	#APP
	csrr	s0, 3283
	#NO_APP
	#APP
	csrr	a0, 3289
	#NO_APP
	#APP
	csrr	a1, 3295
	#NO_APP
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	sltiu	a2, s0, 128
	vx_split_n	a1, a2
	slli	ra, a0, 2
	sw	a2, 40(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_3
# %bb.1:                                # %.preheader25.preheader
	slli	a2, s0, 2
	lw	a5, 44(sp)                      # 4-byte Folded Reload
	add	a2, a5, a2
	csrr	a5, tmask
	mv	a6, s0
.LBB0_2:                                # %.preheader25
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a6, a6, a0
	add	a2, a2, ra
	sltiu	t5, a6, 128
	vx_pred	t5, a5
	bnez	t5, .LBB0_2
.LBB0_3:                                # %join_stub57
	slli	s11, s0, 2
	vx_join	a1
	#APP
	csrr	s1, 3280
	#NO_APP
	#APP
	csrr	s2, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	addi	a1, t1, 15
	li	a2, 16
	slli	t2, t2, 4
	slli	t3, t3, 3
	blt	a1, a2, .LBB0_25
# %bb.4:
	sw	t6, 4(sp)                       # 4-byte Folded Spill
	li	s4, 0
	srai	a2, a1, 31
	srli	a6, s0, 2
	lw	t4, 44(sp)                      # 4-byte Folded Reload
	addi	s3, t4, 1280
	lui	t5, 131072
	slli	t6, s0, 1
	slli	a5, a0, 1
	srli	a2, a2, 28
	slli	a6, a6, 7
	addi	t5, t5, -4
	add	t6, t6, t4
	add	a1, a1, a2
	add	a6, t4, a6
	and	a2, s0, t5
	sw	a2, 32(sp)                      # 4-byte Folded Spill
	addi	a2, t6, 512
	sw	a2, 12(sp)                      # 4-byte Folded Spill
	addi	a2, t6, 1024
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	addi	a2, t6, 1152
	sw	a2, 8(sp)                       # 4-byte Folded Spill
	srai	a1, a1, 4
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 512
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	sw	a6, 36(sp)                      # 4-byte Folded Spill
	addi	a1, a6, 528
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	sltiu	a1, s0, 256
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	sw	s1, 60(sp)                      # 4-byte Folded Spill
	sw	s2, 56(sp)                      # 4-byte Folded Spill
	j	.LBB0_6
.LBB0_5:                                # %join_stub51
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s7
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	add	s10, a2, s10
	add	s5, a2, s5
	add	t6, a2, t6
	add	s8, a2, s8
	lw	a2, 64(sp)                      # 4-byte Folded Reload
	slli	a2, a2, 4
	add	s6, s10, s6
	flw	fs8, 0(s6)
	flw	fs9, 0(s5)
	flw	fs10, 0(t6)
	flw	fs11, 0(s8)
	slli	s9, s9, 2
	andi	a2, a2, -32
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	add	s9, a6, s9
	add	a2, s9, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, s2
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
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	lw	s4, 68(sp)                      # 4-byte Folded Reload
	addi	s4, s4, 1
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	beq	s4, a1, .LBB0_24
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_14 Depth 2
                                        #     Child Loop BB0_18 Depth 2
                                        #     Child Loop BB0_22 Depth 2
	lw	a6, 16(sp)                      # 4-byte Folded Reload
	vx_split_n	a2, a6
	sw	s4, 68(sp)                      # 4-byte Folded Spill
	slli	a1, s4, 4
	beqz	a6, .LBB0_11
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	csrr	t5, tmask
	lw	t6, 12(sp)                      # 4-byte Folded Reload
	mv	s5, s0
	j	.LBB0_9
.LBB0_8:                                # %join_stub55
                                        #   in Loop: Header=BB0_9 Depth=2
	vx_join	s4
	sh	a6, 0(t6)
	add	s5, s5, a0
	add	t6, t6, a5
	sltiu	a6, s5, 256
	xori	a6, a6, 1
	vx_pred_n	a6, t5
	bnez	a6, .LBB0_11
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a6, 0
	srli	s4, s5, 4
	andi	s6, s5, 15
	or	s7, s4, t2
	or	s6, s6, a1
	slt	s4, s7, a3
	slt	s8, s6, t1
	and	s8, s4, s8
	vx_split_n	s4, s8
	beqz	s8, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=2
	mul	a6, s7, t1
	slli	a6, a6, 1
	add	a6, a7, a6
	slli	s6, s6, 1
	add	a6, a6, s6
	lh	a6, 0(a6)
	j	.LBB0_8
.LBB0_11:                               # %join_stub56
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	lw	a6, 40(sp)                      # 4-byte Folded Reload
	vx_split_n	a2, a6
	beqz	a6, .LBB0_16
# %bb.12:                               #   in Loop: Header=BB0_6 Depth=1
	csrr	t5, tmask
	lw	t6, 52(sp)                      # 4-byte Folded Reload
	mv	s5, s0
	j	.LBB0_14
.LBB0_13:                               # %join_stub53
                                        #   in Loop: Header=BB0_14 Depth=2
	vx_join	s4
	sh	a6, 0(t6)
	add	s5, s5, a0
	add	t6, t6, a5
	sltiu	a6, s5, 128
	xori	a6, a6, 1
	vx_pred_n	a6, t5
	bnez	a6, .LBB0_16
.LBB0_14:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a6, 0
	srli	s4, s5, 3
	andi	s6, s5, 7
	or	s7, s4, a1
	or	s6, s6, t3
	slt	s4, s7, t1
	slt	s8, s6, a4
	and	s8, s4, s8
	vx_split_n	s4, s8
	beqz	s8, .LBB0_13
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=2
	mul	a6, s7, a4
	slli	a6, a6, 1
	add	a6, t0, a6
	slli	s6, s6, 1
	add	a6, a6, s6
	lh	a6, 0(a6)
	j	.LBB0_13
.LBB0_16:                               # %join_stub54
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	#APP
	csrr	s10, tid
	#NO_APP
	srli	a1, s10, 1
	andi	s9, s10, 1
	lw	a6, 32(sp)                      # 4-byte Folded Reload
	add	a6, a1, a6
	addi	t5, s9, 2
	addi	t6, s9, 4
	addi	s4, s9, 6
	slli	a6, a6, 3
	or	s5, a6, s9
	addi	s6, a6, 16
	or	s7, a6, t5
	or	s8, a6, t6
	or	a6, a6, s4
	slli	s5, s5, 2
	or	t5, s6, t5
	or	t6, s6, t6
	or	s4, s6, s4
	or	s6, s6, s9
	slli	s7, s7, 2
	slli	s8, s8, 2
	slli	a6, a6, 2
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	add	s5, a2, s5
	slli	s6, s6, 2
	add	s7, a2, s7
	slli	t5, t5, 2
	add	s8, a2, s8
	slli	t6, t6, 2
	add	a6, a2, a6
	slli	s4, s4, 2
	add	s6, a2, s6
	add	t5, a2, t5
	add	t6, a2, t6
	add	s4, a2, s4
	flw	ft0, 0(s5)
	flw	ft1, 0(s6)
	flw	ft2, 0(s7)
	flw	ft3, 0(t5)
	flw	ft4, 0(s8)
	flw	ft5, 0(t6)
	flw	ft6, 0(a6)
	flw	ft7, 0(s4)
	sltiu	t5, s0, 64
	vx_split_n	t6, t5
	beqz	t5, .LBB0_20
# %bb.17:                               # %.preheader20.preheader
                                        #   in Loop: Header=BB0_6 Depth=1
	csrr	s5, tmask
	lw	s6, 52(sp)                      # 4-byte Folded Reload
	mv	s4, s11
	mv	a6, s0
.LBB0_18:                               # %.preheader20
                                        #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	a2, a6, 3
	lh	t4, 0(s6)
	slli	s1, a6, 29
	andi	s2, a2, 4
	srli	s1, s1, 30
	or	s1, s2, s1
	andi	s2, s4, 4
	add	a6, a6, a0
	add	s4, s4, ra
	add	s6, s6, a5
	andi	a2, a2, 3
	or	a2, s2, a2
	sltiu	s2, a6, 64
	slli	s1, s1, 3
	or	a2, s1, a2
	slli	a2, a2, 1
	add	a2, s3, a2
	sh	t4, 0(a2)
	vx_pred	s2, s5
	bnez	s2, .LBB0_18
# %bb.19:                               # %.loopexit21.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	s1, 60(sp)                      # 4-byte Folded Reload
	lw	s2, 56(sp)                      # 4-byte Folded Reload
.LBB0_20:                               # %join_stub52
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	s10, 64(sp)                     # 4-byte Folded Spill
	slli	a6, s10, 1
	slli	s6, a1, 4
	andi	s10, a6, 2
	or	a6, s6, s10
	addi	s5, a6, 4
	addi	a1, a6, 32
	addi	s8, a6, 36
	vx_join	t6
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	slli	s10, s10, 1
	slli	s6, s6, 1
	slli	s5, s5, 1
	slli	t6, a1, 1
	slli	s8, s8, 1
	lw	s7, 24(sp)                      # 4-byte Folded Reload
	add	a1, s7, s10
	add	a6, s7, s5
	add	s4, s7, t6
	add	s7, s7, s8
	add	a1, a1, s6
	flw	fs8, 0(a1)
	flw	fs9, 0(a6)
	flw	fs10, 0(s4)
	flw	fs11, 0(s7)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, s3, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s1, s2
	#NO_APP
	vx_split_n	s7, t5
	beqz	t5, .LBB0_5
# %bb.21:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	s10, 48(sp)                     # 4-byte Folded Spill
	mv	s10, s6
	csrr	t5, tmask
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	mv	s6, s11
	mv	a6, s11
	mv	s11, s0
.LBB0_22:                               # %.preheader
                                        #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	a2, s11, 3
	lh	t4, 0(s4)
	slli	s2, s11, 29
	andi	s1, a2, 4
	srli	s2, s2, 30
	or	s1, s1, s2
	andi	s2, a6, 4
	add	s11, s11, a0
	add	a6, a6, ra
	add	s4, s4, a5
	andi	a2, a2, 3
	or	a2, s2, a2
	sltiu	s2, s11, 64
	slli	s1, s1, 3
	or	a2, s1, a2
	slli	a2, a2, 1
	add	a2, s3, a2
	sh	t4, 0(a2)
	vx_pred	s2, t5
	bnez	s2, .LBB0_22
# %bb.23:                               # %.loopexit19.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	mv	s11, s6
	lw	s1, 60(sp)                      # 4-byte Folded Reload
	lw	s2, 56(sp)                      # 4-byte Folded Reload
	mv	s6, s10
	lw	s10, 48(sp)                     # 4-byte Folded Reload
	j	.LBB0_5
.LBB0_24:                               # %.loopexit24.loopexit
	lw	t6, 4(sp)                       # 4-byte Folded Reload
.LBB0_25:                               # %.loopexit24
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a2
	beqz	a2, .LBB0_30
# %bb.26:
	lw	t4, 44(sp)                      # 4-byte Folded Reload
	add	t4, t4, s11
	csrr	a2, tmask
	j	.LBB0_28
.LBB0_27:                               # %join_stub
                                        #   in Loop: Header=BB0_28 Depth=1
	vx_join	a6
	add	s0, s0, a0
	add	t4, t4, ra
	sltiu	a5, s0, 128
	xori	a5, a5, 1
	vx_pred_n	a5, a2
	bnez	a5, .LBB0_30
.LBB0_28:                               # =>This Inner Loop Header: Depth=1
	srli	a5, s0, 3
	andi	a6, s0, 7
	or	a7, a5, t2
	or	a5, a6, t3
	slt	a6, a7, a3
	slt	t0, a5, a4
	and	t0, a6, t0
	vx_split_n	a6, t0
	beqz	t0, .LBB0_27
# %bb.29:                               #   in Loop: Header=BB0_28 Depth=1
	mul	a7, a7, a4
	flw	fa5, 0(t4)
	slli	a7, a7, 2
	add	a7, t6, a7
	slli	a5, a5, 2
	add	a5, a7, a5
	fsw	fa5, 0(a5)
	j	.LBB0_27
.LBB0_30:                               # %join_stub50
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
