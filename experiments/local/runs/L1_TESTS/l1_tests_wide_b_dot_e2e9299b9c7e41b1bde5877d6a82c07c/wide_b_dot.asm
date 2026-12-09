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
	lw	t2, 8(a0)
	lw	a2, 16(a0)
	lw	a1, 24(a0)
	lw	a5, 32(a0)
	lw	a4, 36(a0)
	lw	a3, 40(a0)
	sw	a6, 176(sp)                     # 4-byte Folded Spill
	sw	a6, 208(sp)
	sw	t2, 204(sp)
	sw	a2, 20(sp)                      # 4-byte Folded Spill
	sw	a2, 200(sp)
	sw	a1, 196(sp)
	mv	a2, a5
	sw	a5, 192(sp)
	sw	a4, 188(sp)
	sw	a3, 184(sp)
	#APP
	csrr	a0, 3283
	#NO_APP
	#APP
	csrr	a6, 3295
	#NO_APP
	li	a1, 16
	slli	s6, a0, 2
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	a4, 12(sp)                      # 4-byte Folded Spill
	blt	a3, a1, .LBB0_96
# %bb.1:
	li	a1, 32
	blt	a4, a1, .LBB0_96
# %bb.2:
	andi	a1, a4, 1
	bnez	a1, .LBB0_96
# %bb.3:
	andi	a1, t2, 3
	bnez	a1, .LBB0_96
# %bb.4:
	slli	a1, a0, 5
	sw	a1, 144(sp)                     # 4-byte Folded Spill
	addi	a5, a0, -64
	srli	a1, a0, 4
	slli	a7, a4, 3
	slli	t0, a0, 6
	addi	t1, a0, 48
	addi	t3, a0, 32
	addi	t4, a0, 16
	mul	t5, a4, a1
	srli	t1, t1, 4
	add	t6, t0, a6
	srli	t3, t3, 4
	add	s0, t0, a6
	slli	a1, a1, 1
	add	s1, t0, a6
	srli	t4, t4, 4
	add	s2, t0, a6
	slli	t0, t5, 1
	add	a1, s1, a1
	slli	t5, t1, 1
	mul	t1, a4, t1
	add	t5, t6, t5
	slli	t6, t3, 1
	mul	t3, a4, t3
	add	t6, s0, t6
	slli	s0, t4, 1
	mul	t4, a4, t4
	add	t0, t2, t0
	slli	s1, t1, 1
	slli	s3, t3, 1
	addi	t1, a1, 32
	add	s0, s2, s0
	slli	a1, t4, 1
	addi	t3, t5, 32
	add	t4, t2, s1
	addi	t5, t6, 32
	add	t6, t2, s3
	addi	s0, s0, 32
	add	t2, t2, a1
	csrr	s1, tmask
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	add	a1, t0, s6
	lw	a1, 0(a1)
	add	s2, t2, s6
	add	s3, t6, s6
	add	s4, t4, s6
	srli	s5, a1, 16
	sh	a1, -32(t1)
	sh	s5, 0(t1)
	lw	a1, 0(s2)
	addi	a5, a5, 64
	add	t0, t0, a7
	add	t4, t4, a7
	srli	s2, a1, 16
	sh	a1, -32(s0)
	sh	s2, 0(s0)
	lw	a1, 0(s3)
	add	t6, t6, a7
	add	t2, t2, a7
	sltiu	s2, a5, 192
	srli	s3, a1, 16
	sh	a1, -32(t5)
	sh	s3, 0(t5)
	lw	a1, 0(s4)
	addi	t1, t1, 8
	addi	s0, s0, 8
	addi	t5, t5, 8
	srli	s3, a1, 16
	sh	a1, -32(t3)
	sh	s3, 0(t3)
	addi	t3, t3, 8
	vx_pred	s2, s1
	bnez	s2, .LBB0_5
