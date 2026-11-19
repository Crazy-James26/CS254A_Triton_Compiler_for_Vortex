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
	lw	t0, 16(a0)
	lw	t2, 24(a0)
	lw	t3, 28(a0)
	lw	a0, 32(a0)
	sw	a1, 136(sp)
	sw	a2, 132(sp)
	sw	t0, 128(sp)
	sw	t2, 124(sp)
	sw	t3, 120(sp)
	sw	a0, 116(sp)
	#APP
	csrr	a1, 3286
	#NO_APP
	sw	a1, 112(sp)
	#APP
	csrr	a2, 3287
	#NO_APP
	sw	a2, 108(sp)
	#APP
	csrr	t1, 3283
	#NO_APP
	#APP
	csrr	t4, 3289
	#NO_APP
	#APP
	csrr	s0, 3295
	#NO_APP
	sltiu	s1, t1, 128
	slli	t6, t1, 2
	vx_split_n	a3, s1
	slli	t5, t4, 2
	beqz	s1, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	add	a4, s0, t6
	csrr	a5, tmask
	mv	a6, t1
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	add	a6, a6, t4
	add	a4, a4, t5
	sltiu	a7, a6, 128
	vx_pred	a7, a5
	bnez	a7, .LBB0_2
.LBB0_3:                                # %join_stub24
	vx_join	a3
	#APP
	csrr	s3, 3280
	#NO_APP
	#APP
	csrr	s4, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	addi	a0, a0, 63
	li	a3, 64
	slli	a6, a1, 4
	slli	a7, a2, 3
	blt	a0, a3, .LBB0_10
