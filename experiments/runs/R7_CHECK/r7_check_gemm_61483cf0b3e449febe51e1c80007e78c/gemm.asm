	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -272
	sw	ra, 268(sp)                     # 4-byte Folded Spill
	sw	a0, 228(sp)
	lw	a4, 0(a0)
	lw	a1, 8(a0)
	lw	t3, 16(a0)
	lw	a2, 24(a0)
	lw	a3, 28(a0)
	lw	a7, 32(a0)
	sw	a4, 144(sp)                     # 4-byte Folded Spill
	sw	a4, 224(sp)
	sw	a1, 220(sp)
	sw	t3, 216(sp)
	sw	a2, 176(sp)                     # 4-byte Folded Spill
	sw	a2, 212(sp)
	sw	a3, 192(sp)                     # 4-byte Folded Spill
	sw	a3, 208(sp)
	sw	a7, 204(sp)
	#APP
	csrr	a4, 3286
	#NO_APP
	sw	a4, 200(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 196(sp)
	#APP
	csrr	t4, 3283
	#NO_APP
	#APP
	csrr	a6, 3295
	#NO_APP
	li	a2, 127
	slli	a3, t4, 2
	sub	a5, a2, t4
	add	a2, a6, a3
	srli	a5, a5, 4
	sw	a6, 100(sp)                     # 4-byte Folded Spill
	add	a6, a3, a6
	slli	a5, a5, 6
	add	a5, a5, a6
	addi	a5, a5, 64
	csrr	a6, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a2)
	addi	a2, a2, 64
	xor	t0, a2, a5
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
	addi	a2, a7, 15
	sw	a5, 160(sp)                     # 4-byte Folded Spill
	sw	a6, 156(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	slli	a5, a0, 3
	li	a6, 15
	andi	s7, t4, 7
	srli	t2, t4, 3
	bge	a6, a2, .LBB0_111
# %bb.3:
	sw	t3, 20(sp)                      # 4-byte Folded Spill
	li	s4, 0
	srai	a6, a2, 31
	lw	t5, 100(sp)                     # 4-byte Folded Reload
	addi	s0, t5, 512
	andi	s5, t4, 12
	slli	t6, a4, 4
	slli	a4, t4, 5
	or	t1, s7, a5
	srli	s2, s7, 1
	addi	s3, t2, 2
	addi	a5, t5, 640
	sw	a5, 92(sp)                      # 4-byte Folded Spill
	addi	a5, t4, -64
	sw	a5, 88(sp)                      # 4-byte Folded Spill
	sw	a3, 12(sp)                      # 4-byte Folded Spill
	addi	a3, a3, 192
	sw	a3, 84(sp)                      # 4-byte Folded Spill
	addi	a5, t4, 48
	slli	s7, s7, 1
	slli	a0, a0, 4
	lw	a3, 192(sp)                     # 4-byte Folded Reload
	slli	t0, a3, 5
	sw	t0, 80(sp)                      # 4-byte Folded Spill
	slli	s9, a3, 4
	addi	s1, t4, 32
	sw	t4, 16(sp)                      # 4-byte Folded Spill
	addi	t0, t4, 16
	mul	t3, a3, t2
	srli	a6, a6, 28
	sw	t6, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 96(sp)                      # 4-byte Folded Spill
	or	t4, s5, t6
	sw	t4, 76(sp)                      # 4-byte Folded Spill
	andi	t4, a4, 384
	srli	s10, a5, 3
	srli	s1, s1, 3
	srli	a4, t0, 3
	slli	t3, t3, 1
	add	a2, a2, a6
	add	t4, t5, t4
	sw	t4, 72(sp)                      # 4-byte Folded Spill
	mul	a5, a3, s10
	mul	a6, a3, s1
	mul	t0, a3, a4
	add	t3, t3, a0
	srai	a2, a2, 4
	sw	a2, 68(sp)                      # 4-byte Folded Spill
	slli	a5, a5, 1
	slli	a6, a6, 1
	slli	t0, t0, 1
	add	a5, a5, a0
	add	a6, a6, a0
	add	a0, t0, a0
	add	t4, a1, a5
	add	t6, a1, a6
	add	a3, a1, a0
	add	a2, a1, t3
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
	mv	t0, t2
	mv	t5, a4
	mv	ra, s1
	mv	s11, s10
	sw	t1, 64(sp)                      # 4-byte Folded Spill
	sw	s10, 60(sp)                     # 4-byte Folded Spill
	sw	s1, 56(sp)                      # 4-byte Folded Spill
	j	.LBB0_5
.LBB0_4:                                # %join_stub122
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a0
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	sub	a1, a0, s6
	lw	a0, 120(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 4
	lw	a2, 116(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 2
	addi	s4, s4, 1
	lw	a5, 80(sp)                      # 4-byte Folded Reload
	add	t4, t4, a5
	addi	s11, s11, 16
	add	t6, t6, a5
	addi	ra, ra, 16
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	lw	a3, 156(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a3
	#NO_APP
	andi	a0, a0, -32
	lw	a6, 72(sp)                      # 4-byte Folded Reload
	add	a0, a6, a0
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
	.insn r 11, 4, 0, zero, a1, a3
	#NO_APP
	lw	a3, 128(sp)                     # 4-byte Folded Reload
	add	a3, a3, a5
	addi	t5, t5, 16
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	add	a2, a2, a5
	addi	t0, t0, 16
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	beq	s4, a0, .LBB0_112
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
	li	a0, 0
	sw	s4, 140(sp)                     # 4-byte Folded Spill
	slli	s4, s4, 4
	sw	s4, 180(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	sw	a2, 124(sp)                     # 4-byte Folded Spill
	sw	a3, 128(sp)                     # 4-byte Folded Spill
	mv	a5, a3
	sw	t6, 132(sp)                     # 4-byte Folded Spill
	mv	a6, t6
	sw	t4, 136(sp)                     # 4-byte Folded Spill
	mv	t3, t4
	lw	t4, 84(sp)                      # 4-byte Folded Reload
	lw	t6, 88(sp)                      # 4-byte Folded Reload
	j	.LBB0_7
.LBB0_6:                                # %join_stub170
                                        #   in Loop: Header=BB0_7 Depth=2
	add	s6, s10, a0
	vx_join	s4
	andi	a3, s6, 12
	andi	s4, t4, 4
	or	a3, a3, s2
	or	s4, s4, s3
	slli	a3, a3, 3
	or	a3, a3, s4
	addi	s4, t6, 64
	addi	t4, t4, 256
	addi	a0, a0, 8
	add	t3, t3, s9
	add	a6, a6, s9
	add	a5, a5, s9
	add	a2, a2, s9
	sltu	t6, s4, t6
	xori	s6, t6, 1
	slli	a3, a3, 1
	add	a3, s0, a3
	sh	s5, 0(a3)
	vx_pred_n	s6, a1
	mv	t6, s4
	bnez	s6, .LBB0_15
.LBB0_7:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s6, 0
	lw	a3, 192(sp)                     # 4-byte Folded Reload
	slt	s4, t1, a3
	add	s5, t0, a0
	slt	s5, s5, a7
	and	s8, s4, s5
	vx_split_n	s5, s8
	beqz	s8, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=2
	add	s6, a2, s7
	lh	s6, 0(s6)
.LBB0_9:                                # %join_stub173
                                        #   in Loop: Header=BB0_7 Depth=2
	add	s8, t2, a0
	vx_join	s5
	li	s5, 0
	andi	s8, s8, 12
	addi	a3, t4, -192
	or	s8, s8, s2
	andi	a3, a3, 4
	slli	s8, s8, 3
	or	a3, a3, t2
	or	a3, s8, a3
	slli	a3, a3, 1
	add	a3, s0, a3
	sh	s6, 0(a3)
	add	a3, t5, a0
	slt	a3, a3, a7
	and	a3, s4, a3
	vx_split_n	s6, a3
	beqz	a3, .LBB0_11
# %bb.10:                               #   in Loop: Header=BB0_7 Depth=2
	add	a3, a5, s7
	lh	s5, 0(a3)
.LBB0_11:                               # %join_stub172
                                        #   in Loop: Header=BB0_7 Depth=2
	add	s8, a4, a0
	vx_join	s6
	li	s6, 0
	andi	a3, s8, 12
	addi	s8, t4, -128
	or	a3, a3, s2
	andi	s8, s8, 4
	slli	a3, a3, 3
	or	s8, s8, s3
	or	a3, a3, s8
	slli	a3, a3, 1
	add	a3, s0, a3
	sh	s5, 0(a3)
	add	a3, ra, a0
	slt	a3, a3, a7
	and	a3, s4, a3
	vx_split_n	s5, a3
	beqz	a3, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_7 Depth=2
	add	a3, a6, s7
	lh	s6, 0(a3)
.LBB0_13:                               # %join_stub171
                                        #   in Loop: Header=BB0_7 Depth=2
	add	s8, s1, a0
	vx_join	s5
	li	s5, 0
	andi	a3, s8, 12
	add	s8, s11, a0
	slt	s8, s8, a7
	and	s8, s4, s8
	addi	s4, t4, -64
	or	a3, a3, s2
	andi	s4, s4, 4
	slli	a3, a3, 3
	or	s4, s4, t2
	or	a3, a3, s4
	slli	a3, a3, 1
	add	a3, s0, a3
	sh	s6, 0(a3)
	vx_split_n	s4, s8
	beqz	s8, .LBB0_6
# %bb.14:                               #   in Loop: Header=BB0_7 Depth=2
	add	a3, t3, s7
	lh	s5, 0(a3)
	j	.LBB0_6
.LBB0_15:                               #   in Loop: Header=BB0_5 Depth=1
	sw	zero, 164(sp)                   # 4-byte Folded Spill
	sw	zero, 148(sp)                   # 4-byte Folded Spill
	lw	a0, 160(sp)                     # 4-byte Folded Reload
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	#APP
	csrr	a0, tid
	#NO_APP
	lw	a6, 180(sp)                     # 4-byte Folded Reload
	addi	t3, a6, 1
	srli	s8, a0, 1
	andi	a2, a0, 1
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 1
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	add	a1, s8, a1
	addi	a5, a2, 2
	addi	t6, a2, 4
	addi	s4, a2, 6
	lw	a3, 76(sp)                      # 4-byte Folded Reload
	add	s8, s8, a3
	andi	a3, a0, 2
	slli	a1, a1, 3
	lw	a0, 176(sp)                     # 4-byte Folded Reload
	slt	t1, s8, a0
	mul	a0, s8, a7
	or	s5, a3, a6
	sw	t3, 172(sp)                     # 4-byte Folded Spill
	sw	a3, 168(sp)                     # 4-byte Folded Spill
	or	s10, a3, t3
	or	s6, a1, a2
	addi	t3, a1, 16
	or	a3, a1, a5
	or	t4, a1, t6
	or	a1, a1, s4
	slli	a0, a0, 1
	slt	s1, s5, a7
	slli	s6, s6, 2
	or	a6, t3, a5
	or	t6, t3, t6
	or	s4, t3, s4
	sw	a2, 116(sp)                     # 4-byte Folded Spill
	or	t3, t3, a2
	slli	a5, a3, 2
	slli	t4, t4, 2
	slli	a1, a1, 2
	lw	a3, 144(sp)                     # 4-byte Folded Reload
	add	a0, a3, a0
	sw	a0, 184(sp)                     # 4-byte Folded Spill
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	add	s6, a0, s6
	slli	t3, t3, 2
	add	a5, a0, a5
	slli	a2, a6, 2
	add	t3, a0, t3
	add	a2, a0, a2
	flw	ft0, 0(s6)
	mv	s6, t1
	flw	ft1, 0(t3)
	flw	ft2, 0(a5)
	flw	ft3, 0(a2)
	sw	s1, 112(sp)                     # 4-byte Folded Spill
	and	a5, t1, s1
	add	t4, a0, t4
	slli	t6, t6, 2
	add	a1, a0, a1
	slli	s4, s4, 2
	add	t6, a0, t6
	add	s4, a0, s4
	flw	ft4, 0(t4)
	flw	ft5, 0(t6)
	flw	ft6, 0(a1)
	flw	ft7, 0(s4)
	#APP
	csrr	a0, ng
	#NO_APP
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	vx_split_n	a2, a5
	li	a1, 1
	sw	s10, 108(sp)                    # 4-byte Folded Spill
	slt	a0, s10, a7
	slli	t3, s5, 1
	beqz	a5, .LBB0_21
# %bb.16:                               #   in Loop: Header=BB0_5 Depth=1
	li	a3, 0
	xori	t6, a0, 1
	vx_split_n	a1, a0
	beqz	a0, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	add	a3, a3, t3
	sw	a3, 52(sp)                      # 4-byte Folded Spill
	andi	a3, a3, 3
	snez	t6, a3
	li	a3, 1
.LBB0_18:                               # %join_stub168
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	li	a1, 0
	li	a5, 0
	vx_split_n	s4, t6
	beqz	t6, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_5 Depth=1
	li	a3, 0
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	add	a1, a1, t3
	lhu	a5, 0(a1)
	li	a1, 1
.LBB0_20:                               # %join_stub167
                                        #   in Loop: Header=BB0_5 Depth=1
	sw	a5, 148(sp)                     # 4-byte Folded Spill
	sw	a3, 164(sp)                     # 4-byte Folded Spill
	vx_join	s4
.LBB0_21:                               # %join_stub169
                                        #   in Loop: Header=BB0_5 Depth=1
	lw	t6, 168(sp)                     # 4-byte Folded Reload
	addi	t6, t6, 4
	addi	s8, s8, 2
	mul	a3, s8, a7
	slli	a3, a3, 1
	lw	a5, 144(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	sw	a3, 188(sp)                     # 4-byte Folded Spill
	vx_join	a2
	vx_split_n	a2, a1
                                        # implicit-def: $f24_f
	lw	t1, 64(sp)                      # 4-byte Folded Reload
	lw	s10, 60(sp)                     # 4-byte Folded Reload
	lw	s1, 56(sp)                      # 4-byte Folded Reload
	lw	a6, 164(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_25
# %bb.22:                               #   in Loop: Header=BB0_5 Depth=1
	li	s4, 0
	and	a3, s6, a0
	vx_split_n	a1, a3
	beqz	a3, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a3, 108(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 1
	lw	a5, 184(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	lh	s4, 0(a3)
	slli	s4, s4, 16
.LBB0_24:                               # %join_stub165
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	or	a1, s4, a1
	fmv.w.x	fs8, a1
.LBB0_25:                               # %join_stub166
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	vx_split_n	a1, a6
	beqz	a6, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a2, 52(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a2)
.LBB0_27:                               # %join_stub164
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	li	a2, 0
	li	a1, 0
	lw	a3, 180(sp)                     # 4-byte Folded Reload
	or	a3, t6, a3
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	or	a5, t6, a5
	li	s4, 1
	slt	t6, a3, a7
	sw	a5, 104(sp)                     # 4-byte Folded Spill
	slt	a6, a5, a7
	and	a5, s6, t6
	vx_split_n	s5, a5
	slli	a3, a3, 1
	sw	a3, 148(sp)                     # 4-byte Folded Spill
	sw	s6, 164(sp)                     # 4-byte Folded Spill
	beqz	a5, .LBB0_33
# %bb.28:                               #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	xori	s6, a6, 1
	vx_split_n	a1, a6
	beqz	a6, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	add	a2, a2, a3
	sw	a2, 48(sp)                      # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	s6, a2
	li	a2, 1
.LBB0_30:                               # %join_stub162
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	li	s4, 0
	li	a1, 0
	vx_split_n	t4, s6
	beqz	s6, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	add	a1, a1, a3
	lhu	a1, 0(a1)
	li	s4, 1
.LBB0_32:                               # %join_stub161
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	t4
	lw	s6, 164(sp)                     # 4-byte Folded Reload
.LBB0_33:                               # %join_stub163
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	s5
	vx_split_n	s5, s4
                                        # implicit-def: $f25_f
	beqz	s4, .LBB0_37
# %bb.34:                               #   in Loop: Header=BB0_5 Depth=1
	li	s4, 0
	and	a3, s6, a6
	vx_split_n	t4, a3
	beqz	a3, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 1
	lw	a5, 184(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	lh	s4, 0(a3)
	slli	s4, s4, 16
.LBB0_36:                               # %join_stub159
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	t4
	or	a1, s4, a1
	fmv.w.x	fs9, a1
.LBB0_37:                               # %join_stub160
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	s5
	vx_split_n	a1, a2
	beqz	a2, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a2, 48(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a2)
.LBB0_39:                               # %join_stub158
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	li	a2, 0
	li	s5, 0
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	slt	s8, s8, a1
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	and	a3, s8, a1
	vx_split_n	a1, a3
	li	a5, 1
	beqz	a3, .LBB0_45
# %bb.40:                               #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	xori	s4, a0, 1
	vx_split_n	a5, a0
	beqz	a0, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a2, 188(sp)                     # 4-byte Folded Reload
	add	a2, a2, t3
	sw	a2, 44(sp)                      # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	s4, a2
	li	a2, 1
.LBB0_42:                               # %join_stub156
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	li	a5, 0
	li	s5, 0
	vx_split_n	t4, s4
	beqz	s4, .LBB0_44
# %bb.43:                               #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	lw	a3, 188(sp)                     # 4-byte Folded Reload
	add	a3, a3, t3
	lhu	s5, 0(a3)
	li	a5, 1
.LBB0_44:                               # %join_stub155
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	t4
.LBB0_45:                               # %join_stub157
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	vx_split_n	a1, a5
                                        # implicit-def: $f26_f
	beqz	a5, .LBB0_49
# %bb.46:                               #   in Loop: Header=BB0_5 Depth=1
	li	a5, 0
	and	a3, s8, a0
	vx_split_n	a0, a3
	beqz	a3, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a3, 108(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 1
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	lh	a5, 0(a3)
	slli	a5, a5, 16
.LBB0_48:                               # %join_stub153
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a0
	or	a0, a5, s5
	fmv.w.x	fs10, a0
.LBB0_49:                               # %join_stub154
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	vx_split_n	a0, a2
	beqz	a2, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a1)
.LBB0_51:                               # %join_stub152
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a0
	li	a0, 0
	li	a2, 0
	and	a3, s8, t6
	vx_split_n	a1, a3
	li	a5, 1
	beqz	a3, .LBB0_57
# %bb.52:                               #   in Loop: Header=BB0_5 Depth=1
	li	a0, 0
	xori	t6, a6, 1
	vx_split_n	a2, a6
	beqz	a6, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	andi	a0, a0, 3
	snez	t6, a0
	li	a0, 1
.LBB0_54:                               # %join_stub150
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	li	a5, 0
	li	a2, 0
	vx_split_n	t4, t6
	beqz	t6, .LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_5 Depth=1
	li	a0, 0
	lw	a2, 188(sp)                     # 4-byte Folded Reload
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	add	a2, a2, a3
	lhu	a2, 0(a2)
	li	a5, 1
.LBB0_56:                               # %join_stub149
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	t4
.LBB0_57:                               # %join_stub151
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	vx_split_n	a1, a5
                                        # implicit-def: $f27_f
	beqz	a5, .LBB0_61
# %bb.58:                               #   in Loop: Header=BB0_5 Depth=1
	li	t4, 0
	and	a3, s8, a6
	vx_split_n	a5, a3
	beqz	a3, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 1
	lw	a6, 188(sp)                     # 4-byte Folded Reload
	add	a3, a6, a3
	lh	t4, 0(a3)
	slli	t4, t4, 16
.LBB0_60:                               # %join_stub147
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	or	a2, t4, a2
	fmv.w.x	fs11, a2
.LBB0_61:                               # %join_stub148
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	vx_split_n	a1, a0
	beqz	a0, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a0)
.LBB0_63:                               # %join_stub146
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	li	a0, 0
	li	a5, 0
	lw	a1, 152(sp)                     # 4-byte Folded Reload
	sub	a1, s0, a1
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 8
	li	a6, 1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	lw	a3, 156(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a3
	#NO_APP
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	or	a1, a2, a1
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	or	s4, a2, a3
	slt	t4, a1, a7
	slt	s5, s4, a7
	and	a3, s6, t4
	vx_split_n	a2, a3
	slli	a1, a1, 1
	sw	a1, 148(sp)                     # 4-byte Folded Spill
	beqz	a3, .LBB0_69
# %bb.64:                               #   in Loop: Header=BB0_5 Depth=1
	li	a0, 0
	xori	a1, s5, 1
	vx_split_n	a5, s5
	beqz	s5, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	lw	a1, 148(sp)                     # 4-byte Folded Reload
	add	a0, a0, a1
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	andi	a0, a0, 3
	snez	a1, a0
	li	a0, 1
.LBB0_66:                               # %join_stub144
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	li	a6, 0
	li	a5, 0
	vx_split_n	t6, a1
	beqz	a1, .LBB0_68
# %bb.67:                               #   in Loop: Header=BB0_5 Depth=1
	li	a0, 0
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	add	a1, a1, a3
	lhu	a5, 0(a1)
	li	a6, 1
.LBB0_68:                               # %join_stub143
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	t6
.LBB0_69:                               # %join_stub145
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	vx_split_n	a1, a6
                                        # implicit-def: $f24_f
	beqz	a6, .LBB0_73
# %bb.70:                               #   in Loop: Header=BB0_5 Depth=1
	li	a6, 0
	and	a3, s6, s5
	vx_split_n	a2, a3
	beqz	a3, .LBB0_72
# %bb.71:                               #   in Loop: Header=BB0_5 Depth=1
	slli	a3, s4, 1
	lw	a6, 184(sp)                     # 4-byte Folded Reload
	add	a3, a6, a3
	lh	a6, 0(a3)
	slli	a6, a6, 16
.LBB0_72:                               # %join_stub141
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	or	a2, a6, a5
	fmv.w.x	fs8, a2
.LBB0_73:                               # %join_stub142
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	vx_split_n	a1, a0
	beqz	a0, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a0)
.LBB0_75:                               # %join_stub140
                                        #   in Loop: Header=BB0_5 Depth=1
	sw	s4, 112(sp)                     # 4-byte Folded Spill
	vx_join	a1
	li	a2, 0
	li	a1, 0
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 12
	li	s6, 1
	lw	a3, 180(sp)                     # 4-byte Folded Reload
	or	a3, a0, a3
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	or	t3, a0, a5
	slt	t6, a3, a7
	slt	a6, t3, a7
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	and	a0, a0, t6
	vx_split_n	s4, a0
	slli	a3, a3, 1
	sw	a3, 180(sp)                     # 4-byte Folded Spill
	beqz	a0, .LBB0_81
# %bb.76:                               #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	xori	a0, a6, 1
	vx_split_n	a1, a6
	beqz	a6, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	add	a0, a0, a2
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	andi	a0, a0, 3
	snez	a0, a0
	li	a2, 1
.LBB0_78:                               # %join_stub138
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	li	s6, 0
	li	a1, 0
	vx_split_n	a5, a0
	beqz	a0, .LBB0_80
# %bb.79:                               #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	add	a0, a0, a1
	lhu	a1, 0(a0)
	li	s6, 1
.LBB0_80:                               # %join_stub137
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
.LBB0_81:                               # %join_stub139
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	s4
	vx_split_n	s4, s6
                                        # implicit-def: $f25_f
	beqz	s6, .LBB0_85
# %bb.82:                               #   in Loop: Header=BB0_5 Depth=1
	li	a5, 0
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	and	a3, a0, a6
	vx_split_n	a0, a3
	beqz	a3, .LBB0_84
# %bb.83:                               #   in Loop: Header=BB0_5 Depth=1
	slli	a3, t3, 1
	lw	a5, 184(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	lh	a5, 0(a3)
	slli	a5, a5, 16
.LBB0_84:                               # %join_stub135
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a0
	or	a1, a5, a1
	fmv.w.x	fs9, a1
.LBB0_85:                               # %join_stub136
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	s4
	vx_split_n	a0, a2
	lw	s4, 140(sp)                     # 4-byte Folded Reload
	beqz	a2, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a1)
.LBB0_87:                               # %join_stub134
                                        #   in Loop: Header=BB0_5 Depth=1
	sw	t3, 184(sp)                     # 4-byte Folded Spill
	lw	s6, 152(sp)                     # 4-byte Folded Reload
	vx_join	a0
	li	a2, 0
	li	t3, 0
	and	a0, s8, t4
	vx_split_n	a1, a0
	li	t4, 1
	beqz	a0, .LBB0_93
# %bb.88:                               #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	xori	a0, s5, 1
	vx_split_n	a5, s5
	beqz	s5, .LBB0_90
# %bb.89:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	lw	a2, 148(sp)                     # 4-byte Folded Reload
	add	a0, a0, a2
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	andi	a0, a0, 3
	snez	a0, a0
	li	a2, 1
.LBB0_90:                               # %join_stub132
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	li	t4, 0
	li	t3, 0
	vx_split_n	a5, a0
	beqz	a0, .LBB0_92
# %bb.91:                               #   in Loop: Header=BB0_5 Depth=1
	li	a2, 0
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	lhu	t3, 0(a0)
	li	t4, 1
.LBB0_92:                               # %join_stub131
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
.LBB0_93:                               # %join_stub133
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	vx_split_n	a1, t4
                                        # implicit-def: $f26_f
	beqz	t4, .LBB0_97
# %bb.94:                               #   in Loop: Header=BB0_5 Depth=1
	li	a5, 0
	and	a3, s8, s5
	vx_split_n	a0, a3
	beqz	a3, .LBB0_96
# %bb.95:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a3, 112(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 1
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	lh	a5, 0(a3)
	slli	a5, a5, 16
.LBB0_96:                               # %join_stub129
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a0
	or	a0, a5, t3
	fmv.w.x	fs10, a0
.LBB0_97:                               # %join_stub130
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a1
	vx_split_n	a0, a2
	beqz	a2, .LBB0_99
# %bb.98:                               #   in Loop: Header=BB0_5 Depth=1
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a1)
.LBB0_99:                               # %join_stub128
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a0
	li	a1, 0
	li	t3, 0
	and	a0, s8, t6
	vx_split_n	a2, a0
	li	t4, 1
	lw	t6, 132(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_105
# %bb.100:                              #   in Loop: Header=BB0_5 Depth=1
	li	a1, 0
	xori	a0, a6, 1
	vx_split_n	a5, a6
	beqz	a6, .LBB0_102
# %bb.101:                              #   in Loop: Header=BB0_5 Depth=1
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	lw	a1, 180(sp)                     # 4-byte Folded Reload
	add	a0, a0, a1
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	andi	a0, a0, 3
	snez	a0, a0
	li	a1, 1
.LBB0_102:                              # %join_stub126
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
	li	t4, 0
	li	t3, 0
	vx_split_n	a5, a0
	beqz	a0, .LBB0_104
# %bb.103:                              #   in Loop: Header=BB0_5 Depth=1
	li	a1, 0
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	lw	a3, 180(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	lhu	t3, 0(a0)
	li	t4, 1
.LBB0_104:                              # %join_stub125
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a5
.LBB0_105:                              # %join_stub127
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	vx_split_n	a2, t4
                                        # implicit-def: $f27_f
	beqz	t4, .LBB0_109
# %bb.106:                              #   in Loop: Header=BB0_5 Depth=1
	li	a5, 0
	and	a3, s8, a6
	vx_split_n	a0, a3
	beqz	a3, .LBB0_108
# %bb.107:                              #   in Loop: Header=BB0_5 Depth=1
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	slli	a3, a3, 1
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	lh	a5, 0(a3)
	slli	a5, a5, 16
.LBB0_108:                              # %join_stub123
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a0
	or	a0, a5, t3
	fmv.w.x	fs11, a0
.LBB0_109:                              # %join_stub124
                                        #   in Loop: Header=BB0_5 Depth=1
	vx_join	a2
	vx_split_n	a0, a1
	lw	t4, 136(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_4
# %bb.110:                              #   in Loop: Header=BB0_5 Depth=1
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a1)
	j	.LBB0_4
.LBB0_111:
	slli	a4, a4, 4
	or	t1, s7, a5
	j	.LBB0_113
.LBB0_112:                              # %.loopexit.loopexit
	lw	t3, 20(sp)                      # 4-byte Folded Reload
	lw	t4, 16(sp)                      # 4-byte Folded Reload
	lw	a3, 12(sp)                      # 4-byte Folded Reload
	lw	a4, 8(sp)                       # 4-byte Folded Reload
.LBB0_113:                              # %.loopexit
	lw	a0, 100(sp)                     # 4-byte Folded Reload
	add	a0, a0, a3
	add	t2, t2, a4
	slli	a1, t1, 2
	li	a2, 127
	sub	a5, a2, t4
	lw	a3, 192(sp)                     # 4-byte Folded Reload
	mul	a2, a3, t2
	slli	a2, a2, 2
	add	a2, a2, a1
	slli	a1, a3, 3
	add	a2, t3, a2
	csrr	a4, tmask
	srli	a5, a5, 3
	andi	a5, a5, -2
	add	a5, t2, a5
	addi	a5, a5, 2
	slt	a3, t1, a3
	j	.LBB0_115
.LBB0_114:                              # %join_stub
                                        #   in Loop: Header=BB0_115 Depth=1
	vx_join	a6
	addi	a0, a0, 64
	add	a2, a2, a1
	addi	t2, t2, 2
	xor	a6, t2, a5
	seqz	a6, a6
	vx_pred_n	a6, a4
	bnez	a6, .LBB0_117
.LBB0_115:                              # =>This Inner Loop Header: Depth=1
	lw	a6, 176(sp)                     # 4-byte Folded Reload
	slt	a6, t2, a6
	and	a7, a3, a6
	vx_split_n	a6, a7
	beqz	a7, .LBB0_114
# %bb.116:                              #   in Loop: Header=BB0_115 Depth=1
	flw	fa5, 0(a0)
	fsw	fa5, 0(a2)
	j	.LBB0_114
.LBB0_117:
	lw	ra, 268(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 272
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
