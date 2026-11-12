	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm_one_k_tile,"axR",@progbits
	.globl	gemm_one_k_tile                 # -- Begin function gemm_one_k_tile
	.p2align	2
	.type	gemm_one_k_tile,@function
gemm_one_k_tile:                        # @gemm_one_k_tile
# %bb.0:
	addi	sp, sp, -80
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	a0, 8(sp)
	#APP
	csrr	a2, 3283
	#NO_APP
	#APP
	csrr	a3, 3289
	#NO_APP
	#APP
	csrr	s10, 3295
	#NO_APP
	sltiu	a5, a2, 256
	slli	t2, a2, 1
	vx_split_n	a1, a5
	slli	t1, a3, 1
	beqz	a5, .LBB0_5
# %bb.1:
	#APP
	csrr	t0, 3286
	#NO_APP
	lw	a5, 24(a0)
	lw	a6, 32(a0)
	add	a7, s10, t2
	slli	t0, t0, 4
	csrr	t3, tmask
	mv	t4, a2
	j	.LBB0_3
.LBB0_2:                                # %join_stub44
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	t6
	sh	t5, 0(a7)
	add	t4, t4, a3
	add	a7, a7, t1
	sltiu	t5, t4, 256
	xori	t5, t5, 1
	vx_pred_n	t5, t3
	bnez	t5, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	t5, 0
	srli	t6, t4, 4
	andi	s0, t4, 15
	or	s1, t6, t0
	slt	t6, s1, a5
	slt	s2, s0, a6
	and	s2, s2, t6
	vx_split_n	t6, s2
	beqz	s2, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	lw	t5, 0(a0)
	mul	s1, s1, a6
	slli	s1, s1, 1
	add	t5, t5, s1
	slli	s0, s0, 1
	add	t5, t5, s0
	lh	t5, 0(t5)
	j	.LBB0_2
.LBB0_5:                                # %join_stub45
	vx_join	a1
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	sltiu	a7, a2, 128
	vx_split_n	a1, a7
	beqz	a7, .LBB0_10
# %bb.6:
	#APP
	csrr	t5, 3287
	#NO_APP
	lw	t0, 28(a0)
	lw	t3, 32(a0)
	add	t4, t2, s10
	addi	t4, t4, 512
	slli	t5, t5, 3
	csrr	t6, tmask
	mv	s0, a2
	j	.LBB0_8
.LBB0_7:                                # %join_stub42
                                        #   in Loop: Header=BB0_8 Depth=1
	vx_join	s2
	sh	s1, 0(t4)
	add	s0, s0, a3
	add	t4, t4, t1
	sltiu	s1, s0, 128
	xori	s1, s1, 1
	vx_pred_n	s1, t6
	bnez	s1, .LBB0_10
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	li	s1, 0
	srli	s3, s0, 3
	andi	s2, s0, 7
	slt	s5, s3, t3
	or	s4, s2, t5
	slt	s2, s4, t0
	and	s5, s5, s2
	vx_split_n	s2, s5
	beqz	s5, .LBB0_7
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	lw	s1, 8(a0)
	mul	s3, s3, t0
	slli	s3, s3, 1
	slli	s4, s4, 1
	add	s3, s3, s4
	add	s1, s1, s3
	lh	s1, 0(s1)
	j	.LBB0_7
.LBB0_10:                               # %join_stub43
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	addi	s0, s10, 1280
	sltiu	s5, a2, 64
	srli	t4, a2, 2
	vx_split_n	a1, s5
	slli	t0, a3, 2
	beqz	s5, .LBB0_13
# %bb.11:                               # %.preheader14.preheader
	slli	t3, a2, 2
	add	t5, t2, s10
	addi	t5, t5, 512
	csrr	t6, tmask
	mv	s1, a2
.LBB0_12:                               # %.preheader14
                                        # =>This Inner Loop Header: Depth=1
	srli	s2, s1, 3
	lh	s3, 0(t5)
	slli	s4, s1, 29
	andi	s6, s2, 4
	srli	s4, s4, 30
	or	s4, s6, s4
	andi	s6, t3, 4
	add	s1, s1, a3
	add	t3, t3, t0
	add	t5, t5, t1
	andi	s2, s2, 3
	or	s2, s6, s2
	sltiu	s6, s1, 64
	slli	s4, s4, 3
	or	s2, s4, s2
	slli	s2, s2, 1
	add	s2, s0, s2
	sh	s3, 0(s2)
	vx_pred	s6, t6
	bnez	s6, .LBB0_12
