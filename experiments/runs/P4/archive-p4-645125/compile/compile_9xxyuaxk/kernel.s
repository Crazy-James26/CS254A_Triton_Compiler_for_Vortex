	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -128
	sw	ra, 124(sp)                     # 4-byte Folded Spill
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	sw	a0, 52(sp)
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
	slli	t0, a4, 2
	vx_split_n	a1, a0
	slli	a6, a5, 2
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	beqz	a0, .LBB0_3
# %bb.1:                                # %.preheader8.preheader
	add	a2, a7, t0
	csrr	a3, tmask
	mv	t2, a4
.LBB0_2:                                # %.preheader8
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	t2, t2, a5
	add	a2, a2, a6
	sltiu	t3, t2, 128
	vx_pred	t3, a3
	bnez	t3, .LBB0_2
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
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	lw	a1, 32(a1)
	addi	a1, a1, 15
	li	a2, 16
	blt	a1, a2, .LBB0_16
# %bb.4:
	li	t4, 0
	addi	s2, a7, 512
	addi	t5, t2, 256
	#APP
	csrr	a1, 3281
	#NO_APP
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	addi	a3, a7, 1024
	srli	a1, a4, 2
	lui	t6, 131072
	addi	a0, a7, 1152
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	sw	t0, 0(sp)                       # 4-byte Folded Spill
	add	t0, a7, t0
	lui	s10, 524288
	slli	a0, t5, 4
	slli	a1, a1, 7
	addi	t6, t6, -4
	sw	t0, 24(sp)                      # 4-byte Folded Spill
	addi	a2, t0, 1792
	sw	a2, 20(sp)                      # 4-byte Folded Spill
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	add	s8, a7, a1
	and	a0, a4, t6
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	add	s2, s2, a1
	addi	a0, s8, 1280
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	addi	t1, s2, 16
	addi	s10, s10, 1
	sw	s10, 4(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
.LBB0_6:                                # %join_stub27
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	lw	a1, 32(a1)
	addi	t4, t4, 1
	addi	a1, a1, 15
	srai	a2, a1, 31
	srli	a2, a2, 28
	add	a1, a1, a2
	srai	a1, a1, 4
	bge	t4, a1, .LBB0_15
.LBB0_7:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_12 Depth 2
                                        #     Child Loop BB0_14 Depth 2
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	beqz	a1, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	mv	a0, a3
	j	.LBB0_10
.LBB0_9:                                #   in Loop: Header=BB0_7 Depth=1
	lw	a2, 4(sp)                       # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a1, t5, a2
	#NO_APP
	#APP
	csrr	a1, 3286
	#NO_APP
	slli	s11, t4, 4
	slli	a1, a1, 4
	lw	t6, 16(sp)                      # 4-byte Folded Reload
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, s11, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	#APP
	.insn r 11, 6, 0, a1, t5, a2
	#NO_APP
	#APP
	csrr	a1, 3287
	#NO_APP
	slli	a1, a1, 3
	mv	t6, a3
	lw	a0, 8(sp)                       # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a0, a1, s11
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	mv	a0, a3
.LBB0_10:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, t3
	#NO_APP
	#APP
	csrr	s11, tid
	#NO_APP
	srli	t0, s11, 1
	andi	s3, s11, 1
	slli	ra, s11, 2
	slli	s11, s11, 4
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	add	a1, t0, a1
	addi	t6, s3, 2
	addi	s5, s3, 4
	addi	a2, s3, 6
	andi	ra, ra, 4
	slli	t0, t0, 5
	andi	s11, s11, -32
	slli	a1, a1, 3
	or	s4, t0, ra
	add	s7, s2, ra
	add	ra, t1, ra
	or	s10, a1, s3
	addi	s0, a1, 16
	or	s1, a1, t6
	or	s6, a1, s5
	or	a1, a1, a2
	add	s7, s7, t0
	addi	s8, s4, 8
	addi	a3, s4, 64
	addi	s4, s4, 72
	add	ra, ra, t0
	slli	s10, s10, 2
	or	t0, s0, s3
	slli	s1, s1, 2
	or	t6, s0, t6
	slli	s6, s6, 2
	or	s5, s0, s5
	slli	a1, a1, 2
	or	a2, s0, a2
	add	s0, s2, s8
	add	s9, s2, a3
	add	s10, a7, s10
	slli	t0, t0, 2
	add	s1, a7, s1
	slli	t6, t6, 2
	add	t0, a7, t0
	add	t6, a7, t6
	flw	ft0, 0(s10)
	flw	ft1, 0(t0)
	flw	ft2, 0(s1)
	flw	ft3, 0(t6)
	add	t0, s2, s4
	add	s6, a7, s6
	slli	s5, s5, 2
	add	a1, a7, a1
	slli	a2, a2, 2
	add	s5, a7, s5
	add	a2, a7, a2
	flw	ft4, 0(s6)
	flw	ft5, 0(s5)
	flw	ft6, 0(a1)
	flw	ft7, 0(a2)
	#APP
	csrr	a2, ng
	#NO_APP
	flw	fs8, 0(s7)
	flw	fs9, 0(s0)
	flw	fs10, 0(s9)
	flw	fs11, 0(t0)
	add	s8, t1, s8
	add	a3, t1, a3
	sub	a1, a0, a2
	add	s4, t1, s4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	flw	fs8, 0(ra)
	flw	fs9, 0(s8)
	flw	fs10, 0(a3)
	flw	fs11, 0(s4)
	slli	s3, s3, 2
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	add	s11, a1, s11
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a2
	add	s3, s11, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	fsw	ft0, 0(s3)
	fsw	ft2, 8(s3)
	fsw	ft4, 16(s3)
	fsw	ft6, 24(s3)
	fsw	ft1, 64(s3)
	fsw	ft3, 72(s3)
	fsw	ft5, 80(s3)
	fsw	ft7, 88(s3)
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a2
	mv	a3, a0
	beqz	a2, .LBB0_5
# %bb.11:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_7 Depth=1
	csrr	t6, tmask
	lw	s11, 20(sp)                     # 4-byte Folded Reload
	mv	ra, a4
.LBB0_12:                               # %.preheader
                                        #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -512(s11)
	add	ra, ra, a5
	sltiu	a2, ra, 128
	fsw	fa5, 0(s11)
	add	s11, s11, a6
	vx_pred	a2, t6
	bnez	a2, .LBB0_12
# %bb.13:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	csrr	t6, tmask
	lw	s11, 24(sp)                     # 4-byte Folded Reload
	mv	ra, a4
.LBB0_14:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 1792(s11)
	add	ra, ra, a5
	sltiu	a2, ra, 128
	fsw	fa5, 0(s11)
	add	s11, s11, a6
	vx_pred	a2, t6
	bnez	a2, .LBB0_14
	j	.LBB0_6
.LBB0_15:                               # %.loopexit7.loopexit
	lw	t0, 0(sp)                       # 4-byte Folded Reload
.LBB0_16:                               # %.loopexit7
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	vx_split_n	a1, a0
	beqz	a0, .LBB0_21
# %bb.17:
	#APP
	csrr	t1, 3286
	#NO_APP
	#APP
	csrr	t2, 3287
	#NO_APP
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	add	a7, a7, t0
	slli	t0, t1, 4
	slli	t1, t2, 3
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
	lw	a0, 48(sp)                      # 4-byte Folded Reload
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
	lw	ra, 124(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 128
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
