	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.shared_max,"axR",@progbits
	.globl	shared_max                      # -- Begin function shared_max
	.p2align	2
	.type	shared_max,@function
shared_max:                             # @shared_max
# %bb.0:
	addi	sp, sp, -48
	sw	a0, 20(sp)
	lw	t0, 0(a0)
	lw	a7, 8(a0)
	lw	a6, 16(a0)
	lw	a5, 24(a0)
	lw	a0, 32(a0)
	sw	t0, 16(sp)
	sw	a7, 12(sp)
	sw	a6, 8(sp)
	sw	a5, 4(sp)
	sw	a0, 0(sp)
	#APP
	csrr	a2, 3283
	#NO_APP
	#APP
	csrr	a1, 3295
	#NO_APP
	slli	a3, a2, 2
	add	a4, t0, a3
	flw	fa5, 0(a4)
	add	a4, a1, a3
	addi	t2, a3, 64
	add	t1, t0, t2
	fsw	fa5, 0(a4)
	flw	fa5, 0(t1)
	addi	t3, a3, 128
	add	t1, a1, t2
	add	t4, t0, t3
	fsw	fa5, 0(t1)
	flw	fa5, 0(t4)
	addi	t4, a3, 192
	add	t1, a1, t3
	add	t0, t0, t4
	fsw	fa5, 0(t1)
	flw	fa5, 0(t0)
	add	t0, a1, t4
	fsw	fa5, 0(t0)
	#APP
	csrr	t0, 3280
	#NO_APP
	#APP
	csrr	t1, 3282
	#NO_APP
	add	t5, a7, a3
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	flw	fa5, 0(t5)
	addi	t5, a1, 256
	add	t6, t5, a3
	fsw	fa5, 0(t6)
	add	t6, a7, t2
	flw	fa5, 0(t6)
	add	t2, t5, t2
	add	t6, a7, t3
	fsw	fa5, 0(t2)
	flw	fa5, 0(t6)
	add	t3, t5, t3
	fsw	fa5, 0(t3)
	add	a7, a7, t4
	flw	fa5, 0(a7)
	add	t4, t5, t4
	fsw	fa5, 0(t4)
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	addi	a7, a2, -16
	addi	t2, a4, 512
	csrr	t3, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, -512(t2)
	flw	fa4, -256(t2)
	addi	a7, a7, 16
	sltiu	t4, a7, 48
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(t2)
	addi	t2, t2, 64
	vx_pred	t4, t3
	bnez	t4, .LBB0_1
# %bb.2:
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	addi	a7, a2, -16
	add	a6, a6, a3
	addi	t0, a4, 512
	csrr	t1, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(t0)
	addi	a7, a7, 16
	addi	t0, t0, 64
	sltiu	t2, a7, 48
	fsw	fa5, 0(a6)
	addi	a6, a6, 64
	vx_pred	t2, t1
	bnez	t2, .LBB0_3
# %bb.4:                                # %.preheader6.preheader
	addi	a6, a2, -16
	add	a5, a5, a3
	addi	a7, a4, 512
	csrr	t0, tmask
.LBB0_5:                                # %.preheader6
                                        # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a7)
	addi	a6, a6, 16
	addi	a7, a7, 64
	sltiu	t1, a6, 48
	fadd.s	fa5, fa5, fa5
	fsw	fa5, 0(a5)
	addi	a5, a5, 64
	vx_pred	t1, t0
	bnez	t1, .LBB0_5
# %bb.6:                                # %.preheader.preheader
	addi	a5, a2, -16
	add	a6, a0, a3
	csrr	a7, tmask
.LBB0_7:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a4)
	addi	a5, a5, 16
	addi	a4, a4, 64
	sltiu	t0, a5, 48
	fsw	fa5, 0(a6)
	addi	a6, a6, 64
	vx_pred	t0, a7
	bnez	t0, .LBB0_7
# %bb.8:
	addi	a2, a2, -16
	addi	a3, a3, 256
	add	a0, a0, a3
	add	a1, a1, a3
	csrr	a3, tmask
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a1)
	addi	a2, a2, 16
	addi	a1, a1, 64
	sltiu	a4, a2, 48
	fsw	fa5, 0(a0)
	addi	a0, a0, 64
	vx_pred	a4, a3
	bnez	a4, .LBB0_9
# %bb.10:
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	shared_max, .Lfunc_end0-shared_max
                                        # -- End function
	.globl	__vx_kentry_shared_max
	.type	__vx_kentry_shared_max,@function
.set __vx_kentry_shared_max, shared_max
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym shared_max
