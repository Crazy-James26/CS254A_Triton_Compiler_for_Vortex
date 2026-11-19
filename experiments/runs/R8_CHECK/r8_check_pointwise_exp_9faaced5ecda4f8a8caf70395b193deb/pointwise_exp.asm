	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0                          # -- Begin function pointwise_exp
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
	.section	.text.pointwise_exp,"axR",@progbits
	.globl	pointwise_exp
	.p2align	2
	.type	pointwise_exp,@function
pointwise_exp:                          # @pointwise_exp
# %bb.0:
	addi	sp, sp, -48
	lw	a7, 0(a0)
	lw	a3, 8(a0)
	lw	a1, 16(a0)
	sw	a0, 24(sp)
	sw	a7, 20(sp)
	sw	a3, 16(sp)
	sw	a1, 12(sp)
	#APP
	csrr	a4, 3286
	#NO_APP
	sw	a4, 8(sp)
	slli	a0, a4, 7
	#APP
	csrr	a2, 3283
	#NO_APP
	slli	a4, a4, 9
	#APP
	csrr	a5, 3295
	#NO_APP
	csrr	a6, tmask
	addi	t1, a2, -64
	slli	t0, a2, 2
	add	a4, a4, t0
	add	a5, t0, a5
	add	t0, a4, a7
	addi	a7, a5, 128
	addi	t0, t0, 128
	fmv.w.x	fa5, zero
	j	.LBB0_2
.LBB0_1:                                # %join_stub42
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t2
	fsw	fa4, 64(a7)
	addi	t2, t1, 64
	addi	t0, t0, 256
	sltu	t1, t2, t1
	xori	t3, t1, 1
	addi	a7, a7, 256
	vx_pred_n	t3, a6
	mv	t1, t2
	bnez	t3, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	add	t2, a0, t1
	addi	t3, t2, 64
	slt	t4, t3, a1
	vx_split_n	t3, t4
	fmv.s	fa4, fa5
	beqz	t4, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, -128(t0)
.LBB0_4:                                # %join_stub45
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t3
	fsw	fa4, -128(a7)
	addi	t3, t2, 80
	slt	t4, t3, a1
	vx_split_n	t3, t4
	fmv.s	fa4, fa5
	beqz	t4, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, -64(t0)
.LBB0_6:                                # %join_stub44
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t3
	fsw	fa4, -64(a7)
	addi	t3, t2, 96
	slt	t4, t3, a1
	vx_split_n	t3, t4
	fmv.s	fa4, fa5
	beqz	t4, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, 0(t0)
.LBB0_8:                                # %join_stub43
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t3
	fsw	fa4, 0(a7)
	addi	t2, t2, 112
	slt	t3, t2, a1
	vx_split_n	t2, t3
	fmv.s	fa4, fa5
	beqz	t3, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	flw	fa4, 64(t0)
	j	.LBB0_1
.LBB0_10:
	#APP
	csrr	a6, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	addi	t0, a5, 512
	li	t2, 127
.Lpcrel_hi0:
	auipc	t1, %pcrel_hi(.LCPI0_0)
	lui	t3, 522240
.Lpcrel_hi1:
	auipc	t4, %pcrel_hi(.LCPI0_1)
	fmv.w.x	fa5, zero
.Lpcrel_hi2:
	auipc	t5, %pcrel_hi(.LCPI0_2)
	flw	fa4, %pcrel_lo(.Lpcrel_hi0)(t1)
	lui	t1, 782336
	fmv.w.x	fa3, t3
	lui	t3, 258048
	flw	fa2, %pcrel_lo(.Lpcrel_hi1)(t4)
.Lpcrel_hi3:
	auipc	t4, %pcrel_hi(.LCPI0_3)
	flw	fa1, %pcrel_lo(.Lpcrel_hi2)(t5)
.Lpcrel_hi4:
	auipc	t5, %pcrel_hi(.LCPI0_4)
	fmv.w.x	fa0, t1
.Lpcrel_hi5:
	auipc	t1, %pcrel_hi(.LCPI0_5)
	fmv.w.x	ft0, t3
.Lpcrel_hi6:
	auipc	t3, %pcrel_hi(.LCPI0_6)
	flw	ft1, %pcrel_lo(.Lpcrel_hi3)(t4)
.Lpcrel_hi7:
	auipc	t4, %pcrel_hi(.LCPI0_7)
	flw	ft2, %pcrel_lo(.Lpcrel_hi4)(t5)
.Lpcrel_hi8:
	auipc	t5, %pcrel_hi(.LCPI0_8)
	flw	ft3, %pcrel_lo(.Lpcrel_hi5)(t1)
.Lpcrel_hi9:
	auipc	t6, %pcrel_hi(.LCPI0_9)
	flw	ft4, %pcrel_lo(.Lpcrel_hi6)(t3)
