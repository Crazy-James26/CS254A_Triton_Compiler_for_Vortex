	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.transposed_dot,"axR",@progbits
	.globl	transposed_dot                  # -- Begin function transposed_dot
	.p2align	2
	.type	transposed_dot,@function
transposed_dot:                         # @transposed_dot
# %bb.0:
	addi	sp, sp, -80
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	a0, 32(sp)
	lw	a2, 0(a0)
	lw	a3, 8(a0)
	lw	a1, 16(a0)
	lw	a0, 24(a0)
	sw	a2, 28(sp)
	sw	a3, 24(sp)
	sw	a1, 20(sp)
	sw	a0, 16(sp)
	#APP
	csrr	a6, 3283
	#NO_APP
	#APP
	csrr	s3, 3295
	#NO_APP
	addi	t2, a6, 16
	addi	a0, a6, 32
	addi	a4, a6, 48
	slli	t3, a6, 1
	add	a2, a2, t3
	add	a5, t3, s3
	addi	t0, a2, 32
	addi	t1, a2, 64
	addi	t4, a2, 96
	addi	t5, a5, 64
	csrr	t6, tmask
	mv	s0, a6
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	andi	s1, s0, 960
	slli	s1, s1, 1
	add	s1, a2, s1
	lh	s1, 0(s1)
	sh	s1, -64(t5)
	addi	s1, s0, 16
	andi	s1, s1, 960
	slli	s1, s1, 1
	add	s1, t0, s1
	lh	s1, 0(s1)
	sh	s1, -32(t5)
	addi	s1, s0, 32
	andi	s1, s1, 960
	slli	s1, s1, 1
	add	s1, t1, s1
	lh	s1, 0(s1)
	sh	s1, 0(t5)
	addi	s1, s0, 48
	andi	s1, s1, 960
	slli	s1, s1, 1
	add	s1, t4, s1
	lh	s1, 0(s1)
	sh	s1, 32(t5)
	sltiu	s1, s0, 960
	addi	s0, s0, 64
	addi	t5, t5, 128
	vx_pred	s1, t6
	bnez	s1, .LBB0_1
# %bb.2:
	lui	t4, 1
	#APP
	csrr	t0, 3280
	#NO_APP
	#APP
	csrr	t1, 3282
	#NO_APP
	addi	a2, s3, 2047
	add	t3, a3, t3
	slli	t2, t2, 1
	slli	t5, a0, 1
	addi	a7, t4, -1952
	addi	a0, a2, 1
	add	t2, a3, t2
	add	t4, a3, t5
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	slli	a4, a4, 1
	add	a3, a3, a4
	sw	a7, 12(sp)                      # 4-byte Folded Spill
	add	a5, a5, a7
	csrr	a4, tmask
	mv	t5, a6
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	andi	a7, t5, 448
	slli	a7, a7, 1
	add	a7, t3, a7
	lh	a7, 0(a7)
	sh	a7, -96(a5)
	addi	a7, t5, 16
	andi	a7, a7, 448
	slli	a7, a7, 1
	add	a7, t2, a7
	lh	a7, 0(a7)
	sh	a7, -64(a5)
	addi	a7, t5, 32
	andi	a7, a7, 448
	slli	a7, a7, 1
	add	a7, t4, a7
	lh	a7, 0(a7)
	sh	a7, -32(a5)
	addi	a7, t5, 48
	andi	a7, a7, 448
	slli	a7, a7, 1
	add	a7, a3, a7
	lh	a7, 0(a7)
	sh	a7, 0(a5)
	sltiu	a7, t5, 448
	addi	t5, t5, 64
	addi	a5, a5, 128
	vx_pred	a7, a4
	bnez	a7, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	srli	a3, a6, 2
.Lpcrel_hi0:
	auipc	a4, %pcrel_hi(_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj64ELj4EEvPvjE6cycles)
	addi	a4, a4, %pcrel_lo(.Lpcrel_hi0)
	add	a4, a4, a3
	lbu	a5, 0(a4)
	andi	a4, a6, 3
	slli	t2, a4, 2
	add	t2, a0, t2
	slli	t3, a5, 6
	add	t3, t2, t3
	flw	fa5, 0(t3)
	flw	fa4, 16(t3)
	flw	fa3, 32(t3)
	flw	fa2, 48(t3)
	csrr	t3, tmask
	mv	t4, a5
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	slli	t5, t4, 3
	srli	t4, t4, 1
	andi	t5, t5, 8
	add	t4, t5, t4
	slli	t5, t4, 6
	add	t5, t2, t5
	flw	fa1, 0(t5)
	flw	fa0, 16(t5)
	flw	ft0, 32(t5)
	flw	ft1, 48(t5)
	fsw	fa5, 0(t5)
	fsw	fa4, 16(t5)
	fsw	fa3, 32(t5)
	fsw	fa2, 48(t5)
	xor	t5, t4, a5
	seqz	t5, t5
	vx_pred_n	t5, t3
	fmv.s	fa5, fa1
	fmv.s	fa4, fa0
	fmv.s	fa3, ft0
	fmv.s	fa2, ft1
	beqz	t5, .LBB0_5
