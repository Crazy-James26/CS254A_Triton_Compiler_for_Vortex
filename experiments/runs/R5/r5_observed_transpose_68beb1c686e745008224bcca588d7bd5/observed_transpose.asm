	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.observed_transpose,"axR",@progbits
	.globl	observed_transpose              # -- Begin function observed_transpose
	.p2align	2
	.type	observed_transpose,@function
observed_transpose:                     # @observed_transpose
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	a0, 8(sp)
	#APP
	csrr	s0, 3283
	#NO_APP
	#APP
	csrr	s1, 3289
	#NO_APP
	#APP
	csrr	s8, 3295
	#NO_APP
	sltiu	a2, s0, 128
	slli	s4, s0, 1
	vx_split_n	a1, a2
	slli	s2, s1, 1
	beqz	a2, .LBB0_3
# %bb.1:
	lw	a3, 8(a0)
	add	a4, s8, s4
	csrr	a5, tmask
	mv	a6, s0
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	andi	a7, a6, 112
	andi	t0, a6, 15
	slli	a7, a7, 1
	slli	t0, t0, 1
	add	a7, a3, a7
	add	a7, a7, t0
	lh	a7, 0(a7)
	add	a6, a6, s1
	sltiu	t0, a6, 128
	sh	a7, 0(a4)
	add	a4, a4, s2
	vx_pred	t0, a5
	bnez	t0, .LBB0_2
.LBB0_3:                                # %join_stub27
	vx_join	a1
	#APP
	csrr	a3, 3280
	#NO_APP
	#APP
	csrr	a4, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	sltiu	a5, s0, 256
	vx_split_n	a1, a5
	beqz	a5, .LBB0_6
# %bb.4:
	lw	a5, 0(a0)
	add	a6, s4, s8
	addi	a6, a6, 256
	csrr	a7, tmask
	mv	t0, s0
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	andi	t1, t0, 240
	andi	t2, t0, 15
	slli	t1, t1, 1
	slli	t2, t2, 1
	add	t1, a5, t1
	add	t1, t1, t2
	lh	t1, 0(t1)
	add	t0, t0, s1
	sltiu	t2, t0, 256
	sh	t1, 0(a6)
	add	a6, a6, s2
	vx_pred	t2, a7
	bnez	t2, .LBB0_5
.LBB0_6:                                # %join_stub26
	addi	t1, s8, 256
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	srli	t0, s0, 2
	lui	a5, 512
	fmv.w.x	ft0, zero
	#APP
	csrr	a6, tid
	#NO_APP
	#APP
	csrr	a7, ng
	#NO_APP
	slli	t0, t0, 7
	add	a1, t1, t0
	add	t0, s8, t0
	addi	t1, a1, 16
	slli	t2, a6, 1
	slli	t3, a6, 3
	sub	a7, s8, a7
	slli	t4, a6, 4
	andi	a6, a6, 1
	andi	t2, t2, 2
	andi	t3, t3, -16
	or	t5, t3, t2
	slli	t2, t2, 1
	slli	t3, t3, 1
	slli	t5, t5, 1
	add	t6, a1, t2
	add	t2, t2, t3
	add	t3, t6, t3
	addi	t6, t5, 8
	addi	s5, t5, 64
	addi	t5, t5, 72
	add	s6, a1, t6
	add	s7, a1, s5
	add	a1, a1, t5
	flw	fs8, 0(t3)
	flw	fs9, 0(s6)
	flw	fs10, 0(s7)
	flw	fs11, 0(a1)
	or	a1, a7, a5
	addi	a7, a7, 16
	andi	t3, t4, -32
	add	t2, t1, t2
	add	t6, t1, t6
	add	s5, t1, s5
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
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	flw	fs8, 0(t2)
	flw	fs9, 0(t6)
	flw	fs10, 0(s5)
	flw	fs11, 0(t1)
	slli	a6, a6, 2
	or	a1, a7, a5
	add	a6, t3, a6
	add	a6, t0, a6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	fsw	ft0, 768(a6)
	fsw	ft2, 776(a6)
	fsw	ft4, 784(a6)
	fsw	ft6, 792(a6)
	fsw	ft1, 832(a6)
	fsw	ft3, 840(a6)
	fsw	ft5, 848(a6)
	fsw	ft7, 856(a6)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	vx_split_n	a1, a2
	beqz	a2, .LBB0_11
