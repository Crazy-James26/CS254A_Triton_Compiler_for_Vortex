	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -144
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	a0, 56(sp)
	#APP
	csrr	s4, 3283
	#NO_APP
	#APP
	csrr	a3, 3289
	#NO_APP
	#APP
	csrr	a1, 3295
	#NO_APP
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	sltiu	s7, s4, 128
	vx_split_n	a1, s7
	slli	a4, a3, 2
	beqz	s7, .LBB0_3
# %bb.1:                                # %.preheader22.preheader
	slli	a2, s4, 2
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	add	a2, a5, a2
	csrr	a7, tmask
	mv	t0, s4
.LBB0_2:                                # %.preheader22
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	t0, t0, a3
	add	a2, a2, a4
	sltiu	t1, t0, 128
	vx_pred	t1, a7
	bnez	t1, .LBB0_2
.LBB0_3:                                # %join_stub70
	slli	a2, s4, 2
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	vx_join	a1
	#APP
	csrr	t0, 3280
	#NO_APP
	#APP
	csrr	t1, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	t6, 32(a0)
	addi	a1, t6, 15
	li	a2, 16
	blt	a1, a2, .LBB0_29
# %bb.4:
	li	t2, 0
	srli	a1, s4, 2
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	addi	t3, a5, 1792
	lui	a2, 131072
	slli	a7, s4, 1
	slli	s0, a3, 1
	lw	a6, 52(sp)                      # 4-byte Folded Reload
	add	a6, a5, a6
	slli	a1, a1, 7
	addi	a2, a2, -4
	add	a7, a7, a5
	sw	a6, 24(sp)                      # 4-byte Folded Spill
	addi	a6, a6, 1920
	sw	a6, 20(sp)                      # 4-byte Folded Spill
	add	a1, a5, a1
	and	a2, s4, a2
	sw	a2, 44(sp)                      # 4-byte Folded Spill
	addi	a2, a7, 512
	sw	a2, 16(sp)                      # 4-byte Folded Spill
	addi	s6, a7, 1024
	addi	a2, a7, 1152
	sw	a2, 12(sp)                      # 4-byte Folded Spill
	addi	a2, a1, 1280
	sw	a2, 40(sp)                      # 4-byte Folded Spill
	addi	a2, a1, 512
	sw	a2, 36(sp)                      # 4-byte Folded Spill
	addi	a1, a1, 528
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	sltiu	a1, s4, 256
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
.LBB0_6:                                # %join_stub63
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	t6, 32(a0)
	addi	t2, t2, 1
	addi	a1, t6, 15
	srai	a2, a1, 31
	srli	a2, a2, 28
	add	a1, a1, a2
	srai	a1, a1, 4
	bge	t2, a1, .LBB0_29
.LBB0_7:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_10 Depth 2
                                        #     Child Loop BB0_15 Depth 2
                                        #     Child Loop BB0_19 Depth 2
                                        #     Child Loop BB0_22 Depth 2
                                        #     Child Loop BB0_26 Depth 2
                                        #     Child Loop BB0_28 Depth 2
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	vx_split_n	t5, a2
	slli	a1, t2, 4
	beqz	a2, .LBB0_12
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	csrr	s8, 3286
	#NO_APP
	lw	s1, 24(a0)
	csrr	s3, tmask
	slli	s8, s8, 4
	lw	s9, 16(sp)                      # 4-byte Folded Reload
	mv	s10, s4
	j	.LBB0_10
.LBB0_9:                                # %join_stub68
                                        #   in Loop: Header=BB0_10 Depth=2
	vx_join	a7
	sh	a2, 0(s9)
	add	s10, s10, a3
	add	s9, s9, s0
	sltiu	a2, s10, 256
	xori	a2, a2, 1
	vx_pred_n	a2, s3
	bnez	a2, .LBB0_12
.LBB0_10:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a2, 0
	srli	a7, s10, 4
	andi	t4, s10, 15
	or	s11, a7, s8
	or	t4, t4, a1
	slt	a7, s11, s1
	slt	ra, t4, t6
	and	ra, a7, ra
	vx_split_n	a7, ra
	beqz	ra, .LBB0_9
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=2
	lw	a2, 0(a0)
	mul	s11, s11, t6
	slli	s11, s11, 1
	add	a2, a2, s11
	slli	t4, t4, 1
	add	a2, a2, t4
	lh	a2, 0(a2)
	j	.LBB0_9
.LBB0_12:                               # %join_stub69
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	vx_split_n	t5, s7
	beqz	s7, .LBB0_17
