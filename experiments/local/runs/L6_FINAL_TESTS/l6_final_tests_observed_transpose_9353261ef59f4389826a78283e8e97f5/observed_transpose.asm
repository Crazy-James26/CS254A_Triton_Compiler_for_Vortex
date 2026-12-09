	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.observed_transpose,"axR",@progbits
	.globl	observed_transpose              # -- Begin function observed_transpose
	.p2align	2
	.type	observed_transpose,@function
observed_transpose:                     # @observed_transpose
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	a0, 28(sp)
	lw	a1, 0(a0)
	lw	a5, 8(a0)
	lw	a2, 16(a0)
	lw	a0, 24(a0)
	sw	a1, 24(sp)
	sw	a5, 20(sp)
	sw	a2, 8(sp)                       # 4-byte Folded Spill
	sw	a2, 16(sp)
	sw	a0, 12(sp)
	#APP
	csrr	s0, 3283
	#NO_APP
	#APP
	csrr	a2, 3295
	#NO_APP
	slli	a4, s0, 1
	add	a5, a5, a4
	add	s1, a4, a2
	addi	a6, s1, 64
	csrr	a7, tmask
	mv	t0, s0
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	andi	t1, t0, 112
	slli	t1, t1, 1
	add	t1, a5, t1
	lh	t1, 0(t1)
	sh	t1, -64(a6)
	addi	t1, t0, 16
	andi	t1, t1, 112
	slli	t1, t1, 1
	add	t1, a5, t1
	lh	t1, 0(t1)
	sh	t1, -32(a6)
	addi	t1, t0, 32
	andi	t1, t1, 112
	slli	t1, t1, 1
	add	t1, a5, t1
	lh	t1, 0(t1)
	sh	t1, 0(a6)
	addi	t1, t0, 48
	andi	t1, t1, 112
	slli	t1, t1, 1
	add	t1, a5, t1
	lh	t1, 0(t1)
	sh	t1, 32(a6)
	sltiu	t1, t0, 64
	addi	t0, t0, 64
	addi	a6, a6, 128
	vx_pred	t1, a7
	bnez	t1, .LBB0_1
# %bb.2:
	#APP
	csrr	s2, 3280
	#NO_APP
	#APP
	csrr	s3, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s2, s3
	#NO_APP
	addi	s4, a2, 256
	add	a1, a1, a4
	addi	a5, s1, 352
	csrr	a6, tmask
	mv	a7, s0
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	andi	t0, a7, 240
	slli	t0, t0, 1
	add	t0, a1, t0
	lh	t0, 0(t0)
	sh	t0, -96(a5)
	addi	t0, a7, 16
	andi	t0, t0, 240
	slli	t0, t0, 1
	add	t0, a1, t0
	lh	t0, 0(t0)
	sh	t0, -64(a5)
	addi	t0, a7, 32
	andi	t0, t0, 240
	slli	t0, t0, 1
	add	t0, a1, t0
	lh	t0, 0(t0)
	sh	t0, -32(a5)
	addi	t0, a7, 48
	andi	t0, t0, 240
	slli	t0, t0, 1
	add	t0, a1, t0
	lh	t0, 0(t0)
	sh	t0, 0(a5)
	sltiu	t0, a7, 192
	addi	a7, a7, 64
	addi	a5, a5, 128
	vx_pred	t0, a6
	bnez	t0, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, s2, s3
	#NO_APP
	addi	t1, a2, 768
	slli	a1, s0, 4
	andi	a5, s0, 7
	srli	a7, s0, 2
	li	t0, 127
	add	a6, t1, a4
	slli	t2, a5, 5
	andi	a7, a7, -2
	sub	t0, t0, s0
	add	a7, t2, a7
	slli	t0, t0, 1
	add	a7, a2, a7
	andi	t0, t0, -32
	add	t0, t0, a4
	add	t0, t0, a2
	addi	t0, t0, 800
	csrr	t2, tmask
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	lh	t3, 0(a7)
	addi	a7, a7, 4
	sh	t3, 0(a6)
	addi	a6, a6, 32
	xor	t3, a6, t0
	seqz	t3, t3
	vx_pred_n	t3, t2
	beqz	t3, .LBB0_5
# %bb.6:
	lui	t3, 524288
	#APP
	.insn r 11, 4, 0, zero, s2, s3
	#NO_APP
	addi	t0, a2, 1536
	andi	a1, a1, 192
	slli	a6, s0, 2
	addi	t3, t3, -8
	andi	t4, a6, 4
	srli	t5, a5, 1
	srli	a7, s0, 3
	csrr	t2, tmask
	mv	t6, s0
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	and	a3, t6, t3
	andi	s5, a7, 4
	andi	s6, a7, 3
	or	s5, s5, t5
	or	s6, s6, t4
	slli	s5, s5, 3
	or	s5, s5, s6
	sltiu	s6, t6, 48
	addi	t6, t6, 16
	or	a3, a3, a5
	slli	a3, a3, 1
	add	a3, t1, a3
	lh	a3, 0(a3)
	addi	a7, a7, 2
	slli	s5, s5, 1
	add	s5, t0, s5
	sh	a3, 0(s5)
	vx_pred	s6, t2
	bnez	s6, .LBB0_7
