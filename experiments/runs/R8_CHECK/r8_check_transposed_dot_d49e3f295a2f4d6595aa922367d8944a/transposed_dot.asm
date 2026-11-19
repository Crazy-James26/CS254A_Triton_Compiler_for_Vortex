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
	lw	a1, 8(a0)
	lw	a4, 16(a0)
	lw	a0, 24(a0)
	sw	a5, 24(sp)
	sw	a1, 20(sp)
	sw	a4, 16(sp)
	sw	a0, 12(sp)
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
	csrr	a1, tmask
.Lpcrel_hi0:
	auipc	t0, %pcrel_hi(_ZZ14transposed_dotE6cycles)
	addi	t0, t0, %pcrel_lo(.Lpcrel_hi0)
	mv	t1, a2
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
	slli	t2, t1, 1
	add	t2, t0, t2
	lhu	t2, 0(t2)
	slli	t3, t2, 2
	add	t3, a0, t3
	lw	t4, 0(t3)
	csrr	t3, tmask
	mv	t5, t2
.LBB0_6:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slli	t6, t5, 1
	srli	s0, t5, 7
	srli	t5, t5, 4
	andi	s1, t6, 124
	andi	t5, t5, 4
	andi	t6, t6, 2
	add	s0, s1, s0
	or	t5, t5, t6
	slli	s0, s0, 3
	or	t6, s0, t5
	srli	t5, t6, 1
	slli	t6, t6, 1
	add	t6, a0, t6
	lw	s0, 0(t6)
	sw	t4, 0(t6)
	xor	t4, t5, t2
	seqz	t6, t4
	vx_pred_n	t6, t3
	mv	t4, s0
	beqz	t6, .LBB0_6
# %bb.7:                                #   in Loop: Header=BB0_5 Depth=1
	sltiu	t2, t1, 52
	addi	t1, t1, 16
	xori	t2, t2, 1
	vx_pred_n	t2, a1
	beqz	t2, .LBB0_5
# %bb.8:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	lui	a0, 1
	andi	a1, a2, 12
	#APP
	csrr	t0, tid
	#NO_APP
	#APP
	csrr	t1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	li	t2, -8
	slli	a1, a1, 8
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
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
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
	bltu	t2, t4, .LBB0_9
# %bb.10:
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
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a0)
	andi	a3, a2, 120
	slli	a3, a3, 2
	add	a3, a4, a3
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
	.type	_ZZ14transposed_dotE6cycles,@object # @_ZZ14transposed_dotE6cycles
	.section	.rodata._ZZ14transposed_dotE6cycles,"a",@progbits
	.p2align	2, 0x0
_ZZ14transposed_dotE6cycles:
	.half	2                               # 0x2
	.half	3                               # 0x3
	.half	6                               # 0x6
	.half	7                               # 0x7
	.half	10                              # 0xa
	.half	11                              # 0xb
	.half	14                              # 0xe
	.half	15                              # 0xf
	.half	18                              # 0x12
	.half	19                              # 0x13
	.half	22                              # 0x16
	.half	23                              # 0x17
	.half	26                              # 0x1a
	.half	27                              # 0x1b
	.half	30                              # 0x1e
	.half	31                              # 0x1f
	.half	34                              # 0x22
	.half	35                              # 0x23
	.half	38                              # 0x26
	.half	39                              # 0x27
	.half	42                              # 0x2a
	.half	43                              # 0x2b
	.half	46                              # 0x2e
	.half	47                              # 0x2f
	.half	50                              # 0x32
	.half	51                              # 0x33
	.half	54                              # 0x36
	.half	55                              # 0x37
	.half	58                              # 0x3a
	.half	59                              # 0x3b
	.half	62                              # 0x3e
	.half	63                              # 0x3f
	.half	74                              # 0x4a
	.half	75                              # 0x4b
	.half	78                              # 0x4e
	.half	79                              # 0x4f
	.half	86                              # 0x56
	.half	87                              # 0x57
	.half	90                              # 0x5a
	.half	91                              # 0x5b
	.half	94                              # 0x5e
	.half	95                              # 0x5f
	.half	102                             # 0x66
	.half	103                             # 0x67
	.half	106                             # 0x6a
	.half	107                             # 0x6b
	.half	110                             # 0x6e
	.half	111                             # 0x6f
	.half	118                             # 0x76
	.half	119                             # 0x77
	.half	122                             # 0x7a
	.half	123                             # 0x7b
	.half	126                             # 0x7e
	.half	127                             # 0x7f
	.half	170                             # 0xaa
	.half	171                             # 0xab
	.half	174                             # 0xae
	.half	175                             # 0xaf
	.half	182                             # 0xb6
	.half	183                             # 0xb7
	.half	190                             # 0xbe
	.half	191                             # 0xbf
	.half	222                             # 0xde
	.half	223                             # 0xdf
	.half	238                             # 0xee
	.half	239                             # 0xef
	.half	254                             # 0xfe
	.half	255                             # 0xff
	.zero	888
	.word	68                              # 0x44
	.word	512                             # 0x200
	.size	_ZZ14transposed_dotE6cycles, 1032

	.globl	__vx_kentry_transposed_dot
	.type	__vx_kentry_transposed_dot,@function
.set __vx_kentry_transposed_dot, transposed_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym transposed_dot
