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
	sw	a0, 16(sp)
	#APP
	csrr	s0, 3283
	#NO_APP
	#APP
	csrr	s1, 3289
	#NO_APP
	#APP
	csrr	a2, 3295
	#NO_APP
	sltiu	a4, s0, 128
	slli	a3, s0, 1
	vx_split_n	a1, a4
	slli	s2, s1, 1
	beqz	a4, .LBB0_3
# %bb.1:
	lw	a5, 8(a0)
	add	a6, a2, a3
	csrr	a7, tmask
	mv	t0, s0
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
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
	bnez	t2, .LBB0_2
.LBB0_3:                                # %join_stub52
	vx_join	a1
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	sltiu	a7, s0, 256
	vx_split_n	a1, a7
	beqz	a7, .LBB0_6
# %bb.4:
	lw	a7, 0(a0)
	add	t0, a3, a2
	addi	t0, t0, 256
	csrr	t1, tmask
	mv	t2, s0
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	andi	t3, t2, 240
	andi	t4, t2, 15
	slli	t3, t3, 1
	slli	t4, t4, 1
	add	t3, a7, t3
	add	t3, t3, t4
	lh	t3, 0(t3)
	add	t2, t2, s1
	sltiu	t4, t2, 256
	sh	t3, 0(t0)
	add	t0, t0, s2
	vx_pred	t4, t1
	bnez	t4, .LBB0_5
.LBB0_6:                                # %join_stub51
	addi	s4, a2, 256
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	vx_split_n	a1, a4
	beqz	a4, .LBB0_9
# %bb.7:                                # %.preheader5.preheader
	add	t1, a3, a2
	slli	a7, s0, 4
	slli	t0, s1, 4
	addi	t1, t1, 768
	csrr	t2, tmask
	mv	t3, s0
.LBB0_8:                                # %.preheader5
                                        # =>This Inner Loop Header: Depth=1
	andi	t4, a7, 112
	srli	t5, t3, 3
	or	t4, t4, t5
	slli	t4, t4, 1
	add	t4, a2, t4
	lh	t4, 0(t4)
	add	t3, t3, s1
	add	a7, a7, t0
	sltiu	t5, t3, 128
	sh	t4, 0(t1)
	add	t1, t1, s2
	vx_pred	t5, t2
	bnez	t5, .LBB0_8
.LBB0_9:                                # %join_stub50
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	addi	t4, a2, 1536
	sltiu	s5, s0, 64
	srli	t1, s0, 2
	vx_split_n	a1, s5
	slli	a7, s1, 2
	beqz	s5, .LBB0_12
# %bb.10:                               # %.preheader3.preheader
	slli	t0, s0, 2
	add	t2, a3, a2
	addi	t2, t2, 768
	csrr	t3, tmask
	mv	t5, s0
.LBB0_11:                               # %.preheader3
                                        # =>This Inner Loop Header: Depth=1
	srli	t6, t5, 3
	lh	s3, 0(t2)
	slli	s6, t5, 29
	andi	s7, t6, 4
	srli	s6, s6, 30
	or	s6, s7, s6
	andi	s7, t0, 4
	add	t5, t5, s1
	add	t0, t0, a7
	add	t2, t2, s2
	andi	t6, t6, 3
	or	t6, s7, t6
	sltiu	s7, t5, 64
	slli	s6, s6, 3
	or	t6, s6, t6
	slli	t6, t6, 1
	add	t6, t4, t6
	sh	s3, 0(t6)
	vx_pred	s7, t3
	bnez	s7, .LBB0_11
.LBB0_12:                               # %join_stub49
	addi	t2, a2, 1024
	slli	t5, t1, 6
	slli	s9, s0, 2
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	#APP
	csrr	t3, tid
	#NO_APP
	slli	t5, t5, 1
	add	s4, s4, t5
	slli	a1, t3, 1
	slli	t5, t3, 3
	andi	a1, a1, 2
	andi	s3, t5, -16
	slli	t6, a1, 1
	slli	t5, s3, 1
	or	s6, s3, a1
	add	a1, s4, t6
	slli	s3, s6, 1
	addi	s7, s6, 32
	add	a1, a1, t5
	add	s8, s4, s3
	slli	s3, s7, 1
	add	s7, s4, s3
	flw	fs8, 0(a1)
	flw	fs9, 8(s8)
	flw	fs10, 0(s7)
	flw	fs11, 8(s7)
	#APP
	csrr	a1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	sub	a1, t4, a1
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
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	vx_split_n	s7, s5
	beqz	s5, .LBB0_16
# %bb.13:                               # %.preheader.preheader
	sw	s3, 8(sp)                       # 4-byte Folded Spill
	sw	a4, 12(sp)                      # 4-byte Folded Spill
	mv	a4, t6
	mv	s3, t5
	mv	t6, t2
	mv	t5, t1
	mv	t1, a3
	add	s5, a3, a2
	addi	s5, s5, 896
	csrr	s8, tmask
	mv	a3, s9
	mv	s10, s0
