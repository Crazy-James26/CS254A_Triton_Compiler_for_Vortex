	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.launch_coordinates,"axR",@progbits
	.globl	launch_coordinates              # -- Begin function launch_coordinates
	.p2align	2
	.type	launch_coordinates,@function
launch_coordinates:                     # @launch_coordinates
# %bb.0:
	addi	sp, sp, -64
	lw	a3, 0(a0)
	#APP
	csrr	a1, 3292
	#NO_APP
	#APP
	csrr	a4, 3293
	#NO_APP
	#APP
	csrr	a5, 3294
	#NO_APP
	#APP
	csrr	a2, 3286
	#NO_APP
	#APP
	csrr	a6, 3287
	#NO_APP
	#APP
	csrr	a7, 3288
	#NO_APP
	#APP
	csrr	a0, 3283
	#NO_APP
	seqz	t0, a0
	vx_split_n	a0, t0
	beqz	t0, .LBB0_2
# %bb.1:
	li	t0, 10
	li	t1, 100
	li	t2, 1000
	lui	t3, 2
	lui	t4, 24
	mul	t1, a7, t1
	mul	a7, a7, a4
	mul	t0, a6, t0
	add	a6, a7, a6
	slli	a7, a2, 2
	mul	t2, a1, t2
	addi	t3, t3, 1808
	addi	t4, t4, 1696
	add	a3, a3, a7
	mul	a4, a4, t3
	mul	a5, a5, t4
	add	t0, t0, t1
	mul	a1, a6, a1
	add	a4, a4, t2
	add	a2, a5, a2
	slli	a1, a1, 2
	add	a2, a4, a2
	add	a2, a2, t0
	add	a1, a3, a1
	sw	a2, 0(a1)
.LBB0_2:                                # %join_stub
	vx_join	a0
	addi	sp, sp, 64
	ret
.Lfunc_end0:
	.size	launch_coordinates, .Lfunc_end0-launch_coordinates
                                        # -- End function
	.globl	__vx_kentry_launch_coordinates
	.type	__vx_kentry_launch_coordinates,@function
.set __vx_kentry_launch_coordinates, launch_coordinates
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym launch_coordinates
