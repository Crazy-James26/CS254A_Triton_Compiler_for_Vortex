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
	sw	a0, 176(sp)
	lw	a5, 0(a0)
	lw	s11, 8(a0)
	lw	t1, 16(a0)
	lw	a2, 24(a0)
	lw	s2, 28(a0)
	lw	a7, 32(a0)
	sw	a5, 172(sp)
	sw	s11, 168(sp)
	sw	t1, 164(sp)
	sw	a2, 160(sp)
	sw	s2, 156(sp)
	sw	a7, 152(sp)
	#APP
	csrr	t4, 3286
	#NO_APP
	sw	t4, 148(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 144(sp)
	#APP
	csrr	s8, 3283
	#NO_APP
	#APP
	csrr	a4, 3295
	#NO_APP
	li	a1, 127
	slli	a6, s8, 2
	sub	a3, a1, s8
	add	a1, a4, a6
	srli	a3, a3, 4
	sw	a4, 112(sp)                     # 4-byte Folded Spill
	sw	a6, 108(sp)                     # 4-byte Folded Spill
	add	a4, a6, a4
	slli	a3, a3, 6
	add	a3, a3, a4
	addi	a3, a3, 64
	csrr	a4, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a1)
	addi	a1, a1, 64
	xor	t0, a1, a3
	seqz	t0, t0
	vx_pred_n	t0, a4
	beqz	t0, .LBB0_1
# %bb.2:
	#APP
	csrr	t6, 3280
	#NO_APP
	#APP
	csrr	s10, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t6, s10
	#NO_APP
	addi	a1, a7, 63
	li	a3, 63
	srli	a4, s8, 3
	sw	a4, 104(sp)                     # 4-byte Folded Spill
	bge	a3, a1, .LBB0_13
# %bb.3:
	sw	t1, 4(sp)                       # 4-byte Folded Spill
	li	t5, 0
	srai	a4, a1, 31
	lw	a6, 112(sp)                     # 4-byte Folded Reload
	addi	a3, a6, 512
	slli	t4, t4, 4
	addi	t0, a6, 2047
	slli	t1, a0, 3
	andi	t2, s8, 12
	sw	t2, 88(sp)                      # 4-byte Folded Spill
	slli	t2, s8, 5
	andi	t3, s8, 7
	slli	s0, s8, 7
	slli	s5, s8, 1
	lw	s1, 104(sp)                     # 4-byte Folded Reload
	mul	s6, s2, s1
	slli	a0, a0, 4
	slli	s1, s2, 7
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	li	s7, 511
	srli	a4, a4, 26
	addi	s3, t0, 513
	andi	t2, t2, 384
	andi	s0, s0, 1536
	or	s1, t3, t1
	srli	s4, t3, 1
	addi	t1, t0, 641
	sw	t1, 80(sp)                      # 4-byte Folded Spill
	addi	t1, t0, 769
	sw	t1, 76(sp)                      # 4-byte Folded Spill
	addi	t1, t0, 897
	sw	t1, 72(sp)                      # 4-byte Folded Spill
	addi	t1, t0, 1025
	sw	t1, 68(sp)                      # 4-byte Folded Spill
	addi	t1, t0, 1153
	sw	t1, 64(sp)                      # 4-byte Folded Spill
	addi	t1, t0, 1281
	sw	t1, 60(sp)                      # 4-byte Folded Spill
	addi	t0, t0, 1409
	sw	t0, 56(sp)                      # 4-byte Folded Spill
	add	s5, a3, s5
	sw	s5, 52(sp)                      # 4-byte Folded Spill
	slli	s6, s6, 1
	slli	t3, t3, 1
	sub	t0, s7, s8
	add	a1, a1, a4
	add	a6, a6, t2
	sw	a6, 48(sp)                      # 4-byte Folded Spill
	add	s0, a3, s0
	add	a0, a0, t3
	srli	a3, t0, 4
	srai	a1, a1, 6
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	addi	a1, s0, 16
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	addi	a1, s0, 32
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	addi	a1, s0, 48
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	addi	a1, s0, 64
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	addi	a1, s0, 80
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	add	a0, s6, a0
	addi	a1, s0, 96
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	add	s11, s11, a0
	sw	s0, 44(sp)                      # 4-byte Folded Spill
	addi	a0, s0, 112
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	slli	a3, a3, 6
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	add	a3, a3, a0
	li	a0, 0
	addi	ra, a3, 64
	slli	a3, s2, 2
	sw	s8, 100(sp)                     # 4-byte Folded Spill
	sw	t6, 96(sp)                      # 4-byte Folded Spill
	sw	s10, 92(sp)                     # 4-byte Folded Spill
	sw	a5, 28(sp)                      # 4-byte Folded Spill
	j	.LBB0_5
