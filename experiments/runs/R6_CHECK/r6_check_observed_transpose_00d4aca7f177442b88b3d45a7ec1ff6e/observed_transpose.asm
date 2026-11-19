	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.observed_transpose,"axR",@progbits
	.globl	observed_transpose              # -- Begin function observed_transpose
	.p2align	2
	.type	observed_transpose,@function
observed_transpose:                     # @observed_transpose
# %bb.0:
	addi	sp, sp, -80
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	a0, 28(sp)
	lw	a1, 0(a0)
	lw	a4, 8(a0)
	lw	a3, 16(a0)
	lw	a0, 24(a0)
	sw	a1, 24(sp)
	sw	a4, 20(sp)
	sw	a3, 16(sp)
	sw	a0, 12(sp)
	#APP
	csrr	s0, 3283
	#NO_APP
	#APP
	csrr	a2, 3295
	#NO_APP
	slli	a5, s0, 1
	add	a4, a4, a5
	add	a6, a2, a5
	csrr	a7, tmask
	mv	t0, s0
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	andi	t1, t0, 112
	slli	t1, t1, 1
	add	t1, a4, t1
	lh	t1, 0(t1)
	sh	t1, 0(a6)
	sltiu	t1, t0, 112
	addi	t0, t0, 16
	addi	a6, a6, 32
	vx_pred	t1, a7
	bnez	t1, .LBB0_1
# %bb.2:
	#APP
	csrr	a4, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	addi	s3, a2, 256
	add	a1, a1, a5
	add	a7, s3, a5
	csrr	t0, tmask
	mv	t1, s0
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	andi	t2, t1, 240
	slli	t2, t2, 1
	add	t2, a1, t2
	lh	t2, 0(t2)
	sh	t2, 0(a7)
	sltiu	t2, t1, 240
	addi	t1, t1, 16
	addi	a7, a7, 32
	vx_pred	t2, t0
	bnez	t2, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	addi	t3, a2, 768
	slli	a1, s0, 4
	andi	a7, s0, 7
	srli	t1, s0, 2
	li	t2, 127
	add	t0, t3, a5
	slli	t4, a7, 5
	andi	t1, t1, -2
	sub	t2, t2, s0
	add	t1, t4, t1
	slli	t2, t2, 1
	add	t1, a2, t1
	andi	t2, t2, -32
	add	t2, t2, a5
	add	t2, t2, a2
	addi	t2, t2, 800
	csrr	t4, tmask
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	lh	t5, 0(t1)
	addi	t1, t1, 4
	sh	t5, 0(t0)
	addi	t0, t0, 32
	xor	t5, t0, t2
	seqz	t5, t5
	vx_pred_n	t5, t4
	beqz	t5, .LBB0_5
# %bb.6:
	lui	t5, 524288
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	addi	t2, a2, 1536
	andi	a1, a1, 192
	slli	t0, s0, 2
	addi	t5, t5, -8
	andi	t6, t0, 4
	srli	s1, a7, 1
	srli	t1, s0, 3
	csrr	t4, tmask
	mv	s2, s0
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	and	s4, s2, t5
	andi	s5, t1, 4
	andi	s6, t1, 3
	or	s5, s5, s1
	or	s6, s6, t6
	slli	s5, s5, 3
	or	s5, s5, s6
	sltiu	s6, s2, 48
	addi	s2, s2, 16
	or	s4, s4, a7
	slli	s4, s4, 1
	add	s4, t3, s4
	lh	s4, 0(s4)
	addi	t1, t1, 2
	slli	s5, s5, 1
	add	s5, t2, s5
	sh	s4, 0(s5)
	vx_pred	s6, t4
	bnez	s6, .LBB0_7
