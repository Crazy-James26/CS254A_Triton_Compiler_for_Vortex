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
	sw	a0, 12(sp)
	#APP
	csrr	a4, 3283
	#NO_APP
	#APP
	csrr	a5, 3289
	#NO_APP
	#APP
	csrr	a2, 3295
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	t0, 3281
	#NO_APP
	addi	a3, a7, 256
	bnez	t0, .LBB0_2
# %bb.1:
	li	a1, 0
	lui	t1, 524288
	addi	t1, t1, 1
	#APP
	.insn r 11, 6, 0, t1, a3, t1
	#NO_APP
	#APP
	csrr	t1, 3286
	#NO_APP
	slli	t2, a3, 4
	slli	t1, t1, 4
	mv	t6, a2
	#APP
	.insn r4 43, 0, 0, t6, t2, a1, t1
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_2:
	#APP
	.insn r 11, 4, 0, zero, a3, a6
	#NO_APP
	addi	a1, a2, 512
	bnez	t0, .LBB0_4
# %bb.3:
	lui	t1, 524288
	addi	t1, t1, 1
	#APP
	.insn r 11, 6, 0, t1, a3, t1
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	slli	t2, a3, 4
	addi	t2, t2, 1
	slli	t1, t1, 3
	mv	t6, a1
	#APP
	.insn r4 43, 0, 0, t6, t2, t1, t0
	#NO_APP
	#APP
	.insn r 11, 0, 3, zero, t6, zero

	#NO_APP
.LBB0_4:
	#APP
	.insn r 11, 4, 0, zero, a3, a6
	#NO_APP
	srli	t0, a4, 2
	fmv.w.x	ft0, zero
	#APP
	csrr	a3, tid
	#NO_APP
	#APP
	csrr	t2, ng
	#NO_APP
	slli	t0, t0, 7
	add	t0, a2, t0
	addi	t1, t0, 16
	slli	t3, a3, 1
	slli	t4, a3, 3
	sub	a1, a1, t2
	sub	t2, a2, t2
	andi	t3, t3, 2
	andi	t4, t4, -16
	or	t5, t4, t3
	slli	t3, t3, 1
	slli	t4, t4, 1
	slli	t5, t5, 1
	add	t6, t0, t3
	add	t3, t3, t4
	add	t4, t6, t4
	addi	t6, t5, 8
	addi	s0, t5, 64
	addi	t5, t5, 72
	add	s1, t0, t6
	add	s2, t0, s0
	add	s3, t0, t5
	flw	fs8, 0(t4)
	flw	fs9, 0(s1)
	flw	fs10, 0(s2)
	flw	fs11, 0(s3)
	slli	t4, a3, 4
	andi	s1, a3, 1
	addi	a3, t2, 640
	add	t3, t1, t3
	add	t6, t1, t6
	add	s0, t1, s0
	add	t1, t1, t5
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
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	flw	fs8, 0(t3)
	flw	fs9, 0(t6)
	flw	fs10, 0(s0)
	flw	fs11, 0(t1)
	andi	a1, t4, -32
	slli	s1, s1, 2
	add	a1, a1, s1
	add	t0, t0, a1
	mv	a1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	fsw	ft0, 768(t0)
	fsw	ft2, 776(t0)
	fsw	ft4, 784(t0)
	fsw	ft6, 792(t0)
	fsw	ft1, 832(t0)
	fsw	ft3, 840(t0)
	fsw	ft5, 848(t0)
	fsw	ft7, 856(t0)
	#APP
	.insn r 11, 4, 0, zero, a7, a6
	#NO_APP
	sltiu	a3, a4, 128
	vx_split_n	a1, a3
	beqz	a3, .LBB0_9
# %bb.5:
	#APP
	csrr	t0, 3286
	#NO_APP
	#APP
	csrr	t1, 3287
	#NO_APP
	lw	a3, 24(a0)
	lw	a6, 28(a0)
	slli	t2, a4, 2
	slli	a7, a5, 2
	add	a2, t2, a2
	addi	a2, a2, 768
	slli	t0, t0, 4
	slli	t1, t1, 3
	csrr	t2, tmask
	j	.LBB0_7
.LBB0_6:                                # %join_stub
                                        #   in Loop: Header=BB0_7 Depth=1
	vx_join	t4
	add	a4, a4, a5
	add	a2, a2, a7
	sltiu	t3, a4, 128
	xori	t3, t3, 1
	vx_pred_n	t3, t2
	bnez	t3, .LBB0_9
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	srli	t3, a4, 3
	andi	t4, a4, 7
	or	t5, t3, t0
	or	t3, t4, t1
	slt	t4, t5, a3
	slt	t6, t3, a6
	and	t6, t4, t6
	vx_split_n	t4, t6
	beqz	t6, .LBB0_6
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=1
	lw	t6, 16(a0)
	flw	fa5, 0(a2)
	mul	t5, t5, a6
	slli	t5, t5, 2
	add	t5, t6, t5
	slli	t3, t3, 2
	add	t3, t5, t3
	fsw	fa5, 0(t3)
	j	.LBB0_6
.LBB0_9:                                # %join_stub6
	vx_join	a1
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
