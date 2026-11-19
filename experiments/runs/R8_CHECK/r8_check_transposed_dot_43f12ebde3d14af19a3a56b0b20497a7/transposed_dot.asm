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
	sw	a0, 28(sp)
	lw	a5, 0(a0)
	lw	a7, 8(a0)
	lw	a1, 16(a0)
	lw	a0, 24(a0)
	sw	a5, 24(sp)
	sw	a7, 20(sp)
	sw	a1, 16(sp)
	sw	a0, 12(sp)
	#APP
	csrr	a3, 3283
	#NO_APP
	#APP
	csrr	a4, 3295
	#NO_APP
	addi	t0, a3, 16
	slli	a2, a3, 1
	add	a0, a5, a2
	add	t1, a2, a4
	addi	a5, a0, 32
	addi	a6, t1, 64
	csrr	t2, tmask
	mv	t3, a3
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	andi	t4, t3, 480
	slli	t4, t4, 1
	add	t4, a0, t4
	lh	t4, 0(t4)
	sh	t4, -64(a6)
	addi	t4, t3, 16
	andi	t4, t4, 480
	slli	t4, t4, 1
	add	t4, a5, t4
	lh	t4, 0(t4)
	sh	t4, -32(a6)
	addi	t4, t3, 32
	andi	t4, t4, 480
	slli	t4, t4, 1
	add	t4, a0, t4
	lh	t4, 0(t4)
	sh	t4, 0(a6)
	addi	t4, t3, 48
	andi	t4, t4, 480
	slli	t4, t4, 1
	add	t4, a5, t4
	lh	t4, 0(t4)
	sh	t4, 32(a6)
	sltiu	t4, t3, 448
	addi	t3, t3, 64
	addi	a6, a6, 128
	vx_pred	t4, t2
	bnez	t4, .LBB0_1
# %bb.2:
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	addi	a0, a4, 1024
	add	t2, a7, a2
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	slli	t0, t0, 1
	add	a7, a7, t0
	addi	t0, t1, 1120
	csrr	t1, tmask
	mv	t3, a3
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	andi	t4, t3, 224
	slli	t4, t4, 1
	add	t4, t2, t4
	lh	t4, 0(t4)
	sh	t4, -96(t0)
	addi	t4, t3, 16
	andi	t4, t4, 224
	slli	t4, t4, 1
	add	t4, a7, t4
	lh	t4, 0(t4)
	sh	t4, -64(t0)
	addi	t4, t3, 32
	andi	t4, t4, 224
	slli	t4, t4, 1
	add	t4, t2, t4
	lh	t4, 0(t4)
	sh	t4, -32(t0)
	addi	t4, t3, 48
	andi	t4, t4, 224
	slli	t4, t4, 1
	add	t4, a7, t4
	lh	t4, 0(t4)
	sh	t4, 0(t0)
	sltiu	t4, t3, 192
	addi	t3, t3, 64
	addi	t0, t0, 128
	vx_pred	t4, t1
	bnez	t4, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	sltiu	t0, a3, 4
	vx_split_n	a7, t0
	beqz	t0, .LBB0_7
# %bb.5:                                # %.preheader.preheader
.Lpcrel_hi0:
	auipc	t0, %pcrel_hi(_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj32ELj4EEvPvjE5pairs)
	li	t1, 27
	addi	t2, t0, %pcrel_lo(.Lpcrel_hi0)
	sub	t1, t1, a3
	add	t0, t2, a2
	slli	t1, t1, 1
	add	a2, a2, t2
	andi	t1, t1, -8
	add	a2, t1, a2
	addi	a2, a2, 8
	csrr	t1, tmask
.LBB0_6:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	lhu	t2, 0(t0)
	addi	t0, t0, 8
	xor	t3, t0, a2
	seqz	t3, t3
	slli	t4, t2, 26
	srli	t2, t2, 3
	srli	t4, t4, 23
	andi	t5, t2, -8
	add	t4, a0, t4
	add	t5, a0, t5
	flw	fa5, 0(t5)
	flw	fa4, 0(t4)
	fsw	fa5, 0(t4)
	fsw	fa4, 0(t5)
	ori	t2, t2, 4
	andi	t2, t2, -4
	add	t2, a0, t2
	flw	fa5, 0(t2)
	flw	fa4, 4(t4)
	fsw	fa5, 4(t4)
	fsw	fa4, 0(t2)
	vx_pred_n	t3, t1
	beqz	t3, .LBB0_6
