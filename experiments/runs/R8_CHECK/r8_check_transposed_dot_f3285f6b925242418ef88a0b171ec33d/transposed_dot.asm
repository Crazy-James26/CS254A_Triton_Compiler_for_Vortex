	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.transposed_dot,"axR",@progbits
	.globl	transposed_dot                  # -- Begin function transposed_dot
	.p2align	2
	.type	transposed_dot,@function
transposed_dot:                         # @transposed_dot
# %bb.0:
	addi	sp, sp, -80
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	a0, 36(sp)
	lw	a3, 0(a0)
	lw	a5, 8(a0)
	lw	a1, 16(a0)
	lw	s0, 24(a0)
	sw	a3, 32(sp)
	sw	a5, 28(sp)
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	sw	a1, 24(sp)
	sw	s0, 20(sp)
	#APP
	csrr	s1, 3283
	#NO_APP
	#APP
	csrr	s5, 3295
	#NO_APP
	addi	a6, s1, 16
	slli	a1, s1, 1
	add	a3, a3, a1
	add	a0, a1, s5
	addi	a4, a3, 32
	addi	a7, a0, 64
	csrr	t0, tmask
	mv	t1, s1
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	andi	t2, t1, 480
	slli	t2, t2, 1
	add	t2, a3, t2
	lh	t2, 0(t2)
	sh	t2, -64(a7)
	addi	t2, t1, 16
	andi	t2, t2, 480
	slli	t2, t2, 1
	add	t2, a4, t2
	lh	t2, 0(t2)
	sh	t2, -32(a7)
	addi	t2, t1, 32
	andi	t2, t2, 480
	slli	t2, t2, 1
	add	t2, a3, t2
	lh	t2, 0(t2)
	sh	t2, 0(a7)
	addi	t2, t1, 48
	andi	t2, t2, 480
	slli	t2, t2, 1
	add	t2, a4, t2
	lh	t2, 0(t2)
	sh	t2, 32(a7)
	sltiu	t2, t1, 448
	addi	t1, t1, 64
	addi	a7, a7, 128
	vx_pred	t2, t0
	bnez	t2, .LBB0_1
# %bb.2:
	#APP
	csrr	a3, 3280
	#NO_APP
	#APP
	csrr	a4, 3282
	#NO_APP
	add	a7, a5, a1
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	slli	a6, a6, 1
	add	a5, a5, a6
	addi	a6, a0, 1120
	csrr	t0, tmask
	mv	t1, s1
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	andi	t2, t1, 224
	slli	t2, t2, 1
	add	t2, a7, t2
	lh	t2, 0(t2)
	sh	t2, -96(a6)
	addi	t2, t1, 16
	andi	t2, t2, 224
	slli	t2, t2, 1
	add	t2, a5, t2
	lh	t2, 0(t2)
	sh	t2, -64(a6)
	addi	t2, t1, 32
	andi	t2, t2, 224
	slli	t2, t2, 1
	add	t2, a7, t2
	lh	t2, 0(t2)
	sh	t2, -32(a6)
	addi	t2, t1, 48
	andi	t2, t2, 224
	slli	t2, t2, 1
	add	t2, a5, t2
	lh	t2, 0(t2)
	sh	t2, 0(a6)
	sltiu	t2, t1, 192
	addi	t1, t1, 64
	addi	a6, a6, 128
	vx_pred	t2, t0
	bnez	t2, .LBB0_3
# %bb.4:
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	addi	s8, s5, 1536
	slli	a6, s1, 5
	andi	a5, s1, 7
	srli	a7, s1, 2
	li	t0, 255
	slli	t1, a5, 6
	andi	a7, a7, -2
	add	t1, t1, a7
	add	a7, s8, a1
	sub	t0, t0, s1
	slli	t0, t0, 1
	add	t1, t1, s5
	andi	t2, t0, -32
	addi	t0, t1, 1024
	add	a1, t2, a1
	add	a1, a1, s5
	addi	a1, a1, 1568
	csrr	t1, tmask
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	lh	t2, 0(t0)
	addi	t0, t0, 4
	sh	t2, 0(a7)
	addi	a7, a7, 32
	xor	t2, a7, a1
	seqz	t2, t2
	vx_pred_n	t2, t1
	beqz	t2, .LBB0_5
# %bb.6:
	lui	t2, 524288
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	addi	t0, s5, 2047
	andi	a7, a6, 384
	slli	a0, s1, 2
	addi	t2, t2, -8
	addi	t3, t0, 513
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	andi	t5, a0, 4
	srli	t6, a5, 1
	srli	a1, s1, 3
	csrr	t1, tmask
	mv	t4, s1
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	and	a0, t4, t2
	andi	a2, a1, 4
	andi	a6, a1, 3
	or	a2, a2, t6
	or	a6, a6, t5
	slli	a2, a2, 3
	or	a2, a2, a6
	sltiu	a6, t4, 48
	addi	t4, t4, 16
	or	a0, a0, a5
	slli	a0, a0, 1
	add	a0, s8, a0
	lh	a0, 0(a0)
	addi	a1, a1, 2
	slli	a2, a2, 1
	add	a2, t3, a2
	sh	a0, 0(a2)
	vx_pred	a6, t1
	bnez	a6, .LBB0_7