.LBB0_4:                                #   in Loop: Header=BB0_5 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s10
	#NO_APP
	#APP
	csrr	a1, tid
	#NO_APP
	srli	a0, a1, 1
	andi	a6, a1, 1
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 2
	lw	t1, 88(sp)                      # 4-byte Folded Reload
	add	t1, a0, t1
	addi	a4, a6, 2
	addi	s0, a6, 4
	addi	s5, a6, 6
	andi	t2, a1, 4
	slli	s9, a0, 7
	slli	t1, t1, 3
	or	a1, s9, t2
	lw	t3, 44(sp)                      # 4-byte Folded Reload
	add	s8, t3, t2
	lw	t0, 36(sp)                      # 4-byte Folded Reload
	add	a0, t0, t2
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	lw	a5, 32(sp)                      # 4-byte Folded Reload
	add	a0, a5, t2
	sw	a0, 116(sp)                     # 4-byte Folded Spill
	mv	a0, a6
	sw	a6, 128(sp)                     # 4-byte Folded Spill
	or	s6, t1, a6
	addi	s10, t1, 16
	or	a6, t1, a4
	slli	s6, s6, 2
	lw	t6, 112(sp)                     # 4-byte Folded Reload
	add	s6, t6, s6
	flw	ft0, 0(s6)
	or	s6, t1, s0
	or	s11, t1, s5
	or	s7, s10, a4
	or	t1, s10, s0
	or	s0, s10, s5
	or	a4, s10, a0
	slli	a4, a4, 2
	add	a4, t6, a4
	flw	ft1, 0(a4)
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	mv	s10, t2
	sw	t2, 124(sp)                     # 4-byte Folded Spill
	add	a4, a0, t2
	slli	a6, a6, 2
	add	a6, t6, a6
	flw	ft2, 0(a6)
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	add	s10, t2, s10
	add	a6, s8, s9
	slli	s7, s7, 2
	add	s7, t6, s7
	flw	ft3, 0(s7)
	addi	s5, a1, 8
	slli	s6, s6, 2
	add	s6, t6, s6
	flw	ft4, 0(s6)
	addi	s7, a1, 256
	addi	s6, a1, 264
	slli	s11, s11, 2
	slli	t1, t1, 2
	add	t1, t6, t1
	flw	ft5, 0(t1)
	add	a1, t3, s5
	add	s11, t6, s11
	flw	ft6, 0(s11)
	add	t1, t3, s7
	slli	s0, s0, 2
	add	s0, t6, s0
	flw	ft7, 0(s0)
	#APP
	csrr	s0, ng
	#NO_APP
	flw	fs8, 0(a6)
	add	a6, t3, s6
	flw	fs9, 0(a1)
	flw	fs10, 0(t1)
	flw	fs11, 0(a6)
	mv	t3, s9
	lw	s8, 120(sp)                     # 4-byte Folded Reload
	add	s8, s8, s9
	add	a6, t0, s5
	sub	a1, s3, s0
	add	t1, t0, s7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s8)
	add	a1, t0, s6
	flw	fs9, 0(a6)
	flw	fs10, 0(t1)
	flw	fs11, 0(a1)
	lw	s9, 116(sp)                     # 4-byte Folded Reload
	add	s9, s9, t3
	add	a6, a5, s5
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	add	t1, a5, s7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s9)
	lw	t6, 96(sp)                      # 4-byte Folded Reload
	add	a1, a5, s6
	lw	a5, 28(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a6)
	flw	fs10, 0(t1)
	flw	fs11, 0(a1)
	add	a4, a4, t3
	add	a6, a0, s5
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	add	t1, a0, s7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, a0, s6
	flw	fs9, 0(a6)
	flw	fs10, 0(t1)
	flw	fs11, 0(a1)
	add	s10, s10, t3
	add	a4, t2, s5
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	add	a6, t2, s7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s10)
	lw	s10, 92(sp)                     # 4-byte Folded Reload
	add	a1, t2, s6
	flw	fs9, 0(a4)
	flw	fs10, 0(a6)
	flw	fs11, 0(a1)
	lw	a0, 16(sp)                      # 4-byte Folded Reload
	lw	t1, 124(sp)                     # 4-byte Folded Reload
	add	a1, a0, t1
	add	a4, a1, t3
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	add	a6, a0, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, a0, s7
	flw	fs9, 0(a6)
	add	a4, a0, s6
	flw	fs10, 0(a1)
	flw	fs11, 0(a4)
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	add	a4, a0, t1
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	add	a4, a4, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, a0, s5
	flw	fs9, 0(a1)
	add	a1, a0, s7
	flw	fs10, 0(a1)
	add	a1, a0, s6
	flw	fs11, 0(a1)
	lw	a4, 8(sp)                       # 4-byte Folded Reload
	add	t2, a4, t1
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	add	a0, t2, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a0)
	add	s5, a4, s5
	flw	fs9, 0(s5)
	add	s7, a4, s7
	flw	fs10, 0(s7)
	add	s6, a4, s6
	flw	fs11, 0(s6)
	lw	a0, 132(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 4
	andi	a0, a0, -32
	lw	t0, 128(sp)                     # 4-byte Folded Reload
	slli	t0, t0, 2
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s0
	add	a0, a0, t0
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
	.insn r 11, 4, 0, zero, t6, s10
	#NO_APP
	lw	a0, 140(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	lw	s11, 136(sp)                    # 4-byte Folded Reload
	add	s11, s11, a1
	addi	t5, t5, 64
	lw	s8, 100(sp)                     # 4-byte Folded Reload
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	beq	a0, a1, .LBB0_14
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_11 Depth 2
	sw	a0, 140(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 6
	csrr	a1, tmask
	lw	a4, 52(sp)                      # 4-byte Folded Reload
	mv	t0, s8
	j	.LBB0_7
.LBB0_6:                                # %join_stub48
                                        #   in Loop: Header=BB0_7 Depth=2
	vx_join	t2
	sh	t1, 0(a4)
	sltiu	t1, t0, 1008
	addi	t0, t0, 16
	addi	a4, a4, 32
	xori	t1, t1, 1
	vx_pred_n	t1, a1
	bnez	t1, .LBB0_9
.LBB0_7:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t1, 0
	srli	s0, t0, 6
	andi	t2, t0, 63
	add	s0, s0, t4
	or	t3, t2, a0
	slt	t2, s0, a2
	slt	s5, t3, a7
	and	s5, t2, s5
	vx_split_n	t2, s5
	beqz	s5, .LBB0_6
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=2
	mul	t1, s0, a7
	slli	t1, t1, 1
	add	t1, a5, t1
	slli	t3, t3, 1
	add	t1, t1, t3
	lh	t1, 0(t1)
	j	.LBB0_6
.LBB0_9:                                #   in Loop: Header=BB0_5 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s10
	#NO_APP
	csrr	a0, tmask
	sw	s11, 136(sp)                    # 4-byte Folded Spill
	mv	a1, s11
	lw	a4, 104(sp)                     # 4-byte Folded Reload
	lw	t0, 108(sp)                     # 4-byte Folded Reload
	j	.LBB0_11
.LBB0_10:                               # %join_stub47
                                        #   in Loop: Header=BB0_11 Depth=2
	vx_join	t2
	andi	a6, a4, 60
	andi	t2, a4, 3
	andi	t3, t0, 4
	addi	t0, t0, 64
	addi	a4, a4, 2
	add	a1, a1, a3
	or	a6, a6, s4
	or	t2, t3, t2
	xor	t3, t0, ra
	slli	a6, a6, 3
	seqz	t3, t3
	or	a6, a6, t2
	slli	a6, a6, 1
	add	a6, s3, a6
	sh	t1, 0(a6)
	vx_pred_n	t3, a0
	bnez	t3, .LBB0_4
.LBB0_11:                               #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t1, 0
	slt	a6, s1, s2
	add	t2, t5, a4
	slt	t2, t2, a7
	and	a6, a6, t2
	vx_split_n	t2, a6
	beqz	a6, .LBB0_10
# %bb.12:                               #   in Loop: Header=BB0_11 Depth=2
	lh	t1, 0(a1)
	j	.LBB0_10
.LBB0_13:
	slli	t4, t4, 4
	slli	a0, a0, 3
	andi	s1, s8, 7
	or	s1, a0, s1
	j	.LBB0_15
.LBB0_14:                               # %.loopexit.loopexit
	lw	t1, 4(sp)                       # 4-byte Folded Reload
.LBB0_15:                               # %.loopexit
	lw	a6, 112(sp)                     # 4-byte Folded Reload
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	add	a6, a6, a0
	lw	a0, 104(sp)                     # 4-byte Folded Reload
	add	t4, a0, t4
	slli	a0, s1, 2
	li	a1, 127
	sub	a4, a1, s8
	mul	a1, s2, t4
	slli	a1, a1, 2
	add	a1, a1, a0
	slli	a0, s2, 3
	add	a1, t1, a1
	csrr	a3, tmask
	srli	a4, a4, 3
	andi	a4, a4, -2
	add	a4, t4, a4
	addi	a4, a4, 2
	slt	a5, s1, s2
	j	.LBB0_17
.LBB0_16:                               # %join_stub
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	a7
	addi	a6, a6, 64
	add	a1, a1, a0
	addi	t4, t4, 2
	xor	a7, t4, a4
	seqz	a7, a7
	vx_pred_n	a7, a3
	bnez	a7, .LBB0_19
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	slt	a7, t4, a2
	and	t0, a5, a7
	vx_split_n	a7, t0
	beqz	t0, .LBB0_16
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	flw	fa5, 0(a6)
	fsw	fa5, 0(a1)
	j	.LBB0_16
.LBB0_19:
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