# %bb.6:
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	sltiu	t2, a6, 8
	vx_split_n	a5, t2
	beqz	t2, .LBB0_9
# %bb.7:
	slli	a3, a3, 6
	addi	t2, a2, 5
	slli	a4, a4, 1
.Lpcrel_hi1:
	auipc	t3, %pcrel_hi(_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj64ELj4EEvPvjE5pairs)
	addi	t3, t3, %pcrel_lo(.Lpcrel_hi1)
	add	a4, t3, a4
	addi	t3, a4, 56
	csrr	t4, tmask
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	lhu	t5, 0(a4)
	addi	a4, a4, 8
	xor	t6, a4, t3
	seqz	t6, t6
	andi	s0, t5, 63
	srli	t5, t5, 6
	or	s0, s0, a3
	add	t5, t5, a3
	slli	t5, t5, 3
	add	s1, a0, t5
	flw	fa5, 0(s1)
	slli	s0, s0, 3
	add	s2, a0, s0
	flw	fa4, 0(s2)
	fsw	fa5, 0(s2)
	add	s0, t2, s0
	add	t5, t2, t5
	fsw	fa4, 0(s1)
	flw	fa5, 0(t5)
	flw	fa4, 0(s0)
	fsw	fa5, 0(s0)
	fsw	fa4, 0(t5)
	vx_pred_n	t6, t4
	beqz	t6, .LBB0_8
