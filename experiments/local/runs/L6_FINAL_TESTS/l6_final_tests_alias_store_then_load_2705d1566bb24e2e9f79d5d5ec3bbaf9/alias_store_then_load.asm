	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.alias_store_then_load,"axR",@progbits
	.globl	alias_store_then_load           # -- Begin function alias_store_then_load
	.p2align	2
	.type	alias_store_then_load,@function
alias_store_then_load:                  # @alias_store_then_load
# %bb.0:
	addi	sp, sp, -64
	sw	a0, 32(sp)
	lw	a4, 0(a0)
	lw	t4, 8(a0)
	lw	a3, 16(a0)
	lw	a1, 24(a0)
	flw	fa5, 28(a0)
	flw	fa4, 32(a0)
	sw	a4, 28(sp)
	sw	t4, 24(sp)
	sw	a3, 20(sp)
	sw	a1, 16(sp)
	#APP
	csrr	s4, 3286
	#NO_APP
	sw	s4, 12(sp)
	#APP
	csrr	a2, 3283
	#NO_APP
	fmv.w.x	fa3, zero
	slli	a0, s4, 6
	#APP
	csrr	a5, 3295
	#NO_APP
	or	a7, a2, a0
	slt	t0, a7, a1
	vx_split_n	a6, t0
	slli	a7, a7, 2
	beqz	t0, .LBB0_2
# %bb.1:
	add	t1, a4, a7
	flw	fa3, 0(t1)
.LBB0_2:                                # %join_stub34
	vx_join	a6
	slli	a6, a2, 2
	addi	t3, a2, 16
	add	s1, a5, a6
	fsw	fa3, 0(s1)
	fmv.w.x	fa3, zero
	or	t1, t3, a0
	slt	t2, t1, a1
	vx_split_n	t5, t2
	slli	t1, t1, 2
	beqz	t2, .LBB0_4
# %bb.3:
	add	t6, a4, t1
	flw	fa3, 0(t6)
.LBB0_4:                                # %join_stub33
	vx_join	t5
	slli	t3, t3, 2
	addi	s0, a2, 32
	add	t5, a5, t3
	fsw	fa3, 0(t5)
	fmv.w.x	fa3, zero
	or	t5, s0, a0
	slt	t6, t5, a1
	vx_split_n	s2, t6
	slli	t5, t5, 2
	beqz	t6, .LBB0_6
# %bb.5:
	add	s3, a4, t5
	flw	fa3, 0(s3)
.LBB0_6:                                # %join_stub32
	vx_join	s2
	slli	s0, s0, 2
	addi	s6, a2, 48
	add	s2, a5, s0
	fsw	fa3, 0(s2)
	fmv.w.x	fa3, zero
	or	s2, s6, a0
	slt	s3, s2, a1
	vx_split_n	s5, s3
	slli	s2, s2, 2
	beqz	s3, .LBB0_8
# %bb.7:
	add	s7, a4, s2
	flw	fa3, 0(s7)
.LBB0_8:                                # %join_stub31
	vx_join	s5
	slli	s6, s6, 2
	add	s5, a5, s6
	fsw	fa3, 0(s5)
	#APP
	csrr	s5, 3280
	#NO_APP
	#APP
	csrr	s7, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	slli	s4, s4, 8
	add	s4, s4, a6
	add	t4, t4, s4
	csrr	s8, tmask
	mv	s9, a2
	j	.LBB0_10
.LBB0_9:                                # %join_stub30
                                        #   in Loop: Header=BB0_10 Depth=1
	vx_join	s10
	sltiu	s10, s9, 48
	addi	s9, s9, 16
	addi	s1, s1, 64
	addi	t4, t4, 64
	xori	s10, s10, 1
	vx_pred_n	s10, s8
	bnez	s10, .LBB0_12
.LBB0_10:                               # =>This Inner Loop Header: Depth=1
	add	s10, a0, s9
	slt	s11, s10, a1
	vx_split_n	s10, s11
	beqz	s11, .LBB0_9
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=1
	flw	fa3, 0(s1)
	fmadd.s	fa3, fa5, fa3, fa4
	fsw	fa3, 0(t4)
	j	.LBB0_9
.LBB0_12:
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	vx_split_n	t4, t0
	fmv.w.x	fa5, zero
	beqz	t0, .LBB0_14
# %bb.13:
	add	a7, a4, a7
	flw	fa5, 0(a7)
.LBB0_14:                               # %join_stub29
	addi	a7, a5, 256
	vx_join	t4
	add	t0, a7, a6
	fsw	fa5, 0(t0)
	vx_split_n	t0, t2
	fmv.w.x	fa5, zero
	beqz	t2, .LBB0_16
# %bb.15:
	add	t1, a4, t1
	flw	fa5, 0(t1)
.LBB0_16:                               # %join_stub28
	vx_join	t0
	add	t3, a7, t3
	fsw	fa5, 0(t3)
	vx_split_n	t0, t6
	fmv.w.x	fa5, zero
	beqz	t6, .LBB0_18
# %bb.17:
	add	t5, a4, t5
	flw	fa5, 0(t5)
.LBB0_18:                               # %join_stub27
	vx_join	t0
	add	s0, a7, s0
	fsw	fa5, 0(s0)
	vx_split_n	t0, s3
	fmv.w.x	fa5, zero
	beqz	s3, .LBB0_20
# %bb.19:
	add	a4, a4, s2
	flw	fa5, 0(a4)
.LBB0_20:                               # %join_stub26
	vx_join	t0
	add	a7, a7, s6
	fsw	fa5, 0(a7)
	#APP
	.insn r 11, 4, 0, zero, s5, s7
	#NO_APP
	add	a5, a5, a6
	addi	a4, a5, 256
	add	a3, a3, s4
	csrr	a5, tmask
	j	.LBB0_22
.LBB0_21:                               # %join_stub
                                        #   in Loop: Header=BB0_22 Depth=1
	vx_join	a6
	sltiu	a6, a2, 48
	addi	a2, a2, 16
	addi	a4, a4, 64
	addi	a3, a3, 64
	xori	a6, a6, 1
	vx_pred_n	a6, a5
	bnez	a6, .LBB0_24
.LBB0_22:                               # =>This Inner Loop Header: Depth=1
	add	a6, a0, a2
	slt	a7, a6, a1
	vx_split_n	a6, a7
	beqz	a7, .LBB0_21
# %bb.23:                               #   in Loop: Header=BB0_22 Depth=1
	flw	fa5, -256(a4)
	flw	fa4, 0(a4)
	fadd.s	fa5, fa5, fa4
	fsw	fa5, 0(a3)
	j	.LBB0_21
.LBB0_24:
	addi	sp, sp, 64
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
