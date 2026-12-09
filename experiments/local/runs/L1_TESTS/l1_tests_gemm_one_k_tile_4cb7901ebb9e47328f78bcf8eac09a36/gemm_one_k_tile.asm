	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm_one_k_tile,"axR",@progbits
	.globl	gemm_one_k_tile                 # -- Begin function gemm_one_k_tile
	.p2align	2
	.type	gemm_one_k_tile,@function
gemm_one_k_tile:                        # @gemm_one_k_tile
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	a0, 52(sp)
	lw	s7, 0(a0)
	lw	t4, 8(a0)
	lw	a1, 16(a0)
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	lw	t3, 32(a0)
	sw	s7, 48(sp)
	sw	t4, 44(sp)
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	sw	a1, 40(sp)
	sw	a2, 36(sp)
	sw	a3, 32(sp)
	sw	t3, 28(sp)
	#APP
	csrr	a5, 3286
	#NO_APP
	sw	a5, 24(sp)
	#APP
	csrr	t1, 3287
	#NO_APP
	slli	a6, t3, 3
	sw	t1, 20(sp)
	#APP
	csrr	t2, 3283
	#NO_APP
	slli	s4, a5, 4
	#APP
	csrr	a5, 3295
	#NO_APP
	csrr	a1, tmask
	addi	a4, t2, -64
	slli	a7, t2, 1
	addi	s0, t2, 48
	srli	t0, t2, 4
	addi	s3, t2, 32
	addi	s2, t2, 16
	srli	t5, s0, 4
	add	t0, t0, s4
	srli	t6, s3, 4
	srli	s1, s2, 4
	add	t5, t5, s4
	add	t6, t6, s4
	mul	a0, t3, t0
	sw	s4, 12(sp)                      # 4-byte Folded Spill
	add	s1, s1, s4
	mul	s4, t3, t5
	mul	s5, t3, t6
	slli	a0, a0, 1
	mul	s6, t3, s1
	slli	s8, s4, 1
	slli	s9, s5, 1
	add	s4, s7, a0
	slli	a0, s6, 1
	add	s5, s7, s8
	add	s6, s7, s9
	add	s7, s7, a0
	slt	s8, t2, t3
	mv	s9, a5
	j	.LBB0_2
.LBB0_1:                                # %join_stub95
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a0
	sh	s11, 96(s10)
	addi	a4, a4, 64
	add	s5, s5, a6
	addi	t5, t5, 4
	addi	t0, t0, 4
	add	s6, s6, a6
	addi	t6, t6, 4
	add	s4, s4, a6
	add	s7, s7, a6
	addi	s1, s1, 4
	addi	s9, s9, 128
	sltiu	a0, a4, 192
	xori	a0, a0, 1
	vx_pred_n	a0, a1
	bnez	a0, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	a0, 0
	slt	s10, t0, a2
	and	s11, s8, s10
	vx_split_n	s10, s11
	beqz	s11, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	a0, s4, a7
	lh	a0, 0(a0)
.LBB0_4:                                # %join_stub98
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s10
	li	s11, 0
	add	s10, s9, a7
	slt	ra, s1, a2
	sh	a0, 0(s10)
	and	ra, s8, ra
	vx_split_n	a0, ra
	beqz	ra, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	s11, s7, a7
	lh	s11, 0(s11)
.LBB0_6:                                # %join_stub97
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a0
	li	a0, 0
	sh	s11, 32(s10)
	slt	s11, t6, a2
	and	ra, s8, s11
	vx_split_n	s11, ra
	beqz	ra, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	a0, s6, a7
	lh	a0, 0(a0)
.LBB0_8:                                # %join_stub96
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s11
	li	s11, 0
	sh	a0, 64(s10)
	slt	a0, t5, a2
	and	ra, s8, a0
	vx_split_n	a0, ra
	beqz	ra, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	s11, s5, a7
	lh	s11, 0(s11)
	j	.LBB0_1
.LBB0_10:
	#APP
	csrr	s8, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s8, a7
	#NO_APP
	addi	t0, a5, 512
	slli	s1, t2, 2
	slli	t5, t1, 3
	bltz	t3, .LBB0_17
# %bb.11:
	bltz	a3, .LBB0_17
# %bb.12:
	lui	a0, 65536
	addi	a0, a0, -2
	bltu	a0, t1, .LBB0_17
# %bb.13:
	li	a0, 16
	bltu	t3, a0, .LBB0_17
# %bb.14:
	andi	a0, a3, 1
	bnez	a0, .LBB0_17
# %bb.15:
	addi	a0, t5, 8
	bltu	a3, a0, .LBB0_17
# %bb.16:
	slli	a0, t5, 1
	add	a1, t4, a0
	andi	a1, a1, 3
	beqz	a1, .LBB0_33
