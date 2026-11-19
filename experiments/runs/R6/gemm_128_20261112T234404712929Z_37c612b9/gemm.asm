	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -224
	sw	ra, 220(sp)                     # 4-byte Folded Spill
	sw	a0, 172(sp)
	lw	s6, 0(a0)
	lw	t0, 8(a0)
	lw	s0, 16(a0)
	lw	a3, 24(a0)
	lw	a4, 28(a0)
	lw	t1, 32(a0)
	sw	s6, 168(sp)
	sw	t0, 164(sp)
	sw	s0, 160(sp)
	sw	a3, 156(sp)
	sw	a4, 152(sp)
	sw	t1, 148(sp)
	#APP
	csrr	t2, 3286
	#NO_APP
	sw	t2, 144(sp)
	#APP
	csrr	t3, 3287
	#NO_APP
	sw	t3, 140(sp)
	#APP
	csrr	s9, 3283
	#NO_APP
	#APP
	csrr	a5, 3289
	#NO_APP
	#APP
	csrr	a1, 3295
	#NO_APP
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	sltiu	s1, s9, 128
	vx_split_n	a1, s1
	slli	a6, a5, 2
	beqz	s1, .LBB0_3
# %bb.1:                                # %.preheader.preheader
	slli	a2, s9, 2
	lw	a7, 120(sp)                     # 4-byte Folded Reload
	add	a2, a7, a2
	csrr	t4, tmask
	mv	t5, s9
.LBB0_2:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	add	t5, t5, a5
	add	a2, a2, a6
	sltiu	t6, t5, 128
	vx_pred	t6, t4
	bnez	t6, .LBB0_2
.LBB0_3:                                # %join_stub39
	slli	a2, s9, 2
	sw	a2, 16(sp)                      # 4-byte Folded Spill
	vx_join	a1
	#APP
	csrr	s7, 3280
	#NO_APP
	#APP
	csrr	s8, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s7, s8
	#NO_APP
	addi	a1, t1, 63
	li	a2, 64
	slli	t2, t2, 4
	slli	t3, t3, 3
	blt	a1, a2, .LBB0_17
# %bb.4:
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	li	s4, 0
	srai	a2, a1, 31
	lw	a7, 120(sp)                     # 4-byte Folded Reload
	addi	t4, a7, 512
	addi	t5, a7, 2047
	lui	t6, 131072
	srli	s0, s9, 2
	slli	s1, s9, 1
	srli	a2, a2, 26
	addi	s3, t5, 513
	addi	t6, t6, -4
	slli	s2, s0, 7
	slli	s0, s0, 9
	addi	s5, t5, 641
	sw	s5, 104(sp)                     # 4-byte Folded Spill
	addi	s5, t5, 769
	sw	s5, 100(sp)                     # 4-byte Folded Spill
	addi	s5, t5, 897
	sw	s5, 96(sp)                      # 4-byte Folded Spill
	addi	s5, t5, 1025
	sw	s5, 92(sp)                      # 4-byte Folded Spill
	addi	s5, t5, 1153
	sw	s5, 88(sp)                      # 4-byte Folded Spill
	addi	s5, t5, 1281
	sw	s5, 84(sp)                      # 4-byte Folded Spill
	addi	t5, t5, 1409
	sw	t5, 80(sp)                      # 4-byte Folded Spill
	add	s1, t4, s1
	sw	s1, 12(sp)                      # 4-byte Folded Spill
	add	a1, a1, a2
	and	a2, s9, t6
	sw	a2, 76(sp)                      # 4-byte Folded Spill
	add	a7, a7, s2
	sw	a7, 72(sp)                      # 4-byte Folded Spill
	add	t4, t4, s0
	srai	a1, a1, 6
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	addi	a0, t4, 16
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	addi	a0, t4, 32
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	addi	a0, t4, 48
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	addi	a0, t4, 64
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	addi	a0, t4, 80
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	addi	a0, t4, 96
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	sw	t4, 68(sp)                      # 4-byte Folded Spill
	addi	a0, t4, 112
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	slli	s10, a5, 1
	sw	s6, 116(sp)                     # 4-byte Folded Spill
	sw	t0, 112(sp)                     # 4-byte Folded Spill
	sw	s8, 108(sp)                     # 4-byte Folded Spill
	sw	s9, 56(sp)                      # 4-byte Folded Spill
	sw	a3, 48(sp)                      # 4-byte Folded Spill
	sw	t2, 40(sp)                      # 4-byte Folded Spill
	sw	t3, 32(sp)                      # 4-byte Folded Spill
	j	.LBB0_6
