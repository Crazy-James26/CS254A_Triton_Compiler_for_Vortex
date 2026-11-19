	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.copy_grid,"axR",@progbits
	.globl	copy_grid                       # -- Begin function copy_grid
	.p2align	2
	.type	copy_grid,@function
copy_grid:                              # @copy_grid
# %bb.0:
	addi	sp, sp, -80
	lw	t5, 0(a0)
	lw	a4, 8(a0)
	lw	a1, 16(a0)
	sw	a0, 44(sp)
	sw	t5, 40(sp)
	sw	a4, 36(sp)
	sw	a1, 32(sp)
	#APP
	csrr	a5, 3292
	#NO_APP
	sw	a5, 28(sp)
	#APP
	csrr	a2, 3293
	#NO_APP
	sw	a2, 24(sp)
	#APP
	csrr	a6, 3286
	#NO_APP
	sw	a6, 20(sp)
	#APP
	csrr	a7, 3287
	#NO_APP
	sw	a7, 16(sp)
	#APP
	csrr	a3, 3288
	#NO_APP
	sw	a3, 12(sp)
	#APP
	csrr	a0, 3283
	#NO_APP
	mul	t2, a3, a2
	#APP
	csrr	a2, 3289
	#NO_APP
	#APP
	csrr	t0, 3295
	#NO_APP
	sltiu	t3, a0, 32
	slli	t1, a0, 2
	vx_split_n	t4, t3
	slli	a3, a2, 2
	beqz	t3, .LBB0_5
# %bb.1:
	add	s0, t2, a7
	add	s1, t5, t1
	add	t5, t0, t1
	csrr	t6, tmask
	mul	s0, s0, a5
	add	s2, s0, a6
	slli	s0, s2, 5
	slli	s2, s2, 7
	add	s1, s1, s2
	fmv.w.x	fa5, zero
	mv	s2, a0
	j	.LBB0_3
.LBB0_2:                                # %join_stub26
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	s3
	fsw	fa4, 0(t5)
	add	s2, s2, a2
	add	s1, s1, a3
	add	t5, t5, a3
	sltiu	s3, s2, 32
	xori	s3, s3, 1
	vx_pred_n	s3, t6
	bnez	s3, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	add	s3, s0, s2
	slt	s4, s3, a1
	vx_split_n	s3, s4
	fmv.s	fa4, fa5
	beqz	s4, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	flw	fa4, 0(s1)
	j	.LBB0_2
.LBB0_5:                                # %join_stub27
	vx_join	t4
	#APP
	csrr	t4, 3280
	#NO_APP
	#APP
	csrr	t5, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t4, t5
	#NO_APP
	vx_split_n	t4, t3
	beqz	t3, .LBB0_10
# %bb.6:
	add	a7, t2, a7
	add	t2, a4, t1
	add	t0, t0, t1
	mul	a4, a7, a5
	add	a6, a4, a6
	slli	a4, a6, 5
	slli	a5, a6, 7
	add	a5, t2, a5
	csrr	a6, tmask
	j	.LBB0_8
.LBB0_7:                                # %join_stub
                                        #   in Loop: Header=BB0_8 Depth=1
	vx_join	a7
	add	a0, a0, a2
	add	a5, a5, a3
	add	t0, t0, a3
	sltiu	a7, a0, 32
	xori	a7, a7, 1
	vx_pred_n	a7, a6
	bnez	a7, .LBB0_10
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	add	a7, a4, a0
	slt	t1, a7, a1
	vx_split_n	a7, t1
	beqz	t1, .LBB0_7
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	flw	fa5, 0(t0)
	fsw	fa5, 0(a5)
	j	.LBB0_7
.LBB0_10:                               # %join_stub25
	vx_join	t4
	addi	sp, sp, 80
	ret
.Lfunc_end0:
	.size	copy_grid, .Lfunc_end0-copy_grid
                                        # -- End function
	.globl	__vx_kentry_copy_grid
	.type	__vx_kentry_copy_grid,@function
.set __vx_kentry_copy_grid, copy_grid
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym copy_grid
