	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.store_then_overlapping_store,"axR",@progbits
	.globl	store_then_overlapping_store    # -- Begin function store_then_overlapping_store
	.p2align	2
	.type	store_then_overlapping_store,@function
store_then_overlapping_store:           # @store_then_overlapping_store
# %bb.0:
	addi	sp, sp, -48
	lw	a5, 0(a0)
	lw	a1, 8(a0)
	sw	a0, 20(sp)
	sw	a5, 16(sp)
	sw	a1, 12(sp)
	#APP
	csrr	a0, 3283
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	sltiu	a6, a0, 8
	vx_split_n	a3, a6
	slli	a2, a0, 2
	beqz	a6, .LBB0_2
# %bb.1:
	add	a4, a5, a2
	flw	fa5, 0(a4)
	add	a4, a7, a2
	fsw	fa5, 0(a4)
.LBB0_2:                                # %join_stub3
	vx_join	a3
	#APP
	csrr	a3, 3280
	#NO_APP
	#APP
	csrr	a4, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	add	a5, a5, a2
	flw	fa5, 0(a5)
	add	a5, a7, a2
	fsw	fa5, 32(a5)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	vx_split_n	a7, a6
	beqz	a6, .LBB0_4
# %bb.3:
	flw	fa5, 0(a5)
	lui	a6, 263168
	fmv.w.x	fa4, a6
	lui	a6, 264704
	fdiv.s	fa5, fa5, fa4
	fmv.w.x	fa4, a6
	lui	a6, 265728
	fdiv.s	fa5, fa5, fa4
	fmv.w.x	fa4, a6
	fdiv.s	fa5, fa5, fa4
	add	a2, a1, a2
	fsw	fa5, 0(a2)
.LBB0_4:                                # %join_stub
	vx_join	a7
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	lui	a2, 273536
	flw	fa5, 32(a5)
	xori	a0, a0, 15
	fmv.w.x	fa4, a2
	slli	a0, a0, 2
	fadd.s	fa5, fa5, fa4
	add	a0, a1, a0
	fsw	fa5, 0(a0)
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	store_then_overlapping_store, .Lfunc_end0-store_then_overlapping_store
                                        # -- End function
	.globl	__vx_kentry_store_then_overlapping_store
	.type	__vx_kentry_store_then_overlapping_store,@function
.set __vx_kentry_store_then_overlapping_store, store_then_overlapping_store
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym store_then_overlapping_store
