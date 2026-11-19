	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.bounded_gemm,"axR",@progbits
	.globl	bounded_gemm                    # -- Begin function bounded_gemm
	.p2align	2
	.type	bounded_gemm,@function
bounded_gemm:                           # @bounded_gemm
# %bb.0:
	addi	sp, sp, -208
	sw	ra, 204(sp)                     # 4-byte Folded Spill
	sw	a0, 156(sp)
	lw	a1, 0(a0)
	lw	a4, 8(a0)
	lw	t6, 16(a0)
	lw	s0, 24(a0)
	lw	s5, 28(a0)
	lw	a3, 32(a0)
	lw	a2, 36(a0)
	sw	a1, 152(sp)
	sw	a4, 148(sp)
	sw	t6, 144(sp)
	sw	s0, 140(sp)
	sw	s5, 136(sp)
	sw	a3, 132(sp)
	sw	a2, 128(sp)
	#APP
	csrr	a1, 3286
	#NO_APP
	sw	a1, 124(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 120(sp)
	#APP
	csrr	a6, 3283
	#NO_APP
	#APP
	csrr	a7, 3289
	#NO_APP
	#APP
	csrr	t1, 3295
	#NO_APP
	sltiu	s4, a6, 128
	slli	s2, a6, 2
	vx_split_n	a4, s4
	slli	t0, a7, 2
	beqz	s4, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	add	t2, t1, s2
	csrr	t3, tmask
	mv	t4, a6
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(t2)
	add	t4, t4, a7
	add	t2, t2, t0
	sltiu	t5, t4, 128
	vx_pred	t5, t3
	bnez	t5, .LBB0_2
.LBB0_3:                                # %join_stub34
	vx_join	a4
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	s1, 3282
	#NO_APP
	addi	a3, a3, 63
	slli	t3, a1, 4
	srai	a4, a3, 31
	srli	a4, a4, 26
	add	a3, a3, a4
	#APP
	.insn r 11, 4, 0, zero, a5, s1
	#NO_APP
	srai	a3, a3, 6
	slt	a4, a3, a2
	czero.eqz	a3, a3, a4
	czero.nez	a2, a2, a4
	or	s3, a3, a2
	sgtz	a2, s3
	vx_split_n	a3, a2
	slli	t4, a0, 3
	beqz	a2, .LBB0_13
# %bb.4:
	sw	t0, 12(sp)                      # 4-byte Folded Spill
	#APP
	csrr	a2, 3281
	#NO_APP
	addi	t0, a5, 256
	addi	t2, t1, 512
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	sw	t6, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s2, 36(sp)                      # 4-byte Folded Spill
	sw	s4, 32(sp)                      # 4-byte Folded Spill
	sw	t3, 28(sp)                      # 4-byte Folded Spill
	sw	t4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	a3, 16(sp)                      # 4-byte Folded Spill
	sw	a7, 8(sp)                       # 4-byte Folded Spill
	beqz	a2, .LBB0_6
# %bb.5:                                # %._crit_edge
	slli	a0, t0, 4
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	sw	t4, 52(sp)                      # 4-byte Folded Spill
	sw	t3, 60(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_6:
	mv	t6, t2
	lui	a3, 524288
	slli	a7, a1, 4
	slli	a4, t0, 4
	addi	a3, a3, 2
	#APP
	.insn r 11, 6, 0, a1, t0, a3
	#NO_APP
	sw	a7, 60(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a4, a2, a7
	#NO_APP
	li	a1, 9
	slli	a0, a0, 3
	slli	a1, a1, 9
	sw	a4, 64(sp)                      # 4-byte Folded Spill
	addi	a4, a4, 1
	add	a1, t1, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	sw	a4, 56(sp)                      # 4-byte Folded Spill
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, a4, a0, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_7:
	li	a0, 0
	li	a1, 9
	lui	a2, 131072
	srli	a3, a6, 2
	li	s10, 64
	csrr	a4, tmask
	sw	a4, 112(sp)                     # 4-byte Folded Spill
	lui	a4, 524288
	slli	a1, a1, 9
	addi	a2, a2, -4
	slli	a7, a3, 8
	slli	a3, a3, 7
	addi	a4, a4, 2
	sw	a4, 48(sp)                      # 4-byte Folded Spill
	add	a1, t1, a1
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	and	a1, a6, a2
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	add	a3, t1, a3
	sw	a3, 100(sp)                     # 4-byte Folded Spill
	addi	a1, a7, 8
	addi	a2, a7, 16
	addi	a3, a7, 24
	addi	a4, a7, 32
	addi	t3, a7, 40
	addi	t4, a7, 48
	sw	a7, 108(sp)                     # 4-byte Folded Spill
	addi	t5, a7, 56
	slli	a1, a1, 1
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	slli	a2, a2, 1
	sw	a2, 92(sp)                      # 4-byte Folded Spill
	slli	a3, a3, 1
	sw	a3, 88(sp)                      # 4-byte Folded Spill
	slli	a4, a4, 1
	sw	a4, 84(sp)                      # 4-byte Folded Spill
	slli	t3, t3, 1
	sw	t3, 80(sp)                      # 4-byte Folded Spill
	slli	t4, t4, 1
	sw	t4, 76(sp)                      # 4-byte Folded Spill
	slli	t5, t5, 1
	sw	t5, 72(sp)                      # 4-byte Folded Spill
	j	.LBB0_9
.LBB0_8:                                # %join_stub32
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	a2
	#APP
	csrr	t6, tid
	#NO_APP
	andi	a0, a0, 1
	lw	a2, 108(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 1
	slli	a1, a0, 10
	slli	a0, a0, 11
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	add	a1, a3, a1
	add	s4, t2, a0
	add	a2, s4, a2
	lw	s0, 96(sp)                      # 4-byte Folded Reload
	add	s0, s4, s0
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	add	a3, s4, a3
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	add	a0, s4, a0
	lw	s6, 84(sp)                      # 4-byte Folded Reload
	add	s6, s4, s6
	srli	s9, t6, 1
	andi	t5, t6, 1
	lw	a4, 104(sp)                     # 4-byte Folded Reload
	add	a4, s9, a4
	addi	s2, t5, 2
	addi	s7, t5, 4
	addi	s8, t5, 6
	slli	a4, a4, 3
	or	t3, a4, t5
	addi	s11, a4, 16
	or	s5, a4, s2
	slli	t3, t3, 2
	add	t3, t1, t3
	flw	ft0, 0(t3)
	or	ra, a4, s7
	or	t3, a4, s8
	mv	a7, t2
	or	t2, s11, s2
	or	s7, s11, s7
	or	a4, s11, s8
	or	s2, s11, t5
	slli	s2, s2, 2
	add	s2, t1, s2
	flw	ft1, 0(s2)
	lw	s8, 80(sp)                      # 4-byte Folded Reload
	add	s8, s4, s8
	slli	s5, s5, 2
	add	s5, t1, s5
	flw	ft2, 0(s5)
	slli	s2, t6, 2
	andi	s2, s2, 4
	slli	s9, s9, 7
	slli	t2, t2, 2
	add	t2, t1, t2
	flw	ft3, 0(t2)
	or	t2, s9, s2
	slli	ra, ra, 2
	add	ra, t1, ra
	flw	ft4, 0(ra)
	add	s5, a2, s2
	add	s5, s5, s9
	slli	s7, s7, 2
	add	s7, t1, s7
	flw	ft5, 0(s7)
	addi	s11, t2, 8
	slli	t3, t3, 2
	add	t3, t1, t3
	flw	ft6, 0(t3)
	addi	s7, t2, 256
	addi	t3, t2, 264
	slli	a4, a4, 2
	add	a4, t1, a4
	flw	ft7, 0(a4)
	#APP
	csrr	a4, ng
	#NO_APP
	flw	fs8, 0(s5)
	add	t2, a2, s11
	flw	fs9, 0(t2)
	add	t2, a2, s7
	add	a2, a2, t3
	flw	fs10, 0(t2)
	flw	fs11, 0(a2)
	add	a2, s0, s2
	add	t2, a2, s9
	sub	a2, a1, a4
	add	a4, s0, s11
	mv	a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t2)
	add	a1, s0, s7
	add	s0, s0, t3
	flw	fs9, 0(a4)
	flw	fs10, 0(a1)
	flw	fs11, 0(s0)
	add	a1, a3, s2
	add	a4, a1, s9
	addi	a1, a2, 128
	add	t2, a3, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, a3, s7
	add	a3, a3, t3
	flw	fs9, 0(t2)
	mv	t2, a7
	flw	fs10, 0(a1)
	flw	fs11, 0(a3)
	add	a1, a0, s2
	add	a3, a1, s9
	addi	a1, a2, 256
	add	a4, a0, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, a0, s7
	add	a0, a0, t3
	flw	fs9, 0(a4)
	flw	fs10, 0(a1)
	flw	fs11, 0(a0)
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	add	a0, s4, a0
	add	a3, s6, s2
	addi	a1, a2, 384
	add	a3, a3, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, s6, s11
	flw	fs9, 0(a1)
	add	a1, s6, s7
	add	s6, s6, t3
	flw	fs10, 0(a1)
	flw	fs11, 0(s6)
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	add	s4, s4, a1
	add	a3, s8, s2
	addi	a1, a2, 512
	add	a3, a3, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, s8, s11
	flw	fs9, 0(a1)
	add	a1, s8, s7
	flw	fs10, 0(a1)
	add	a1, a0, s2
	add	s8, s8, t3
	flw	fs11, 0(s8)
	add	s2, s4, s2
	add	a3, a1, s9
	addi	a1, a2, 640
	add	s9, s2, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, a0, s11
	flw	fs9, 0(a1)
	add	a1, a0, s7
	flw	fs10, 0(a1)
	add	a0, a0, t3
	flw	fs11, 0(a0)
	add	s11, s4, s11
	add	s7, s4, s7
	addi	a1, a2, 768
	add	t3, s4, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s9)
	flw	fs9, 0(s11)
	flw	fs10, 0(s7)
	flw	fs11, 0(t3)
	slli	t6, t6, 4
	andi	a0, t6, -32
	slli	t5, t5, 2
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	addi	a1, a2, 896
	add	a0, a0, t5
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
	#APP
	.insn r 11, 4, 0, zero, a5, s1
	#NO_APP
	addi	s10, s10, 64
	xor	a0, s3, t4
	seqz	a1, a0
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	vx_pred_n	a1, a0
	mv	a0, t4
	bnez	a1, .LBB0_12
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, s1
	#NO_APP
	addi	t4, a0, 1
	slt	a1, t4, s3
	vx_split_n	a2, a1
	beqz	a1, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	bnez	a1, .LBB0_8
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	andi	a1, t4, 1
	slli	t6, a1, 11
	add	t6, t2, t6
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a3, t0, a3
	#NO_APP
	lw	a3, 64(sp)                      # 4-byte Folded Reload
	lw	a4, 60(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, s10, a4
	#NO_APP
	slli	a1, a1, 10
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	add	a1, a3, a1
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	t6, a1
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	lw	a3, 52(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a1, a3, s10
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_8
.LBB0_12:                               # %.loopexit16.loopexit
	lw	t6, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s2, 36(sp)                      # 4-byte Folded Reload
	lw	s4, 32(sp)                      # 4-byte Folded Reload
	lw	t3, 28(sp)                      # 4-byte Folded Reload
	lw	t4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	lw	t0, 12(sp)                      # 4-byte Folded Reload
	lw	a7, 8(sp)                       # 4-byte Folded Reload
.LBB0_13:                               # %join_stub33
	vx_join	a3
	vx_split_n	a0, s4
	beqz	s4, .LBB0_18
# %bb.14:
	add	t1, t1, s2
	csrr	a1, tmask
	j	.LBB0_16
.LBB0_15:                               # %join_stub
                                        #   in Loop: Header=BB0_16 Depth=1
	vx_join	a3
	add	a6, a6, a7
	add	t1, t1, t0
	sltiu	a2, a6, 128
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_18
.LBB0_16:                               # =>This Inner Loop Header: Depth=1
	srli	a2, a6, 3
	andi	a3, a6, 7
	or	a4, a2, t3
	or	a2, a3, t4
	slt	a3, a4, s0
	slt	t2, a2, s5
	and	t2, a3, t2
	vx_split_n	a3, t2
	beqz	t2, .LBB0_15
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=1
	mul	a4, a4, s5
	flw	fa5, 0(t1)
	slli	a4, a4, 2
	add	a4, t6, a4
	slli	a2, a2, 2
	add	a2, a4, a2
	fsw	fa5, 0(a2)
	j	.LBB0_15
.LBB0_18:                               # %join_stub31
	vx_join	a0
	lw	ra, 204(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 208
	ret
.Lfunc_end0:
	.size	bounded_gemm, .Lfunc_end0-bounded_gemm
                                        # -- End function
	.globl	__vx_kentry_bounded_gemm
	.type	__vx_kentry_bounded_gemm,@function
.set __vx_kentry_bounded_gemm, bounded_gemm
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym bounded_gemm