.LBB0_6:                                # %.loopexit
	li	t2, 0
	slti	a1, a3, 16
	#APP
	csrr	a7, 3280
	#NO_APP
	#APP
	csrr	t0, 3282
	#NO_APP
	sw	a2, 8(sp)                       # 4-byte Folded Spill
	slti	a5, a2, 16
	andi	t1, a3, 1
	lw	t6, 176(sp)                     # 4-byte Folded Reload
	andi	t3, t6, 3
	andi	t4, a0, 12
	not	a1, a1
	not	a5, a5
	seqz	t1, t1
	seqz	t3, t3
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	#APP
	csrr	t5, tid
	#NO_APP
	and	a1, a5, a1
	and	a5, t1, t3
	and	a1, a1, a5
	sw	a1, 180(sp)                     # 4-byte Folded Spill
	srli	a5, t5, 1
	slli	a1, t5, 1
	andi	s4, t5, 1
	slli	t5, a5, 7
	andi	t3, a1, 2
	add	a2, a5, t4
	sw	a2, 156(sp)                     # 4-byte Folded Spill
	slli	s4, s4, 2
	sw	a6, 4(sp)                       # 4-byte Folded Spill
	add	t4, a6, t5
	mul	t5, a2, a3
	addi	a2, a2, 2
	slli	a6, t3, 1
	addi	s0, t3, 4
	addi	s5, t3, 8
	addi	s7, t3, 12
	slt	a1, t3, a3
	sw	a1, 152(sp)                     # 4-byte Folded Spill
	addi	a1, t3, 1
	addi	s2, t3, 5
	addi	s6, t3, 9
	addi	s9, t3, 13
	add	t4, t4, s4
	sw	t4, 0(sp)                       # 4-byte Folded Spill
	slli	s10, t5, 1
	addi	t3, a6, 8
	mul	s11, a2, a3
	mv	s4, a2
	addi	a5, a6, 16
	addi	t1, a6, 24
	slt	s3, a1, a3
	add	a4, t6, a6
	slt	s8, s0, a3
	slt	s2, s2, a3
	slt	s5, s5, a3
	slt	s6, s6, a3
	slt	s7, s7, a3
	slt	s1, s9, a3
	add	s0, t6, s10
	slli	s11, s11, 1
	add	s9, t6, t3
	add	a2, t6, a5
	add	t5, t6, t1
	add	t4, t6, s11
	add	a1, a4, s10
	sw	a1, 84(sp)                      # 4-byte Folded Spill
	add	a4, a4, s11
	sw	a4, 56(sp)                      # 4-byte Folded Spill
	add	a1, s9, s10
	sw	a1, 80(sp)                      # 4-byte Folded Spill
	add	s9, s9, s11
	sw	s9, 76(sp)                      # 4-byte Folded Spill
	add	a1, a2, s10
	sw	a1, 72(sp)                      # 4-byte Folded Spill
	add	s10, t5, s10
	sw	s10, 68(sp)                     # 4-byte Folded Spill
	add	a2, a2, s11
	sw	a2, 64(sp)                      # 4-byte Folded Spill
	add	t5, t5, s11
	sw	t5, 60(sp)                      # 4-byte Folded Spill
	addi	ra, a6, 2
	addi	a2, a6, 10
	addi	s9, a6, 18
	addi	s10, a6, 26
	add	s11, s0, a6
	add	a4, s0, t3
	add	a3, s0, a5
	add	t5, s0, t1
	add	a1, s0, ra
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	add	a1, s0, a2
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	add	a1, s0, s9
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	add	s0, s0, s10
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	add	a6, t4, a6
	add	t3, t4, t3
	add	a5, t4, a5
	add	t6, t4, t1
	lw	t1, 8(sp)                       # 4-byte Folded Reload
	add	ra, t4, ra
	sw	ra, 36(sp)                      # 4-byte Folded Spill
	add	a2, t4, a2
	sw	a2, 32(sp)                      # 4-byte Folded Spill
	add	s9, t4, s9
	sw	s9, 24(sp)                      # 4-byte Folded Spill
	add	t4, t4, s10
	sw	t4, 28(sp)                      # 4-byte Folded Spill
	lw	t4, 4(sp)                       # 4-byte Folded Reload
	sw	s11, 176(sp)                    # 4-byte Folded Spill
	andi	a1, s11, 3
	snez	a1, a1
	sw	a6, 168(sp)                     # 4-byte Folded Spill
	andi	a2, a6, 3
	snez	a2, a2
	xori	a6, s3, 1
	or	a1, a6, a1
	sw	a1, 140(sp)                     # 4-byte Folded Spill
	or	a1, a6, a2
	sw	a1, 136(sp)                     # 4-byte Folded Spill
	sw	a4, 172(sp)                     # 4-byte Folded Spill
	andi	a1, a4, 3
	mv	a4, a3
	mv	a3, t5
	snez	a1, a1
	sw	t3, 164(sp)                     # 4-byte Folded Spill
	andi	a2, t3, 3
	snez	a2, a2
	xori	a6, s2, 1
	or	a1, a6, a1
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	or	a1, a6, a2
	sw	a1, 128(sp)                     # 4-byte Folded Spill
	andi	a1, a4, 3
	snez	a1, a1
	sw	a5, 160(sp)                     # 4-byte Folded Spill
	andi	a2, a5, 3
	snez	a2, a2
	xori	a6, s6, 1
	or	a1, a6, a1
	sw	a1, 124(sp)                     # 4-byte Folded Spill
	or	a1, a6, a2
	sw	a1, 120(sp)                     # 4-byte Folded Spill
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	slt	a1, a1, t1
	slt	a2, s4, t1
	lw	a6, 152(sp)                     # 4-byte Folded Reload
	and	a5, a1, a6
	sw	a5, 148(sp)                     # 4-byte Folded Spill
	and	t5, a2, a6
	and	a5, a1, s3
	sw	a5, 116(sp)                     # 4-byte Folded Spill
	and	a5, a2, s3
	sw	a5, 112(sp)                     # 4-byte Folded Spill
	and	s3, a1, s8
	and	s8, a2, s8
	and	a5, a1, s2
	sw	a5, 108(sp)                     # 4-byte Folded Spill
	and	a5, a2, s2
	sw	a5, 104(sp)                     # 4-byte Folded Spill
	and	s11, a1, s5
	and	a5, a1, s6
	sw	a5, 100(sp)                     # 4-byte Folded Spill
	and	s2, a1, s7
	and	a1, a1, s1
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	and	s9, a2, s5
	and	a1, a2, s6
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	and	s0, a2, s7
	and	a2, a2, s1
	sw	a2, 88(sp)                      # 4-byte Folded Spill
	xori	a1, s1, 1
	sw	a3, 156(sp)                     # 4-byte Folded Spill
	andi	a2, a3, 3
	snez	a2, a2
	sw	t6, 152(sp)                     # 4-byte Folded Spill
	andi	a3, t6, 3
	snez	a3, a3
	or	s1, a1, a2
	or	t6, a1, a3
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	andi	s10, a1, 384
	fmv.w.x	fa6, zero
	lw	a1, 0(sp)                       # 4-byte Folded Reload
	addi	a2, a1, 1024
	#APP
	csrr	a3, ng
	#NO_APP
	addi	a1, t4, 16
	sw	a1, 144(sp)                     # 4-byte Folded Spill
	li	s4, 1
	lui	a5, 512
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
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a1)
	add	a1, t4, s5
	sub	a1, a1, a3
	or	a1, a1, a5
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	flw	fs8, 0(a4)
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a1)
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	add	s5, a1, s5
	sub	a1, s5, a3
	or	a1, a1, a5
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
.LBB0_8:                                #   in Loop: Header=BB0_9 Depth=1
	or	a1, t2, s10
	andi	a6, s4, 1
	slli	a1, a1, 2
	add	a1, a2, a1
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
	li	t2, 16
	li	s4, 0
	beqz	a6, .LBB0_91
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	slli	s5, t2, 5
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	bnez	a1, .LBB0_7
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	li	s6, 0
	li	s7, 0
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a1
	li	t3, 1
	beqz	a1, .LBB0_14
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	li	s7, 0
	lw	a6, 140(sp)                     # 4-byte Folded Reload
	vx_split_n	a1, a6
	li	s6, 1
	beqz	a6, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_9 Depth=1
	li	s6, 0
	lw	a6, 84(sp)                      # 4-byte Folded Reload
	lhu	s7, 0(a6)
	li	t3, 1
