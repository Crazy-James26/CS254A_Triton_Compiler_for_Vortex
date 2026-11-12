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
	sw	a0, 80(sp)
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
	vx_split_n	a1, t2
	slli	a7, a6, 2
	beqz	t2, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	slli	a2, a5, 2
	add	a2, t0, a2
	csrr	a3, tmask
	mv	a4, a5
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, a6
	add	a2, a2, a7
	sltiu	t1, a4, 128
	vx_pred	t1, a3
	bnez	t1, .LBB0_2
.LBB0_3:                                # %join_stub39
	slli	a2, a5, 2
	sw	a2, 16(sp)                      # 4-byte Folded Spill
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
	lw	a2, 32(a0)
	addi	a1, a2, 63
	li	a3, 64
	blt	a1, a3, .LBB0_17
# %bb.4:
	sw	t2, 8(sp)                       # 4-byte Folded Spill
	li	t5, 0
	addi	s10, t0, 512
	addi	a1, t0, 2047
	lui	a3, 131072
	srli	a4, a5, 2
	slli	t1, a5, 1
	addi	t6, a1, 513
	addi	a3, a3, -4
	slli	t2, a4, 7
	slli	a4, a4, 9
	addi	s0, a1, 641
	sw	s0, 76(sp)                      # 4-byte Folded Spill
	addi	s0, a1, 769
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	addi	s0, a1, 897
	sw	s0, 68(sp)                      # 4-byte Folded Spill
	addi	s0, a1, 1025
	sw	s0, 64(sp)                      # 4-byte Folded Spill
	addi	s0, a1, 1153
	sw	s0, 60(sp)                      # 4-byte Folded Spill
	addi	s0, a1, 1281
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1409
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	add	t1, s10, t1
	sw	t1, 12(sp)                      # 4-byte Folded Spill
	and	a3, a5, a3
	sw	a3, 48(sp)                      # 4-byte Folded Spill
	add	t2, t0, t2
	sw	t2, 44(sp)                      # 4-byte Folded Spill
	add	s10, s10, a4
	addi	a1, s10, 16
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	addi	a1, s10, 32
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	addi	a1, s10, 48
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	addi	a1, s10, 64
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	addi	a1, s10, 80
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	addi	a1, s10, 96
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	addi	s1, s10, 112
	slli	s2, a6, 1
	j	.LBB0_6
