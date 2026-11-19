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
	sw	a0, 140(sp)
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	t5, 16(a0)
	lw	t6, 24(a0)
	lw	s3, 28(a0)
	lw	a0, 32(a0)
	sw	a1, 136(sp)
	sw	a2, 132(sp)
	sw	t5, 128(sp)
	sw	t6, 124(sp)
	sw	s3, 120(sp)
	sw	a0, 116(sp)
	#APP
	csrr	t2, 3286
	#NO_APP
	sw	t2, 112(sp)
	#APP
	csrr	t4, 3287
	#NO_APP
	sw	t4, 108(sp)
	#APP
	csrr	a6, 3283
	#NO_APP
	#APP
	csrr	a7, 3289
	#NO_APP
	#APP
	csrr	t3, 3295
	#NO_APP
	sltiu	s2, a6, 128
	slli	s0, a6, 2
	vx_split_n	a1, s2
	slli	t0, a7, 2
	beqz	s2, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	add	a2, t3, s0
	csrr	a3, tmask
	mv	a4, a6
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	a4, a4, a7
	add	a2, a2, t0
	sltiu	t1, a4, 128
	vx_pred	t1, a3
	bnez	t1, .LBB0_2
.LBB0_3:                                # %join_stub29
	vx_join	a1
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	s1, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, s1
	#NO_APP
	addi	a2, a0, 63
	li	a0, 63
	bge	a0, a2, .LBB0_13
# %bb.4:
	addi	s4, a5, 256
	#APP
	csrr	a1, 3281
	#NO_APP
	srai	a0, a2, 31
	srli	a0, a0, 26
	add	a2, a2, a0
	addi	s5, t3, 512
	sw	a1, 60(sp)                      # 4-byte Folded Spill
	sw	t5, 36(sp)                      # 4-byte Folded Spill
	sw	t6, 32(sp)                      # 4-byte Folded Spill
	sw	t2, 28(sp)                      # 4-byte Folded Spill
	sw	t4, 24(sp)                      # 4-byte Folded Spill
	sw	s0, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	t0, 8(sp)                       # 4-byte Folded Spill
	sw	a7, 4(sp)                       # 4-byte Folded Spill
	beqz	a1, .LBB0_6
