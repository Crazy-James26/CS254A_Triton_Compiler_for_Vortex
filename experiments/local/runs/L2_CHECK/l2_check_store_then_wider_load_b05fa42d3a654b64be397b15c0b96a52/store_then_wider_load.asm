	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.store_then_wider_load,"axR",@progbits
	.globl	store_then_wider_load           # -- Begin function store_then_wider_load
	.p2align	2
	.type	store_then_wider_load,@function
store_then_wider_load:                  # @store_then_wider_load
# %bb.0:
	addi	sp, sp, -32
	sw	a0, 4(sp)
	#APP
	csrr	a1, 3283
	#NO_APP
	#APP
	csrr	a2, 3289
	#NO_APP
	#APP
	csrr	a5, 3295
	#NO_APP
	sltiu	t1, a1, 8
	slli	a4, a1, 2
	vx_split_n	a6, t1
	slli	a3, a2, 2
	beqz	t1, .LBB0_3
# %bb.1:
	lw	t0, 0(a0)
	add	a7, a5, a4
	add	t0, t0, a4
	csrr	t2, tmask
	mv	t3, a1
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(t0)
	add	t3, t3, a2
	add	t0, t0, a3
	sltiu	t4, t3, 8
	fsw	fa5, 0(a7)
	add	a7, a7, a3
	vx_pred	t4, t2
	bnez	t4, .LBB0_2
.LBB0_3:                                # %join_stub26
	vx_join	a6
	#APP
	csrr	a6, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	vx_split_n	t0, t1
	beqz	t1, .LBB0_6
# %bb.4:
	lw	t3, 8(a0)
	add	t1, a5, a4
	csrr	t2, tmask
	lui	t4, 263168
	fmv.w.x	fa5, t4
	lui	t4, 264704
	fmv.w.x	fa4, t4
	lui	t4, 265728
	add	t3, t3, a4
	fmv.w.x	fa3, t4
	mv	t4, a1
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	flw	fa2, 0(t1)
	add	t4, t4, a2
	add	t1, t1, a3
	sltiu	t5, t4, 8
	fdiv.s	fa2, fa2, fa5
	fdiv.s	fa2, fa2, fa4
	fdiv.s	fa2, fa2, fa3
	fsw	fa2, 0(t3)
	add	t3, t3, a3
	vx_pred	t5, t2
	bnez	t5, .LBB0_5
.LBB0_6:                                # %join_stub25
	vx_join	t0
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	sltiu	t1, a1, 16
	vx_split_n	t0, t1
	beqz	t1, .LBB0_11
# %bb.7:
	lw	t1, 8(a0)
	add	a5, a4, a5
	addi	t2, a5, 32
	csrr	t3, tmask
	mv	t4, a1
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	andi	t5, t4, 7
	slli	t5, t5, 2
	add	t5, t1, t5
	flw	fa5, 0(t5)
	add	t4, t4, a2
	sltiu	t5, t4, 16
	fsw	fa5, 0(t2)
	add	t2, t2, a3
	vx_pred	t5, t3
	bnez	t5, .LBB0_8
# %bb.9:
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	lw	a6, 16(a0)
	addi	a0, a5, 32
	add	a4, a6, a4
	csrr	a5, tmask
.LBB0_10:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a0)
	add	a1, a1, a2
	add	a0, a0, a3
	sltiu	a6, a1, 16
	fsw	fa5, 0(a4)
	add	a4, a4, a3
	vx_pred	a6, a5
	bnez	a6, .LBB0_10
	j	.LBB0_12
.LBB0_11:
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
.LBB0_12:                               # %join_stub
	vx_join	t0
	addi	sp, sp, 32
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
