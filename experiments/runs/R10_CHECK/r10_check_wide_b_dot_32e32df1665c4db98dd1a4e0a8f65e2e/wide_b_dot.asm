	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.wide_b_dot,"axR",@progbits
	.globl	wide_b_dot                      # -- Begin function wide_b_dot
	.p2align	2
	.type	wide_b_dot,@function
wide_b_dot:                             # @wide_b_dot
# %bb.0:
	addi	sp, sp, -240
	sw	ra, 236(sp)                     # 4-byte Folded Spill
	sw	a0, 212(sp)
	lw	a6, 0(a0)
	lw	s6, 8(a0)
	lw	a2, 16(a0)
	lw	a1, 24(a0)
	lw	a5, 32(a0)
	lw	a4, 36(a0)
	lw	a3, 40(a0)
	li	t3, 511
	sw	a6, 172(sp)                     # 4-byte Folded Spill
	sw	a6, 208(sp)
	sw	s6, 204(sp)
	sw	a2, 16(sp)                      # 4-byte Folded Spill
	sw	a2, 200(sp)
	sw	a1, 196(sp)
	sw	a5, 20(sp)                      # 4-byte Folded Spill
	sw	a5, 192(sp)
	sw	a4, 188(sp)
	sw	a3, 184(sp)
	#APP
	csrr	a0, 3283
	#NO_APP
	slli	a6, a4, 2
	#APP
	csrr	a2, 3295
	#NO_APP
	csrr	a7, tmask
	addi	t0, a0, 16
	slli	a5, a0, 5
	slli	t1, a0, 1
	addi	a1, a0, 48
	addi	t4, a0, 32
	srli	t2, a0, 5
	sub	s0, t3, a0
	srli	t3, a1, 5
	sw	a2, 180(sp)                     # 4-byte Folded Spill
	sw	a5, 148(sp)                     # 4-byte Folded Spill
	add	a1, a5, a2
	srli	t4, t4, 5
	srli	t5, t0, 5
	mul	s4, a4, t2
	slli	t6, t2, 1
	srli	s3, s0, 4
	mul	s5, a4, t3
	slli	s0, t3, 1
	addi	s1, a1, 512
	mul	s7, a4, t4
	slli	s2, t4, 1
	mul	s8, a4, t5
	andi	s3, s3, -4
	add	a1, a1, s3
	slli	s3, t5, 1
	slli	s4, s4, 1
	slli	s5, s5, 1
	slli	s7, s7, 1
	slli	s8, s8, 1
	add	s4, s6, s4
	add	s9, s5, s6
	add	s5, s6, s7
	add	s8, s8, s6
	addi	s6, a1, 516
	addi	s7, s9, 32
	addi	s8, s8, 32
	slt	s9, a0, a4
	j	.LBB0_2
.LBB0_1:                                # %join_stub121
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a1
	add	a1, s1, s0
	add	s7, s7, a6
	addi	s1, s1, 4
	addi	t3, t3, 2
	add	s5, s5, a6
	addi	t4, t4, 2
	add	s8, s8, a6
	addi	t5, t5, 2
	add	s4, s4, a6
	addi	t2, t2, 2
	sh	s11, 0(a1)
	xor	a1, s1, s6
	seqz	a1, a1
	vx_pred_n	a1, a7
	bnez	a1, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	s11, 0
	slt	a1, t2, a3
	and	a2, s9, a1
	vx_split_n	a1, a2
	beqz	a2, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	a2, s4, t1
	lh	s11, 0(a2)
.LBB0_4:                                # %join_stub124
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a1
	li	ra, 0
	slt	s10, t0, a4
	add	a1, s1, t6
	sh	s11, -512(a1)
	slt	a1, t5, a3
	and	a2, s10, a1
	vx_split_n	a1, a2
	beqz	a2, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	add	a2, s8, t1
	lh	ra, 0(a2)
.LBB0_6:                                # %join_stub123
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	a1
	li	a1, 0
	add	a2, s1, s3
	sh	ra, 0(a2)
	slt	a2, t4, a3
	and	a2, s9, a2
	vx_split_n	s11, a2
	beqz	a2, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	add	a1, s5, t1
	lh	a1, 0(a1)