# %bb.13:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	csrr	s3, 3287
	#NO_APP
	lw	t6, 28(a0)
	lw	s1, 32(a0)
	slli	s3, s3, 3
	csrr	s8, tmask
	mv	s9, s6
	mv	s10, s4
	j	.LBB0_15
.LBB0_14:                               # %join_stub66
                                        #   in Loop: Header=BB0_15 Depth=2
	vx_join	a7
	sh	a2, 0(s9)
	add	s10, s10, a3
	add	s9, s9, s0
	sltiu	a2, s10, 128
	xori	a2, a2, 1
	vx_pred_n	a2, s8
	bnez	a2, .LBB0_17
.LBB0_15:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a2, 0
	srli	a7, s10, 3
	andi	t4, s10, 7
	or	s11, a7, a1
	or	t4, t4, s3
	slt	a7, s11, s1
	slt	ra, t4, t6
	and	ra, a7, ra
	vx_split_n	a7, ra
	beqz	ra, .LBB0_14
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=2
	lw	a2, 8(a0)
	mul	s11, s11, t6
	slli	s11, s11, 1
	add	a2, a2, s11
	slli	t4, t4, 1
	add	a2, a2, t4
	lh	a2, 0(a2)
	j	.LBB0_14
.LBB0_17:                               # %join_stub67
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	#APP
	csrr	s9, tid
	#NO_APP
	srli	a1, s9, 1
	andi	s8, s9, 1
	lw	a2, 44(sp)                      # 4-byte Folded Reload
	add	a2, a1, a2
	addi	a7, s8, 2
	addi	t4, s8, 4
	addi	t5, s8, 6
	slli	a2, a2, 3
	or	t6, a2, s8
	addi	s1, a2, 16
	or	s3, a2, a7
	or	s10, a2, t4
	or	a2, a2, t5
	slli	t6, t6, 2
	or	a7, s1, a7
	or	t4, s1, t4
	or	t5, s1, t5
	or	s1, s1, s8
	slli	s3, s3, 2
	slli	s10, s10, 2
	slli	a2, a2, 2
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	add	t6, a5, t6
	slli	s1, s1, 2
	add	s3, a5, s3
	slli	a7, a7, 2
	add	s10, a5, s10
	slli	t4, t4, 2
	add	a2, a5, a2
	slli	t5, t5, 2
	add	s1, a5, s1
	add	a7, a5, a7
	add	t4, a5, t4
	add	t5, a5, t5
	flw	ft0, 0(t6)
	flw	ft1, 0(s1)
	flw	ft2, 0(s3)
	flw	ft3, 0(a7)
	flw	ft4, 0(s10)
	flw	ft5, 0(t4)
	flw	ft6, 0(a2)
	flw	ft7, 0(t5)
	sltiu	s3, s4, 64
	vx_split_n	t5, s3
	beqz	s3, .LBB0_20
# %bb.18:                               # %.preheader17.preheader
                                        #   in Loop: Header=BB0_7 Depth=1
	csrr	t6, tmask
	mv	s1, s6
	lw	t4, 52(sp)                      # 4-byte Folded Reload
	mv	a7, s4
.LBB0_19:                               # %.preheader17
                                        #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	a2, a7, 3
	lh	a6, 0(s1)
	slli	s2, a7, 29
	andi	s5, a2, 4
	srli	s2, s2, 30
	or	s2, s5, s2
	andi	s5, t4, 4
	add	a7, a7, a3
	add	t4, t4, a4
	add	s1, s1, s0
	andi	a2, a2, 3
	or	a2, s5, a2
	sltiu	s5, a7, 64
	slli	s2, s2, 3
	or	a2, s2, a2
	slli	a2, a2, 1
	add	a2, t3, a2
	sh	a6, 0(a2)
	vx_pred	s5, t6
	bnez	s5, .LBB0_19
.LBB0_20:                               # %join_stub65
                                        #   in Loop: Header=BB0_7 Depth=1
	slli	a2, s9, 1
	slli	a1, a1, 4
	andi	s11, a2, 2
	or	a2, a1, s11
	addi	ra, a2, 4
	addi	t6, a2, 32
	addi	s1, a2, 36
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	slli	s11, s11, 1
	slli	s10, a1, 1
	slli	ra, ra, 1
	slli	t6, t6, 1
	slli	s1, s1, 1
	lw	t4, 36(sp)                      # 4-byte Folded Reload
	add	a1, t4, s11
	add	a2, t4, ra
	add	a7, t4, t6
	add	t4, t4, s1
	add	a1, a1, s10
	flw	fs8, 0(a1)
	flw	fs9, 0(a2)
	flw	fs10, 0(a7)
	flw	fs11, 0(t4)
	#APP
	csrr	a1, ng
	#NO_APP
	sub	a1, t3, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	vx_split_n	t5, s3
	beqz	s3, .LBB0_24
