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
	lw	ra, 0(a0)
	lw	a3, 8(a0)
	lw	a1, 16(a0)
	lw	a5, 24(a0)
	lw	s11, 32(a0)
	lw	a4, 36(a0)
	lw	a2, 40(a0)
	sw	ra, 208(sp)
	sw	a3, 204(sp)
	sw	a1, 200(sp)
	sw	a5, 196(sp)
	sw	s11, 192(sp)
	sw	a4, 188(sp)
	sw	a2, 184(sp)
	#APP
	csrr	a0, 3283
	#NO_APP
	#APP
	csrr	a5, 3295
	#NO_APP
	li	a6, 16
	slli	s0, a0, 2
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 20(sp)                      # 4-byte Folded Spill
	blt	a2, a6, .LBB0_96
# %bb.1:
	li	a6, 128
	blt	a4, a6, .LBB0_96
# %bb.2:
	andi	a6, a4, 1
	bnez	a6, .LBB0_96
# %bb.3:
	andi	a6, a3, 3
	bnez	a6, .LBB0_96
# %bb.4:                                # %.preheader.preheader
	slli	t2, a0, 1
	srli	t0, a0, 6
	add	t1, a3, s0
	slli	a7, a4, 1
	addi	t3, a0, 48
	addi	t4, a0, 32
	slli	t5, a0, 6
	addi	t6, a0, 16
	add	s0, s0, a3
	li	s1, 1023
	mul	s2, a4, t0
	srli	t3, t3, 6
	srli	t4, t4, 6
	slli	t0, t0, 1
	srli	t6, t6, 6
	slli	s2, s2, 1
	mul	s3, a4, t3
	add	s4, t5, t0
	add	t0, t1, s2
	slli	t1, t6, 1
	add	t5, t5, t1
	mul	t1, a4, t4
	slli	s3, s3, 1
	slli	s2, t1, 1
	add	t1, a3, s3
	add	s2, a3, s2
	addi	a3, t2, 96
	addi	s3, t2, 64
	sub	s1, s1, a0
	slli	t2, t3, 1
	slli	s3, s3, 25
	slli	s5, t4, 1
	mul	t4, a4, t6
	srli	s1, s1, 5
	srli	t6, s3, 26
	addi	t3, s4, 32
	slli	t4, t4, 1
	andi	s1, s1, -2
	add	s0, t4, s0
	slli	s3, t6, 6
	slli	t6, t6, 2
	addi	t4, t5, 1024
	add	s1, s1, a5
	add	t5, s3, s5
	add	t6, s2, t6
	addi	s0, s0, 64
	addi	s1, s1, 2
	csrr	s2, tmask
	mv	s3, a5
.LBB0_5:                                # %.preheader
                                        # =>This Inner Loop Header: Depth=1
	slli	s4, a3, 25
	add	s5, t0, a6
	lw	s5, 0(s5)
	add	s6, s3, t2
	add	s7, s3, t3
	add	s8, s0, a6
	srli	s9, s5, 16
	sh	s5, -32(s7)
	sh	s9, 0(s7)
	lw	s5, 0(s8)
	add	s7, s3, t4
	add	s8, t6, a6
	add	s9, s3, t5
	srli	s10, s5, 16
	sh	s5, 0(s7)
	sh	s10, 32(s7)
	add	s5, t1, a6
	add	a6, a6, a7
	lw	s7, 0(s8)
	addi	s3, s3, 2
	addi	a3, a3, 128
	srli	s4, s4, 26
	srli	s8, s7, 16
	sh	s7, 0(s9)
	sh	s8, 32(s9)
	xor	s7, s3, s1
	slli	s8, s4, 2
	add	s5, s5, s8
	lw	s5, 0(s5)
	slli	s4, s4, 6
	seqz	s7, s7
	add	s4, s4, s6
	srli	s6, s5, 16
	sh	s5, 0(s4)
	sh	s6, 32(s4)
	vx_pred_n	s7, s2
	beqz	s7, .LBB0_5
