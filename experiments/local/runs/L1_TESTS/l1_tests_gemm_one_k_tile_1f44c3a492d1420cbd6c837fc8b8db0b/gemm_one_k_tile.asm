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
	csrr	s11, 3295
	#NO_APP
	sltiu	a4, a2, 256
	slli	t3, a2, 1
	vx_split_n	a1, a4
	slli	t1, a3, 1
	beqz	a4, .LBB0_5
# %bb.1:
	#APP
	csrr	t2, 3286
	#NO_APP
	lw	a6, 24(a0)
	lw	a7, 32(a0)
	add	t0, s11, t3
	slli	t2, t2, 4
	csrr	t4, tmask
	mv	t5, a2
	j	.LBB0_3
.LBB0_2:                                # %join_stub44
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	s0
	sh	t6, 0(t0)
	add	t5, t5, a3
	add	t0, t0, t1
	sltiu	t6, t5, 256
	xori	t6, t6, 1
	vx_pred_n	t6, t4
	bnez	t6, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	t6, 0
	srli	s0, t5, 4
	andi	s1, t5, 15
	or	s2, s0, t2
	slt	s0, s2, a6
	slt	s3, s1, a7
	and	s3, s3, s0
	vx_split_n	s0, s3
	beqz	s3, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	lw	t6, 0(a0)
	mul	s2, s2, a7
	slli	s2, s2, 1
	add	t6, t6, s2
	slli	s1, s1, 1
	add	t6, t6, s1
	lh	t6, 0(t6)
	j	.LBB0_2
.LBB0_5:                                # %join_stub45
	vx_join	a1
	#APP
	csrr	a6, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	vx_split_n	a1, a4
	beqz	a4, .LBB0_10
# %bb.6:
	#APP
	csrr	t5, 3287
	#NO_APP
	lw	t0, 28(a0)
	lw	t2, 32(a0)
	add	t4, t3, s11
	addi	t4, t4, 512
	slli	t5, t5, 4
	csrr	t6, tmask
	mv	s0, a2
	j	.LBB0_8
.LBB0_7:                                # %join_stub42
                                        #   in Loop: Header=BB0_8 Depth=1
	vx_join	s2
	sh	s1, 0(t4)
	add	s0, s0, a3
	add	t4, t4, t1
	sltiu	s1, s0, 256
	xori	s1, s1, 1
	vx_pred_n	s1, t6
	bnez	s1, .LBB0_10
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	li	s1, 0
	srli	s3, s0, 4
	andi	s2, s0, 15
	slt	s5, s3, t2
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
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	addi	s4, s11, 2047
	sltiu	s6, a2, 128
	addi	s4, s4, 1
	srli	t5, a2, 2
	vx_split_n	a1, s6
	slli	t0, a3, 2
	beqz	s6, .LBB0_13
# %bb.11:                               # %.preheader14.preheader
	slli	t2, a2, 2
	add	t4, t3, s11
	addi	t4, t4, 512
	csrr	t6, tmask
	mv	s0, a2
.LBB0_12:                               # %.preheader14
                                        # =>This Inner Loop Header: Depth=1
	lh	s1, 0(t4)
	slli	s2, s0, 26
	slli	s3, s0, 28
	srli	s5, s0, 3
	srli	s3, s3, 29
	andi	s5, s5, 8
	or	s3, s5, s3
	andi	s5, t2, 4
	add	s0, s0, a3
	add	t2, t2, t0
	add	t4, t4, t1
	srli	s2, s2, 30
	or	s2, s5, s2
	sltiu	s5, s0, 128
	slli	s3, s3, 3
	or	s2, s3, s2
	slli	s2, s2, 1
	add	s2, s4, s2
	sh	s1, 0(s2)
	vx_pred	s5, t6
	bnez	s5, .LBB0_12
.LBB0_13:                               # %join_stub41
	addi	s10, s11, 1024
	slli	t5, t5, 6
	slli	t4, a2, 2
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	#APP
	csrr	a5, tid
	#NO_APP
	slli	s5, t5, 1
	add	s5, s11, s5
	slli	a1, a5, 1
	slli	s1, a5, 3
	andi	a1, a1, 2
	andi	s1, s1, -16
	slli	s2, a1, 1
	slli	s0, s1, 1
	or	s7, s1, a1
	add	a1, s2, s0
	slli	s3, s7, 1
	addi	s8, s7, 32
	add	a1, s5, a1
	add	s9, s5, s3
	slli	s3, s8, 1
	add	s8, s5, s3
	flw	fs8, 0(a1)
	flw	fs9, 8(s9)
	flw	fs10, 0(s8)
	flw	fs11, 8(s8)
	#APP
	csrr	a1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	sub	a1, s4, a1
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
	fmv.s	fs0, ft0
	fmv.s	fs1, ft0
	fmv.s	fa0, ft0
	fmv.s	fa1, ft0
	fmv.s	fa2, ft0
	fmv.s	fa3, ft0
	fmv.s	fa4, ft0
	fmv.s	fa5, ft0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	vx_split_n	s8, s6
	beqz	s6, .LBB0_17
