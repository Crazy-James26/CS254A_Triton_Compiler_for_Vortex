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
	lw	a1, 0(a0)
	lw	a7, 8(a0)
	lw	a3, 16(a0)
	lw	a0, 24(a0)
	sw	a1, 24(sp)
	sw	a7, 20(sp)
	sw	a3, 16(sp)
	sw	a0, 12(sp)
	#APP
	csrr	a2, 3283
	#NO_APP
	#APP
	csrr	a0, 3295
	#NO_APP
	addi	t0, a2, 16
	slli	a6, a2, 1
	add	a1, a1, a6
	add	t1, a6, a0
	addi	a4, a1, 32
	addi	a5, t1, 64
	csrr	t2, tmask
	mv	t3, a2
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	andi	t4, t3, 480
	slli	t4, t4, 1
	add	t4, a1, t4
	lh	t4, 0(t4)
	sh	t4, -64(a5)
	addi	t4, t3, 16
	andi	t4, t4, 480
	slli	t4, t4, 1
	add	t4, a4, t4
	lh	t4, 0(t4)
	sh	t4, -32(a5)
	addi	t4, t3, 32
	andi	t4, t4, 480
	slli	t4, t4, 1
	add	t4, a1, t4
	lh	t4, 0(t4)
	sh	t4, 0(a5)
	addi	t4, t3, 48
	andi	t4, t4, 480
	slli	t4, t4, 1
	add	t4, a4, t4
	lh	t4, 0(t4)
	sh	t4, 32(a5)
	sltiu	t4, t3, 448
	addi	t3, t3, 64
	addi	a5, a5, 128
	vx_pred	t4, t2
	bnez	t4, .LBB0_1
# %bb.2:
	#APP
	csrr	a4, 3280
	#NO_APP
	#APP
	csrr	a5, 3282
	#NO_APP
	addi	a1, a0, 1024
	add	t2, a7, a6
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	slli	t0, t0, 1
	add	a7, a7, t0
	addi	t0, t1, 1120
	csrr	t1, tmask
	mv	t3, a2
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
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	addi	a7, a2, -16
.Lpcrel_hi0:
	auipc	t0, %pcrel_hi(_ZZ14transposed_dotE6cycles)
	addi	t0, t0, %pcrel_lo(.Lpcrel_hi0)
	add	a6, t0, a6
	csrr	t0, tmask
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	lhu	t1, 0(a6)
	addi	a7, a7, 16
	slli	t2, t1, 1
	srli	t3, t1, 5
	andi	t4, t2, 28
	or	t3, t4, t3
	srli	t4, t1, 2
	slli	t1, t1, 2
	andi	t4, t4, 4
	andi	t2, t2, 2
	add	t1, a1, t1
	or	t2, t4, t2
	slli	t3, t3, 3
	or	t2, t3, t2
	slli	t2, t2, 1
	add	t2, a1, t2
	flw	fa5, 0(t1)
	flw	fa4, 0(t2)
	addi	a6, a6, 32
	sltiu	t3, a7, 40
	fsw	fa5, 0(t2)
	fsw	fa4, 0(t1)
	vx_pred	t3, t0
	bnez	t3, .LBB0_5
