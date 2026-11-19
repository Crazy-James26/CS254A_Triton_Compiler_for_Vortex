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
	lw	s0, 0(a0)
	lw	t1, 8(a0)
	lw	a3, 16(a0)
	lw	a2, 24(a0)
	lw	a4, 28(a0)
	lw	a1, 32(a0)
	sw	s0, 48(sp)
	sw	t1, 44(sp)
	sw	a3, 16(sp)                      # 4-byte Folded Spill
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
	li	t3, 255
	sw	a0, 20(sp)
	#APP
	csrr	a5, 3283
	#NO_APP
	slli	a7, a1, 1
	slli	a6, a6, 4
	#APP
	csrr	t2, 3295
	#NO_APP
	csrr	t0, tmask
	mv	t4, a5
	slli	t5, a5, 1
	srli	t6, a5, 4
	sub	s1, t3, a5
	add	t3, t2, t5
	sw	a6, 12(sp)                      # 4-byte Folded Spill
	add	t6, t6, a6
	add	s0, s0, t5
	slli	s1, s1, 1
	add	s2, t5, t2
	andi	s1, s1, -32
	add	s1, s1, s2
	mul	s2, a1, t6
	slli	s2, s2, 1
	add	s0, s0, s2
	addi	s1, s1, 32
	slt	s2, a5, a1
	j	.LBB0_2
.LBB0_1:                                # %join_stub51
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s4
	sh	s3, 0(t3)
	addi	t3, t3, 32
	add	s0, s0, a7
	addi	t6, t6, 1
	xor	s3, t3, s1
	seqz	s3, s3
	vx_pred_n	s3, t0
	bnez	s3, .LBB0_4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	s3, 0
	slt	s4, t6, a2
	and	s5, s2, s4
	vx_split_n	s4, s5
	beqz	s5, .LBB0_1
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	lh	s3, 0(s0)
	j	.LBB0_1
.LBB0_4:
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	t0, 3282
	#NO_APP
	addi	s0, t2, 512
	slli	s3, a0, 3
	andi	t3, a5, 7
	srli	t6, a5, 3
	slli	s4, a0, 4
	slli	s1, a4, 2
	mul	s5, a4, t6
	slli	s2, t3, 1
	slli	s5, s5, 1
	add	s4, s4, s2
	add	s4, s5, s4
	li	s5, 127
	or	s6, t3, s3
	add	s3, t1, s4
	add	s4, s0, t5
	sub	t1, s5, a5
	slli	t1, t1, 1
	andi	t1, t1, -32
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	add	t1, t1, t5
	add	t1, t1, t2
	addi	t5, t1, 544
	csrr	s5, tmask
	slt	t1, s6, a4
	j	.LBB0_6
.LBB0_5:                                # %join_stub50
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s7
	sh	s6, 0(s4)
	addi	s4, s4, 32
	add	s3, s3, s1
	addi	t6, t6, 2
	xor	s6, s4, t5
	seqz	s6, s6
	vx_pred_n	s6, s5
	bnez	s6, .LBB0_8
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	li	s6, 0
	slt	s7, t6, a1
	and	s8, t1, s7
	vx_split_n	s7, s8
	beqz	s8, .LBB0_5
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	lh	s6, 0(s3)
	j	.LBB0_5
.LBB0_8:
	lui	s4, 524288
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	s3, t2, 1280
	slli	a1, a5, 4
	slli	a3, a5, 2
	addi	s4, s4, -8
	andi	a1, a1, 192
	sw	a3, 8(sp)                       # 4-byte Folded Spill
	andi	s5, a3, 4
	srli	s6, t3, 1
	srli	t6, a5, 3
	csrr	s1, tmask
	mv	s7, t4
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	and	a3, s7, s4
	andi	a6, t6, 4
	andi	t5, t6, 3
	or	a6, a6, s6
	or	t5, t5, s5
	slli	a6, a6, 3
	or	a6, a6, t5
	sltiu	t5, s7, 48
	addi	s7, s7, 16
	or	a3, a3, t3
	slli	a3, a3, 1
	add	a3, s0, a3
	lh	a3, 0(a3)
	addi	t6, t6, 2
	slli	a6, a6, 1
	add	a6, s3, a6
	sh	a3, 0(a6)
	vx_pred	t5, s1
	bnez	t5, .LBB0_9
