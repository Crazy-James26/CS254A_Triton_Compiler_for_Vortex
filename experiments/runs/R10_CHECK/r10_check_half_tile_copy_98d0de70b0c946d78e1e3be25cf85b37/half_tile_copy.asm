	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.half_tile_copy,"axR",@progbits
	.globl	half_tile_copy                  # -- Begin function half_tile_copy
	.p2align	2
	.type	half_tile_copy,@function
half_tile_copy:                         # @half_tile_copy
# %bb.0:
	addi	sp, sp, -48
	sw	a0, 32(sp)
	lw	t1, 0(a0)
	lw	a1, 8(a0)
	lw	a2, 16(a0)
	lw	a6, 20(a0)
	sw	t1, 28(sp)
	sw	a1, 24(sp)
	sw	a2, 20(sp)
	sw	a6, 16(sp)
	#APP
	csrr	a7, 3286
	#NO_APP
	sw	a7, 12(sp)
	#APP
	csrr	a3, 3283
	#NO_APP
	#APP
	csrr	a4, 3295
	#NO_APP
	slli	a0, a7, 4
	slli	a5, a3, 1
	bltz	a2, .LBB0_7
# %bb.1:
	bltz	a6, .LBB0_7
# %bb.2:
	lui	t0, 32768
	addi	t0, t0, -2
	bltu	t0, a7, .LBB0_7
# %bb.3:
	addi	a7, a0, 16
	bltu	a2, a7, .LBB0_7
# %bb.4:
	li	a7, 33
	bltu	a6, a7, .LBB0_7
# %bb.5:
	andi	a7, a6, 1
	bnez	a7, .LBB0_7
# %bb.6:
	mul	a7, a0, a6
	slli	a7, a7, 1
	add	a7, t1, a7
	addi	a7, a7, 2
	andi	a7, a7, 3
	beqz	a7, .LBB0_17
.LBB0_7:
	addi	s4, a3, 1
	addi	a7, a3, 17
	srli	t3, a3, 5
	addi	t4, a3, 48
	slli	t0, a6, 2
	addi	t5, a3, 32
	addi	t6, a3, 16
	li	s0, 511
	csrr	t2, tmask
	add	t3, t3, a0
	srli	t4, t4, 5
	srli	t5, t5, 5
	srli	t6, t6, 5
	sub	s0, s0, a3
	add	t4, t4, a0
	mul	s1, a6, t3
	add	t5, t5, a0
	add	t6, t6, a0
	srli	s0, s0, 5
	mul	s2, a6, t4
	slli	s1, s1, 1
	mul	s3, a6, t5
	mul	s5, a6, t6
	andi	s0, s0, -2
	slli	s2, s2, 1
	add	s1, s1, t1
	slli	s3, s3, 1
	slli	s5, s5, 1
	add	s6, t3, s0
	add	s2, s2, t1
	addi	s0, s1, 2
	add	s3, s3, t1
	add	s5, s5, t1
	addi	t1, s6, 2
	addi	s1, s2, 34
	addi	s2, s3, 2
	addi	s3, s5, 34
	slt	s4, s4, a6
	mv	s5, a4
	j	.LBB0_9
.LBB0_8:                                # %join_stub
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	sh	s9, 96(s6)
	addi	t3, t3, 2
	add	s1, s1, t0
	addi	t4, t4, 2
	add	s0, s0, t0
	add	s2, s2, t0
	addi	t5, t5, 2
	addi	s5, s5, 128
	add	s3, s3, t0
	addi	t6, t6, 2
	xor	s6, t3, t1
	seqz	s6, s6
	vx_pred_n	s6, t2
	bnez	s6, .LBB0_19
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	li	s8, 0
	slt	s6, t3, a2
	and	s7, s4, s6
	vx_split_n	s6, s7
	beqz	s7, .LBB0_11
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	add	s7, s0, a5
	lh	s8, 0(s7)
.LBB0_11:                               # %join_stub82
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s6
	li	s9, 0
	slt	s7, a7, a6
	add	s6, s5, a5
	slt	s10, t6, a2
	sh	s8, 0(s6)
	and	s10, s7, s10
	vx_split_n	s8, s10
	beqz	s10, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_9 Depth=1
	add	s9, s3, a5
	lh	s9, 0(s9)