.Lpcrel_hi10:
	auipc	t3, %pcrel_hi(.LCPI0_10)
	flw	ft5, %pcrel_lo(.Lpcrel_hi7)(t4)
	lui	t1, 260096
	flw	ft6, %pcrel_lo(.Lpcrel_hi8)(t5)
	lui	t4, 520192
	sub	t2, t2, a2
	flw	ft7, %pcrel_lo(.Lpcrel_hi9)(t6)
	flw	fa6, %pcrel_lo(.Lpcrel_hi10)(t3)
	fmv.w.x	fa7, t1
	fmv.w.x	ft8, t4
	srli	t2, t2, 4
	slli	t2, t2, 6
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	add	t3, a5, t2
	csrr	t2, tmask
	addi	t3, t3, 576
	lui	t4, 309248
	lui	t5, 210944
	fmv.w.x	ft9, t5
	j	.LBB0_17
.LBB0_11:                               #   in Loop: Header=BB0_17 Depth=1
	vx_join	s1
	fadd.s	ft11, ft11, fs0
	fcvt.w.s	s2, ft11, rtz
	fcvt.s.w	ft11, s2
	slti	s1, s2, 128
	fmadd.s	ft10, ft11, ft1, ft10
	xori	s3, s1, 1
	fmadd.s	ft10, ft11, ft2, ft10
	fmadd.s	ft11, ft10, ft4, ft3
	fmadd.s	ft11, ft10, ft11, ft5
	fmadd.s	ft11, ft10, ft11, ft6
	fmadd.s	ft11, ft10, ft11, ft7
	fmadd.s	ft11, ft10, ft11, fa6
	fmadd.s	ft11, ft10, ft11, ft0
	fmadd.s	ft11, ft10, ft11, fa7
	fmadd.s	ft10, ft10, ft11, fa7
	vx_split_n	s1, s3
	beqz	s3, .LBB0_22
# %bb.12:                               #   in Loop: Header=BB0_17 Depth=1
	fmul.s	ft10, ft10, ft8
	fadd.s	ft11, ft10, ft10
.LBB0_13:                               # %join_stub37
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	s1
.LBB0_14:                               # %join_stub38
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	s0
.LBB0_15:                               # %join_stub39
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	t6
	fmv.s	ft10, ft11
.LBB0_16:                               # %join_stub41
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	t5
	fsw	ft10, 0(t0)
	addi	t0, t0, 64
	xor	t5, t0, t3
	seqz	t5, t5
	vx_pred_n	t5, t2
	bnez	t5, .LBB0_26
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	flw	ft10, -512(t0)
	feq.s	t5, ft10, ft10
	xori	t6, t5, 1
	vx_split	t5, t6
	bnez	t6, .LBB0_16
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	flt.s	s0, fa4, ft10
	vx_split	t6, s0
	fmv.s	ft11, fa3
	bnez	s0, .LBB0_15
# %bb.19:                               #   in Loop: Header=BB0_17 Depth=1
	flt.s	s1, ft10, fa2
	vx_split	s0, s1
	fmv.s	ft11, fa5
	bnez	s1, .LBB0_14
# %bb.20:                               #   in Loop: Header=BB0_17 Depth=1
	fmul.s	ft11, ft10, fa1
	fle.s	s1, fa5, ft11
	xor	s1, s1, zero
	snez	s2, s1
	vx_split	s1, s2
	fmv.s	fs0, ft0
	bnez	s2, .LBB0_11
# %bb.21:                               #   in Loop: Header=BB0_17 Depth=1
	fmv.s	fs0, fa0
	j	.LBB0_11
.LBB0_22:                               #   in Loop: Header=BB0_17 Depth=1
	slti	s4, s2, -126
	slli	s3, s2, 23
	vx_split_n	s2, s4
	beqz	s4, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_17 Depth=1
	add	s3, s3, t4
	fmv.w.x	ft11, s3
	fmul.s	ft10, ft10, ft11
	fmul.s	ft11, ft10, ft9
	j	.LBB0_25
.LBB0_24:                               #   in Loop: Header=BB0_17 Depth=1
	add	s3, s3, t1
	fmv.w.x	ft11, s3
	fmul.s	ft11, ft10, ft11
.LBB0_25:                               # %join_stub
                                        #   in Loop: Header=BB0_17 Depth=1
	vx_join	s2
	j	.LBB0_13
.LBB0_26:
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	addi	a5, a5, 512
	add	a3, a3, a4
	csrr	a4, tmask
	j	.LBB0_28
.LBB0_27:                               # %join_stub40
                                        #   in Loop: Header=BB0_28 Depth=1
	vx_join	a6
	sltiu	a6, a2, 112
	addi	a2, a2, 16
	addi	a5, a5, 64
	addi	a3, a3, 64
	xori	a6, a6, 1
	vx_pred_n	a6, a4
	bnez	a6, .LBB0_30
.LBB0_28:                               # =>This Inner Loop Header: Depth=1
	add	a6, a0, a2
	slt	a7, a6, a1
	vx_split_n	a6, a7
	beqz	a7, .LBB0_27
# %bb.29:                               #   in Loop: Header=BB0_28 Depth=1
	flw	fa5, 0(a5)
	fsw	fa5, 0(a3)
	j	.LBB0_27
.LBB0_30:
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	pointwise_exp, .Lfunc_end0-pointwise_exp
                                        # -- End function
	.globl	__vx_kentry_pointwise_exp
	.type	__vx_kentry_pointwise_exp,@function
.set __vx_kentry_pointwise_exp, pointwise_exp
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym pointwise_exp