.LBB0_17:
	sw	s8, 4(sp)                       # 4-byte Folded Spill
	sw	a5, 8(sp)                       # 4-byte Folded Spill
	srli	a1, t2, 3
	andi	s8, t2, 7
	addi	s4, t2, -64
	sw	s1, 0(sp)                       # 4-byte Folded Spill
	addi	t6, s1, 192
	srli	s0, s0, 3
	slli	a0, t1, 4
	slli	s1, a3, 4
	srli	s3, s3, 3
	srli	s2, s2, 3
	csrr	s5, tmask
	or	t1, s8, t5
	srli	s6, s8, 1
	addi	s7, a1, 2
	slli	s8, s8, 1
	mul	a4, a3, s0
	mul	t5, a3, s3
	mul	s9, a3, s2
	mul	s10, a3, a1
	slli	a4, a4, 1
	slli	t5, t5, 1
	slli	s9, s9, 1
	slli	s10, s10, 1
	add	a4, a4, a0
	add	t5, t5, a0
	add	s11, s9, a0
	add	a0, s10, a0
	add	s9, t4, a4
	add	s10, t4, t5
	add	s11, t4, s11
	add	t4, t4, a0
	slt	ra, t1, a3
	mv	t5, a1
	j	.LBB0_19
.LBB0_18:                               # %join_stub
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	a0
	andi	a0, s0, 12
	andi	a5, t6, 4
	or	a0, a0, s6
	or	a5, a5, s7
	slli	a0, a0, 3
	or	a0, a0, a5
	addi	a5, s4, 64
	addi	t6, t6, 256
	add	s9, s9, s1
	addi	s0, s0, 8
	add	s10, s10, s1
	addi	s3, s3, 8
	add	s11, s11, s1
	addi	s2, s2, 8
	add	t4, t4, s1
	addi	t5, t5, 8
	sltu	a6, a5, s4
	xori	a6, a6, 1
	slli	a0, a0, 1
	add	a0, t0, a0
	sh	a4, 0(a0)
	vx_pred_n	a6, s5
	mv	s4, a5
	bnez	a6, .LBB0_27
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	li	a0, 0
	slt	a4, t5, t3
	and	a5, ra, a4
	vx_split_n	a4, a5
	beqz	a5, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_19 Depth=1
	add	a0, t4, s8
	lh	a0, 0(a0)
.LBB0_21:                               # %join_stub93
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	a4
	li	a4, 0
	andi	a5, t5, 12
	addi	a6, t6, -192
	or	a5, a5, s6
	andi	a6, a6, 4
	slli	a5, a5, 3
	or	a6, a6, a1
	or	a5, a5, a6
	slli	a5, a5, 1
	add	a5, t0, a5
	sh	a0, 0(a5)
	slt	a0, s2, t3
	and	a5, ra, a0
	vx_split_n	a0, a5
	beqz	a5, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_19 Depth=1
	add	a4, s11, s8
	lh	a4, 0(a4)
.LBB0_23:                               # %join_stub92
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	a0
	li	a0, 0
	andi	a5, s2, 12
	addi	a6, t6, -128
	or	a5, a5, s6
	andi	a6, a6, 4
	slli	a5, a5, 3
	or	a6, a6, s7
	or	a5, a5, a6
	slli	a5, a5, 1
	add	a5, t0, a5
	sh	a4, 0(a5)
	slt	a4, s3, t3
	and	a5, ra, a4
	vx_split_n	a4, a5
	beqz	a5, .LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_19 Depth=1
	add	a0, s10, s8
	lh	a0, 0(a0)
.LBB0_25:                               # %join_stub91
                                        #   in Loop: Header=BB0_19 Depth=1
	vx_join	a4
	li	a4, 0
	andi	a5, s3, 12
	addi	a6, t6, -64
	or	a5, a5, s6
	andi	a6, a6, 4
	slli	a5, a5, 3
	or	a6, a6, a1
	or	a5, a5, a6
	slli	a5, a5, 1
	add	a5, t0, a5
	sh	a0, 0(a5)
	slt	a0, s0, t3
	and	a5, ra, a0
	vx_split_n	a0, a5
	beqz	a5, .LBB0_18
# %bb.26:                               #   in Loop: Header=BB0_19 Depth=1
	add	a4, s9, s8
	lh	a4, 0(a4)
	j	.LBB0_18
.LBB0_27:                               # %.loopexit.loopexit
	slli	a1, t2, 3
	lw	a5, 8(sp)                       # 4-byte Folded Reload
	lw	s8, 4(sp)                       # 4-byte Folded Reload
	lw	s1, 0(sp)                       # 4-byte Folded Reload
