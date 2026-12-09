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
	mv	s0, a0
	sw	a0, 32(sp)
	#APP
	csrr	s2, 3283
	#NO_APP
	#APP
	csrr	s4, 3289
	#NO_APP
	#APP
	csrr	s8, 3295
	#NO_APP
	sltiu	a1, s2, 256
	vx_split_n	a0, a1
	slli	s5, s4, 1
	beqz	a1, .LBB0_5
# %bb.1:
	#APP
	csrr	a4, 3286
	#NO_APP
	lw	a1, 24(s0)
	lw	a2, 32(s0)
	slli	a3, s2, 1
	add	a3, s8, a3
	slli	a4, a4, 4
	csrr	a5, tmask
	mv	a6, s2
	j	.LBB0_3
.LBB0_2:                                # %join_stub33
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	t0
	sh	a7, 0(a3)
	add	a6, a6, s4
	add	a3, a3, s5
	sltiu	a7, a6, 256
	xori	a7, a7, 1
	vx_pred_n	a7, a5
	bnez	a7, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	a7, 0
	srli	t0, a6, 4
	andi	t1, a6, 15
	or	t2, t0, a4
	slt	t0, t2, a1
	slt	t3, t1, a2
	and	t3, t3, t0
	vx_split_n	t0, t3
	beqz	t3, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	lw	a7, 0(s0)
	mul	t2, t2, a2
	slli	t2, t2, 1
	add	a7, a7, t2
	slli	t1, t1, 1
	add	a7, a7, t1
	lh	a7, 0(a7)
	j	.LBB0_2
.LBB0_5:                                # %join_stub34
	slli	s7, s2, 1
	vx_join	a0
	#APP
	csrr	t5, 3280
	#NO_APP
	#APP
	csrr	t6, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	sltiu	a0, s2, 128
	vx_split_n	a1, a0
	beqz	a0, .LBB0_10
# %bb.6:
	#APP
	csrr	a5, 3287
	#NO_APP
	lw	a2, 28(s0)
	lw	a3, 32(s0)
	slli	a4, s2, 1
	add	a4, a4, s8
	addi	a4, a4, 512
	slli	a5, a5, 3
	csrr	a6, tmask
	mv	a7, s2
	j	.LBB0_8
.LBB0_7:                                # %join_stub31
                                        #   in Loop: Header=BB0_8 Depth=1
	vx_join	t1
	sh	t0, 0(a4)
	add	a7, a7, s4
	add	a4, a4, s5
	sltiu	t0, a7, 128
	xori	t0, t0, 1
	vx_pred_n	t0, a6
	bnez	t0, .LBB0_10
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	li	t0, 0
	srli	t2, a7, 3
	andi	t1, a7, 7
	slt	t4, t2, a3
	or	t3, t1, a5
	slt	t1, t3, a2
	and	t4, t4, t1
	vx_split_n	t1, t4
	beqz	t4, .LBB0_7
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	lw	t0, 8(s0)
	mul	t2, t2, a2
	slli	t2, t2, 1
	slli	t3, t3, 1
	add	t2, t2, t3
	add	t0, t0, t2
	lh	t0, 0(t0)
	j	.LBB0_7
.LBB0_10:                               # %join_stub32
	addi	s6, s8, 512
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
	vx_split_n	a1, a0
	beqz	a0, .LBB0_18
# %bb.11:                               # %.preheader.preheader
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	sw	t6, 20(sp)                      # 4-byte Folded Spill
	sw	t5, 24(sp)                      # 4-byte Folded Spill
	slli	a0, s2, 2
	slli	s11, s4, 2
	csrr	a1, tmask
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	add	a0, a0, s8
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	addi	s9, a0, 768
	fmv.w.x	fs1, zero
	mv	s1, s2
.LBB0_12:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	andi	a0, s7, 240
	slli	a0, a0, 1
	add	s3, s8, a0
	lhu	a0, 0(s3)
	andi	s10, s1, 7
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	s10, s10, 1
	add	s10, s6, s10
	lhu	a0, 0(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 2(s3)
	fmadd.s	fs2, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 16(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 4(s3)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 32(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 6(s3)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 48(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 8(s3)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 64(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 10(s3)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 80(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 12(s3)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 96(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 14(s3)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 112(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 16(s3)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 128(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 18(s3)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 144(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 20(s3)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 160(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 22(s3)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 176(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 24(s3)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 192(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 26(s3)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 208(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s3, s7, 1
	ori	a0, s3, 28
	add	a0, s8, a0
	lhu	a0, 0(a0)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 224(s10)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	ori	a0, s3, 30
	add	a0, s8, a0
	lhu	a0, 0(a0)
	fmadd.s	fs2, fs0, fa0, fs2
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	a0, s1, 1
	ori	a0, a0, 240
	add	a0, s6, a0
	lhu	a0, 0(a0)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmadd.s	fa5, fs0, fa0, fs2
	add	s1, s1, s4
	add	s7, s7, s5
	fsw	fa5, 0(s9)
	add	s9, s9, s11
	sltiu	a0, s1, 128
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	vx_pred	a0, a1
	bnez	a0, .LBB0_12
# %bb.13:
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	addi	a0, a0, 768
	#APP
	csrr	a3, 3286
	#NO_APP
	#APP
	csrr	a4, 3287
	#NO_APP
	lw	a1, 24(s0)
	lw	a2, 28(s0)
	slli	a3, a3, 4
	slli	a4, a4, 3
	csrr	a5, tmask
	j	.LBB0_15
.LBB0_14:                               # %join_stub
                                        #   in Loop: Header=BB0_15 Depth=1
	vx_join	a7
	add	s2, s2, s4
	add	a0, a0, s11
	sltiu	a6, s2, 128
	xori	a6, a6, 1
	vx_pred_n	a6, a5
	bnez	a6, .LBB0_17
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	srli	a6, s2, 3
	andi	a7, s2, 7
	or	t0, a6, a3
	or	a6, a7, a4
	slt	a7, t0, a1
	slt	t1, a6, a2
	and	t1, a7, t1
	vx_split_n	a7, t1
	beqz	t1, .LBB0_14
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=1
	lw	t1, 16(s0)
	flw	fa5, 0(a0)
	mul	t0, t0, a2
	slli	t0, t0, 2
	add	t0, t1, t0
	slli	a6, a6, 2
	add	a6, t0, a6
	fsw	fa5, 0(a6)
	j	.LBB0_14
.LBB0_17:                               # %.loopexit.loopexit
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	j	.LBB0_19
.LBB0_18:
	#APP
	.insn r 11, 4, 0, zero, t5, t6
	#NO_APP
.LBB0_19:                               # %join_stub30
	vx_join	a1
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
