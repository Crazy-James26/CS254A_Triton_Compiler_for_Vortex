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
	sw	a0, 200(sp)
	lw	a3, 0(a0)
	lw	a1, 8(a0)
	lw	t1, 16(a0)
	lw	a2, 24(a0)
	lw	s4, 28(a0)
	lw	a7, 32(a0)
	sw	a3, 56(sp)                      # 4-byte Folded Spill
	sw	a3, 196(sp)
	sw	a1, 192(sp)
	sw	t1, 188(sp)
	sw	a2, 184(sp)
	sw	s4, 180(sp)
	sw	a7, 176(sp)
	#APP
	csrr	a4, 3286
	#NO_APP
	sw	a4, 172(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 168(sp)
	#APP
	csrr	t5, 3283
	#NO_APP
	#APP
	csrr	a6, 3295
	#NO_APP
	li	a3, 127
	slli	t3, t5, 2
	sub	a5, a3, t5
	add	a3, a6, t3
	srli	a5, a5, 4
	sw	a6, 60(sp)                      # 4-byte Folded Spill
	add	a6, t3, a6
	slli	a5, a5, 6
	add	a5, a5, a6
	addi	a5, a5, 64
	csrr	a6, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	t0, a3, a5
	seqz	t0, t0
	vx_pred_n	t0, a6
	beqz	t0, .LBB0_1
# %bb.2:
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	addi	a3, a7, 63
	sw	a5, 96(sp)                      # 4-byte Folded Spill
	sw	a6, 92(sp)                      # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	slli	a5, a0, 3
	li	a6, 63
	andi	s5, t5, 7
	srli	t2, t5, 3
	bge	a6, a3, .LBB0_65
# %bb.3:
	sw	t1, 20(sp)                      # 4-byte Folded Spill
	srai	a6, a3, 31
	lw	t6, 60(sp)                      # 4-byte Folded Reload
	addi	s0, t6, 512
	andi	s10, t5, 12
	slli	s8, a4, 4
	slli	a4, t5, 5
	or	s6, s5, a5
	srli	s2, s5, 1
	addi	s3, t2, 2
	addi	a5, t3, 192
	sw	a5, 40(sp)                      # 4-byte Folded Spill
	addi	a5, t5, 48
	slli	s5, s5, 1
	slli	a0, a0, 4
	slli	t0, s4, 7
	sw	t0, 36(sp)                      # 4-byte Folded Spill
	mv	s1, t3
	slli	s7, s4, 4
	addi	t0, t5, 32
	addi	t1, t5, 16
	mul	t3, s4, t2
	li	t4, 511
	srli	a6, a6, 26
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	sw	s10, 44(sp)                     # 4-byte Folded Spill
	or	s8, s10, s8
	sw	s8, 32(sp)                      # 4-byte Folded Spill
	andi	a4, a4, 384
	srli	s8, a5, 3
	srli	s10, t0, 3
	srli	t1, t1, 3
	slli	t3, t3, 1
	sw	t5, 16(sp)                      # 4-byte Folded Spill
	sub	a5, t4, t5
	add	a3, a3, a6
	add	a4, t6, a4
	sw	a4, 28(sp)                      # 4-byte Folded Spill
	mul	a4, s4, s8
	mul	a6, s4, s10
	mul	t0, s4, t1
	add	t3, t3, a0
	srli	a5, a5, 6
	srai	a3, a3, 6
	sw	a3, 24(sp)                      # 4-byte Folded Spill
	li	a3, 0
	slli	a4, a4, 1
	slli	a6, a6, 1
	slli	t0, t0, 1
	add	t3, a1, t3
	slli	a5, a5, 8
	add	a4, a4, a0
	add	a6, a6, a0
	add	a0, t0, a0
	sw	s1, 12(sp)                      # 4-byte Folded Spill
	add	a5, a5, s1
	add	t0, a1, a4
	add	a6, a1, a6
	add	t4, a1, a0
	addi	a0, a5, 448
	sw	a0, 100(sp)                     # 4-byte Folded Spill
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
	sw	t2, 164(sp)                     # 4-byte Folded Spill
	sw	t1, 104(sp)                     # 4-byte Folded Spill
	sw	t1, 160(sp)                     # 4-byte Folded Spill
	sw	s10, 108(sp)                    # 4-byte Folded Spill
	sw	s10, 156(sp)                    # 4-byte Folded Spill
	sw	s8, 112(sp)                     # 4-byte Folded Spill
	sw	s8, 152(sp)                     # 4-byte Folded Spill
	sw	s4, 52(sp)                      # 4-byte Folded Spill
	sw	s6, 48(sp)                      # 4-byte Folded Spill
	j	.LBB0_5
.LBB0_4:                                #   in Loop: Header=BB0_5 Depth=1
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	slli	a0, a0, 4
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	slli	a1, a1, 2
	lw	a3, 88(sp)                      # 4-byte Folded Reload
	addi	a3, a3, 1
	lw	a4, 36(sp)                      # 4-byte Folded Reload
	lw	t0, 80(sp)                      # 4-byte Folded Reload
	add	t0, t0, a4
	lw	a5, 152(sp)                     # 4-byte Folded Reload
	addi	a5, a5, 64
	sw	a5, 152(sp)                     # 4-byte Folded Spill
	lw	a6, 76(sp)                      # 4-byte Folded Reload
	add	a6, a6, a4
	lw	a5, 156(sp)                     # 4-byte Folded Reload
	addi	a5, a5, 64
	sw	a5, 156(sp)                     # 4-byte Folded Spill
	andi	a0, a0, -32
	lw	a5, 28(sp)                      # 4-byte Folded Reload
	add	a0, a5, a0
	add	a0, a0, a1
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	lw	t4, 72(sp)                      # 4-byte Folded Reload
	add	t4, t4, a4
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 64
	sw	a0, 160(sp)                     # 4-byte Folded Spill
	lw	t3, 84(sp)                      # 4-byte Folded Reload
	add	t3, t3, a4
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 64
	sw	a0, 164(sp)                     # 4-byte Folded Spill
	lw	s4, 52(sp)                      # 4-byte Folded Reload
	lw	s6, 48(sp)                      # 4-byte Folded Reload
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	beq	a3, a0, .LBB0_66
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_17 Depth 2
	li	a0, 0
	sw	a3, 88(sp)                      # 4-byte Folded Spill
	slli	a1, a3, 6
	csrr	a3, tmask
	sw	t3, 84(sp)                      # 4-byte Folded Spill
	mv	a4, t3
	sw	t4, 72(sp)                      # 4-byte Folded Spill
	mv	a5, t4
	sw	a6, 76(sp)                      # 4-byte Folded Spill
	sw	t0, 80(sp)                      # 4-byte Folded Spill
	lw	t1, 40(sp)                      # 4-byte Folded Reload
	j	.LBB0_7
.LBB0_6:                                # %join_stub169
                                        #   in Loop: Header=BB0_7 Depth=2
	lw	t5, 112(sp)                     # 4-byte Folded Reload
	add	t5, t5, a0
	vx_join	t3
	andi	t3, t5, 60
	andi	t5, t1, 4
	addi	t1, t1, 256
	addi	a0, a0, 8
	add	t0, t0, s7
	add	a6, a6, s7
	add	a5, a5, s7
	add	a4, a4, s7
	or	t3, t3, s2
	or	t5, t5, s3
	slli	t3, t3, 3
	or	t3, t3, t5
	lw	t5, 100(sp)                     # 4-byte Folded Reload
	xor	t5, t1, t5
	seqz	t5, t5
	slli	t3, t3, 1
	add	t3, s0, t3
	sh	t4, 0(t3)
	vx_pred_n	t5, a3
	bnez	t5, .LBB0_15
.LBB0_7:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t5, 0
	slt	t3, s6, s4
	lw	t4, 164(sp)                     # 4-byte Folded Reload
	add	t4, t4, a0
	slt	t4, t4, a7
	and	t6, t3, t4
	vx_split_n	t4, t6
	beqz	t6, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=2
	add	t5, a4, s5
	lh	t5, 0(t5)
.LBB0_9:                                # %join_stub172
                                        #   in Loop: Header=BB0_7 Depth=2
	add	t6, t2, a0
	vx_join	t4
	li	t4, 0
	andi	t6, t6, 60
	addi	s1, t1, -192
	or	t6, t6, s2
	andi	s1, s1, 4
	slli	t6, t6, 3
	or	s1, s1, t2
	or	t6, t6, s1
	slli	t6, t6, 1
	add	t6, s0, t6
	sh	t5, 0(t6)
	lw	t5, 160(sp)                     # 4-byte Folded Reload
	add	t5, t5, a0
	slt	t5, t5, a7
	and	t6, t3, t5
	vx_split_n	t5, t6
	beqz	t6, .LBB0_11
# %bb.10:                               #   in Loop: Header=BB0_7 Depth=2
	add	t4, a5, s5
	lh	t4, 0(t4)
.LBB0_11:                               # %join_stub171
                                        #   in Loop: Header=BB0_7 Depth=2
	lw	t6, 104(sp)                     # 4-byte Folded Reload
	add	t6, t6, a0
	vx_join	t5
	li	t5, 0
	andi	t6, t6, 60
	addi	s1, t1, -128
	or	t6, t6, s2
	andi	s1, s1, 4
	slli	t6, t6, 3
	or	s1, s1, s3
	or	t6, t6, s1
	slli	t6, t6, 1
	add	t6, s0, t6
	sh	t4, 0(t6)
	lw	t4, 156(sp)                     # 4-byte Folded Reload
	add	t4, t4, a0
	slt	t4, t4, a7
	and	t6, t3, t4
	vx_split_n	t4, t6
	beqz	t6, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_7 Depth=2
	add	t5, a6, s5
	lh	t5, 0(t5)
.LBB0_13:                               # %join_stub170
                                        #   in Loop: Header=BB0_7 Depth=2
	lw	t6, 108(sp)                     # 4-byte Folded Reload
	add	t6, t6, a0
	vx_join	t4
	li	t4, 0
	andi	t6, t6, 60
	lw	s1, 152(sp)                     # 4-byte Folded Reload
	add	s1, s1, a0
	slt	s1, s1, a7
	and	s1, t3, s1
	addi	t3, t1, -64
	or	t6, t6, s2
	andi	t3, t3, 4
	slli	t6, t6, 3
	or	t3, t3, t2
	or	t3, t6, t3
	slli	t3, t3, 1
	add	t3, s0, t3
	sh	t5, 0(t3)
	vx_split_n	t3, s1
	beqz	s1, .LBB0_6
# %bb.14:                               #   in Loop: Header=BB0_7 Depth=2
	add	t4, t0, s5
	lh	t4, 0(t4)
	j	.LBB0_6
.LBB0_15:                               #   in Loop: Header=BB0_5 Depth=1
	li	a3, 0
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	lw	a4, 92(sp)                      # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a4
	#NO_APP
	#APP
	csrr	a5, tid
	#NO_APP
	addi	a4, a1, 1
	srli	a0, a5, 1
	andi	s6, a5, 1
	sw	a5, 68(sp)                      # 4-byte Folded Spill
	slli	a5, a5, 1
	lw	a6, 44(sp)                      # 4-byte Folded Reload
	add	a6, a0, a6
	addi	t0, s6, 2
	addi	t1, s6, 4
	addi	t3, s6, 6
	lw	t4, 32(sp)                      # 4-byte Folded Reload
	add	t5, a0, t4
	andi	a5, a5, 2
	slli	a6, a6, 3
	mul	a0, t5, a7
	addi	t4, a5, 4
	sw	t5, 148(sp)                     # 4-byte Folded Spill
	addi	s8, t5, 2
	or	t5, a6, s6
	addi	t6, a6, 16
	or	s1, a6, t0
	or	s4, a6, t1
	or	a6, a6, t3
	slli	t5, t5, 2
	or	t0, t6, t0
	or	t1, t6, t1
	or	t3, t6, t3
	sw	s6, 64(sp)                      # 4-byte Folded Spill
	or	t6, t6, s6
	slli	s1, s1, 2
	lw	s6, 60(sp)                      # 4-byte Folded Reload
	add	t5, s6, t5
	slli	t6, t6, 2
	add	s1, s6, s1
	slli	t0, t0, 2
	add	t6, s6, t6
	add	t0, s6, t0
	flw	ft0, 0(t5)
	flw	ft1, 0(t6)
	flw	ft2, 0(s1)
	flw	ft3, 0(t0)
	or	t0, a5, a1
	sw	t0, 144(sp)                     # 4-byte Folded Spill
	or	a5, a5, a4
	sw	a5, 140(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 1
	or	a1, t4, a1
	sw	a1, 136(sp)                     # 4-byte Folded Spill
	slli	s4, s4, 2
	slli	a6, a6, 2
	lw	a5, 56(sp)                      # 4-byte Folded Reload
	add	t5, a5, a0
	add	s4, s6, s4
	slli	t1, t1, 2
	add	a6, s6, a6
	slli	t3, t3, 2
	add	t1, s6, t1
	add	t3, s6, t3
	flw	ft4, 0(s4)
	flw	ft5, 0(t1)
	flw	ft6, 0(a6)
	flw	ft7, 0(t3)
	#APP
	csrr	a0, ng
	#NO_APP
	or	a1, t4, a4
	sw	a1, 132(sp)                     # 4-byte Folded Spill
	mv	t1, s8
	mul	a1, s8, a7
	slli	a1, a1, 1
	add	a5, a5, a1
	sub	a1, s0, a0
	j	.LBB0_17
.LBB0_16:                               # %join_stub145
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
	addi	a3, s6, 8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	addi	a1, a1, 128
	li	a0, 56
	bgeu	s6, a0, .LBB0_4
.LBB0_17:                               #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s1, 0
	li	t4, 0
	mv	s6, a3
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	slt	s10, a0, a2
	lw	a0, 144(sp)                     # 4-byte Folded Reload
	or	a4, a3, a0
	lw	a0, 140(sp)                     # 4-byte Folded Reload
	or	s4, a3, a0
	li	a6, 1
	slt	ra, a4, a7
	slt	t3, s4, a7
	and	a0, s10, ra
	vx_split_n	a3, a0
	slli	a4, a4, 1
	beqz	a0, .LBB0_23
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=2
	li	s1, 0
	xori	t0, t3, 1
	vx_split_n	a0, t3
	beqz	t3, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_17 Depth=2
	add	a6, t5, a4
	sw	a6, 128(sp)                     # 4-byte Folded Spill
	andi	a6, a6, 3
	snez	t0, a6
	li	s1, 1
.LBB0_20:                               # %join_stub167
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
	li	a6, 0
	li	t4, 0
	vx_split_n	t6, t0
	beqz	t0, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_17 Depth=2
	li	s1, 0
	add	a0, t5, a4
	lhu	t4, 0(a0)
	li	a6, 1
.LBB0_22:                               # %join_stub166
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	t6
.LBB0_23:                               # %join_stub168
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a3
	vx_split_n	a3, a6
                                        # implicit-def: $f24_f
	beqz	a6, .LBB0_27
# %bb.24:                               #   in Loop: Header=BB0_17 Depth=2
	li	a6, 0
	and	t0, s10, t3
	vx_split_n	a0, t0
	beqz	t0, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_17 Depth=2
	slli	a6, s4, 1
	add	a6, t5, a6
	lh	a6, 0(a6)
	slli	a6, a6, 16
.LBB0_26:                               # %join_stub164
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
	or	a0, a6, t4
	fmv.w.x	fs8, a0
.LBB0_27:                               # %join_stub165
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a3
	vx_split_n	a0, s1
	beqz	s1, .LBB0_29
# %bb.28:                               #   in Loop: Header=BB0_17 Depth=2
	lw	a3, 128(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a3)
.LBB0_29:                               # %join_stub163
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
	li	t4, 0
	li	a6, 0
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	or	a3, s6, a0
	lw	a0, 132(sp)                     # 4-byte Folded Reload
	or	s1, s6, a0
	li	t0, 1
	slt	s9, a3, a7
	slt	s11, s1, a7
	and	a0, s10, s9
	vx_split_n	t6, a0
	slli	a3, a3, 1
	beqz	a0, .LBB0_35
# %bb.30:                               #   in Loop: Header=BB0_17 Depth=2
	li	t4, 0
	xori	s8, s11, 1
	vx_split_n	a0, s11
	beqz	s11, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_17 Depth=2
	add	a6, t5, a3
	sw	a6, 124(sp)                     # 4-byte Folded Spill
	andi	a6, a6, 3
	snez	s8, a6
	li	t4, 1
.LBB0_32:                               # %join_stub161
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
	li	t0, 0
	li	a6, 0
	vx_split_n	a0, s8
	beqz	s8, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_17 Depth=2
	li	t4, 0
	add	a6, t5, a3
	lhu	a6, 0(a6)
	li	t0, 1
.LBB0_34:                               # %join_stub160
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
.LBB0_35:                               # %join_stub162
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	t6
	vx_split_n	t6, t0
                                        # implicit-def: $f25_f
	beqz	t0, .LBB0_39
# %bb.36:                               #   in Loop: Header=BB0_17 Depth=2
	li	t0, 0
	and	s8, s10, s11
	vx_split_n	a0, s8
	beqz	s8, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_17 Depth=2
	slli	t0, s1, 1
	add	t0, t5, t0
	lh	t0, 0(t0)
	slli	t0, t0, 16
.LBB0_38:                               # %join_stub158
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
	or	a0, t0, a6
	fmv.w.x	fs9, a0
.LBB0_39:                               # %join_stub159
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	t6
	vx_split_n	a0, t4
	beqz	t4, .LBB0_41
# %bb.40:                               #   in Loop: Header=BB0_17 Depth=2
	lw	a6, 124(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(a6)
.LBB0_41:                               # %join_stub157
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
	li	t4, 0
	li	t6, 0
	slt	s10, t1, a2
	and	a0, s10, ra
	vx_split_n	a6, a0
	li	t0, 1
	beqz	a0, .LBB0_47
# %bb.42:                               #   in Loop: Header=BB0_17 Depth=2
	li	t4, 0
	xori	s8, t3, 1
	vx_split_n	a0, t3
	beqz	t3, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_17 Depth=2
	add	t0, a5, a4
	sw	t0, 120(sp)                     # 4-byte Folded Spill
	andi	t0, t0, 3
	snez	s8, t0
	li	t4, 1
.LBB0_44:                               # %join_stub155
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
	li	t0, 0
	li	t6, 0
	vx_split_n	a0, s8
	beqz	s8, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_17 Depth=2
	li	t4, 0
	add	a4, a5, a4
	lhu	t6, 0(a4)
	li	t0, 1
.LBB0_46:                               # %join_stub154
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
.LBB0_47:                               # %join_stub156
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a6
	vx_split_n	a4, t0
                                        # implicit-def: $f26_f
	beqz	t0, .LBB0_51
# %bb.48:                               #   in Loop: Header=BB0_17 Depth=2
	li	a6, 0
	and	t0, s10, t3
	vx_split_n	a0, t0
	beqz	t0, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_17 Depth=2
	slli	s4, s4, 1
	add	s4, a5, s4
	lh	a6, 0(s4)
	slli	a6, a6, 16
.LBB0_50:                               # %join_stub152
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
	or	a0, a6, t6
	fmv.w.x	fs10, a0
.LBB0_51:                               # %join_stub153
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a4
	vx_split_n	a0, t4
	beqz	t4, .LBB0_53
# %bb.52:                               #   in Loop: Header=BB0_17 Depth=2
	lw	a4, 120(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a4)
.LBB0_53:                               # %join_stub151
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
	li	a4, 0
	li	t3, 0
	and	a0, s10, s9
	vx_split_n	a6, a0
	li	t0, 1
	beqz	a0, .LBB0_59
# %bb.54:                               #   in Loop: Header=BB0_17 Depth=2
	li	a4, 0
	xori	t4, s11, 1
	vx_split_n	a0, s11
	beqz	s11, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_17 Depth=2
	add	a4, a5, a3
	sw	a4, 116(sp)                     # 4-byte Folded Spill
	andi	a4, a4, 3
	snez	t4, a4
	li	a4, 1
.LBB0_56:                               # %join_stub149
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
	li	t0, 0
	li	t3, 0
	vx_split_n	a0, t4
	beqz	t4, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_17 Depth=2
	li	a4, 0
	add	a3, a5, a3
	lhu	t3, 0(a3)
	li	t0, 1
.LBB0_58:                               # %join_stub148
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
.LBB0_59:                               # %join_stub150
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a6
	vx_split_n	a3, t0
                                        # implicit-def: $f27_f
	beqz	t0, .LBB0_63
# %bb.60:                               #   in Loop: Header=BB0_17 Depth=2
	li	a6, 0
	and	t0, s10, s11
	vx_split_n	a0, t0
	beqz	t0, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_17 Depth=2
	slli	s1, s1, 1
	add	s1, a5, s1
	lh	a6, 0(s1)
	slli	a6, a6, 16
.LBB0_62:                               # %join_stub146
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a0
	or	a0, a6, t3
	fmv.w.x	fs11, a0
.LBB0_63:                               # %join_stub147
                                        #   in Loop: Header=BB0_17 Depth=2
	vx_join	a3
	vx_split_n	a0, a4
	beqz	a4, .LBB0_16
# %bb.64:                               #   in Loop: Header=BB0_17 Depth=2
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a3)
	j	.LBB0_16
.LBB0_65:
	slli	a4, a4, 4
	or	s6, s5, a5
	j	.LBB0_67
.LBB0_66:                               # %.loopexit.loopexit
	lw	t1, 20(sp)                      # 4-byte Folded Reload
	lw	t5, 16(sp)                      # 4-byte Folded Reload
	lw	t3, 12(sp)                      # 4-byte Folded Reload
	lw	a4, 8(sp)                       # 4-byte Folded Reload
.LBB0_67:                               # %.loopexit
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	add	a0, a0, t3
	add	t2, t2, a4
	slli	a1, s6, 2
	li	a3, 127
	sub	a5, a3, t5
	mul	a3, s4, t2
	slli	a3, a3, 2
	add	a3, a3, a1
	slli	a1, s4, 3
	add	a3, t1, a3
	csrr	a4, tmask
	srli	a5, a5, 3
	andi	a5, a5, -2
	add	a5, t2, a5
	addi	a5, a5, 2
	slt	a6, s6, s4
	j	.LBB0_69
.LBB0_68:                               # %join_stub
                                        #   in Loop: Header=BB0_69 Depth=1
	vx_join	a7
	addi	a0, a0, 64
	add	a3, a3, a1
	addi	t2, t2, 2
	xor	a7, t2, a5
	seqz	a7, a7
	vx_pred_n	a7, a4
	bnez	a7, .LBB0_71
.LBB0_69:                               # =>This Inner Loop Header: Depth=1
	slt	a7, t2, a2
	and	t0, a6, a7
	vx_split_n	a7, t0
	beqz	t0, .LBB0_68
# %bb.70:                               #   in Loop: Header=BB0_69 Depth=1
	flw	fa5, 0(a0)
	fsw	fa5, 0(a3)
	j	.LBB0_68
.LBB0_71:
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
