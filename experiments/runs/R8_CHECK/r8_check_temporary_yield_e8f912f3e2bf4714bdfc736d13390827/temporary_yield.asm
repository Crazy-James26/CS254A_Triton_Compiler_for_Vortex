	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.temporary_yield,"axR",@progbits
	.globl	temporary_yield                 # -- Begin function temporary_yield
	.p2align	2
	.type	temporary_yield,@function
temporary_yield:                        # @temporary_yield
# %bb.0:
	addi	sp, sp, -112
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	sw	a0, 40(sp)
	lw	a2, 0(a0)
	lw	a1, 8(a0)
	lw	s4, 16(a0)
	lw	s0, 24(a0)
	lw	s5, 32(a0)
	sw	a2, 36(sp)
	sw	a1, 32(sp)
	sw	s4, 28(sp)
	sw	s0, 24(sp)
	sw	s5, 20(sp)
	#APP
	csrr	s1, 3283
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	slli	s2, s1, 2
	add	a3, a2, s2
	flw	fa5, 0(a3)
	add	s3, a0, s2
	addi	a3, s2, 64
	add	a4, a2, a3
	fsw	fa5, 0(s3)
	flw	fa5, 0(a4)
	addi	a4, s2, 128
	add	a5, a0, a3
	add	a6, a2, a4
	fsw	fa5, 0(a5)
	flw	fa5, 0(a6)
	addi	a5, s2, 192
	add	a6, a0, a4
	add	a2, a2, a5
	fsw	fa5, 0(a6)
	flw	fa5, 0(a2)
	add	a2, a0, a5
	fsw	fa5, 0(a2)
	#APP
	csrr	s6, 3280
	#NO_APP
	#APP
	csrr	s7, 3282
	#NO_APP
	add	a2, a1, s2
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	flw	fa5, 0(a2)
	addi	a0, a0, 256
	add	a2, a0, s2
	fsw	fa5, 0(a2)
	add	a2, a1, a3
	flw	fa5, 0(a2)
	add	a3, a0, a3
	add	a2, a1, a4
	fsw	fa5, 0(a3)
	flw	fa5, 0(a2)
	add	a4, a0, a4
	fsw	fa5, 0(a4)
	add	a1, a1, a5
	flw	fa5, 0(a1)
	add	a0, a0, a5
	fsw	fa5, 0(a0)
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	addi	a0, s1, -16
	addi	a1, s3, 512
	csrr	a2, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, -512(a1)
	addi	a0, a0, 16
	sltiu	a3, a0, 48
	fsw	fa5, 0(a1)
	addi	a1, a1, 64
	vx_pred	a3, a2
	bnez	a3, .LBB0_1
# %bb.2:
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	addi	a0, s1, -16
	addi	a1, s3, 768
	csrr	a2, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, -512(a1)
	addi	a0, a0, 16
	sltiu	a3, a0, 48
	fsw	fa5, 0(a1)
	addi	a1, a1, 64
	vx_pred	a3, a2
	bnez	a3, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	blez	s5, .LBB0_16
# %bb.5:
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s0, 16(sp)                      # 4-byte Folded Spill
	li	s8, 0
	sw	s1, 12(sp)                      # 4-byte Folded Spill
	addi	s1, s1, -16
	addi	s4, s3, 1024
	lui	a0, 256000
	fmv.w.x	fs0, a0
	addi	s11, s3, 1280
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_11 Depth 2
                                        #     Child Loop BB0_13 Depth 2
	csrr	s0, tmask
	mv	s10, s4
	mv	s9, s1
.LBB0_7:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa0, -256(s10)
	call	expf
	fsw	fa0, 0(s10)
	addi	s9, s9, 16
	addi	s10, s10, 64
	sltiu	a0, s9, 48
	vx_pred	a0, s0
	bnez	a0, .LBB0_7
# %bb.8:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	csrr	a0, tmask
	mv	a1, s11
	mv	a2, s1
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -768(a1)
	addi	a2, a2, 16
	sltiu	a3, a2, 48
	fadd.s	fa5, fa5, fs0
	fsw	fa5, 0(a1)
	addi	a1, a1, 64
	vx_pred	a3, a0
	bnez	a3, .LBB0_9
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	csrr	a0, tmask
	mv	a1, s4
	mv	a2, s1
.LBB0_11:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a1)
	addi	a2, a2, 16
	sltiu	a3, a2, 48
	fsw	fa5, -512(a1)
	addi	a1, a1, 64
	vx_pred	a3, a0
	bnez	a3, .LBB0_11
# %bb.12:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	csrr	a0, tmask
	mv	a1, s11
	mv	a2, s1
.LBB0_13:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(a1)
	addi	a2, a2, 16
	sltiu	a3, a2, 48
	fsw	fa5, -512(a1)
	addi	a1, a1, 64
	vx_pred	a3, a0
	bnez	a3, .LBB0_13
# %bb.14:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, s6, s7
	#NO_APP
	addi	s8, s8, 1
	bne	s8, s5, .LBB0_6
# %bb.15:                               # %.loopexit.preheader.loopexit
	lw	s0, 16(sp)                      # 4-byte Folded Reload
	lw	s1, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
.LBB0_16:                               # %.loopexit.preheader
	addi	a0, s1, -16
	add	s4, s4, s2
	addi	a1, s3, 512
	csrr	a2, tmask
.LBB0_17:                               # %.loopexit
                                        # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a1)
	addi	a0, a0, 16
	addi	a1, a1, 64
	sltiu	a3, a0, 48
	fsw	fa5, 0(s4)
	addi	s4, s4, 64
	vx_pred	a3, a2
	bnez	a3, .LBB0_17
# %bb.18:                               # %.preheader.preheader
	addi	s1, s1, -16
	add	s0, s0, s2
	addi	a0, s3, 768
	csrr	a1, tmask
.LBB0_19:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a0)
	addi	s1, s1, 16
	addi	a0, a0, 64
	sltiu	a2, s1, 48
	fsw	fa5, 0(s0)
	addi	s0, s0, 64
	vx_pred	a2, a1
	bnez	a2, .LBB0_19
# %bb.20:
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 112
	ret
.Lfunc_end0:
	.size	temporary_yield, .Lfunc_end0-temporary_yield
                                        # -- End function
	.globl	__vx_kentry_temporary_yield
	.type	__vx_kentry_temporary_yield,@function
.set __vx_kentry_temporary_yield, temporary_yield
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym temporary_yield
