	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm_one_k_tile,"axR",@progbits
	.globl	gemm_one_k_tile                 # -- Begin function gemm_one_k_tile
	.p2align	2
	.type	gemm_one_k_tile,@function
gemm_one_k_tile:                        # @gemm_one_k_tile
# %bb.0:
	addi	sp, sp, -80
	sw	a0, 32(sp)
	lw	a1, 0(a0)
	lw	a4, 8(a0)
	lw	a6, 16(a0)
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	lw	a0, 32(a0)
	sw	a1, 28(sp)
	sw	a4, 24(sp)
	sw	a6, 20(sp)
	sw	a2, 16(sp)
	sw	a3, 12(sp)
	sw	a0, 8(sp)
	#APP
	csrr	t0, 3286
	#NO_APP
	sw	t0, 4(sp)
	#APP
	csrr	t1, 3287
	#NO_APP
	sw	t1, 0(sp)
	#APP
	csrr	a7, 3283
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	#APP
	csrr	a4, 3282
	#NO_APP
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	t2, 3281
	#NO_APP
	addi	t3, a5, 256
	slli	t0, t0, 4
	bnez	t2, .LBB0_2
# %bb.1:
	li	a1, 0
	slli	t4, t3, 4
	lui	t5, 524288
	addi	t5, t5, 1
	#APP
	.insn r 11, 6, 0, t5, t3, t5
	#NO_APP
	mv	t6, a0
	#APP
	.insn r4 43, 0, 0, t6, t4, a1, t0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, t3, a4
	#NO_APP
	addi	a1, a0, 512
	beqz	t2, .LBB0_4
# %bb.3:
	slli	t2, t1, 3
	j	.LBB0_5
.LBB0_4:
	li	t4, 0
	slli	t5, t3, 4
	slli	t2, t1, 3
	lui	t6, 524288
	addi	t5, t5, 1
	addi	t6, t6, 1
	#APP
	.insn r 11, 6, 0, t6, t3, t6
	#NO_APP
	mv	t6, a1
	#APP
	.insn r4 43, 0, 0, t6, t5, t2, t4
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_5:
	#APP
	.insn r 11, 4, 0, zero, t3, a4
	#NO_APP
	slli	t3, a7, 5
	fmv.w.x	ft0, zero
	addi	t4, a0, 768
	andi	t5, a7, 7
	slli	t6, a7, 2
	srli	s0, a7, 3
	slli	s1, t1, 5
	slli	t1, a3, 3
	li	s2, 127
	#APP
	csrr	s3, tid
	#NO_APP
	#APP
	csrr	s4, ng
	#NO_APP
	andi	s5, t3, 384
	or	t3, t2, t5
	add	t2, t4, t6
	add	t0, s0, t0
	slli	t5, t5, 2
	sub	a7, s2, a7
	add	t6, a0, s5
	add	t4, t4, s5
	mul	s0, a3, t0
	add	t5, s1, t5
	srli	a7, a7, 3
	addi	s1, t6, 16
	slli	s0, s0, 2
	add	a6, a6, t5
	andi	a7, a7, -2
	add	a6, a6, s0
	slli	t5, s3, 1
	slli	s0, s3, 3
	sub	a1, a1, s4
	sub	a0, a0, s4
	andi	s2, s3, 1
	slli	s3, s3, 4
	andi	t5, t5, 2
	andi	s0, s0, -16
	addi	a0, a0, 640
	or	s4, s0, t5
	slli	t5, t5, 1
	slli	s0, s0, 1
	slli	s4, s4, 1
	add	s5, t6, t5
	add	t5, t5, s0
	add	s0, s5, s0
	addi	s5, s4, 8
	addi	s6, s4, 64
	addi	s4, s4, 72
	add	s7, t6, s5
	add	s8, t6, s6
	add	t6, t6, s4
	flw	fs8, 0(s0)
	flw	fs9, 0(s7)
	flw	fs10, 0(s8)
	flw	fs11, 0(t6)
	add	t5, s1, t5
	add	s5, s1, s5
	add	s6, s1, s6
	add	s1, s1, s4
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, a4
	#NO_APP
	flw	fs8, 0(t5)
	flw	fs9, 0(s5)
	flw	fs10, 0(s6)
	flw	fs11, 0(s1)
	andi	a1, s3, -32
	slli	s2, s2, 2
	add	a1, a1, s2
	add	t4, t4, a1
	mv	a1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, a4
	#NO_APP
	fsw	ft0, 0(t4)
	fsw	ft2, 8(t4)
	fsw	ft4, 16(t4)
	fsw	ft6, 24(t4)
	fsw	ft1, 64(t4)
	fsw	ft3, 72(t4)
	fsw	ft5, 80(t4)
	fsw	ft7, 88(t4)
	#APP
	.insn r 11, 4, 0, zero, a5, a4
	#NO_APP
	add	a0, t0, a7
	addi	a0, a0, 2
	csrr	a1, tmask
	slt	a3, t3, a3
	j	.LBB0_7
.LBB0_6:                                # %join_stub
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	a4
	addi	t2, t2, 64
	add	a6, a6, t1
	addi	t0, t0, 2
	xor	a4, t0, a0
	seqz	a4, a4
	vx_pred_n	a4, a1
	bnez	a4, .LBB0_9
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	slt	a4, t0, a2
	and	a5, a3, a4
	vx_split_n	a4, a5
	beqz	a5, .LBB0_6
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	flw	fa5, 0(t2)
	fsw	fa5, 0(a6)
	j	.LBB0_6
.LBB0_9:
	addi	sp, sp, 80
	ret
.Lfunc_end0:
	.size	gemm_one_k_tile, .Lfunc_end0-gemm_one_k_tile
                                        # -- End function
	.globl	__vx_kentry_gemm_one_k_tile
	.type	__vx_kentry_gemm_one_k_tile,@function
.set __vx_kentry_gemm_one_k_tile, gemm_one_k_tile
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym gemm_one_k_tile