# %bb.5:                                # %._crit_edge
	slli	t2, t2, 4
	sw	t2, 56(sp)                      # 4-byte Folded Spill
	slli	a0, s4, 4
	slli	t4, t4, 3
	sw	t4, 48(sp)                      # 4-byte Folded Spill
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_6:
	li	a0, 0
	mv	t6, s5
	lui	a1, 524288
	slli	t2, t2, 4
	slli	a3, s4, 4
	addi	a1, a1, 2
	#APP
	.insn r 11, 6, 0, a1, s4, a1
	#NO_APP
	sw	t2, 56(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a3, a0, t2
	#NO_APP
	li	a1, 9
	slli	t4, t4, 3
	slli	a1, a1, 9
	sw	a3, 52(sp)                      # 4-byte Folded Spill
	addi	a3, a3, 1
	add	a1, t3, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	sw	t4, 48(sp)                      # 4-byte Folded Spill
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a3, t4, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_7:
	li	a0, 0
	srai	t0, a2, 6
	li	a1, 9
	lui	a2, 131072
	srli	a3, a6, 2
	li	s9, 64
	lui	a4, 524288
	slli	a1, a1, 9
	addi	a2, a2, -4
	slli	t1, a3, 8
	slli	a3, a3, 7
	addi	a4, a4, 2
	sw	a4, 40(sp)                      # 4-byte Folded Spill
	add	a1, t3, a1
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	and	a1, a6, a2
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	add	a3, t3, a3
	sw	a3, 96(sp)                      # 4-byte Folded Spill
	addi	a1, t1, 8
	addi	a2, t1, 16
	addi	a3, t1, 24
	addi	a4, t1, 32
	addi	t2, t1, 40
	addi	t4, t1, 48
	addi	t6, t1, 56
	slli	t1, t1, 1
	sw	t1, 92(sp)                      # 4-byte Folded Spill
	slli	a1, a1, 1
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	slli	a2, a2, 1
	sw	a2, 84(sp)                      # 4-byte Folded Spill
	slli	a3, a3, 1
	sw	a3, 80(sp)                      # 4-byte Folded Spill
	slli	a4, a4, 1
	sw	a4, 76(sp)                      # 4-byte Folded Spill
	slli	t2, t2, 1
	sw	t2, 72(sp)                      # 4-byte Folded Spill
	slli	t4, t4, 1
	sw	t4, 68(sp)                      # 4-byte Folded Spill
	slli	t6, t6, 1
	sw	t6, 64(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_8:                                #   in Loop: Header=BB0_9 Depth=1
	#APP
	csrr	t6, tid
	#NO_APP
	andi	a0, a0, 1
	slli	a1, a0, 10
	slli	a0, a0, 11
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	mv	t0, s5
	add	s5, s5, a0
	lw	a2, 92(sp)                      # 4-byte Folded Reload
	add	a2, s5, a2
	lw	t2, 88(sp)                      # 4-byte Folded Reload
	add	t2, s5, t2
	lw	s0, 84(sp)                      # 4-byte Folded Reload
	add	s0, s5, s0
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	add	a0, s5, a0
	lw	s7, 76(sp)                      # 4-byte Folded Reload
	add	s7, s5, s7
	mv	s1, s4
	srli	s4, t6, 1
	andi	a3, t6, 1
	lw	a4, 100(sp)                     # 4-byte Folded Reload
	add	a4, s4, a4
	addi	t4, a3, 2
	addi	s6, a3, 4
	addi	s10, a3, 6
	slli	a4, a4, 3
	or	t1, a4, a3
	addi	ra, a4, 16
	or	t5, a4, t4
	slli	t1, t1, 2
	add	t1, t3, t1
	flw	ft0, 0(t1)
	or	s2, a4, s6
	or	t1, a4, s10
	or	t4, ra, t4
	or	s11, ra, s6
	or	a4, ra, s10
	or	s6, ra, a3
	slli	s6, s6, 2
	add	s6, t3, s6
	flw	ft1, 0(s6)
	lw	s10, 72(sp)                     # 4-byte Folded Reload
	add	s10, s5, s10
	slli	t5, t5, 2
	add	t5, t3, t5
	flw	ft2, 0(t5)
	slli	t5, t6, 2
	andi	s6, t5, 4
	slli	s4, s4, 7
	slli	t4, t4, 2
	add	t4, t3, t4
	flw	ft3, 0(t4)
	or	t4, s4, s6
	slli	s2, s2, 2
	add	s2, t3, s2
	flw	ft4, 0(s2)
	add	t5, a2, s6
	add	t5, t5, s4
	slli	s11, s11, 2
	add	s11, t3, s11
	flw	ft5, 0(s11)
	addi	ra, t4, 8
	slli	t1, t1, 2
	add	t1, t3, t1
	flw	ft6, 0(t1)
	addi	t1, t4, 256
	addi	t4, t4, 264
	slli	a4, a4, 2
	add	a4, t3, a4
	flw	ft7, 0(a4)
	#APP
	csrr	a4, ng
	#NO_APP
	flw	fs8, 0(t5)
	add	t5, a2, ra
	flw	fs9, 0(t5)
	add	t5, a2, t1
	add	a2, a2, t4
	flw	fs10, 0(t5)
	flw	fs11, 0(a2)
	add	a2, t2, s6
	add	t5, a2, s4
	sub	a2, a1, a4
	add	a4, t2, ra
	mv	a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t5)
	add	a1, t2, t1
	add	t2, t2, t4
	flw	fs9, 0(a4)
	flw	fs10, 0(a1)
	flw	fs11, 0(t2)
	add	a1, s0, s6
	add	a4, a1, s4
	addi	a1, a2, 128
	add	t2, s0, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, s0, t1
	add	s0, s0, t4
	flw	fs9, 0(t2)
	flw	fs10, 0(a1)
	flw	fs11, 0(s0)
	add	a1, a0, s6
	add	a4, a1, s4
	addi	a1, a2, 256
	add	t2, a0, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, a0, t1
	add	a0, a0, t4
	flw	fs9, 0(t2)
	flw	fs10, 0(a1)
	flw	fs11, 0(a0)
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	add	a0, s5, a0
	add	a4, s7, s6
	addi	a1, a2, 384
	add	a4, a4, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, s7, ra
	flw	fs9, 0(a1)
	add	a1, s7, t1
	add	s7, s7, t4
	flw	fs10, 0(a1)
	flw	fs11, 0(s7)
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	add	s5, s5, a1
	add	a4, s10, s6
	addi	a1, a2, 512
	add	a4, a4, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, s10, ra
	flw	fs9, 0(a1)
	add	a1, s10, t1
	flw	fs10, 0(a1)
	add	a1, a0, s6
	add	s10, s10, t4
	flw	fs11, 0(s10)
	add	s6, s5, s6
	add	a4, a1, s4
	addi	a1, a2, 640
	add	s4, s6, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, a0, ra
	flw	fs9, 0(a1)
	add	a1, a0, t1
	flw	fs10, 0(a1)
	add	a0, a0, t4
	flw	fs11, 0(a0)
	add	ra, s5, ra
	add	t1, s5, t1
	addi	a1, a2, 768
	add	t4, s5, t4
	mv	s5, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s4)
	mv	s4, s1
	flw	fs9, 0(ra)
	flw	fs10, 0(t1)
	flw	fs11, 0(t4)
	slli	t6, t6, 4
	andi	a0, t6, -32
	slli	a3, a3, 2
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	addi	a1, a2, 896
	add	a0, a0, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	mv	s1, s8
	#APP
	.insn r 11, 4, 0, zero, a5, s8
	#NO_APP
	addi	s9, s9, 64
	mv	a0, s3
	mv	t0, a7
	beq	a7, s3, .LBB0_12
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	mv	s8, s1
	#APP
	.insn r 11, 4, 0, zero, s4, s1
	#NO_APP
	addi	s3, a0, 1
	mv	a7, t0
	bge	s3, t0, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	bnez	a1, .LBB0_8
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	andi	a1, s3, 1
	slli	t6, a1, 11
	add	t6, s5, t6
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a2, s4, a2
	#NO_APP
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	lw	a3, 52(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, s9, a2
	#NO_APP
	slli	a1, a1, 10
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a2, a1, s9
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_8
.LBB0_12:                               # %.loopexit14.loopexit
	lw	t5, 36(sp)                      # 4-byte Folded Reload
	lw	t6, 32(sp)                      # 4-byte Folded Reload
	lw	t2, 28(sp)                      # 4-byte Folded Reload
	lw	t4, 24(sp)                      # 4-byte Folded Reload
	lw	s0, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	t0, 8(sp)                       # 4-byte Folded Reload
	lw	a7, 4(sp)                       # 4-byte Folded Reload
.LBB0_13:                               # %.loopexit14
	vx_split_n	a0, s2
	beqz	s2, .LBB0_18
# %bb.14:
	slli	a1, t2, 4
	slli	a2, t4, 3
	add	t3, t3, s0
	csrr	a3, tmask
	j	.LBB0_16
.LBB0_15:                               # %join_stub
                                        #   in Loop: Header=BB0_16 Depth=1
	vx_join	t1
	add	a6, a6, a7
	add	t3, t3, t0
	sltiu	a4, a6, 128
	xori	a4, a4, 1
	vx_pred_n	a4, a3
	bnez	a4, .LBB0_18
.LBB0_16:                               # =>This Inner Loop Header: Depth=1
	srli	a4, a6, 3
	andi	t1, a6, 7
	or	t2, a4, a1
	or	a4, t1, a2
	slt	t1, t2, t6
	slt	t4, a4, s3
	and	t4, t1, t4
	vx_split_n	t1, t4
	beqz	t4, .LBB0_15
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=1
	mul	t2, t2, s3
	flw	fa5, 0(t3)
	slli	t2, t2, 2
	add	t2, t5, t2
	slli	a4, a4, 2
	add	a4, t2, a4
	fsw	fa5, 0(a4)
	j	.LBB0_15
.LBB0_18:                               # %join_stub28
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
