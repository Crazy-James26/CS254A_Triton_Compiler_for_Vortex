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
	sw	a0, 32(sp)
	lw	a1, 0(a0)
	lw	a5, 8(a0)
	lw	a4, 16(a0)
	lw	s3, 24(a0)
	sw	a1, 28(sp)
	sw	a5, 24(sp)
	sw	a4, 20(sp)
	sw	s3, 16(sp)
	#APP
	csrr	s0, 3283
	#NO_APP
	#APP
	csrr	s1, 3289
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	sltiu	a3, s0, 128
	slli	s10, s0, 1
	vx_split_n	a6, a3
	slli	s2, s1, 1
	beqz	a3, .LBB0_3
# %bb.1:                                # %.preheader14.preheader
	add	a7, a0, s10
	csrr	t0, tmask
	mv	t1, s0
.LBB0_2:                                # %.preheader14
                                        # =>This Inner Loop Header: Depth=1
	andi	t2, t1, 112
	andi	t3, t1, 15
	slli	t2, t2, 1
	slli	t3, t3, 1
	add	t2, a5, t2
	add	t2, t2, t3
	lh	t2, 0(t2)
	add	t1, t1, s1
	sltiu	t3, t1, 128
	sh	t2, 0(a7)
	add	a7, a7, s2
	vx_pred	t3, t0
	bnez	t3, .LBB0_2
.LBB0_3:                                # %join_stub59
	vx_join	a6
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	sltiu	t0, s0, 256
	vx_split_n	a7, t0
	beqz	t0, .LBB0_6
# %bb.4:                                # %.preheader12.preheader
	add	t0, s10, a0
	addi	t0, t0, 256
	csrr	t1, tmask
	mv	t2, s0
.LBB0_5:                                # %.preheader12
                                        # =>This Inner Loop Header: Depth=1
	andi	t3, t2, 240
	andi	t4, t2, 15
	slli	t3, t3, 1
	slli	t4, t4, 1
	add	t3, a1, t3
	add	t3, t3, t4
	lh	t3, 0(t3)
	add	t2, t2, s1
	sltiu	t4, t2, 256
	sh	t3, 0(t0)
	add	t0, t0, s2
	vx_pred	t4, t1
	bnez	t4, .LBB0_5
.LBB0_6:                                # %join_stub58
	addi	s5, a0, 256
	vx_join	a7
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	vx_split_n	a1, a3
	beqz	a3, .LBB0_9
# %bb.7:                                # %.preheader10.preheader
	add	t1, s10, a0
	slli	a7, s0, 4
	slli	t0, s1, 4
	addi	t1, t1, 768
	csrr	t2, tmask
	mv	t3, s0
.LBB0_8:                                # %.preheader10
                                        # =>This Inner Loop Header: Depth=1
	andi	t4, a7, 112
	srli	t5, t3, 3
	or	t4, t4, t5
	slli	t4, t4, 1
	add	t4, a0, t4
	lh	t4, 0(t4)
	add	t3, t3, s1
	add	a7, a7, t0
	sltiu	t5, t3, 128
	sh	t4, 0(t1)
	add	t1, t1, s2
	vx_pred	t5, t2
	bnez	t5, .LBB0_8
.LBB0_9:                                # %join_stub57
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	addi	t4, a0, 1536
	sltiu	s6, s0, 64
	srli	t1, s0, 2
	vx_split_n	a1, s6
	slli	a7, s1, 2
	beqz	s6, .LBB0_12
# %bb.10:                               # %.preheader8.preheader
	slli	t0, s0, 2
	add	t2, s10, a0
	addi	t2, t2, 768
	csrr	t3, tmask
	mv	t5, s0
.LBB0_11:                               # %.preheader8
                                        # =>This Inner Loop Header: Depth=1
	srli	a2, t5, 3
	lh	t6, 0(t2)
	slli	s4, t5, 29
	andi	s7, a2, 4
	srli	s4, s4, 30
	or	s4, s7, s4
	andi	s7, t0, 4
	add	t5, t5, s1
	add	t0, t0, a7
	add	t2, t2, s2
	andi	a2, a2, 3
	or	a2, s7, a2
	sltiu	s7, t5, 64
	slli	s4, s4, 3
	or	a2, s4, a2
	slli	a2, a2, 1
	add	a2, t4, a2
	sh	t6, 0(a2)
	vx_pred	s7, t3
	bnez	s7, .LBB0_11
.LBB0_12:                               # %join_stub56
	addi	t0, a0, 1024
	slli	t5, t1, 6
	slli	s11, s0, 2
	vx_join	a1
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	#APP
	csrr	t3, tid
	#NO_APP
	slli	t5, t5, 1
	add	s5, s5, t5
	slli	a1, t3, 1
	slli	t5, t3, 3
	andi	a1, a1, 2
	andi	s4, t5, -16
	slli	t6, a1, 1
	slli	t5, s4, 1
	or	s7, s4, a1
	add	a1, s5, t6
	slli	s4, s7, 1
	addi	s8, s7, 32
	add	a1, a1, t5
	add	s9, s5, s4
	slli	s4, s8, 1
	add	s8, s5, s4
	flw	fs8, 0(a1)
	flw	fs9, 8(s9)
	flw	fs10, 0(s8)
	flw	fs11, 8(s8)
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
	vx_split_n	s8, s6
	beqz	s6, .LBB0_16