.LBB0_14:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	srli	s11, s10, 3
	lh	ra, 0(s5)
	slli	t0, s10, 29
	andi	t2, s11, 4
	srli	t0, t0, 30
	or	t0, t2, t0
	andi	t2, s9, 4
	add	s10, s10, s1
	add	s9, s9, a7
	add	s5, s5, s2
	andi	s11, s11, 3
	or	t2, t2, s11
	sltiu	s11, s10, 64
	slli	t0, t0, 3
	or	t0, t0, t2
	slli	t0, t0, 1
	add	t0, t4, t0
	sh	ra, 0(t0)
	vx_pred	s11, s8
	bnez	s11, .LBB0_14
# %bb.15:                               # %.loopexit2.loopexit
	mv	s9, a3
	mv	a3, t1
	mv	t1, t5
	mv	t2, t6
	mv	t5, s3
	mv	t6, a4
	lw	a4, 12(sp)                      # 4-byte Folded Reload
	lw	s3, 8(sp)                       # 4-byte Folded Reload
.LBB0_16:                               # %join_stub48
	addi	s5, s6, 4
	addi	t4, s6, 36
	vx_join	s7
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	addi	s4, s4, 16
	slli	s5, s5, 1
	slli	t4, t4, 1
	slli	t1, t1, 7
	add	t6, s4, t6
	add	s5, s4, s5
	add	s3, s4, s3
	add	t4, s4, t4
	andi	t0, t3, 1
	slli	t3, t3, 4
	add	t1, t2, t1
	add	t5, t6, t5
	flw	fs8, 0(t5)
	flw	fs9, 0(s5)
	flw	fs10, 0(s3)
	flw	fs11, 0(t4)
	andi	t2, t3, -32
	slli	t0, t0, 2
	add	t1, t1, t2
	add	t0, t1, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	fsw	ft0, 0(t0)
	fsw	ft2, 8(t0)
	fsw	ft4, 16(t0)
	fsw	ft6, 24(t0)
	fsw	ft1, 64(t0)
	fsw	ft3, 72(t0)
	fsw	ft5, 80(t0)
	fsw	ft7, 88(t0)
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	vx_split_n	a1, a4
	beqz	a4, .LBB0_21
# %bb.17:
	lw	t1, 16(a0)
	add	t2, a3, a2
	addi	t2, t2, 768
	csrr	t3, tmask
	mv	t4, s0
.LBB0_18:                               # =>This Inner Loop Header: Depth=1
	andi	t0, t4, 112
	andi	t5, t4, 15
	slli	t0, t0, 1
	slli	t5, t5, 1
	add	t0, t1, t0
	add	t0, t0, t5
	lh	t0, 0(t0)
	add	t4, t4, s1
	sltiu	t5, t4, 128
	sh	t0, 0(t2)
	add	t2, t2, s2
	vx_pred	t5, t3
	bnez	t5, .LBB0_18
# %bb.19:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	lw	a5, 24(a0)
	add	a6, s9, a2
	addi	a6, a6, 1024
	csrr	t0, tmask
	mv	t1, s0
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	andi	t2, t1, 120
	andi	t3, t1, 7
	flw	fa5, 0(a6)
	add	t1, t1, s1
	add	a6, a6, a7
	slli	t2, t2, 2
	slli	t3, t3, 2
	add	t2, a5, t2
	add	t2, t2, t3
	sltiu	t3, t1, 128
	fsw	fa5, 0(t2)
	vx_pred	t3, t0
	bnez	t3, .LBB0_20
	j	.LBB0_22
.LBB0_21:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
.LBB0_22:                               # %join_stub47
	vx_join	a1
	vx_split_n	s3, a4
	beqz	a4, .LBB0_27
# %bb.23:
	lw	s5, 24(a0)
	add	s4, a3, a2
	addi	s6, s4, 768
	addi	s7, s5, 1024
	csrr	s8, tmask
	mv	s9, s0
.LBB0_24:                               # =>This Inner Loop Header: Depth=1
	lhu	a0, 0(s6)
	andi	s10, s9, 112
	andi	s11, s9, 15
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s10, s10, 2
	slli	s11, s11, 2
	add	s9, s9, s1
	add	s6, s6, s2
	add	s10, s7, s10
	add	s10, s10, s11
	sltiu	a0, s9, 128
	fsw	fa0, 0(s10)
	vx_pred	a0, s8
	bnez	a0, .LBB0_24
# %bb.25:
	addi	s5, s5, 512
	csrr	s6, tmask
.LBB0_26:                               # =>This Inner Loop Header: Depth=1
	lhu	a0, 0(s4)
	andi	s7, s0, 112
	andi	s8, s0, 15
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s7, s7, 2
	slli	s8, s8, 2
	add	s0, s0, s1
	add	s4, s4, s2
	add	s7, s5, s7
	add	s7, s7, s8
	sltiu	a0, s0, 128
	fsw	fa0, 0(s7)
	vx_pred	a0, s6
	bnez	a0, .LBB0_26
.LBB0_27:                               # %join_stub
	vx_join	s3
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
