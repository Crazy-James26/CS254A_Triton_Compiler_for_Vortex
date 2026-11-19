	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm_one_k_tile,"axR",@progbits
	.globl	gemm_one_k_tile                 # -- Begin function gemm_one_k_tile
	.p2align	2
	.type	gemm_one_k_tile,@function
gemm_one_k_tile:                        # @gemm_one_k_tile
# %bb.0:
	addi	sp, sp, -112
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	sw	a0, 64(sp)
	lw	t0, 0(a0)
	lw	a1, 8(a0)
	lw	a2, 16(a0)
	lw	a3, 24(a0)
	lw	a4, 28(a0)
	lw	t4, 32(a0)
	sw	t0, 60(sp)
	sw	a1, 56(sp)
	sw	a2, 52(sp)
	sw	a3, 48(sp)
	sw	a4, 44(sp)
	sw	t4, 40(sp)
	#APP
	csrr	a5, 3286
	#NO_APP
	sw	a5, 36(sp)
	#APP
	csrr	s0, 3287
	#NO_APP
	sw	s0, 32(sp)
	#APP
	csrr	a6, 3283
	#NO_APP
	slli	a5, a5, 4
	#APP
	csrr	s6, 3289
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	sltiu	a0, a6, 256
	slli	t6, a6, 1
	vx_split_n	t1, a0
	slli	t5, s6, 1
	beqz	a0, .LBB0_5
# %bb.1:
	add	t2, a7, t6
	csrr	t3, tmask
	mv	s1, a6
	j	.LBB0_3
.LBB0_2:                                # %join_stub48
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	s2
	sh	a0, 0(t2)
	add	s1, s1, s6
	add	t2, t2, t5
	sltiu	a0, s1, 256
	xori	a0, a0, 1
	vx_pred_n	a0, t3
	bnez	a0, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	a0, 0
	srli	s2, s1, 4
	andi	s3, s1, 15
	or	s4, s2, a5
	slt	s2, s4, a3
	slt	s5, s3, t4
	and	s5, s5, s2
	vx_split_n	s2, s5
	beqz	s5, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	mul	a0, s4, t4
	slli	a0, a0, 1
	add	a0, t0, a0
	slli	s3, s3, 1
	add	a0, a0, s3
	lh	a0, 0(a0)
	j	.LBB0_2
.LBB0_5:                                # %join_stub49
	vx_join	t1
	#APP
	csrr	t1, 3280
	#NO_APP
	#APP
	csrr	t2, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	sltiu	ra, a6, 128
	vx_split_n	s1, ra
	slli	t0, s0, 3
	beqz	ra, .LBB0_10
# %bb.6:
	add	a0, t6, a7
	addi	s0, a0, 512
	csrr	s2, tmask
	mv	s3, a6
	j	.LBB0_8
.LBB0_7:                                # %join_stub46
                                        #   in Loop: Header=BB0_8 Depth=1
	vx_join	s4
	sh	a0, 0(s0)
	add	s3, s3, s6
	add	s0, s0, t5
	sltiu	a0, s3, 128
	xori	a0, a0, 1
	vx_pred_n	a0, s2
	bnez	a0, .LBB0_10
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	li	a0, 0
	srli	s5, s3, 3
	andi	s4, s3, 7
	slt	s8, s5, t4
	or	s7, s4, t0
	slt	s4, s7, a4
	and	s8, s8, s4
	vx_split_n	s4, s8
	beqz	s8, .LBB0_7
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	mul	a0, s5, a4
	slli	a0, a0, 1
	add	a0, a1, a0
	slli	s7, s7, 1
	add	a0, a0, s7
	lh	a0, 0(a0)
	j	.LBB0_7
.LBB0_10:                               # %join_stub47
	vx_join	s1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	s4, a7, 1280
	sltiu	s9, a6, 64
	srli	s8, a6, 2
	vx_split_n	a1, s9
	slli	t4, s6, 2
	beqz	s9, .LBB0_13
# %bb.11:                               # %.preheader19.preheader
	slli	s0, a6, 2
	add	a0, t6, a7
	addi	s2, a0, 512
	csrr	s3, tmask
	mv	s5, a6
.LBB0_12:                               # %.preheader19
                                        # =>This Inner Loop Header: Depth=1
	srli	a0, s5, 3
	lh	t3, 0(s2)
	slli	s1, s5, 29
	andi	s7, a0, 4
	srli	s1, s1, 30
	or	s1, s7, s1
	andi	s7, s0, 4
	add	s5, s5, s6
	add	s0, s0, t4
	add	s2, s2, t5
	andi	a0, a0, 3
	or	a0, s7, a0
	sltiu	s7, s5, 64
	slli	s1, s1, 3
	or	a0, s1, a0
	slli	a0, a0, 1
	add	a0, s4, a0
	sh	t3, 0(a0)
	vx_pred	s7, s3
	bnez	s7, .LBB0_12