.LBB0_5:                                # %join_stub36
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s7, s8
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	srli	t6, a0, 1
	andi	a7, a0, 1
	sw	a0, 132(sp)                     # 4-byte Folded Spill
	slli	s0, a0, 2
	lw	t4, 76(sp)                      # 4-byte Folded Reload
	add	t4, t6, t4
	addi	s1, a7, 2
	addi	s4, a7, 4
	addi	s5, a7, 6
	andi	s0, s0, 4
	slli	t6, t6, 7
	slli	t4, t4, 3
	or	a1, t6, s0
	lw	a2, 68(sp)                      # 4-byte Folded Reload
	add	a0, a2, s0
	sw	a0, 124(sp)                     # 4-byte Folded Spill
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	add	s6, a0, s0
	lw	a3, 52(sp)                      # 4-byte Folded Reload
	add	t5, a3, s0
	mv	t2, a7
	sw	a7, 128(sp)                     # 4-byte Folded Spill
	or	s2, t4, a7
	addi	s8, t4, 16
	or	a7, t4, s1
	slli	s2, s2, 2
	mv	t0, s7
	lw	s7, 120(sp)                     # 4-byte Folded Reload
	add	s2, s7, s2
	flw	ft0, 0(s2)
	or	ra, t4, s4
	or	s11, t4, s5
	or	s2, s8, s1
	or	t4, s8, s4
	or	s1, s8, s5
	or	s4, s8, t2
	slli	s4, s4, 2
	add	s4, s7, s4
	flw	ft1, 0(s4)
	lw	t2, 44(sp)                      # 4-byte Folded Reload
	add	s9, t2, s0
	slli	a7, a7, 2
	add	a7, s7, a7
	flw	ft2, 0(a7)
	lw	t3, 36(sp)                      # 4-byte Folded Reload
	add	s8, t3, s0
	lw	a7, 124(sp)                     # 4-byte Folded Reload
	add	a7, a7, t6
	slli	s2, s2, 2
	add	s2, s7, s2
	flw	ft3, 0(s2)
	addi	s2, a1, 8
	slli	ra, ra, 2
	add	ra, s7, ra
	flw	ft4, 0(ra)
	addi	s5, a1, 256
	addi	s4, a1, 264
	slli	s11, s11, 2
	slli	t4, t4, 2
	add	t4, s7, t4
	flw	ft5, 0(t4)
	add	a1, a2, s2
	add	s11, s7, s11
	flw	ft6, 0(s11)
	add	t4, a2, s5
	slli	s1, s1, 2
	add	s1, s7, s1
	mv	s7, t0
	flw	ft7, 0(s1)
	#APP
	csrr	s1, ng
	#NO_APP
	flw	fs8, 0(a7)
	add	a7, a2, s4
	flw	fs9, 0(a1)
	flw	fs10, 0(t4)
	flw	fs11, 0(a7)
	add	s6, s6, t6
	add	a7, a0, s2
	sub	a1, s3, s1
	add	t4, a0, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s6)
	add	a1, a0, s4
	flw	fs9, 0(a7)
	flw	fs10, 0(t4)
	flw	fs11, 0(a1)
	add	t5, t5, t6
	add	a7, a3, s2
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s1
	add	t4, a3, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t5)
	add	a1, a3, s4
	flw	fs9, 0(a7)
	flw	fs10, 0(t4)
	flw	fs11, 0(a1)
	add	s9, s9, t6
	add	a7, t2, s2
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s1
	add	t4, t2, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s9)
	add	a1, t2, s4
	flw	fs9, 0(a7)
	flw	fs10, 0(t4)
	flw	fs11, 0(a1)
	add	s8, s8, t6
	add	a7, t3, s2
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s1
	add	t4, t3, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s8)
	lw	s8, 108(sp)                     # 4-byte Folded Reload
	add	a1, t3, s4
	flw	fs9, 0(a7)
	flw	fs10, 0(t4)
	flw	fs11, 0(a1)
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	add	a1, a0, s0
	add	a7, a1, t6
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s1
	add	t4, a0, s2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a7)
	add	a1, a0, s5
	flw	fs9, 0(t4)
	add	a7, a0, s4
	flw	fs10, 0(a1)
	flw	fs11, 0(a7)
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	add	a7, a0, s0
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s1
	add	a7, a7, t6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a7)
	add	a1, a0, s2
	flw	fs9, 0(a1)
	add	a1, a0, s5
	flw	fs10, 0(a1)
	add	a1, a0, s4
	flw	fs11, 0(a1)
	lw	a0, 20(sp)                      # 4-byte Folded Reload
	add	s0, a0, s0
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s1
	add	t6, s0, t6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t6)
	add	a2, a0, s2
	flw	fs9, 0(a2)
	add	s5, a0, s5
	flw	fs10, 0(s5)
	add	s4, a0, s4
	flw	fs11, 0(s4)
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 4
	andi	a1, a1, -32
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 2
	lw	a7, 72(sp)                      # 4-byte Folded Reload
	add	a7, a7, a1
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s1
	add	a2, a7, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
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
	.insn r 11, 4, 0, zero, t0, s8
	#NO_APP
	lw	s4, 136(sp)                     # 4-byte Folded Reload
	addi	s4, s4, 1
	lw	s6, 116(sp)                     # 4-byte Folded Reload
	lw	t0, 112(sp)                     # 4-byte Folded Reload
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	lw	s9, 56(sp)                      # 4-byte Folded Reload
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	lw	t2, 40(sp)                      # 4-byte Folded Reload
	lw	t3, 32(sp)                      # 4-byte Folded Reload
	beq	s4, a1, .LBB0_16
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_14 Depth 2
	sltiu	t4, s9, 1024
	vx_split_n	a2, t4
	sw	s4, 136(sp)                     # 4-byte Folded Spill
	slli	a1, s4, 6
	beqz	t4, .LBB0_11
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	csrr	t4, tmask
	lw	t5, 12(sp)                      # 4-byte Folded Reload
	mv	t6, s9
	j	.LBB0_9
