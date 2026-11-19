	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.affine,"axR",@progbits
	.globl	affine                          # -- Begin function affine
	.p2align	2
	.type	affine,@function
affine:                                 # @affine
# %bb.0:
	addi	sp, sp, -48
	lw	t5, 0(a0)
	lw	a5, 8(a0)
	lw	a1, 16(a0)
	sw	a0, 28(sp)
	sw	t5, 24(sp)
	sw	a5, 20(sp)
	sw	a1, 16(sp)
	#APP
	csrr	a7, 3286
	#NO_APP
	sw	a7, 12(sp)
	slli	a0, a7, 5
	#APP
	csrr	a2, 3283
	#NO_APP
	slli	a7, a7, 7
	#APP
	csrr	a3, 3289
	#NO_APP
	#APP
	csrr	a6, 3295
	#NO_APP
	sltiu	t1, a2, 32
	slli	t0, a2, 2
	vx_split_n	t2, t1
	slli	a4, a3, 2
	beqz	t1, .LBB0_5
# %bb.1:
	add	t6, a7, t0
	add	t3, a6, t0
	csrr	t4, tmask
	add	t5, t5, t6
	fmv.w.x	fa5, zero
	mv	t6, a2
	j	.LBB0_3
.LBB0_2:                                # %join_stub22
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	s0
	fsw	fa4, 0(t3)
	add	t6, t6, a3
	add	t5, t5, a4
	add	t3, t3, a4
	sltiu	s0, t6, 32
	xori	s0, s0, 1
	vx_pred_n	s0, t4
	bnez	s0, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	add	s0, a0, t6
	slt	s1, s0, a1
	vx_split_n	s0, s1
	fmv.s	fa4, fa5
	beqz	s1, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	flw	fa4, 0(t5)
	j	.LBB0_2
.LBB0_5:                                # %join_stub23
	vx_join	t2
	#APP
	csrr	t2, 3280
	#NO_APP
	#APP
	csrr	t3, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t3
	#NO_APP
	vx_split_n	t2, t1
	beqz	t1, .LBB0_10
# %bb.6:
	add	t1, a7, t0
	add	a6, a6, t0
	csrr	a7, tmask
	add	a5, a5, t1
	lui	t0, 262144
	fmv.w.x	fa5, t0
	lui	t0, 261120
	fmv.w.x	fa4, t0
	j	.LBB0_8
.LBB0_7:                                # %join_stub
                                        #   in Loop: Header=BB0_8 Depth=1
	vx_join	t0
	add	a2, a2, a3
	add	a5, a5, a4
	add	a6, a6, a4
	sltiu	t0, a2, 32
	xori	t0, t0, 1
	vx_pred_n	t0, a7
	bnez	t0, .LBB0_10
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	add	t0, a0, a2
	slt	t1, t0, a1
	vx_split_n	t0, t1
	beqz	t1, .LBB0_7
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	flw	fa3, 0(a6)
	fmadd.s	fa3, fa3, fa4, fa5
	fsw	fa3, 0(a5)
	j	.LBB0_7
.LBB0_10:                               # %join_stub21
	vx_join	t2
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	affine, .Lfunc_end0-affine
                                        # -- End function
	.globl	__vx_kentry_affine
	.type	__vx_kentry_affine,@function
.set __vx_kentry_affine, affine
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym affine
