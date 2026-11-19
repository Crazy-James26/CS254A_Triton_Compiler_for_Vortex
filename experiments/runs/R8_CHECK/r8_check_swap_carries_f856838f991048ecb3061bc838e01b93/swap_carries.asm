	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.swap_carries,"axR",@progbits
	.globl	swap_carries                    # -- Begin function swap_carries
	.p2align	2
	.type	swap_carries,@function
swap_carries:                           # @swap_carries
# %bb.0:
	addi	sp, sp, -96
	sw	a0, 28(sp)
	lw	a6, 0(a0)
	lw	t0, 8(a0)
	lw	a4, 16(a0)
	lw	a1, 24(a0)
	lw	a5, 32(a0)
	sw	a6, 24(sp)
	sw	t0, 20(sp)
	sw	a4, 16(sp)
	sw	a1, 12(sp)
	sw	a5, 8(sp)
	#APP
	csrr	a0, 3283
	#NO_APP
	#APP
	csrr	t1, 3295
	#NO_APP
	slli	a2, a0, 2
	add	a3, a6, a2
	flw	fa5, 0(a3)
	add	a3, t1, a2
	addi	t2, a2, 64
	add	a7, a6, t2
	fsw	fa5, 0(a3)
	flw	fa5, 0(a7)
	addi	t3, a2, 128
	add	a7, t1, t2
	add	t4, a6, t3
	fsw	fa5, 0(a7)
	flw	fa5, 0(t4)
	addi	t4, a2, 192
	add	a7, t1, t3
	add	a6, a6, t4
	fsw	fa5, 0(a7)
	flw	fa5, 0(a6)
	add	a6, t1, t4
	fsw	fa5, 0(a6)
	#APP
	csrr	a6, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	add	t5, t0, a2
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	flw	fa5, 0(t5)
	addi	t1, t1, 256
	add	t5, t1, a2
	fsw	fa5, 0(t5)
	add	t5, t0, t2
	flw	fa5, 0(t5)
	add	t2, t1, t2
	add	t5, t0, t3
	fsw	fa5, 0(t2)
	flw	fa5, 0(t5)
	add	t3, t1, t3
	fsw	fa5, 0(t3)
	add	t0, t0, t4
	flw	fa5, 0(t0)
	add	t1, t1, t4
	fsw	fa5, 0(t1)
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	addi	t0, a0, -16
	addi	t1, a3, 512
	csrr	t2, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, -512(t1)
	addi	t0, t0, 16
	sltiu	t3, t0, 48
	fsw	fa5, 0(t1)
	addi	t1, t1, 64
	vx_pred	t3, t2
	bnez	t3, .LBB0_1
# %bb.2:
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	addi	t0, a0, -16
	addi	t1, a3, 768
	csrr	t2, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, -512(t1)
	addi	t0, t0, 16
	sltiu	t3, t0, 48
	fsw	fa5, 0(t1)
	addi	t1, t1, 64
	vx_pred	t3, t2
	bnez	t3, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	blez	a5, .LBB0_15
# %bb.5:
	li	t0, 0
	addi	t1, a0, -16
	addi	t2, a3, 1024
	addi	t3, a3, 1280
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_11 Depth 2
                                        #     Child Loop BB0_13 Depth 2
	csrr	t4, tmask
	mv	t5, t2
	mv	t6, t1
.LBB0_7:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -256(t5)
	addi	t6, t6, 16
	sltiu	s0, t6, 48
	fsw	fa5, 0(t5)
	addi	t5, t5, 64
	vx_pred	s0, t4
	bnez	s0, .LBB0_7
# %bb.8:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	csrr	t4, tmask
	mv	t5, t3
	mv	t6, t1
.LBB0_9:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, -768(t5)
	addi	t6, t6, 16
	sltiu	s0, t6, 48
	fsw	fa5, 0(t5)
	addi	t5, t5, 64
	vx_pred	s0, t4
	bnez	s0, .LBB0_9
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	csrr	t4, tmask
	mv	t5, t2
	mv	t6, t1
.LBB0_11:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(t5)
	addi	t6, t6, 16
	sltiu	s0, t6, 48
	fsw	fa5, -512(t5)
	addi	t5, t5, 64
	vx_pred	s0, t4
	bnez	s0, .LBB0_11
# %bb.12:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	csrr	t4, tmask
	mv	t5, t3
	mv	t6, t1
.LBB0_13:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	flw	fa5, 0(t5)
	addi	t6, t6, 16
	sltiu	s0, t6, 48
	fsw	fa5, -512(t5)
	addi	t5, t5, 64
	vx_pred	s0, t4
	bnez	s0, .LBB0_13
# %bb.14:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	addi	t0, t0, 1
	bne	t0, a5, .LBB0_6
.LBB0_15:                               # %.loopexit.preheader
	addi	a5, a0, -16
	add	a4, a4, a2
	addi	a6, a3, 512
	csrr	a7, tmask
.LBB0_16:                               # %.loopexit
                                        # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a6)
	addi	a5, a5, 16
	addi	a6, a6, 64
	sltiu	t0, a5, 48
	fsw	fa5, 0(a4)
	addi	a4, a4, 64
	vx_pred	t0, a7
	bnez	t0, .LBB0_16
# %bb.17:                               # %.preheader.preheader
	addi	a0, a0, -16
	add	a1, a1, a2
	addi	a2, a3, 768
	csrr	a3, tmask
.LBB0_18:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a2)
	addi	a0, a0, 16
	addi	a2, a2, 64
	sltiu	a4, a0, 48
	fsw	fa5, 0(a1)
	addi	a1, a1, 64
	vx_pred	a4, a3
	bnez	a4, .LBB0_18
# %bb.19:
	addi	sp, sp, 96
	ret
.Lfunc_end0:
	.size	swap_carries, .Lfunc_end0-swap_carries
                                        # -- End function
	.globl	__vx_kentry_swap_carries
	.type	__vx_kentry_swap_carries,@function
.set __vx_kentry_swap_carries, swap_carries
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym swap_carries
