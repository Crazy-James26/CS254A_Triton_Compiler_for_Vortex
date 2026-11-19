	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.wide_b_dot,"axR",@progbits
	.globl	wide_b_dot                      # -- Begin function wide_b_dot
	.p2align	2
	.type	wide_b_dot,@function
wide_b_dot:                             # @wide_b_dot
# %bb.0:
	addi	sp, sp, -224
	sw	ra, 220(sp)                     # 4-byte Folded Spill
	sw	a0, 196(sp)
	lw	t6, 0(a0)
	lw	a3, 8(a0)
	lw	a1, 16(a0)
	lw	a5, 24(a0)
	lw	t5, 32(a0)
	lw	a4, 36(a0)
	lw	a2, 40(a0)
	sw	t6, 192(sp)
	sw	a3, 188(sp)
	sw	a1, 8(sp)                       # 4-byte Folded Spill
	sw	a1, 184(sp)
	sw	a5, 180(sp)
	sw	t5, 176(sp)
	sw	a4, 172(sp)
	sw	a2, 168(sp)
	#APP
	csrr	a0, 3283
	#NO_APP
	#APP
	csrr	a5, 3295
	#NO_APP
	csrr	a6, tmask
	mv	a7, a0
	j	.LBB0_2
.LBB0_1:                                # %join_stub111
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t1
	slli	t3, t3, 5
	slli	t2, t2, 1
	add	t3, a5, t3
	add	t2, t3, t2
	sltiu	a1, a7, 1984
	addi	a7, a7, 64
	xori	a1, a1, 1
	sh	t0, 0(t2)
	vx_pred_n	a1, a6
	bnez	a1, .LBB0_10
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	li	t1, 0
	srli	t2, a7, 7
	andi	t3, a7, 127
	slt	a1, t2, a2
	slt	t0, t3, a4
	and	a1, a1, t0
	vx_split_n	t0, a1
	beqz	a1, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	mul	a1, t2, a4
	slli	a1, a1, 1
	add	a1, a3, a1
	slli	t1, t3, 1
	add	a1, a1, t1
	lh	t1, 0(a1)
.LBB0_4:                                # %join_stub114
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t0
	li	t0, 0
	slli	t3, t3, 5
	slli	t2, t2, 1
	addi	a1, a7, 16
	add	t3, a5, t3
	add	t4, t3, t2
	srli	t2, a1, 7
	andi	t3, a1, 127
	sh	t1, 0(t4)
	slt	a1, t2, a2
	slt	t1, t3, a4
	and	a1, a1, t1
	vx_split_n	t1, a1
	beqz	a1, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	mul	a1, t2, a4
	slli	a1, a1, 1
	add	a1, a3, a1
	slli	t0, t3, 1
	add	a1, a1, t0
	lh	t0, 0(a1)
.LBB0_6:                                # %join_stub113
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t1
	li	t1, 0
	slli	t3, t3, 5
	slli	t2, t2, 1
	addi	a1, a7, 32
	add	t3, a5, t3
	add	t4, t3, t2
	srli	t2, a1, 7
	andi	t3, a1, 127
	sh	t0, 0(t4)
	slt	a1, t2, a2
	slt	t0, t3, a4
	and	a1, a1, t0
	vx_split_n	t0, a1
	beqz	a1, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	mul	a1, t2, a4
	slli	a1, a1, 1
	add	a1, a3, a1
	slli	t1, t3, 1
	add	a1, a1, t1
	lh	t1, 0(a1)
.LBB0_8:                                # %join_stub112
                                        #   in Loop: Header=BB0_2 Depth=1
	vx_join	t0
	li	t0, 0
	slli	t3, t3, 5
	slli	t2, t2, 1
	addi	a1, a7, 48
	add	t3, a5, t3
	add	t4, t3, t2
	srli	t2, a1, 7
	andi	t3, a1, 127
	sh	t1, 0(t4)
	slt	a1, t2, a2
	slt	t1, t3, a4
	and	a1, a1, t1
	vx_split_n	t1, a1
	beqz	a1, .LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	mul	a1, t2, a4
	slli	a1, a1, 1
	add	a1, a3, a1
	slli	t0, t3, 1
	add	a1, a1, t0
	lh	t0, 0(a1)
	j	.LBB0_1
