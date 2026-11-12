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
	mv	s0, a0
	sw	a0, 64(sp)
	#APP
	csrr	s1, 3283
	#NO_APP
	#APP
	csrr	s2, 3289
	#NO_APP
	#APP
	csrr	a6, 3295
	#NO_APP
	sltiu	t5, s1, 128
	slli	a5, s1, 2
	vx_split_n	a0, t5
	slli	s7, s2, 2
	beqz	t5, .LBB0_3
# %bb.1:                                # %.preheader18.preheader
	add	a1, a6, a5
	csrr	a2, tmask
	mv	a3, s1
.LBB0_2:                                # %.preheader18
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a1)
	add	a3, a3, s2
	add	a1, a1, s7
	sltiu	a4, a3, 128
	vx_pred	a4, a2
	bnez	a4, .LBB0_2
.LBB0_3:                                # %join_stub59
	sw	a5, 12(sp)                      # 4-byte Folded Spill
	vx_join	a0
	#APP
	csrr	t6, 3280
	#NO_APP
	#APP
	csrr	s3, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	lw	a1, 32(s0)
	addi	a0, a1, 15
	li	a2, 16
	blt	a0, a2, .LBB0_27
# %bb.4:
	li	s4, 0
	addi	s8, a6, 512
	addi	s9, a6, 1024
	slli	a2, s1, 1
	slli	s6, s2, 1
	sw	a6, 8(sp)                       # 4-byte Folded Spill
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	add	a0, a6, a0
	add	a3, s8, a2
	sw	a3, 24(sp)                      # 4-byte Folded Spill
	sw	a2, 28(sp)                      # 4-byte Folded Spill
	add	a2, s9, a2
	sw	a2, 20(sp)                      # 4-byte Folded Spill
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1792
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	sltiu	a0, s1, 256
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	sw	s1, 44(sp)                      # 4-byte Folded Spill
	sw	t5, 40(sp)                      # 4-byte Folded Spill
	sw	t6, 36(sp)                      # 4-byte Folded Spill
	sw	s3, 32(sp)                      # 4-byte Folded Spill
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
.LBB0_6:                                # %join_stub54
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a0
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	lw	a1, 32(s0)
	addi	s4, s4, 1
	addi	a0, a1, 15
	srai	a2, a0, 31
	srli	a2, a2, 28
	add	a0, a0, a2
	srai	a0, a0, 4
	bge	s4, a0, .LBB0_26
.LBB0_7:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_10 Depth 2
                                        #     Child Loop BB0_15 Depth 2
                                        #     Child Loop BB0_18 Depth 2
                                        #     Child Loop BB0_23 Depth 2
                                        #     Child Loop BB0_25 Depth 2
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	vx_split_n	a2, a3
	slli	a0, s4, 4
	beqz	a3, .LBB0_12
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	#APP
	csrr	a5, 3286
	#NO_APP
	lw	a3, 24(s0)
	csrr	a4, tmask
	slli	a5, a5, 4
	lw	a6, 24(sp)                      # 4-byte Folded Reload
	mv	a7, s1
	j	.LBB0_10
.LBB0_9:                                # %join_stub57
                                        #   in Loop: Header=BB0_10 Depth=2
	vx_join	t1
	sh	t0, 0(a6)
	add	a7, a7, s2
	add	a6, a6, s6
	sltiu	t0, a7, 256
	xori	t0, t0, 1
	vx_pred_n	t0, a4
	bnez	t0, .LBB0_12
.LBB0_10:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t0, 0
	srli	t1, a7, 4
	andi	t2, a7, 15
	or	t3, t1, a5
	or	t2, t2, a0
	slt	t1, t3, a3
	slt	t4, t2, a1
	and	t4, t1, t4
	vx_split_n	t1, t4
	beqz	t4, .LBB0_9
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=2
	lw	t0, 0(s0)
	mul	t3, t3, a1
	slli	t3, t3, 1
	add	t0, t0, t3
	slli	t2, t2, 1
	add	t0, t0, t2
	lh	t0, 0(t0)
	j	.LBB0_9
.LBB0_12:                               # %join_stub58
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a2
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	vx_split_n	a1, t5
	beqz	t5, .LBB0_20
# %bb.13:                               #   in Loop: Header=BB0_7 Depth=1
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	#APP
	csrr	a3, 3287
	#NO_APP
	lw	a1, 28(s0)
	lw	a2, 32(s0)
	slli	a3, a3, 3
	csrr	a4, tmask
	lw	a5, 20(sp)                      # 4-byte Folded Reload
	mv	a6, s1
	j	.LBB0_15
.LBB0_14:                               # %join_stub55
                                        #   in Loop: Header=BB0_15 Depth=2
	vx_join	t0
	sh	a7, 0(a5)
	add	a6, a6, s2
	add	a5, a5, s6
	sltiu	a7, a6, 128
	xori	a7, a7, 1
	vx_pred_n	a7, a4
	bnez	a7, .LBB0_17
.LBB0_15:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a7, 0
	srli	t0, a6, 3
	andi	t1, a6, 7
	or	t2, t0, a0
	or	t1, t1, a3
	slt	t0, t2, a2
	slt	t3, t1, a1
	and	t3, t0, t3
	vx_split_n	t0, t3
	beqz	t3, .LBB0_14
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=2
	lw	a7, 8(s0)
	mul	t2, t2, a1
	slli	t2, t2, 1
	add	a7, a7, t2
	slli	t1, t1, 1
	add	a7, a7, t1
	lh	a7, 0(a7)
	j	.LBB0_14
