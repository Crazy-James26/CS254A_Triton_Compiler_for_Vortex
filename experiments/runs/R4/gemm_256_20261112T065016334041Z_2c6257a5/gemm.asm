	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -176
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	sw	a0, 100(sp)
	#APP
	csrr	a2, 3283
	#NO_APP
	#APP
	csrr	a3, 3289
	#NO_APP
	#APP
	csrr	a1, 3295
	#NO_APP
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	sltiu	t2, a2, 128
	vx_split_n	a1, t2
	slli	a4, a3, 2
	beqz	t2, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	slli	a6, a2, 2
	lw	a5, 88(sp)                      # 4-byte Folded Reload
	add	a6, a5, a6
	csrr	a7, tmask
	mv	t0, a2
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a6)
	add	t0, t0, a3
	add	a6, a6, a4
	sltiu	t1, t0, 128
	vx_pred	t1, a7
	bnez	t1, .LBB0_2
.LBB0_3:                                # %join_stub39
	slli	a6, a2, 2
	sw	a6, 8(sp)                       # 4-byte Folded Spill
	vx_join	a1
	#APP
	csrr	s10, 3280
	#NO_APP
	#APP
	csrr	ra, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s10, ra
	#NO_APP
	lw	t4, 32(a0)
	addi	a1, t4, 63
	li	a6, 64
	blt	a1, a6, .LBB0_17
