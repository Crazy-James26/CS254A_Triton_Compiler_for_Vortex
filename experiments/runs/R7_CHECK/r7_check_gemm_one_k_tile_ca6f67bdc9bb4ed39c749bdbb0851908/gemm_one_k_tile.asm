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
	lw	s9, 0(a0)
	lw	t3, 8(a0)
	lw	a3, 16(a0)
	lw	a2, 24(a0)
	lw	a4, 28(a0)
	lw	a1, 32(a0)
	sw	s9, 48(sp)
	sw	t3, 44(sp)
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	sw	a3, 40(sp)
	sw	a2, 36(sp)
	sw	a4, 32(sp)
	sw	a1, 28(sp)
	#APP
	csrr	a6, 3286
	#NO_APP
	sw	a6, 24(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	sw	a0, 20(sp)
	#APP
	csrr	a0, 3283
	#NO_APP
	slli	t1, a1, 3
	slli	a6, a6, 4
	#APP
	csrr	a7, 3295
	#NO_APP
	csrr	t2, tmask
	mv	t0, a0
	addi	t4, a0, -64
	slli	t6, a0, 1
	addi	s3, a0, 48
	srli	t5, a0, 4
	addi	s1, a0, 32
	addi	s0, a0, 16
	srli	s2, s3, 4
	add	t5, t5, a6
	srli	s4, s1, 4
	srli	s5, s0, 4
	add	s2, s2, a6
	add	s4, s4, a6
	mul	a3, a1, t5
	sw	a6, 8(sp)                       # 4-byte Folded Spill
	add	s5, s5, a6
	mul	a5, a1, s2
	mul	s6, a1, s4
	slli	a3, a3, 1
	mul	s7, a1, s5
	slli	a5, a5, 1
	slli	s8, s6, 1
	add	s6, s9, a3
	slli	a3, s7, 1
	add	s7, s9, a5
	add	s8, s9, s8
	add	s9, s9, a3
	slt	s10, a0, a1
	mv	s11, a7
	j	.LBB0_2
.LBB0_1:                                # %join_stub103
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a3
	sh	a5, 96(ra)
	addi	t4, t4, 64
	add	s7, s7, t1
	addi	s2, s2, 4
	addi	t5, t5, 4
	add	s8, s8, t1
	addi	s4, s4, 4
	add	s6, s6, t1
	add	s9, s9, t1
	addi	s5, s5, 4
	addi	s11, s11, 128
	sltiu	a3, t4, 192
	xori	a3, a3, 1
	vx_pred_n	a3, t2
	bnez	a3, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	a3, 0
	slt	a5, t5, a2
	and	ra, s10, a5
	vx_split_n	a5, ra
	beqz	ra, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	a3, s6, t6
	lh	a3, 0(a3)
.LBB0_4:                                # %join_stub106
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a5
	li	a5, 0
	add	ra, s11, t6
	slt	a6, s5, a2
	sh	a3, 0(ra)
	and	a6, s10, a6
	vx_split_n	a3, a6
	beqz	a6, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	a5, s9, t6
	lh	a5, 0(a5)
.LBB0_6:                                # %join_stub105
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a3
	li	a3, 0
	sh	a5, 32(ra)
	slt	a5, s4, a2
	and	a6, s10, a5
	vx_split_n	a5, a6
	beqz	a6, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	a3, s8, t6
	lh	a3, 0(a3)
.LBB0_8:                                # %join_stub104
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a5
	li	a5, 0
	sh	a3, 64(ra)
	slt	a3, s2, a2
	and	a6, s10, a3
	vx_split_n	a3, a6
	beqz	a6, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	a5, s7, t6
	lh	a5, 0(a5)
	j	.LBB0_1
.LBB0_10:
	#APP
	csrr	t1, 3280
	#NO_APP
	#APP
	csrr	t2, 3282
	#NO_APP
	addi	t5, a7, 512
	lw	a5, 16(sp)                      # 4-byte Folded Reload
	slli	a3, a5, 3
	andi	t4, a0, 7
	addi	s5, a0, -64
	srli	s2, a0, 3
	srli	s3, s3, 3
	slli	a5, a5, 4
	slli	s4, a4, 4
	srli	s1, s1, 3
	add	s7, t6, a7
	srli	s0, s0, 3
	or	s6, t4, a3
	slli	t6, t4, 1
	mul	a3, a4, s3
	mul	s8, a4, s2
	mul	s9, a4, s1
	addi	s7, s7, 608
	mul	s11, a4, s0
	slli	a3, a3, 1
	slli	s8, s8, 1
	slli	s9, s9, 1
	add	a3, a3, a5
	add	s10, s8, a5
	add	ra, s9, a5
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	add	s8, t3, a3
	add	s9, t3, s10
	add	s10, t3, ra
	slli	s11, s11, 1
	add	a5, s11, a5
	add	s11, t3, a5
	csrr	ra, tmask
	j	.LBB0_12
.LBB0_11:                               # %join_stub99
                                        #   in Loop: Header=BB0_12 Depth=1
	vx_join	a3
	sh	a5, 0(s7)
	addi	a3, s5, 64
	addi	s2, s2, 8
	add	s8, s8, s4
	addi	s3, s3, 8
	add	s9, s9, s4
	add	s10, s10, s4
	addi	s1, s1, 8
	addi	s7, s7, 128
	add	s11, s11, s4
	sltu	a5, a3, s5
	xori	a5, a5, 1
	addi	s0, s0, 8
	vx_pred_n	a5, ra
	mv	s5, a3
	bnez	a5, .LBB0_20
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	li	a3, 0
	slt	t3, s6, a4
	slt	a5, s2, a1
	and	a6, t3, a5
	vx_split_n	a5, a6
	beqz	a6, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=1
	add	a3, s9, t6
	lh	a3, 0(a3)
.LBB0_14:                               # %join_stub102
                                        #   in Loop: Header=BB0_12 Depth=1
	vx_join	a5
	li	a5, 0
	sh	a3, -96(s7)
	slt	a3, s0, a1
	and	a6, t3, a3
	vx_split_n	a3, a6
	beqz	a6, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_12 Depth=1
	add	a5, s11, t6
	lh	a5, 0(a5)
.LBB0_16:                               # %join_stub101
                                        #   in Loop: Header=BB0_12 Depth=1
	vx_join	a3
	li	a3, 0
	sh	a5, -64(s7)
	slt	a5, s1, a1
	and	a6, t3, a5
	vx_split_n	a5, a6
	beqz	a6, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_12 Depth=1
	add	a3, s10, t6
	lh	a3, 0(a3)
.LBB0_18:                               # %join_stub100
                                        #   in Loop: Header=BB0_12 Depth=1
	vx_join	a5
	li	a5, 0
	sh	a3, -32(s7)
	slt	a3, s3, a1
	and	a6, t3, a3
	vx_split_n	a3, a6
	beqz	a6, .LBB0_11
# %bb.19:                               #   in Loop: Header=BB0_12 Depth=1
	add	a5, s8, t6
	lh	a5, 0(a5)
	j	.LBB0_11
.LBB0_20:
	lui	s4, 524288
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	s3, a7, 1280
	slli	a1, a0, 4
	slli	s0, a0, 2
	addi	s4, s4, -8
	andi	a1, a1, 192
	andi	s5, s0, 4
	srli	s6, t4, 1
	srli	s1, a0, 3
	csrr	s2, tmask
	mv	a3, t0
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	and	a5, a3, s4
	andi	a6, s1, 4
	andi	s7, s1, 3
	or	a6, a6, s6
	or	s7, s7, s5
	slli	a6, a6, 3
	or	a6, a6, s7
	sltiu	s7, a3, 48
	addi	a3, a3, 16
	or	a5, a5, t4
	slli	a5, a5, 1
	add	a5, t5, a5
	lh	a5, 0(a5)
	addi	s1, s1, 2
	slli	a6, a6, 1
	add	a6, s3, a6
	sh	a5, 0(a6)
	vx_pred	s7, s2
	bnez	s7, .LBB0_21
# %bb.22:
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	#APP
	csrr	s1, tid
	#NO_APP
	slli	a1, a1, 1
	add	s8, a7, a1
	slli	a1, s1, 1
	slli	a3, s1, 3
	andi	a1, a1, 2
	andi	a3, a3, -16
	slli	s7, a1, 1
	slli	s2, a3, 1
	or	a3, a3, a1
	add	a1, s8, s7
	slli	a5, a3, 1
	addi	s9, a3, 32
	add	a1, a1, s2
	add	a5, s8, a5
	slli	s9, s9, 1
	add	a6, s8, s9
	flw	fs8, 0(a1)
	flw	fs9, 8(a5)
	flw	fs10, 0(a6)
	flw	fs11, 8(a6)
	#APP
	csrr	a1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	addi	s11, a3, 4
	sub	a1, s3, a1
	addi	s10, a3, 36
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
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	add	t5, t5, t6
	addi	t5, t5, 128
	srli	t6, a0, 3
	csrr	ra, tmask
.LBB0_23:                               # =>This Inner Loop Header: Depth=1
	and	a3, t0, s4
	andi	a5, t6, 4
	andi	a6, t6, 3
	or	a5, a5, s6
	or	a6, a6, s5
	slli	a5, a5, 3
	or	a5, a5, a6
	sltiu	a6, t0, 48
	addi	t0, t0, 16
	slli	a3, a3, 1
	add	a3, t5, a3
	lh	a3, 0(a3)
	addi	t6, t6, 2
	slli	a5, a5, 1
	add	a5, s3, a5
	sh	a3, 0(a5)
	vx_pred	a6, ra
	bnez	a6, .LBB0_23
# %bb.24:
	addi	a7, a7, 768
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	t5, s8, 16
	slli	t0, s11, 1
	slli	s10, s10, 1
	add	s7, t5, s7
	add	t0, t5, t0
	add	s9, t5, s9
	add	t5, t5, s10
	srli	a6, a0, 3
	lw	a3, 8(sp)                       # 4-byte Folded Reload
	add	a6, a6, a3
	slli	a3, a0, 5
	lw	a5, 16(sp)                      # 4-byte Folded Reload
	slli	a5, a5, 5
	slli	t4, t4, 2
	add	a5, a5, t4
	li	t4, 127
	sub	t4, t4, a0
	andi	t6, s1, 1
	slli	s1, s1, 4
	add	s2, s7, s2
	slli	a0, a4, 3
	andi	a3, a3, 384
	andi	s1, s1, -32
	slli	t6, t6, 2
	add	s0, a7, s0
	add	a3, a7, a3
	add	t6, s1, t6
	mul	a4, a4, a6
	srli	a7, t4, 3
	flw	fs8, 0(s2)
	flw	fs9, 0(t0)
	flw	fs10, 0(s9)
	flw	fs11, 0(t5)
	add	t6, a3, t6
	slli	a4, a4, 2
	add	a3, a4, a5
	lw	a4, 12(sp)                      # 4-byte Folded Reload
	add	a3, a4, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	fsw	ft0, 0(t6)
	fsw	ft2, 8(t6)
	fsw	ft4, 16(t6)
	fsw	ft6, 24(t6)
	fsw	ft1, 64(t6)
	fsw	ft3, 72(t6)
	fsw	ft5, 80(t6)
	fsw	ft7, 88(t6)
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	andi	a1, a7, -2
	add	a1, a6, a1
	addi	a1, a1, 2
	csrr	a4, tmask
	j	.LBB0_26
.LBB0_25:                               # %join_stub
                                        #   in Loop: Header=BB0_26 Depth=1
	vx_join	a5
	addi	s0, s0, 64
	add	a3, a3, a0
	addi	a6, a6, 2
	xor	a5, a6, a1
	seqz	a5, a5
	vx_pred_n	a5, a4
	bnez	a5, .LBB0_28
.LBB0_26:                               # =>This Inner Loop Header: Depth=1
	slt	a5, a6, a2
	and	a7, t3, a5
	vx_split_n	a5, a7
	beqz	a7, .LBB0_25
# %bb.27:                               #   in Loop: Header=BB0_26 Depth=1
	flw	fa5, 0(s0)
	fsw	fa5, 0(a3)
	j	.LBB0_25
.LBB0_28:
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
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
