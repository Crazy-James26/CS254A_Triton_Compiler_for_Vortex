	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.bounded_gemm,"axR",@progbits
	.globl	bounded_gemm                    # -- Begin function bounded_gemm
	.p2align	2
	.type	bounded_gemm,@function
bounded_gemm:                           # @bounded_gemm
# %bb.0:
	addi	sp, sp, -176
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	sw	a0, 88(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	a5, 3289
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	sltiu	t5, a4, 128
	slli	t4, a4, 2
	vx_split_n	a1, t5
	slli	a6, a5, 2
	beqz	t5, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	add	a2, a7, t4
	csrr	a3, tmask
	mv	t0, a4
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	t0, t0, a5
	add	a2, a2, a6
	sltiu	t1, t0, 128
	vx_pred	t1, a3
	bnez	t1, .LBB0_2
.LBB0_3:                                # %join_stub30
	vx_join	a1
	#APP
	csrr	t2, 3280
	#NO_APP
	#APP
	csrr	t3, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a1, 32(a0)
	lw	a2, 36(a0)
	addi	a1, a1, 63
	srai	a3, a1, 31
	srli	a3, a3, 26
	add	a1, a1, a3
	srai	a1, a1, 6
	slt	a3, a1, a2
	czero.eqz	a1, a1, a3
	czero.nez	a2, a2, a3
	or	a1, a1, a2
	sgtz	a1, a1
	vx_split_n	a2, a1
	beqz	a1, .LBB0_15
# %bb.4:
	sw	a2, 12(sp)                      # 4-byte Folded Spill
	li	a1, 0
	#APP
	csrr	a3, 3281
	#NO_APP
	addi	s6, t2, 256
	li	a2, 1
                                        # implicit-def: $x5
                                        # kill: killed $x5
                                        # implicit-def: $x5
                                        # kill: killed $x5
	sw	a3, 36(sp)                      # 4-byte Folded Spill
	beqz	a3, .LBB0_6
# %bb.5:                                # %._crit_edge
	li	a2, 0
	slli	a1, s6, 4
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	li	a1, 1
.LBB0_6:                                # %Flow
	sw	t5, 16(sp)                      # 4-byte Folded Spill
	sw	t4, 20(sp)                      # 4-byte Folded Spill
	addi	a3, a7, 512
	sw	a3, 84(sp)                      # 4-byte Folded Spill
	beqz	a2, .LBB0_8
# %bb.7:
	li	a1, 0
	lw	t6, 84(sp)                      # 4-byte Folded Reload
	lui	a2, 524288
	addi	a2, a2, 2
	#APP
	.insn r 11, 6, 0, a2, s6, a2
	#NO_APP
	#APP
	csrr	a2, 3286
	#NO_APP
	slli	t0, s6, 4
	slli	a2, a2, 4
	#APP
	.insn r4 43, 0, 0, t6, t0, a1, a2
	#NO_APP
	li	a2, 9
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	slli	a2, a2, 9
	sw	t0, 32(sp)                      # 4-byte Folded Spill
	addi	t0, t0, 1
	add	t6, a7, a2
	slli	a3, a3, 3
	sw	t0, 28(sp)                      # 4-byte Folded Spill
	#APP
	.insn r4 43, 0, 0, t6, t0, a3, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	lw	a2, 32(a0)
	lw	a3, 36(a0)
	addi	a2, a2, 63
	srai	t0, a2, 31
	srli	t0, t0, 26
	add	a2, a2, t0
	srai	a2, a2, 6
	slt	t0, a2, a3
	czero.eqz	a2, a2, t0
	czero.nez	a3, a3, t0
	or	a2, a2, a3
	sgtz	a1, a2
.LBB0_8:                                # %Flow22
	vx_split_n	a2, a1
	sw	a2, 8(sp)                       # 4-byte Folded Spill
	beqz	a1, .LBB0_14
# %bb.9:
	li	a2, 0
	li	a1, 9
	lui	a3, 131072
	srli	t0, a4, 2
	li	s4, 64
	csrr	t1, tmask
	sw	t1, 80(sp)                      # 4-byte Folded Spill
	lui	t1, 524288
	slli	a1, a1, 9
	addi	a3, a3, -4
	slli	t6, t0, 8
	slli	t0, t0, 7
	addi	t1, t1, 2
	sw	t1, 24(sp)                      # 4-byte Folded Spill
	add	s8, a7, a1
	and	a3, a4, a3
	sw	a3, 72(sp)                      # 4-byte Folded Spill
	add	t0, a7, t0
	sw	t0, 68(sp)                      # 4-byte Folded Spill
	addi	a1, t6, 8
	addi	a3, t6, 16
	addi	t0, t6, 24
	addi	t1, t6, 32
	addi	t4, t6, 40
	addi	t5, t6, 48
	sw	t6, 76(sp)                      # 4-byte Folded Spill
	addi	t6, t6, 56
	slli	a1, a1, 1
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	slli	a3, a3, 1
	sw	a3, 60(sp)                      # 4-byte Folded Spill
	slli	t0, t0, 1
	sw	t0, 56(sp)                      # 4-byte Folded Spill
	slli	t1, t1, 1
	sw	t1, 52(sp)                      # 4-byte Folded Spill
	slli	t4, t4, 1
	sw	t4, 48(sp)                      # 4-byte Folded Spill
	slli	t5, t5, 1
	sw	t5, 44(sp)                      # 4-byte Folded Spill
	slli	t6, t6, 1
	sw	t6, 40(sp)                      # 4-byte Folded Spill
	j	.LBB0_11
.LBB0_10:                               # %join_stub27
                                        #   in Loop: Header=BB0_11 Depth=1
	vx_join	a1
	#APP
	csrr	t6, tid
	#NO_APP
	#APP
	csrr	a1, ng
	#NO_APP
	andi	a2, a2, 1
	lw	t0, 76(sp)                      # 4-byte Folded Reload
	slli	t0, t0, 1
	slli	s3, a2, 11
	slli	a2, a2, 10
	lw	a3, 84(sp)                      # 4-byte Folded Reload
	add	s3, a3, s3
	add	a3, s8, a2
	add	t0, s3, t0
	lw	t4, 64(sp)                      # 4-byte Folded Reload
	add	t4, s3, t4
	lw	t5, 60(sp)                      # 4-byte Folded Reload
	add	t5, s3, t5
	lw	a2, 56(sp)                      # 4-byte Folded Reload
	add	a2, s3, a2
	srli	s0, t6, 1
	slli	s2, t6, 2
	andi	s1, t6, 1
	andi	ra, s2, 4
	slli	s11, s0, 7
	lw	s2, 72(sp)                      # 4-byte Folded Reload
	add	s0, s0, s2
	addi	s2, s1, 6
	or	s10, s11, ra
	slli	s7, s0, 3
	add	s0, t0, ra
	add	s0, s0, s11
	addi	s9, s10, 8
	addi	s5, s10, 256
	flw	fs8, 0(s0)
	add	s0, t0, s9
	flw	fs9, 0(s0)
	add	s0, t0, s5
	flw	fs10, 0(s0)
	addi	s0, s7, 16
	addi	s10, s10, 264
	add	t0, t0, s10
	flw	fs11, 0(t0)
	or	t0, s0, s2
	slli	t0, t0, 2
	add	t0, a7, t0
	flw	ft7, 0(t0)
	addi	t0, s1, 4
	or	s2, s7, s2
	slli	s2, s2, 2
	add	s2, a7, s2
	flw	ft6, 0(s2)
	or	s2, s0, t0
	slli	s2, s2, 2
	add	s2, a7, s2
	flw	ft5, 0(s2)
	addi	s2, s1, 2
	or	t0, s7, t0
	slli	t0, t0, 2
	add	t0, a7, t0
	flw	ft4, 0(t0)
	or	t0, s0, s2
	slli	t0, t0, 2
	add	t0, a7, t0
	flw	ft3, 0(t0)
	lw	t0, 52(sp)                      # 4-byte Folded Reload
	add	t0, s3, t0
	or	s2, s7, s2
	slli	s2, s2, 2
	add	s2, a7, s2
	flw	ft2, 0(s2)
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	add	s2, s3, s2
	or	s7, s7, s1
	or	s0, s0, s1
	slli	s7, s7, 2
	slli	s0, s0, 2
	add	s7, a7, s7
	add	s0, a7, s0
	flw	ft1, 0(s0)
	flw	ft0, 0(s7)
	sub	a3, a3, a1
	add	a1, t4, ra
	add	s0, a1, s11
	add	s7, t4, s9
	mv	a1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(s0)
	add	a1, t4, s5
	add	t4, t4, s10
	flw	fs9, 0(s7)
	flw	fs10, 0(a1)
	flw	fs11, 0(t4)
	addi	a1, a3, 128
	add	t4, t5, ra
	add	t4, t4, s11
	add	s0, t5, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t4)
	add	a1, t5, s5
	add	t5, t5, s10
	flw	fs9, 0(s0)
	flw	fs10, 0(a1)
	flw	fs11, 0(t5)
	addi	a1, a3, 256
	add	t4, a2, ra
	add	t4, t4, s11
	add	t5, a2, s9
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t4)
	add	a1, a2, s5
	add	a2, a2, s10
	flw	fs9, 0(t5)
	flw	fs10, 0(a1)
	flw	fs11, 0(a2)
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	add	a2, s3, a2
	addi	a1, a3, 384
	add	t4, t0, ra
	add	t4, t4, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t4)
	add	a1, t0, s9
	flw	fs9, 0(a1)
	add	a1, t0, s5
	add	t0, t0, s10
	flw	fs10, 0(a1)
	flw	fs11, 0(t0)
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	add	s3, s3, a1
	addi	a1, a3, 512
	add	t0, s2, ra
	add	t0, t0, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t0)
	add	a1, s2, s9
	flw	fs9, 0(a1)
	add	a1, s2, s5
	flw	fs10, 0(a1)
	addi	a1, a3, 640
	add	s2, s2, s10
	flw	fs11, 0(s2)
	add	t0, a2, ra
	add	ra, s3, ra
	add	t0, t0, s11
	add	s11, ra, s11
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(t0)
	add	a1, a2, s9
	flw	fs9, 0(a1)
	add	a1, a2, s5
	flw	fs10, 0(a1)
	add	a2, a2, s10
	flw	fs11, 0(a2)
	addi	a1, a3, 768
	add	s9, s3, s9
	add	s5, s3, s5
	add	s3, s3, s10
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(s11)
	flw	fs9, 0(s9)
	flw	fs10, 0(s5)
	flw	fs11, 0(s3)
	slli	t6, t6, 4
	addi	a1, a3, 896
	andi	a2, t6, -32
	slli	s1, s1, 2
	lw	a3, 68(sp)                      # 4-byte Folded Reload
	add	a2, a3, a2
	add	a2, a2, s1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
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
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a1, 32(a0)
	lw	a2, 36(a0)
	addi	a1, a1, 63
	srai	a3, a1, 31
	srli	a3, a3, 26
	add	a1, a1, a3
	srai	a1, a1, 6
	slt	a3, a1, a2
	czero.eqz	a1, a1, a3
	czero.nez	a2, a2, a3
	or	a1, a1, a2
	addi	s4, s4, 64
	slt	a1, t1, a1
	xori	a1, a1, 1
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	vx_pred_n	a1, a2
	mv	a2, t1
	bnez	a1, .LBB0_14
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, t3
	#NO_APP
	lw	a1, 32(a0)
	addi	t1, a2, 1
	lw	a3, 36(a0)
	addi	a1, a1, 63
	srai	t0, a1, 31
	srli	t0, t0, 26
	add	a1, a1, t0
	srai	a1, a1, 6
	slt	t0, a1, a3
	czero.eqz	a1, a1, t0
	czero.nez	a3, a3, t0
	or	a1, a1, a3
	slt	a3, t1, a1
	vx_split_n	a1, a3
	beqz	a3, .LBB0_10