# %bb.4:
	sw	s1, 0(sp)                       # 4-byte Folded Spill
	sw	t6, 4(sp)                       # 4-byte Folded Spill
	sw	a7, 44(sp)                      # 4-byte Folded Spill
	sw	a6, 48(sp)                      # 4-byte Folded Spill
	sw	t5, 8(sp)                       # 4-byte Folded Spill
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	sw	t2, 20(sp)                      # 4-byte Folded Spill
	sw	t0, 24(sp)                      # 4-byte Folded Spill
	li	s5, 0
	srai	a1, a0, 31
	addi	s7, s0, 512
	addi	a6, s3, 256
	#APP
	csrr	a2, 3281
	#NO_APP
	sw	a2, 100(sp)                     # 4-byte Folded Spill
	addi	a2, s0, 2047
	lui	a3, 131072
	srli	a4, t1, 2
	lui	a5, 524288
	srli	a1, a1, 26
	sw	a6, 104(sp)                     # 4-byte Folded Spill
	slli	a7, a6, 4
	addi	a6, a2, 513
	sw	a6, 96(sp)                      # 4-byte Folded Spill
	addi	a3, a3, -4
	slli	a6, a4, 7
	slli	a4, a4, 9
	addi	t0, a2, 641
	sw	t0, 92(sp)                      # 4-byte Folded Spill
	addi	t0, a2, 769
	sw	t0, 88(sp)                      # 4-byte Folded Spill
	addi	t0, a2, 897
	sw	t0, 84(sp)                      # 4-byte Folded Spill
	addi	t0, a2, 1025
	sw	t0, 80(sp)                      # 4-byte Folded Spill
	addi	t0, a2, 1153
	sw	t0, 76(sp)                      # 4-byte Folded Spill
	addi	t0, a2, 1281
	sw	t0, 72(sp)                      # 4-byte Folded Spill
	addi	a2, a2, 1409
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	add	a0, a0, a1
	sw	a7, 36(sp)                      # 4-byte Folded Spill
	addi	a7, a7, 1
	sw	a7, 32(sp)                      # 4-byte Folded Spill
	and	a1, t1, a3
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	add	a6, s0, a6
	sw	a6, 60(sp)                      # 4-byte Folded Spill
	sw	s7, 40(sp)                      # 4-byte Folded Spill
	add	s7, s7, a4
	srai	s9, a0, 6
	addi	a0, s7, 16
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	addi	a0, s7, 32
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	addi	ra, s7, 48
	addi	s1, s7, 64
	addi	s2, s7, 80
	addi	a0, s7, 96
	addi	s8, s7, 112
	addi	a5, a5, 1
	sw	a5, 28(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_7 Depth=1
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a2, s4
	#NO_APP
	lw	a3, 96(sp)                      # 4-byte Folded Reload
.LBB0_6:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a2, s4
	#NO_APP
	#APP
	csrr	t6, tid
	#NO_APP
	#APP
	csrr	a7, ng
	#NO_APP
	srli	a2, t6, 1
	slli	a5, t6, 2
	andi	s11, t6, 1
	sub	a1, a3, a7
	lw	a3, 92(sp)                      # 4-byte Folded Reload
	sub	a4, a3, a7
	lw	a3, 88(sp)                      # 4-byte Folded Reload
	sub	a3, a3, a7
	andi	t0, a5, 4
	slli	t3, a2, 7
	lw	a5, 64(sp)                      # 4-byte Folded Reload
	add	a2, a2, a5
	addi	a5, s11, 6
	or	t5, t3, t0
	slli	t2, a2, 3
	add	a2, s7, t0
	addi	s6, t2, 16
	add	a2, a2, t3
	addi	s10, t5, 8
	addi	t4, t5, 256
	addi	t5, t5, 264
	flw	fs8, 0(a2)
	add	a2, s7, s10
	flw	fs9, 0(a2)
	add	a2, s7, t4
	flw	fs10, 0(a2)
	add	a2, s7, t5
	flw	fs11, 0(a2)
	or	a2, s6, a5
	slli	a2, a2, 2
	add	a2, s0, a2
	flw	ft7, 0(a2)
	addi	a2, s11, 4
	or	a5, t2, a5
	slli	a5, a5, 2
	add	a5, s0, a5
	flw	ft6, 0(a5)
	or	a5, s6, a2
	slli	a5, a5, 2
	add	a5, s0, a5
	flw	ft5, 0(a5)
	addi	a6, s11, 2
	or	a2, t2, a2
	slli	a2, a2, 2
	add	a2, s0, a2
	flw	ft4, 0(a2)
	or	a2, s6, a6
	slli	a2, a2, 2
	add	a2, s0, a2
	flw	ft3, 0(a2)
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	sub	a5, a2, a7
	or	a2, t2, a6
	or	a6, t2, s11
	slli	a2, a2, 2
	or	t2, s6, s11
	slli	a6, a6, 2
	add	a2, s0, a2
	slli	t2, t2, 2
	add	a6, s0, a6
	add	t2, s0, t2
	flw	ft2, 0(a2)
	flw	ft1, 0(t2)
	flw	ft0, 0(a6)
	lw	s6, 56(sp)                      # 4-byte Folded Reload
	add	a2, s6, t0
	add	a2, a2, t3
	add	a6, s6, s10
	add	t2, s6, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, s6, t5
	flw	fs9, 0(a6)
	flw	fs10, 0(t2)
	flw	fs11, 0(a1)
	lw	s6, 52(sp)                      # 4-byte Folded Reload
	add	a1, s6, t0
	add	a2, a1, t3
	add	a6, s6, s10
	add	t2, s6, t4
	mv	a1, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, s6, t5
	flw	fs9, 0(a6)
	flw	fs10, 0(t2)
	flw	fs11, 0(a1)
	add	a1, ra, t0
	add	a2, a1, t3
	add	a4, ra, s10
	add	a6, ra, t4
	mv	a1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, ra, t5
	flw	fs9, 0(a4)
	flw	fs10, 0(a6)
	flw	fs11, 0(a1)
	add	a1, s1, t0
	add	a2, a1, t3
	add	a3, s1, s10
	add	a4, s1, t4
	mv	a1, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, s1, t5
	flw	fs9, 0(a3)
	flw	fs10, 0(a4)
	flw	fs11, 0(a1)
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a7
	add	a2, s2, t0
	add	a2, a2, t3
	add	a3, s2, s10
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, s2, t4
	flw	fs9, 0(a3)
	add	a2, s2, t5
	flw	fs10, 0(a1)
	flw	fs11, 0(a2)
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a7
	add	a2, a0, t0
	add	a2, a2, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	flw	fs8, 0(a2)
	add	a1, a0, s10
	flw	fs9, 0(a1)
	add	a1, a0, t4
	flw	fs10, 0(a1)
	add	a1, a0, t5
	flw	fs11, 0(a1)
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a7
	add	t0, s8, t0
	add	t0, t0, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	flw	fs8, 0(t0)
	add	s10, s8, s10
	flw	fs9, 0(s10)
	add	t4, s8, t4
	flw	fs10, 0(t4)
	add	t5, s8, t5
	flw	fs11, 0(t5)
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a7
	slli	t6, t6, 4
	andi	a2, t6, -32
	slli	s11, s11, 2
	lw	a3, 60(sp)                      # 4-byte Folded Reload
	add	a2, a3, a2
	add	a2, a2, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s3, s4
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
	.insn r 11, 4, 0, zero, s3, s4
	#NO_APP
	addi	s9, s9, -1
	addi	s5, s5, 64
	beqz	s9, .LBB0_9
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_5
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	lw	a2, 104(sp)                     # 4-byte Folded Reload
	lw	a4, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a2, a4
	#NO_APP
	lw	t6, 40(sp)                      # 4-byte Folded Reload
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, s5, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a2, s4
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, a2, a4
	#NO_APP
	lw	a3, 96(sp)                      # 4-byte Folded Reload
	mv	t6, a3
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	lw	a4, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a4, a1, s5
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_6
.LBB0_9:                                # %.loopexit13.loopexit
	lw	t0, 24(sp)                      # 4-byte Folded Reload
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	t5, 8(sp)                       # 4-byte Folded Reload
	lw	a6, 48(sp)                      # 4-byte Folded Reload
	lw	a7, 44(sp)                      # 4-byte Folded Reload
	lw	t6, 4(sp)                       # 4-byte Folded Reload
	lw	s1, 0(sp)                       # 4-byte Folded Reload
.LBB0_10:                               # %.loopexit13
	vx_split_n	a0, s1
	beqz	s1, .LBB0_15
# %bb.11:
	add	s0, s0, t6
	csrr	a1, tmask
	j	.LBB0_13
.LBB0_12:                               # %join_stub
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	a3
	add	t1, t1, t4
	add	s0, s0, t5
	sltiu	a2, t1, 128
	xori	a2, a2, 1
	vx_pred_n	a2, a1
	bnez	a2, .LBB0_15
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	srli	a2, t1, 3
	andi	a3, t1, 7
	or	a4, a2, a6
	or	a2, a3, a7
	slt	a3, a4, t2
	slt	a5, a2, t3
	and	a5, a3, a5
	vx_split_n	a3, a5
	beqz	a5, .LBB0_12
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=1
	mul	a4, a4, t3
	flw	fa5, 0(s0)
	slli	a4, a4, 2
	add	a4, t0, a4
	slli	a2, a2, 2
	add	a2, a4, a2
	fsw	fa5, 0(a2)
	j	.LBB0_12
.LBB0_15:                               # %join_stub23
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