.LBB0_28:                               # %.loopexit
	#APP
	.insn r 11, 4, 0, zero, s8, a7
	#NO_APP
	slli	t4, t2, 5
	fmv.w.x	ft0, zero
	addi	a0, a5, 768
	andi	a1, a1, 96
	mv	s3, a5
	srli	a5, t2, 3
	slli	a6, t1, 2
	slli	t3, a3, 3
	li	t5, 127
	#APP
	csrr	t6, tid
	#NO_APP
	#APP
	csrr	s0, ng
	#NO_APP
	andi	t4, t4, 384
	slli	a1, a1, 2
	add	a4, a0, s1
	lw	s1, 12(sp)                      # 4-byte Folded Reload
	add	a5, a5, s1
	sub	t2, t5, t2
	add	t5, s3, t4
	add	t4, a0, a1
	mul	a0, a3, a5
	srli	t2, t2, 3
	addi	s1, t5, 16
	slli	a0, a0, 2
	add	a0, a0, a6
	slli	a6, t6, 1
	slli	s2, t6, 3
	sub	a1, t0, s0
	sub	s0, s3, s0
	lw	t0, 16(sp)                      # 4-byte Folded Reload
	add	t0, t0, a0
	andi	a0, a6, 2
	andi	a6, s2, -16
	or	s2, a6, a0
	slli	s3, a0, 1
	slli	a6, a6, 1
	slli	s2, s2, 1
	add	a0, t5, s3
	add	a0, a0, a6
	addi	s4, s2, 8
	addi	s5, s2, 64
	addi	s2, s2, 72
	add	s6, t5, s4
	add	s7, t5, s5
	add	t5, t5, s2
	flw	fs8, 0(a0)
	flw	fs9, 0(s6)
	flw	fs10, 0(s7)
	flw	fs11, 0(t5)
	andi	t5, t6, 1
	slli	t6, t6, 4
	addi	a0, s0, 640
	add	s3, s1, s3
	add	a6, s3, a6
	add	s4, s1, s4
	add	s5, s1, s5
	add	s1, s1, s2
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s8, a7
	#NO_APP
	flw	fs8, 0(a6)
	flw	fs9, 0(s4)
	flw	fs10, 0(s5)
	flw	fs11, 0(s1)
	andi	a1, t6, -32
	slli	t5, t5, 2
	add	a1, t4, a1
	add	t5, a1, t5
	mv	a1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s8, a7
	#NO_APP
	fsw	ft0, 0(t5)
	fsw	ft2, 8(t5)
	fsw	ft4, 16(t5)
	fsw	ft6, 24(t5)
	fsw	ft1, 64(t5)
	fsw	ft3, 72(t5)
	fsw	ft5, 80(t5)
	fsw	ft7, 88(t5)
	#APP
	.insn r 11, 4, 0, zero, s8, a7
	#NO_APP
	andi	a0, t2, -2
	add	a0, a5, a0
	addi	a0, a0, 2
	csrr	a1, tmask
	j	.LBB0_30
.LBB0_29:                               # %join_stub94
                                        #   in Loop: Header=BB0_30 Depth=1
	vx_join	a6
	addi	a4, a4, 64
	add	t0, t0, t3
	addi	a5, a5, 2
	xor	a6, a5, a0
	seqz	a6, a6
	vx_pred_n	a6, a1
	bnez	a6, .LBB0_32
.LBB0_30:                               # =>This Inner Loop Header: Depth=1
	slt	a6, t1, a3
	slt	a7, a5, a2
	and	a7, a6, a7
	vx_split_n	a6, a7
	beqz	a7, .LBB0_29
# %bb.31:                               #   in Loop: Header=BB0_30 Depth=1
	flw	fa5, 0(a4)
	fsw	fa5, 0(t0)
	j	.LBB0_29
.LBB0_32:
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.LBB0_33:
	andi	a1, t2, 3
	srli	t1, t2, 2
	mul	a4, t1, a3
	slli	t3, a1, 2
	slli	t6, t1, 1
	slli	a1, a1, 4
	addi	s0, t1, 4
	or	t3, t3, a0
	addi	a0, t1, 8
	slli	a4, a4, 1
	or	a1, a1, t6
	mul	t6, s0, a3
	mul	a0, a0, a3
	add	a4, t4, a4
	add	s0, t0, a1
	add	a4, a4, t3
	lw	a1, 0(a4)
	slli	t6, t6, 1
	add	t6, t4, t6
	add	t6, t6, t3
	srli	a4, a1, 16
	sh	a1, 0(s0)
	sh	a4, 8(s0)
	lw	a1, 0(t6)
	slli	a0, a0, 1
	add	a0, t4, a0
	add	a0, a0, t3
	srli	a4, a1, 16
	sh	a1, 64(s0)
	sh	a4, 72(s0)
	lw	a0, 0(a0)
	slli	a1, t2, 3
	srli	a4, a0, 16
	sh	a0, 128(s0)
	sh	a4, 136(s0)
	andi	a0, t2, 7
	addi	a4, t1, 12
	or	t1, a1, t1
	mul	a4, a4, a3
	slli	t1, t1, 1
	slli	a4, a4, 1
	add	a4, t4, a4
	ori	t4, t1, 192
	add	a4, a4, t3
	lw	a4, 0(a4)
	ori	t1, t1, 200
	add	t4, t0, t4
	add	t1, t0, t1
	sh	a4, 0(t4)
	srli	a4, a4, 16
	sh	a4, 0(t1)
	or	t1, t5, a0
	j	.LBB0_28
.Lfunc_end0:
	.size	gemm_one_k_tile, .Lfunc_end0-gemm_one_k_tile
                                        # -- End function
	.globl	__vx_kentry_gemm_one_k_tile
	.type	__vx_kentry_gemm_one_k_tile,@function
.set __vx_kentry_gemm_one_k_tile, gemm_one_k_tile
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym gemm_one_k_tile
