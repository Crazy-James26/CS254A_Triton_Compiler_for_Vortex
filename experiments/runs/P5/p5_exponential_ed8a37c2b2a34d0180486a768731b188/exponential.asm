	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0                          # -- Begin function exponential
.LCPI0_0:
	.word	0x42b17218                      # float 88.7228394
.LCPI0_1:
	.word	0xc2cff1b5                      # float -103.972084
.LCPI0_2:
	.word	0x3fb8aa3b                      # float 1.44269502
.LCPI0_3:
	.word	0xbf317200                      # float -0.693145751
.LCPI0_4:
	.word	0xb5bfbe8e                      # float -1.42860677E-6
.LCPI0_5:
	.word	0x39500d01                      # float 1.98412701E-4
.LCPI0_6:
	.word	0x37d00d01                      # float 2.48015876E-5
.LCPI0_7:
	.word	0x3ab60b61                      # float 0.00138888892
.LCPI0_8:
	.word	0x3c088889                      # float 0.00833333377
.LCPI0_9:
	.word	0x3d2aaaab                      # float 0.0416666679
.LCPI0_10:
	.word	0x3e2aaaab                      # float 0.166666672
	.section	.text.exponential,"axR",@progbits
	.globl	exponential
	.p2align	2
	.type	exponential,@function
exponential:                            # @exponential
# %bb.0:
	addi	sp, sp, -48
	sw	a0, 12(sp)
	#APP
	csrr	a1, 3283
	#NO_APP
	#APP
	csrr	a2, 3289
	#NO_APP
	#APP
	csrr	t0, 3295
	#NO_APP
	sltiu	t1, a1, 32
	slli	a4, a1, 2
	vx_split_n	a5, t1
	slli	a3, a2, 2
	beqz	t1, .LBB0_5
# %bb.1:
	#APP
	csrr	t4, 3286
	#NO_APP
	lw	a6, 16(a0)
	add	a7, t0, a4
	csrr	t2, tmask
	slli	t3, t4, 5
	slli	t4, t4, 7
	add	t4, t4, a4
	fmv.w.x	fa5, zero
	mv	t5, a1
	j	.LBB0_3
.LBB0_2:                                # %join_stub31
                                        #   in Loop: Header=BB0_3 Depth=1
	vx_join	t6
	fsw	fa4, 0(a7)
	add	t5, t5, a2
	add	t4, t4, a3
	add	a7, a7, a3
	sltiu	t6, t5, 32
	xori	t6, t6, 1
	vx_pred_n	t6, t2
	bnez	t6, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	add	t6, t3, t5
	slt	s0, t6, a6
	vx_split_n	t6, s0
	fmv.s	fa4, fa5
	beqz	s0, .LBB0_2
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	lw	s0, 0(a0)
	add	s0, s0, t4
	flw	fa4, 0(s0)
	j	.LBB0_2
.LBB0_5:                                # %join_stub32
	vx_join	a5
	#APP
	csrr	a6, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	vx_split_n	a5, t1
	beqz	t1, .LBB0_26
# %bb.6:                                # %.preheader.preheader
	add	t0, a4, t0
	csrr	t1, tmask
.Lpcrel_hi0:
	auipc	t2, %pcrel_hi(.LCPI0_0)
	lui	t3, 522240
.Lpcrel_hi1:
	auipc	t4, %pcrel_hi(.LCPI0_1)
	fmv.w.x	fa5, zero
