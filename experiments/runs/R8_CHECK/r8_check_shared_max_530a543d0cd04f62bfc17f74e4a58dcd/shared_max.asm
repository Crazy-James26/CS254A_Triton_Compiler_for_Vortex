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
	lw	a7, 0(a0)
	lw	a6, 8(a0)
	lw	a4, 16(a0)
	lw	a1, 24(a0)
	lw	a0, 32(a0)
	sw	a7, 16(sp)
	sw	a6, 12(sp)
	sw	a4, 8(sp)
	sw	a1, 4(sp)
	sw	a0, 0(sp)
	#APP
	csrr	a2, 3283
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	slli	a3, a2, 2
	add	a5, a7, a3
	flw	fa5, 0(a5)
	add	a5, a0, a3
	addi	t1, a3, 64
	add	t0, a7, t1
	fsw	fa5, 0(a5)
	flw	fa5, 0(t0)
	addi	t2, a3, 128
	add	t0, a0, t1
	add	t3, a7, t2
	fsw	fa5, 0(t0)
	flw	fa5, 0(t3)
	addi	t3, a3, 192
	add	t0, a0, t2
	add	a7, a7, t3
	fsw	fa5, 0(t0)
	flw	fa5, 0(a7)
	add	a7, a0, t3
	fsw	fa5, 0(a7)
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	t0, 3282
	#NO_APP
	add	t4, a6, a3
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	flw	fa5, 0(t4)
	addi	t4, a0, 256
	add	t5, t4, a3
	fsw	fa5, 0(t5)
	add	t5, a6, t1
	flw	fa5, 0(t5)
	add	t1, t4, t1
	add	t5, a6, t2
	fsw	fa5, 0(t1)
	flw	fa5, 0(t5)
	add	t2, t4, t2
	fsw	fa5, 0(t2)
	add	a6, a6, t3
	flw	fa5, 0(a6)
	add	t3, t4, t3
	fsw	fa5, 0(t3)
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	a6, a2, -16
	csrr	t1, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a5)
	flw	fa4, 256(a5)
	addi	a6, a6, 16
	sltiu	t2, a6, 48
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(a5)
	addi	a5, a5, 64
	vx_pred	t2, t1
	bnez	t2, .LBB0_1
# %bb.2:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	addi	a5, a2, -16
	add	a4, a4, a3
	add	a6, a0, a3
	csrr	a7, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a6)
	addi	a5, a5, 16
	addi	a6, a6, 64
	sltiu	t0, a5, 48
	fsw	fa5, 0(a4)
	addi	a4, a4, 64
	vx_pred	t0, a7
	bnez	t0, .LBB0_3
# %bb.4:                                # %.preheader.preheader
	addi	a2, a2, -16
	add	a1, a1, a3
	add	a0, a0, a3
	csrr	a3, tmask
.LBB0_5:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a0)
	addi	a2, a2, 16
	addi	a0, a0, 64
	sltiu	a4, a2, 48
	fadd.s	fa5, fa5, fa5
	fsw	fa5, 0(a1)
	addi	a1, a1, 64
	vx_pred	a4, a3
	bnez	a4, .LBB0_5
# %bb.6:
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