.LBB0_6:                                # %.loopexit
	slti	a3, a2, 16
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	t0, 3282
	#NO_APP
	slti	t1, s11, 16
	andi	t2, a2, 1
	andi	t3, ra, 3
	andi	a6, a0, 12
	li	t4, 5
	not	a3, a3
	not	t1, t1
	seqz	t2, t2
	seqz	t3, t3
	slli	s0, a6, 9
	slli	t4, t4, 10
	and	a3, t1, a3
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	#APP
	csrr	t5, tid
	#NO_APP
	and	t1, t2, t3
	add	t3, a5, t4
	and	a1, a3, t1
	sw	a1, 180(sp)                     # 4-byte Folded Spill
	srli	t2, t5, 1
	slli	a3, t5, 1
	andi	t4, t5, 1
	andi	s1, a3, 2
	add	s8, t2, a6
	slli	t2, t2, 9
	slli	a1, t4, 2
	mul	a6, s8, a2
	addi	t1, s8, 2
	sw	t1, 124(sp)                     # 4-byte Folded Spill
	slli	s6, s1, 1
	addi	s3, s1, 4
	addi	s4, s1, 8
	addi	s7, s1, 12
	slt	a3, s1, a2
	sw	a3, 128(sp)                     # 4-byte Folded Spill
	addi	s2, s1, 1
	addi	s5, s1, 5
	addi	s9, s1, 9
	addi	s10, s1, 13
	add	s0, s0, t2
	mv	s1, a5
	slli	a5, a6, 1
	mv	t6, s11
	addi	s11, s6, 8
	mv	a3, ra
	mul	ra, t1, a2
	addi	t2, s6, 16
	addi	t4, s6, 24
	slt	s2, s2, a2
	add	t1, a3, s6
	slt	a6, s3, a2
	sw	a6, 120(sp)                     # 4-byte Folded Spill
	slt	s5, s5, a2
	slt	a6, s4, a2
	sw	a6, 104(sp)                     # 4-byte Folded Spill
	slt	s3, s9, a2
	slt	s4, s7, a2
	slt	s7, s10, a2
	or	a1, s0, a1
	add	t5, a3, a5
	slli	ra, ra, 1
	add	s0, a3, s11
	add	s9, a3, t2
	add	s10, a3, t4
	add	a6, t1, a5
	sw	a6, 88(sp)                      # 4-byte Folded Spill
	add	t3, a1, t3
	add	a1, a3, ra
	add	a6, s0, a5
	sw	a6, 84(sp)                      # 4-byte Folded Spill
	add	t1, t1, ra
	sw	t1, 80(sp)                      # 4-byte Folded Spill
	add	s0, s0, ra
	sw	s0, 76(sp)                      # 4-byte Folded Spill
	add	a6, s9, a5
	sw	a6, 72(sp)                      # 4-byte Folded Spill
	add	a5, s10, a5
	sw	a5, 68(sp)                      # 4-byte Folded Spill
	add	s9, s9, ra
	sw	s9, 64(sp)                      # 4-byte Folded Spill
	add	s10, s10, ra
	sw	s10, 60(sp)                     # 4-byte Folded Spill
	addi	t1, s6, 2
	addi	s0, s6, 10
	addi	s9, s6, 18
	addi	s10, s6, 26
	add	a3, t5, s6
	add	ra, t5, s11
	add	a6, t5, t2
	add	a5, t5, t4
	add	a2, t5, t1
	sw	a2, 56(sp)                      # 4-byte Folded Spill
	add	a2, t5, s0
	sw	a2, 52(sp)                      # 4-byte Folded Spill
	add	a2, t5, s9
	sw	a2, 12(sp)                      # 4-byte Folded Spill
	add	t5, t5, s10
	sw	t5, 48(sp)                      # 4-byte Folded Spill
	add	a2, a1, s6
	add	s11, a1, s11
	add	t2, a1, t2
	add	t4, a1, t4
	add	t1, a1, t1
	sw	t1, 44(sp)                      # 4-byte Folded Spill
	add	s0, a1, s0
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	add	s9, a1, s9
	sw	s9, 36(sp)                      # 4-byte Folded Spill
	add	a1, a1, s10
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	sw	a3, 176(sp)                     # 4-byte Folded Spill
	andi	a1, a3, 3
	snez	a1, a1
	sw	a2, 164(sp)                     # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	a2, a2
	xori	t1, s2, 1
	or	a1, t1, a1
	sw	a1, 152(sp)                     # 4-byte Folded Spill
	or	a1, t1, a2
	sw	a1, 148(sp)                     # 4-byte Folded Spill
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	andi	a1, ra, 3
	snez	a1, a1
	sw	s11, 160(sp)                    # 4-byte Folded Spill
	andi	a2, s11, 3
	snez	a2, a2
	xori	t1, s5, 1
	or	a1, t1, a1
	sw	a1, 144(sp)                     # 4-byte Folded Spill
	or	a1, t1, a2
	sw	a1, 140(sp)                     # 4-byte Folded Spill
	sw	a6, 168(sp)                     # 4-byte Folded Spill
	andi	a1, a6, 3
	mv	a6, a5
	snez	a1, a1
	sw	t2, 156(sp)                     # 4-byte Folded Spill
	andi	a2, t2, 3
	snez	a2, a2
	xori	t1, s3, 1
	or	a1, t1, a1
	sw	a1, 136(sp)                     # 4-byte Folded Spill
	or	a1, t1, a2
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	slt	a1, s8, t6
	sw	t6, 24(sp)                      # 4-byte Folded Spill
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	slt	a3, a2, t6
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	and	t5, a1, a2
	and	t6, a3, a2
	and	a2, a1, s2
	sw	a2, 128(sp)                     # 4-byte Folded Spill
	and	a2, a3, s2
	sw	a2, 124(sp)                     # 4-byte Folded Spill
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	and	a2, a1, a5
	and	s2, a3, a5
	and	a5, a1, s5
	sw	a5, 120(sp)                     # 4-byte Folded Spill
	and	a5, a3, s5
	sw	a5, 116(sp)                     # 4-byte Folded Spill
	lw	t1, 104(sp)                     # 4-byte Folded Reload
	and	s9, a1, t1
	and	a5, a1, s3
	sw	a5, 112(sp)                     # 4-byte Folded Spill
	and	s11, a1, s4
	and	a1, a1, s7
	sw	a1, 108(sp)                     # 4-byte Folded Spill
	and	t2, a3, t1
	and	a1, a3, s3
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	and	s8, a3, s4
	and	a1, a3, s7
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	xori	a1, s7, 1
	andi	a3, a6, 3
	snez	a3, a3
	andi	t1, t4, 3
	snez	t1, t1
	#APP
	csrr	s0, ng
	#NO_APP
	or	a3, a1, a3
	sw	a3, 96(sp)                      # 4-byte Folded Spill
	or	a1, a1, t1
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	fmv.w.x	fa6, zero
	sw	s1, 16(sp)                      # 4-byte Folded Spill
	sub	s10, s1, s0
	lw	s1, 12(sp)                      # 4-byte Folded Reload
	li	s0, -16
	lui	s3, 512
	li	s4, 112
	j	.LBB0_9
