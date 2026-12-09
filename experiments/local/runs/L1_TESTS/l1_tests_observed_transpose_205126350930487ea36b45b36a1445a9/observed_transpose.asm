	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.observed_transpose,"axR",@progbits
	.globl	observed_transpose              # -- Begin function observed_transpose
	.p2align	2
	.type	observed_transpose,@function
observed_transpose:                     # @observed_transpose
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	a0, 20(sp)
	lw	s7, 0(a0)
	lw	a1, 8(a0)
	lw	a2, 16(a0)
	lw	a0, 24(a0)
	sw	s7, 16(sp)
	sw	a1, 12(sp)
	sw	a2, 0(sp)                       # 4-byte Folded Spill
	sw	a2, 8(sp)
	sw	a0, 4(sp)
	#APP
	csrr	s0, 3283
	#NO_APP
	#APP
	csrr	a2, 3295
	#NO_APP
	slli	a5, s0, 1
	add	a1, a1, a5
	add	s1, a5, a2
	addi	a4, s1, 64
	csrr	a6, tmask
	mv	a7, s0
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	andi	t0, a7, 112
	slli	t0, t0, 1
	add	t0, a1, t0
	lh	t0, 0(t0)
	sh	t0, -64(a4)
	addi	t0, a7, 16
	andi	t0, t0, 112
	slli	t0, t0, 1
	add	t0, a1, t0
	lh	t0, 0(t0)
	sh	t0, -32(a4)
	addi	t0, a7, 32
	andi	t0, t0, 112
	slli	t0, t0, 1
	add	t0, a1, t0
	lh	t0, 0(t0)
	sh	t0, 0(a4)
	addi	t0, a7, 48
	andi	t0, t0, 112
	slli	t0, t0, 1
	add	t0, a1, t0
	lh	t0, 0(t0)
	sh	t0, 32(a4)
	sltiu	t0, a7, 64
	addi	a7, a7, 64
	addi	a4, a4, 128
	vx_pred	t0, a6
	bnez	t0, .LBB0_1
# %bb.2:
	#APP
	csrr	a4, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	addi	t5, a2, 256
	andi	a7, s0, 7
	srli	t0, s0, 2
	li	t1, 127
	add	a1, t5, a5
	slli	t2, a7, 5
	andi	t0, t0, -2
	sub	t1, t1, s0
	add	t0, t2, t0
	slli	t1, t1, 1
	add	t0, a2, t0
	andi	t1, t1, -32
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	add	t1, t1, a5
	add	t1, t1, a2
	addi	t1, t1, 288
	csrr	t2, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	lh	t3, 0(t0)
	addi	t0, t0, 4
	sh	t3, 0(a1)
	addi	a1, a1, 32
	xor	t3, a1, t1
	seqz	t3, t3
	vx_pred_n	t3, t2
	beqz	t3, .LBB0_3
# %bb.4:
	lui	s2, 524288
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	addi	t4, a2, 1024
	slli	t0, s0, 2
	srli	t6, a7, 1
	#APP
	csrr	t1, tid
	#NO_APP
	srli	t3, s0, 3
	addi	s2, s2, -8
	andi	s3, t0, 4
	srli	s4, t1, 1
	slli	a1, t1, 1
	andi	t2, a1, 2
	addi	a1, t2, 1
	csrr	s5, tmask
	mv	s6, s0
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	and	s8, s6, s2
	andi	s9, t3, 4
	andi	s10, t3, 3
	or	s9, s9, t6
	or	s10, s10, s3
	slli	s9, s9, 3
	or	s9, s9, s10
	sltiu	s10, s6, 48
	addi	s6, s6, 16
	or	s8, s8, a7
	slli	s8, s8, 1
	add	s8, t5, s8
	lh	s8, 0(s8)
	addi	t3, t3, 2
	slli	s9, s9, 1
	add	s9, t4, s9
	sh	s8, 0(s9)
	vx_pred	s10, s5
	bnez	s10, .LBB0_5
# %bb.6:
	andi	s5, s0, 12
	andi	t3, s7, 3
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	add	s5, s4, s5
	slli	s4, t2, 1
	slli	s5, s5, 5
	add	s7, s7, s5
	add	s6, s7, s4
	slli	a1, a1, 1
	beqz	t3, .LBB0_8
# %bb.7:
	add	s5, s7, a1
	lh	s5, 0(s5)
	lhu	s8, 0(s6)
	slli	s5, s5, 16
	or	s5, s5, s8
	fmv.w.x	fs8, s5
	j	.LBB0_9
.LBB0_8:
	flw	fs8, 0(s6)
.LBB0_9:
	beqz	t3, .LBB0_11
# %bb.10:
	lh	s5, 10(s6)
	lhu	s8, 8(s6)
	slli	s5, s5, 16
	or	s5, s5, s8
	fmv.w.x	fs9, s5
	j	.LBB0_12
.LBB0_11:
	flw	fs9, 8(s6)
.LBB0_12:
	addi	s8, t2, 4
	addi	s5, s7, 64
	add	s4, s5, s4
	beqz	t3, .LBB0_14
# %bb.13:
	add	a1, s5, a1
	lh	a1, 0(a1)
	lhu	s9, 0(s4)
	slli	a1, a1, 16
	or	a1, a1, s9
	fmv.w.x	fs10, a1
	j	.LBB0_15
.LBB0_14:
	flw	fs10, 0(s4)
.LBB0_15:
	slli	a1, s8, 1
	add	a1, s5, a1
	beqz	t3, .LBB0_17
# %bb.16:
	lh	s8, 10(s4)
	lhu	a1, 0(a1)
	slli	s8, s8, 16
	or	a1, s8, a1
	fmv.w.x	fs11, a1
	j	.LBB0_18
