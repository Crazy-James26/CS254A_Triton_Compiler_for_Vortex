	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.shared_max,"axR",@progbits
	.globl	shared_max                      # -- Begin function shared_max
	.p2align	2
	.type	shared_max,@function
shared_max:                             # @shared_max
# %bb.0:
	addi	sp, sp, -80
	sw	a0, 28(sp)
	lw	a5, 0(a0)
	lw	t1, 8(a0)
	lw	t0, 16(a0)
	lw	a7, 24(a0)
	lw	a0, 32(a0)
	sw	a5, 24(sp)
	sw	t1, 20(sp)
	sw	t0, 16(sp)
	sw	a7, 12(sp)
	sw	a0, 8(sp)
	#APP
	csrr	a2, 3283
	#NO_APP
	#APP
	csrr	a1, 3295
	#NO_APP
	slli	a3, a2, 2
	add	a4, a5, a3
	flw	fa5, 0(a4)
	add	a4, a1, a3
	addi	t2, a3, 64
	add	a6, a5, t2
	fsw	fa5, 0(a4)
	flw	fa5, 0(a6)
	addi	t3, a3, 128
	add	a6, a1, t2
	add	t4, a5, t3
	fsw	fa5, 0(a6)
	flw	fa5, 0(t4)
	addi	t4, a3, 192
	add	a6, a1, t3
	add	a5, a5, t4
	fsw	fa5, 0(a6)
	flw	fa5, 0(a5)
	add	a5, a1, t4
	fsw	fa5, 0(a5)
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	add	t5, t1, a3
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	flw	fa5, 0(t5)
	addi	t5, a1, 256
	add	t6, t5, a3
	fsw	fa5, 0(t6)
	add	t6, t1, t2
	flw	fa5, 0(t6)
	add	t2, t5, t2
	add	t6, t1, t3
	fsw	fa5, 0(t2)
	flw	fa5, 0(t6)
	add	t3, t5, t3
	fsw	fa5, 0(t3)
	add	t1, t1, t4
	flw	fa5, 0(t1)
	add	t4, t5, t4
	fsw	fa5, 0(t4)
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	addi	t1, a2, -16
	addi	t2, a4, 512
	csrr	t3, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, -512(t2)
	flw	fa4, -256(t2)
	addi	t1, t1, 16
	sltiu	t4, t1, 48
	fmax.s	fa5, fa5, fa4
	fsw	fa5, 0(t2)
	addi	t2, t2, 64
	vx_pred	t4, t3
	bnez	t4, .LBB0_1
# %bb.2:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	addi	t1, a2, -16
	add	t0, t0, a3
	addi	t2, a4, 512
	csrr	t3, tmask
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(t2)
	addi	t1, t1, 16
	addi	t2, t2, 64
	sltiu	t4, t1, 48
	fsw	fa5, 0(t0)
	addi	t0, t0, 64
	vx_pred	t4, t3
	bnez	t4, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	addi	t0, a2, -16
	add	a7, a7, a3
	addi	t1, a4, 512
	csrr	t2, tmask
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(t1)
	addi	t0, t0, 16
	addi	t1, t1, 64
	sltiu	t3, t0, 48
	fadd.s	fa5, fa5, fa5
	fsw	fa5, 0(a7)
	addi	a7, a7, 64
	vx_pred	t3, t2
	bnez	t3, .LBB0_5
# %bb.6:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	addi	a7, a2, -16
	add	t0, a0, a3
	csrr	t1, tmask
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a4)
	addi	a7, a7, 16
	addi	a4, a4, 64
	sltiu	t2, a7, 48
	fsw	fa5, 0(t0)
	addi	t0, t0, 64
	vx_pred	t2, t1
	bnez	t2, .LBB0_7
# %bb.8:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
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
	addi	sp, sp, 80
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
