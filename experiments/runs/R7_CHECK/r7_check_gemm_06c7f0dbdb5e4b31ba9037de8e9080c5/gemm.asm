	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -240
	sw	ra, 236(sp)                     # 4-byte Folded Spill
	sw	a0, 196(sp)
	lw	a2, 0(a0)
	lw	a1, 8(a0)
	lw	t1, 16(a0)
	lw	ra, 24(a0)
	lw	a3, 28(a0)
	lw	a6, 32(a0)
	sw	a2, 72(sp)                      # 4-byte Folded Spill
	sw	a2, 192(sp)
	sw	a1, 188(sp)
	sw	t1, 184(sp)
	sw	ra, 180(sp)
	sw	a3, 176(sp)
	sw	a6, 172(sp)
	#APP
	csrr	a4, 3286
	#NO_APP
	sw	a4, 168(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 164(sp)
	#APP
	csrr	t3, 3283
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	li	a2, 127
	slli	t4, t3, 2
	sub	a5, a2, t3
	add	a2, a7, t4
	srli	a5, a5, 4
	sw	a7, 76(sp)                      # 4-byte Folded Spill
	add	a7, t4, a7
	slli	a5, a5, 6
	add	a5, a5, a7
	addi	a5, a5, 64
	csrr	a7, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	addi	a2, a2, 64
	xor	t0, a2, a5
	seqz	t0, t0
	vx_pred_n	t0, a7
	beqz	t0, .LBB0_1
# %bb.2:
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	addi	a2, a6, 15
	sw	a5, 156(sp)                     # 4-byte Folded Spill
	sw	a7, 152(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a5, a7
	#NO_APP
	slli	a5, a0, 3
	li	a7, 15
	andi	t5, t3, 7
	srli	s0, t3, 3
	bge	a7, a2, .LBB0_115
# %bb.3:
	sw	t1, 8(sp)                       # 4-byte Folded Spill
	li	s6, 0
	srai	a7, a2, 31
	lui	s10, 524288
	lw	t6, 76(sp)                      # 4-byte Folded Reload
	addi	s1, t6, 512
	addi	s2, t6, 768
	andi	s8, t3, 12
	slli	s3, a4, 4
	slli	a4, t3, 5
	sw	t4, 4(sp)                       # 4-byte Folded Spill
	andi	s4, t4, 4
	or	t2, t5, a5
	srli	s5, t5, 1
	addi	a5, t3, -64
	sw	a5, 64(sp)                      # 4-byte Folded Spill
	slli	s7, t5, 1
	addi	a5, t3, 48
	slli	a0, a0, 4
	slli	t0, a3, 5
	sw	t0, 60(sp)                      # 4-byte Folded Spill
	slli	s9, a3, 4
	mul	t0, a3, s0
	addi	t1, t3, 32
	mv	t4, t3
	slli	t3, t3, 1
	sw	t4, 132(sp)                     # 4-byte Folded Spill
	addi	t4, t4, 16
	srli	a7, a7, 28
	addi	s10, s10, -8
	sw	s3, 0(sp)                       # 4-byte Folded Spill
	sw	s8, 68(sp)                      # 4-byte Folded Spill
	or	s3, s8, s3
	sw	s3, 56(sp)                      # 4-byte Folded Spill
	andi	a4, a4, 384
	srli	s3, a5, 3
	slli	t0, t0, 1
	srli	t1, t1, 3
	add	t3, t3, t6
	srli	t4, t4, 3
	add	a2, a2, a7
	add	a4, t6, a4
	sw	a4, 52(sp)                      # 4-byte Folded Spill
	mul	a4, a3, s3
	add	t0, t0, a0
	mul	a5, a3, t1
	addi	a7, t3, 608
	sw	a7, 48(sp)                      # 4-byte Folded Spill
	mul	a7, a3, t4
	srai	a2, a2, 4
	sw	a2, 44(sp)                      # 4-byte Folded Spill
	slli	a4, a4, 1
	add	t6, a1, t0
	slli	a5, a5, 1
	slli	a7, a7, 1
	add	a4, a4, a0
	add	a5, a5, a0
	add	a0, a7, a0
	add	s8, a1, a4
	add	a7, a1, a5
	add	a4, a1, a0
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
	sw	s0, 128(sp)                     # 4-byte Folded Spill
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	j	.LBB0_5
.LBB0_4:                                # %join_stub150
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a0
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	slli	a0, a0, 4
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	slli	a2, a2, 2
	addi	s6, s6, 1
	addi	s0, s0, 16
	lw	a5, 60(sp)                      # 4-byte Folded Reload
	add	s8, s8, a5
	addi	s3, s3, 16
	add	t6, t6, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	lw	a4, 152(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a4
	#NO_APP
	andi	a0, a0, -32
	lw	a7, 52(sp)                      # 4-byte Folded Reload
	add	a0, a7, a0
	add	a0, a0, a2
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, a1, a4
	#NO_APP
	lw	a7, 100(sp)                     # 4-byte Folded Reload
	add	a7, a7, a5
	addi	t1, t1, 16
	lw	a4, 96(sp)                      # 4-byte Folded Reload
	add	a4, a4, a5
	addi	t4, t4, 16
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	beq	s6, a0, .LBB0_116
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_16 Depth 2
                                        #     Child Loop BB0_66 Depth 2
	sw	s6, 124(sp)                     # 4-byte Folded Spill
	slli	a0, s6, 4
	csrr	a1, tmask
	sw	t4, 112(sp)                     # 4-byte Folded Spill
	mv	a2, t4
	sw	a4, 96(sp)                      # 4-byte Folded Spill
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	sw	t1, 116(sp)                     # 4-byte Folded Spill
	mv	t0, t1
	sw	a7, 100(sp)                     # 4-byte Folded Spill
	mv	t1, a7
	sw	t6, 108(sp)                     # 4-byte Folded Spill
	mv	t3, t6
	sw	s3, 120(sp)                     # 4-byte Folded Spill
	mv	t4, s3
	sw	s8, 104(sp)                     # 4-byte Folded Spill
	mv	t6, s8
	sw	s0, 92(sp)                      # 4-byte Folded Spill
	mv	s3, s0
	lw	s6, 64(sp)                      # 4-byte Folded Reload
	j	.LBB0_7
.LBB0_6:                                # %join_stub198
                                        #   in Loop: Header=BB0_7 Depth=2
	vx_join	a7
	sh	s8, 0(a5)
	addi	a7, s6, 64
	addi	s3, s3, 8
	add	t6, t6, s9
	addi	t4, t4, 8
	add	t3, t3, s9
	add	t1, t1, s9
	addi	t0, t0, 8
	addi	a5, a5, 128
	add	a4, a4, s9
	sltu	s0, a7, s6
	xori	s0, s0, 1
	addi	a2, a2, 8
	vx_pred_n	s0, a1
	mv	s6, a7
	bnez	s0, .LBB0_15
.LBB0_7:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a7, 0
	slt	s0, t2, a3
	slt	s8, s3, a6
	and	s11, s0, s8
	vx_split_n	s8, s11
	beqz	s11, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=2
	add	a7, t3, s7
	lh	a7, 0(a7)
.LBB0_9:                                # %join_stub201
                                        #   in Loop: Header=BB0_7 Depth=2
	vx_join	s8
	li	s8, 0
	sh	a7, -96(a5)
	slt	a7, a2, a6
	and	s11, s0, a7
	vx_split_n	a7, s11
	beqz	s11, .LBB0_11
# %bb.10:                               #   in Loop: Header=BB0_7 Depth=2
	add	s8, a4, s7
	lh	s8, 0(s8)
.LBB0_11:                               # %join_stub200
                                        #   in Loop: Header=BB0_7 Depth=2
	vx_join	a7
	li	a7, 0
	sh	s8, -64(a5)
	slt	s8, t0, a6
	and	s11, s0, s8
	vx_split_n	s8, s11
	beqz	s11, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_7 Depth=2
	add	a7, t1, s7
	lh	a7, 0(a7)
.LBB0_13:                               # %join_stub199
                                        #   in Loop: Header=BB0_7 Depth=2
	vx_join	s8
	li	s8, 0
	sh	a7, -32(a5)
	slt	a7, t4, a6
	and	s0, s0, a7
	vx_split_n	a7, s0
	beqz	s0, .LBB0_6
# %bb.14:                               #   in Loop: Header=BB0_7 Depth=2
	add	s0, t6, s7
	lh	s8, 0(s0)
	j	.LBB0_6
.LBB0_15:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a2
	#NO_APP
	#APP
	csrr	a4, tid
	#NO_APP
	addi	t0, a0, 1
	srli	a2, a4, 1
	andi	a1, a4, 1
	sw	a4, 88(sp)                      # 4-byte Folded Spill
	slli	t4, a4, 1
	lw	a4, 68(sp)                      # 4-byte Folded Reload
	add	a4, a2, a4
	addi	a5, a1, 2
	addi	a7, a1, 4
	addi	t1, a1, 6
	lw	t3, 56(sp)                      # 4-byte Folded Reload
	add	a2, a2, t3
	andi	t3, t4, 2
	slli	a4, a4, 3
	mul	t4, a2, a6
	addi	t6, t3, 4
	addi	s3, a2, 2
	or	s0, t3, a0
	sw	s0, 136(sp)                     # 4-byte Folded Spill
	or	s0, a4, a1
	addi	s6, a4, 16
	or	s8, a4, a5
	or	s11, a4, a7
	or	ra, a4, t1
	slli	t4, t4, 1
	slli	s0, s0, 2
	or	a5, s6, a5
	or	a7, s6, a7
	or	t1, s6, t1
	sw	a1, 84(sp)                      # 4-byte Folded Spill
	or	s6, s6, a1
	slli	s8, s8, 2
	lw	a4, 76(sp)                      # 4-byte Folded Reload
	add	s0, a4, s0
	slli	s6, s6, 2
	add	s8, a4, s8
	slli	a5, a5, 2
	add	s6, a4, s6
	add	a5, a4, a5
	flw	ft0, 0(s0)
	flw	ft1, 0(s6)
	flw	ft2, 0(s8)
	flw	ft3, 0(a5)
	mul	a5, s3, a6
	slli	s11, s11, 2
	slli	ra, ra, 2
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	add	s6, s0, t4
	slli	a5, a5, 1
	add	s11, a4, s11
	slli	a7, a7, 2
	add	ra, a4, ra
	slli	t1, t1, 2
	add	a5, s0, a5
	sw	a5, 160(sp)                     # 4-byte Folded Spill
	add	a7, a4, a7
	add	t1, a4, t1
	flw	ft4, 0(s11)
	flw	ft5, 0(a7)
	flw	ft6, 0(ra)
	flw	ft7, 0(t1)
	or	a4, t3, t0
	or	s0, t6, a0
	or	a0, t6, t0
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	lw	a7, 128(sp)                     # 4-byte Folded Reload
	lw	a5, 132(sp)                     # 4-byte Folded Reload
.LBB0_16:                               #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	t0, a5, s10
	andi	t1, a7, 4
	andi	t3, a7, 3
	or	t1, t1, s5
	or	t3, t3, s4
	slli	t1, t1, 3
	or	t1, t1, t3
	sltiu	t3, a5, 48
	addi	a5, a5, 16
	or	t0, t0, t5
	slli	t0, t0, 1
	add	t0, s1, t0
	lh	t0, 0(t0)
	addi	a7, a7, 2
	slli	t1, t1, 1
	add	t1, s2, t1
	sh	t0, 0(t1)
	vx_pred	t3, a0
	bnez	t3, .LBB0_16
# %bb.17:                               #   in Loop: Header=BB0_5 Depth=1
	li	a0, 0
	li	t0, 0
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	slt	t3, a2, a1
	lw	a2, 156(sp)                     # 4-byte Folded Reload
	lw	a5, 152(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a2, a5
	#NO_APP
	lw	t6, 136(sp)                     # 4-byte Folded Reload
	slt	t1, t6, a6
	li	a7, 1
	and	a5, t3, t1
	vx_split_n	a2, a5
	slt	s8, a4, a6
	slli	t6, t6, 1
	beqz	a5, .LBB0_23
# %bb.18:                               #   in Loop: Header=BB0_5 Depth=1
	li	a0, 0
	xori	t4, s8, 1
	vx_split_n	a5, s8
	beqz	s8, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_5 Depth=1
	add	a0, s6, t6
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	andi	a0, a0, 3
	snez	t4, a0
	li	a0, 1
.LBB0_20:                               # %join_stub196
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	li	a7, 0
	li	t0, 0
	vx_split_n	a5, t4
	beqz	t4, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_5 Depth=1
	li	a0, 0
	add	a7, s6, t6
	lhu	t0, 0(a7)
	li	a7, 1
.LBB0_22:                               # %join_stub195
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
.LBB0_23:                               # %join_stub197
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	vx_split_n	a2, a7
                                        # implicit-def: $f24_f
	beqz	a7, .LBB0_27
# %bb.24:                               #   in Loop: Header=BB0_5 Depth=1
	li	a7, 0
	and	t4, t3, s8
	vx_split_n	a5, t4
	beqz	t4, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_5 Depth=1
	slli	a7, a4, 1
	add	a7, s6, a7
	lh	a7, 0(a7)
	slli	a7, a7, 16
.LBB0_26:                               # %join_stub193
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	or	a5, a7, t0
	fmv.w.x	fs8, a5
.LBB0_27:                               # %join_stub194
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	vx_split_n	a2, a0
	beqz	a0, .LBB0_29
# %bb.28:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a0)
.LBB0_29:                               # %join_stub192
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	li	t4, 0
	li	a2, 0
	slt	a0, s0, a6
	li	a7, 1
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	slt	t0, a1, a6
	and	a5, t3, a0
	vx_split_n	s11, a5
	sw	s0, 80(sp)                      # 4-byte Folded Spill
	slli	ra, s0, 1
	beqz	a5, .LBB0_35
# %bb.30:                               #   in Loop: Header=BB0_5 Depth=1
	li	t4, 0
	xori	s0, t0, 1
	vx_split_n	a2, t0
	beqz	t0, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_5 Depth=1
	add	a5, s6, ra
	sw	a5, 36(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 3
	snez	s0, a5
	li	t4, 1
.LBB0_32:                               # %join_stub190
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	li	a7, 0
	li	a2, 0
	vx_split_n	a5, s0
	beqz	s0, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_5 Depth=1
	li	t4, 0
	add	a2, s6, ra
	lhu	a2, 0(a2)
	li	a7, 1
.LBB0_34:                               # %join_stub189
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
.LBB0_35:                               # %join_stub191
                                        #   in Loop: Header=BB0_5 Depth=1
	sw	s6, 144(sp)                     # 4-byte Folded Spill
	vx_join	s11
	vx_split_n	s0, a7
                                        # implicit-def: $f25_f
	beqz	a7, .LBB0_39
# %bb.36:                               #   in Loop: Header=BB0_5 Depth=1
	li	a7, 0
	and	s6, t3, t0
	vx_split_n	a5, s6
	beqz	s6, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a7, 148(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 1
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	add	a7, a1, a7
	lh	a7, 0(a7)
	slli	a7, a7, 16
.LBB0_38:                               # %join_stub187
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	or	a2, a7, a2
	fmv.w.x	fs9, a2
.LBB0_39:                               # %join_stub188
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	s0
	vx_split_n	a2, t4
	lw	s6, 144(sp)                     # 4-byte Folded Reload
	beqz	t4, .LBB0_41
# %bb.40:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a5, 36(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a5)
.LBB0_41:                               # %join_stub186
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	li	a2, 0
	li	s11, 0
	lw	a5, 140(sp)                     # 4-byte Folded Reload
	slt	t4, s3, a5
	and	a5, t4, t1
	vx_split_n	a1, a5
	li	a7, 1
	beqz	a5, .LBB0_47
# %bb.42:                               #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	xori	t1, s8, 1
	vx_split_n	a5, s8
	beqz	s8, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	add	a2, a2, t6
	sw	a2, 32(sp)                      # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	t1, a2
	li	a2, 1
.LBB0_44:                               # %join_stub184
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	li	a7, 0
	li	s11, 0
	vx_split_n	a5, t1
	beqz	t1, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	lw	a7, 160(sp)                     # 4-byte Folded Reload
	add	t6, a7, t6
	lhu	s11, 0(t6)
	li	a7, 1
.LBB0_46:                               # %join_stub183
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
.LBB0_47:                               # %join_stub185
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	vx_split_n	a1, a7
                                        # implicit-def: $f26_f
	beqz	a7, .LBB0_51
# %bb.48:                               #   in Loop: Header=BB0_5 Depth=1
	li	a7, 0
	and	t1, t4, s8
	vx_split_n	a5, t1
	beqz	t1, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_5 Depth=1
	slli	a7, a4, 1
	lw	t1, 160(sp)                     # 4-byte Folded Reload
	add	a7, t1, a7
	lh	a7, 0(a7)
	slli	a7, a7, 16
.LBB0_50:                               # %join_stub181
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	or	a5, a7, s11
	fmv.w.x	fs10, a5
.LBB0_51:                               # %join_stub182
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	vx_split_n	a1, a2
	beqz	a2, .LBB0_53
# %bb.52:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a2, 32(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a2)
.LBB0_53:                               # %join_stub180
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	li	a1, 0
	li	a2, 0
	and	a5, t4, a0
	vx_split_n	a0, a5
	li	a7, 1
	beqz	a5, .LBB0_59
# %bb.54:                               #   in Loop: Header=BB0_5 Depth=1
	li	a1, 0
	xori	t1, t0, 1
	vx_split_n	a2, t0
	beqz	t0, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	add	a1, a1, ra
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	t1, a1
	li	a1, 1
.LBB0_56:                               # %join_stub178
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	li	a7, 0
	li	a2, 0
	vx_split_n	a5, t1
	beqz	t1, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_5 Depth=1
	li	a1, 0
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	add	ra, a2, ra
	lhu	a2, 0(ra)
	li	a7, 1
.LBB0_58:                               # %join_stub177
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
.LBB0_59:                               # %join_stub179
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a0
	vx_split_n	a0, a7
                                        # implicit-def: $f27_f
	beqz	a7, .LBB0_63
# %bb.60:                               #   in Loop: Header=BB0_5 Depth=1
	li	a7, 0
	and	t0, t4, t0
	vx_split_n	a5, t0
	beqz	t0, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a7, 148(sp)                     # 4-byte Folded Reload
	slli	a7, a7, 1
	lw	t0, 160(sp)                     # 4-byte Folded Reload
	add	a7, t0, a7
	lh	a7, 0(a7)
	slli	a7, a7, 16
.LBB0_62:                               # %join_stub175
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	or	a2, a7, a2
	fmv.w.x	fs11, a2
.LBB0_63:                               # %join_stub176
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a0
	vx_split_n	a0, a1
	beqz	a1, .LBB0_65
# %bb.64:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a1)
.LBB0_65:                               # %join_stub174
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a0
	#APP
	csrr	a0, ng
	#NO_APP
	sub	a1, s2, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a2
	#NO_APP
	csrr	a0, tmask
	lw	a2, 128(sp)                     # 4-byte Folded Reload
	lw	a7, 132(sp)                     # 4-byte Folded Reload
.LBB0_66:                               #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	and	a5, a7, s10
	andi	t0, a2, 4
	andi	t1, a2, 3
	or	t0, t0, s5
	or	t1, t1, s4
	slli	t0, t0, 3
	or	t0, t0, t1
	sltiu	t1, a7, 48
	addi	a7, a7, 16
	add	a5, a5, t5
	slli	a5, a5, 1
	add	a5, a5, s1
	lh	a5, 128(a5)
	addi	a2, a2, 2
	slli	t0, t0, 1
	add	t0, s2, t0
	sh	a5, 0(t0)
	vx_pred	t1, a0
	bnez	t1, .LBB0_66
# %bb.67:                               #   in Loop: Header=BB0_5 Depth=1
	li	a0, 0
	li	a2, 0
	lw	a5, 156(sp)                     # 4-byte Folded Reload
	lw	a7, 152(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a5, a7
	#NO_APP
	lw	s3, 136(sp)                     # 4-byte Folded Reload
	addi	s3, s3, 8
	addi	a4, a4, 8
	li	s0, 1
	slt	t1, s3, a6
	slt	t6, a4, a6
	and	a5, t3, t1
	vx_split_n	t0, a5
	slli	s8, s3, 1
	beqz	a5, .LBB0_73
# %bb.68:                               #   in Loop: Header=BB0_5 Depth=1
	li	a0, 0
	xori	a7, t6, 1
	vx_split_n	a2, t6
	beqz	t6, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_5 Depth=1
	add	a0, s6, s8
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	andi	a0, a0, 3
	snez	a7, a0
	li	a0, 1
.LBB0_70:                               # %join_stub172
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	li	s0, 0
	li	a2, 0
	vx_split_n	a5, a7
	beqz	a7, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_5 Depth=1
	li	a0, 0
	add	a2, s6, s8
	lhu	a2, 0(a2)
	li	s0, 1
.LBB0_72:                               # %join_stub171
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
.LBB0_73:                               # %join_stub173
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	t0
	vx_split_n	a7, s0
                                        # implicit-def: $f24_f
	beqz	s0, .LBB0_77
# %bb.74:                               #   in Loop: Header=BB0_5 Depth=1
	li	t0, 0
	and	s0, t3, t6
	vx_split_n	a5, s0
	beqz	s0, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_5 Depth=1
	slli	t0, a4, 1
	add	t0, s6, t0
	lh	t0, 0(t0)
	slli	t0, t0, 16
.LBB0_76:                               # %join_stub169
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	or	a2, t0, a2
	fmv.w.x	fs8, a2
.LBB0_77:                               # %join_stub170
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a7
	vx_split_n	a2, a0
	beqz	a0, .LBB0_79
# %bb.78:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a0)
.LBB0_79:                               # %join_stub168
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	li	ra, 0
	li	a2, 0
	lw	s3, 80(sp)                      # 4-byte Folded Reload
	addi	s3, s3, 8
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 8
	li	a7, 1
	slt	s11, s3, a6
	slt	t0, a0, a6
	and	a5, t3, s11
	vx_split_n	s0, a5
	slli	s3, s3, 1
	beqz	a5, .LBB0_85
# %bb.80:                               #   in Loop: Header=BB0_5 Depth=1
	li	ra, 0
	xori	a5, t0, 1
	vx_split_n	a2, t0
	beqz	t0, .LBB0_82
# %bb.81:                               #   in Loop: Header=BB0_5 Depth=1
	add	a5, s6, s3
	sw	a5, 20(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 3
	snez	a5, a5
	li	ra, 1
.LBB0_82:                               # %join_stub166
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	li	a7, 0
	li	a2, 0
	vx_split_n	s6, a5
	beqz	a5, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_5 Depth=1
	li	ra, 0
	lw	a2, 144(sp)                     # 4-byte Folded Reload
	add	a2, a2, s3
	lhu	a2, 0(a2)
	li	a7, 1
.LBB0_84:                               # %join_stub165
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	s6
	lw	s6, 144(sp)                     # 4-byte Folded Reload
.LBB0_85:                               # %join_stub167
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	s0
	vx_split_n	s0, a7
                                        # implicit-def: $f25_f
	beqz	a7, .LBB0_89
# %bb.86:                               #   in Loop: Header=BB0_5 Depth=1
	li	a7, 0
	and	t3, t3, t0
	vx_split_n	a5, t3
	beqz	t3, .LBB0_88
# %bb.87:                               #   in Loop: Header=BB0_5 Depth=1
	slli	a7, a0, 1
	add	a7, s6, a7
	lh	a7, 0(a7)
	slli	a7, a7, 16
.LBB0_88:                               # %join_stub163
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	or	a2, a7, a2
	fmv.w.x	fs9, a2
.LBB0_89:                               # %join_stub164
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	s0
	vx_split_n	a2, ra
	beqz	ra, .LBB0_91
# %bb.90:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a5, 20(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a5)
.LBB0_91:                               # %join_stub162
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	li	a2, 0
	li	t3, 0
	and	a5, t4, t1
	vx_split_n	t1, a5
	li	a7, 1
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	beqz	a5, .LBB0_97
# %bb.92:                               #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	xori	a5, t6, 1
	vx_split_n	a7, t6
	beqz	t6, .LBB0_94
# %bb.93:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	add	a2, a2, s8
	sw	a2, 16(sp)                      # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	a5, a2
	li	a2, 1
.LBB0_94:                               # %join_stub160
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a7
	li	a7, 0
	li	t3, 0
	vx_split_n	s0, a5
	beqz	a5, .LBB0_96
# %bb.95:                               #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	lw	a5, 160(sp)                     # 4-byte Folded Reload
	add	s8, a5, s8
	lhu	t3, 0(s8)
	li	a7, 1
.LBB0_96:                               # %join_stub159
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	s0
.LBB0_97:                               # %join_stub161
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	t1
	vx_split_n	t1, a7
                                        # implicit-def: $f26_f
	lw	s6, 124(sp)                     # 4-byte Folded Reload
	lw	s8, 104(sp)                     # 4-byte Folded Reload
	beqz	a7, .LBB0_101
# %bb.98:                               #   in Loop: Header=BB0_5 Depth=1
	li	a7, 0
	and	t6, t4, t6
	vx_split_n	a5, t6
	beqz	t6, .LBB0_100
# %bb.99:                               #   in Loop: Header=BB0_5 Depth=1
	slli	a4, a4, 1
	lw	a7, 160(sp)                     # 4-byte Folded Reload
	add	a4, a7, a4
	lh	a7, 0(a4)
	slli	a7, a7, 16
.LBB0_100:                              # %join_stub157
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	or	a4, a7, t3
	fmv.w.x	fs10, a4
.LBB0_101:                              # %join_stub158
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	t1
	vx_split_n	a4, a2
	lw	t6, 108(sp)                     # 4-byte Folded Reload
	beqz	a2, .LBB0_103
# %bb.102:                              #   in Loop: Header=BB0_5 Depth=1
	lw	a2, 16(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a2)
.LBB0_103:                              # %join_stub156
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a4
	li	a2, 0
	li	t1, 0
	and	a5, t4, s11
	vx_split_n	a4, a5
	li	a7, 1
	lw	s0, 92(sp)                      # 4-byte Folded Reload
	beqz	a5, .LBB0_109
# %bb.104:                              #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	xori	a5, t0, 1
	vx_split_n	a7, t0
	beqz	t0, .LBB0_106
# %bb.105:                              #   in Loop: Header=BB0_5 Depth=1
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	add	a2, a2, s3
	sw	a2, 12(sp)                      # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	a5, a2
	li	a2, 1
.LBB0_106:                              # %join_stub154
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a7
	li	a7, 0
	li	t1, 0
	vx_split_n	t3, a5
	beqz	a5, .LBB0_108
# %bb.107:                              #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	lw	a5, 160(sp)                     # 4-byte Folded Reload
	add	s3, a5, s3
	lhu	t1, 0(s3)
	li	a7, 1
.LBB0_108:                              # %join_stub153
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	t3
.LBB0_109:                              # %join_stub155
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a4
	vx_split_n	a4, a7
                                        # implicit-def: $f27_f
	lw	s3, 120(sp)                     # 4-byte Folded Reload
	beqz	a7, .LBB0_113
# %bb.110:                              #   in Loop: Header=BB0_5 Depth=1
	li	a7, 0
	and	t0, t4, t0
	vx_split_n	a5, t0
	beqz	t0, .LBB0_112
# %bb.111:                              #   in Loop: Header=BB0_5 Depth=1
	slli	a0, a0, 1
	lw	a7, 160(sp)                     # 4-byte Folded Reload
	add	a0, a7, a0
	lh	a7, 0(a0)
	slli	a7, a7, 16
.LBB0_112:                              # %join_stub151
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	or	a0, a7, t1
	fmv.w.x	fs11, a0
.LBB0_113:                              # %join_stub152
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a4
	vx_split_n	a0, a2
	lw	t1, 116(sp)                     # 4-byte Folded Reload
	lw	t4, 112(sp)                     # 4-byte Folded Reload
	beqz	a2, .LBB0_4
# %bb.114:                              #   in Loop: Header=BB0_5 Depth=1
	lw	a2, 12(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a2)
	j	.LBB0_4
.LBB0_115:
	slli	a0, a4, 4
	or	t2, t5, a5
	j	.LBB0_117
.LBB0_116:                              # %.loopexit.loopexit
	lw	t1, 8(sp)                       # 4-byte Folded Reload
	lw	t3, 132(sp)                     # 4-byte Folded Reload
	lw	t4, 4(sp)                       # 4-byte Folded Reload
	lw	s0, 128(sp)                     # 4-byte Folded Reload
	lw	a0, 0(sp)                       # 4-byte Folded Reload
.LBB0_117:                              # %.loopexit
	lw	a7, 76(sp)                      # 4-byte Folded Reload
	add	a7, a7, t4
	add	a0, s0, a0
	slli	a1, t2, 2
	li	a2, 127
	sub	a5, a2, t3
	mul	a2, a3, a0
	slli	a2, a2, 2
	add	a2, a2, a1
	slli	a1, a3, 3
	add	a2, t1, a2
	csrr	a4, tmask
	srli	a5, a5, 3
	andi	a5, a5, -2
	add	a5, a0, a5
	addi	a5, a5, 2
	slt	a3, t2, a3
	j	.LBB0_119
.LBB0_118:                              # %join_stub
                                        #   in Loop: Header=BB0_119 Depth=1
	vx_join	a6
	addi	a7, a7, 64
	add	a2, a2, a1
	addi	a0, a0, 2
	xor	a6, a0, a5
	seqz	a6, a6
	vx_pred_n	a6, a4
	bnez	a6, .LBB0_121
.LBB0_119:                              # =>This Inner Loop Header: Depth=1
	slt	a6, a0, ra
	and	t0, a3, a6
	vx_split_n	a6, t0
	beqz	t0, .LBB0_118
# %bb.120:                              #   in Loop: Header=BB0_119 Depth=1
	flw	fa5, 0(a7)
	fsw	fa5, 0(a2)
	j	.LBB0_118
.LBB0_121:
	lw	ra, 236(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 240
	ret
.Lfunc_end0:
	.size	gemm, .Lfunc_end0-gemm
                                        # -- End function
	.globl	__vx_kentry_gemm
	.type	__vx_kentry_gemm,@function
.set __vx_kentry_gemm, gemm
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym gemm