.LBB0_17:
	flw	fs11, 0(a1)
.LBB0_18:
	#APP
	csrr	a1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	sub	a1, t4, a1
	slli	s8, a7, 1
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
	add	t5, t5, s8
	addi	t5, t5, 128
	srli	s8, s0, 3
	csrr	s9, tmask
	mv	s10, s0
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	and	s11, s10, s2
	andi	ra, s8, 4
	andi	a3, s8, 3
	or	ra, ra, t6
	or	a3, a3, s3
	slli	ra, ra, 3
	or	a3, ra, a3
	sltiu	ra, s10, 48
	addi	s10, s10, 16
	slli	s11, s11, 1
	add	s11, t5, s11
	lh	s11, 0(s11)
	addi	s8, s8, 2
	slli	a3, a3, 1
	add	a3, t4, a3
	sh	s11, 0(a3)
	vx_pred	ra, s9
	bnez	ra, .LBB0_19
# %bb.20:
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	addi	t4, t2, 9
	slli	t4, t4, 1
	beqz	t3, .LBB0_22
# %bb.21:
	add	s7, s7, t4
	lh	a3, 0(s7)
	lhu	t5, 16(s6)
	slli	a3, a3, 16
	or	a3, a3, t5
	fmv.w.x	fs8, a3
	j	.LBB0_23
.LBB0_22:
	flw	fs8, 16(s6)
.LBB0_23:
	addi	t5, t2, 8
	beqz	t3, .LBB0_25
# %bb.24:
	lh	a3, 26(s6)
	lhu	t6, 24(s6)
	slli	a3, a3, 16
	or	a3, a3, t6
	fmv.w.x	fs9, a3
	j	.LBB0_26
.LBB0_25:
	flw	fs9, 24(s6)
.LBB0_26:
	addi	t2, t2, 12
	slli	t5, t5, 1
	add	t5, s5, t5
	beqz	t3, .LBB0_28
# %bb.27:
	add	t4, s5, t4
	lh	a3, 0(t4)
	lhu	t4, 0(t5)
	slli	a3, a3, 16
	or	a3, a3, t4
	fmv.w.x	fs10, a3
	j	.LBB0_29
.LBB0_28:
	flw	fs10, 0(t5)
.LBB0_29:
	slli	t2, t2, 1
	add	s5, s5, t2
	beqz	t3, .LBB0_31
# %bb.30:
	lh	a3, 26(s4)
	lhu	t2, 0(s5)
	slli	a3, a3, 16
	or	a3, a3, t2
	fmv.w.x	fs11, a3
	j	.LBB0_32
.LBB0_31:
	flw	fs11, 0(s5)
.LBB0_32:
	slli	a3, s0, 5
	slli	t2, t1, 4
	andi	t1, t1, 1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	andi	a1, a3, 384
	andi	a3, t2, -32
	slli	t1, t1, 2
	add	a1, a2, a1
	add	a3, a3, t1
	add	a1, a1, a3
	fsw	ft0, 512(a1)
	fsw	ft2, 520(a1)
	fsw	ft4, 528(a1)
	fsw	ft6, 536(a1)
	fsw	ft1, 576(a1)
	fsw	ft3, 584(a1)
	fsw	ft5, 592(a1)
	fsw	ft7, 600(a1)
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	lw	a3, 0(sp)                       # 4-byte Folded Reload
	add	a3, a3, a5
	addi	a1, s1, 352
	csrr	a5, tmask
	mv	t1, s0
.LBB0_33:                               # =>This Inner Loop Header: Depth=1
	andi	t2, t1, 112
	slli	t2, t2, 1
	add	t2, a3, t2
	lh	t2, 0(t2)
	sh	t2, -96(a1)
	addi	t2, t1, 16
	andi	t2, t2, 112
	slli	t2, t2, 1
	add	t2, a3, t2
	lh	t2, 0(t2)
	sh	t2, -64(a1)
	addi	t2, t1, 32
	andi	t2, t2, 112
	slli	t2, t2, 1
	add	t2, a3, t2
	lh	t2, 0(t2)
	sh	t2, -32(a1)
	addi	t2, t1, 48
	andi	t2, t2, 112
	slli	t2, t2, 1
	add	t2, a3, t2
	lh	t2, 0(t2)
	sh	t2, 0(a1)
	sltiu	t2, t1, 64
	addi	t1, t1, 64
	addi	a1, a1, 128
	vx_pred	t2, a5
	bnez	t2, .LBB0_33
# %bb.34:
	#APP
	.insn r 11, 4, 0, zero, a4, a6
	#NO_APP
	slli	a1, a7, 2
	add	a1, a0, a1
	add	a2, t0, a2
	addi	a2, a2, 512
	csrr	a3, tmask
	mv	a4, s0
.LBB0_35:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a2)
	andi	a5, a4, 120
	slli	a5, a5, 2
	add	a5, a1, a5
	fsw	fa5, 0(a5)
	sltiu	a5, a4, 112
	addi	a4, a4, 16
	addi	a2, a2, 64
	vx_pred	a5, a3
	bnez	a5, .LBB0_35
# %bb.36:
	add	s2, a0, t0
	addi	s3, s1, 256
	addi	s4, s2, 1024
	csrr	s5, tmask
	mv	s6, s0
.LBB0_37:                               # =>This Inner Loop Header: Depth=1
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
	bnez	a0, .LBB0_37
# %bb.38:
	addi	s2, s2, 512
	csrr	s3, tmask
.LBB0_39:                               # =>This Inner Loop Header: Depth=1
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
	bnez	a0, .LBB0_39
# %bb.40:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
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
