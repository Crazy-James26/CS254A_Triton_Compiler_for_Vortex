	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.store_in_loop_then_load,"axR",@progbits
	.globl	store_in_loop_then_load         # -- Begin function store_in_loop_then_load
	.p2align	2
	.type	store_in_loop_then_load,@function
store_in_loop_then_load:                # @store_in_loop_then_load
# %bb.0:
	addi	sp, sp, -32
	sw	a0, 12(sp)
	#APP
	csrr	a1, 3283
	#NO_APP
	#APP
	csrr	a2, 3289
	#NO_APP
	#APP
	csrr	a4, 3295
	#NO_APP
	sltiu	a6, a1, 16
	slli	a5, a1, 2
	vx_split_n	a7, a6
	slli	a3, a2, 2
	beqz	a6, .LBB0_3
# %bb.1:                                # %.preheader11.preheader
	add	t0, a4, a5
	csrr	t1, tmask
	mv	t2, a1
.LBB0_2:                                # %.preheader11
                                        # =>This Inner Loop Header: Depth=1
	sw	zero, 0(t0)
	add	t2, t2, a2
	add	t0, t0, a3
	sltiu	t3, t2, 16
	vx_pred	t3, t1
	bnez	t3, .LBB0_2
.LBB0_3:                                # %join_stub121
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
	sltiu	t1, a1, 8
	vx_split_n	t2, t1
	beqz	t1, .LBB0_8
# %bb.4:
	lw	t5, 0(a0)
	add	t3, a5, a4
	addi	t4, t3, 64
	add	t5, t5, a5
	csrr	t6, tmask
	mv	s0, a1
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(t5)
	add	s0, s0, a2
	add	t5, t5, a3
	sltiu	s1, s0, 8
	fsw	fa5, 0(t4)
	add	t4, t4, a3
	vx_pred	s1, t6
	bnez	s1, .LBB0_5
# %bb.6:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	t3, t3, 64
	fmv.w.x	fa5, zero
	lui	t4, 263168
	lui	t5, 264704
	lw	t6, 8(a0)
	fmv.w.x	fa4, t4
	lui	s0, 265728
	fmv.w.x	fa3, t5
	csrr	t4, tmask
	add	t5, t6, a5
	fmv.w.x	fa2, s0
	mv	t6, a1
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	flw	fa1, 0(t3)
	add	t6, t6, a2
	add	t3, t3, a3
	sltiu	s0, t6, 8
	fadd.s	fa1, fa1, fa5
	fdiv.s	fa1, fa1, fa4
	fdiv.s	fa1, fa1, fa3
	fdiv.s	fa1, fa1, fa2
	fsw	fa1, 0(t5)
	add	t5, t5, a3
	vx_pred	s0, t4
	bnez	s0, .LBB0_7
	j	.LBB0_9
.LBB0_8:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
.LBB0_9:                                # %join_stub120
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	vx_split_n	t2, a6
	beqz	a6, .LBB0_14
# %bb.10:
	lw	t4, 8(a0)
	add	t3, a5, a4
	addi	t5, t3, 96
	csrr	t6, tmask
	mv	s0, a1
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	andi	s1, s0, 7
	slli	s1, s1, 2
	add	s1, t4, s1
	flw	fa5, 0(s1)
	add	s0, s0, a2
	sltiu	s1, s0, 16
	fsw	fa5, 0(t5)
	add	t5, t5, a3
	vx_pred	s1, t6
	bnez	s1, .LBB0_11
# %bb.12:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	t3, t3, 160
	csrr	t4, tmask
	mv	t5, a1
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, -160(t3)
	flw	fa4, -64(t3)
	add	t5, t5, a2
	sltiu	t6, t5, 16
	fadd.s	fa5, fa5, fa4
	fsw	fa5, 0(t3)
	add	t3, t3, a3
	vx_pred	t6, t4
	bnez	t6, .LBB0_13
	j	.LBB0_15
.LBB0_14:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
.LBB0_15:                               # %join_stub119
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	vx_split_n	t2, a6
	beqz	a6, .LBB0_18