# %bb.12:                               #   in Loop: Header=BB0_11 Depth=1
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	bnez	a3, .LBB0_10
# %bb.13:                               #   in Loop: Header=BB0_11 Depth=1
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a3, s6, a3
	#NO_APP
	#APP
	csrr	a3, 3286
	#NO_APP
	andi	t0, t1, 1
	slli	t6, t0, 11
	lw	t4, 84(sp)                      # 4-byte Folded Reload
	add	t6, t4, t6
	slli	a3, a3, 4
	lw	t4, 32(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, t4, s4, a3
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	csrr	a3, 3287
	#NO_APP
	slli	t0, t0, 10
	add	t6, s8, t0
	slli	a3, a3, 3
	lw	t0, 28(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, t0, a3, s4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	j	.LBB0_10
.LBB0_14:                               # %join_stub28
	lw	a1, 8(sp)                       # 4-byte Folded Reload
	vx_join	a1
	lw	t4, 20(sp)                      # 4-byte Folded Reload
	lw	t5, 16(sp)                      # 4-byte Folded Reload
	lw	a2, 12(sp)                      # 4-byte Folded Reload
.LBB0_15:                               # %join_stub29
	vx_join	a2
	vx_split_n	a1, t5
	beqz	t5, .LBB0_20
# %bb.16:
	#APP
	csrr	t0, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	add	a7, a7, t4
	slli	t0, t0, 4
	slli	t1, t1, 3
	csrr	t2, tmask
	j	.LBB0_18
.LBB0_17:                               # %join_stub
                                        #   in Loop: Header=BB0_18 Depth=1
	vx_join	t4
	add	a4, a4, a5
	add	a7, a7, a6
	sltiu	t3, a4, 128
	xori	t3, t3, 1
	vx_pred_n	t3, t2
	bnez	t3, .LBB0_20
.LBB0_18:                               # =>This Inner Loop Header: Depth=1
	srli	t3, a4, 3
	andi	t4, a4, 7
	or	t5, t3, t0
	or	t3, t4, t1
	slt	t4, t5, a2
	slt	t6, t3, a3
	and	t6, t4, t6
	vx_split_n	t4, t6
	beqz	t6, .LBB0_17
# %bb.19:                               #   in Loop: Header=BB0_18 Depth=1
	lw	t6, 16(a0)
	flw	fa5, 0(a7)
	mul	t5, t5, a3
	slli	t5, t5, 2
	add	t5, t6, t5
	slli	t3, t3, 2
	add	t3, t5, t3
	fsw	fa5, 0(t3)
	j	.LBB0_17
.LBB0_20:                               # %join_stub26
	vx_join	a1
	lw	ra, 172(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 176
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