.LBB0_8:                                # %join_stub37
                                        #   in Loop: Header=BB0_9 Depth=2
	vx_join	s1
	sh	s0, 0(t5)
	add	t6, t6, a5
	add	t5, t5, s10
	sltiu	s0, t6, 1024
	xori	s0, s0, 1
	vx_pred_n	s0, t4
	bnez	s0, .LBB0_11
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s0, 0
	srli	s1, t6, 6
	andi	s2, t6, 63
	or	s4, s1, t2
	or	s2, s2, a1
	slt	s1, s4, a3
	slt	s5, s2, t1
	and	s5, s1, s5
	vx_split_n	s1, s5
	beqz	s5, .LBB0_8
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=2
	mul	s0, s4, t1
	slli	s0, s0, 1
	add	s0, s6, s0
	slli	s2, s2, 1
	add	s0, s0, s2
	lh	s0, 0(s0)
	j	.LBB0_8
.LBB0_11:                               # %join_stub38
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, s7, s8
	#NO_APP
	sltiu	t4, s9, 512
	vx_split_n	a2, t4
	beqz	t4, .LBB0_5
# %bb.12:                               #   in Loop: Header=BB0_6 Depth=1
	csrr	t4, tmask
	lw	t5, 16(sp)                      # 4-byte Folded Reload
	mv	t6, s9
	j	.LBB0_14
.LBB0_13:                               # %join_stub35
                                        #   in Loop: Header=BB0_14 Depth=2
	vx_join	s4
	andi	a7, s1, 60
	andi	s1, s1, 3
	srli	s2, s2, 1
	or	a7, a7, s2
	andi	s2, t5, 4
	add	t6, t6, a5
	add	t5, t5, a6
	or	s1, s2, s1
	sltiu	s2, t6, 512
	slli	a7, a7, 3
	xori	s2, s2, 1
	or	a7, a7, s1
	slli	a7, a7, 1
	add	a7, s3, a7
	sh	s0, 0(a7)
	vx_pred_n	s2, t4
	bnez	s2, .LBB0_5
.LBB0_14:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s0, 0
	srli	s1, t6, 3
	andi	s2, t6, 7
	or	s6, s1, a1
	or	s5, s2, t3
	slt	a7, s6, t1
	slt	s4, s5, a4
	and	a7, a7, s4
	vx_split_n	s4, a7
	beqz	a7, .LBB0_13
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=2
	mul	a7, s6, a4
	slli	a7, a7, 1
	add	a7, t0, a7
	slli	s5, s5, 1
	add	a7, a7, s5
	lh	s0, 0(a7)
	j	.LBB0_13
.LBB0_16:                               # %.loopexit21.loopexit
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
.LBB0_17:                               # %.loopexit21
	vx_split_n	a1, s1
	beqz	s1, .LBB0_22
# %bb.18:
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	lw	a7, 16(sp)                      # 4-byte Folded Reload
	add	a2, a2, a7
	csrr	a7, tmask
	j	.LBB0_20
.LBB0_19:                               # %join_stub
                                        #   in Loop: Header=BB0_20 Depth=1
	vx_join	t1
	add	s9, s9, a5
	add	a2, a2, a6
	sltiu	t0, s9, 128
	xori	t0, t0, 1
	vx_pred_n	t0, a7
	bnez	t0, .LBB0_22
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	srli	t0, s9, 3
	andi	t1, s9, 7
	or	t4, t0, t2
	or	t0, t1, t3
	slt	t1, t4, a3
	slt	t5, t0, a4
	and	t5, t1, t5
	vx_split_n	t1, t5
	beqz	t5, .LBB0_19
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=1
	mul	t4, t4, a4
	flw	fa5, 0(a2)
	slli	t4, t4, 2
	add	t4, s0, t4
	slli	t0, t0, 2
	add	t0, t4, t0
	fsw	fa5, 0(t0)
	j	.LBB0_19
.LBB0_22:                               # %join_stub34
	vx_join	a1
	lw	ra, 220(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 224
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
