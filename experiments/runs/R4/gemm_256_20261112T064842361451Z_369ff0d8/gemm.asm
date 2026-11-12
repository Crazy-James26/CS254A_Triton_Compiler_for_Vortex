	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -192
	sw	ra, 188(sp)                     # 4-byte Folded Spill
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	sw	a0, 124(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	t4, 3289
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	sltiu	t0, a4, 128
	slli	a6, a4, 2
	vx_split_n	a0, t0
	slli	t5, t4, 2
	beqz	t0, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	add	a1, a7, a6
	csrr	a2, tmask
	mv	a3, a4
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a1)
	add	a3, a3, t4
	add	a1, a1, t5
	sltiu	a5, a3, 128
	vx_pred	a5, a2
	bnez	a5, .LBB0_2
.LBB0_3:                                # %join_stub16
	vx_join	a0
	#APP
	csrr	t1, 3280
	#NO_APP
	#APP
	csrr	t2, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	lw	a0, 120(sp)                     # 4-byte Folded Reload
	lw	a0, 32(a0)
	addi	a0, a0, 63
	li	a1, 64
	blt	a0, a1, .LBB0_10
# %bb.4:
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	sw	a6, 16(sp)                      # 4-byte Folded Spill
	sw	t5, 20(sp)                      # 4-byte Folded Spill
	sw	t4, 24(sp)                      # 4-byte Folded Spill
	li	t4, 0
	li	t5, 0
	addi	a6, a7, 512
	addi	a3, t1, 256
	#APP
	csrr	a0, 3281
	#NO_APP
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	addi	a0, a7, 2047
	lui	a1, 131072
	srli	a2, a4, 2
	lui	a5, 524288
	sw	a3, 112(sp)                     # 4-byte Folded Spill
	slli	t0, a3, 4
	addi	s4, a0, 513
	addi	a1, a1, -4
	slli	a3, a2, 7
	slli	a2, a2, 9
	addi	t6, a0, 641
	sw	t6, 104(sp)                     # 4-byte Folded Spill
	addi	t6, a0, 769
	sw	t6, 100(sp)                     # 4-byte Folded Spill
	addi	t6, a0, 897
	sw	t6, 96(sp)                      # 4-byte Folded Spill
	addi	t6, a0, 1025
	sw	t6, 92(sp)                      # 4-byte Folded Spill
	addi	t6, a0, 1153
	sw	t6, 88(sp)                      # 4-byte Folded Spill
	addi	t6, a0, 1281
	sw	t6, 84(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1409
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	sw	t0, 36(sp)                      # 4-byte Folded Spill
	addi	t0, t0, 1
	sw	t0, 32(sp)                      # 4-byte Folded Spill
	and	a1, a4, a1
	sw	a1, 76(sp)                      # 4-byte Folded Spill
	add	a3, a7, a3
	sw	a3, 72(sp)                      # 4-byte Folded Spill
	sw	a6, 40(sp)                      # 4-byte Folded Spill
	add	a2, a6, a2
	addi	a0, a2, 16
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 32
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 48
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 64
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 80
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 96
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 112
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	addi	a5, a5, 1
	sw	a5, 28(sp)                      # 4-byte Folded Spill
	sw	t1, 116(sp)                     # 4-byte Folded Spill
	lw	a6, 64(sp)                      # 4-byte Folded Reload
	lw	s1, 60(sp)                      # 4-byte Folded Reload
	lw	s3, 56(sp)                      # 4-byte Folded Reload
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_7 Depth=1
	lw	a3, 112(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a3, t2
	#NO_APP
.LBB0_6:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a3, t2
	#NO_APP
	#APP
	csrr	t6, tid
	#NO_APP
	srli	s6, t6, 1
	andi	s5, t6, 1
	slli	a1, t6, 2
	lw	t3, 76(sp)                      # 4-byte Folded Reload
	add	t3, s6, t3
	addi	a5, s5, 2
	addi	t0, s5, 4
	addi	s2, s5, 6
	andi	s7, a1, 4
	slli	s6, s6, 7
	slli	t3, t3, 3
	or	a1, s6, s7
	add	s8, a2, s7
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	add	t1, a0, s7
	add	s10, a6, s7
	or	s0, t3, s5
	addi	ra, t3, 16
	mv	a3, t2
	or	t2, t3, a5
	slli	s0, s0, 2
	add	s0, a7, s0
	flw	ft0, 0(s0)
	or	s11, t3, t0
	or	s0, t3, s2
	or	s9, ra, a5
	or	t3, ra, t0
	or	a5, ra, s2
	or	t0, ra, s5
	slli	t0, t0, 2
	add	t0, a7, t0
	flw	ft1, 0(t0)
	add	t0, s1, s7
	slli	t2, t2, 2
	add	t2, a7, t2
	flw	ft2, 0(t2)
	add	s2, s3, s7
	add	t2, s8, s6
	slli	s9, s9, 2
	add	s9, a7, s9
	flw	ft3, 0(s9)
	addi	s9, a1, 8
	slli	s11, s11, 2
	add	s11, a7, s11
	flw	ft4, 0(s11)
	addi	ra, a1, 256
	addi	s11, a1, 264
	slli	s0, s0, 2
	slli	t3, t3, 2
	add	t3, a7, t3
	flw	ft5, 0(t3)
	add	a1, a2, s9
	add	s0, a7, s0
	flw	ft6, 0(s0)
	add	t3, a2, ra
	slli	a5, a5, 2
	add	a5, a7, a5
	flw	ft7, 0(a5)
	#APP
	csrr	s8, ng
	#NO_APP
	flw	fs8, 0(t2)
	add	a5, a2, s11
	flw	fs9, 0(a1)
	flw	fs10, 0(t3)
	flw	fs11, 0(a5)
	add	t1, t1, s6
	add	a5, a0, s9
	sub	a1, s4, s8
	add	t2, a0, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t1)
	add	a1, a0, s11
	flw	fs9, 0(a5)
	flw	fs10, 0(t2)
	mv	t2, a3
	flw	fs11, 0(a1)
	add	s10, s10, s6
	add	a5, a6, s9
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s8
	add	t1, a6, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s10)
	add	a1, a6, s11
	flw	fs9, 0(a5)
	flw	fs10, 0(t1)
	flw	fs11, 0(a1)
	add	t0, t0, s6
	add	a5, s1, s9
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s8
	add	t1, s1, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t0)
	add	a1, s1, s11
	flw	fs9, 0(a5)
	flw	fs10, 0(t1)
	flw	fs11, 0(a1)
	add	s2, s2, s6
	add	a5, s3, s9
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s8
	add	t0, s3, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s2)
	add	a1, s3, s11
	flw	fs9, 0(a5)
	flw	fs10, 0(t0)
	flw	fs11, 0(a1)
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	add	a1, a0, s7
	add	a5, a1, s6
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s8
	add	t0, a0, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a5)
	add	a1, a0, ra
	flw	fs9, 0(t0)
	add	a5, a0, s11
	flw	fs10, 0(a1)
	flw	fs11, 0(a5)
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	add	a5, a0, s7
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s8
	add	a5, a5, s6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a5)
	add	a1, a0, s9
	flw	fs9, 0(a1)
	add	a1, a0, ra
	flw	fs10, 0(a1)
	add	a1, a0, s11
	flw	fs11, 0(a1)
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	add	s7, a0, s7
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s8
	add	s6, s7, s6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s6)
	add	s9, a0, s9
	flw	fs9, 0(s9)
	add	ra, a0, ra
	flw	fs10, 0(ra)
	add	s11, a0, s11
	flw	fs11, 0(s11)
	slli	t6, t6, 4
	andi	a1, t6, -32
	slli	s5, s5, 2
	lw	a5, 72(sp)                      # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s8
	add	a5, a5, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	fsw	ft0, 0(a5)
	fsw	ft2, 8(a5)
	fsw	ft4, 16(a5)
	fsw	ft6, 24(a5)
	fsw	ft1, 64(a5)
	fsw	ft3, 72(a5)
	fsw	ft5, 80(a5)
	fsw	ft7, 88(a5)
	lw	a1, 116(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a3
	#NO_APP
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	lw	a1, 32(a1)
	addi	a1, a1, 63
	srai	a5, a1, 31
	srli	a5, a5, 26
	add	a1, a1, a5
	addi	t5, t5, 1
	srai	a1, a1, 6
	addi	t4, t4, 64
	bge	t5, a1, .LBB0_9
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_5
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	lw	a3, 112(sp)                     # 4-byte Folded Reload
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a3, a0
	#NO_APP
	#APP
	csrr	a1, 3286
	#NO_APP
	slli	a1, a1, 4
	lw	t6, 40(sp)                      # 4-byte Folded Reload
	lw	a5, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a5, t4, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, t2
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, a3, a0
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a1, a1, 3
	mv	t6, s4
	lw	a5, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a5, a1, t4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_6
.LBB0_9:                                # %.loopexit6.loopexit
	lw	t4, 24(sp)                      # 4-byte Folded Reload
	lw	t5, 20(sp)                      # 4-byte Folded Reload
	lw	a6, 16(sp)                      # 4-byte Folded Reload
	lw	t0, 12(sp)                      # 4-byte Folded Reload
.LBB0_10:                               # %.loopexit6
	vx_split_n	a0, t0
	beqz	t0, .LBB0_15
# %bb.11:
	#APP
	csrr	a3, 3286
	#NO_APP
	#APP
	csrr	a5, 3287
	#NO_APP
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	lw	a1, 24(a2)
	lw	a2, 28(a2)
	add	a7, a7, a6
	slli	a3, a3, 4
	slli	a5, a5, 3
	csrr	a6, tmask
	j	.LBB0_13
.LBB0_12:                               # %join_stub
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	t1
	add	a4, a4, t4
	add	a7, a7, t5
	sltiu	t0, a4, 128
	xori	t0, t0, 1
	vx_pred_n	t0, a6
	bnez	t0, .LBB0_15
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	srli	t0, a4, 3
	andi	t1, a4, 7
	or	t2, t0, a3
	or	t0, t1, a5
	slt	t1, t2, a1
	slt	t3, t0, a2
	and	t3, t1, t3
	vx_split_n	t1, t3
	beqz	t3, .LBB0_12
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t3, 120(sp)                     # 4-byte Folded Reload
	lw	t3, 16(t3)
	flw	fa5, 0(a7)
	mul	t2, t2, a2
	slli	t2, t2, 2
	add	t2, t3, t2
	slli	t0, t0, 2
	add	t0, t2, t0
	fsw	fa5, 0(t0)
	j	.LBB0_12
.LBB0_15:                               # %join_stub15
	vx_join	a0
	lw	ra, 188(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 192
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
