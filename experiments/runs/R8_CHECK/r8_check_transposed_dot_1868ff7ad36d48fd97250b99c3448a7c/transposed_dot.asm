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
	lw	a5, 0(a0)
	lw	a1, 8(a0)
	lw	a4, 16(a0)
	lw	a0, 24(a0)
	sw	a5, 16(sp)
	sw	a1, 12(sp)
	sw	a4, 8(sp)
	sw	a0, 4(sp)
	#APP
	csrr	a2, 3283
	#NO_APP
	#APP
	csrr	a3, 3295
	#NO_APP
	slli	t0, a2, 1
	add	t0, t0, a3
	addi	a0, t0, 64
	csrr	a6, tmask
	mv	a7, a2
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	andi	t1, a7, 1920
	andi	t2, a7, 127
	addi	t3, a7, 16
	slli	t1, t1, 1
	slli	t2, t2, 1
	add	t1, a5, t1
	add	t1, t1, t2
	andi	t2, t3, 1920
	andi	t3, t3, 127
	slli	t2, t2, 1
	slli	t3, t3, 1
	lh	t1, 0(t1)
	add	t2, a5, t2
	add	t2, t2, t3
	addi	t3, a7, 32
	sh	t1, -64(a0)
	andi	t1, t3, 1920
	andi	t3, t3, 127
	slli	t1, t1, 1
	slli	t3, t3, 1
	lh	t2, 0(t2)
	add	t1, a5, t1
	add	t1, t1, t3
	addi	t3, a7, 48
	sh	t2, -32(a0)
	andi	t2, t3, 1920
	andi	t3, t3, 127
	slli	t2, t2, 1
	lh	t1, 0(t1)
	slli	t3, t3, 1
	add	t2, a5, t2
	add	t2, t2, t3
	sh	t1, 0(a0)
	lh	t1, 0(t2)
	sltiu	t2, a7, 1984
	addi	a7, a7, 64
	sh	t1, 32(a0)
	addi	a0, a0, 128
	vx_pred	t2, a6
	bnez	t2, .LBB0_1
# %bb.2:
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	lui	a0, 1
	addi	a7, a0, 96
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	add	a0, a3, a0
	add	t0, t0, a7
	csrr	t1, tmask
	mv	t2, a2
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	andi	t3, t2, 896
	andi	t4, t2, 127
	addi	t5, t2, 16
	slli	t3, t3, 1
	slli	t4, t4, 1
	add	t3, a1, t3
	add	t3, t3, t4
	andi	t4, t5, 896
	andi	t5, t5, 127
	slli	t4, t4, 1
	slli	t5, t5, 1
	lh	t3, 0(t3)
	add	t4, a1, t4
	add	t4, t4, t5
	addi	t5, t2, 32
	sh	t3, -96(t0)
	andi	t3, t5, 896
	andi	t5, t5, 127
	slli	t3, t3, 1
	slli	t5, t5, 1
	lh	t4, 0(t4)
	add	t3, a1, t3
	add	t3, t3, t5
	addi	t5, t2, 48
	sh	t4, -64(t0)
	andi	t4, t5, 896
	andi	t5, t5, 127
	slli	t4, t4, 1
	lh	t3, 0(t3)
	slli	t5, t5, 1
	add	t4, a1, t4
	add	t4, t4, t5
	sh	t3, -32(t0)
	lh	t3, 0(t4)
	sltiu	t4, t2, 960
	addi	t2, t2, 64
	sh	t3, 0(t0)
	addi	t0, t0, 128
	vx_pred	t4, t1
	bnez	t4, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	srli	a1, a2, 2
	andi	t0, a2, 3
	csrr	t1, tmask
	slli	t2, t0, 2
	add	t2, a0, t2
.Lpcrel_hi0:
	auipc	t3, %pcrel_hi(_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE6cycles)
	addi	t3, t3, %pcrel_lo(.Lpcrel_hi0)
	mv	t4, a1
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
	add	t5, t3, t4
	lbu	t5, 0(t5)
	slli	t6, t5, 6
	add	t6, t2, t6
	flw	fa5, 0(t6)
	flw	fa4, 16(t6)
	flw	fa3, 32(t6)
	flw	fa2, 48(t6)
	csrr	t6, tmask
	mv	s0, t5
.LBB0_6:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slli	s1, s0, 3
	srli	s0, s0, 2
	andi	s1, s1, 24
	add	s0, s1, s0
	slli	s1, s0, 6
	add	s1, t2, s1
	flw	fa1, 0(s1)
	flw	fa0, 16(s1)
	flw	ft0, 32(s1)
	flw	ft1, 48(s1)
	fsw	fa5, 0(s1)
	fsw	fa4, 16(s1)
	fsw	fa3, 32(s1)
	fsw	fa2, 48(s1)
	xor	s1, s0, t5
	seqz	s1, s1
	vx_pred_n	s1, t6
	fmv.s	fa5, fa1
	fmv.s	fa4, fa0
	fmv.s	fa3, ft0
	fmv.s	fa2, ft1
	beqz	s1, .LBB0_6
