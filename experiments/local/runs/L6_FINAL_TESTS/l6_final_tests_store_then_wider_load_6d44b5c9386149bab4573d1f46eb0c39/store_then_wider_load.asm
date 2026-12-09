	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.store_then_wider_load,"axR",@progbits
	.globl	store_then_wider_load           # -- Begin function store_then_wider_load
	.p2align	2
	.type	store_then_wider_load,@function
store_then_wider_load:                  # @store_then_wider_load
# %bb.0:
	addi	sp, sp, -48
	lw	a5, 0(a0)
	lw	a2, 8(a0)
	lw	a1, 16(a0)
	sw	a0, 20(sp)
	sw	a5, 16(sp)
	sw	a2, 12(sp)
	sw	a1, 8(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	a3, 3295
	#NO_APP
	sltiu	t0, a4, 8
	vx_split_n	a6, t0
	slli	a0, a4, 2
	beqz	t0, .LBB0_2
# %bb.1:
	add	a5, a5, a0
	flw	fa5, 0(a5)
	add	a5, a3, a0
	fsw	fa5, 0(a5)
.LBB0_2:                                # %join_stub4
	vx_join	a6
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	vx_split_n	a7, t0
	beqz	t0, .LBB0_4
# %bb.3:
	add	t0, a3, a0
	flw	fa5, 0(t0)
	lui	t0, 263168
	fmv.w.x	fa4, t0
	lui	t0, 264704
	fdiv.s	fa5, fa5, fa4
	fmv.w.x	fa4, t0
	lui	t0, 265728
	fdiv.s	fa5, fa5, fa4
	fmv.w.x	fa4, t0
	fdiv.s	fa5, fa5, fa4
	add	t0, a2, a0
	fsw	fa5, 0(t0)
.LBB0_4:                                # %join_stub
	vx_join	a7
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	andi	a4, a4, 7
	slli	a4, a4, 2
	add	a2, a2, a4
	flw	fa5, 0(a2)
	add	a3, a3, a0
	fsw	fa5, 32(a3)
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	flw	fa5, 32(a3)
	add	a0, a1, a0
	fsw	fa5, 0(a0)
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	store_then_wider_load, .Lfunc_end0-store_then_wider_load
                                        # -- End function
	.globl	__vx_kentry_store_then_wider_load
	.type	__vx_kentry_store_then_wider_load,@function
.set __vx_kentry_store_then_wider_load, store_then_wider_load
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym store_then_wider_load