.LBB0_7:                                # %join_stub
	addi	a2, a4, 1536
	vx_join	a7
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	slli	a7, a3, 5
	fmv.w.x	ft0, zero
	andi	t0, a3, 7
	andi	a7, a7, 384
	#APP
	csrr	t2, tid
	#NO_APP
	#APP
	csrr	t1, ng
	#NO_APP
	slli	t3, t0, 2
	slli	t4, a7, 1
	add	t0, a2, a7
	add	a7, a1, t3
	add	s4, a4, t4
	addi	s5, s4, 16
	addi	s3, s4, 32
	addi	t4, s4, 48
	slli	a2, t2, 1
	slli	t3, t2, 4
	sub	a1, a0, t1
	sub	t1, a4, t1
	andi	t2, t2, 1
	andi	t5, a2, 2
	andi	t3, t3, -32
	addi	a2, t1, 1152
	addi	a0, t1, 1280
	or	t6, t3, t5
	slli	s0, t5, 1
	slli	t5, t3, 1
	slli	s2, t6, 1
	add	s1, s4, s0
	add	s6, s5, s0
	add	s7, s3, s0
	add	t6, t4, s0
	add	s8, s1, t5
	addi	s0, s2, 8
	addi	s1, s2, 128
	addi	s2, s2, 136
	add	s9, s4, s0
	add	s10, s4, s1
	add	s4, s4, s2
	flw	fs8, 0(s8)
	flw	fs9, 0(s9)
	flw	fs10, 0(s10)
	flw	fs11, 0(s4)
	add	s6, s6, t5
	add	s4, s5, s0
	add	s8, s5, s1
	add	s5, s5, s2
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
	flw	fs8, 0(s6)
	flw	fs9, 0(s4)
	flw	fs10, 0(s8)
	flw	fs11, 0(s5)
	add	s7, s7, t5
	add	s4, s3, s0
	add	s5, s3, s1
	add	s3, s3, s2
	mv	a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s7)
	flw	fs9, 0(s4)
	flw	fs10, 0(s5)
	flw	fs11, 0(s3)
	add	t5, t6, t5
	add	s0, t4, s0
	add	s1, t4, s1
	add	t4, t4, s2
	mv	a1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t5)
	flw	fs9, 0(s0)
	flw	fs10, 0(s1)
	flw	fs11, 0(t4)
	addi	a1, t1, 1408
	slli	t2, t2, 2
	add	t0, t0, t3
	add	t0, t0, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	fsw	ft0, 0(t0)
	fsw	ft2, 8(t0)
	fsw	ft4, 16(t0)
	fsw	ft6, 24(t0)
	fsw	ft1, 64(t0)
	fsw	ft3, 72(t0)
	fsw	ft5, 80(t0)
	fsw	ft7, 88(t0)
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	slli	a0, a3, 2
	add	a0, a0, a4
	addi	a0, a0, 1536
	csrr	a1, tmask
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a0)
	andi	a2, a3, 120
	slli	a2, a2, 2
	add	a2, a7, a2
	fsw	fa5, 0(a2)
	sltiu	a2, a3, 112
	addi	a3, a3, 16
	addi	a0, a0, 64
	vx_pred	a2, a1
	bnez	a2, .LBB0_8
# %bb.9:
	addi	sp, sp, 64
	ret
.Lfunc_end0:
	.size	transposed_dot, .Lfunc_end0-transposed_dot
                                        # -- End function
	.type	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj32ELj4EEvPvjE5pairs,@object # @_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj32ELj4EEvPvjE5pairs
	.section	.rodata._ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj32ELj4EEvPvjE5pairs,"a",@progbits
	.p2align	2, 0x0
_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj32ELj4EEvPvjE5pairs:
	.half	513                             # 0x201
	.half	1026                            # 0x402
	.half	1539                            # 0x603
	.half	2052                            # 0x804
	.half	2565                            # 0xa05
	.half	3078                            # 0xc06
	.half	3591                            # 0xe07
	.half	1098                            # 0x44a
	.half	1611                            # 0x64b
	.half	2124                            # 0x84c
	.half	2637                            # 0xa4d
	.half	3150                            # 0xc4e
	.half	3663                            # 0xe4f
	.half	1683                            # 0x693
	.half	2196                            # 0x894
	.half	2709                            # 0xa95
	.half	3222                            # 0xc96
	.half	3735                            # 0xe97
	.half	2268                            # 0x8dc
	.half	2781                            # 0xadd
	.half	3294                            # 0xcde
	.half	3807                            # 0xedf
	.half	2853                            # 0xb25
	.half	3366                            # 0xd26
	.half	3879                            # 0xf27
	.half	3438                            # 0xd6e
	.half	3951                            # 0xf6f
	.half	4023                            # 0xfb7
	.word	28                              # 0x1c
	.size	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj32ELj4EEvPvjE5pairs, 60

	.globl	__vx_kentry_transposed_dot
	.type	__vx_kentry_transposed_dot,@function
.set __vx_kentry_transposed_dot, transposed_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym transposed_dot