.LBB0_9:                                # %join_stub
	addi	a2, a2, 1025
	vx_join	a5
	#APP
	.insn r 11, 4, 0, zero, t0, t1
	#NO_APP
	slli	a3, a6, 7
	fmv.w.x	ft0, zero
	slli	a4, a6, 5
	andi	a5, a6, 7
	slli	a7, a6, 2
	sw	a7, 8(sp)                       # 4-byte Folded Spill
	#APP
	csrr	s0, tid
	#NO_APP
	#APP
	csrr	t6, ng
	#NO_APP
	andi	a3, a3, 1536
	andi	t5, a4, 384
	slli	a5, a5, 2
	add	a3, s3, a3
	add	t5, a2, t5
	add	t3, a1, a5
	addi	t2, a3, 16
	addi	s11, a3, 32
	addi	s10, a3, 48
	mv	t4, t0
	addi	t0, a3, 64
	addi	s8, a3, 80
	addi	s6, a3, 96
	addi	s2, a3, 112
	slli	a2, s0, 1
	srli	a4, s0, 1
	sub	a1, a0, t6
	sub	a0, s3, t6
	andi	t6, s0, 1
	slli	s1, s0, 4
	andi	a2, a2, 2
	slli	a4, a4, 6
	addi	s0, a0, 2047
	andi	s1, s1, -32
	or	a0, a4, a2
	slli	ra, a2, 1
	slli	s7, a4, 1
	addi	a5, s0, 129
	addi	a4, s0, 257
	addi	a7, s0, 385
	slli	a0, a0, 1
	add	a2, a3, ra
	add	a2, a2, s7
	sw	s3, 4(sp)                       # 4-byte Folded Spill
	addi	s3, a0, 8
	addi	s4, a0, 256
	addi	s5, a0, 264
	flw	fs8, 0(a2)
	add	a0, a3, s3
	flw	fs9, 0(a0)
	add	a0, a3, s4
	add	a3, a3, s5
	flw	fs10, 0(a0)
	flw	fs11, 0(a3)
	addi	a2, s0, 513
	add	a0, t2, ra
	add	a3, a0, s7
	addi	a0, s0, 641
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
	flw	fs8, 0(a3)
	add	a1, t2, s3
	flw	fs9, 0(a1)
	add	a1, t2, s4
	add	t2, t2, s5
	flw	fs10, 0(a1)
	flw	fs11, 0(t2)
	add	a1, s11, ra
	add	a3, s10, ra
	add	t2, a1, s7
	add	s9, t0, ra
	mv	a1, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t2)
	add	a1, s11, s3
	flw	fs9, 0(a1)
	add	a1, s11, s4
	flw	fs10, 0(a1)
	add	t2, s8, ra
	add	s11, s11, s5
	flw	fs11, 0(s11)
	add	s11, s6, ra
	add	a5, s2, ra
	add	a3, a3, s7
	add	ra, s9, s7
	add	s9, s10, s3
	mv	a1, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a3)
	add	a1, s10, s4
	add	s10, s10, s5
	flw	fs9, 0(s9)
	flw	fs10, 0(a1)
	flw	fs11, 0(s10)
	add	a4, t2, s7
	add	a3, t0, s3
	add	t2, t0, s4
	add	t0, t0, s5
	mv	a1, a7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(ra)
	flw	fs9, 0(a3)
	flw	fs10, 0(t2)
	flw	fs11, 0(t0)
	add	s11, s11, s7
	add	a3, s8, s3
	add	a7, s8, s4
	add	s8, s8, s5
	mv	a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	flw	fs9, 0(a3)
	flw	fs10, 0(a7)
	flw	fs11, 0(s8)
	add	a5, a5, s7
	add	a2, s6, s3
	add	a3, s6, s4
	add	s6, s6, s5
	mv	a1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s11)
	flw	fs9, 0(a2)
	flw	fs10, 0(a3)
	flw	fs11, 0(s6)
	addi	a1, s0, 769
	add	s3, s2, s3
	add	s4, s2, s4
	add	s2, s2, s5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a5)
	flw	fs9, 0(s3)
	flw	fs10, 0(s4)
	flw	fs11, 0(s2)
	slli	t6, t6, 2
	addi	a1, s0, 897
	add	t5, t5, s1
	add	t5, t5, t6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	fsw	ft0, 0(t5)
	fsw	ft2, 8(t5)
	fsw	ft4, 16(t5)
	fsw	ft6, 24(t5)
	fsw	ft1, 64(t5)
	fsw	ft3, 72(t5)
	fsw	ft5, 80(t5)
	fsw	ft7, 88(t5)
	#APP
	.insn r 11, 4, 0, zero, t4, t1
	#NO_APP
	lw	t4, 12(sp)                      # 4-byte Folded Reload
	lw	a0, 8(sp)                       # 4-byte Folded Reload
	add	t4, t4, a0
	lw	a0, 4(sp)                       # 4-byte Folded Reload
	add	t4, t4, a0
	addi	a0, t4, 928
	csrr	a1, tmask
.LBB0_10:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a0)
	andi	a2, a6, 120
	slli	a2, a2, 2
	add	a2, t3, a2
	fsw	fa5, 0(a2)
	sltiu	a2, a6, 112
	addi	a6, a6, 16
	addi	a0, a0, 64
	vx_pred	a2, a1
	bnez	a2, .LBB0_10
# %bb.11:
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.Lfunc_end0:
	.size	transposed_dot, .Lfunc_end0-transposed_dot
                                        # -- End function
	.type	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj64ELj4EEvPvjE6cycles,@object # @_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj64ELj4EEvPvjE6cycles
	.section	.rodata._ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj64ELj4EEvPvjE6cycles,"a",@progbits
	.p2align	2, 0x0
_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj64ELj4EEvPvjE6cycles:
	.byte	1                               # 0x1
	.byte	3                               # 0x3
	.byte	5                               # 0x5
	.byte	7                               # 0x7
	.zero	28
	.word	4                               # 0x4
	.word	16                              # 0x10
	.size	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj64ELj4EEvPvjE6cycles, 40

	.type	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj64ELj4EEvPvjE5pairs,@object # @_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj64ELj4EEvPvjE5pairs
	.section	.rodata._ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj64ELj4EEvPvjE5pairs,"a",@progbits
	.p2align	2, 0x0
_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj64ELj4EEvPvjE5pairs:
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
	.size	_ZZL13vortex_pack_bIN6vortex6tensor13wgmma_contextILj4ENS1_4fp16ENS1_4fp32ELb0ELj8EEELj64ELj4EEvPvjE5pairs, 60

	.globl	__vx_kentry_transposed_dot
	.type	__vx_kentry_transposed_dot,@function
.set __vx_kentry_transposed_dot, transposed_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym transposed_dot