# %bb.21:                               # %.preheader15.preheader
                                        #   in Loop: Header=BB0_7 Depth=1
	mv	a5, s6
	mv	s6, s7
	csrr	s3, tmask
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	a7, 52(sp)                      # 4-byte Folded Reload
	mv	a2, s4
.LBB0_22:                               # %.preheader15
                                        #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	s2, a2, 3
	lh	s7, 0(t4)
	slli	a6, a2, 29
	andi	s5, s2, 4
	srli	a6, a6, 30
	or	a6, s5, a6
	andi	s5, a7, 4
	add	a2, a2, a3
	add	a7, a7, a4
	add	t4, t4, s0
	andi	s2, s2, 3
	or	s2, s5, s2
	sltiu	s5, a2, 64
	slli	a6, a6, 3
	or	a6, a6, s2
	slli	a6, a6, 1
	add	a6, t3, a6
	sh	s7, 0(a6)
	vx_pred	s5, s3
	bnez	s5, .LBB0_22
# %bb.23:                               # %.loopexit16.loopexit
                                        #   in Loop: Header=BB0_7 Depth=1
	mv	s7, s6
	mv	s6, a5
.LBB0_24:                               # %join_stub64
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	t5
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	add	s11, a2, s11
	add	ra, a2, ra
	add	t6, a2, t6
	add	s1, a2, s1
	slli	s9, s9, 4
	add	s10, s11, s10
	flw	fs8, 0(s10)
	flw	fs9, 0(ra)
	flw	fs10, 0(t6)
	flw	fs11, 0(s1)
	slli	s8, s8, 2
	andi	a2, s9, -32
	lw	a5, 40(sp)                      # 4-byte Folded Reload
	add	s8, a5, s8
	add	a2, s8, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t0, t1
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
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	vx_split_n	a1, s7
	beqz	s7, .LBB0_5
# %bb.25:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_7 Depth=1
	csrr	a2, tmask
	lw	a7, 20(sp)                      # 4-byte Folded Reload
	mv	t4, s4
.LBB0_26:                               # %.preheader
                                        #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -640(a7)
	add	t4, t4, a3
	sltiu	a6, t4, 128
	fsw	fa5, 0(a7)
	add	a7, a7, a4
	vx_pred	a6, a2
	bnez	a6, .LBB0_26
# %bb.27:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	csrr	a2, tmask
	lw	a7, 24(sp)                      # 4-byte Folded Reload
	mv	t4, s4
.LBB0_28:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 1920(a7)
	add	t4, t4, a3
	sltiu	a6, t4, 128
	fsw	fa5, 0(a7)
	add	a7, a7, a4
	vx_pred	a6, a2
	bnez	a6, .LBB0_28
	j	.LBB0_6
.LBB0_29:                               # %.loopexit21
	vx_split_n	a1, s7
	beqz	s7, .LBB0_34
# %bb.30:
	#APP
	csrr	a7, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a6, 24(a0)
	lw	t0, 28(a0)
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	add	a5, a5, a2
	slli	a7, a7, 4
	slli	t1, t1, 3
	csrr	t2, tmask
	j	.LBB0_32
.LBB0_31:                               # %join_stub
                                        #   in Loop: Header=BB0_32 Depth=1
	vx_join	t3
	add	s4, s4, a3
	add	a5, a5, a4
	sltiu	a2, s4, 128
	xori	a2, a2, 1
	vx_pred_n	a2, t2
	bnez	a2, .LBB0_34
.LBB0_32:                               # =>This Inner Loop Header: Depth=1
	srli	a2, s4, 3
	andi	t3, s4, 7
	or	t4, a2, a7
	or	a2, t3, t1
	slt	t3, t4, a6
	slt	t5, a2, t0
	and	t5, t3, t5
	vx_split_n	t3, t5
	beqz	t5, .LBB0_31
# %bb.33:                               #   in Loop: Header=BB0_32 Depth=1
	lw	t5, 16(a0)
	flw	fa5, 0(a5)
	mul	t4, t4, t0
	slli	t4, t4, 2
	add	t4, t5, t4
	slli	a2, a2, 2
	add	a2, t4, a2
	fsw	fa5, 0(a2)
	j	.LBB0_31
.LBB0_34:                               # %join_stub62
	vx_join	a1
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 144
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
