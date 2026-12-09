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
	sw	a0, 8(sp)
	#APP
	csrr	s1, 3283
	#NO_APP
	#APP
	csrr	s2, 3289
	#NO_APP
	#APP
	csrr	s0, 3295
	#NO_APP
	sltiu	a3, s1, 128
	slli	a2, s1, 1
	vx_split_n	a1, a3
	slli	s3, s2, 1
	beqz	a3, .LBB0_3
# %bb.1:
	lw	a4, 8(a0)
	add	a5, s0, a2
	csrr	a6, tmask
	mv	a7, s1
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	andi	t0, a7, 112
	andi	t1, a7, 15
	slli	t0, t0, 1
	slli	t1, t1, 1
	add	t0, a4, t0
	add	t0, t0, t1
	lh	t0, 0(t0)
	add	a7, a7, s2
	sltiu	t1, a7, 128
	sh	t0, 0(a5)
	add	a5, a5, s3
	vx_pred	t1, a6
	bnez	t1, .LBB0_2
.LBB0_3:                                # %join_stub52
	vx_join	a1
	#APP
	csrr	s4, 3280
	#NO_APP
	#APP
	csrr	s5, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	sltiu	a4, s1, 256
	vx_split_n	a1, a4
	beqz	a4, .LBB0_6
# %bb.4:
	lw	a4, 0(a0)
	add	a5, a2, s0
	addi	a5, a5, 256
	csrr	a6, tmask
	mv	a7, s1
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	andi	t0, a7, 240
	andi	t1, a7, 15
	slli	t0, t0, 1
	slli	t1, t1, 1
	add	t0, a4, t0
	add	t0, t0, t1
	lh	t0, 0(t0)
	add	a7, a7, s2
	sltiu	t1, a7, 256
	sh	t0, 0(a5)
	add	a5, a5, s3
	vx_pred	t1, a6
	bnez	t1, .LBB0_5
.LBB0_6:                                # %join_stub51
	addi	t5, s0, 256
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	vx_split_n	a1, a3
	beqz	a3, .LBB0_9
# %bb.7:                                # %.preheader5.preheader
	add	a6, a2, s0
	slli	a4, s1, 4
	slli	a5, s2, 4
	addi	a6, a6, 768
	csrr	a7, tmask
	mv	t0, s1
.LBB0_8:                                # %.preheader5
                                        # =>This Inner Loop Header: Depth=1
	andi	t1, a4, 112
	srli	t2, t0, 3
	or	t1, t1, t2
	slli	t1, t1, 1
	add	t1, s0, t1
	lh	t1, 0(t1)
	add	t0, t0, s2
	add	a4, a4, a5
	sltiu	t2, t0, 128
	sh	t1, 0(a6)
	add	a6, a6, s3
	vx_pred	t2, a7
	bnez	t2, .LBB0_8
.LBB0_9:                                # %join_stub50
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	addi	t1, s0, 1536
	sltiu	t6, s1, 64
	srli	a6, s1, 2
	vx_split_n	a1, t6
	slli	a4, s2, 2
	beqz	t6, .LBB0_12
# %bb.10:                               # %.preheader3.preheader
	slli	a5, s1, 2
	add	a7, a2, s0
	addi	a7, a7, 768
	csrr	t0, tmask
	mv	t2, s1
.LBB0_11:                               # %.preheader3
                                        # =>This Inner Loop Header: Depth=1
	srli	t3, t2, 3
	lh	t4, 0(a7)
	slli	s6, t2, 29
	andi	s7, t3, 4
	srli	s6, s6, 30
	or	s6, s7, s6
	andi	s7, a5, 4
	add	t2, t2, s2
	add	a5, a5, a4
	add	a7, a7, s3
	andi	t3, t3, 3
	or	t3, s7, t3
	sltiu	s7, t2, 64
	slli	s6, s6, 3
	or	t3, s6, t3
	slli	t3, t3, 1
	add	t3, t1, t3
	sh	t4, 0(t3)
	vx_pred	s7, t0
	bnez	s7, .LBB0_11
.LBB0_12:                               # %join_stub49
	addi	a7, s0, 1024
	slli	t2, a6, 6
	slli	s9, s1, 2
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	#APP
	csrr	t0, tid
	#NO_APP
	slli	t2, t2, 1
	add	t5, t5, t2
	slli	a1, t0, 1
	slli	t2, t0, 3
	andi	a1, a1, 2
	andi	t4, t2, -16
	slli	t3, a1, 1
	slli	t2, t4, 1
	or	s6, t4, a1
	add	a1, t5, t3
	slli	t4, s6, 1
	addi	s7, s6, 32
	add	a1, a1, t2
	add	s8, t5, t4
	slli	t4, s7, 1
	add	s7, t5, t4
	flw	fs8, 0(a1)
	flw	fs9, 8(s8)
	flw	fs10, 0(s7)
	flw	fs11, 8(s7)
	#APP
	csrr	a1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	sub	a1, t1, a1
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
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	vx_split_n	s7, t6
	beqz	t6, .LBB0_16
# %bb.13:                               # %.preheader.preheader
	sw	t4, 0(sp)                       # 4-byte Folded Spill
	sw	a3, 4(sp)                       # 4-byte Folded Spill
	mv	a3, t3
	mv	t4, t2
	mv	t3, a7
	mv	t2, a6
	mv	a6, a2
	add	t6, a2, s0
	addi	t6, t6, 896
	csrr	s8, tmask
	mv	a2, s9
	mv	s10, s1
