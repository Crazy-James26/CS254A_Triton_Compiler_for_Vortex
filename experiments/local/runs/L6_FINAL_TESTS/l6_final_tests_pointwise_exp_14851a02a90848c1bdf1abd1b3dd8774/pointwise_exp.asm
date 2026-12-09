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
.LBB0_1:                                # %join_stub43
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
.LBB0_4:                                # %join_stub46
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
.LBB0_6:                                # %join_stub45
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
.LBB0_8:                                # %join_stub44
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
	lui	t1, 797408
	fmv.w.x	fa5, zero
	lui	t3, 782336
.Lpcrel_hi0:
	auipc	t4, %pcrel_hi(.LCPI0_2)
.Lpcrel_hi1:
	auipc	t5, %pcrel_hi(.LCPI0_3)
	fmv.w.x	fa4, t1
.Lpcrel_hi2:
	auipc	t1, %pcrel_hi(.LCPI0_4)
	fmv.w.x	fa3, t3
.Lpcrel_hi3:
	auipc	t3, %pcrel_hi(.LCPI0_5)
	flw	fa2, %pcrel_lo(.Lpcrel_hi0)(t4)
.Lpcrel_hi4:
	auipc	t4, %pcrel_hi(.LCPI0_6)
	flw	fa1, %pcrel_lo(.Lpcrel_hi1)(t5)
.Lpcrel_hi5:
	auipc	t5, %pcrel_hi(.LCPI0_7)
	flw	fa0, %pcrel_lo(.Lpcrel_hi2)(t1)
.Lpcrel_hi6:
	auipc	t1, %pcrel_hi(.LCPI0_8)
	flw	ft0, %pcrel_lo(.Lpcrel_hi3)(t3)
.Lpcrel_hi7:
	auipc	t3, %pcrel_hi(.LCPI0_9)
	flw	ft1, %pcrel_lo(.Lpcrel_hi4)(t4)
.Lpcrel_hi8:
	auipc	t4, %pcrel_hi(.LCPI0_10)
	flw	ft2, %pcrel_lo(.Lpcrel_hi5)(t5)
	lui	t5, 258048
	flw	ft3, %pcrel_lo(.Lpcrel_hi6)(t1)
	lui	t1, 260096
	flw	ft4, %pcrel_lo(.Lpcrel_hi7)(t3)
.Lpcrel_hi9:
	auipc	t3, %pcrel_hi(.LCPI0_0)
	flw	ft5, %pcrel_lo(.Lpcrel_hi8)(t4)
	lui	t4, 522240
	fmv.w.x	ft6, t5
.Lpcrel_hi10:
	auipc	t5, %pcrel_hi(.LCPI0_1)
	flw	ft7, %pcrel_lo(.Lpcrel_hi9)(t3)
	lui	t3, 520192
	sub	t2, t2, a2
	fmv.w.x	fa6, t1
	fmv.w.x	fa7, t4
	flw	ft8, %pcrel_lo(.Lpcrel_hi10)(t5)
	fmv.w.x	ft9, t3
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
	fmv.w.x	ft10, t5
	j	.LBB0_13
.LBB0_11:                               #   in Loop: Header=BB0_13 Depth=1
	fmadd.s	fs0, ft11, fa2, fa3
	fcvt.w.s	t6, fs0, rtz
	fcvt.s.w	fs0, t6
	slli	t6, t6, 23
	fmadd.s	ft11, fs0, fa1, ft11
	add	t6, t6, t1
	fmadd.s	ft11, fs0, fa0, ft11
	fmadd.s	fs0, ft11, ft1, ft0
	fmadd.s	fs0, ft11, fs0, ft2
	fmadd.s	fs0, ft11, fs0, ft3
	fmadd.s	fs0, ft11, fs0, ft4
	fmadd.s	fs0, ft11, fs0, ft5
	fmadd.s	fs0, ft11, fs0, ft6
	fmadd.s	fs0, ft11, fs0, fa6
	fmadd.s	ft11, ft11, fs0, fa6
	fmv.w.x	fs0, t6
	fmul.s	ft11, ft11, fs0