.LBB0_8:                                # %join_stub122
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	s11
	li	s11, 0
	add	a2, s1, s2
	sh	a1, -512(a2)
	slt	a1, t3, a3
	and	a2, s10, a1
	vx_split_n	a1, a2
	beqz	a2, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	add	a2, s7, t1
	lh	s11, 0(a2)
	j	.LBB0_1
.LBB0_10:
	li	t1, 0
	#APP
	csrr	s0, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	slti	a1, a1, 16
	slti	t0, a3, 16
	andi	t2, a3, 1
	lw	t6, 172(sp)                     # 4-byte Folded Reload
	andi	t3, t6, 3
	andi	t4, a0, 12
	not	a1, a1
	not	t0, t0
	seqz	t2, t2
	seqz	t3, t3
	#APP
	.insn r 11, 4, 0, zero, s0, a7
	#NO_APP
	#APP
	csrr	t5, tid
	#NO_APP
	and	a1, t0, a1
	and	t0, t2, t3
	and	a1, a1, t0
	sw	a1, 176(sp)                     # 4-byte Folded Spill
	srli	a1, t5, 1
	slli	t2, t5, 1
	andi	s2, t5, 1
	slli	t3, a1, 7
	andi	t2, t2, 2
	add	a1, a1, t4
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	slli	s2, s2, 2
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	add	a2, a2, t3
	mul	s10, a1, a3
	addi	a5, a1, 2
	sw	a5, 112(sp)                     # 4-byte Folded Spill
	slli	t3, t2, 1
	addi	s3, t2, 4
	addi	s4, t2, 8
	addi	s7, t2, 12
	slt	a1, t2, a3
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	addi	a1, t2, 1
	addi	s5, t2, 5
	addi	s8, t2, 9
	addi	s9, t2, 13
	add	a2, a2, s2
	sw	a2, 12(sp)                      # 4-byte Folded Spill
	slli	s10, s10, 1
	addi	ra, t3, 8
	mul	a5, a5, a3
	addi	t2, t3, 16
	addi	t4, t3, 24
	slt	s1, a1, a3
	add	a6, t6, t3
	slt	s6, s3, a3
	slt	s5, s5, a3
	slt	s2, s4, a3
	slt	s3, s8, a3
	slt	s4, s7, a3
	slt	t5, s9, a3
	add	s7, t6, s10
	slli	t0, a5, 1
	add	s8, t6, ra
	add	s9, t6, t2
	add	a2, t6, t4
	add	a5, t6, t0
	add	a1, a6, s10
	sw	a1, 84(sp)                      # 4-byte Folded Spill
	add	a6, a6, t0
	sw	a6, 80(sp)                      # 4-byte Folded Spill
	add	a1, s8, s10
	sw	a1, 76(sp)                      # 4-byte Folded Spill
	add	s8, s8, t0
	sw	s8, 72(sp)                      # 4-byte Folded Spill
	add	a1, s9, s10
	sw	a1, 68(sp)                      # 4-byte Folded Spill
	add	s10, a2, s10
	sw	s10, 64(sp)                     # 4-byte Folded Spill
	add	s9, s9, t0
	sw	s9, 60(sp)                      # 4-byte Folded Spill
	add	a2, a2, t0
	sw	a2, 56(sp)                      # 4-byte Folded Spill
	addi	s11, t3, 2
	addi	a2, t3, 10
	addi	t0, t3, 18
	addi	s8, t3, 26
	add	a6, s7, t3
	add	s9, s7, ra
	add	s10, s7, t2
	add	a3, s7, t4
	add	a1, s7, s11
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	add	a1, s7, a2
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	add	a1, s7, t0
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	add	s7, s7, s8
	sw	s7, 44(sp)                      # 4-byte Folded Spill
	add	s7, a5, t3
	add	ra, a5, ra
	add	t2, a5, t2
	add	t3, a5, t4
	add	s11, a5, s11
	sw	s11, 40(sp)                     # 4-byte Folded Spill
	add	a2, a5, a2
	sw	a2, 36(sp)                      # 4-byte Folded Spill
	add	t0, a5, t0
	sw	t0, 32(sp)                      # 4-byte Folded Spill
	add	a5, a5, s8
	sw	a5, 28(sp)                      # 4-byte Folded Spill
	sw	a6, 172(sp)                     # 4-byte Folded Spill
	andi	a1, a6, 3
	snez	a1, a1
	sw	s7, 160(sp)                     # 4-byte Folded Spill
	andi	a2, s7, 3
	snez	a2, a2
	xori	a5, s1, 1
	or	a1, a5, a1
	sw	a1, 144(sp)                     # 4-byte Folded Spill
	or	a2, a5, a2
	sw	a2, 140(sp)                     # 4-byte Folded Spill
	sw	s9, 168(sp)                     # 4-byte Folded Spill
	andi	a1, s9, 3
	snez	a1, a1
	sw	ra, 156(sp)                     # 4-byte Folded Spill
	andi	a2, ra, 3
	snez	a2, a2
	xori	a5, s5, 1
	or	a1, a5, a1
	sw	a1, 136(sp)                     # 4-byte Folded Spill
	or	a2, a5, a2
	sw	a2, 132(sp)                     # 4-byte Folded Spill
	sw	s10, 164(sp)                    # 4-byte Folded Spill
	andi	a1, s10, 3
	snez	a1, a1
	sw	t2, 152(sp)                     # 4-byte Folded Spill
	andi	a2, t2, 3
	snez	a2, a2
	xori	a5, s3, 1
	or	a1, a5, a1
	sw	a1, 128(sp)                     # 4-byte Folded Spill
	or	a2, a5, a2
	sw	a2, 124(sp)                     # 4-byte Folded Spill
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	lw	a1, 120(sp)                     # 4-byte Folded Reload
	slt	a1, a1, a2
	lw	a5, 112(sp)                     # 4-byte Folded Reload
	slt	a5, a5, a2
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	and	t2, a1, a2
	and	t4, a5, a2
	and	a2, a1, s1
	sw	a2, 120(sp)                     # 4-byte Folded Spill
	and	s1, a5, s1
	sw	s1, 116(sp)                     # 4-byte Folded Spill
	and	a2, a1, s6
	and	s1, a5, s6
	and	a6, a1, s5
	sw	a6, 112(sp)                     # 4-byte Folded Spill
	and	a6, a5, s5
	sw	a6, 108(sp)                     # 4-byte Folded Spill
	and	s8, a1, s2
	and	a6, a1, s3
	sw	a6, 104(sp)                     # 4-byte Folded Spill
	and	s10, a1, s4
	and	a1, a1, t5
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	and	a6, a5, s2
	and	a1, a5, s3
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	and	s7, a5, s4
	and	a1, a5, t5
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	xori	a1, t5, 1
	mv	t0, a3
	andi	a3, a3, 3
	snez	a3, a3
	andi	a5, t3, 3
	snez	a5, a5
	or	a3, a1, a3
	sw	a3, 88(sp)                      # 4-byte Folded Spill
	or	t5, a1, a5
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	andi	s9, a1, 384
	fmv.w.x	fa6, zero
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	addi	t6, a1, 1024
	#APP
	csrr	s2, ng
	#NO_APP
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 16
	sw	a1, 148(sp)                     # 4-byte Folded Spill
	li	s3, 1
	lui	a3, 512
	j	.LBB0_13