.LBB0_17:                               #   in Loop: Header=BB0_7 Depth=1
	sw	s4, 56(sp)                      # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	csrr	s5, tmask
	lw	s4, 28(sp)                      # 4-byte Folded Reload
	lw	s3, 60(sp)                      # 4-byte Folded Reload
.LBB0_18:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	andi	a0, s4, 240
	slli	a0, a0, 1
	add	s10, s8, a0
	lhu	a0, 0(s10)
	flw	fs1, 0(s3)
	andi	s11, s1, 7
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	s11, s11, 1
	add	s11, s9, s11
	lhu	a0, 0(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 2(s10)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 16(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 4(s10)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 32(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 6(s10)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 48(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 8(s10)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 64(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 10(s10)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 80(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 12(s10)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 96(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 14(s10)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 112(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 16(s10)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 128(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 18(s10)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 144(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 20(s10)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 160(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 22(s10)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 176(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 24(s10)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 192(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	lhu	a0, 26(s10)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 208(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s10, s4, 1
	ori	a0, s10, 28
	add	a0, s8, a0
	lhu	a0, 0(a0)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lhu	a0, 224(s11)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	ori	a0, s10, 30
	add	a0, s8, a0
	lhu	a0, 0(a0)
	fmadd.s	fs1, fs0, fa0, fs1
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	slli	a0, s1, 1
	ori	a0, a0, 240
	add	a0, s9, a0
	lhu	a0, 0(a0)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmadd.s	fa5, fs0, fa0, fs1
	add	s1, s1, s2
	add	s4, s4, s6
	fsw	fa5, 1280(s3)
	add	s3, s3, s7
	sltiu	a0, s1, 128
	vx_pred	a0, s5
	bnez	a0, .LBB0_18
# %bb.19:                               # %.loopexit15.loopexit
                                        #   in Loop: Header=BB0_7 Depth=1
	lw	s1, 44(sp)                      # 4-byte Folded Reload
	lw	t5, 40(sp)                      # 4-byte Folded Reload
	lw	t6, 36(sp)                      # 4-byte Folded Reload
	lw	s3, 32(sp)                      # 4-byte Folded Reload
	lw	s4, 56(sp)                      # 4-byte Folded Reload
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	j	.LBB0_21
.LBB0_20:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
.LBB0_21:                               # %join_stub56
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	vx_split_n	a0, t5
	beqz	t5, .LBB0_5
# %bb.22:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_7 Depth=1
	csrr	a1, tmask
	lw	a2, 16(sp)                      # 4-byte Folded Reload
	mv	a3, s1
.LBB0_23:                               # %.preheader
                                        #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -512(a2)
	add	a3, a3, s2
	sltiu	a4, a3, 128
	fsw	fa5, 0(a2)
	add	a2, a2, s7
	vx_pred	a4, a1
	bnez	a4, .LBB0_23
# %bb.24:                               #   in Loop: Header=BB0_7 Depth=1
	#APP
	.insn r 11, 4, 0, zero, t6, s3
	#NO_APP
	csrr	a1, tmask
	lw	a2, 60(sp)                      # 4-byte Folded Reload
	mv	a3, s1
.LBB0_25:                               #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 1792(a2)
	add	a3, a3, s2
	sltiu	a4, a3, 128
	fsw	fa5, 0(a2)
	add	a2, a2, s7
	vx_pred	a4, a1
	bnez	a4, .LBB0_25
	j	.LBB0_6
.LBB0_26:                               # %.loopexit17.loopexit
	lw	a6, 8(sp)                       # 4-byte Folded Reload
.LBB0_27:                               # %.loopexit17
	vx_split_n	a0, t5
	beqz	t5, .LBB0_32
# %bb.28:
	#APP
	csrr	a4, 3286
	#NO_APP
	#APP
	csrr	a5, 3287
	#NO_APP
	lw	a1, 24(s0)
	lw	a2, 28(s0)
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	add	a3, a6, a3
	slli	a4, a4, 4
	slli	a5, a5, 3
	csrr	a6, tmask
	j	.LBB0_30
.LBB0_29:                               # %join_stub
                                        #   in Loop: Header=BB0_30 Depth=1
	vx_join	t0
	add	s1, s1, s2
	add	a3, a3, s7
	sltiu	a7, s1, 128
	xori	a7, a7, 1
	vx_pred_n	a7, a6
	bnez	a7, .LBB0_32
.LBB0_30:                               # =>This Inner Loop Header: Depth=1
	srli	a7, s1, 3
	andi	t0, s1, 7
	or	t1, a7, a4
	or	a7, t0, a5
	slt	t0, t1, a1
	slt	t2, a7, a2
	and	t2, t0, t2
	vx_split_n	t0, t2
	beqz	t2, .LBB0_29
# %bb.31:                               #   in Loop: Header=BB0_30 Depth=1
	lw	t2, 16(s0)
	flw	fa5, 0(a3)
	mul	t1, t1, a2
	slli	t1, t1, 2
	add	t1, t2, t1
	slli	a7, a7, 2
	add	a7, t1, a7
	fsw	fa5, 0(a7)
	j	.LBB0_29
.LBB0_32:                               # %join_stub53
	vx_join	a0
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