.LBB0_12:                               # %join_stub42
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	t5
	fsw	ft11, 0(t0)
	addi	t0, t0, 64
	xor	t5, t0, t3
	seqz	t5, t5
	vx_pred_n	t5, t2
	bnez	t5, .LBB0_29
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	flw	ft11, -512(t0)
	fle.s	t5, fa4, ft11
	fle.s	t6, ft11, fa5
	and	t6, t5, t6
	vx_split	t5, t6
	bnez	t6, .LBB0_11
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=1
	feq.s	t6, ft11, ft11
	xori	s0, t6, 1
	vx_split	t6, s0
	bnez	s0, .LBB0_28
# %bb.15:                               #   in Loop: Header=BB0_13 Depth=1
	flt.s	s1, ft7, ft11
	vx_split	s0, s1
	fmv.s	fs0, fa7
	bnez	s1, .LBB0_27
# %bb.16:                               #   in Loop: Header=BB0_13 Depth=1
	flt.s	s2, ft11, ft8
	vx_split	s1, s2
	fmv.s	fs0, fa5
	bnez	s2, .LBB0_26
# %bb.17:                               #   in Loop: Header=BB0_13 Depth=1
	fmul.s	fs0, ft11, fa2
	fle.s	s2, fa5, fs0
	xor	s2, s2, zero
	snez	s3, s2
	vx_split	s2, s3
	fmv.s	fs1, ft6
	bnez	s3, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_13 Depth=1
	fmv.s	fs1, fa3
.LBB0_19:                               #   in Loop: Header=BB0_13 Depth=1
	vx_join	s2
	fadd.s	fs0, fs0, fs1
	fcvt.w.s	s3, fs0, rtz
	fcvt.s.w	fs0, s3
	slti	s2, s3, 128
	fmadd.s	ft11, fs0, fa1, ft11
	xori	s4, s2, 1
	fmadd.s	ft11, fs0, fa0, ft11
	fmadd.s	fs0, ft11, ft1, ft0
	fmadd.s	fs0, ft11, fs0, ft2
	fmadd.s	fs0, ft11, fs0, ft3
	fmadd.s	fs0, ft11, fs0, ft4
	fmadd.s	fs0, ft11, fs0, ft5
	fmadd.s	fs0, ft11, fs0, ft6
	fmadd.s	fs0, ft11, fs0, fa6
	fmadd.s	ft11, ft11, fs0, fa6
	vx_split_n	s2, s4
	beqz	s4, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_13 Depth=1
	fmul.s	ft11, ft11, ft9
	fadd.s	fs0, ft11, ft11
	j	.LBB0_25
.LBB0_21:                               #   in Loop: Header=BB0_13 Depth=1
	slti	s5, s3, -126
	slli	s4, s3, 23
	vx_split_n	s3, s5
	beqz	s5, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_13 Depth=1
	add	s4, s4, t4
	fmv.w.x	fs0, s4
	fmul.s	ft11, ft11, fs0
	fmul.s	fs0, ft11, ft10
	j	.LBB0_24
.LBB0_23:                               #   in Loop: Header=BB0_13 Depth=1
	add	s4, s4, t1
	fmv.w.x	fs0, s4
	fmul.s	fs0, ft11, fs0
.LBB0_24:                               # %join_stub
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s3
.LBB0_25:                               # %join_stub37
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s2
.LBB0_26:                               # %join_stub38
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s1
.LBB0_27:                               # %join_stub39
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s0
	fmv.s	ft11, fs0
.LBB0_28:                               # %join_stub40
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	t6
	j	.LBB0_12
.LBB0_29:
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	addi	a5, a5, 512
	add	a3, a3, a4
	csrr	a4, tmask
	j	.LBB0_31
.LBB0_30:                               # %join_stub41
                                        #   in Loop: Header=BB0_31 Depth=1
	vx_join	a6
	sltiu	a6, a2, 112
	addi	a2, a2, 16
	addi	a5, a5, 64
	addi	a3, a3, 64
	xori	a6, a6, 1
	vx_pred_n	a6, a4
	bnez	a6, .LBB0_33
.LBB0_31:                               # =>This Inner Loop Header: Depth=1
	add	a6, a0, a2
	slt	a7, a6, a1
	vx_split_n	a6, a7
	beqz	a7, .LBB0_30
# %bb.32:                               #   in Loop: Header=BB0_31 Depth=1
	flw	fa5, 0(a5)
	fsw	fa5, 0(a3)
	j	.LBB0_30
.LBB0_33:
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