.LBB0_11:                               #   in Loop: Header=BB0_13 Depth=1
	fmv.s	ft0, fa6
	fmv.s	ft1, fa6
	fmv.s	ft2, fa6
	fmv.s	ft3, fa6
	fmv.s	ft4, fa6
	fmv.s	ft5, fa6
	fmv.s	ft6, fa6
	fmv.s	ft7, fa6
	fmv.s	fs0, fa6
	fmv.s	fs1, fa6
	fmv.s	fa0, fa6
	fmv.s	fa1, fa6
	fmv.s	fa2, fa6
	fmv.s	fa3, fa6
	fmv.s	fa4, fa6
	fmv.s	fa5, fa6
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a1)
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	add	a1, a1, s4
	sub	a1, a1, s2
	or	a1, a1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, a7
	#NO_APP
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(t0)
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	flw	fs11, 0(t3)
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	add	s4, a1, s4
	sub	a1, s4, s2
	or	a1, a1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, a7
	#NO_APP
.LBB0_12:                               #   in Loop: Header=BB0_13 Depth=1
	or	a1, t1, s9
	andi	a5, s3, 1
	slli	a1, a1, 2
	add	a1, t6, a1
	fsw	ft0, 0(a1)
	fsw	ft2, 8(a1)
	fsw	ft4, 16(a1)
	fsw	ft6, 24(a1)
	fsw	ft1, 256(a1)
	fsw	ft3, 264(a1)
	fsw	ft5, 272(a1)
	fsw	ft7, 280(a1)
	fsw	fs0, 32(a1)
	fsw	fa0, 40(a1)
	fsw	fa2, 48(a1)
	fsw	fa4, 56(a1)
	fsw	fs1, 288(a1)
	fsw	fa1, 296(a1)
	fsw	fa3, 304(a1)
	fsw	fa5, 312(a1)
	li	t1, 16
	li	s3, 0
	beqz	a5, .LBB0_95
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	slli	s4, t1, 5
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_11
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=1
	li	s5, 0
	li	s6, 0
	vx_split_n	s11, t2
	li	ra, 1
	beqz	t2, .LBB0_18