# %bb.7:
	lw	a5, 16(a0)
	add	a6, s8, s4
	csrr	a7, tmask
	mv	t0, s0
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	andi	t1, t0, 112
	andi	t2, t0, 15
	slli	t1, t1, 1
	slli	t2, t2, 1
	add	t1, a5, t1
	add	t1, t1, t2
	lh	t1, 0(t1)
	add	t0, t0, s1
	sltiu	t2, t0, 128
	sh	t1, 0(a6)
	add	a6, a6, s2
	vx_pred	t2, a7
	bnez	t2, .LBB0_8
# %bb.9:
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	slli	a4, s0, 2
	lw	a3, 24(a0)
	add	a4, a4, s8
	addi	a4, a4, 768
	slli	a5, s1, 2
	csrr	a6, tmask
	mv	a7, s0
.LBB0_10:                               # =>This Inner Loop Header: Depth=1
	andi	t0, a7, 120
	andi	t1, a7, 7
	flw	fa5, 0(a4)
	add	a7, a7, s1
	add	a4, a4, a5
	slli	t0, t0, 2
	slli	t1, t1, 2
	add	t0, a3, t0
	add	t0, t0, t1
	sltiu	t1, a7, 128
	fsw	fa5, 0(t0)
	vx_pred	t1, a6
	bnez	t1, .LBB0_10
	j	.LBB0_12
.LBB0_11:
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
.LBB0_12:                               # %join_stub25
	vx_join	a1
	vx_split_n	a1, a2
	beqz	a2, .LBB0_18
# %bb.13:
	sw	a1, 4(sp)                       # 4-byte Folded Spill
	lw	s6, 24(a0)
	mv	s5, s4
	mv	s3, s8
	add	s7, s8, s4
	addi	s8, s6, 1024
	csrr	s9, tmask
	mv	s10, s0
.LBB0_14:                               # =>This Inner Loop Header: Depth=1
	lhu	a0, 0(s7)
	andi	s11, s10, 112
	andi	s4, s10, 15
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s11, s11, 2
	slli	s4, s4, 2
	add	s10, s10, s1
	add	s7, s7, s2
	add	s11, s8, s11
	add	s4, s11, s4
	sltiu	a0, s10, 128
	fsw	fa0, 0(s4)
	vx_pred	a0, s9
	bnez	a0, .LBB0_14
# %bb.15:
	addi	s6, s6, 512
	add	s3, s3, s5
	csrr	s4, tmask
.LBB0_16:                               # =>This Inner Loop Header: Depth=1
	lhu	a0, 0(s3)
	andi	s7, s0, 112
	andi	s8, s0, 15
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s7, s7, 2
	slli	s8, s8, 2
	add	s0, s0, s1
	add	s3, s3, s2
	add	s7, s6, s7
	add	s7, s7, s8
	sltiu	a0, s0, 128
	fsw	fa0, 0(s7)
	vx_pred	a0, s4
	bnez	a0, .LBB0_16
# %bb.17:                               # %.loopexit.loopexit
	lw	a1, 4(sp)                       # 4-byte Folded Reload
.LBB0_18:                               # %join_stub
	vx_join	a1
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	observed_transpose, .Lfunc_end0-observed_transpose
                                        # -- End function
	.globl	__vx_kentry_observed_transpose
	.type	__vx_kentry_observed_transpose,@function
.set __vx_kentry_observed_transpose, observed_transpose
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym observed_transpose
