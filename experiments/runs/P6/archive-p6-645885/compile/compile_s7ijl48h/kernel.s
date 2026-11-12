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
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	sw	a0, 100(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	a5, 3289
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	sltiu	a0, a4, 128
	slli	t5, a4, 2
	vx_split_n	a1, a0
	slli	a6, a5, 2
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	beqz	a0, .LBB0_3
# %bb.1:                                # %.preheader8.preheader
	add	a2, a7, t5
	csrr	a3, tmask
	mv	t0, a4
.LBB0_2:                                # %.preheader8
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	t0, t0, a5
	add	a2, a2, a6
	sltiu	t2, t0, 128
	vx_pred	t2, a3
	bnez	t2, .LBB0_2
.LBB0_3:                                # %join_stub28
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
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	a1, 32(a0)
	addi	a1, a1, 31
	li	a2, 32
	blt	a1, a2, .LBB0_16
# %bb.4:
	li	t4, 0
	addi	s8, a7, 512
	addi	a3, t2, 256
	#APP
	csrr	a0, 3281
	#NO_APP
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	addi	t1, a7, 1536
	srli	a1, a4, 2
	lui	a2, 131072
	addi	a0, a7, 1664
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	addi	a0, a7, 1792
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	addi	a0, a7, 1920
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	sw	t5, 4(sp)                       # 4-byte Folded Spill
	add	t5, a7, t5
	lui	t6, 524288
	slli	a0, a3, 4
	slli	t0, a1, 7
	addi	a2, a2, -4
	slli	a1, a1, 8
	sw	t5, 28(sp)                      # 4-byte Folded Spill
	addi	s0, t5, 2047
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	add	t0, a7, t0
	and	a2, a4, a2
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	sw	s8, 20(sp)                      # 4-byte Folded Spill
	add	s8, s8, a1
	addi	a0, s0, 513
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	addi	a1, t0, 2047
	addi	a0, s8, 16
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	addi	a0, s8, 32
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	sw	s8, 52(sp)                      # 4-byte Folded Spill
	addi	a0, s8, 48
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 1
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	addi	t6, t6, 1
	sw	t6, 8(sp)                       # 4-byte Folded Spill
	sw	t2, 44(sp)                      # 4-byte Folded Spill
	sw	a3, 80(sp)                      # 4-byte Folded Spill
	sw	t1, 32(sp)                      # 4-byte Folded Spill
	lw	s2, 52(sp)                      # 4-byte Folded Reload
	lw	s10, 56(sp)                     # 4-byte Folded Reload
	lw	t2, 48(sp)                      # 4-byte Folded Reload
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	lw	t4, 96(sp)                      # 4-byte Folded Reload
.LBB0_6:                                # %join_stub27
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	a0, 32(a0)
	addi	t4, t4, 1
	addi	a0, a0, 31
	srai	a1, a0, 31
	srli	a1, a1, 27
	add	a0, a0, a1
	srai	a0, a0, 5
	bge	t4, a0, .LBB0_15
.LBB0_7:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_12 Depth 2
                                        #     Child Loop BB0_14 Depth 2
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	sw	t4, 96(sp)                      # 4-byte Folded Spill
	beqz	a0, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a3, t3
	#NO_APP
	j	.LBB0_10
.LBB0_9:                                #   in Loop: Header=BB0_7 Depth=1
	lw	t0, 8(sp)                       # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, a3, t0
	#NO_APP
	#APP
	csrr	a1, 3286
	#NO_APP
	slli	a2, t4, 5
	slli	a1, a1, 4
	lw	t6, 20(sp)                      # 4-byte Folded Reload
	lw	a0, 16(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, a2, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, t3
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, a3, t0
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a1, a1, 3
	mv	t6, t1
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, a1, a2
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_10:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a3, t3
	#NO_APP
	#APP
	csrr	a1, tid
	#NO_APP
	srli	a2, a1, 1
	andi	s7, a1, 1
	slli	s5, a1, 2
	slli	a1, a1, 4
	lw	s0, 60(sp)                      # 4-byte Folded Reload
	add	s0, a2, s0
	addi	s9, s7, 2
	addi	t6, s7, 4
	addi	s3, s7, 6
	andi	s1, s5, 4
	slli	s5, a2, 6
	andi	a1, a1, -32
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	slli	s0, s0, 3
	or	a1, s5, s1
	add	s4, s2, s1
	add	s8, s10, s1
	add	s11, t2, s1
	lw	t4, 40(sp)                      # 4-byte Folded Reload
	add	s1, t4, s1
	or	t1, s0, s7
	addi	a0, s0, 16
	or	t5, s0, s9
	or	t0, s0, t6
	or	a3, s0, s3
	add	a2, s4, s5
	addi	s6, a1, 8
	addi	ra, a1, 128
	addi	s4, a1, 136
	add	s8, s8, s5
	add	s11, s11, s5
	add	s5, s1, s5
	slli	t1, t1, 2
	or	a1, a0, s7
	slli	t5, t5, 2
	or	s1, a0, s9
	slli	t0, t0, 2
	or	t6, a0, t6
	slli	a3, a3, 2
	or	a0, a0, s3
	add	s3, s2, s6
	add	s0, s2, ra
	add	t1, a7, t1
	slli	a1, a1, 2
	add	t5, a7, t5
	slli	s1, s1, 2
	add	a1, a7, a1
	add	s1, a7, s1
	flw	ft0, 0(t1)
	flw	ft1, 0(a1)
	flw	ft2, 0(t5)
	flw	ft3, 0(s1)
	add	a1, s2, s4
	add	t0, a7, t0
	slli	t6, t6, 2
	add	a3, a7, a3
	slli	a0, a0, 2
	add	t6, a7, t6
	add	a0, a7, a0
	flw	ft4, 0(t0)
	flw	ft5, 0(t6)
	flw	ft6, 0(a3)
	flw	ft7, 0(a0)
	#APP
	csrr	s9, ng
	#NO_APP
	flw	fs8, 0(a2)
	flw	fs9, 0(s3)
	flw	fs10, 0(s0)
	flw	fs11, 0(a1)
	add	a0, s10, s6
	add	a3, s10, ra
	lw	t1, 32(sp)                      # 4-byte Folded Reload
	sub	a1, t1, s9
	add	t0, s10, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	t5, 44(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	flw	fs8, 0(s8)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(t0)
	add	a0, t2, s6
	add	a3, t2, ra
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s9
	add	t0, t2, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	flw	fs8, 0(s11)
	flw	fs9, 0(a0)
	flw	fs10, 0(a3)
	flw	fs11, 0(t0)
	add	s6, t4, s6
	add	ra, t4, ra
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	sub	a1, a0, s9
	add	s4, t4, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	flw	fs8, 0(s5)
	flw	fs9, 0(s6)
	flw	fs10, 0(ra)
	flw	fs11, 0(s4)
	slli	s7, s7, 2
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	add	a2, a2, a0
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	sub	a1, a0, s9
	add	a2, a2, s7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, t3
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
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a0
	beqz	a0, .LBB0_5
# %bb.11:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_7 Depth=1
	csrr	a2, tmask
	lw	t6, 24(sp)                      # 4-byte Folded Reload
	mv	s0, a4
.LBB0_12:                               # %.preheader
                                        #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -512(t6)
	add	s0, s0, a5
	sltiu	a0, s0, 128
	fsw	fa5, 0(t6)
	add	t6, t6, a6
	vx_pred	a0, a2
	bnez	a0, .LBB0_12
# %bb.13:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	csrr	a2, tmask
	lw	t6, 28(sp)                      # 4-byte Folded Reload
	mv	s0, a4
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	lw	t4, 96(sp)                      # 4-byte Folded Reload
.LBB0_14:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addi	a0, t6, 2047
	flw	fa5, 513(a0)
	add	s0, s0, a5
	sltiu	a0, s0, 128
	fsw	fa5, 0(t6)
	add	t6, t6, a6
	vx_pred	a0, a2
	bnez	a0, .LBB0_14
	j	.LBB0_6
.LBB0_15:                               # %.loopexit7.loopexit
	lw	t5, 4(sp)                       # 4-byte Folded Reload
.LBB0_16:                               # %.loopexit7
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a0
	beqz	a0, .LBB0_21
# %bb.17:
	#APP
	csrr	t0, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	add	a7, a7, t5
	slli	t0, t0, 4
	slli	t1, t1, 3
	csrr	t2, tmask
	j	.LBB0_19
.LBB0_18:                               # %join_stub
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	t4
	add	a4, a4, a5
	add	a7, a7, a6
	sltiu	a0, a4, 128
	xori	a0, a0, 1
	vx_pred_n	a0, t2
	bnez	a0, .LBB0_21
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	srli	a0, a4, 3
	andi	t3, a4, 7
	or	t5, a0, t0
	or	t3, t3, t1
	slt	a0, t5, a2
	slt	t4, t3, a3
	and	a0, a0, t4
	vx_split_n	t4, a0
	beqz	a0, .LBB0_18
# %bb.20:                               #   in Loop: Header=BB0_19 Depth=1
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	lw	a0, 16(a0)
	flw	fa5, 0(a7)
	mul	t5, t5, a3
	slli	t5, t5, 2
	add	a0, a0, t5
	slli	t3, t3, 2
	add	a0, a0, t3
	fsw	fa5, 0(a0)
	j	.LBB0_18
.LBB0_21:                               # %join_stub26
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