# %bb.15:                               #   in Loop: Header=BB0_13 Depth=1
	li	ra, 0
	li	s6, 0
	lw	a5, 144(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, a5
	li	s5, 1
	beqz	a5, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_13 Depth=1
	li	s5, 0
	lw	a5, 84(sp)                      # 4-byte Folded Reload
	lhu	s6, 0(a5)
	li	ra, 1
.LBB0_17:                               # %join_stub118
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	a1
.LBB0_18:                               # %join_stub119
                                        #   in Loop: Header=BB0_13 Depth=1
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	add	a1, a1, s4
	vx_join	s11
	vx_split_n	s4, ra
                                        # implicit-def: $f24_f
	beqz	ra, .LBB0_22
# %bb.19:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	beqz	a5, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a5, 52(sp)                      # 4-byte Folded Reload
	lh	s11, 0(a5)
	slli	s11, s11, 16
.LBB0_21:                               # %join_stub116
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
	or	a5, s11, s6
	fmv.w.x	fs8, a5
.LBB0_22:                               # %join_stub117
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s4
	vx_split_n	s4, s5
	beqz	s5, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a5)
.LBB0_24:                               # %join_stub115
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s4
	li	s4, 0
	li	s5, 0
	vx_split_n	s6, a2
	li	s11, 1
	beqz	a2, .LBB0_28