# %bb.10:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	#APP
	csrr	t6, tid
	#NO_APP
	slli	a1, a1, 1
	add	s8, t2, a1
	slli	a1, t6, 1
	slli	s1, t6, 3
	andi	a1, a1, 2
	andi	s9, s1, -16
	slli	s7, a1, 1
	slli	s1, s9, 1
	or	s10, s9, a1
	add	a1, s8, s7
	slli	s9, s10, 1
	addi	s11, s10, 32
	add	a1, a1, s1
	add	ra, s8, s9
	slli	s9, s11, 1
	add	s11, s8, s9
	flw	fs8, 0(a1)
	flw	fs9, 8(ra)
	flw	fs10, 0(s11)
	flw	fs11, 8(s11)
	#APP
	csrr	a1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	addi	s11, s10, 4
	sub	a1, s3, a1
	addi	s10, s10, 36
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
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	add	s0, s0, s2
	addi	s0, s0, 128
	srli	s2, a5, 3
	csrr	ra, tmask
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	and	a3, t4, s4
	andi	a6, s2, 4
	andi	t5, s2, 3
	or	a6, a6, s6
	or	t5, t5, s5
	slli	a6, a6, 3
	or	a6, a6, t5
	sltiu	t5, t4, 48
	addi	t4, t4, 16
	slli	a3, a3, 1
	add	a3, s0, a3
	lh	a3, 0(a3)
	addi	s2, s2, 2
	slli	a6, a6, 1
	add	a6, s3, a6
	sh	a3, 0(a6)
	vx_pred	t5, ra
	bnez	t5, .LBB0_11
# %bb.12:
	addi	t2, t2, 768
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	s0, s8, 16
	slli	t4, s11, 1
	slli	s10, s10, 1
	add	s7, s0, s7
	add	t4, s0, t4
	add	s9, s0, s9
	add	s0, s0, s10
	srli	a6, a5, 3
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	add	a6, a6, a3
	slli	a3, a5, 5
	slli	a0, a0, 5
	slli	t3, t3, 2
	add	t3, a0, t3
	li	a0, 127
	sub	a5, a0, a5
	andi	t5, t6, 1
	slli	t6, t6, 4
	add	s1, s7, s1
	slli	a0, a4, 3
	andi	a3, a3, 384
	andi	t6, t6, -32
	slli	s2, t5, 2
	lw	t5, 8(sp)                       # 4-byte Folded Reload
	add	t5, t2, t5
	add	a3, t2, a3
	add	t6, t6, s2
	mul	a4, a4, a6
	srli	a5, a5, 3
	flw	fs8, 0(s1)
	flw	fs9, 0(t4)
	flw	fs10, 0(s9)
	flw	fs11, 0(s0)
	add	t6, a3, t6
	slli	a4, a4, 2
	add	a3, a4, t3
	lw	a4, 16(sp)                      # 4-byte Folded Reload
	add	a3, a4, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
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
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	andi	a5, a5, -2
	add	a1, a6, a5
	addi	a1, a1, 2
	csrr	a4, tmask
	j	.LBB0_14
.LBB0_13:                               # %join_stub
                                        #   in Loop: Header=BB0_14 Depth=1
	vx_join	a5
	addi	t5, t5, 64
	add	a3, a3, a0
	addi	a6, a6, 2
	xor	a5, a6, a1
	seqz	a5, a5
	vx_pred_n	a5, a4
	bnez	a5, .LBB0_16
.LBB0_14:                               # =>This Inner Loop Header: Depth=1
	slt	a5, a6, a2
	and	a7, t1, a5
	vx_split_n	a5, a7
	beqz	a7, .LBB0_13
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	flw	fa5, 0(t5)
	fsw	fa5, 0(a3)
	j	.LBB0_13
.LBB0_16:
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