# %bb.7:                                #   in Loop: Header=BB0_5 Depth=1
	sltiu	t5, t4, 2
	addi	t4, t4, 4
	xori	t5, t5, 1
	vx_pred_n	t5, t1
	beqz	t5, .LBB0_5
# %bb.8:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	slli	t1, a1, 6
	lui	t2, 1
	slli	t3, t0, 1
.Lpcrel_hi1:
	auipc	t0, %pcrel_hi(_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE5pairs)
	addi	t2, t2, 4
	addi	t4, t0, %pcrel_lo(.Lpcrel_hi1)
	add	t0, a3, t2
	add	t2, t4, t3
	addi	t3, t2, 56
	csrr	t4, tmask
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	lhu	t5, 0(t2)
	addi	t2, t2, 8
	xor	t6, t2, t3
	seqz	t6, t6
	andi	s0, t5, 63
	srli	t5, t5, 6
	or	s0, s0, t1
	add	t5, t5, t1
	slli	t5, t5, 3
	add	s1, a0, t5
	flw	fa5, 0(s1)
	slli	s0, s0, 3
	add	s2, a0, s0
	flw	fa4, 0(s2)
	fsw	fa5, 0(s2)
	add	s0, t0, s0
	add	t5, t0, t5
	fsw	fa4, 0(s1)
	flw	fa5, 0(t5)
	flw	fa4, 0(s0)
	fsw	fa5, 0(s0)
	fsw	fa4, 0(t5)
	vx_pred_n	t6, t4
	beqz	t6, .LBB0_9
# %bb.10:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	lui	a0, 1
	andi	a1, a1, 3
	#APP
	csrr	t0, tid
	#NO_APP
	#APP
	csrr	t1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	li	t2, -8
	slli	a1, a1, 10
	sub	t1, a3, t1
	srli	t3, t0, 1
	add	a0, t1, a0
	andi	t1, t0, 1
	slli	t3, t3, 8
	slli	t1, t1, 2
	add	a1, a1, t3
	or	a1, a1, t1
	add	a1, a1, a3
	addi	t3, a1, 512
	li	t4, 120
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	mv	a1, a0
	flw	fs8, -512(t3)
	flw	fs9, -504(t3)
	flw	fs10, 0(t3)
	flw	fs11, 8(t3)
	addi	t2, t2, 8
	addi	a0, a0, 128
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	addi	t3, t3, 16
	bltu	t2, t4, .LBB0_11
# %bb.12:
	andi	a0, a2, 7
	slli	a0, a0, 2
	add	a4, a4, a0
	slli	a0, a2, 5
	slli	t0, t0, 4
	andi	a0, a0, 384
	andi	a1, t0, -32
	add	a0, a3, a0
	add	a0, a0, a1
	li	a1, 3
	add	a0, a0, t1
	slli	t0, a2, 2
	slli	a1, a1, 11
	add	a0, a0, a1
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	add	a7, a7, t0
	add	a3, a7, a3
	addi	a0, a3, 1952
	csrr	a1, tmask
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a0)
	andi	a3, a2, 120
	slli	a3, a3, 2
	add	a3, a4, a3
	fsw	fa5, 0(a3)
	sltiu	a3, a2, 112
	addi	a2, a2, 16
	addi	a0, a0, 64
	vx_pred	a3, a1
	bnez	a3, .LBB0_13
# %bb.14:
	addi	sp, sp, 64
	ret
.Lfunc_end0:
	.size	transposed_dot, .Lfunc_end0-transposed_dot
                                        # -- End function
	.type	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE6cycles,@object # @_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE6cycles
	.section	.rodata._ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE6cycles,"a",@progbits
	.p2align	2, 0x0
_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE6cycles:
	.byte	1                               # 0x1
	.byte	3                               # 0x3
	.byte	5                               # 0x5
	.byte	7                               # 0x7
	.byte	11                              # 0xb
	.byte	15                              # 0xf
	.zero	26
	.word	6                               # 0x6
	.word	32                              # 0x20
	.size	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE6cycles, 40

	.type	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE5pairs,@object # @_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE5pairs
	.section	.rodata._ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE5pairs,"a",@progbits
	.p2align	2, 0x0
_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE5pairs:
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
	.size	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj128ELj4EEvPvjE5pairs, 60

	.globl	__vx_kentry_transposed_dot
	.type	__vx_kentry_transposed_dot,@function
.set __vx_kentry_transposed_dot, transposed_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym transposed_dot
