	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.copy_kernel,"axR",@progbits
	.globl	copy_kernel                     # -- Begin function copy_kernel
	.p2align	2
	.type	copy_kernel,@function
copy_kernel:                            # @copy_kernel
# %bb.0:
	addi	sp, sp, -32
	sw	a0, 0(sp)
	#APP
	csrr	a1, 3283
	#NO_APP
	#APP
	csrr	a2, 3289
	#NO_APP
	#APP
	csrr	a4, 3295
	#NO_APP
	sltiu	a6, a1, 32
	slli	a5, a1, 2
	vx_split_n	a7, a6
	slli	a3, a2, 2
	beqz	a6, .LBB0_5
# %bb.1:
	#APP
	csrr	t4, 3286
	#NO_APP
	lw	t0, 16(a0)
	add	t1, a4, a5
	csrr	t2, tmask
	slli	t3, t4, 5
	slli	t4, t4, 7
	add	t4, t4, a5
	fmv.w.x	fa5, zero
	mv	t5, a1
	j	.LBB0_3
.LBB0_2:                                # %join_stub17
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	t6
	fsw	fa4, 0(t1)
	add	t5, t5, a2
	add	t4, t4, a3
	add	t1, t1, a3
	sltiu	t6, t5, 32
	xori	t6, t6, 1
	vx_pred_n	t6, t2
	bnez	t6, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	add	t6, t3, t5
	slt	s0, t6, t0
	vx_split_n	t6, s0
	fmv.s	fa4, fa5
	beqz	s0, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	lw	s0, 0(a0)
	add	s0, s0, t4
	flw	fa4, 0(s0)
	j	.LBB0_2
.LBB0_5:                                # %join_stub18
	vx_join	a7
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	t0, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	vx_split_n	a7, a6
	beqz	a6, .LBB0_10
# %bb.6:
	#APP
	csrr	t1, 3286
	#NO_APP
	lw	a6, 16(a0)
	add	a4, a4, a5
	slli	t0, t1, 5
	slli	t1, t1, 7
	add	a5, t1, a5
	csrr	t1, tmask
	j	.LBB0_8
.LBB0_7:                                # %join_stub
                                        #   in Loop: Header=BB0_8 Depth=1
	vx_join	t2
	add	a1, a1, a2
	add	a5, a5, a3
	add	a4, a4, a3
	sltiu	t2, a1, 32
	xori	t2, t2, 1
	vx_pred_n	t2, t1
	bnez	t2, .LBB0_10
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	add	t2, t0, a1
	slt	t3, t2, a6
	vx_split_n	t2, t3
	beqz	t3, .LBB0_7
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	lw	t3, 8(a0)
	flw	fa5, 0(a4)
	add	t3, t3, a5
	fsw	fa5, 0(t3)
	j	.LBB0_7
.LBB0_10:                               # %join_stub16
	vx_join	a7
	addi	sp, sp, 32
	ret
.Lfunc_end0:
	.size	copy_kernel, .Lfunc_end0-copy_kernel
                                        # -- End function
	.globl	__vx_kentry_copy_kernel
	.type	__vx_kentry_copy_kernel,@function
.set __vx_kentry_copy_kernel, copy_kernel
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym copy_kernel