.LBB0_5:                                # %join_stub36
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	#APP
	csrr	s3, tid
	#NO_APP
	#APP
	csrr	s5, ng
	#NO_APP
	srli	a4, s3, 1
	slli	s6, s3, 2
	andi	t2, s3, 1
	sub	a1, t6, s5
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	sub	a3, a2, s5
	lw	a2, 72(sp)                      # 4-byte Folded Reload
	sub	a2, a2, s5
	andi	s11, s6, 4
	slli	ra, a4, 7
	lw	t1, 48(sp)                      # 4-byte Folded Reload
	add	a4, a4, t1
	addi	s4, t2, 6
	or	s6, ra, s11
	slli	t1, a4, 3
	add	a4, s10, s11
	addi	s7, t1, 16
	add	a4, a4, ra
	addi	s0, s6, 8
	addi	s8, s6, 256
	addi	s6, s6, 264
	flw	fs8, 0(a4)
	add	a4, s10, s0
	flw	fs9, 0(a4)
	add	a4, s10, s8
	flw	fs10, 0(a4)
	add	a4, s10, s6
	flw	fs11, 0(a4)
	or	a4, s7, s4
	slli	a4, a4, 2
	add	a4, t0, a4
	flw	ft7, 0(a4)
	addi	a4, t2, 4
	or	s4, t1, s4
	slli	s4, s4, 2
	add	s4, t0, s4
	flw	ft6, 0(s4)
	or	s4, s7, a4
	slli	s4, s4, 2
	add	s4, t0, s4
	flw	ft5, 0(s4)
	addi	s4, t2, 2
	or	a4, t1, a4
	slli	a4, a4, 2
	add	a4, t0, a4
	flw	ft4, 0(a4)
	or	a4, s7, s4
	slli	a4, a4, 2
	add	a4, t0, a4
	flw	ft3, 0(a4)
	lw	a4, 68(sp)                      # 4-byte Folded Reload
	sub	a4, a4, s5
	or	s4, t1, s4
	or	t1, t1, t2
	slli	s4, s4, 2
	or	s7, s7, t2
	slli	t1, t1, 2
	add	s4, t0, s4
	slli	s7, s7, 2
	add	t1, t0, t1
	add	s7, t0, s7
	flw	ft2, 0(s4)
	flw	ft1, 0(s7)
	flw	ft0, 0(t1)
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	add	t1, s4, s11
	add	t1, t1, ra
	add	s9, s4, s0
	add	s7, s4, s8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fs8, 0(t1)
	add	a1, s4, s6
	flw	fs9, 0(s9)
	flw	fs10, 0(s7)
	flw	fs11, 0(a1)
	lw	s9, 36(sp)                      # 4-byte Folded Reload
	add	a1, s9, s11
	add	t1, a1, ra
	add	s4, s9, s0
	add	s7, s9, s8
	mv	a1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fs8, 0(t1)
	add	a1, s9, s6
	flw	fs9, 0(s4)
	flw	fs10, 0(s7)
	flw	fs11, 0(a1)
	lw	s7, 32(sp)                      # 4-byte Folded Reload
	add	a1, s7, s11
	add	a3, a1, ra
	add	t1, s7, s0
	add	s4, s7, s8
	mv	a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, s7, s6
	flw	fs9, 0(t1)
	flw	fs10, 0(s4)
	flw	fs11, 0(a1)
	lw	s4, 28(sp)                      # 4-byte Folded Reload
	add	a1, s4, s11
	add	a2, a1, ra
	add	a3, s4, s0
	add	t1, s4, s8
	mv	a1, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, s4, s6
	flw	fs9, 0(a3)
	flw	fs10, 0(t1)
	flw	fs11, 0(a1)
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s5
	lw	a4, 24(sp)                      # 4-byte Folded Reload
	add	a2, a4, s11
	add	a2, a2, ra
	add	a3, a4, s0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, a4, s8
	flw	fs9, 0(a3)
	add	a2, a4, s6
	flw	fs10, 0(a1)
	flw	fs11, 0(a2)
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s5
	lw	a3, 20(sp)                      # 4-byte Folded Reload
	add	a2, a3, s11
	add	a2, a2, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, a3, s0
	flw	fs9, 0(a1)
	add	a1, a3, s8
	flw	fs10, 0(a1)
	add	a1, a3, s6
	flw	fs11, 0(a1)
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s5
	add	s11, s1, s11
	add	s11, s11, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	flw	fs8, 0(s11)
	add	s9, s1, s0
	flw	fs9, 0(s9)
	add	s8, s1, s8
	flw	fs10, 0(s8)
	add	s6, s1, s6
	flw	fs11, 0(s6)
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s5
	slli	s3, s3, 4
	andi	a2, s3, -32
	slli	t2, t2, 2
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	add	a2, a3, a2
	add	a2, a2, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, t4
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
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	lw	a2, 32(a0)
	addi	a1, a2, 63
	srai	a3, a1, 31
	srli	a3, a3, 26
	add	a1, a1, a3
	addi	t5, t5, 1
	srai	a1, a1, 6
	bge	t5, a1, .LBB0_16
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_14 Depth 2
	sltiu	a4, a5, 1024
	vx_split_n	a3, a4
	slli	a1, t5, 6
	beqz	a4, .LBB0_11
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	s3, 3286
	#NO_APP
	lw	a4, 24(a0)
	csrr	t1, tmask
	slli	s3, s3, 4
	lw	s4, 12(sp)                      # 4-byte Folded Reload
	mv	s5, a5
	j	.LBB0_9
