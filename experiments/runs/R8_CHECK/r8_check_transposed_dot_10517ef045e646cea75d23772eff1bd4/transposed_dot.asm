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
	lw	a4, 0(a0)
	lw	a6, 8(a0)
	lw	a1, 16(a0)
	lw	a0, 24(a0)
	sw	a4, 16(sp)
	sw	a6, 12(sp)
	sw	a1, 8(sp)
	sw	a0, 4(sp)
	#APP
	csrr	a2, 3283
	#NO_APP
	#APP
	csrr	a3, 3295
	#NO_APP
	slli	a7, a2, 1
	add	a0, a4, a7
	add	t0, a7, a3
	addi	a4, t0, 64
	csrr	a5, tmask
	mv	t1, a2
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	andi	t2, t1, 240
	slli	t2, t2, 1
	add	t2, a0, t2
	lh	t2, 0(t2)
	sh	t2, -64(a4)
	addi	t2, t1, 16
	andi	t2, t2, 240
	slli	t2, t2, 1
	add	t2, a0, t2
	lh	t2, 0(t2)
	sh	t2, -32(a4)
	addi	t2, t1, 32
	andi	t2, t2, 240
	slli	t2, t2, 1
	add	t2, a0, t2
	lh	t2, 0(t2)
	sh	t2, 0(a4)
	addi	t2, t1, 48
	andi	t2, t2, 240
	slli	t2, t2, 1
	add	t2, a0, t2
	lh	t2, 0(t2)
	sh	t2, 32(a4)
	sltiu	t2, t1, 192
	addi	t1, t1, 64
	addi	a4, a4, 128
	vx_pred	t2, a5
	bnez	t2, .LBB0_1
# %bb.2:
	#APP
	csrr	a4, 3280
	#NO_APP
	#APP
	csrr	a5, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	addi	a0, a3, 512
	add	a6, a6, a7
	addi	a7, t0, 608
	csrr	t0, tmask
	mv	t1, a2
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	andi	t2, t1, 112
	slli	t2, t2, 1
	add	t2, a6, t2
	lh	t2, 0(t2)
	sh	t2, -96(a7)
	addi	t2, t1, 16
	andi	t2, t2, 112
	slli	t2, t2, 1
	add	t2, a6, t2
	lh	t2, 0(t2)
	sh	t2, -64(a7)
	addi	t2, t1, 32
	andi	t2, t2, 112
	slli	t2, t2, 1
	add	t2, a6, t2
	lh	t2, 0(t2)
	sh	t2, -32(a7)
	addi	t2, t1, 48
	andi	t2, t2, 112
	slli	t2, t2, 1
	add	t2, a6, t2
	lh	t2, 0(t2)
	sh	t2, 0(a7)
	sltiu	t2, t1, 64
	addi	t1, t1, 64
	addi	a7, a7, 128
	vx_pred	t2, t0
	bnez	t2, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	srli	t0, a2, 2
	andi	a7, a2, 3
	sltiu	t1, a2, 8
	vx_split_n	t2, t1
	beqz	t1, .LBB0_7
# %bb.5:
	slli	a6, t0, 4
	addi	t3, a3, 516
	addi	t4, a7, -4
	slli	t5, a7, 1
.Lpcrel_hi0:
	auipc	t6, %pcrel_hi(_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj16ELj4EEvPvjE5pairs)
	addi	t6, t6, %pcrel_lo(.Lpcrel_hi0)
	add	t5, t6, t5
	csrr	t6, tmask
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	lhu	s0, 0(t5)
	andi	s1, s0, 63
	srli	s0, s0, 6
	add	s1, s1, a6
	add	s0, s0, a6
	slli	s1, s1, 3
	slli	s0, s0, 3
	add	s2, a0, s1
	add	s3, a0, s0
	flw	fa5, 0(s3)
	flw	fa4, 0(s2)
	add	s1, t3, s1
	add	s0, t3, s0
	fsw	fa5, 0(s2)
	fsw	fa4, 0(s3)
	flw	fa5, 0(s1)
	flw	fa4, 0(s0)
	addi	t4, t4, 4
	addi	t5, t5, 8
	sltiu	s2, t4, 2
	fsw	fa4, 0(s1)
	fsw	fa5, 0(s0)
	vx_pred	s2, t6
	bnez	s2, .LBB0_6
.LBB0_7:                                # %join_stub27
	addi	a6, a3, 768
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	vx_split_n	t2, t1
	beqz	t1, .LBB0_10