# %bb.8:
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	#APP
	csrr	t4, tid
	#NO_APP
	slli	a1, a7, 1
	add	s5, s5, a1
	slli	a1, t4, 1
	slli	t1, t4, 4
	andi	a1, a1, 2
	andi	t1, t1, -32
	slli	s3, a1, 1
	slli	s2, t1, 1
	or	s7, t1, a1
	add	a1, s5, s3
	slli	s4, s7, 1
	addi	s6, s7, 64
	add	a1, a1, s2
	add	s9, s5, s4
	slli	s4, s6, 1
	add	s6, s5, s4
	flw	fs8, 0(a1)
	flw	fs9, 8(s9)
	flw	fs10, 0(s6)
	flw	fs11, 8(s6)
	#APP
	csrr	a1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	slli	s9, a5, 1
	addi	s6, s7, 4
	sub	a1, t3, a1
	addi	s7, s7, 68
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
	add	s8, s8, s9
	addi	s9, s8, 128
	srli	s10, s1, 3
	csrr	s11, tmask
	mv	ra, s1
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	and	a2, ra, t2
	andi	a6, s10, 4
	andi	a0, s10, 3
	or	a6, a6, t6
	or	a0, a0, t5
	slli	a6, a6, 3
	or	a0, a6, a0
	sltiu	a6, ra, 48
	addi	ra, ra, 16
	slli	a2, a2, 1
	add	a2, s9, a2
	lh	a2, 0(a2)
	addi	s10, s10, 2
	slli	a0, a0, 1
	add	a0, t3, a0
	sh	a2, 0(a0)
	vx_pred	a6, s11
	bnez	a6, .LBB0_9
# %bb.10:
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	addi	a0, s5, 16
	slli	s6, s6, 1
	slli	s7, s7, 1
	add	a2, a0, s3
	add	a6, a0, s6
	add	s9, a0, s4
	add	a0, a0, s7
	add	a2, a2, s2
	flw	fs8, 0(a2)
	flw	fs9, 0(a6)
	flw	fs10, 0(s9)
	flw	fs11, 0(a0)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	addi	s9, s8, 256
	srli	s10, s1, 3
	csrr	s11, tmask
	mv	ra, s1
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	and	a0, ra, t2
	andi	a2, s10, 4
	andi	a6, s10, 3
	or	a2, a2, t6
	or	a6, a6, t5
	slli	a2, a2, 3
	or	a2, a2, a6
	sltiu	a6, ra, 48
	addi	ra, ra, 16
	slli	a0, a0, 1
	add	a0, s9, a0
	lh	a0, 0(a0)
	addi	s10, s10, 2
	slli	a2, a2, 1
	add	a2, t3, a2
	sh	a0, 0(a2)
	vx_pred	a6, s11
	bnez	a6, .LBB0_11
# %bb.12:
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	addi	a0, s5, 32
	add	a2, a0, s3
	add	a6, a0, s6
	add	s9, a0, s4
	add	a0, a0, s7
	add	a2, a2, s2
	flw	fs8, 0(a2)
	flw	fs9, 0(a6)
	flw	fs10, 0(s9)
	flw	fs11, 0(a0)
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	addi	s8, s8, 384
	srli	s9, s1, 3
	csrr	s10, tmask
	mv	s11, s1
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	and	a0, s11, t2
	andi	a2, s9, 4
	andi	a6, s9, 3
	or	a2, a2, t6
	or	a6, a6, t5
	slli	a2, a2, 3
	or	a2, a2, a6
	sltiu	a6, s11, 48
	addi	s11, s11, 16
	slli	a0, a0, 1
	add	a0, s8, a0
	lh	a0, 0(a0)
	addi	s9, s9, 2
	slli	a2, a2, 1
	add	a2, t3, a2
	sh	a0, 0(a2)
	vx_pred	a6, s10
	bnez	a6, .LBB0_13
# %bb.14:
	addi	t0, t0, 1
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	addi	a0, s5, 48
	andi	a2, t4, 1
	add	s3, a0, s3
	add	s6, a0, s6
	add	s4, a0, s4
	add	a0, a0, s7
	add	s2, s3, s2
	flw	fs8, 0(s2)
	flw	fs9, 0(s6)
	flw	fs10, 0(s4)
	flw	fs11, 0(a0)
	add	a7, t0, a7
	slli	a2, a2, 2
	add	a7, a7, t1
	add	a2, a7, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, a4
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
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	slli	a2, a5, 2
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	add	a2, a0, a2
	lw	a6, 8(sp)                       # 4-byte Folded Reload
	add	a6, t0, a6
	csrr	a1, tmask
	mv	a3, s1
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a6)
	andi	a0, a3, 120
	slli	a0, a0, 2
	add	a0, a2, a0
	fsw	fa5, 0(a0)
	sltiu	a0, a3, 112
	addi	a3, a3, 16
	addi	a6, a6, 64
	vx_pred	a0, a1
	bnez	a0, .LBB0_15
# %bb.16:                               # %.preheader.preheader
	lw	a0, 16(sp)                      # 4-byte Folded Reload
	addi	s2, a0, 1024
	csrr	s3, tmask
.LBB0_17:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	lhu	a0, 0(s2)
	andi	s4, s1, 224
	andi	s5, s1, 31
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	slli	s4, s4, 2
	slli	s5, s5, 2
	add	s4, s0, s4
	add	s4, s4, s5
	sltiu	a0, s1, 240
	addi	s1, s1, 16
	addi	s2, s2, 32
	fsw	fa0, 0(s4)
	vx_pred	a0, s3
	bnez	a0, .LBB0_17
# %bb.18:
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.Lfunc_end0:
	.size	transposed_dot, .Lfunc_end0-transposed_dot
                                        # -- End function
	.globl	__vx_kentry_transposed_dot
	.type	__vx_kentry_transposed_dot,@function
.set __vx_kentry_transposed_dot, transposed_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym transposed_dot