# %bb.4:
	sw	t2, 0(sp)                       # 4-byte Folded Spill
	li	t6, 0
	lw	t2, 88(sp)                      # 4-byte Folded Reload
	addi	a5, t2, 512
	addi	a1, t2, 2047
	lui	a6, 131072
	srli	a7, a2, 2
	slli	t0, a2, 1
	addi	t3, a1, 513
	addi	a6, a6, -4
	slli	t1, a7, 7
	slli	a7, a7, 9
	addi	t5, a1, 641
	sw	t5, 84(sp)                      # 4-byte Folded Spill
	addi	t5, a1, 769
	sw	t5, 80(sp)                      # 4-byte Folded Spill
	addi	t5, a1, 897
	sw	t5, 76(sp)                      # 4-byte Folded Spill
	addi	t5, a1, 1025
	sw	t5, 72(sp)                      # 4-byte Folded Spill
	addi	t5, a1, 1153
	sw	t5, 68(sp)                      # 4-byte Folded Spill
	addi	t5, a1, 1281
	sw	t5, 64(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1409
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	add	t0, a5, t0
	sw	t0, 4(sp)                       # 4-byte Folded Spill
	and	a1, a2, a6
	sw	a1, 56(sp)                      # 4-byte Folded Spill
	add	t1, t2, t1
	sw	t1, 52(sp)                      # 4-byte Folded Spill
	add	a7, a5, a7
	addi	a1, a7, 16
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 32
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 48
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 64
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 80
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 96
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	sw	a7, 48(sp)                      # 4-byte Folded Spill
	addi	a1, a7, 112
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	slli	a7, a3, 1
	sw	ra, 32(sp)                      # 4-byte Folded Spill
	sw	a2, 24(sp)                      # 4-byte Folded Spill
	lw	a5, 44(sp)                      # 4-byte Folded Reload
	lw	s7, 40(sp)                      # 4-byte Folded Reload
	lw	t2, 88(sp)                      # 4-byte Folded Reload
	lw	s4, 28(sp)                      # 4-byte Folded Reload
	j	.LBB0_6
.LBB0_5:                                # %join_stub36
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	#APP
	.insn r 11, 4, 0, zero, s10, ra
	#NO_APP
	#APP
	csrr	a1, tid
	#NO_APP
	srli	t6, a1, 1
	andi	t5, a1, 1
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	slli	s0, a1, 2
	lw	t1, 56(sp)                      # 4-byte Folded Reload
	add	t1, t6, t1
	addi	t0, t5, 2
	addi	s2, t5, 4
	addi	s3, t5, 6
	andi	s0, s0, 4
	slli	a6, t6, 7
	slli	t1, t1, 3
	or	a1, a6, s0
	lw	s1, 48(sp)                      # 4-byte Folded Reload
	add	t6, s1, s0
	add	s8, a5, s0
	add	s9, s7, s0
	or	s5, t1, t5
	mv	t4, s10
	addi	s10, t1, 16
	or	s11, t1, t0
	slli	s5, s5, 2
	add	s5, t2, s5
	flw	ft0, 0(s5)
	or	s5, t1, s2
	or	s6, t1, s3
	or	ra, s10, t0
	or	t1, s10, s2
	or	t0, s10, s3
	or	s2, s10, t5
	slli	s2, s2, 2
	add	s2, t2, s2
	flw	ft1, 0(s2)
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	add	s10, a2, s0
	slli	s11, s11, 2
	add	s11, t2, s11
	flw	ft2, 0(s11)
	add	s11, s4, s0
	add	t6, t6, a6
	slli	ra, ra, 2
	add	ra, t2, ra
	flw	ft3, 0(ra)
	addi	s2, a1, 8
	slli	s5, s5, 2
	add	s5, t2, s5
	flw	ft4, 0(s5)
	addi	s5, a1, 256
	addi	s3, a1, 264
	slli	s6, s6, 2
	slli	t1, t1, 2
	add	t1, t2, t1
	flw	ft5, 0(t1)
	add	a1, s1, s2
	add	s6, t2, s6
	flw	ft6, 0(s6)
	add	t1, s1, s5
	slli	t0, t0, 2
	add	t0, t2, t0
	flw	ft7, 0(t0)
	#APP
	csrr	s6, ng
	#NO_APP
	flw	fs8, 0(t6)
	add	t0, s1, s3
	flw	fs9, 0(a1)
	flw	fs10, 0(t1)
	flw	fs11, 0(t0)
	add	s8, s8, a6
	add	t0, a5, s2
	sub	a1, t3, s6
	add	t1, a5, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s8)
	add	a1, a5, s3
	flw	fs9, 0(t0)
	flw	fs10, 0(t1)
	flw	fs11, 0(a1)
	add	s9, s9, a6
	add	t0, s7, s2
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s6
	add	t1, s7, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s9)
	add	a1, s7, s3
	flw	fs9, 0(t0)
	flw	fs10, 0(t1)
	flw	fs11, 0(a1)
	add	s10, s10, a6
	add	t0, a2, s2
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s6
	add	t1, a2, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s10)
	mv	s10, t4
	lw	ra, 32(sp)                      # 4-byte Folded Reload
	add	a1, a2, s3
	flw	fs9, 0(t0)
	flw	fs10, 0(t1)
	flw	fs11, 0(a1)
	add	s11, s11, a6
	add	t0, s4, s2
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s6
	add	t1, s4, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s11)
	add	a1, s4, s3
	flw	fs9, 0(t0)
	flw	fs10, 0(t1)
	flw	fs11, 0(a1)
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	add	a1, a2, s0
	add	t0, a1, a6
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s6
	add	t1, a2, s2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t0)
	add	a1, a2, s5
	flw	fs9, 0(t1)
	add	t0, a2, s3
	flw	fs10, 0(a1)
	flw	fs11, 0(t0)
	lw	a2, 16(sp)                      # 4-byte Folded Reload
	add	t0, a2, s0
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s6
	add	t0, t0, a6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t0)
	add	a1, a2, s2
	flw	fs9, 0(a1)
	add	a1, a2, s5
	flw	fs10, 0(a1)
	add	a1, a2, s3
	flw	fs11, 0(a1)
	lw	a2, 12(sp)                      # 4-byte Folded Reload
	add	s0, a2, s0
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s6
	add	a6, s0, a6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a6)
	add	s2, a2, s2
	flw	fs9, 0(s2)
	add	s5, a2, s5
	flw	fs10, 0(s5)
	add	s3, a2, s3
	flw	fs11, 0(s3)
	lw	t4, 92(sp)                      # 4-byte Folded Reload
	slli	t4, t4, 4
	andi	a1, t4, -32
	slli	t5, t5, 2
	lw	a6, 52(sp)                      # 4-byte Folded Reload
	add	a6, a6, a1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s6
	add	a6, a6, t5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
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
	.insn r 11, 4, 0, zero, s10, ra
	#NO_APP
	lw	t4, 32(a0)
	addi	a1, t4, 63
	srai	a6, a1, 31
	srli	a6, a6, 26
	add	a1, a1, a6
	lw	t6, 96(sp)                      # 4-byte Folded Reload
	addi	t6, t6, 1
	srai	a1, a1, 6
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	bge	t6, a1, .LBB0_16
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_14 Depth 2
	sltiu	t1, a2, 1024
	vx_split_n	t0, t1
	sw	t6, 96(sp)                      # 4-byte Folded Spill
	slli	a1, t6, 6
	beqz	t1, .LBB0_11
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	t6, 3286
	#NO_APP
	lw	t1, 24(a0)
	csrr	t5, tmask
	slli	t6, t6, 4
	lw	s0, 4(sp)                       # 4-byte Folded Reload
	mv	s1, a2
	j	.LBB0_9