# %bb.25:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	li	s5, 0
	lw	a5, 136(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	li	s4, 1
	beqz	a5, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_13 Depth=1
	li	s4, 0
	lw	a5, 76(sp)                      # 4-byte Folded Reload
	lhu	s5, 0(a5)
	li	s11, 1
.LBB0_27:                               # %join_stub113
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
.LBB0_28:                               # %join_stub114
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	vx_split_n	s6, s11
                                        # implicit-def: $f25_f
	beqz	s11, .LBB0_32
# %bb.29:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	lw	a5, 112(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	beqz	a5, .LBB0_31
# %bb.30:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	lh	s11, 0(a5)
	slli	s11, s11, 16
.LBB0_31:                               # %join_stub111
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
	or	a5, s11, s5
	fmv.w.x	fs9, a5
.LBB0_32:                               # %join_stub112
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	vx_split_n	s5, s4
	beqz	s4, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a5, 168(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a5)
.LBB0_34:                               # %join_stub110
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	li	s4, 0
	li	s5, 0
	vx_split_n	s6, t4
	li	s11, 1
	beqz	t4, .LBB0_38
# %bb.35:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	li	s5, 0
	lw	a5, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	li	s4, 1
	beqz	a5, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_13 Depth=1
	li	s4, 0
	lw	a5, 80(sp)                      # 4-byte Folded Reload
	lhu	s5, 0(a5)
	li	s11, 1
.LBB0_37:                               # %join_stub108
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
.LBB0_38:                               # %join_stub109
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	vx_split_n	s6, s11
                                        # implicit-def: $f26_f
	beqz	s11, .LBB0_42
# %bb.39:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	lw	a5, 116(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	beqz	a5, .LBB0_41
# %bb.40:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a5, 40(sp)                      # 4-byte Folded Reload
	lh	s11, 0(a5)
	slli	s11, s11, 16
.LBB0_41:                               # %join_stub106
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
	or	a5, s11, s5
	fmv.w.x	fs10, a5
.LBB0_42:                               # %join_stub107
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	vx_split_n	s5, s4
	beqz	s4, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a5, 160(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a5)
.LBB0_44:                               # %join_stub105
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	li	s4, 0
	li	s5, 0
	vx_split_n	s6, s1
	li	s11, 1
	beqz	s1, .LBB0_48
# %bb.45:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	li	s5, 0
	lw	a5, 132(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	li	s4, 1
	beqz	a5, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_13 Depth=1
	li	s4, 0
	lw	a5, 72(sp)                      # 4-byte Folded Reload
	lhu	s5, 0(a5)
	li	s11, 1
.LBB0_47:                               # %join_stub103
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
.LBB0_48:                               # %join_stub104
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	vx_split_n	s6, s11
                                        # implicit-def: $f27_f
	beqz	s11, .LBB0_52
# %bb.49:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	lw	a5, 108(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	beqz	a5, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a5, 36(sp)                      # 4-byte Folded Reload
	lh	s11, 0(a5)
	slli	s11, s11, 16
.LBB0_51:                               # %join_stub101
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
	or	a5, s11, s5
	fmv.w.x	fs11, a5
.LBB0_52:                               # %join_stub102
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	vx_split_n	s5, s4
	beqz	s4, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a5, 156(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a5)
.LBB0_54:                               # %join_stub100
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	li	s5, 0
	li	s6, 0
	sub	s4, a1, s2
	fmv.w.x	ft0, zero
	or	a1, s4, a3
	fmv.s	ft1, ft0
	fmv.s	ft2, ft0
	fmv.s	ft3, ft0
	fmv.s	ft4, ft0
	fmv.s	ft5, ft0
	fmv.s	ft6, ft0
	fmv.s	ft7, ft0
	fmv.s	fs0, ft0
	fmv.s	fs1, ft0
	fmv.s	fa0, ft0
	fmv.s	fa1, ft0
	fmv.s	fa2, ft0
	fmv.s	fa3, ft0
	fmv.s	fa4, ft0
	fmv.s	fa5, ft0
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, a7
	#NO_APP
	vx_split_n	a1, s8
	li	s11, 1
	beqz	s8, .LBB0_58
# %bb.55:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	li	s6, 0
	lw	a5, 128(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	li	s5, 1
	beqz	a5, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_13 Depth=1
	li	s5, 0
	lw	a5, 68(sp)                      # 4-byte Folded Reload
	lhu	s6, 0(a5)
	li	s11, 1
.LBB0_57:                               # %join_stub98
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
.LBB0_58:                               # %join_stub99
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	a1
	vx_split_n	a1, s11
                                        # implicit-def: $f24_f
	beqz	s11, .LBB0_62
# %bb.59:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	lw	a5, 104(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	beqz	a5, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a5, 24(sp)                      # 4-byte Folded Reload
	lh	s11, 0(a5)
	slli	s11, s11, 16
.LBB0_61:                               # %join_stub96
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
	or	a5, s11, s6
	fmv.w.x	fs8, a5
.LBB0_62:                               # %join_stub97
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	a1
	vx_split_n	a1, s5
	beqz	s5, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a5, 164(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a5)
.LBB0_64:                               # %join_stub95
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	a1
	li	a1, 0
	li	s5, 0
	vx_split_n	s6, s10
	li	s11, 1
	beqz	s10, .LBB0_68
# %bb.65:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	li	s5, 0
	lw	a5, 88(sp)                      # 4-byte Folded Reload
	vx_split_n	ra, a5
	li	a1, 1
	beqz	a5, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_13 Depth=1
	li	a1, 0
	lw	a5, 64(sp)                      # 4-byte Folded Reload
	lhu	s5, 0(a5)
	li	s11, 1
.LBB0_67:                               # %join_stub93
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
.LBB0_68:                               # %join_stub94
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	vx_split_n	s6, s11
                                        # implicit-def: $f25_f
	beqz	s11, .LBB0_72
# %bb.69:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	lw	a5, 100(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	beqz	a5, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a5, 44(sp)                      # 4-byte Folded Reload
	lh	s11, 0(a5)
	slli	s11, s11, 16
.LBB0_71:                               # %join_stub91
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
	or	a5, s11, s5
	fmv.w.x	fs9, a5
.LBB0_72:                               # %join_stub92
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	vx_split_n	s5, a1
	beqz	a1, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_13 Depth=1
	flw	fs9, 0(t0)
.LBB0_74:                               # %join_stub90
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	li	a1, 0
	li	s5, 0
	vx_split_n	s6, a6
	li	s11, 1
	beqz	a6, .LBB0_78
# %bb.75:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	li	s5, 0
	lw	a5, 124(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	li	a1, 1
	beqz	a5, .LBB0_77
# %bb.76:                               #   in Loop: Header=BB0_13 Depth=1
	li	a1, 0
	lw	a5, 60(sp)                      # 4-byte Folded Reload
	lhu	s5, 0(a5)
	li	s11, 1
.LBB0_77:                               # %join_stub88
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
.LBB0_78:                               # %join_stub89
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	vx_split_n	s6, s11
                                        # implicit-def: $f26_f
	beqz	s11, .LBB0_82
# %bb.79:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	lw	a5, 96(sp)                      # 4-byte Folded Reload
	vx_split_n	ra, a5
	beqz	a5, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a5, 32(sp)                      # 4-byte Folded Reload
	lh	s11, 0(a5)
	slli	s11, s11, 16
.LBB0_81:                               # %join_stub86
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
	or	a5, s11, s5
	fmv.w.x	fs10, a5
.LBB0_82:                               # %join_stub87
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	vx_split_n	s5, a1
	beqz	a1, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
.LBB0_84:                               # %join_stub85
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	li	a1, 0
	li	s5, 0
	vx_split_n	s6, s7
	li	s11, 1
	beqz	s7, .LBB0_88
# %bb.85:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	li	s5, 0
	vx_split_n	ra, t5
	li	a1, 1
	beqz	t5, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_13 Depth=1
	li	a1, 0
	lw	a5, 56(sp)                      # 4-byte Folded Reload
	lhu	s5, 0(a5)
	li	s11, 1
.LBB0_87:                               # %join_stub83
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
.LBB0_88:                               # %join_stub84
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	vx_split_n	s6, s11
                                        # implicit-def: $f27_f
	beqz	s11, .LBB0_92
# %bb.89:                               #   in Loop: Header=BB0_13 Depth=1
	li	s11, 0
	lw	a5, 92(sp)                      # 4-byte Folded Reload
	vx_split_n	ra, a5
	beqz	a5, .LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a5, 28(sp)                      # 4-byte Folded Reload
	lh	s11, 0(a5)
	slli	s11, s11, 16
.LBB0_91:                               # %join_stub81
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	ra
	or	a5, s11, s5
	fmv.w.x	fs11, a5
.LBB0_92:                               # %join_stub82
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	vx_split_n	s5, a1
	beqz	a1, .LBB0_94
# %bb.93:                               #   in Loop: Header=BB0_13 Depth=1
	flw	fs11, 0(t3)
.LBB0_94:                               # %join_stub
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	addi	a1, s4, 16
	or	a1, a1, a3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, s0, a7
	#NO_APP
	j	.LBB0_12
.LBB0_95:
	#APP
	.insn r 11, 4, 0, zero, s0, a7
	#NO_APP
	slli	a1, a0, 2
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	add	a1, a1, a2
	addi	a1, a1, 1024
	csrr	a2, tmask
	lw	t1, 20(sp)                      # 4-byte Folded Reload
	lw	t0, 16(sp)                      # 4-byte Folded Reload
	j	.LBB0_97
.LBB0_96:                               # %join_stub120
                                        #   in Loop: Header=BB0_97 Depth=1
	vx_join	a5
	sltiu	a3, a0, 496
	addi	a0, a0, 16
	addi	a1, a1, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_99
.LBB0_97:                               # =>This Inner Loop Header: Depth=1
	srli	a6, a0, 5
	andi	a3, a0, 31
	slt	a5, a6, t1
	slt	a7, a3, a4
	and	a7, a5, a7
	vx_split_n	a5, a7
	beqz	a7, .LBB0_96
# %bb.98:                               #   in Loop: Header=BB0_97 Depth=1
	mul	a6, a6, a4
	flw	fa5, 0(a1)
	slli	a6, a6, 2
	add	a6, t0, a6
	slli	a3, a3, 2
	add	a3, a6, a3
	fsw	fa5, 0(a3)
	j	.LBB0_96
.LBB0_99:
	lw	ra, 236(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 240
	ret
.Lfunc_end0:
	.size	wide_b_dot, .Lfunc_end0-wide_b_dot
                                        # -- End function
	.globl	__vx_kentry_wide_b_dot
	.type	__vx_kentry_wide_b_dot,@function
.set __vx_kentry_wide_b_dot, wide_b_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym wide_b_dot