# %bb.14:                               # %.preheader.preheader
	sw	s3, 0(sp)                       # 4-byte Folded Spill
	sw	a7, 4(sp)                       # 4-byte Folded Spill
	mv	a7, a6
	mv	a6, s1
	mv	s1, a5
	mv	t6, a4
	mv	a4, s2
	mv	s3, s0
	mv	s2, t5
	mv	s0, s10
	mv	a5, s11
	add	t3, t3, s11
	addi	t3, t3, 768
	csrr	s6, tmask
	mv	t5, t4
	mv	s9, t4
	mv	s10, a2
.LBB0_15:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	lh	s11, 0(t3)
	slli	ra, s10, 26
	slli	t2, s10, 28
	srli	t4, s10, 3
	srli	t2, t2, 29
	andi	t4, t4, 8
	or	t2, t4, t2
	andi	t4, s9, 4
	add	s10, s10, a3
	add	s9, s9, t0
	add	t3, t3, t1
	srli	ra, ra, 30
	or	t4, t4, ra
	sltiu	ra, s10, 128
	slli	t2, t2, 3
	or	t2, t2, t4
	slli	t2, t2, 1
	add	t2, s4, t2
	sh	s11, 0(t2)
	vx_pred	ra, s6
	bnez	ra, .LBB0_15
# %bb.16:                               # %.loopexit13.loopexit
	mv	t4, t5
	mv	s10, s0
	mv	t5, s2
	mv	s0, s3
	mv	s2, a4
	mv	s11, a5
	mv	a4, t6
	mv	a5, s1
	mv	s1, a6
	mv	a6, a7
	lw	a7, 4(sp)                       # 4-byte Folded Reload
	lw	s3, 0(sp)                       # 4-byte Folded Reload
.LBB0_17:                               # %join_stub40
	addi	t3, s7, 4
	addi	t1, s7, 36
	vx_join	s8
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	addi	s5, s5, 16
	slli	t3, t3, 1
	slli	t1, t1, 1
	slli	t5, t5, 2
	andi	t2, a5, 1
	slli	s1, s1, 2
	add	s2, s5, s2
	add	t3, s5, t3
	add	s3, s5, s3
	add	t1, s5, t1
	add	s0, s2, s0
	flw	fs8, 0(s0)
	flw	fs9, 0(t3)
	flw	fs10, 0(s3)
	flw	fs11, 0(t1)
	add	t5, s10, t5
	slli	t1, t2, 2
	add	t5, t5, s1
	add	t1, t5, t1
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	fsw	ft0, 0(t1)
	fsw	ft2, 8(t1)
	fsw	ft4, 16(t1)
	fsw	ft6, 24(t1)
	fsw	ft1, 128(t1)
	fsw	ft3, 136(t1)
	fsw	ft5, 144(t1)
	fsw	ft7, 152(t1)
	fsw	fs0, 32(t1)
	fsw	fa0, 40(t1)
	fsw	fa2, 48(t1)
	fsw	fa4, 56(t1)
	fsw	fs1, 160(t1)
	fsw	fa1, 168(t1)
	fsw	fa3, 176(t1)
	fsw	fa5, 184(t1)
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	vx_split_n	a1, a4
	beqz	a4, .LBB0_22
# %bb.18:
	#APP
	csrr	a7, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a5, 24(a0)
	lw	a6, 28(a0)
	add	a4, t4, s11
	addi	a4, a4, 1024
	slli	a7, a7, 4
	slli	t1, t1, 4
	csrr	t2, tmask
	j	.LBB0_20
.LBB0_19:                               # %join_stub
                                        #   in Loop: Header=BB0_20 Depth=1
	vx_join	t4
	add	a2, a2, a3
	add	a4, a4, t0
	sltiu	t3, a2, 256
	xori	t3, t3, 1
	vx_pred_n	t3, t2
	bnez	t3, .LBB0_22
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	srli	t3, a2, 4
	andi	t4, a2, 15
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
