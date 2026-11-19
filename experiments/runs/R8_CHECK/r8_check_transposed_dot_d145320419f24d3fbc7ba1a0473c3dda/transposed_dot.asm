	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.transposed_dot,"axR",@progbits
	.globl	transposed_dot                  # -- Begin function transposed_dot
	.p2align	2
	.type	transposed_dot,@function
transposed_dot:                         # @transposed_dot
# %bb.0:
	addi	sp, sp, -64
	sw	a0, 20(sp)
	lw	a3, 0(a0)
	lw	a7, 8(a0)
	lw	a1, 16(a0)
	lw	a0, 24(a0)
	sw	a3, 16(sp)
	sw	a7, 12(sp)
	sw	a1, 8(sp)
	sw	a0, 4(sp)
	#APP
	csrr	a0, 3283
	#NO_APP
	#APP
	csrr	a2, 3295
	#NO_APP
	andi	a5, a0, 7
	slli	t1, a0, 1
	slli	t0, a5, 1
	add	a4, t1, a2
	add	a3, a3, t0
	addi	a4, a4, 64
	csrr	a6, tmask
	mv	t2, a0
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	andi	t3, t2, 120
	slli	t3, t3, 1
	add	t3, a3, t3
	lh	t3, 0(t3)
	sh	t3, -64(a4)
	addi	t3, t2, 16
	andi	t3, t3, 120
	slli	t3, t3, 1
	add	t3, a3, t3
	lh	t3, 0(t3)
	sh	t3, -32(a4)
	addi	t3, t2, 32
	andi	t3, t3, 120
	slli	t3, t3, 1
	add	t3, a3, t3
	lh	t3, 0(t3)
	sh	t3, 0(a4)
	addi	t3, t2, 48
	andi	t3, t3, 120
	slli	t3, t3, 1
	add	t3, a3, t3
	lh	t3, 0(t3)
	sh	t3, 32(a4)
	sltiu	t3, t2, 64
	addi	t2, t2, 64
	addi	a4, a4, 128
	vx_pred	t3, a6
	bnez	t3, .LBB0_1
# %bb.2:
	#APP
	csrr	a3, 3280
	#NO_APP
	#APP
	csrr	a4, 3282
	#NO_APP
	addi	a6, a2, 256
	andi	t2, a0, 8
	addi	t3, a0, 16
	slli	t2, t2, 1
	add	t1, a6, t1
	andi	t3, t3, 24
	add	t2, a7, t2
	add	t2, t2, t0
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	lh	t2, 0(t2)
	slli	t3, t3, 1
	add	t3, a7, t3
	add	t3, t3, t0
	sh	t2, 0(t1)
	lh	t2, 0(t3)
	addi	t3, a0, 32
	sh	t2, 32(t1)
	addi	t2, a0, 48
	andi	t3, t3, 40
	andi	t2, t2, 56
	slli	t3, t3, 1
	add	t3, a7, t3
	add	t3, t3, t0
	lh	t3, 0(t3)
	slli	t2, t2, 1
	add	a7, a7, t2
	add	a7, a7, t0
	sh	t3, 64(t1)
	lh	a7, 0(a7)
	sh	a7, 96(t1)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	srli	t1, a0, 2
	andi	t0, a0, 3
	seqz	a7, t0
	vx_split_n	t2, a7
	beqz	a7, .LBB0_4
# %bb.3:
	slli	a7, t1, 5
	addi	t3, a7, 8
	addi	a7, a7, 16
	add	t4, a6, t3
	add	t5, a6, a7
	flw	fa5, 0(t4)
	flw	fa4, 0(t5)
	addi	t6, a2, 260
	add	t3, t6, t3
	add	a7, t6, a7
	fsw	fa4, 0(t4)
	fsw	fa5, 0(t5)
	flw	fa5, 0(a7)
	flw	fa4, 0(t3)
	fsw	fa5, 0(t3)
	fsw	fa4, 0(a7)
.LBB0_4:                                # %join_stub14
	addi	a7, a2, 384
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	sltiu	t3, a0, 8
	vx_split_n	t2, t3
	beqz	t3, .LBB0_7
