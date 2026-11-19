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
	lw	t0, 8(a0)
	lw	a4, 16(a0)
	lw	a0, 24(a0)
	sw	a5, 24(sp)
	sw	t0, 20(sp)
	sw	a4, 16(sp)
	sw	a0, 12(sp)
	#APP
	csrr	a2, 3283
	#NO_APP
	#APP
	csrr	a3, 3295
	#NO_APP
	slli	a1, a2, 1
	add	t1, a1, a3
	addi	a0, t1, 64
	csrr	a6, tmask
	mv	a7, a2
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	andi	t2, a7, 1920
	andi	t3, a7, 127
	addi	t4, a7, 16
	slli	t2, t2, 1
	slli	t3, t3, 1
	add	t2, a5, t2
	add	t2, t2, t3
	andi	t3, t4, 1920
	andi	t4, t4, 127
	slli	t3, t3, 1
	slli	t4, t4, 1
	lh	t2, 0(t2)
	add	t3, a5, t3
	add	t3, t3, t4
	addi	t4, a7, 32
	sh	t2, -64(a0)
	andi	t2, t4, 1920
	andi	t4, t4, 127
	slli	t2, t2, 1
	slli	t4, t4, 1
	lh	t3, 0(t3)
	add	t2, a5, t2
	add	t2, t2, t4
	addi	t4, a7, 48
	sh	t3, -32(a0)
	andi	t3, t4, 1920
	andi	t4, t4, 127
	slli	t3, t3, 1
	lh	t2, 0(t2)
	slli	t4, t4, 1
	add	t3, a5, t3
	add	t3, t3, t4
	sh	t2, 0(a0)
	lh	t2, 0(t3)
	sltiu	t3, a7, 1984
	addi	a7, a7, 64
	sh	t2, 32(a0)
	addi	a0, a0, 128
	vx_pred	t3, a6
	bnez	t3, .LBB0_1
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
	add	t1, t1, a7
	csrr	t2, tmask
	mv	t3, a2
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	andi	t4, t3, 896
	andi	t5, t3, 127
	addi	t6, t3, 16
	slli	t4, t4, 1
	slli	t5, t5, 1
	add	t4, t0, t4
	add	t4, t4, t5
	andi	t5, t6, 896
	andi	t6, t6, 127
	slli	t5, t5, 1
	slli	t6, t6, 1
	lh	t4, 0(t4)
	add	t5, t0, t5
	add	t5, t5, t6
	addi	t6, t3, 32
	sh	t4, -96(t1)
	andi	t4, t6, 896
	andi	t6, t6, 127
	slli	t4, t4, 1
	slli	t6, t6, 1
	lh	t5, 0(t5)
	add	t4, t0, t4
	add	t4, t4, t6
	addi	t6, t3, 48
	sh	t5, -64(t1)
	andi	t5, t6, 896
	andi	t6, t6, 127
	slli	t5, t5, 1
	lh	t4, 0(t4)
	slli	t6, t6, 1
	add	t5, t0, t5
	add	t5, t5, t6
	sh	t4, -32(t1)
	lh	t4, 0(t5)
	sltiu	t5, t3, 960
	addi	t3, t3, 64
	sh	t4, 0(t1)
	addi	t1, t1, 128
	vx_pred	t5, t2
	bnez	t5, .LBB0_3
# %bb.4:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	li	t0, 3
	sltiu	t3, a2, 2
	slli	t0, t0, 11
	vx_split_n	t1, t3
.Lpcrel_hi0:
	auipc	t2, %pcrel_hi(_ZZ14transposed_dotE6cycles)
	addi	t2, t2, %pcrel_lo(.Lpcrel_hi0)
	beqz	t3, .LBB0_6
# %bb.5:
	add	t3, t2, a1
	lhu	t3, 0(t3)
	slli	t4, t3, 1
	srli	t5, t3, 7
	andi	t6, t4, 124
	or	t5, t6, t5
	srli	t6, t3, 4
	slli	t3, t3, 2
	andi	t6, t6, 4
	andi	t4, t4, 2
	add	t3, a0, t3
	or	t4, t6, t4
	slli	t5, t5, 3
	or	t4, t5, t4
	slli	t4, t4, 1
	add	t4, a0, t4
	flw	fa5, 0(t3)
	flw	fa4, 0(t4)
	fsw	fa5, 0(t4)
	fsw	fa4, 0(t3)