.LBB0_10:
	#APP
	csrr	a6, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	slti	t0, t5, 16
	slti	t1, a2, 16
	andi	t2, a2, 1
	andi	t3, t6, 3
	andi	a3, a0, 12
	li	t4, 5
	not	t0, t0
	not	t1, t1
	seqz	t2, t2
	seqz	t3, t3
	slli	s11, a3, 9
	slli	t4, t4, 10
	and	t0, t1, t0
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	#APP
	csrr	t1, tid
	#NO_APP
	and	t2, t2, t3
	sw	t5, 12(sp)                      # 4-byte Folded Spill
	add	t5, a5, t4
	and	a1, t0, t2
	sw	a1, 164(sp)                     # 4-byte Folded Spill
	srli	t2, t1, 1
	slli	t4, t1, 1
	andi	t1, t1, 1
	andi	s0, t4, 2
	add	s7, t2, a3
	slli	t2, t2, 9
	slli	t0, t1, 2
	mul	s1, s7, a2
	addi	a3, s7, 2
	sw	a3, 112(sp)                     # 4-byte Folded Spill
	slli	s5, s0, 1
	addi	s2, s0, 4
	addi	s3, s0, 8
	addi	s6, s0, 12
	slt	a1, s0, a2
	sw	a1, 116(sp)                     # 4-byte Folded Spill
	addi	s4, s0, 1
	addi	s8, s0, 5
	addi	s9, s0, 9
	addi	s10, s0, 13
	add	t2, s11, t2
	slli	s11, s1, 1
	addi	ra, s5, 8
	mul	a1, a3, a2
	addi	t1, s5, 16
	addi	t3, s5, 24
	slt	s1, s4, a2
	add	a3, t6, s5
	slt	s0, s2, a2
	slt	s4, s8, a2
	slt	t4, s3, a2
	sw	t4, 92(sp)                      # 4-byte Folded Spill
	slt	s2, s9, a2
	slt	s3, s6, a2
	slt	s6, s10, a2
	or	t2, t2, t0
	add	a2, t6, s11
	slli	a1, a1, 1
	add	t0, t6, ra
	add	s8, t6, t1
	add	s9, t6, t3
	add	s10, a3, s11
	sw	s10, 76(sp)                     # 4-byte Folded Spill
	add	t2, t2, t5
	add	t5, t6, a1
	add	s10, t0, s11
	sw	s10, 72(sp)                     # 4-byte Folded Spill
	add	t6, a3, a1
	sw	t6, 68(sp)                      # 4-byte Folded Spill
	add	t0, t0, a1
	sw	t0, 64(sp)                      # 4-byte Folded Spill
	add	t0, s8, s11
	sw	t0, 60(sp)                      # 4-byte Folded Spill
	add	s11, s9, s11
	sw	s11, 56(sp)                     # 4-byte Folded Spill
	add	s8, s8, a1
	sw	s8, 52(sp)                      # 4-byte Folded Spill
	add	a1, s9, a1
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	addi	a3, s5, 2
	addi	t0, s5, 10
	addi	t6, s5, 18
	addi	s8, s5, 26
	add	s9, a2, s5
	add	s10, a2, ra
	add	s11, a2, t1
	add	t4, a2, t3
	add	a1, a2, a3
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	add	a1, a2, t0
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	add	a1, a2, t6
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	add	a2, a2, s8
	sw	a2, 32(sp)                      # 4-byte Folded Spill
	add	a2, t5, s5
	add	ra, t5, ra
	add	t1, t5, t1
	add	t3, t5, t3
	add	a3, t5, a3
	sw	a3, 28(sp)                      # 4-byte Folded Spill
	add	t0, t5, t0
	sw	t0, 24(sp)                      # 4-byte Folded Spill
	add	t6, t5, t6
	sw	t6, 20(sp)                      # 4-byte Folded Spill
	add	t5, t5, s8
	sw	t5, 16(sp)                      # 4-byte Folded Spill
	sw	s9, 160(sp)                     # 4-byte Folded Spill
	andi	a1, s9, 3
	snez	a1, a1
	sw	a2, 148(sp)                     # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	a2, a2
	xori	t0, s1, 1
	or	a1, t0, a1
	sw	a1, 140(sp)                     # 4-byte Folded Spill
	or	a1, t0, a2
	sw	a1, 136(sp)                     # 4-byte Folded Spill
	sw	s10, 156(sp)                    # 4-byte Folded Spill
	andi	a1, s10, 3
	snez	a1, a1
	sw	ra, 144(sp)                     # 4-byte Folded Spill
	andi	a2, ra, 3
	snez	a2, a2
	xori	t0, s4, 1
	or	a1, t0, a1
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	or	a1, t0, a2
	sw	a1, 128(sp)                     # 4-byte Folded Spill
	sw	s11, 152(sp)                    # 4-byte Folded Spill
	andi	a1, s11, 3
	snez	a1, a1
	andi	a2, t1, 3
	snez	a2, a2
	xori	t0, s2, 1
	or	a1, t0, a1
	sw	a1, 124(sp)                     # 4-byte Folded Spill
	or	a1, t0, a2
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	lw	a2, 12(sp)                      # 4-byte Folded Reload
	slt	a1, s7, a2
	lw	a3, 112(sp)                     # 4-byte Folded Reload
	slt	a3, a3, a2
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	and	t0, a1, a2
	and	t5, a3, a2
	and	a2, a1, s1
	sw	a2, 116(sp)                     # 4-byte Folded Spill
	and	s1, a3, s1
	sw	s1, 112(sp)                     # 4-byte Folded Spill
	and	a2, a1, s0
	and	s1, a3, s0
	and	t6, a1, s4
	sw	t6, 108(sp)                     # 4-byte Folded Spill
	and	t6, a3, s4
	sw	t6, 104(sp)                     # 4-byte Folded Spill
	lw	s0, 92(sp)                      # 4-byte Folded Reload
	and	s8, a1, s0
	and	t6, a1, s2
	sw	t6, 100(sp)                     # 4-byte Folded Spill
	and	s10, a1, s3
	and	a1, a1, s6
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	and	s0, a3, s0
	and	a1, a3, s2
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	and	s7, a3, s3
	and	a1, a3, s6
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	xori	a1, s6, 1
	mv	ra, t4
	andi	a3, t4, 3
	snez	a3, a3
	andi	t4, t3, 3
	snez	t4, t4
	#APP
	csrr	t6, ng
	#NO_APP
	or	a3, a1, a3
	sw	a3, 84(sp)                      # 4-byte Folded Spill
	or	a1, a1, t4
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	fmv.w.x	fa6, zero
	sub	s9, a5, t6
	li	t6, -16
	lui	s2, 512
	li	s3, 112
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
	lw	t4, 160(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(t4)
	lw	t4, 156(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(t4)
	lw	t4, 148(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(t4)
	lw	t4, 144(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(t4)
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(ra)
	flw	fs10, 0(t1)
	flw	fs11, 0(t3)
	or	a1, a3, s2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
.LBB0_12:                               #   in Loop: Header=BB0_13 Depth=1
	fsw	ft0, -1024(t2)
	fsw	ft2, -1016(t2)
	fsw	ft4, -1008(t2)
	fsw	ft6, -1000(t2)
	fsw	ft1, 0(t2)
	fsw	ft3, 8(t2)
	fsw	ft5, 16(t2)
	fsw	ft7, 24(t2)
	fsw	fs0, -992(t2)
	fsw	fa0, -984(t2)
	fsw	fa2, -976(t2)
	fsw	fa4, -968(t2)
	fsw	fs1, 32(t2)
	fsw	fa1, 40(t2)
	fsw	fa3, 48(t2)
	fsw	fa5, 56(t2)
	addi	t6, t6, 16
	addi	s9, s9, 512
	addi	t2, t2, 64
	bgeu	t6, s3, .LBB0_95
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	or	a1, s9, s2
	addi	a3, s9, 16
	lw	t4, 164(sp)                     # 4-byte Folded Reload
	bnez	t4, .LBB0_11
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=1
	li	s3, 0
	li	s4, 0
	vx_split_n	s5, t0
	li	s6, 1
	beqz	t0, .LBB0_18
# %bb.15:                               #   in Loop: Header=BB0_13 Depth=1
	li	s6, 0
	li	s4, 0
	lw	t4, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	s11, t4
	li	s3, 1
	beqz	t4, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_13 Depth=1
	li	s3, 0
	lw	t4, 76(sp)                      # 4-byte Folded Reload
	lhu	s4, 0(t4)
	li	s6, 1
.LBB0_17:                               # %join_stub108
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s11
.LBB0_18:                               # %join_stub109
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	vx_split_n	s5, s6
                                        # implicit-def: $f24_f
	beqz	s6, .LBB0_22
# %bb.19:                               #   in Loop: Header=BB0_13 Depth=1
	li	s6, 0
	lw	t4, 116(sp)                     # 4-byte Folded Reload
	vx_split_n	s11, t4
	beqz	t4, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t4, 44(sp)                      # 4-byte Folded Reload
	lh	s6, 0(t4)
	slli	s6, s6, 16
.LBB0_21:                               # %join_stub106
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s11
	or	t4, s6, s4
	fmv.w.x	fs8, t4
.LBB0_22:                               # %join_stub107
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	vx_split_n	s4, s3
	beqz	s3, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t4, 160(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(t4)
.LBB0_24:                               # %join_stub105
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s4
	li	s3, 0
	li	s4, 0
	vx_split_n	s5, a2
	li	s6, 1
	beqz	a2, .LBB0_28
# %bb.25:                               #   in Loop: Header=BB0_13 Depth=1
	li	s6, 0
	li	s4, 0
	lw	t4, 132(sp)                     # 4-byte Folded Reload
	vx_split_n	s11, t4
	li	s3, 1
	beqz	t4, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_13 Depth=1
	li	s3, 0
	lw	t4, 72(sp)                      # 4-byte Folded Reload
	lhu	s4, 0(t4)
	li	s6, 1
.LBB0_27:                               # %join_stub103
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s11
.LBB0_28:                               # %join_stub104
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	vx_split_n	s5, s6
                                        # implicit-def: $f25_f
	beqz	s6, .LBB0_32
# %bb.29:                               #   in Loop: Header=BB0_13 Depth=1
	li	s6, 0
	lw	t4, 108(sp)                     # 4-byte Folded Reload
	vx_split_n	s11, t4
	beqz	t4, .LBB0_31
# %bb.30:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t4, 40(sp)                      # 4-byte Folded Reload
	lh	s6, 0(t4)
	slli	s6, s6, 16
.LBB0_31:                               # %join_stub101
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s11
	or	t4, s6, s4
	fmv.w.x	fs9, t4
.LBB0_32:                               # %join_stub102
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	vx_split_n	s4, s3
	beqz	s3, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t4, 156(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(t4)
.LBB0_34:                               # %join_stub100
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s4
	li	s3, 0
	li	s4, 0
	vx_split_n	s5, t5
	li	s6, 1
	beqz	t5, .LBB0_38
# %bb.35:                               #   in Loop: Header=BB0_13 Depth=1
	li	s6, 0
	li	s4, 0
	lw	t4, 136(sp)                     # 4-byte Folded Reload
	vx_split_n	s11, t4
	li	s3, 1
	beqz	t4, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_13 Depth=1
	li	s3, 0
	lw	t4, 68(sp)                      # 4-byte Folded Reload
	lhu	s4, 0(t4)
	li	s6, 1
.LBB0_37:                               # %join_stub98
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s11
.LBB0_38:                               # %join_stub99
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	vx_split_n	s5, s6
                                        # implicit-def: $f26_f
	beqz	s6, .LBB0_42
# %bb.39:                               #   in Loop: Header=BB0_13 Depth=1
	li	s6, 0
	lw	t4, 112(sp)                     # 4-byte Folded Reload
	vx_split_n	s11, t4
	beqz	t4, .LBB0_41
# %bb.40:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t4, 28(sp)                      # 4-byte Folded Reload
	lh	s6, 0(t4)
	slli	s6, s6, 16
.LBB0_41:                               # %join_stub96
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s11
	or	t4, s6, s4
	fmv.w.x	fs10, t4
.LBB0_42:                               # %join_stub97
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	vx_split_n	s4, s3
	beqz	s3, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t4, 148(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(t4)
.LBB0_44:                               # %join_stub95
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s4
	li	s3, 0
	li	s4, 0
	vx_split_n	s5, s1
	li	s6, 1
	beqz	s1, .LBB0_48
# %bb.45:                               #   in Loop: Header=BB0_13 Depth=1
	li	s6, 0
	li	s4, 0
	lw	t4, 128(sp)                     # 4-byte Folded Reload
	vx_split_n	s11, t4
	li	s3, 1
	beqz	t4, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_13 Depth=1
	li	s3, 0
	lw	t4, 64(sp)                      # 4-byte Folded Reload
	lhu	s4, 0(t4)
	li	s6, 1
.LBB0_47:                               # %join_stub93
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s11
.LBB0_48:                               # %join_stub94
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	vx_split_n	s5, s6
                                        # implicit-def: $f27_f
	beqz	s6, .LBB0_52
# %bb.49:                               #   in Loop: Header=BB0_13 Depth=1
	li	s6, 0
	lw	t4, 104(sp)                     # 4-byte Folded Reload
	vx_split_n	s11, t4
	beqz	t4, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t4, 24(sp)                      # 4-byte Folded Reload
	lh	s6, 0(t4)
	slli	s6, s6, 16
.LBB0_51:                               # %join_stub91
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s11
	or	t4, s6, s4
	fmv.w.x	fs11, t4
.LBB0_52:                               # %join_stub92
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s5
	vx_split_n	s4, s3
	beqz	s3, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t4, 144(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(t4)
.LBB0_54:                               # %join_stub90
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s4
	li	s3, 0
	li	s4, 0
	fmv.w.x	ft0, zero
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
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	vx_split_n	a1, s8
	li	s5, 1
	beqz	s8, .LBB0_58
# %bb.55:                               #   in Loop: Header=BB0_13 Depth=1
	li	s5, 0
	li	s4, 0
	lw	t4, 124(sp)                     # 4-byte Folded Reload
	vx_split_n	s6, t4
	li	s3, 1
	beqz	t4, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_13 Depth=1
	li	s3, 0
	lw	t4, 60(sp)                      # 4-byte Folded Reload
	lhu	s4, 0(t4)
	li	s5, 1
.LBB0_57:                               # %join_stub88
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
.LBB0_58:                               # %join_stub89
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	a1
	vx_split_n	a1, s5
                                        # implicit-def: $f24_f
	beqz	s5, .LBB0_62
# %bb.59:                               #   in Loop: Header=BB0_13 Depth=1
	li	s5, 0
	lw	t4, 100(sp)                     # 4-byte Folded Reload
	vx_split_n	s6, t4
	beqz	t4, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t4, 36(sp)                      # 4-byte Folded Reload
	lh	s5, 0(t4)
	slli	s5, s5, 16
.LBB0_61:                               # %join_stub86
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	or	t4, s5, s4
	fmv.w.x	fs8, t4
.LBB0_62:                               # %join_stub87
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	a1
	vx_split_n	a1, s3
	beqz	s3, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t4, 152(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(t4)
.LBB0_64:                               # %join_stub85
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	a1
	li	a1, 0
	li	s3, 0
	vx_split_n	s4, s10
	li	s5, 1
	beqz	s10, .LBB0_68
# %bb.65:                               #   in Loop: Header=BB0_13 Depth=1
	li	s5, 0
	li	s3, 0
	lw	t4, 84(sp)                      # 4-byte Folded Reload
	vx_split_n	s6, t4
	li	a1, 1
	beqz	t4, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_13 Depth=1
	li	a1, 0
	lw	t4, 56(sp)                      # 4-byte Folded Reload
	lhu	s3, 0(t4)
	li	s5, 1
.LBB0_67:                               # %join_stub83
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
.LBB0_68:                               # %join_stub84
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s4
	vx_split_n	s4, s5
                                        # implicit-def: $f25_f
	beqz	s5, .LBB0_72
# %bb.69:                               #   in Loop: Header=BB0_13 Depth=1
	li	s5, 0
	lw	t4, 96(sp)                      # 4-byte Folded Reload
	vx_split_n	s6, t4
	beqz	t4, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t4, 32(sp)                      # 4-byte Folded Reload
	lh	s5, 0(t4)
	slli	s5, s5, 16
.LBB0_71:                               # %join_stub81
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	or	t4, s5, s3
	fmv.w.x	fs9, t4
.LBB0_72:                               # %join_stub82
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s4
	vx_split_n	s3, a1
	beqz	a1, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_13 Depth=1
	flw	fs9, 0(ra)
.LBB0_74:                               # %join_stub80
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s3
	li	a1, 0
	li	s3, 0
	vx_split_n	s4, s0
	li	s5, 1
	beqz	s0, .LBB0_78
# %bb.75:                               #   in Loop: Header=BB0_13 Depth=1
	li	s5, 0
	li	s3, 0
	lw	t4, 120(sp)                     # 4-byte Folded Reload
	vx_split_n	s6, t4
	li	a1, 1
	beqz	t4, .LBB0_77
# %bb.76:                               #   in Loop: Header=BB0_13 Depth=1
	li	a1, 0
	lw	t4, 52(sp)                      # 4-byte Folded Reload
	lhu	s3, 0(t4)
	li	s5, 1
.LBB0_77:                               # %join_stub78
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
.LBB0_78:                               # %join_stub79
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s4
	vx_split_n	s4, s5
                                        # implicit-def: $f26_f
	beqz	s5, .LBB0_82
# %bb.79:                               #   in Loop: Header=BB0_13 Depth=1
	li	s5, 0
	lw	t4, 92(sp)                      # 4-byte Folded Reload
	vx_split_n	s6, t4
	beqz	t4, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t4, 20(sp)                      # 4-byte Folded Reload
	lh	s5, 0(t4)
	slli	s5, s5, 16
.LBB0_81:                               # %join_stub76
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	or	t4, s5, s3
	fmv.w.x	fs10, t4
.LBB0_82:                               # %join_stub77
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s4
	vx_split_n	s3, a1
	beqz	a1, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_13 Depth=1
	flw	fs10, 0(t1)
.LBB0_84:                               # %join_stub75
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s3
	li	a1, 0
	li	s3, 0
	vx_split_n	s4, s7
	li	s5, 1
	beqz	s7, .LBB0_88
# %bb.85:                               #   in Loop: Header=BB0_13 Depth=1
	li	s5, 0
	li	s3, 0
	lw	t4, 80(sp)                      # 4-byte Folded Reload
	vx_split_n	s6, t4
	li	a1, 1
	beqz	t4, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_13 Depth=1
	li	a1, 0
	lw	t4, 48(sp)                      # 4-byte Folded Reload
	lhu	s3, 0(t4)
	li	s5, 1
.LBB0_87:                               # %join_stub73
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
.LBB0_88:                               # %join_stub74
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s4
	vx_split_n	s4, s5
                                        # implicit-def: $f27_f
	beqz	s5, .LBB0_92
# %bb.89:                               #   in Loop: Header=BB0_13 Depth=1
	li	s5, 0
	lw	t4, 88(sp)                      # 4-byte Folded Reload
	vx_split_n	s6, t4
	beqz	t4, .LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_13 Depth=1
	lw	t4, 16(sp)                      # 4-byte Folded Reload
	lh	s5, 0(t4)
	slli	s5, s5, 16
.LBB0_91:                               # %join_stub71
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s6
	or	t4, s5, s3
	fmv.w.x	fs11, t4
.LBB0_92:                               # %join_stub72
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s4
	vx_split_n	s3, a1
	beqz	a1, .LBB0_94
# %bb.93:                               #   in Loop: Header=BB0_13 Depth=1
	flw	fs11, 0(t3)
.LBB0_94:                               # %join_stub
                                        #   in Loop: Header=BB0_13 Depth=1
	vx_join	s3
	or	a1, a3, s2
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	li	s3, 112
	j	.LBB0_12
.LBB0_95:
	#APP
	.insn r 11, 4, 0, zero, a6, a7
	#NO_APP
	slli	a1, a0, 2
	add	a1, a1, a5
	lui	a2, 1
	add	a1, a1, a2
	csrr	a2, tmask
	lw	t0, 8(sp)                       # 4-byte Folded Reload
	lw	t1, 12(sp)                      # 4-byte Folded Reload
	j	.LBB0_97
.LBB0_96:                               # %join_stub110
                                        #   in Loop: Header=BB0_97 Depth=1
	vx_join	a5
	sltiu	a3, a0, 2032
	addi	a0, a0, 16
	addi	a1, a1, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_99
.LBB0_97:                               # =>This Inner Loop Header: Depth=1
	srli	a6, a0, 7
	andi	a3, a0, 127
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
	lw	ra, 220(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 224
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