.LBB0_13:                               # %join_stub163
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	a1
.LBB0_14:                               # %join_stub164
                                        #   in Loop: Header=BB0_9 Depth=1
	add	a1, t4, s5
	vx_join	ra
	vx_split_n	s5, t3
                                        # implicit-def: $f24_f
	beqz	t3, .LBB0_18
# %bb.15:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	lw	a6, 116(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a6
	beqz	a6, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a6, 52(sp)                      # 4-byte Folded Reload
	lh	t3, 0(a6)
	slli	t3, t3, 16
.LBB0_17:                               # %join_stub161
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
	or	a6, t3, s7
	fmv.w.x	fs8, a6
.LBB0_18:                               # %join_stub162
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s5
	vx_split_n	t3, s6
	beqz	s6, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a6, 176(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a6)
.LBB0_20:                               # %join_stub160
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	t3
	li	s5, 0
	li	s6, 0
	vx_split_n	s7, s3
	li	t3, 1
	beqz	s3, .LBB0_24
# %bb.21:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	li	s6, 0
	lw	a6, 132(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a6
	li	s5, 1
	beqz	a6, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_9 Depth=1
	li	s5, 0
	lw	a6, 80(sp)                      # 4-byte Folded Reload
	lhu	s6, 0(a6)
	li	t3, 1
.LBB0_23:                               # %join_stub158
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
.LBB0_24:                               # %join_stub159
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	vx_split_n	s7, t3
                                        # implicit-def: $f25_f
	beqz	t3, .LBB0_28
# %bb.25:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	lw	a6, 108(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a6
	beqz	a6, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a6, 48(sp)                      # 4-byte Folded Reload
	lh	t3, 0(a6)
	slli	t3, t3, 16
.LBB0_27:                               # %join_stub156
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
	or	a6, t3, s6
	fmv.w.x	fs9, a6
.LBB0_28:                               # %join_stub157
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	vx_split_n	t3, s5
	beqz	s5, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_9 Depth=1
	mv	a6, a4
	lw	a4, 172(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a4)
	mv	a4, a6
.LBB0_30:                               # %join_stub155
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	t3
	li	s5, 0
	li	s6, 0
	vx_split_n	s7, t5
	li	t3, 1
	beqz	t5, .LBB0_34
# %bb.31:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	li	s6, 0
	lw	a6, 136(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a6
	li	s5, 1
	beqz	a6, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_9 Depth=1
	li	s5, 0
	lw	a6, 56(sp)                      # 4-byte Folded Reload
	lhu	s6, 0(a6)
	li	t3, 1
.LBB0_33:                               # %join_stub153
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
.LBB0_34:                               # %join_stub154
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	vx_split_n	s7, t3
                                        # implicit-def: $f26_f
	beqz	t3, .LBB0_38
# %bb.35:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	lw	a6, 112(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a6
	beqz	a6, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a6, 36(sp)                      # 4-byte Folded Reload
	lh	t3, 0(a6)
	slli	t3, t3, 16
.LBB0_37:                               # %join_stub151
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
	or	a6, t3, s6
	fmv.w.x	fs10, a6
.LBB0_38:                               # %join_stub152
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	vx_split_n	t3, s5
	beqz	s5, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a6, 168(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a6)
.LBB0_40:                               # %join_stub150
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	t3
	li	s5, 0
	li	s6, 0
	vx_split_n	s7, s8
	li	t3, 1
	beqz	s8, .LBB0_44
# %bb.41:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	li	s6, 0
	lw	a6, 128(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a6
	li	s5, 1
	beqz	a6, .LBB0_43
# %bb.42:                               #   in Loop: Header=BB0_9 Depth=1
	li	s5, 0
	lw	a6, 76(sp)                      # 4-byte Folded Reload
	lhu	s6, 0(a6)
	li	t3, 1
.LBB0_43:                               # %join_stub148
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
.LBB0_44:                               # %join_stub149
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	vx_split_n	s7, t3
                                        # implicit-def: $f27_f
	beqz	t3, .LBB0_48
# %bb.45:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	lw	a6, 104(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a6
	beqz	a6, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a6, 32(sp)                      # 4-byte Folded Reload
	lh	t3, 0(a6)
	slli	t3, t3, 16
.LBB0_47:                               # %join_stub146
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
	or	a6, t3, s6
	fmv.w.x	fs11, a6
.LBB0_48:                               # %join_stub147
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	vx_split_n	t3, s5
	beqz	s5, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a6, 164(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a6)
.LBB0_50:                               # %join_stub145
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	t3
	li	s6, 0
	li	s7, 0
	sub	s5, a1, a3
	fmv.w.x	ft0, zero
	or	a1, s5, a5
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
	vx_split_n	a1, s11
	li	ra, 1
	beqz	s11, .LBB0_54
# %bb.51:                               #   in Loop: Header=BB0_9 Depth=1
	li	ra, 0
	li	s7, 0
	lw	a6, 124(sp)                     # 4-byte Folded Reload
	vx_split_n	t3, a6
	li	s6, 1
	beqz	a6, .LBB0_53
# %bb.52:                               #   in Loop: Header=BB0_9 Depth=1
	li	s6, 0
	lw	a6, 72(sp)                      # 4-byte Folded Reload
	lhu	s7, 0(a6)
	li	ra, 1
.LBB0_53:                               # %join_stub143
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	t3
.LBB0_54:                               # %join_stub144
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	a1
	vx_split_n	a1, ra
                                        # implicit-def: $f24_f
	beqz	ra, .LBB0_58
# %bb.55:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	lw	a6, 100(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a6
	beqz	a6, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a6, 44(sp)                      # 4-byte Folded Reload
	lh	t3, 0(a6)
	slli	t3, t3, 16
.LBB0_57:                               # %join_stub141
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
	or	a6, t3, s7
	fmv.w.x	fs8, a6
.LBB0_58:                               # %join_stub142
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	a1
	vx_split_n	a1, s6
	beqz	s6, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_9 Depth=1
	flw	fs8, 0(a4)
.LBB0_60:                               # %join_stub140
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	a1
	li	a1, 0
	li	s6, 0
	vx_split_n	s7, s2
	li	t3, 1
	beqz	s2, .LBB0_64
# %bb.61:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	li	s6, 0
	vx_split_n	ra, s1
	li	a1, 1
	beqz	s1, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_9 Depth=1
	li	a1, 0
	lw	a6, 68(sp)                      # 4-byte Folded Reload
	lhu	s6, 0(a6)
	li	t3, 1
.LBB0_63:                               # %join_stub138
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
.LBB0_64:                               # %join_stub139
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	vx_split_n	s7, t3
                                        # implicit-def: $f25_f
	beqz	t3, .LBB0_68
# %bb.65:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	lw	a6, 96(sp)                      # 4-byte Folded Reload
	vx_split_n	ra, a6
	beqz	a6, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a6, 40(sp)                      # 4-byte Folded Reload
	lh	t3, 0(a6)
	slli	t3, t3, 16
.LBB0_67:                               # %join_stub136
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
	or	a6, t3, s6
	fmv.w.x	fs9, a6
.LBB0_68:                               # %join_stub137
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	vx_split_n	t3, a1
	beqz	a1, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a1)
.LBB0_70:                               # %join_stub135
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	t3
	li	a1, 0
	li	s6, 0
	vx_split_n	s7, s9
	li	t3, 1
	beqz	s9, .LBB0_74
# %bb.71:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	li	s6, 0
	lw	a6, 120(sp)                     # 4-byte Folded Reload
	vx_split_n	ra, a6
	li	a1, 1
	beqz	a6, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_9 Depth=1
	li	a1, 0
	lw	a6, 64(sp)                      # 4-byte Folded Reload
	lhu	s6, 0(a6)
	li	t3, 1
.LBB0_73:                               # %join_stub133
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
.LBB0_74:                               # %join_stub134
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	vx_split_n	s7, t3
                                        # implicit-def: $f26_f
	beqz	t3, .LBB0_78
# %bb.75:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	lw	a6, 92(sp)                      # 4-byte Folded Reload
	vx_split_n	ra, a6
	beqz	a6, .LBB0_77
# %bb.76:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a6, 24(sp)                      # 4-byte Folded Reload
	lh	t3, 0(a6)
	slli	t3, t3, 16
.LBB0_77:                               # %join_stub131
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
	or	a6, t3, s6
	fmv.w.x	fs10, a6
.LBB0_78:                               # %join_stub132
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	vx_split_n	t3, a1
	beqz	a1, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a1)
.LBB0_80:                               # %join_stub130
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	t3
	li	a1, 0
	li	s6, 0
	vx_split_n	s7, s0
	li	t3, 1
	beqz	s0, .LBB0_84
# %bb.81:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	li	s6, 0
	vx_split_n	ra, t6
	li	a1, 1
	beqz	t6, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_9 Depth=1
	li	a1, 0
	lw	a6, 60(sp)                      # 4-byte Folded Reload
	lhu	s6, 0(a6)
	li	t3, 1
.LBB0_83:                               # %join_stub128
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
.LBB0_84:                               # %join_stub129
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	vx_split_n	s7, t3
                                        # implicit-def: $f27_f
	beqz	t3, .LBB0_88
# %bb.85:                               #   in Loop: Header=BB0_9 Depth=1
	li	t3, 0
	lw	a6, 88(sp)                      # 4-byte Folded Reload
	vx_split_n	ra, a6
	beqz	a6, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a6, 28(sp)                      # 4-byte Folded Reload
	lh	t3, 0(a6)
	slli	t3, t3, 16
.LBB0_87:                               # %join_stub126
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	ra
	or	a6, t3, s6
	fmv.w.x	fs11, a6
.LBB0_88:                               # %join_stub127
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	s7
	vx_split_n	t3, a1
	beqz	a1, .LBB0_90
# %bb.89:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a1)
.LBB0_90:                               # %join_stub125
                                        #   in Loop: Header=BB0_9 Depth=1
	vx_join	t3
	addi	a1, s5, 16
	or	a1, a1, a5
	#APP
	.insn r 11, 1, 2, zero, sp, sp
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	j	.LBB0_8
.LBB0_91:
	#APP
	.insn r 11, 4, 0, zero, a7, t0
	#NO_APP
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	add	a1, a1, t4
	addi	a1, a1, 1024
	csrr	a2, tmask
	lw	t0, 20(sp)                      # 4-byte Folded Reload
	lw	a4, 12(sp)                      # 4-byte Folded Reload
	j	.LBB0_93
.LBB0_92:                               # %join_stub165
                                        #   in Loop: Header=BB0_93 Depth=1
	vx_join	a5
	sltiu	a3, a0, 496
	addi	a0, a0, 16
	addi	a1, a1, 64
	xori	a3, a3, 1
	vx_pred_n	a3, a2
	bnez	a3, .LBB0_95
.LBB0_93:                               # =>This Inner Loop Header: Depth=1
	srli	a6, a0, 5
	andi	a3, a0, 31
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
.LBB0_96:
	addi	a5, a0, 16
	slli	t6, a0, 5
	slli	a7, a0, 1
	addi	a1, a0, 48
	slli	t0, a4, 2
	addi	t5, a0, 32
	srli	t1, a0, 5
	li	s1, 511
	csrr	t3, tmask
	srli	t4, a1, 5
	sw	t6, 144(sp)                     # 4-byte Folded Spill
	add	a1, t6, a6
	srli	t5, t5, 5
	srli	t6, a5, 5
	mul	s4, a4, t1
	slli	s0, t1, 1
	sub	s6, s1, a0
	mul	s5, a4, t4
	slli	s1, t4, 1
	addi	s2, a1, 512
	mul	s7, a4, t5
	slli	s3, t5, 1
	mul	s8, a4, t6
	slli	s4, s4, 1
	slli	s5, s5, 1
	slli	s7, s7, 1
	slli	s8, s8, 1
	add	s4, t2, s4
	add	s9, s5, t2
	add	s5, t2, s7
	add	s8, s8, t2
	slli	t2, t6, 1
	srli	s6, s6, 4
	andi	s6, s6, -4
	add	a1, a1, s6
	addi	s6, s9, 32
	addi	s7, s8, 32
	addi	s8, a1, 516
	slt	s9, a0, a4
	j	.LBB0_98
.LBB0_97:                               # %join_stub
                                        #   in Loop: Header=BB0_98 Depth=1
	vx_join	a1
	add	a1, s2, s1
	add	s6, s6, t0
	addi	s2, s2, 4
	addi	t4, t4, 2
	add	s5, s5, t0
	addi	t5, t5, 2
	add	s7, s7, t0
	addi	t6, t6, 2
	add	s4, s4, t0
	addi	t1, t1, 2
	sh	s11, 0(a1)
	xor	a1, s2, s8
	seqz	a1, a1
	vx_pred_n	a1, t3
	bnez	a1, .LBB0_6
.LBB0_98:                               # =>This Inner Loop Header: Depth=1
	li	s11, 0
	slt	a1, t1, a3
	and	s10, s9, a1
	vx_split_n	a1, s10
	beqz	s10, .LBB0_100
# %bb.99:                               #   in Loop: Header=BB0_98 Depth=1
	add	s10, s4, a7
	lh	s11, 0(s10)
.LBB0_100:                              # %join_stub124
                                        #   in Loop: Header=BB0_98 Depth=1
	vx_join	a1
	li	ra, 0
	slt	s10, a5, a4
	add	a1, s2, s0
	sh	s11, -512(a1)
	slt	a1, t6, a3
	and	s11, s10, a1
	vx_split_n	a1, s11
	beqz	s11, .LBB0_102
# %bb.101:                              #   in Loop: Header=BB0_98 Depth=1
	add	s11, s7, a7
	lh	ra, 0(s11)
.LBB0_102:                              # %join_stub123
                                        #   in Loop: Header=BB0_98 Depth=1
	vx_join	a1
	li	a1, 0
	add	s11, s2, t2
	sh	ra, 0(s11)
	slt	s11, t5, a3
	and	ra, s9, s11
	vx_split_n	s11, ra
	beqz	ra, .LBB0_104
# %bb.103:                              #   in Loop: Header=BB0_98 Depth=1
	add	a1, s5, a7
	lh	a1, 0(a1)
.LBB0_104:                              # %join_stub122
                                        #   in Loop: Header=BB0_98 Depth=1
	vx_join	s11
	li	s11, 0
	add	ra, s2, s3
	sh	a1, -512(ra)
	slt	a1, t4, a3
	and	s10, s10, a1
	vx_split_n	a1, s10
	beqz	s10, .LBB0_97
# %bb.105:                              #   in Loop: Header=BB0_98 Depth=1
	add	s10, s6, a7
	lh	s11, 0(s10)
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