.LBB0_13:                               # %join_stub81
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s8
	li	s8, 0
	sh	s9, 32(s6)
	slt	s9, t5, a2
	and	s10, s4, s9
	vx_split_n	s9, s10
	beqz	s10, .LBB0_15
# %bb.14:                               #   in Loop: Header=BB0_9 Depth=1
	add	s8, s2, a5
	lh	s8, 0(s8)
.LBB0_15:                               # %join_stub80
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s9
	li	s9, 0
	sh	s8, 64(s6)
	slt	s8, t4, a2
	and	s8, s7, s8
	vx_split_n	s7, s8
	beqz	s8, .LBB0_8
# %bb.16:                               #   in Loop: Header=BB0_9 Depth=1
	add	s8, s1, a5
	lh	s9, 0(s8)
	j	.LBB0_8
.LBB0_17:
	slli	a7, a3, 2
	addi	t0, a3, -64
	srli	t3, a3, 4
	slli	t2, a6, 3
	addi	t4, a3, 48
	addi	t5, a3, 32
	addi	t6, a3, 16
	add	t3, t3, a0
	srli	t4, t4, 4
	srli	t5, t5, 4
	srli	t6, t6, 4
	mul	t3, a6, t3
	add	t4, t4, a0
	add	t5, t5, a0
	add	t6, t6, a0
	slli	t3, t3, 1
	mul	t4, a6, t4
	mul	t5, a6, t5
	mul	a6, a6, t6
	add	t3, t3, t1
	slli	t4, t4, 1
	slli	t5, t5, 1
	slli	t6, a6, 1
	addi	a6, t3, 2
	add	t4, t4, t1
	add	t3, t5, t1
	add	t6, t6, t1
	addi	t1, t4, 2
	addi	t3, t3, 2
	addi	t4, t6, 2
	csrr	t5, tmask
	mv	t6, a4
.LBB0_18:                               # =>This Inner Loop Header: Depth=1
	add	s0, a6, a7
	lw	s0, 0(s0)
	add	s1, t6, a7
	sw	s0, 0(s1)
	add	s0, t4, a7
	lw	s0, 0(s0)
	sw	s0, 64(s1)
	add	s0, t3, a7
	lw	s0, 0(s0)
	sw	s0, 128(s1)
	add	s0, t1, a7
	addi	t0, t0, 64
	add	a6, a6, t2
	addi	t6, t6, 256
	lw	s0, 0(s0)
	add	t1, t1, t2
	add	t3, t3, t2
	add	t4, t4, t2
	sw	s0, 192(s1)
	sltiu	s0, t0, 192
	vx_pred	s0, t5
	bnez	s0, .LBB0_18
.LBB0_19:                               # %.loopexit
	#APP
	csrr	a6, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	add	a4, a4, a5
	csrr	a5, tmask
	j	.LBB0_21
.LBB0_20:                               # %join_stub83
                                        #   in Loop: Header=BB0_21 Depth=1
	vx_join	a6
	sltiu	a6, a3, 496
	addi	a3, a3, 16
	addi	a4, a4, 32
	xori	a6, a6, 1
	vx_pred_n	a6, a5
	bnez	a6, .LBB0_23
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	srli	a7, a3, 5
	add	a7, a7, a0
	slt	t0, a7, a2
	vx_split_n	a6, t0
	beqz	t0, .LBB0_20
# %bb.22:                               #   in Loop: Header=BB0_21 Depth=1
	slli	a7, a7, 6
	lh	t0, 0(a4)
	add	a7, a1, a7
	andi	t1, a3, 31
	slli	t1, t1, 1
	add	a7, a7, t1
	sh	t0, 0(a7)
	j	.LBB0_20
.LBB0_23:
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	half_tile_copy, .Lfunc_end0-half_tile_copy
                                        # -- End function
	.globl	__vx_kentry_half_tile_copy
	.type	__vx_kentry_half_tile_copy,@function
.set __vx_kentry_half_tile_copy, half_tile_copy
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym half_tile_copy