.LBB0_13:                               # %join_stub45
	addi	s2, a7, 768
	sw	s8, 28(sp)                      # 4-byte Folded Spill
	slli	a0, s8, 6
	slli	s1, a6, 2
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	#APP
	csrr	s3, tid
	#NO_APP
	slli	a0, a0, 1
	add	s8, a7, a0
	slli	a0, s3, 1
	slli	a1, s3, 3
	andi	a0, a0, 2
	andi	a1, a1, -16
	slli	s0, a0, 1
	slli	s5, a1, 1
	or	s10, a1, a0
	add	a0, s8, s0
	slli	a1, s10, 1
	addi	s7, s10, 32
	add	a0, a0, s5
	add	a1, s8, a1
	slli	s7, s7, 1
	add	s11, s8, s7
	flw	fs8, 0(a0)
	flw	fs9, 8(a1)
	flw	fs10, 0(s11)
	flw	fs11, 8(s11)
	#APP
	csrr	a0, ng
	#NO_APP
	fmv.w.x	ft0, zero
	sub	a1, s4, a0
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
	vx_split_n	s11, s9
	beqz	s9, .LBB0_17
# %bb.14:                               # %.preheader.preheader
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 16(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 24(sp)                      # 4-byte Folded Spill
	mv	s0, ra
	mv	s7, a7
	add	t6, t6, a7
	addi	t6, t6, 640
	csrr	s9, tmask
	mv	a7, s1
	mv	ra, s1
	mv	a0, a6
.LBB0_15:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	srli	s2, a0, 3
	lh	s1, 0(t6)
	slli	t3, a0, 29
	andi	s5, s2, 4
	srli	t3, t3, 30
	or	t3, s5, t3
	andi	s5, ra, 4
	add	a0, a0, s6
	add	ra, ra, t4
	add	t6, t6, t5
	andi	s2, s2, 3
	or	s2, s5, s2
	sltiu	s5, a0, 64
	slli	t3, t3, 3
	or	t3, t3, s2
	slli	t3, t3, 1
	add	t3, s4, t3
	sh	s1, 0(t3)
	vx_pred	s5, s9
	bnez	s5, .LBB0_15
# %bb.16:                               # %.loopexit18.loopexit
	mv	ra, s0
	mv	s1, a7
	mv	a7, s7
	lw	s2, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s0, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
.LBB0_17:                               # %join_stub44
	addi	t5, s10, 4
	addi	a0, s10, 36
	vx_join	s11
	#APP
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	addi	s8, s8, 16
	slli	t5, t5, 1
	slli	a0, a0, 1
	lw	t3, 28(sp)                      # 4-byte Folded Reload
	slli	t3, t3, 7
	add	s0, s8, s0
	add	t5, s8, t5
	add	s7, s8, s7
	add	a0, s8, a0
	andi	t6, s3, 1
	slli	s3, s3, 4
	add	t3, s2, t3
	add	s0, s0, s5
	flw	fs8, 0(s0)
	flw	fs9, 0(t5)
	flw	fs10, 0(s7)
	flw	fs11, 0(a0)
	andi	a0, s3, -32
	slli	t6, t6, 2
	add	a0, t3, a0
	add	a0, a0, t6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t2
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
	.insn r 11, 4, 0, zero, t1, t2
	#NO_APP
	vx_split_n	a1, ra
	beqz	ra, .LBB0_22
# %bb.18:
	add	a7, s1, a7
	addi	a7, a7, 768
	csrr	t1, tmask
	j	.LBB0_20
.LBB0_19:                               # %join_stub
                                        #   in Loop: Header=BB0_20 Depth=1
	vx_join	t2
	add	a6, a6, s6
	add	a7, a7, t4
	sltiu	a0, a6, 128
	xori	a0, a0, 1
	vx_pred_n	a0, t1
	bnez	a0, .LBB0_22
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	srli	a0, a6, 3
	andi	t2, a6, 7
	or	t3, a0, a5
	or	a0, t2, t0
	slt	t2, t3, a3
	slt	t5, a0, a4
	and	t5, t2, t5
	vx_split_n	t2, t5
	beqz	t5, .LBB0_19
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=1
	mul	t3, t3, a4
	flw	fa5, 0(a7)
	slli	t3, t3, 2
	add	t3, a2, t3
	slli	a0, a0, 2
	add	a0, t3, a0
	fsw	fa5, 0(a0)
	j	.LBB0_19
.LBB0_22:                               # %join_stub43
	vx_join	a1
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 112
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