.Lpcrel_hi2:
	auipc	t5, %pcrel_hi(.LCPI0_2)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(t2)
	lui	t2, 782336
	fmv.w.x	fa3, t3
	lui	t3, 258048
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(t4)
.Lpcrel_hi3:
	auipc	t4, %pcrel_hi(.LCPI0_3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(t5)
.Lpcrel_hi4:
	auipc	t5, %pcrel_hi(.LCPI0_4)
	fmv.w.x	fa0, t2
.Lpcrel_hi5:
	auipc	t2, %pcrel_hi(.LCPI0_5)
	fmv.w.x	ft0, t3
.Lpcrel_hi6:
	auipc	t3, %pcrel_hi(.LCPI0_6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi3)(t4)
.Lpcrel_hi7:
	auipc	t4, %pcrel_hi(.LCPI0_7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi4)(t5)
.Lpcrel_hi8:
	auipc	t5, %pcrel_hi(.LCPI0_8)
	flw	ft3, %pcrel_lo(.Lpcrel_hi5)(t2)
.Lpcrel_hi9:
	auipc	t6, %pcrel_hi(.LCPI0_9)
	flw	ft4, %pcrel_lo(.Lpcrel_hi6)(t3)
.Lpcrel_hi10:
	auipc	s0, %pcrel_hi(.LCPI0_10)
	flw	ft5, %pcrel_lo(.Lpcrel_hi7)(t4)
	lui	t2, 260096
	flw	ft6, %pcrel_lo(.Lpcrel_hi8)(t5)
	lui	t4, 520192
	flw	ft7, %pcrel_lo(.Lpcrel_hi9)(t6)
	addi	t3, t0, 128
	flw	fa6, %pcrel_lo(.Lpcrel_hi10)(s0)
	fmv.w.x	fa7, t2
	fmv.w.x	ft8, t4
	lui	t4, 309248
	lui	t5, 210944
	fmv.w.x	ft9, t5
	mv	t5, a1
	j	.LBB0_13
.LBB0_7:                                #   in Loop: Header=BB0_13 Depth=1
	vx_join	s2
	fadd.s	ft11, ft11, fs0
	fcvt.w.s	s3, ft11, rtz
	fcvt.s.w	ft11, s3
	slti	s2, s3, 128
	fmadd.s	ft10, ft11, ft1, ft10
	xori	s4, s2, 1
	fmadd.s	ft10, ft11, ft2, ft10
	fmadd.s	ft11, ft10, ft4, ft3
	fmadd.s	ft11, ft10, ft11, ft5
	fmadd.s	ft11, ft10, ft11, ft6
	fmadd.s	ft11, ft10, ft11, ft7
	fmadd.s	ft11, ft10, ft11, fa6
	fmadd.s	ft11, ft10, ft11, ft0
	fmadd.s	ft11, ft10, ft11, fa7
	fmadd.s	ft10, ft10, ft11, fa7
	vx_split_n	s2, s4
	beqz	s4, .LBB0_18
# %bb.8:                                #   in Loop: Header=BB0_13 Depth=1
	fmul.s	ft10, ft10, ft8
	fadd.s	ft11, ft10, ft10
.LBB0_9:                                # %join_stub25
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s2
.LBB0_10:                               # %join_stub26
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s1
.LBB0_11:                               # %join_stub27
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s0
	fmv.s	ft10, ft11
.LBB0_12:                               # %join_stub29
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	t6
	fsw	ft10, 0(t3)
	add	t5, t5, a2
	add	t3, t3, a3
	sltiu	t6, t5, 32
	xori	t6, t6, 1
	vx_pred_n	t6, t1
	bnez	t6, .LBB0_22
.LBB0_13:                               # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	flw	ft10, -128(t3)
	feq.s	t6, ft10, ft10
	xori	s0, t6, 1
	vx_split	t6, s0
	bnez	s0, .LBB0_12
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=1
	flt.s	s1, fa4, ft10
	vx_split	s0, s1
	fmv.s	ft11, fa3
	bnez	s1, .LBB0_11
# %bb.15:                               #   in Loop: Header=BB0_13 Depth=1
	flt.s	s2, ft10, fa2
	vx_split	s1, s2
	fmv.s	ft11, fa5
	bnez	s2, .LBB0_10
# %bb.16:                               #   in Loop: Header=BB0_13 Depth=1
	fmul.s	ft11, ft10, fa1
	fle.s	s2, fa5, ft11
	xor	s2, s2, zero
	snez	s3, s2
	vx_split	s2, s3
	fmv.s	fs0, ft0
	bnez	s3, .LBB0_7
# %bb.17:                               #   in Loop: Header=BB0_13 Depth=1
	fmv.s	fs0, fa0
	j	.LBB0_7
.LBB0_18:                               #   in Loop: Header=BB0_13 Depth=1
	slti	s5, s3, -126
	slli	s4, s3, 23
	vx_split_n	s3, s5
	beqz	s5, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_13 Depth=1
	add	s4, s4, t4
	fmv.w.x	ft11, s4
	fmul.s	ft10, ft10, ft11
	fmul.s	ft11, ft10, ft9
	j	.LBB0_21
.LBB0_20:                               #   in Loop: Header=BB0_13 Depth=1
	add	s4, s4, t2
	fmv.w.x	ft11, s4
	fmul.s	ft11, ft10, ft11
.LBB0_21:                               # %join_stub
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s3
	j	.LBB0_9
.LBB0_22:
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	#APP
	csrr	t1, 3286
	#NO_APP
	addi	a6, t0, 128
	lw	a7, 16(a0)
	slli	t0, t1, 5
	slli	t1, t1, 7
	add	a4, t1, a4
	csrr	t1, tmask
	j	.LBB0_24
.LBB0_23:                               # %join_stub28
                                        #   in Loop: Header=BB0_24 Depth=1
	vx_join	t2
	add	a1, a1, a2
	add	a4, a4, a3
	add	a6, a6, a3
	sltiu	t2, a1, 32
	xori	t2, t2, 1
	vx_pred_n	t2, t1
	bnez	t2, .LBB0_27
.LBB0_24:                               # =>This Inner Loop Header: Depth=1
	add	t2, t0, a1
	slt	t3, t2, a7
	vx_split_n	t2, t3
	beqz	t3, .LBB0_23
# %bb.25:                               #   in Loop: Header=BB0_24 Depth=1
	lw	t3, 8(a0)
	flw	fa5, 0(a6)
	add	t3, t3, a4
	fsw	fa5, 0(t3)
	j	.LBB0_23
.LBB0_26:
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
.LBB0_27:                               # %join_stub30
	vx_join	a5
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	exponential, .Lfunc_end0-exponential
                                        # -- End function
	.globl	__vx_kentry_exponential
	.type	__vx_kentry_exponential,@function
.set __vx_kentry_exponential, exponential
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym exponential