.LBB0_13:                               # %join_stub41
	addi	t5, s10, 768
	slli	s1, t4, 6
	slli	s9, a2, 2
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	#APP
	csrr	t6, tid
	#NO_APP
	slli	s1, s1, 1
	add	s4, s10, s1
	slli	a1, t6, 1
	slli	s1, t6, 3
	andi	a1, a1, 2
	andi	s3, s1, -16
	slli	a4, a1, 1
	slli	s1, s3, 1
	or	s6, s3, a1
	add	a1, a4, s1
	slli	s3, s6, 1
	addi	s7, s6, 32
	add	a1, s4, a1
	add	s8, s4, s3
	slli	s3, s7, 1
	add	s7, s4, s3
	flw	fs8, 0(a1)
	flw	fs9, 8(s8)
	flw	fs10, 0(s7)
	flw	fs11, 8(s7)
	#APP
	csrr	a1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	sub	a1, s0, a1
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
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	vx_split_n	s7, s5
	beqz	s5, .LBB0_17
# %bb.14:                               # %.preheader.preheader
	sw	s3, 4(sp)                       # 4-byte Folded Spill
	mv	s2, s1
	mv	s1, a7
	mv	a7, t4
	mv	t4, t5
	mv	s3, s10
	add	t2, t2, s10
	addi	t2, t2, 640
	csrr	s5, tmask
	mv	t5, s9
	mv	s8, s9
	mv	s9, a2
.LBB0_15:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	srli	s10, s9, 3
	lh	s11, 0(t2)
	slli	ra, s9, 29
	andi	t3, s10, 4
	srli	ra, ra, 30
	or	t3, t3, ra
	andi	ra, s8, 4
	add	s9, s9, a3
	add	s8, s8, t0
	add	t2, t2, t1
	andi	s10, s10, 3
	or	s10, ra, s10
	sltiu	ra, s9, 64
	slli	t3, t3, 3
	or	t3, t3, s10
	slli	t3, t3, 1
	add	t3, s0, t3
	sh	s11, 0(t3)
	vx_pred	ra, s5
	bnez	ra, .LBB0_15
# %bb.16:                               # %.loopexit13.loopexit
	mv	s9, t5
	mv	t5, t4
	mv	t4, a7
	mv	a7, s1
	mv	s1, s2
	mv	s10, s3
	lw	s3, 4(sp)                       # 4-byte Folded Reload
.LBB0_17:                               # %join_stub40
	addi	t2, s6, 4
	addi	t1, s6, 36
	vx_join	s7
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	addi	s4, s4, 16
	slli	t2, t2, 1
	slli	t1, t1, 1
	slli	t4, t4, 7
	add	s2, s4, a4
	add	t2, s4, t2
	add	s3, s4, s3
	add	t1, s4, t1
	andi	t3, t6, 1
	slli	t6, t6, 4
	add	t4, t5, t4
	add	s1, s2, s1
	flw	fs8, 0(s1)
	flw	fs9, 0(t2)
	flw	fs10, 0(s3)
	flw	fs11, 0(t1)
	andi	t1, t6, -32
	slli	t3, t3, 2
	add	t1, t4, t1
	add	t1, t1, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	fsw	ft0, 0(t1)
	fsw	ft2, 8(t1)
	fsw	ft4, 16(t1)
	fsw	ft6, 24(t1)
	fsw	ft1, 64(t1)
	fsw	ft3, 72(t1)
	fsw	ft5, 80(t1)
	fsw	ft7, 88(t1)
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	vx_split_n	a1, a7
	beqz	a7, .LBB0_22
# %bb.18:
	#APP
	csrr	a7, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a5, 24(a0)
	lw	a6, 28(a0)
	add	a4, s9, s10
	addi	a4, a4, 768
	slli	a7, a7, 4
	slli	t1, t1, 3
	csrr	t2, tmask
	j	.LBB0_20
.LBB0_19:                               # %join_stub
                                        #   in Loop: Header=BB0_20 Depth=1
	vx_join	t4
	add	a2, a2, a3
	add	a4, a4, t0
	sltiu	t3, a2, 128
	xori	t3, t3, 1
	vx_pred_n	t3, t2
	bnez	t3, .LBB0_22
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	srli	t3, a2, 3
	andi	t4, a2, 7
	or	t5, t3, a7
	or	t3, t4, t1
	slt	t4, t5, a5
	slt	t6, t3, a6
	and	t6, t4, t6
	vx_split_n	t4, t6
	beqz	t6, .LBB0_19
# %bb.21:                               #   in Loop: Header=BB0_20 Depth=1
	lw	t6, 16(a0)
	flw	fa5, 0(a4)
	mul	t5, t5, a6
	slli	t5, t5, 2
	add	t5, t6, t5
	slli	t3, t3, 2
	add	t3, t5, t3
	fsw	fa5, 0(t3)
	j	.LBB0_19
.LBB0_22:                               # %join_stub39
	vx_join	a1
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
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