.LBB0_8:                                # %join_stub37
                                        #   in Loop: Header=BB0_9 Depth=2
	vx_join	s3
	sh	s2, 0(s0)
	add	s1, s1, a3
	add	s0, s0, a7
	sltiu	s2, s1, 1024
	xori	s2, s2, 1
	vx_pred_n	s2, t5
	bnez	s2, .LBB0_11
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s2, 0
	srli	s3, s1, 6
	andi	s5, s1, 63
	or	s6, s3, t6
	or	s5, s5, a1
	slt	s3, s6, t1
	slt	s8, s5, t4
	and	s8, s3, s8
	vx_split_n	s3, s8
	beqz	s8, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=2
	lw	s2, 0(a0)
	mul	s6, s6, t4
	slli	s6, s6, 1
	add	s2, s2, s6
	slli	s5, s5, 1
	add	s2, s2, s5
	lh	s2, 0(s2)
	j	.LBB0_8
.LBB0_11:                               # %join_stub38
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	#APP
	.insn r 11, 4, 0, zero, s10, ra
	#NO_APP
	sltiu	t1, a2, 512
	vx_split_n	t0, t1
	beqz	t1, .LBB0_5
# %bb.12:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	t5, 3287
	#NO_APP
	lw	t1, 28(a0)
	lw	t4, 32(a0)
	slli	t5, t5, 3
	csrr	t6, tmask
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	mv	s1, a2
	j	.LBB0_14
.LBB0_13:                               # %join_stub35
                                        #   in Loop: Header=BB0_14 Depth=2
	vx_join	s6
	andi	a6, s3, 60
	andi	s3, s3, 3
	srli	s5, s5, 1
	or	a6, a6, s5
	andi	s5, s0, 4
	add	s1, s1, a3
	add	s0, s0, a4
	or	s3, s5, s3
	sltiu	s5, s1, 512
	slli	a6, a6, 3
	xori	s5, s5, 1
	or	a6, a6, s3
	slli	a6, a6, 1
	add	a6, t3, a6
	sh	s2, 0(a6)
	vx_pred_n	s5, t6
	bnez	s5, .LBB0_5
.LBB0_14:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s2, 0
	srli	s3, s1, 3
	andi	s5, s1, 7
	or	s9, s3, a1
	or	s8, s5, t5
	slt	a6, s9, t4
	slt	s6, s8, t1
	and	a6, a6, s6
	vx_split_n	s6, a6
	beqz	a6, .LBB0_13
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=2
	lw	a6, 8(a0)
	mul	s2, s9, t1
	slli	s2, s2, 1
	add	a6, a6, s2
	slli	s8, s8, 1
	add	a6, a6, s8
	lh	s2, 0(a6)
	j	.LBB0_13
.LBB0_16:                               # %.loopexit16.loopexit
	lw	t2, 0(sp)                       # 4-byte Folded Reload
.LBB0_17:                               # %.loopexit16
	vx_split_n	a1, t2
	beqz	t2, .LBB0_22
# %bb.18:
	#APP
	csrr	t0, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a6, 24(a0)
	lw	a7, 28(a0)
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	lw	a5, 88(sp)                      # 4-byte Folded Reload
	add	a5, a5, t2
	slli	t0, t0, 4
	slli	t1, t1, 3
	csrr	t2, tmask
	j	.LBB0_20
.LBB0_19:                               # %join_stub
                                        #   in Loop: Header=BB0_20 Depth=1
	vx_join	t4
	add	a2, a2, a3
	add	a5, a5, a4
	sltiu	t3, a2, 128
	xori	t3, t3, 1
	vx_pred_n	t3, t2
	bnez	t3, .LBB0_22
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	srli	t3, a2, 3
	andi	t4, a2, 7
	or	t5, t3, t0
	or	t3, t4, t1
	slt	t4, t5, a6
	slt	t6, t3, a7
	and	t6, t4, t6
	vx_split_n	t4, t6
	beqz	t6, .LBB0_19
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=1
	lw	t6, 16(a0)
	flw	fa5, 0(a5)
	mul	t5, t5, a7
	slli	t5, t5, 2
	add	t5, t6, t5
	slli	t3, t3, 2
	add	t3, t5, t3
	fsw	fa5, 0(t3)
	j	.LBB0_19
.LBB0_22:                               # %join_stub34
	vx_join	a1
	lw	ra, 172(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 176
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