.LBB0_7:                                #   in Loop: Header=BB0_9 Depth=1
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
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a5)
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a5)
	lw	a5, 164(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a5)
	lw	a5, 160(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a5)
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(a6)
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	flw	fs11, 0(t4)
	or	a1, a3, s3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
.LBB0_8:                                #   in Loop: Header=BB0_9 Depth=1
	fsw	ft0, -1024(t3)
	fsw	ft2, -1016(t3)
	fsw	ft4, -1008(t3)
	fsw	ft6, -1000(t3)
	fsw	ft1, 0(t3)
	fsw	ft3, 8(t3)
	fsw	ft5, 16(t3)
	fsw	ft7, 24(t3)
	fsw	fs0, -992(t3)
	fsw	fa0, -984(t3)
	fsw	fa2, -976(t3)
	fsw	fa4, -968(t3)
	fsw	fs1, 32(t3)
	fsw	fa1, 40(t3)
	fsw	fa3, 48(t3)
	fsw	fa5, 56(t3)
	addi	s0, s0, 16
	addi	s10, s10, 512
	addi	t3, t3, 64
	bgeu	s0, s4, .LBB0_91
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	or	a1, s10, s3
	addi	a3, s10, 16
	lw	t1, 180(sp)                     # 4-byte Folded Reload
	bnez	t1, .LBB0_7
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	li	s4, 0
	li	s5, 0
	vx_split_n	s6, t5
	li	s7, 1
	beqz	t5, .LBB0_14
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	li	s7, 0
	li	s5, 0
	lw	a5, 152(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	li	s4, 1
	beqz	a5, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_9 Depth=1
	li	s4, 0
	lw	t1, 88(sp)                      # 4-byte Folded Reload
	lhu	s5, 0(t1)
	li	s7, 1
.LBB0_13:                               # %join_stub150
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
.LBB0_14:                               # %join_stub151
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s6
	vx_split_n	s6, s7
                                        # implicit-def: $f24_f
	beqz	s7, .LBB0_18
# %bb.15:                               #   in Loop: Header=BB0_9 Depth=1
	li	s7, 0
	lw	a5, 128(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	beqz	a5, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a5, 56(sp)                      # 4-byte Folded Reload
	lh	s7, 0(a5)
	slli	s7, s7, 16
.LBB0_17:                               # %join_stub148
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
	or	t1, s7, s5
	fmv.w.x	fs8, t1
.LBB0_18:                               # %join_stub149
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s6
	vx_split_n	s5, s4
	beqz	s4, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a5)
.LBB0_20:                               # %join_stub147
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s5
	li	s4, 0
	li	s5, 0
	vx_split_n	s6, a2
	li	s7, 1
	beqz	a2, .LBB0_24
# %bb.21:                               #   in Loop: Header=BB0_9 Depth=1
	li	s7, 0
	li	s5, 0
	lw	a5, 144(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	li	s4, 1
	beqz	a5, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_9 Depth=1
	li	s4, 0
	lw	t1, 84(sp)                      # 4-byte Folded Reload
	lhu	s5, 0(t1)
	li	s7, 1
.LBB0_23:                               # %join_stub145
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
.LBB0_24:                               # %join_stub146
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s6
	vx_split_n	s6, s7
                                        # implicit-def: $f25_f
	beqz	s7, .LBB0_28
# %bb.25:                               #   in Loop: Header=BB0_9 Depth=1
	li	s7, 0
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	beqz	a5, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a5, 52(sp)                      # 4-byte Folded Reload
	lh	s7, 0(a5)
	slli	s7, s7, 16
.LBB0_27:                               # %join_stub143
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
	or	t1, s7, s5
	fmv.w.x	fs9, t1
.LBB0_28:                               # %join_stub144
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s6
	vx_split_n	s5, s4
	beqz	s4, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a5)
.LBB0_30:                               # %join_stub142
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s5
	li	s4, 0
	li	s5, 0
	vx_split_n	s6, t6
	li	s7, 1
	beqz	t6, .LBB0_34
# %bb.31:                               #   in Loop: Header=BB0_9 Depth=1
	li	s7, 0
	li	s5, 0
	lw	a5, 148(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	li	s4, 1
	beqz	a5, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_9 Depth=1
	li	s4, 0
	lw	t1, 80(sp)                      # 4-byte Folded Reload
	lhu	s5, 0(t1)
	li	s7, 1
.LBB0_33:                               # %join_stub140
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
.LBB0_34:                               # %join_stub141
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s6
	vx_split_n	s6, s7
                                        # implicit-def: $f26_f
	beqz	s7, .LBB0_38
# %bb.35:                               #   in Loop: Header=BB0_9 Depth=1
	li	s7, 0
	lw	a5, 124(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	beqz	a5, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a5, 44(sp)                      # 4-byte Folded Reload
	lh	s7, 0(a5)
	slli	s7, s7, 16
.LBB0_37:                               # %join_stub138
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
	or	t1, s7, s5
	fmv.w.x	fs10, t1
.LBB0_38:                               # %join_stub139
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s6
	vx_split_n	s5, s4
	beqz	s4, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a5, 164(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a5)
.LBB0_40:                               # %join_stub137
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s5
	li	s4, 0
	li	s5, 0
	vx_split_n	s6, s2
	li	s7, 1
	beqz	s2, .LBB0_44
# %bb.41:                               #   in Loop: Header=BB0_9 Depth=1
	li	s7, 0
	li	s5, 0
	lw	a5, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	li	s4, 1
	beqz	a5, .LBB0_43
# %bb.42:                               #   in Loop: Header=BB0_9 Depth=1
	li	s4, 0
	lw	t1, 76(sp)                      # 4-byte Folded Reload
	lhu	s5, 0(t1)
	li	s7, 1
.LBB0_43:                               # %join_stub135
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
.LBB0_44:                               # %join_stub136
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s6
	vx_split_n	s6, s7
                                        # implicit-def: $f27_f
	beqz	s7, .LBB0_48
# %bb.45:                               #   in Loop: Header=BB0_9 Depth=1
	li	s7, 0
	lw	a5, 116(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a5
	beqz	a5, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a5, 40(sp)                      # 4-byte Folded Reload
	lh	s7, 0(a5)
	slli	s7, s7, 16
.LBB0_47:                               # %join_stub133
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
	or	t1, s7, s5
	fmv.w.x	fs11, t1
.LBB0_48:                               # %join_stub134
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s6
	vx_split_n	s5, s4
	beqz	s4, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a5, 160(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a5)
.LBB0_50:                               # %join_stub132
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s5
	li	s4, 0
	li	s5, 0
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
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	vx_split_n	a1, s9
	li	s6, 1
	beqz	s9, .LBB0_54
# %bb.51:                               #   in Loop: Header=BB0_9 Depth=1
	li	s6, 0
	li	s5, 0
	lw	a5, 136(sp)                     # 4-byte Folded Reload
	vx_split_n	s7, a5
	li	s4, 1
	beqz	a5, .LBB0_53
# %bb.52:                               #   in Loop: Header=BB0_9 Depth=1
	li	s4, 0
	lw	t1, 72(sp)                      # 4-byte Folded Reload
	lhu	s5, 0(t1)
	li	s6, 1
.LBB0_53:                               # %join_stub130
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
.LBB0_54:                               # %join_stub131
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	a1
	vx_split_n	a1, s6
                                        # implicit-def: $f24_f
	beqz	s6, .LBB0_58
# %bb.55:                               #   in Loop: Header=BB0_9 Depth=1
	li	s6, 0
	lw	a5, 112(sp)                     # 4-byte Folded Reload
	vx_split_n	s7, a5
	beqz	a5, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_9 Depth=1
	lh	s6, 0(s1)
	slli	s6, s6, 16
.LBB0_57:                               # %join_stub128
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	or	t1, s6, s5
	fmv.w.x	fs8, t1
.LBB0_58:                               # %join_stub129
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	a1
	vx_split_n	a1, s4
	beqz	s4, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a5, 168(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a5)
.LBB0_60:                               # %join_stub127
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	a1
	li	a1, 0
	li	s4, 0
	vx_split_n	s5, s11
	li	s6, 1
	beqz	s11, .LBB0_64
# %bb.61:                               #   in Loop: Header=BB0_9 Depth=1
	li	s6, 0
	li	s4, 0
	lw	a5, 96(sp)                      # 4-byte Folded Reload
	vx_split_n	s7, a5
	li	a1, 1
	beqz	a5, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_9 Depth=1
	li	a1, 0
	lw	t1, 68(sp)                      # 4-byte Folded Reload
	lhu	s4, 0(t1)
	li	s6, 1
.LBB0_63:                               # %join_stub125
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
.LBB0_64:                               # %join_stub126
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s5
	vx_split_n	s5, s6
                                        # implicit-def: $f25_f
	beqz	s6, .LBB0_68
# %bb.65:                               #   in Loop: Header=BB0_9 Depth=1
	li	s6, 0
	lw	a5, 108(sp)                     # 4-byte Folded Reload
	vx_split_n	s7, a5
	beqz	a5, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	lh	s6, 0(a5)
	slli	s6, s6, 16
.LBB0_67:                               # %join_stub123
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	or	t1, s6, s4
	fmv.w.x	fs9, t1
.LBB0_68:                               # %join_stub124
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s5
	vx_split_n	s4, a1
	beqz	a1, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_9 Depth=1
	flw	fs9, 0(a6)
.LBB0_70:                               # %join_stub122
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s4
	li	a1, 0
	li	s4, 0
	vx_split_n	s5, t2
	li	s6, 1
	beqz	t2, .LBB0_74
# %bb.71:                               #   in Loop: Header=BB0_9 Depth=1
	li	s6, 0
	li	s4, 0
	lw	a5, 132(sp)                     # 4-byte Folded Reload
	vx_split_n	s7, a5
	li	a1, 1
	beqz	a5, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_9 Depth=1
	li	a1, 0
	lw	t1, 64(sp)                      # 4-byte Folded Reload
	lhu	s4, 0(t1)
	li	s6, 1
.LBB0_73:                               # %join_stub120
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
.LBB0_74:                               # %join_stub121
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s5
	vx_split_n	s5, s6
                                        # implicit-def: $f26_f
	beqz	s6, .LBB0_78
# %bb.75:                               #   in Loop: Header=BB0_9 Depth=1
	li	s6, 0
	lw	a5, 104(sp)                     # 4-byte Folded Reload
	vx_split_n	s7, a5
	beqz	a5, .LBB0_77
# %bb.76:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a5, 36(sp)                      # 4-byte Folded Reload
	lh	s6, 0(a5)
	slli	s6, s6, 16
.LBB0_77:                               # %join_stub118
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	or	t1, s6, s4
	fmv.w.x	fs10, t1
.LBB0_78:                               # %join_stub119
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s5
	vx_split_n	s4, a1
	beqz	a1, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
.LBB0_80:                               # %join_stub117
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s4
	li	a1, 0
	li	s4, 0
	vx_split_n	s5, s8
	li	s6, 1
	beqz	s8, .LBB0_84
# %bb.81:                               #   in Loop: Header=BB0_9 Depth=1
	li	s6, 0
	li	s4, 0
	lw	a5, 92(sp)                      # 4-byte Folded Reload
	vx_split_n	s7, a5
	li	a1, 1
	beqz	a5, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_9 Depth=1
	li	a1, 0
	lw	t1, 60(sp)                      # 4-byte Folded Reload
	lhu	s4, 0(t1)
	li	s6, 1
.LBB0_83:                               # %join_stub115
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
.LBB0_84:                               # %join_stub116
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s5
	vx_split_n	s5, s6
                                        # implicit-def: $f27_f
	beqz	s6, .LBB0_88
# %bb.85:                               #   in Loop: Header=BB0_9 Depth=1
	li	s6, 0
	lw	a5, 100(sp)                     # 4-byte Folded Reload
	vx_split_n	s7, a5
	beqz	a5, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a5, 32(sp)                      # 4-byte Folded Reload
	lh	s6, 0(a5)
	slli	s6, s6, 16
.LBB0_87:                               # %join_stub113
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	or	t1, s6, s4
	fmv.w.x	fs11, t1
.LBB0_88:                               # %join_stub114
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s5
	vx_split_n	s4, a1
	beqz	a1, .LBB0_90
# %bb.89:                               #   in Loop: Header=BB0_9 Depth=1
	flw	fs11, 0(t4)
.LBB0_90:                               # %join_stub112
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s4
	or	a1, a3, s3
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	li	s4, 112
	j	.LBB0_8
.LBB0_91:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	lw	a2, 16(sp)                      # 4-byte Folded Reload
	add	a1, a1, a2
	lui	a2, 1
	add	a1, a1, a2
	csrr	a2, tmask
	lw	t0, 28(sp)                      # 4-byte Folded Reload
	lw	t1, 24(sp)                      # 4-byte Folded Reload
	j	.LBB0_93
.LBB0_92:                               # %join_stub152
                                        #   in Loop: Header=BB0_93 Depth=1
	vx_join	a5
	sltiu	a3, a0, 2032
	addi	a0, a0, 16
	addi	a1, a1, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_95
.LBB0_93:                               # =>This Inner Loop Header: Depth=1
	srli	a6, a0, 7
	andi	a3, a0, 127
	slt	a5, a6, t1
	slt	a7, a3, a4
	and	a7, a5, a7
	vx_split_n	a5, a7
	beqz	a7, .LBB0_92
# %bb.94:                               #   in Loop: Header=BB0_93 Depth=1
	mul	a6, a6, a4
	flw	fa5, 0(a1)
	slli	a6, a6, 2
	add	a6, t0, a6
	slli	a3, a3, 2
	add	a3, a6, a3
	fsw	fa5, 0(a3)
	j	.LBB0_92
.LBB0_95:
	lw	ra, 236(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 240
	ret
.LBB0_96:                               # %.preheader25.preheader
	csrr	a6, tmask
	mv	a7, a0
	j	.LBB0_98
.LBB0_97:                               # %join_stub
                                        #   in Loop: Header=BB0_98 Depth=1
	vx_join	t1
	slli	t3, t3, 5
	slli	t2, t2, 1
	add	t3, a5, t3
	add	t2, t3, t2
	sltiu	t1, a7, 1984
	addi	a7, a7, 64
	xori	t1, t1, 1
	sh	t0, 0(t2)
	vx_pred_n	t1, a6
	bnez	t1, .LBB0_6
.LBB0_98:                               # %.preheader25
                                        # =>This Inner Loop Header: Depth=1
	li	t1, 0
	srli	t2, a7, 7
	andi	t3, a7, 127
	slt	t0, t2, a2
	slt	t4, t3, a4
	and	t4, t0, t4
	vx_split_n	t0, t4
	beqz	t4, .LBB0_100
# %bb.99:                               #   in Loop: Header=BB0_98 Depth=1
	mul	t1, t2, a4
	slli	t1, t1, 1
	add	t1, a3, t1
	slli	t4, t3, 1
	add	t1, t1, t4
	lh	t1, 0(t1)
.LBB0_100:                              # %join_stub111
                                        #   in Loop: Header=BB0_98 Depth=1
	vx_join	t0
	li	t0, 0
	slli	t3, t3, 5
	slli	t2, t2, 1
	addi	t4, a7, 16
	add	t3, a5, t3
	add	t5, t3, t2
	srli	t2, t4, 7
	andi	t3, t4, 127
	sh	t1, 0(t5)
	slt	t1, t2, a2
	slt	t4, t3, a4
	and	t4, t1, t4
	vx_split_n	t1, t4
	beqz	t4, .LBB0_102
# %bb.101:                              #   in Loop: Header=BB0_98 Depth=1
	mul	t0, t2, a4
	slli	t0, t0, 1
	add	t0, a3, t0
	slli	t4, t3, 1
	add	t0, t0, t4
	lh	t0, 0(t0)
.LBB0_102:                              # %join_stub110
                                        #   in Loop: Header=BB0_98 Depth=1
	vx_join	t1
	li	t1, 0
	slli	t3, t3, 5
	slli	t2, t2, 1
	addi	t4, a7, 32
	add	t3, a5, t3
	add	t5, t3, t2
	srli	t2, t4, 7
	andi	t3, t4, 127
	sh	t0, 0(t5)
	slt	t0, t2, a2
	slt	t4, t3, a4
	and	t4, t0, t4
	vx_split_n	t0, t4
	beqz	t4, .LBB0_104
# %bb.103:                              #   in Loop: Header=BB0_98 Depth=1
	mul	t1, t2, a4
	slli	t1, t1, 1
	add	t1, a3, t1
	slli	t4, t3, 1
	add	t1, t1, t4
	lh	t1, 0(t1)
.LBB0_104:                              # %join_stub109
                                        #   in Loop: Header=BB0_98 Depth=1
	vx_join	t0
	li	t0, 0
	slli	t3, t3, 5
	slli	t2, t2, 1
	addi	t4, a7, 48
	add	t3, a5, t3
	add	t5, t3, t2
	srli	t2, t4, 7
	andi	t3, t4, 127
	sh	t1, 0(t5)
	slt	t1, t2, a2
	slt	t4, t3, a4
	and	t4, t1, t4
	vx_split_n	t1, t4
	beqz	t4, .LBB0_97
# %bb.105:                              #   in Loop: Header=BB0_98 Depth=1
	mul	t0, t2, a4
	slli	t0, t0, 1
	add	t0, a3, t0
	slli	t4, t3, 1
	add	t0, t0, t4
	lh	t0, 0(t0)
	j	.LBB0_97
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