.LBB0_14:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	srli	s11, s10, 3
	lh	ra, 0(t6)
	slli	a5, s10, 29
	andi	a7, s11, 4
	srli	a5, a5, 30
	or	a5, a7, a5
	andi	a7, s9, 4
	add	s10, s10, s2
	add	s9, s9, a4
	add	t6, t6, s3
	andi	s11, s11, 3
	or	a7, a7, s11
	sltiu	s11, s10, 64
	slli	a5, a5, 3
	or	a5, a5, a7
	slli	a5, a5, 1
	add	a5, t1, a5
	sh	ra, 0(a5)
	vx_pred	s11, s8
	bnez	s11, .LBB0_14
# %bb.15:                               # %.loopexit2.loopexit
	mv	s9, a2
	mv	a2, a6
	mv	a6, t2
	mv	a7, t3
	mv	t2, t4
	mv	t3, a3
	lw	a3, 4(sp)                       # 4-byte Folded Reload
	lw	t4, 0(sp)                       # 4-byte Folded Reload
.LBB0_16:                               # %join_stub48
	addi	t6, s6, 4
	addi	t1, s6, 36
	vx_join	s7
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	addi	t5, t5, 16
	slli	t6, t6, 1
	slli	t1, t1, 1
	slli	a6, a6, 7
	add	t3, t5, t3
	add	t6, t5, t6
	add	t4, t5, t4
	add	t1, t5, t1
	andi	a5, t0, 1
	slli	t0, t0, 4
	add	a6, a7, a6
	add	t2, t3, t2
	flw	fs8, 0(t2)
	flw	fs9, 0(t6)
	flw	fs10, 0(t4)
	flw	fs11, 0(t1)
	andi	a7, t0, -32
	slli	a5, a5, 2
	add	a6, a6, a7
	add	a5, a6, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	fsw	ft0, 0(a5)
	fsw	ft2, 8(a5)
	fsw	ft4, 16(a5)
	fsw	ft6, 24(a5)
	fsw	ft1, 64(a5)
	fsw	ft3, 72(a5)
	fsw	ft5, 80(a5)
	fsw	ft7, 88(a5)
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	vx_split_n	a1, a3
	beqz	a3, .LBB0_21
# %bb.17:
	lw	a6, 16(a0)
	add	a7, a2, s0
	addi	a7, a7, 768
	csrr	t0, tmask
	mv	t1, s1
.LBB0_18:                               # =>This Inner Loop Header: Depth=1
	andi	a5, t1, 112
	andi	t2, t1, 15
	slli	a5, a5, 1
	slli	t2, t2, 1
	add	a5, a6, a5
	add	a5, a5, t2
	lh	a5, 0(a5)
	add	t1, t1, s2
	sltiu	t2, t1, 128
	sh	a5, 0(a7)
	add	a7, a7, s3
	vx_pred	t2, t0
	bnez	t2, .LBB0_18
# %bb.19:
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	lw	a6, 24(a0)
	add	a5, s9, s0
	addi	a5, a5, 1024
	csrr	a7, tmask
	mv	t0, s1
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	andi	t1, t0, 120
	andi	t2, t0, 7
	flw	fa5, 0(a5)
	add	t0, t0, s2
	add	a5, a5, a4
	slli	t1, t1, 2
	slli	t2, t2, 2
	add	t1, a6, t1
	add	t1, t1, t2
	sltiu	t2, t0, 128
	fsw	fa5, 0(t1)
	vx_pred	t2, a7
	bnez	t2, .LBB0_20
	j	.LBB0_22
.LBB0_21:
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
.LBB0_22:                               # %join_stub47
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	vx_split_n	a1, a3
	beqz	a3, .LBB0_28
# %bb.23:
	sw	a1, 0(sp)                       # 4-byte Folded Spill
	sw	a0, 4(sp)                       # 4-byte Folded Spill
	lw	a1, 24(a0)
	add	s7, a2, s0
	addi	s8, s7, 768
	addi	s9, a1, 1024
	csrr	s10, tmask
	mv	s11, s1
.LBB0_24:                               # =>This Inner Loop Header: Depth=1
	lhu	a0, 0(s8)
	andi	s0, s11, 112
	andi	s6, s11, 15
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s0, s0, 2
	slli	s6, s6, 2
	add	s11, s11, s2
	add	s8, s8, s3
	add	s0, s9, s0
	add	s0, s0, s6
	sltiu	a0, s11, 128
	fsw	fa0, 0(s0)
	vx_pred	a0, s10
	bnez	a0, .LBB0_24
# %bb.25:
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
	lw	a0, 4(sp)                       # 4-byte Folded Reload
	lw	a0, 24(a0)
	csrr	s0, tmask
	addi	s4, a0, 512
.LBB0_26:                               # =>This Inner Loop Header: Depth=1
	lhu	a0, 0(s7)
	andi	s5, s1, 112
	andi	s6, s1, 15
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s5, s5, 2
	slli	s6, s6, 2
	add	s1, s1, s2
	add	s7, s7, s3
	add	s5, s4, s5
	add	s5, s5, s6
	sltiu	a0, s1, 128
	fsw	fa0, 0(s5)
	vx_pred	a0, s0
	bnez	a0, .LBB0_26
# %bb.27:                               # %.loopexit.loopexit
	lw	a1, 0(sp)                       # 4-byte Folded Reload
	j	.LBB0_29
.LBB0_28:
	#APP
	.insn r 11, 4, 0, zero, s4, s5
	#NO_APP
.LBB0_29:                               # %join_stub
	vx_join	a1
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
