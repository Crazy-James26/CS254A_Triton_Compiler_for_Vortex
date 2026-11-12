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
	csrr	a7, 3283
	#NO_APP
	#APP
	csrr	t4, 3289
	#NO_APP
	#APP
	csrr	t2, 3295
	#NO_APP
	sltiu	a6, a7, 128
	slli	a5, a7, 2
	vx_split_n	a0, a6
	slli	t6, t4, 2
	beqz	a6, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	add	a1, t2, a5
	csrr	a2, tmask
	mv	a3, a7
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a1)
	add	a3, a3, t4
	add	a1, a1, t6
	sltiu	a4, a3, 128
	vx_pred	a4, a2
	bnez	a4, .LBB0_2
.LBB0_3:                                # %join_stub16
	vx_join	a0
	#APP
	csrr	t5, 3280
	#NO_APP
	#APP
	csrr	s0, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	a0, 32(a0)
	addi	a0, a0, 63
	li	a1, 64
	blt	a0, a1, .LBB0_10
# %bb.4:
	sw	a6, 0(sp)                       # 4-byte Folded Spill
	sw	a5, 4(sp)                       # 4-byte Folded Spill
	sw	t6, 8(sp)                       # 4-byte Folded Spill
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	li	s1, 0
	li	s2, 0
	addi	a5, t2, 512
	addi	a4, t5, 256
	#APP
	csrr	a0, 3281
	#NO_APP
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	addi	a0, t2, 2047
	lui	a1, 131072
	srli	a2, a7, 2
	lui	a3, 524288
	sw	a4, 84(sp)                      # 4-byte Folded Spill
	slli	a6, a4, 4
	addi	a4, a0, 513
	sw	a4, 76(sp)                      # 4-byte Folded Spill
	addi	a1, a1, -4
	slli	a4, a2, 7
	slli	a2, a2, 9
	addi	t0, a0, 641
	sw	t0, 72(sp)                      # 4-byte Folded Spill
	addi	t0, a0, 769
	sw	t0, 68(sp)                      # 4-byte Folded Spill
	addi	t0, a0, 897
	sw	t0, 64(sp)                      # 4-byte Folded Spill
	addi	t0, a0, 1025
	sw	t0, 60(sp)                      # 4-byte Folded Spill
	addi	t0, a0, 1153
	sw	t0, 56(sp)                      # 4-byte Folded Spill
	addi	t0, a0, 1281
	sw	t0, 52(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1409
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	sw	a6, 24(sp)                      # 4-byte Folded Spill
	addi	a6, a6, 1
	sw	a6, 20(sp)                      # 4-byte Folded Spill
	and	a0, a7, a1
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	add	a4, t2, a4
	sw	a4, 40(sp)                      # 4-byte Folded Spill
	sw	a5, 28(sp)                      # 4-byte Folded Spill
	add	a2, a5, a2
	addi	a0, a2, 16
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 32
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	addi	s6, a2, 48
	addi	s7, a2, 64
	addi	s8, a2, 80
	addi	s9, a2, 96
	addi	s10, a2, 112
	addi	a3, a3, 1
	sw	a3, 16(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_7 Depth=1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, s0
	#NO_APP
	lw	a4, 76(sp)                      # 4-byte Folded Reload
.LBB0_6:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a1, s0
	#NO_APP
	#APP
	csrr	t6, tid
	#NO_APP
	#APP
	csrr	ra, ng
	#NO_APP
	srli	a3, t6, 1
	slli	a0, t6, 2
	andi	s4, t6, 1
	sub	a1, a4, ra
	lw	a4, 72(sp)                      # 4-byte Folded Reload
	sub	a5, a4, ra
	lw	a4, 68(sp)                      # 4-byte Folded Reload
	sub	a4, a4, ra
	andi	t1, a0, 4
	slli	s5, a3, 7
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	add	a3, a3, a0
	addi	a6, s4, 6
	or	t4, s5, t1
	slli	t0, a3, 3
	add	a3, a2, t1
	addi	s3, t0, 16
	add	a0, a3, s5
	addi	a3, t4, 8
	addi	t3, t4, 256
	addi	t4, t4, 264
	flw	fs8, 0(a0)
	add	a0, a2, a3
	flw	fs9, 0(a0)
	add	a0, a2, t3
	flw	fs10, 0(a0)
	add	a0, a2, t4
	flw	fs11, 0(a0)
	or	a0, s3, a6
	slli	a0, a0, 2
	add	a0, t2, a0
	flw	ft7, 0(a0)
	addi	a0, s4, 4
	or	a6, t0, a6
	slli	a6, a6, 2
	add	a6, t2, a6
	flw	ft6, 0(a6)
	or	a6, s3, a0
	slli	a6, a6, 2
	add	a6, t2, a6
	flw	ft5, 0(a6)
	addi	s11, s4, 2
	or	a0, t0, a0
	slli	a0, a0, 2
	add	a0, t2, a0
	flw	ft4, 0(a0)
	or	a0, s3, s11
	slli	a0, a0, 2
	add	a0, t2, a0
	flw	ft3, 0(a0)
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	sub	a6, a0, ra
	or	a0, t0, s11
	or	t0, t0, s4
	slli	a0, a0, 2
	or	s3, s3, s4
	slli	t0, t0, 2
	add	a0, t2, a0
	slli	s3, s3, 2
	add	t0, t2, t0
	add	s3, t2, s3
	flw	ft2, 0(a0)
	flw	ft1, 0(s3)
	flw	ft0, 0(t0)
	lw	s11, 36(sp)                     # 4-byte Folded Reload
	add	a0, s11, t1
	add	a0, a0, s5
	add	t0, s11, a3
	add	s3, s11, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(a0)
	add	a0, s11, t4
	flw	fs9, 0(t0)
	flw	fs10, 0(s3)
	flw	fs11, 0(a0)
	lw	s11, 32(sp)                     # 4-byte Folded Reload
	add	a0, s11, t1
	add	a0, a0, s5
	add	t0, s11, a3
	add	s3, s11, t3
	mv	a1, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(a0)
	add	a0, s11, t4
	flw	fs9, 0(t0)
	flw	fs10, 0(s3)
	flw	fs11, 0(a0)
	add	a0, s6, t1
	add	a0, a0, s5
	add	a5, s6, a3
	add	t0, s6, t3
	mv	a1, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(a0)
	add	a0, s6, t4
	flw	fs9, 0(a5)
	flw	fs10, 0(t0)
	flw	fs11, 0(a0)
	add	a0, s7, t1
	add	a0, a0, s5
	add	a4, s7, a3
	add	a5, s7, t3
	mv	a1, a6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(a0)
	add	a0, s7, t4
	flw	fs9, 0(a4)
	flw	fs10, 0(a5)
	flw	fs11, 0(a0)
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	sub	a1, a0, ra
	add	a0, s8, t1
	add	a0, a0, s5
	add	a4, s8, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(a0)
	add	a0, s8, t3
	flw	fs9, 0(a4)
	add	a1, s8, t4
	flw	fs10, 0(a0)
	flw	fs11, 0(a1)
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	sub	a1, a0, ra
	add	a0, s9, t1
	add	a0, a0, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(a0)
	add	a0, s9, a3
	flw	fs9, 0(a0)
	add	a0, s9, t3
	flw	fs10, 0(a0)
	add	a0, s9, t4
	flw	fs11, 0(a0)
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	sub	a1, a0, ra
	add	t1, s10, t1
	add	t1, t1, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(t1)
	add	a3, s10, a3
	flw	fs9, 0(a3)
	add	t3, s10, t3
	flw	fs10, 0(t3)
	add	t4, s10, t4
	flw	fs11, 0(t4)
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	sub	a1, a0, ra
	slli	t6, t6, 4
	andi	a0, t6, -32
	slli	s4, s4, 2
	lw	a3, 40(sp)                      # 4-byte Folded Reload
	add	a0, a3, a0
	add	a0, a0, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	a0, 32(a0)
	addi	a0, a0, 63
	srai	a1, a0, 31
	srli	a1, a1, 26
	add	a0, a0, a1
	addi	s2, s2, 1
	srai	a0, a0, 6
	addi	s1, s1, 64
	bge	s2, a0, .LBB0_9
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_5
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	lw	a4, 16(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, a1, a4
	#NO_APP
	#APP
	csrr	a0, 3286
	#NO_APP
	slli	a0, a0, 4
	lw	t6, 28(sp)                      # 4-byte Folded Reload
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, s1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a1, s0
	#NO_APP
	#APP
	.insn r 11, 6, 0, a0, a1, a4
	#NO_APP
	#APP
	csrr	a0, 3287
	#NO_APP
	slli	a0, a0, 3
	lw	a4, 76(sp)                      # 4-byte Folded Reload
	mv	t6, a4
	lw	a3, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a0, s1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_6
.LBB0_9:                                # %.loopexit6.loopexit
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	t6, 8(sp)                       # 4-byte Folded Reload
	lw	a5, 4(sp)                       # 4-byte Folded Reload
	lw	a6, 0(sp)                       # 4-byte Folded Reload
.LBB0_10:                               # %.loopexit6
	vx_split_n	a0, a6
	beqz	a6, .LBB0_15
# %bb.11:
	#APP
	csrr	a3, 3286
	#NO_APP
	#APP
	csrr	a4, 3287
	#NO_APP
	lw	a2, 88(sp)                      # 4-byte Folded Reload
	lw	a1, 24(a2)
	lw	a2, 28(a2)
	add	t2, t2, a5
	slli	a3, a3, 4
	slli	a4, a4, 3
	csrr	a5, tmask
	j	.LBB0_13
.LBB0_12:                               # %join_stub
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	t0
	add	a7, a7, t4
	add	t2, t2, t6
	sltiu	a6, a7, 128
	xori	a6, a6, 1
	vx_pred_n	a6, a5
	bnez	a6, .LBB0_15
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	srli	a6, a7, 3
	andi	t0, a7, 7
	or	t1, a6, a3
	or	a6, t0, a4
	slt	t0, t1, a1
	slt	t3, a6, a2
	and	t3, t0, t3
	vx_split_n	t0, t3
	beqz	t3, .LBB0_12
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t3, 88(sp)                      # 4-byte Folded Reload
	lw	t3, 16(t3)
	flw	fa5, 0(t2)
	mul	t1, t1, a2
	slli	t1, t1, 2
	add	t1, t3, t1
	slli	a6, a6, 2
	add	a6, t1, a6
	fsw	fa5, 0(a6)
	j	.LBB0_12
.LBB0_15:                               # %join_stub15
	vx_join	a0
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
