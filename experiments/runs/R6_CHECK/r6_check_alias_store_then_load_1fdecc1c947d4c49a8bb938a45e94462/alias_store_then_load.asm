	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.alias_store_then_load,"axR",@progbits
	.globl	alias_store_then_load           # -- Begin function alias_store_then_load
	.p2align	2
	.type	alias_store_then_load,@function
alias_store_then_load:                  # @alias_store_then_load
# %bb.0:
	addi	sp, sp, -48
	sw	a0, 24(sp)
	lw	a6, 0(a0)
	lw	t5, 8(a0)
	lw	a5, 16(a0)
	lw	a1, 24(a0)
	flw	fa5, 28(a0)
	flw	fa4, 32(a0)
	sw	a6, 20(sp)
	sw	t5, 16(sp)
	sw	a5, 12(sp)
	sw	a1, 8(sp)
	#APP
	csrr	a7, 3286
	#NO_APP
	sw	a7, 4(sp)
	slli	a0, a7, 5
	#APP
	csrr	a2, 3283
	#NO_APP
	slli	a7, a7, 7
	#APP
	csrr	a3, 3289
	#NO_APP
	#APP
	csrr	t0, 3295
	#NO_APP
	sltiu	t3, a2, 32
	slli	t1, a2, 2
	vx_split_n	t2, t3
	slli	a4, a3, 2
	beqz	t3, .LBB0_5
# %bb.1:
	add	s0, a7, t1
	add	t4, t0, t1
	csrr	t6, tmask
	add	s0, a6, s0
	fmv.w.x	fa3, zero
	mv	s1, a2
	j	.LBB0_3
.LBB0_2:                                # %join_stub46
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	s2
	fsw	fa2, 0(t4)
	add	s1, s1, a3
	add	s0, s0, a4
	add	t4, t4, a4
	sltiu	s2, s1, 32
	xori	s2, s2, 1
	vx_pred_n	s2, t6
	bnez	s2, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	add	s2, a0, s1
	slt	s3, s2, a1
	vx_split_n	s2, s3
	fmv.s	fa2, fa3
	beqz	s3, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	flw	fa2, 0(s0)
	j	.LBB0_2
.LBB0_5:                                # %join_stub47
	vx_join	t2
	#APP
	csrr	t2, 3280
	#NO_APP
	#APP
	csrr	t4, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t2, t4
	#NO_APP
	vx_split_n	t6, t3
	beqz	t3, .LBB0_10
# %bb.6:
	add	s1, a7, t1
	add	s0, t0, t1
	add	t5, t5, s1
	csrr	s1, tmask
	mv	s2, a2
	j	.LBB0_8
.LBB0_7:                                # %join_stub44
                                        #   in Loop: Header=BB0_8 Depth=1
	vx_join	s3
	add	s2, s2, a3
	add	t5, t5, a4
	add	s0, s0, a4
	sltiu	s3, s2, 32
	xori	s3, s3, 1
	vx_pred_n	s3, s1
	bnez	s3, .LBB0_10
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	add	s3, a0, s2
	slt	s4, s3, a1
	vx_split_n	s3, s4
	beqz	s4, .LBB0_7
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	flw	fa3, 0(s0)
	fmadd.s	fa3, fa5, fa3, fa4
	fsw	fa3, 0(t5)
	j	.LBB0_7
.LBB0_10:                               # %join_stub45
	vx_join	t6
	vx_split_n	t5, t3
	beqz	t3, .LBB0_19
# %bb.11:
	add	t0, t1, t0
	add	a7, a7, t1
	csrr	t1, tmask
	addi	t3, t0, 128
	add	a6, a6, a7
	fmv.w.x	fa5, zero
	mv	t6, a2
	j	.LBB0_13
.LBB0_12:                               # %join_stub42
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s0
	fsw	fa4, 0(t3)
	add	t6, t6, a3
	add	t3, t3, a4
	add	a6, a6, a4
	sltiu	s0, t6, 32
	xori	s0, s0, 1
	vx_pred_n	s0, t1
	bnez	s0, .LBB0_15
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	add	s0, a0, t6
	slt	s1, s0, a1
	vx_split_n	s0, s1
	fmv.s	fa4, fa5
	beqz	s1, .LBB0_12
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=1
	flw	fa4, 0(a6)
	j	.LBB0_12
.LBB0_15:
	#APP
	.insn r 11, 4, 0, zero, t2, t4
	#NO_APP
	addi	a6, t0, 128
	add	a5, a5, a7
	csrr	a7, tmask
	j	.LBB0_17
.LBB0_16:                               # %join_stub
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	t0
	add	a2, a2, a3
	add	a6, a6, a4
	add	a5, a5, a4
	sltiu	t0, a2, 32
	xori	t0, t0, 1
	vx_pred_n	t0, a7
	bnez	t0, .LBB0_20
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	add	t0, a0, a2
	slt	t1, t0, a1
	vx_split_n	t0, t1
	beqz	t1, .LBB0_16
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	flw	fa5, -128(a6)
	flw	fa4, 0(a6)
	fadd.s	fa5, fa5, fa4
	fsw	fa5, 0(a5)
	j	.LBB0_16
.LBB0_19:
	#APP
	.insn r 11, 4, 0, zero, t2, t4
	#NO_APP
.LBB0_20:                               # %join_stub43
	vx_join	t5
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	alias_store_then_load, .Lfunc_end0-alias_store_then_load
                                        # -- End function
	.globl	__vx_kentry_alias_store_then_load
	.type	__vx_kentry_alias_store_then_load,@function
.set __vx_kentry_alias_store_then_load, alias_store_then_load
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym alias_store_then_load
