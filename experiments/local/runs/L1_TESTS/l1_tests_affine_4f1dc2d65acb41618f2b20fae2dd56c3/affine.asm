	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.affine,"axR",@progbits
	.globl	affine                          # -- Begin function affine
	.p2align	2
	.type	affine,@function
affine:                                 # @affine
# %bb.0:
	addi	sp, sp, -32
	lw	t1, 0(a0)
	lw	a3, 8(a0)
	lw	a1, 16(a0)
	sw	a0, 16(sp)
	sw	t1, 12(sp)
	sw	a3, 8(sp)
	sw	a1, 4(sp)
	#APP
	csrr	a5, 3286
	#NO_APP
	sw	a5, 0(sp)
	slli	a0, a5, 5
	#APP
	csrr	a2, 3283
	#NO_APP
	#APP
	csrr	a4, 3295
	#NO_APP
	slli	a6, a5, 7
	csrr	a7, tmask
	slli	a5, a2, 2
	add	t0, a4, a5
	add	a6, a6, a5
	add	t1, t1, a6
	fmv.w.x	fa5, zero
	mv	t2, a2
	j	.LBB0_2
.LBB0_1:                                # %join_stub17
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t3
	fsw	fa4, 0(t0)
	sltiu	t3, t2, 16
	addi	t2, t2, 16
	addi	t0, t0, 64
	addi	t1, t1, 64
	xori	t3, t3, 1
	vx_pred_n	t3, a7
	bnez	t3, .LBB0_4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	add	t3, a0, t2
	slt	t4, t3, a1
	vx_split_n	t3, t4
	fmv.s	fa4, fa5
	beqz	t4, .LBB0_1
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, 0(t1)
	j	.LBB0_1
.LBB0_4:
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	t0, 3282
	#NO_APP
	add	a4, a4, a5
	add	a3, a3, a6
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	csrr	a5, tmask
	lui	a6, 262144
	fmv.w.x	fa5, a6
	lui	a6, 261120
	fmv.w.x	fa4, a6
	j	.LBB0_6
.LBB0_5:                                # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	sltiu	a6, a2, 16
	addi	a2, a2, 16
	addi	a4, a4, 64
	addi	a3, a3, 64
	xori	a6, a6, 1
	vx_pred_n	a6, a5
	bnez	a6, .LBB0_8
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	add	a6, a0, a2
	slt	a7, a6, a1
	vx_split_n	a6, a7
	beqz	a7, .LBB0_5
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	flw	fa3, 0(a4)
	fmadd.s	fa3, fa3, fa4, fa5
	fsw	fa3, 0(a3)
	j	.LBB0_5
.LBB0_8:
	addi	sp, sp, 32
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