.LBB0_6:                                # %join_stub77
	add	t0, a3, t0
	vx_join	t1
	sltiu	t3, a2, 6
	vx_split_n	t1, t3
	beqz	t3, .LBB0_8
# %bb.7:
	add	t3, a1, t2
	lhu	t3, 4(t3)
	slli	t4, t3, 1
	srli	t5, t3, 7
	srli	t6, t3, 4
	srli	s0, t3, 1
	andi	s1, t4, 124
	andi	t6, t6, 4
	andi	s0, s0, 4
	or	t5, s1, t5
	srli	s1, s1, 5
	slli	t5, t5, 3
	or	t5, t5, t6
	andi	t6, t5, 124
	or	s1, t6, s1
	slli	s1, s1, 3
	or	s0, s1, s0
	srli	s1, t3, 6
	slli	t3, t3, 2
	andi	t4, t4, 2
	andi	s1, s1, 4
	add	t3, a0, t3
	or	s1, s1, t4
	or	t5, t5, t4
	srli	t6, t6, 5
	slli	t5, t5, 1
	add	t5, a0, t5
	or	t4, s0, t4
	andi	s0, s0, 124
	or	t6, s0, t6
	slli	t4, t4, 1
	slli	t6, t6, 3
	add	t4, a0, t4
	or	t6, t6, s1
	slli	t6, t6, 1
	add	t6, a0, t6
	flw	fa5, 0(t3)
	flw	fa4, 0(t5)
	flw	fa3, 0(t4)
	flw	fa2, 0(t6)
	fsw	fa5, 0(t5)
	fsw	fa4, 0(t4)
	fsw	fa3, 0(t6)
	fsw	fa2, 0(t3)
.LBB0_8:                                # %join_stub
	vx_join	t1
	addi	t1, a2, -16
	add	a1, a1, t2
	addi	a1, a1, 16
	csrr	t2, tmask
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	lhu	t3, 0(a1)
	addi	t1, t1, 16
	addi	a1, a1, 32
	slli	t4, t3, 1
	srli	t5, t3, 7
	srli	t6, t3, 4
	srli	s0, t3, 1
	srli	s1, t3, 6
	srli	s2, t3, 3
	srli	s3, t3, 5
	andi	s4, t4, 124
	andi	t6, t6, 4
	andi	s0, s0, 4
	andi	s1, s1, 4
	andi	s2, s2, 4
	andi	s3, s3, 4
	or	t5, s4, t5
	srli	s4, s4, 5
	slli	s5, t5, 3
	srli	t5, t5, 1
	or	t6, s5, t6
	andi	t5, t5, 4
	andi	s5, t6, 124
	or	s4, s5, s4
	srli	s5, s5, 5
	slli	s4, s4, 3
	or	s0, s4, s0
	andi	s4, s0, 124
	or	s5, s4, s5
	srli	s4, s4, 5
	slli	s5, s5, 3
	or	s1, s5, s1
	andi	s5, s1, 124
	or	s4, s5, s4
	srli	s5, s5, 5
	slli	s4, s4, 3
	or	s2, s4, s2
	andi	s4, s2, 124
	or	s5, s4, s5
	srli	s4, s4, 5
	slli	s5, s5, 3
	or	t5, s5, t5
	andi	s5, t5, 124
	or	s4, s5, s4
	slli	s4, s4, 3
	or	s3, s4, s3
	srli	s4, t3, 2
	andi	t4, t4, 2
	andi	s4, s4, 4
	or	s4, s4, t4
	or	t6, t6, t4
	or	s0, s0, t4
	or	s1, s1, t4
	or	s2, s2, t4
	or	t5, t5, t4
	srli	s5, s5, 5
	or	t4, s3, t4
	andi	s3, s3, 124
	or	s3, s3, s5
	sltiu	s5, t1, 44
	slli	t3, t3, 2
	add	t3, a0, t3
	slli	t6, t6, 1
	add	t6, a0, t6
	slli	s0, s0, 1
	add	s0, a0, s0
	slli	s1, s1, 1
	add	s1, a0, s1
	flw	fa5, 0(t3)
	flw	fa4, 0(t6)
	flw	fa3, 0(s0)
	flw	fa2, 0(s1)
	slli	s2, s2, 1
	add	s2, a0, s2
	slli	t5, t5, 1
	add	t5, a0, t5
	slli	t4, t4, 1
	slli	s3, s3, 3
	add	t4, a0, t4
	or	s3, s3, s4
	slli	s3, s3, 1
	add	s3, a0, s3
	flw	fa1, 0(s2)
	flw	fa0, 0(t5)
	flw	ft0, 0(t4)
	flw	ft1, 0(s3)
	fsw	fa5, 0(t6)
	fsw	fa4, 0(s0)
	fsw	fa3, 0(s1)
	fsw	fa2, 0(s2)
	fsw	fa1, 0(t5)
	fsw	fa0, 0(t4)
	fsw	ft0, 0(s3)
	fsw	ft1, 0(t3)
	vx_pred	s5, t2
	bnez	s5, .LBB0_9