# %bb.13:                               # %.preheader6.preheader
	sw	s4, 4(sp)                       # 4-byte Folded Spill
	sw	t6, 8(sp)                       # 4-byte Folded Spill
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	mv	a3, t5
	mv	s4, t0
	mv	t6, t1
	mv	t1, s10
	add	s6, s10, a0
	addi	s6, s6, 896
	csrr	s9, tmask
	mv	t5, s11
	mv	s10, s11
	mv	s11, s0
.LBB0_14:                               # %.preheader6
                                        # =>This Inner Loop Header: Depth=1
	srli	ra, s11, 3
	lh	t0, 0(s6)
	slli	t2, s11, 29
	andi	a2, ra, 4
	srli	t2, t2, 30
	or	a2, a2, t2
	andi	t2, s10, 4
	add	s11, s11, s1
	add	s10, s10, a7
	add	s6, s6, s2
	andi	ra, ra, 3
	or	t2, t2, ra
	sltiu	ra, s11, 64
	slli	a2, a2, 3
	or	a2, a2, t2
	slli	a2, a2, 1
	add	a2, t4, a2
	sh	t0, 0(a2)
	vx_pred	ra, s9
	bnez	ra, .LBB0_14
# %bb.15:                               # %.loopexit7.loopexit
	mv	s10, t1
	mv	s11, t5
	mv	t1, t6
	mv	t0, s4
	mv	t5, a3
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	lw	t6, 8(sp)                       # 4-byte Folded Reload
	lw	s4, 4(sp)                       # 4-byte Folded Reload
.LBB0_16:                               # %join_stub55
	addi	s6, s7, 4
	addi	t4, s7, 36
	vx_join	s8
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	addi	s5, s5, 16
	slli	s6, s6, 1
	slli	t4, t4, 1
	slli	t1, t1, 7
	add	t6, s5, t6
	add	s6, s5, s6
	add	s4, s5, s4
	add	t4, s5, t4
	andi	a2, t3, 1
	slli	t3, t3, 4
	add	t1, t0, t1
	add	t5, t6, t5
	flw	fs8, 0(t5)
	flw	fs9, 0(s6)
	flw	fs10, 0(s4)
	flw	fs11, 0(t4)
	andi	t0, t3, -32
	slli	a2, a2, 2
	add	t0, t1, t0
	add	a2, t0, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	fsw	ft0, 0(a2)
	fsw	ft2, 8(a2)
	fsw	ft4, 16(a2)
	fsw	ft6, 24(a2)
	fsw	ft1, 64(a2)
	fsw	ft3, 72(a2)
	fsw	ft5, 80(a2)
	fsw	ft7, 88(a2)
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	vx_split_n	a1, a3
	beqz	a3, .LBB0_21
# %bb.17:                               # %.preheader.preheader
	add	a2, s10, a0
	addi	t1, a2, 768
	csrr	t2, tmask
	mv	t3, s0
.LBB0_18:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	andi	a2, t3, 112
	andi	t0, t3, 15
	slli	a2, a2, 1
	slli	t0, t0, 1
	add	a2, a4, a2
	add	a2, a2, t0
	lh	a2, 0(a2)
	add	t3, t3, s1
	sltiu	t0, t3, 128
	sh	a2, 0(t1)
	add	t1, t1, s2
	vx_pred	t0, t2
	bnez	t0, .LBB0_18
# %bb.19:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	add	a2, s11, a0
	addi	a4, a2, 1024
	csrr	a5, tmask
	mv	a6, s0
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	andi	a2, a6, 120
	andi	t0, a6, 7
	flw	fa5, 0(a4)
	add	a6, a6, s1
	add	a4, a4, a7
	slli	a2, a2, 2
	slli	t0, t0, 2
	add	a2, s3, a2
	add	a2, a2, t0
	sltiu	t0, a6, 128
	fsw	fa5, 0(a2)
	vx_pred	t0, a5
	bnez	t0, .LBB0_20
	j	.LBB0_22
.LBB0_21:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
.LBB0_22:                               # %join_stub54
	vx_join	a1
	vx_split_n	s4, a3
	beqz	a3, .LBB0_27
# %bb.23:
	addi	s6, s3, 1024
	add	s5, s10, a0
	addi	s7, s5, 768
	csrr	s8, tmask
	mv	s9, s0
.LBB0_24:                               # =>This Inner Loop Header: Depth=1
	lhu	a0, 0(s7)
	andi	s10, s9, 112
	andi	s11, s9, 15
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s10, s10, 2
	slli	s11, s11, 2
	add	s9, s9, s1
	add	s7, s7, s2
	add	s10, s6, s10
	add	s10, s10, s11
	sltiu	a0, s9, 128
	fsw	fa0, 0(s10)
	vx_pred	a0, s8
	bnez	a0, .LBB0_24
# %bb.25:
	addi	s3, s3, 512
	csrr	s6, tmask
.LBB0_26:                               # =>This Inner Loop Header: Depth=1
	lhu	a0, 0(s5)
	andi	s7, s0, 112
	andi	s8, s0, 15
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s7, s7, 2
	slli	s8, s8, 2
	add	s0, s0, s1
	add	s5, s5, s2
	add	s7, s3, s7
	add	s7, s7, s8
	sltiu	a0, s0, 128
	fsw	fa0, 0(s7)
	vx_pred	a0, s6
	bnez	a0, .LBB0_26
.LBB0_27:                               # %join_stub
	vx_join	s4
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