# %bb.6:
	#APP
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	slli	a7, a2, 5
	fmv.w.x	ft0, zero
	addi	a6, a0, 1536
	andi	t0, a2, 7
	andi	t1, a7, 384
	#APP
	csrr	t2, tid
	#NO_APP
	#APP
	csrr	t3, ng
	#NO_APP
	slli	a7, t0, 2
	slli	t4, t1, 1
	add	t0, a6, t1
	add	s4, a0, t4
	addi	s5, s4, 16
	addi	s3, s4, 32
	addi	t4, s4, 48
	slli	t5, t2, 1
	slli	t6, t2, 4
	sub	a1, a1, t3
	sub	t1, a0, t3
	andi	t2, t2, 1
	andi	t5, t5, 2
	andi	t3, t6, -32
	addi	a0, t1, 1152
	or	s0, t3, t5
	slli	t5, t5, 1
	slli	t6, t3, 1
	slli	s2, s0, 1
	add	s0, s4, t5
	add	s6, s5, t5
	add	s7, s3, t5
	add	s8, s0, t6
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
	add	s6, s6, t6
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
	add	s7, s7, t6
	add	s4, s3, s0
	add	s5, s3, s1
	add	s3, s3, s2
	mv	a1, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s7)
	flw	fs9, 0(s4)
	flw	fs10, 0(s5)
	flw	fs11, 0(s3)
	addi	a1, t1, 1280
	add	t5, t4, t5
	add	t5, t5, t6
	add	s0, t4, s0
	add	s1, t4, s1
	add	t4, t4, s2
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
	.insn r 11, 4, 0, zero, a4, a5
	#NO_APP
	add	a3, a3, a7
	slli	a0, a2, 2
	add	a6, a6, a0
	csrr	a0, tmask
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a6)
	andi	a1, a2, 120
	slli	a1, a1, 2
	add	a1, a3, a1
	fsw	fa5, 0(a1)
	sltiu	a1, a2, 112
	addi	a2, a2, 16
	addi	a6, a6, 64
	vx_pred	a1, a0
	bnez	a1, .LBB0_7
# %bb.8:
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
	.half	4                               # 0x4
	.half	5                               # 0x5
	.half	6                               # 0x6
	.half	7                               # 0x7
	.half	8                               # 0x8
	.half	9                               # 0x9
	.half	10                              # 0xa
	.half	11                              # 0xb
	.half	12                              # 0xc
	.half	13                              # 0xd
	.half	14                              # 0xe
	.half	15                              # 0xf
	.half	20                              # 0x14
	.half	21                              # 0x15
	.half	22                              # 0x16
	.half	23                              # 0x17
	.half	24                              # 0x18
	.half	25                              # 0x19
	.half	26                              # 0x1a
	.half	27                              # 0x1b
	.half	28                              # 0x1c
	.half	29                              # 0x1d
	.half	30                              # 0x1e
	.half	31                              # 0x1f
	.half	38                              # 0x26
	.half	39                              # 0x27
	.half	40                              # 0x28
	.half	41                              # 0x29
	.half	42                              # 0x2a
	.half	43                              # 0x2b
	.half	44                              # 0x2c
	.half	45                              # 0x2d
	.half	46                              # 0x2e
	.half	47                              # 0x2f
	.half	56                              # 0x38
	.half	57                              # 0x39
	.half	58                              # 0x3a
	.half	59                              # 0x3b
	.half	60                              # 0x3c
	.half	61                              # 0x3d
	.half	62                              # 0x3e
	.half	63                              # 0x3f
	.half	74                              # 0x4a
	.half	75                              # 0x4b
	.half	76                              # 0x4c
	.half	77                              # 0x4d
	.half	78                              # 0x4e
	.half	79                              # 0x4f
	.half	92                              # 0x5c
	.half	93                              # 0x5d
	.half	94                              # 0x5e
	.half	95                              # 0x5f
	.half	110                             # 0x6e
	.half	111                             # 0x6f
	.zero	144
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	56                              # 0x38
	.half	56                              # 0x38
	.half	56                              # 0x38
	.half	56                              # 0x38
	.half	56                              # 0x38
	.half	56                              # 0x38
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	56                              # 0x38
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	0                               # 0x0
	.half	0                               # 0x0
	.word	56                              # 0x38
	.word	128                             # 0x80
	.size	_ZZ14transposed_dotE6cycles, 300

	.globl	__vx_kentry_transposed_dot
	.type	__vx_kentry_transposed_dot,@function
.set __vx_kentry_transposed_dot, transposed_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym transposed_dot
