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
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	sw	a0, 100(sp)
	#APP
	csrr	a7, 3283
	#NO_APP
	#APP
	csrr	t0, 3289
	#NO_APP
	#APP
	csrr	t2, 3295
	#NO_APP
	sltiu	a1, a7, 128
	slli	a5, a7, 2
	vx_split_n	a0, a1
	slli	t1, t0, 2
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	beqz	a1, .LBB0_3
# %bb.1:                                # %.preheader8.preheader
	add	a1, t2, a5
	csrr	a2, tmask
	mv	a3, a7
.LBB0_2:                                # %.preheader8
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a1)
	add	a3, a3, t0
	add	a1, a1, t1
	sltiu	a4, a3, 128
	vx_pred	a4, a2
	bnez	a4, .LBB0_2
.LBB0_3:                                # %join_stub28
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
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	lw	a0, 32(a0)
	addi	a0, a0, 63
	li	a1, 64
	blt	a0, a1, .LBB0_16
# %bb.4:
	li	s1, 0
	addi	a6, t2, 512
	addi	t3, t5, 256
	#APP
	csrr	a0, 3281
	#NO_APP
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	addi	a0, t2, 2047
	srli	a1, a7, 2
	lui	a2, 131072
	sw	a5, 0(sp)                       # 4-byte Folded Spill
	add	a5, t2, a5
	lui	s5, 1
	lui	a3, 524288
	slli	t4, t3, 4
	addi	s2, a0, 513
	slli	a4, a1, 7
	addi	a2, a2, -4
	slli	a1, a1, 9
	addi	t6, a0, 641
	sw	t6, 76(sp)                      # 4-byte Folded Spill
	addi	t6, a0, 769
	sw	t6, 72(sp)                      # 4-byte Folded Spill
	addi	t6, a0, 897
	sw	t6, 68(sp)                      # 4-byte Folded Spill
	addi	t6, a0, 1025
	sw	t6, 64(sp)                      # 4-byte Folded Spill
	addi	t6, a0, 1153
	sw	t6, 60(sp)                      # 4-byte Folded Spill
	addi	t6, a0, 1281
	sw	t6, 56(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1409
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	sw	a5, 24(sp)                      # 4-byte Folded Spill
	add	a5, a5, s5
	sw	a5, 20(sp)                      # 4-byte Folded Spill
	sw	t4, 12(sp)                      # 4-byte Folded Spill
	addi	t4, t4, 1
	sw	t4, 8(sp)                       # 4-byte Folded Spill
	add	a4, t2, a4
	and	a0, a7, a2
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	sw	a6, 16(sp)                      # 4-byte Folded Spill
	add	a2, a6, a1
	addi	a0, a4, 2047
	addi	a1, a2, 16
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	addi	a1, a2, 32
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	addi	a1, a2, 48
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	addi	a1, a2, 64
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	addi	s9, a2, 80
	addi	s10, a2, 96
	addi	s11, a2, 112
	addi	a0, a0, 1537
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	addi	a3, a3, 1
	sw	a3, 4(sp)                       # 4-byte Folded Spill
	sw	t3, 88(sp)                      # 4-byte Folded Spill
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	lw	t3, 88(sp)                      # 4-byte Folded Reload
	lw	s2, 80(sp)                      # 4-byte Folded Reload
.LBB0_6:                                # %join_stub27
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	lw	a0, 32(a0)
	addi	s1, s1, 1
	addi	a0, a0, 63
	srai	a1, a0, 31
	srli	a1, a1, 26
	add	a0, a0, a1
	srai	a0, a0, 6
	bge	s1, a0, .LBB0_15
.LBB0_7:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_12 Depth 2
                                        #     Child Loop BB0_14 Depth 2
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	beqz	a0, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, s0
	#NO_APP
	j	.LBB0_10
.LBB0_9:                                #   in Loop: Header=BB0_7 Depth=1
	lw	a4, 4(sp)                       # 4-byte Folded Reload
	#APP
	.insn r 11, 6, 0, a0, t3, a4
	#NO_APP
	#APP
	csrr	a0, 3286
	#NO_APP
	slli	a1, s1, 6
	slli	a0, a0, 4
	lw	t6, 16(sp)                      # 4-byte Folded Reload
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a1, a0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t3, s0
	#NO_APP
	#APP
	.insn r 11, 6, 0, a0, t3, a4
	#NO_APP
	#APP
	csrr	a0, 3287
	#NO_APP
	slli	a0, a0, 3
	mv	t6, s2
	lw	a3, 8(sp)                       # 4-byte Folded Reload
	#APP
	.insn r4 43, 0, 0, t6, a3, a0, a1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_10:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t3, s0
	#NO_APP
	#APP
	csrr	t6, tid
	#NO_APP
	#APP
	csrr	s6, ng
	#NO_APP
	srli	a3, t6, 1
	slli	a0, t6, 2
	andi	s8, t6, 1
	sub	a1, s2, s6
	lw	a4, 76(sp)                      # 4-byte Folded Reload
	sub	a5, a4, s6
	lw	a4, 72(sp)                      # 4-byte Folded Reload
	sub	a4, a4, s6
	andi	a0, a0, 4
	slli	s2, a3, 7
	lw	a6, 48(sp)                      # 4-byte Folded Reload
	add	a3, a3, a6
	addi	a6, s8, 6
	or	ra, s2, a0
	slli	s4, a3, 3
	add	a3, a2, a0
	addi	s3, s4, 16
	add	a3, a3, s2
	addi	t4, ra, 8
	addi	s7, ra, 256
	addi	ra, ra, 264
	flw	fs8, 0(a3)
	add	a3, a2, t4
	flw	fs9, 0(a3)
	add	a3, a2, s7
	flw	fs10, 0(a3)
	add	a3, a2, ra
	flw	fs11, 0(a3)
	or	a3, s3, a6
	slli	a3, a3, 2
	add	a3, t2, a3
	flw	ft7, 0(a3)
	addi	a3, s8, 4
	or	a6, s4, a6
	slli	a6, a6, 2
	add	a6, t2, a6
	flw	ft6, 0(a6)
	or	a6, s3, a3
	slli	a6, a6, 2
	add	a6, t2, a6
	flw	ft5, 0(a6)
	addi	t3, s8, 2
	or	a3, s4, a3
	slli	a3, a3, 2
	add	a3, t2, a3
	flw	ft4, 0(a3)
	or	a3, s3, t3
	slli	a3, a3, 2
	add	a3, t2, a3
	flw	ft3, 0(a3)
	lw	a3, 68(sp)                      # 4-byte Folded Reload
	sub	a6, a3, s6
	or	a3, s4, t3
	or	t3, s4, s8
	slli	a3, a3, 2
	or	s3, s3, s8
	slli	t3, t3, 2
	add	a3, t2, a3
	slli	s3, s3, 2
	add	t3, t2, t3
	add	s3, t2, s3
	flw	ft2, 0(a3)
	flw	ft1, 0(s3)
	flw	ft0, 0(t3)
	lw	s4, 44(sp)                      # 4-byte Folded Reload
	add	a3, s4, a0
	add	a3, a3, s2
	add	t3, s4, t4
	add	s3, s4, s7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, s4, ra
	flw	fs9, 0(t3)
	flw	fs10, 0(s3)
	flw	fs11, 0(a1)
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	add	a1, s4, a0
	add	a3, a1, s2
	add	t3, s4, t4
	add	s3, s4, s7
	mv	a1, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, s4, ra
	flw	fs9, 0(t3)
	flw	fs10, 0(s3)
	flw	fs11, 0(a1)
	lw	s3, 36(sp)                      # 4-byte Folded Reload
	add	a1, s3, a0
	add	a3, a1, s2
	add	a5, s3, t4
	add	t3, s3, s7
	mv	a1, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, s3, ra
	flw	fs9, 0(a5)
	flw	fs10, 0(t3)
	flw	fs11, 0(a1)
	lw	t3, 32(sp)                      # 4-byte Folded Reload
	add	a1, t3, a0
	add	a3, a1, s2
	add	a4, t3, t4
	add	a5, t3, s7
	mv	a1, a6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, t3, ra
	flw	fs9, 0(a4)
	flw	fs10, 0(a5)
	flw	fs11, 0(a1)
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s6
	add	a3, s9, a0
	add	a3, a3, s2
	add	a4, s9, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, s9, s7
	flw	fs9, 0(a4)
	add	a3, s9, ra
	flw	fs10, 0(a1)
	flw	fs11, 0(a3)
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s6
	add	a3, s10, a0
	add	a3, a3, s2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, s10, t4
	flw	fs9, 0(a1)
	add	a1, s10, s7
	flw	fs10, 0(a1)
	add	a1, s10, ra
	flw	fs11, 0(a1)
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s6
	add	a0, s11, a0
	add	a0, a0, s2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	flw	fs8, 0(a0)
	add	t4, s11, t4
	flw	fs9, 0(t4)
	add	s7, s11, s7
	flw	fs10, 0(s7)
	add	ra, s11, ra
	flw	fs11, 0(ra)
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	sub	a1, a0, s6
	slli	t6, t6, 4
	andi	a0, t6, -32
	slli	s8, s8, 2
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	add	a0, a3, a0
	add	a0, a0, s8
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
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_5
# %bb.11:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_7 Depth=1
	csrr	a1, tmask
	lw	a3, 20(sp)                      # 4-byte Folded Reload
	mv	a4, a7
.LBB0_12:                               # %.preheader
                                        #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -512(a3)
	add	a4, a4, t0
	sltiu	a5, a4, 128
	fsw	fa5, 0(a3)
	add	a3, a3, t1
	vx_pred	a5, a1
	bnez	a5, .LBB0_12
# %bb.13:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t5, s0
	#NO_APP
	csrr	a1, tmask
	lw	a3, 24(sp)                      # 4-byte Folded Reload
	mv	a4, a7
	lw	t3, 88(sp)                      # 4-byte Folded Reload
	lw	s2, 80(sp)                      # 4-byte Folded Reload
.LBB0_14:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	a5, a3, s5
	flw	fa5, 0(a5)
	add	a4, a4, t0
	sltiu	a5, a4, 128
	fsw	fa5, 0(a3)
	add	a3, a3, t1
	vx_pred	a5, a1
	bnez	a5, .LBB0_14
	j	.LBB0_6
.LBB0_15:                               # %.loopexit7.loopexit
	lw	a5, 0(sp)                       # 4-byte Folded Reload
.LBB0_16:                               # %.loopexit7
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	vx_split_n	a0, a1
	beqz	a1, .LBB0_21
# %bb.17:
	#APP
	csrr	a3, 3286
	#NO_APP
	#APP
	csrr	a4, 3287
	#NO_APP
	lw	a2, 96(sp)                      # 4-byte Folded Reload
	lw	a1, 24(a2)
	lw	a2, 28(a2)
	add	t2, t2, a5
	slli	a3, a3, 4
	slli	a4, a4, 3
	csrr	a5, tmask
	j	.LBB0_19
.LBB0_18:                               # %join_stub
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	t3
	add	a7, a7, t0
	add	t2, t2, t1
	sltiu	a6, a7, 128
	xori	a6, a6, 1
	vx_pred_n	a6, a5
	bnez	a6, .LBB0_21
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	srli	a6, a7, 3
	andi	t3, a7, 7
	or	t4, a6, a3
	or	a6, t3, a4
	slt	t3, t4, a1
	slt	t5, a6, a2
	and	t5, t3, t5
	vx_split_n	t3, t5
	beqz	t5, .LBB0_18
# %bb.20:                               #   in Loop: Header=BB0_19 Depth=1
	lw	t5, 96(sp)                      # 4-byte Folded Reload
	lw	t5, 16(t5)
	flw	fa5, 0(t2)
	mul	t4, t4, a2
	slli	t4, t4, 2
	add	t4, t5, t4
	slli	a6, a6, 2
	add	a6, t4, a6
	fsw	fa5, 0(a6)
	j	.LBB0_18
.LBB0_21:                               # %join_stub26
	vx_join	a0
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