# %bb.8:
.Lpcrel_hi1:
	auipc	t1, %pcrel_hi(_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj16ELj4EEvPvjE6cycles)
	addi	t1, t1, %pcrel_lo(.Lpcrel_hi1)
	add	t0, t1, t0
	lbu	t0, 0(t0)
	slli	a7, a7, 2
	add	a7, a0, a7
	slli	t1, t0, 5
	add	t1, a7, t1
	flw	fa5, 0(t1)
	flw	fa4, 16(t1)
	csrr	t1, tmask
	mv	t3, t0
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	slli	t4, t3, 1
	srli	t3, t3, 2
	andi	t4, t4, 6
	add	t3, t4, t3
	slli	t4, t3, 5
	add	t4, a7, t4
	flw	fa3, 0(t4)
	flw	fa2, 16(t4)
	fsw	fa5, 0(t4)
	fsw	fa4, 16(t4)
	xor	t4, t3, t0
	seqz	t4, t4
	vx_pred_n	t4, t1
	fmv.s	fa5, fa3
	fmv.s	fa4, fa2
	beqz	t4, .LBB0_9
.LBB0_10:                               # %join_stub
	vx_join	t2
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	slli	a7, a2, 5
	fmv.w.x	ft0, zero
	andi	t0, a2, 7
	#APP
	csrr	t1, tid
	#NO_APP
	#APP
	csrr	t2, ng
	#NO_APP
	andi	a7, a7, 384
	slli	t0, t0, 2
	add	t3, a3, a7
	add	a7, a6, a7
	add	a6, a1, t0
	addi	t0, t3, 16
	slli	t4, t1, 1
	slli	t5, t1, 3
	sub	a1, a0, t2
	sub	a0, a3, t2
	andi	t2, t1, 1
	slli	t1, t1, 4
	andi	t4, t4, 2
	andi	t5, t5, -16
	addi	a0, a0, 640
	or	t6, t5, t4
	slli	t4, t4, 1
	slli	t5, t5, 1
	slli	t6, t6, 1
	add	s0, t3, t4
	add	t4, t0, t4
	add	s0, s0, t5
	addi	s1, t6, 8
	addi	s2, t6, 64
	addi	t6, t6, 72
	add	s3, t3, s1
	add	s4, t3, s2
	add	t3, t3, t6
	flw	fs8, 0(s0)
	flw	fs9, 0(s3)
	flw	fs10, 0(s4)
	flw	fs11, 0(t3)
	add	t4, t4, t5
	add	s1, t0, s1
	add	s2, t0, s2
	add	t0, t0, t6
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
	flw	fs8, 0(t4)
	flw	fs9, 0(s1)
	flw	fs10, 0(s2)
	flw	fs11, 0(t0)
	andi	a1, t1, -32
	slli	t2, t2, 2
	add	a1, a7, a1
	add	t2, a1, t2
	mv	a1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	fsw	ft0, 0(t2)
	fsw	ft2, 8(t2)
	fsw	ft4, 16(t2)
	fsw	ft6, 24(t2)
	fsw	ft1, 64(t2)
	fsw	ft3, 72(t2)
	fsw	ft5, 80(t2)
	fsw	ft7, 88(t2)
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	slli	a0, a2, 2
	add	a0, a0, a3
	addi	a0, a0, 768
	csrr	a1, tmask
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a0)
	andi	a3, a2, 120
	slli	a3, a3, 2
	add	a3, a6, a3
	fsw	fa5, 0(a3)
	sltiu	a3, a2, 112
	addi	a2, a2, 16
	addi	a0, a0, 64
	vx_pred	a3, a1
	bnez	a3, .LBB0_11
# %bb.12:
	addi	sp, sp, 64
	ret
.Lfunc_end0:
	.size	transposed_dot, .Lfunc_end0-transposed_dot
                                        # -- End function
	.type	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj16ELj4EEvPvjE6cycles,@object # @_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj16ELj4EEvPvjE6cycles
	.section	.rodata._ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj16ELj4EEvPvjE6cycles,"a",@progbits
	.p2align	2, 0x0
_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj16ELj4EEvPvjE6cycles:
	.byte	1                               # 0x1
	.byte	3                               # 0x3
	.zero	30
	.word	2                               # 0x2
	.word	8                               # 0x8
	.size	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj16ELj4EEvPvjE6cycles, 40

	.type	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj16ELj4EEvPvjE5pairs,@object # @_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj16ELj4EEvPvjE5pairs
	.section	.rodata._ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj16ELj4EEvPvjE5pairs,"a",@progbits
	.p2align	2, 0x0
_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj16ELj4EEvPvjE5pairs:
	.half	257                             # 0x101
	.half	514                             # 0x202
	.half	771                             # 0x303
	.half	582                             # 0x246
	.half	839                             # 0x347
	.half	907                             # 0x38b
	.zero	44
	.word	6                               # 0x6
	.size	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj16ELj4EEvPvjE5pairs, 60

	.globl	__vx_kentry_transposed_dot
	.type	__vx_kentry_transposed_dot,@function
.set __vx_kentry_transposed_dot, transposed_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym transposed_dot