# %bb.5:
.Lpcrel_hi0:
	auipc	t3, %pcrel_hi(_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj8ELj4EEvPvjE6cycles)
	addi	t3, t3, %pcrel_lo(.Lpcrel_hi0)
	add	t1, t3, t1
	lbu	t1, 0(t1)
	slli	t0, t0, 2
	add	t0, a6, t0
	slli	t3, t1, 4
	add	t3, t0, t3
	flw	fa5, 0(t3)
	csrr	t3, tmask
	mv	t4, t1
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	slli	t5, t4, 2
	andi	t5, t5, 4
	srli	t4, t4, 1
	add	t4, t5, t4
	slli	t5, t4, 4
	add	t5, t0, t5
	flw	fa4, 0(t5)
	fsw	fa5, 0(t5)
	xor	t5, t4, t1
	seqz	t5, t5
	vx_pred_n	t5, t3
	fmv.s	fa5, fa4
	beqz	t5, .LBB0_6
.LBB0_7:                                # %join_stub
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	slli	t0, a0, 3
	fmv.w.x	ft0, zero
	slli	a5, a5, 2
	andi	t0, t0, 96
	#APP
	csrr	t1, tid
	#NO_APP
	add	a5, a1, a5
	slli	a1, t0, 1
	slli	t0, t0, 2
	add	a1, a2, a1
	add	a7, a7, t0
	slli	t0, t1, 1
	slli	t2, t1, 2
	andi	t1, t1, 1
	andi	t0, t0, 2
	andi	t3, t2, -8
	slli	t4, t0, 1
	slli	t5, t3, 1
	or	t2, t2, t0
	or	t0, t3, t0
	add	t4, a1, t4
	slli	t2, t2, 1
	slli	t0, t0, 1
	add	t4, t4, t5
	ori	t2, t2, 8
	add	t0, t0, a1
	add	a1, a1, t2
	flw	fs8, 0(t4)
	flw	fs9, 0(a1)
	flw	fs10, 32(t0)
	flw	fs11, 40(t0)
	#APP
	csrr	a1, ng
	#NO_APP
	slli	t1, t1, 2
	slli	t3, t3, 2
	add	a7, a7, t1
	sub	a1, a6, a1
	add	a7, a7, t3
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
	fsw	ft0, 0(a7)
	fsw	ft2, 8(a7)
	fsw	ft4, 16(a7)
	fsw	ft6, 24(a7)
	fsw	ft1, 64(a7)
	fsw	ft3, 72(a7)
	fsw	ft5, 80(a7)
	fsw	ft7, 88(a7)
	#APP
	.insn r 11, 4, 0, zero, a3, a4
	#NO_APP
	slli	a1, a0, 2
	add	a1, a1, a2
	addi	a1, a1, 384
	csrr	a2, tmask
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a1)
	andi	a3, a0, 120
	slli	a3, a3, 2
	add	a3, a5, a3
	fsw	fa5, 0(a3)
	sltiu	a3, a0, 112
	addi	a0, a0, 16
	addi	a1, a1, 64
	vx_pred	a3, a2
	bnez	a3, .LBB0_8
# %bb.9:
	addi	sp, sp, 64
	ret
.Lfunc_end0:
	.size	transposed_dot, .Lfunc_end0-transposed_dot
                                        # -- End function
	.type	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj8ELj4EEvPvjE6cycles,@object # @_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj8ELj4EEvPvjE6cycles
	.section	.rodata._ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj8ELj4EEvPvjE6cycles,"a",@progbits
	.p2align	2, 0x0
_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj8ELj4EEvPvjE6cycles:
	.byte	1                               # 0x1
	.byte	3                               # 0x3
	.zero	30
	.word	2                               # 0x2
	.word	8                               # 0x8
	.size	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj8ELj4EEvPvjE6cycles, 40

	.globl	__vx_kentry_transposed_dot
	.type	__vx_kentry_transposed_dot,@function
.set __vx_kentry_transposed_dot, transposed_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym transposed_dot