# %bb.16:                               # %.preheader7.preheader
	add	t3, a4, a5
	csrr	t4, tmask
	mv	t5, a1
.LBB0_17:                               # %.preheader7
                                        # =>This Inner Loop Header: Depth=1
	flw	fa5, 160(t3)
	add	t5, t5, a2
	sltiu	t6, t5, 16
	fsw	fa5, 0(t3)
	add	t3, t3, a3
	vx_pred	t6, t4
	bnez	t6, .LBB0_17
.LBB0_18:                               # %join_stub118
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	vx_split_n	t2, t1
	beqz	t1, .LBB0_23
# %bb.19:
	lw	t5, 0(a0)
	add	t3, a5, a4
	addi	t4, t3, 64
	add	t5, t5, a5
	csrr	t6, tmask
	mv	s0, a1
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(t5)
	add	s0, s0, a2
	add	t5, t5, a3
	sltiu	s1, s0, 8
	fsw	fa5, 0(t4)
	add	t4, t4, a3
	vx_pred	s1, t6
	bnez	s1, .LBB0_20
# %bb.21:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	t3, t3, 64
	lui	t4, 260096
	lui	t5, 263168
	lui	t6, 264704
	fmv.w.x	fa5, t4
	lw	s0, 8(a0)
	fmv.w.x	fa4, t5
	lui	s1, 265728
	fmv.w.x	fa3, t6
	csrr	t4, tmask
	add	t5, s0, a5
	fmv.w.x	fa2, s1
	mv	t6, a1
.LBB0_22:                               # =>This Inner Loop Header: Depth=1
	flw	fa1, 0(t3)
	add	t6, t6, a2
	add	t3, t3, a3
	sltiu	s0, t6, 8
	fadd.s	fa1, fa1, fa5
	fdiv.s	fa1, fa1, fa4
	fdiv.s	fa1, fa1, fa3
	fdiv.s	fa1, fa1, fa2
	fsw	fa1, 0(t5)
	add	t5, t5, a3
	vx_pred	s0, t4
	bnez	s0, .LBB0_22
	j	.LBB0_24
.LBB0_23:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
.LBB0_24:                               # %join_stub117
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	vx_split_n	t2, a6
	beqz	a6, .LBB0_29
# %bb.25:
	lw	t4, 8(a0)
	add	t3, a5, a4
	addi	t5, t3, 96
	csrr	t6, tmask
	mv	s0, a1
.LBB0_26:                               # =>This Inner Loop Header: Depth=1
	andi	s1, s0, 7
	slli	s1, s1, 2
	add	s1, t4, s1
	flw	fa5, 0(s1)
	add	s0, s0, a2
	sltiu	s1, s0, 16
	fsw	fa5, 0(t5)
	add	t5, t5, a3
	vx_pred	s1, t6
	bnez	s1, .LBB0_26
# %bb.27:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	t3, t3, 160
	csrr	t4, tmask
	mv	t5, a1
.LBB0_28:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, -160(t3)
	flw	fa4, -64(t3)
	add	t5, t5, a2
	sltiu	t6, t5, 16
	fadd.s	fa5, fa5, fa4
	fsw	fa5, 0(t3)
	add	t3, t3, a3
	vx_pred	t6, t4
	bnez	t6, .LBB0_28
	j	.LBB0_30
.LBB0_29:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
.LBB0_30:                               # %join_stub116
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	vx_split_n	t2, a6
	beqz	a6, .LBB0_33
# %bb.31:                               # %.preheader3.preheader
	add	t3, a4, a5
	csrr	t4, tmask
	mv	t5, a1
.LBB0_32:                               # %.preheader3
                                        # =>This Inner Loop Header: Depth=1
	flw	fa5, 160(t3)
	add	t5, t5, a2
	sltiu	t6, t5, 16
	fsw	fa5, 0(t3)
	add	t3, t3, a3
	vx_pred	t6, t4
	bnez	t6, .LBB0_32
.LBB0_33:                               # %join_stub115
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	vx_split_n	t2, t1
	beqz	t1, .LBB0_38
# %bb.34:
	lw	t4, 0(a0)
	add	t1, a5, a4
	addi	t3, t1, 64
	add	t4, t4, a5
	csrr	t5, tmask
	mv	t6, a1