.LBB0_8:                                # %join_stub37
                                        #   in Loop: Header=BB0_9 Depth=2
	vx_join	s7
	sh	s6, 0(s4)
	add	s5, s5, a6
	add	s4, s4, s2
	sltiu	s6, s5, 1024
	xori	s6, s6, 1
	vx_pred_n	s6, t1
	bnez	s6, .LBB0_11
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s6, 0
	srli	s7, s5, 6
	andi	s8, s5, 63
	or	s9, s7, s3
	or	s8, s8, a1
	slt	s7, s9, a4
	slt	s11, s8, a2
	and	s11, s7, s11
	vx_split_n	s7, s11
	beqz	s11, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=2
	lw	s6, 0(a0)
	mul	s9, s9, a2
	slli	s9, s9, 1
	add	s6, s6, s9
	slli	s8, s8, 1
	add	s6, s6, s8
	lh	s6, 0(s6)
	j	.LBB0_8
.LBB0_11:                               # %join_stub38
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a3
	#APP
	.insn r 11, 4, 0, zero, t3, t4
	#NO_APP
	sltiu	a3, a5, 512
	vx_split_n	a2, a3
	beqz	a3, .LBB0_5
# %bb.12:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a3, 28(a0)
	lw	a4, 32(a0)
	slli	t1, t1, 3
	csrr	s3, tmask
	lw	s4, 16(sp)                      # 4-byte Folded Reload
	mv	s5, a5
	j	.LBB0_14
.LBB0_13:                               # %join_stub35
                                        #   in Loop: Header=BB0_14 Depth=2
	vx_join	s9
	andi	t2, s7, 60
	andi	s7, s7, 3
	srli	s8, s8, 1
	or	t2, t2, s8
	andi	s8, s4, 4
	add	s5, s5, a6
	add	s4, s4, a7
	or	s7, s8, s7
	sltiu	s8, s5, 512
	slli	t2, t2, 3
	xori	s8, s8, 1
	or	t2, t2, s7
	slli	t2, t2, 1
	add	t2, t6, t2
	sh	s6, 0(t2)
	vx_pred_n	s8, s3
	bnez	s8, .LBB0_5
.LBB0_14:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s6, 0
	srli	s7, s5, 3
	andi	s8, s5, 7
	or	ra, s7, a1
	or	s11, s8, t1
	slt	t2, ra, a4
	slt	s9, s11, a3
	and	t2, t2, s9
	vx_split_n	s9, t2
	beqz	t2, .LBB0_13
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=2
	lw	t2, 8(a0)
	mul	s6, ra, a3
	slli	s6, s6, 1
	add	t2, t2, s6
	slli	s11, s11, 1
	add	t2, t2, s11
	lh	s6, 0(t2)
	j	.LBB0_13
.LBB0_16:                               # %.loopexit16.loopexit
	lw	t2, 8(sp)                       # 4-byte Folded Reload
.LBB0_17:                               # %.loopexit16
	vx_split_n	a1, t2
	beqz	t2, .LBB0_22
# %bb.18:
	#APP
	csrr	a4, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	lw	t2, 16(sp)                      # 4-byte Folded Reload
	add	t0, t0, t2
	slli	a4, a4, 4
	slli	t1, t1, 3
	csrr	t2, tmask
	j	.LBB0_20
.LBB0_19:                               # %join_stub
                                        #   in Loop: Header=BB0_20 Depth=1
	vx_join	t4
	add	a5, a5, a6
	add	t0, t0, a7
	sltiu	t3, a5, 128
	xori	t3, t3, 1
	vx_pred_n	t3, t2
	bnez	t3, .LBB0_22
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	srli	t3, a5, 3
	andi	t4, a5, 7
	or	t5, t3, a4
	or	t3, t4, t1
	slt	t4, t5, a2
	slt	t6, t3, a3
	and	t6, t4, t6
	vx_split_n	t4, t6
	beqz	t6, .LBB0_19
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=1
	lw	t6, 16(a0)
	flw	fa5, 0(t0)
	mul	t5, t5, a3
	slli	t5, t5, 2
	add	t5, t6, t5
	slli	t3, t3, 2
	add	t3, t5, t3
	fsw	fa5, 0(t3)
	j	.LBB0_19
.LBB0_22:                               # %join_stub34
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