# %bb.10:
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	lui	a0, 1
	andi	a1, a2, 12
	#APP
	csrr	t2, tid
	#NO_APP
	#APP
	csrr	t1, ng
	#NO_APP
	fmv.w.x	ft0, zero
	li	t3, -8
	slli	a1, a1, 8
	sub	t1, a3, t1
	srli	t4, t2, 1
	add	a0, t1, a0
	andi	t1, t2, 1
	slli	t4, t4, 8
	slli	t1, t1, 2
	add	a1, a1, t4
	or	a1, a1, t1
	add	a1, a1, a3
	addi	t4, a1, 512
	li	t5, 120
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	mv	a1, a0
	flw	fs8, -512(t4)
	flw	fs9, -504(t4)
	flw	fs10, 0(t4)
	flw	fs11, 8(t4)
	addi	t3, t3, 8
	addi	a0, a0, 128
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	addi	t4, t4, 16
	bltu	t3, t5, .LBB0_11
# %bb.12:
	slli	a0, a2, 5
	slli	t2, t2, 4
	andi	a0, a0, 384
	add	a0, t0, a0
	andi	a1, a2, 7
	slli	a1, a1, 2
	add	a4, a4, a1
	slli	a1, a2, 2
	andi	t0, t2, -32
	add	a0, a0, t0
	add	a0, a0, t1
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
	add	a1, a7, a1
	add	a1, a1, a3
	addi	a0, a1, 1952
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
	.type	_ZZ14transposed_dotE6cycles,@object # @_ZZ14transposed_dotE6cycles
	.section	.rodata._ZZ14transposed_dotE6cycles,"a",@progbits
	.p2align	2, 0x0
_ZZ14transposed_dotE6cycles:
	.half	170                             # 0xaa
	.half	171                             # 0xab
	.half	34                              # 0x22
	.half	35                              # 0x23
	.half	102                             # 0x66
	.half	103                             # 0x67
	.half	238                             # 0xee
	.half	239                             # 0xef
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
	.half	174                             # 0xae
	.half	175                             # 0xaf
	.half	182                             # 0xb6
	.half	183                             # 0xb7
	.half	190                             # 0xbe
	.half	191                             # 0xbf
	.half	222                             # 0xde
	.half	223                             # 0xdf
	.half	254                             # 0xfe
	.half	255                             # 0xff
	.zero	888
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	2                               # 0x2
	.half	2                               # 0x2
	.half	8                               # 0x8
	.half	8                               # 0x8
	.half	8                               # 0x8
	.half	8                               # 0x8
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	2                               # 0x2
	.half	0                               # 0x0
	.half	6                               # 0x6
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	60                              # 0x3c
	.word	68                              # 0x44
	.word	512                             # 0x200
	.size	_ZZ14transposed_dotE6cycles, 1068

	.globl	__vx_kentry_transposed_dot
	.type	__vx_kentry_transposed_dot,@function
.set __vx_kentry_transposed_dot, transposed_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym transposed_dot