# %bb.8:
	#APP
	.insn r 11, 4, 0, zero, s2, s3
	#NO_APP
	#APP
	csrr	a7, tid
	#NO_APP
	slli	a1, a1, 1
	add	s4, s4, a1
	slli	a1, a7, 1
	slli	t2, a7, 3
	andi	a1, a1, 2
	andi	s5, t2, -16
	slli	t6, a1, 1
	slli	t2, s5, 1
	or	s6, s5, a1
	add	a1, s4, t6
	slli	s5, s6, 1
	addi	s7, s6, 32
	add	a1, a1, t2
	add	s8, s4, s5
	slli	s5, s7, 1
	add	s7, s4, s5
	flw	fs8, 0(a1)
	flw	fs9, 8(s8)
	flw	fs10, 0(s7)
	flw	fs11, 8(s7)
	#APP
	csrr	a1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	slli	s8, a5, 1
	addi	s7, s6, 4
	sub	a1, t0, a1
	addi	s6, s6, 36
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
	.insn r 11, 4, 0, zero, s2, s3
	#NO_APP
	add	t1, t1, s8
	addi	t1, t1, 128
	srli	s8, s0, 3
	csrr	s9, tmask
	mv	s10, s0
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	and	s11, s10, t3
	andi	ra, s8, 4
	andi	a3, s8, 3
	or	ra, ra, t5
	or	a3, a3, t4
	slli	ra, ra, 3
	or	a3, ra, a3
	sltiu	ra, s10, 48
	addi	s10, s10, 16
	slli	s11, s11, 1
	add	s11, t1, s11
	lh	s11, 0(s11)
	addi	s8, s8, 2
	slli	a3, a3, 1
	add	a3, t0, a3
	sh	s11, 0(a3)
	vx_pred	ra, s9
	bnez	ra, .LBB0_9
# %bb.10:
	slli	a3, s0, 5
	#APP
	.insn r 11, 4, 0, zero, s2, s3
	#NO_APP
	addi	s4, s4, 16
	slli	s7, s7, 1
	slli	s6, s6, 1
	add	t6, s4, t6
	add	s7, s4, s7
	add	s5, s4, s5
	add	s4, s4, s6
	slli	t0, a7, 4
	andi	a7, a7, 1
	andi	a3, a3, 384
	andi	t0, t0, -32
	add	t2, t6, t2
	flw	fs8, 0(t2)
	flw	fs9, 0(s7)
	flw	fs10, 0(s5)
	flw	fs11, 0(s4)
	slli	a7, a7, 2
	add	a3, a2, a3
	add	a7, t0, a7
	add	a3, a3, a7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s2, s3
	#NO_APP
	fsw	ft0, 1024(a3)
	fsw	ft2, 1032(a3)
	fsw	ft4, 1040(a3)
	fsw	ft6, 1048(a3)
	fsw	ft1, 1088(a3)
	fsw	ft3, 1096(a3)
	fsw	ft5, 1104(a3)
	fsw	ft7, 1112(a3)
	#APP
	.insn r 11, 4, 0, zero, s2, s3
	#NO_APP
	lw	a3, 8(sp)                       # 4-byte Folded Reload
	add	a3, a3, a4
	addi	a1, s1, 864
	csrr	a4, tmask
	mv	a7, s0
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	andi	t0, a7, 112
	slli	t0, t0, 1
	add	t0, a3, t0
	lh	t0, 0(t0)
	sh	t0, -96(a1)
	addi	t0, a7, 16
	andi	t0, t0, 112
	slli	t0, t0, 1
	add	t0, a3, t0
	lh	t0, 0(t0)
	sh	t0, -64(a1)
	addi	t0, a7, 32
	andi	t0, t0, 112
	slli	t0, t0, 1
	add	t0, a3, t0
	lh	t0, 0(t0)
	sh	t0, -32(a1)
	addi	t0, a7, 48
	andi	t0, t0, 112
	slli	t0, t0, 1
	add	t0, a3, t0
	lh	t0, 0(t0)
	sh	t0, 0(a1)
	sltiu	t0, a7, 64
	addi	a7, a7, 64
	addi	a1, a1, 128
	vx_pred	t0, a4
	bnez	t0, .LBB0_11
# %bb.12:
	#APP
	.insn r 11, 4, 0, zero, s2, s3
	#NO_APP
	slli	a1, a5, 2
	add	a1, a0, a1
	add	a2, a6, a2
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
	#APP
	.insn r 11, 4, 0, zero, s2, s3
	#NO_APP
	add	s4, a0, a6
	addi	s5, s4, 1024
	addi	s6, s1, 768
	csrr	s7, tmask
	mv	s8, s0
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	lhu	a0, 0(s6)
	andi	s9, s8, 112
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s9, s9, 2
	add	s9, s5, s9
	fsw	fa0, 0(s9)
	sltiu	a0, s8, 112
	addi	s8, s8, 16
	addi	s6, s6, 32
	vx_pred	a0, s7
	bnez	a0, .LBB0_15
# %bb.16:
	#APP
	.insn r 11, 4, 0, zero, s2, s3
	#NO_APP
	addi	s2, s4, 512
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
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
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