.LBB0_35:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(t4)
	add	t6, t6, a2
	add	t4, t4, a3
	sltiu	s0, t6, 8
	fsw	fa5, 0(t3)
	add	t3, t3, a3
	vx_pred	s0, t5
	bnez	s0, .LBB0_35
# %bb.36:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	t1, t1, 64
	lui	t3, 262144
	lui	t4, 263168
	lui	t5, 264704
	fmv.w.x	fa5, t3
	lw	t6, 8(a0)
	fmv.w.x	fa4, t4
	lui	s0, 265728
	fmv.w.x	fa3, t5
	csrr	t3, tmask
	add	t4, t6, a5
	fmv.w.x	fa2, s0
	mv	t5, a1
.LBB0_37:                               # =>This Inner Loop Header: Depth=1
	flw	fa1, 0(t1)
	add	t5, t5, a2
	add	t1, t1, a3
	sltiu	t6, t5, 8
	fadd.s	fa1, fa1, fa5
	fdiv.s	fa1, fa1, fa4
	fdiv.s	fa1, fa1, fa3
	fdiv.s	fa1, fa1, fa2
	fsw	fa1, 0(t4)
	add	t4, t4, a3
	vx_pred	t6, t3
	bnez	t6, .LBB0_37
	j	.LBB0_39
.LBB0_38:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
.LBB0_39:                               # %join_stub114
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	vx_split_n	t1, a6
	beqz	a6, .LBB0_44
# %bb.40:
	lw	t3, 8(a0)
	add	t2, a5, a4
	addi	t4, t2, 96
	csrr	t5, tmask
	mv	t6, a1
.LBB0_41:                               # =>This Inner Loop Header: Depth=1
	andi	s0, t6, 7
	slli	s0, s0, 2
	add	s0, t3, s0
	flw	fa5, 0(s0)
	add	t6, t6, a2
	sltiu	s0, t6, 16
	fsw	fa5, 0(t4)
	add	t4, t4, a3
	vx_pred	s0, t5
	bnez	s0, .LBB0_41
# %bb.42:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	t2, t2, 160
	csrr	t3, tmask
	mv	t4, a1
.LBB0_43:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, -160(t2)
	flw	fa4, -64(t2)
	add	t4, t4, a2
	sltiu	t5, t4, 16
	fadd.s	fa5, fa5, fa4
	fsw	fa5, 0(t2)
	add	t2, t2, a3
	vx_pred	t5, t3
	bnez	t5, .LBB0_43
	j	.LBB0_45
.LBB0_44:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
.LBB0_45:                               # %join_stub113
	vx_join	t1
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	vx_split_n	t1, a6
	beqz	a6, .LBB0_50
# %bb.46:                               # %.preheader.preheader
	add	a6, a4, a5
	csrr	t2, tmask
	mv	t3, a1
.LBB0_47:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	flw	fa5, 160(a6)
	add	t3, t3, a2
	sltiu	t4, t3, 16
	fsw	fa5, 0(a6)
	add	a6, a6, a3
	vx_pred	t4, t2
	bnez	t4, .LBB0_47
# %bb.48:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	lw	a0, 16(a0)
	add	a4, a4, a5
	add	a5, a0, a5
	csrr	a0, tmask
.LBB0_49:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a4)
	add	a1, a1, a2
	add	a4, a4, a3
	sltiu	a6, a1, 16
	fsw	fa5, 0(a5)
	add	a5, a5, a3
	vx_pred	a6, a0
	bnez	a6, .LBB0_49
	j	.LBB0_51
.LBB0_50:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
.LBB0_51:                               # %join_stub
	vx_join	t1
	addi	sp, sp, 32
	ret
.Lfunc_end0:
	.size	store_in_loop_then_load, .Lfunc_end0-store_in_loop_then_load
                                        # -- End function
	.globl	__vx_kentry_store_in_loop_then_load
	.type	__vx_kentry_store_in_loop_then_load,@function
.set __vx_kentry_store_in_loop_then_load, store_in_loop_then_load
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym store_in_loop_then_load