# %bb.8:
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	#APP
	csrr	t1, tid
	#NO_APP
	slli	a1, a1, 1
	add	s3, s3, a1
	slli	a1, t1, 1
	slli	t4, t1, 3
	andi	a1, a1, 2
	andi	s4, t4, -16
	slli	s2, a1, 1
	slli	t4, s4, 1
	or	s5, s4, a1
	add	a1, s3, s2
	slli	s4, s5, 1
	addi	s6, s5, 32
	add	a1, a1, t4
	add	s7, s3, s4
	slli	s4, s6, 1
	add	s6, s3, s4
	flw	fs8, 0(a1)
	flw	fs9, 8(s7)
	flw	fs10, 0(s6)
	flw	fs11, 8(s6)
	#APP
	csrr	a1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	slli	s7, a7, 1
	addi	s6, s5, 4
	sub	a1, t2, a1
	addi	s5, s5, 36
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
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	add	t3, t3, s7
	addi	t3, t3, 128
	srli	s7, s0, 3
	csrr	s8, tmask
	mv	s9, s0
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	and	s10, s9, t5
	andi	s11, s7, 4
	andi	ra, s7, 3
	or	s11, s11, s1
	or	ra, ra, t6
	slli	s11, s11, 3
	or	s11, s11, ra
	sltiu	ra, s9, 48
	addi	s9, s9, 16
	slli	s10, s10, 1
	add	s10, t3, s10
	lh	s10, 0(s10)
	addi	s7, s7, 2
	slli	s11, s11, 1
	add	s11, t2, s11
	sh	s10, 0(s11)
	vx_pred	ra, s8
	bnez	ra, .LBB0_9
# %bb.10:
	slli	t2, s0, 5
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	addi	s3, s3, 16
	slli	s6, s6, 1
	slli	s5, s5, 1
	add	s2, s3, s2
	add	s6, s3, s6
	add	s4, s3, s4
	add	s3, s3, s5
	slli	t3, t1, 4
	andi	t1, t1, 1
	andi	t2, t2, 384
	andi	t3, t3, -32
	add	t4, s2, t4
	flw	fs8, 0(t4)
	flw	fs9, 0(s6)
	flw	fs10, 0(s4)
	flw	fs11, 0(s3)
	slli	t1, t1, 2
	add	t2, a2, t2
	add	t1, t3, t1
	add	t1, t2, t1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	fsw	ft0, 1024(t1)
	fsw	ft2, 1032(t1)
	fsw	ft4, 1040(t1)
	fsw	ft6, 1048(t1)
	fsw	ft1, 1088(t1)
	fsw	ft3, 1096(t1)
	fsw	ft5, 1104(t1)
	fsw	ft7, 1112(t1)
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	add	a3, a3, a5
	add	s1, a2, a5
	addi	a1, s1, 768
	csrr	a5, tmask
	mv	t1, s0
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	andi	t2, t1, 112
	slli	t2, t2, 1
	add	t2, a3, t2
	lh	t2, 0(t2)
	sh	t2, 0(a1)
	sltiu	t2, t1, 112
	addi	t1, t1, 16
	addi	a1, a1, 32
	vx_pred	t2, a5
	bnez	t2, .LBB0_11
# %bb.12:
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	slli	a1, a7, 2
	add	a1, a0, a1
	add	a2, t0, a2
	addi	a2, a2, 1024
	csrr	a3, tmask
	mv	a4, s0
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a2)
	andi	a5, a4, 120
	slli	a5, a5, 2
	add	a5, a1, a5
	fsw	fa5, 0(a5)
	sltiu	a5, a4, 112
	addi	a4, a4, 16
	addi	a2, a2, 64
	vx_pred	a5, a3
	bnez	a5, .LBB0_13
# %bb.14:
	add	s2, a0, t0
	addi	s3, s1, 768
	addi	s4, s2, 1024
	csrr	s5, tmask
	mv	s6, s0
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	lhu	a0, 0(s3)
	andi	s7, s6, 112
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s7, s7, 2
	add	s7, s4, s7
	fsw	fa0, 0(s7)
	sltiu	a0, s6, 112
	addi	s6, s6, 16
	addi	s3, s3, 32
	vx_pred	a0, s5
	bnez	a0, .LBB0_15
# %bb.16:
	addi	s2, s2, 512
	csrr	s3, tmask
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	lhu	a0, 0(s1)
	andi	s4, s0, 112
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s4, s4, 2
	add	s4, s2, s4
	fsw	fa0, 0(s4)
	sltiu	a0, s0, 112
	addi	s0, s0, 16
	addi	s1, s1, 32
	vx_pred	a0, s3
	bnez	a0, .LBB0_17
# %bb.18:
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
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
