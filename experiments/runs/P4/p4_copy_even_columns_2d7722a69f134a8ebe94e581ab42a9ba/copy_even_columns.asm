	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.copy_even_columns,"axR",@progbits
	.globl	copy_even_columns               # -- Begin function copy_even_columns
	.p2align	2
	.type	copy_even_columns,@function
copy_even_columns:                      # @copy_even_columns
# %bb.0:
	addi	sp, sp, -64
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
	sltiu	a6, a1, 128
	slli	a5, a1, 1
	vx_split_n	a7, a6
	slli	a3, a2, 1
	beqz	a6, .LBB0_5
# %bb.1:
	#APP
	csrr	t3, 3286
	#NO_APP
	#APP
	csrr	t4, 3287
	#NO_APP
	lw	t0, 16(a0)
	lw	t1, 20(a0)
	add	t2, a4, a5
	slli	t3, t3, 4
	slli	t4, t4, 3
	csrr	t5, tmask
	mv	t6, a1
	j	.LBB0_3
.LBB0_2:                                # %join_stub16
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	s3
	sh	s0, 0(t2)
	add	t6, t6, a2
	add	t2, t2, a3
	sltiu	s0, t6, 128
	xori	s0, s0, 1
	vx_pred_n	s0, t5
	bnez	s0, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	s0, 0
	srli	s1, t6, 3
	andi	s3, t6, 7
	or	s2, s1, t3
	or	s1, s3, t4
	slt	s3, s2, t0
	slt	s4, s1, t1
	not	s3, s3
	not	s4, s4
	or	s3, s3, s4
	or	s3, t6, s3
	andi	s4, s3, 1
	vx_split	s3, s4
	bnez	s4, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	lw	s0, 0(a0)
	mul	s2, s2, t1
	slli	s2, s2, 1
	add	s0, s0, s2
	slli	s1, s1, 1
	add	s0, s0, s1
	lh	s0, 0(s0)
	j	.LBB0_2
.LBB0_5:                                # %join_stub17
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
	#APP
	csrr	t2, 3287
	#NO_APP
	lw	a6, 16(a0)
	lw	t0, 20(a0)
	add	a4, a4, a5
	slli	a5, t1, 4
	slli	t1, t2, 3
	csrr	t2, tmask
	j	.LBB0_8
.LBB0_7:                                # %join_stub
                                        #   in Loop: Header=BB0_8 Depth=1
	vx_join	t4
	add	a1, a1, a2
	add	a4, a4, a3
	sltiu	t3, a1, 128
	xori	t3, t3, 1
	vx_pred_n	t3, t2
	bnez	t3, .LBB0_10
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	srli	t3, a1, 3
	andi	t4, a1, 7
	or	t5, t3, a5
	or	t3, t4, t1
	slt	t4, t5, a6
	slt	t6, t3, t0
	and	t6, t4, t6
	vx_split_n	t4, t6
	beqz	t6, .LBB0_7
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	lw	t6, 8(a0)
	lh	s0, 0(a4)
	mul	t5, t5, t0
	slli	t5, t5, 1
	add	t5, t6, t5
	slli	t3, t3, 1
	add	t3, t5, t3
	sh	s0, 0(t3)
	j	.LBB0_7
.LBB0_10:                               # %join_stub15
	vx_join	a7
	addi	sp, sp, 64
	ret
.Lfunc_end0:
	.size	copy_even_columns, .Lfunc_end0-copy_even_columns
                                        # -- End function
	.globl	__vx_kentry_copy_even_columns
	.type	__vx_kentry_copy_even_columns,@function
.set __vx_kentry_copy_even_columns, copy_even_columns
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym copy_even_columns
