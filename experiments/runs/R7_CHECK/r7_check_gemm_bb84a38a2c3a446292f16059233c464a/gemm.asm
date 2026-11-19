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
	lw	a3, 0(a0)
	lw	a1, 8(a0)
	lw	t2, 16(a0)
	lw	t5, 24(a0)
	lw	a2, 28(a0)
	lw	a7, 32(a0)
	sw	a3, 128(sp)                     # 4-byte Folded Spill
	sw	a3, 224(sp)
	sw	a1, 220(sp)
	sw	t2, 216(sp)
	sw	t5, 212(sp)
	sw	a2, 192(sp)                     # 4-byte Folded Spill
	sw	a2, 208(sp)
	sw	a7, 204(sp)
	#APP
	csrr	a2, 3286
	#NO_APP
	sw	a2, 200(sp)
	#APP
	csrr	a0, 3287
	#NO_APP
	sw	a0, 196(sp)
	#APP
	csrr	s1, 3283
	#NO_APP
	#APP
	csrr	a6, 3295
	#NO_APP
	li	a4, 127
	slli	t6, s1, 2
	sub	a5, a4, s1
	add	a4, a6, t6
	srli	a5, a5, 4
	sw	a6, 116(sp)                     # 4-byte Folded Spill
	add	a6, t6, a6
	slli	a5, a5, 6
	add	a5, a5, a6
	addi	a5, a5, 64
	csrr	a6, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a4)
	addi	a4, a4, 64
	xor	t0, a4, a5
	seqz	t0, t0
	vx_pred_n	t0, a6
	beqz	t0, .LBB0_1
# %bb.2:
	#APP
	csrr	a3, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	addi	a4, a7, 15
	#APP
	.insn r 11, 4, 0, zero, a3, a6
	#NO_APP
	slli	t0, a0, 3
	li	a5, 15
	andi	s8, s1, 7
	srli	t1, s1, 3
	bge	a5, a4, .LBB0_115
# %bb.3:
	sw	a6, 160(sp)                     # 4-byte Folded Spill
	sw	a3, 164(sp)                     # 4-byte Folded Spill
	sw	t2, 20(sp)                      # 4-byte Folded Spill
	sw	zero, 176(sp)                   # 4-byte Folded Spill
	srai	t2, a4, 31
	lw	s9, 116(sp)                     # 4-byte Folded Reload
	addi	s0, s9, 512
	slti	t3, t5, 0
	srli	a6, a2, 28
	slli	s11, a2, 4
	andi	ra, a7, 1
	andi	a2, s1, 12
	slli	a5, s1, 5
	lw	a3, 128(sp)                     # 4-byte Folded Reload
	andi	a3, a3, 3
	sw	a3, 60(sp)                      # 4-byte Folded Spill
	or	t4, s8, t0
	srli	s3, s8, 1
	addi	a3, s9, 640
	sw	a3, 104(sp)                     # 4-byte Folded Spill
	addi	s5, t1, 2
	addi	a3, s1, -64
	sw	a3, 100(sp)                     # 4-byte Folded Spill
	sw	t6, 12(sp)                      # 4-byte Folded Spill
	addi	a3, t6, 192
	sw	a3, 96(sp)                      # 4-byte Folded Spill
	addi	t0, s1, 48
	slli	s8, s8, 1
	slli	a0, a0, 4
	lw	s7, 192(sp)                     # 4-byte Folded Reload
	slli	a3, s7, 5
	sw	a3, 92(sp)                      # 4-byte Folded Spill
	slli	s10, s7, 4
	mv	a3, t5
	addi	t6, s1, 32
	sw	s1, 16(sp)                      # 4-byte Folded Spill
	addi	s1, s1, 16
	mul	s4, s7, t1
	srli	t2, t2, 28
	not	t3, t3
	addi	s6, s11, 16
	srli	t5, t0, 3
	srli	t0, t6, 3
	srli	s2, s1, 3
	slli	s4, s4, 1
	add	a4, a4, t2
	sltu	t2, s6, s11
	sw	a3, 112(sp)                     # 4-byte Folded Spill
	sltu	t6, a3, s6
	mul	s1, s7, t5
	add	a6, a6, t2
	mul	t2, s7, t0
	not	t6, t6
	and	t3, t3, t6
	mul	t6, s7, s2
	add	s4, s4, a0
	slli	s1, s1, 1
	slli	t2, t2, 1
	slli	t6, t6, 1
	add	s1, s1, a0
	add	t2, t2, a0
	add	a0, t6, a0
	sw	s11, 8(sp)                      # 4-byte Folded Spill
	sw	a2, 108(sp)                     # 4-byte Folded Spill
	or	a2, a2, s11
	andi	a5, a5, 384
	add	a5, s9, a5
	sw	a5, 84(sp)                      # 4-byte Folded Spill
	seqz	a5, a6
	lw	a6, 176(sp)                     # 4-byte Folded Reload
	and	a3, t3, a5
	sw	a3, 80(sp)                      # 4-byte Folded Spill
	sw	a2, 88(sp)                      # 4-byte Folded Spill
	addi	a2, a2, 2
	sw	a2, 56(sp)                      # 4-byte Folded Spill
	srai	a4, a4, 4
	sw	a4, 76(sp)                      # 4-byte Folded Spill
	add	a5, a1, s4
	add	s4, a1, s1
	add	s6, a1, t2
	add	t3, a1, a0
	seqz	a0, ra
	sw	a0, 72(sp)                      # 4-byte Folded Spill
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
	mv	a0, t1
	mv	a4, s2
	mv	ra, t0
	mv	s11, t5
	j	.LBB0_6
.LBB0_4:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	a6, ng
	#NO_APP
	slli	a5, a5, 1
	slli	s1, s9, 1
	lw	t6, 188(sp)                     # 4-byte Folded Reload
	or	a3, t3, t6
	lw	t2, 56(sp)                      # 4-byte Folded Reload
	add	a1, t2, a1
	addi	t2, t6, 8
	lw	s4, 128(sp)                     # 4-byte Folded Reload
	add	a5, s4, a5
	slli	a3, a3, 1
	mul	a1, a1, a7
	or	a2, a2, t2
	or	t2, t3, t2
	add	t3, a5, s1
	add	t6, a5, a3
	slli	a1, a1, 1
	slli	a2, a2, 1
	slli	t2, t2, 1
	add	s4, s4, a1
	add	s6, a5, a2
	add	s1, s4, s1
	add	a3, s4, a3
	flw	fs8, 0(t3)
	flw	fs9, 0(t6)
	flw	fs10, 0(s1)
	flw	fs11, 0(a3)
	add	a5, a5, t2
	sub	a1, s0, a6
	add	a2, s4, a2
	add	t2, s4, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a3, 164(sp)                     # 4-byte Folded Reload
	lw	t3, 160(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a3, t3
	#NO_APP
	flw	fs8, 0(s6)
	flw	fs9, 0(a5)
	flw	fs10, 0(a2)
	flw	fs11, 0(t2)
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	sub	a1, a1, a6
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, t3
	#NO_APP
	lw	a6, 176(sp)                     # 4-byte Folded Reload
	lw	s4, 152(sp)                     # 4-byte Folded Reload
	lw	s6, 148(sp)                     # 4-byte Folded Reload
.LBB0_5:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 140(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 4
	lw	a2, 136(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 2
	addi	a6, a6, 1
	lw	a5, 92(sp)                      # 4-byte Folded Reload
	add	s4, s4, a5
	addi	s11, s11, 16
	add	s6, s6, a5
	addi	ra, ra, 16
	andi	a1, a1, -32
	lw	t2, 84(sp)                      # 4-byte Folded Reload
	add	a1, t2, a1
	add	a1, a1, a2
	fsw	ft0, 0(a1)
	fsw	ft2, 8(a1)
	fsw	ft4, 16(a1)
	fsw	ft6, 24(a1)
	fsw	ft1, 64(a1)
	fsw	ft3, 72(a1)
	fsw	ft5, 80(a1)
	fsw	ft7, 88(a1)
	#APP
	.insn r 11, 4, 0, zero, a3, t3
	#NO_APP
	lw	t3, 144(sp)                     # 4-byte Folded Reload
	add	t3, t3, a5
	addi	a4, a4, 16
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	add	a5, a1, a5
	addi	a0, a0, 16
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	beq	a6, a1, .LBB0_116
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
	li	t6, 0
	sw	a6, 176(sp)                     # 4-byte Folded Spill
	slli	a6, a6, 4
	sw	a6, 188(sp)                     # 4-byte Folded Spill
	csrr	a2, tmask
	sw	a5, 156(sp)                     # 4-byte Folded Spill
	sw	t3, 144(sp)                     # 4-byte Folded Spill
	sw	s6, 148(sp)                     # 4-byte Folded Spill
	mv	s1, s6
	sw	s4, 152(sp)                     # 4-byte Folded Spill
	lw	s6, 96(sp)                      # 4-byte Folded Reload
	lw	s7, 100(sp)                     # 4-byte Folded Reload
	j	.LBB0_8
.LBB0_7:                                # %join_stub172
                                        #   in Loop: Header=BB0_8 Depth=2
	add	a1, t5, t6
	vx_join	a6
	andi	a1, a1, 12
	andi	a3, s6, 4
	or	a1, a1, s3
	or	a3, a3, s5
	slli	a1, a1, 3
	or	a1, a1, a3
	addi	a3, s7, 64
	addi	s6, s6, 256
	addi	t6, t6, 8
	add	s4, s4, s10
	add	s1, s1, s10
	add	t3, t3, s10
	add	a5, a5, s10
	sltu	a6, a3, s7
	xori	a6, a6, 1
	slli	a1, a1, 1
	add	a1, s0, a1
	sh	s9, 0(a1)
	vx_pred_n	a6, a2
	mv	s7, a3
	bnez	a6, .LBB0_16
.LBB0_8:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t2, 0
	lw	a1, 192(sp)                     # 4-byte Folded Reload
	slt	a6, t4, a1
	add	a1, a0, t6
	slt	a1, a1, a7
	and	a1, a6, a1
	vx_split_n	s9, a1
	beqz	a1, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=2
	add	a1, a5, s8
	lh	t2, 0(a1)
.LBB0_10:                               # %join_stub175
                                        #   in Loop: Header=BB0_8 Depth=2
	add	a1, t1, t6
	vx_join	s9
	li	s9, 0
	andi	a1, a1, 12
	addi	a3, s6, -192
	or	a1, a1, s3
	andi	a3, a3, 4
	slli	a1, a1, 3
	or	a3, a3, t1
	or	a1, a1, a3
	slli	a1, a1, 1
	add	a1, s0, a1
	sh	t2, 0(a1)
	add	a1, a4, t6
	slt	a1, a1, a7
	and	a1, a6, a1
	vx_split_n	t2, a1
	beqz	a1, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_8 Depth=2
	add	a1, t3, s8
	lh	s9, 0(a1)
.LBB0_12:                               # %join_stub174
                                        #   in Loop: Header=BB0_8 Depth=2
	add	a1, s2, t6
	vx_join	t2
	li	t2, 0
	andi	a1, a1, 12
	addi	a3, s6, -128
	or	a1, a1, s3
	andi	a3, a3, 4
	slli	a1, a1, 3
	or	a3, a3, s5
	or	a1, a1, a3
	slli	a1, a1, 1
	add	a1, s0, a1
	sh	s9, 0(a1)
	add	a1, ra, t6
	slt	a1, a1, a7
	and	a1, a6, a1
	vx_split_n	s9, a1
	beqz	a1, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_8 Depth=2
	add	a1, s1, s8
	lh	t2, 0(a1)
.LBB0_14:                               # %join_stub173
                                        #   in Loop: Header=BB0_8 Depth=2
	add	a1, t0, t6
	vx_join	s9
	li	s9, 0
	andi	a1, a1, 12
	add	a3, s11, t6
	slt	a3, a3, a7
	and	a3, a6, a3
	addi	a6, s6, -64
	or	a1, a1, s3
	andi	a6, a6, 4
	slli	a1, a1, 3
	or	a6, a6, t1
	or	a1, a1, a6
	slli	a1, a1, 1
	add	a1, s0, a1
	sh	t2, 0(a1)
	vx_split_n	a6, a3
	beqz	a3, .LBB0_7
# %bb.15:                               #   in Loop: Header=BB0_8 Depth=2
	add	a1, s4, s8
	lh	s9, 0(a1)
	j	.LBB0_7
.LBB0_16:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a2
	#NO_APP
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	srli	a1, a1, 28
	lw	s9, 188(sp)                     # 4-byte Folded Reload
	addi	a2, s9, 16
	sltu	a5, a2, s9
	sltu	a2, a7, a2
	#APP
	csrr	t2, tid
	#NO_APP
	add	a1, a1, a5
	not	a2, a2
	seqz	a1, a1
	lw	a3, 72(sp)                      # 4-byte Folded Reload
	and	a2, a3, a2
	and	a1, a2, a1
	lw	a2, 80(sp)                      # 4-byte Folded Reload
	and	a6, a2, a1
	srli	a1, t2, 1
	andi	a3, t2, 1
	sw	t2, 140(sp)                     # 4-byte Folded Spill
	slli	a2, t2, 1
	lw	a5, 108(sp)                     # 4-byte Folded Reload
	add	a5, a1, a5
	addi	t2, a3, 2
	addi	t3, a3, 4
	addi	t6, a3, 6
	slli	a5, a5, 3
	or	s1, a5, a3
	addi	s4, a5, 16
	or	s6, a5, t2
	or	s7, a5, t3
	or	a5, a5, t6
	slli	s1, s1, 2
	or	t2, s4, t2
	or	t3, s4, t3
	or	t6, s4, t6
	sw	a3, 136(sp)                     # 4-byte Folded Spill
	or	s4, s4, a3
	slli	s6, s6, 2
	lw	a3, 116(sp)                     # 4-byte Folded Reload
	add	s1, a3, s1
	slli	s4, s4, 2
	add	s6, a3, s6
	slli	t2, t2, 2
	add	s4, a3, s4
	add	t2, a3, t2
	flw	ft0, 0(s1)
	flw	ft1, 0(s4)
	flw	ft2, 0(s6)
	flw	ft3, 0(t2)
	lw	s4, 88(sp)                      # 4-byte Folded Reload
	add	s4, a1, s4
	slli	s7, s7, 2
	slli	a5, a5, 2
	add	s7, a3, s7
	slli	t3, t3, 2
	add	a5, a3, a5
	slli	t6, t6, 2
	add	t3, a3, t3
	add	t6, a3, t6
	flw	ft4, 0(s7)
	flw	ft5, 0(t3)
	flw	ft6, 0(a5)
	flw	ft7, 0(t6)
	andi	a2, a2, 2
	mul	a5, s4, a7
	or	s9, a2, s9
	addi	t3, a2, 4
	beqz	a6, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 60(sp)                      # 4-byte Folded Reload
	beqz	a3, .LBB0_4
.LBB0_18:                               #   in Loop: Header=BB0_6 Depth=1
	li	s7, 0
	li	a6, 0
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	addi	s1, a1, 1
	#APP
	csrr	a1, ng
	#NO_APP
	sw	a1, 124(sp)                     # 4-byte Folded Spill
	lw	a1, 112(sp)                     # 4-byte Folded Reload
	slt	a3, s4, a1
	slli	a5, a5, 1
	slt	t6, s9, a7
	li	t2, 1
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	add	a1, a1, a5
	sw	a1, 168(sp)                     # 4-byte Folded Spill
	sw	a3, 184(sp)                     # 4-byte Folded Spill
	sw	t6, 68(sp)                      # 4-byte Folded Spill
	and	a3, a3, t6
	sw	s1, 132(sp)                     # 4-byte Folded Spill
	or	s6, a2, s1
	vx_split_n	s1, a3
	slt	a1, s6, a7
	slli	t6, s9, 1
	beqz	a3, .LBB0_24
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	li	s7, 0
	xori	s9, a1, 1
	vx_split_n	a5, a1
	beqz	a1, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	add	a3, a3, t6
	sw	a3, 52(sp)                      # 4-byte Folded Spill
	andi	a3, a3, 3
	snez	s9, a3
	li	s7, 1
.LBB0_21:                               # %join_stub169
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	li	t2, 0
	li	a6, 0
	vx_split_n	a5, s9
	beqz	s9, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_6 Depth=1
	li	s7, 0
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	add	a3, a3, t6
	lhu	a6, 0(a3)
	li	t2, 1
.LBB0_23:                               # %join_stub168
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_24:                               # %join_stub170
                                        #   in Loop: Header=BB0_6 Depth=1
	addi	s4, s4, 2
	mul	a3, s4, a7
	slli	a3, a3, 1
	lw	a5, 128(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	sw	a3, 172(sp)                     # 4-byte Folded Spill
	vx_join	s1
	vx_split_n	s1, t2
                                        # implicit-def: $f24_f
	beqz	t2, .LBB0_28
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	li	t2, 0
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	and	a3, a3, a1
	vx_split_n	a5, a3
	beqz	a3, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_6 Depth=1
	slli	a3, s6, 1
	lw	t2, 168(sp)                     # 4-byte Folded Reload
	add	a3, t2, a3
	lh	t2, 0(a3)
	slli	t2, t2, 16
.LBB0_27:                               # %join_stub166
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a3, t2, a6
	fmv.w.x	fs8, a3
.LBB0_28:                               # %join_stub167
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s1
	vx_split_n	a5, s7
	beqz	s7, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 52(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a3)
.LBB0_30:                               # %join_stub165
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	t6, 64(sp)                      # 4-byte Folded Spill
	vx_join	a5
	li	a6, 0
	li	s1, 0
	lw	a3, 188(sp)                     # 4-byte Folded Reload
	or	a3, t3, a3
	lw	a5, 132(sp)                     # 4-byte Folded Reload
	or	t6, t3, a5
	li	t2, 1
	slt	s7, a3, a7
	slt	s9, t6, a7
	lw	a5, 184(sp)                     # 4-byte Folded Reload
	and	a5, a5, s7
	vx_split_n	t3, a5
	slli	a3, a3, 1
	sw	a3, 120(sp)                     # 4-byte Folded Spill
	beqz	a5, .LBB0_36
# %bb.31:                               #   in Loop: Header=BB0_6 Depth=1
	sw	s4, 180(sp)                     # 4-byte Folded Spill
	mv	s4, a2
	mv	a2, s7
	mv	s7, t6
	li	a6, 0
	xori	a5, s9, 1
	vx_split_n	t2, s9
	beqz	s9, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	add	a3, a3, a5
	sw	a3, 48(sp)                      # 4-byte Folded Spill
	andi	a3, a3, 3
	snez	a5, a3
	li	a6, 1
.LBB0_33:                               # %join_stub163
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t2
	mv	t6, s6
	li	t2, 0
	li	s1, 0
	vx_split_n	s6, a5
	beqz	a5, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	add	a3, a3, a5
	lhu	s1, 0(a3)
	li	t2, 1
.LBB0_35:                               # %join_stub162
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s6
	mv	s6, t6
	mv	t6, s7
	mv	s7, a2
	mv	a2, s4
	lw	s4, 180(sp)                     # 4-byte Folded Reload
.LBB0_36:                               # %join_stub164
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t3
	vx_split_n	t3, t2
                                        # implicit-def: $f25_f
	beqz	t2, .LBB0_40
# %bb.37:                               #   in Loop: Header=BB0_6 Depth=1
	li	t2, 0
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	and	a3, a3, s9
	vx_split_n	a5, a3
	beqz	a3, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_6 Depth=1
	slli	a3, t6, 1
	lw	t2, 168(sp)                     # 4-byte Folded Reload
	add	a3, t2, a3
	lh	t2, 0(a3)
	slli	t2, t2, 16
.LBB0_39:                               # %join_stub160
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a3, t2, s1
	fmv.w.x	fs9, a3
.LBB0_40:                               # %join_stub161
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t3
	vx_split_n	a5, a6
	beqz	a6, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 48(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a3)
.LBB0_42:                               # %join_stub159
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	li	a6, 0
	li	t3, 0
	lw	a3, 112(sp)                     # 4-byte Folded Reload
	slt	a3, s4, a3
	sw	a3, 180(sp)                     # 4-byte Folded Spill
	lw	a5, 68(sp)                      # 4-byte Folded Reload
	and	a3, a3, a5
	vx_split_n	s1, a3
	li	t2, 1
	beqz	a3, .LBB0_48
# %bb.43:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	xori	a5, a1, 1
	vx_split_n	t2, a1
	beqz	a1, .LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	lw	a5, 64(sp)                      # 4-byte Folded Reload
	add	a3, a3, a5
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	andi	a3, a3, 3
	snez	a5, a3
	li	a6, 1
.LBB0_45:                               # %join_stub157
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t2
	li	t2, 0
	li	t3, 0
	vx_split_n	s4, a5
	beqz	a5, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	lw	a5, 64(sp)                      # 4-byte Folded Reload
	add	a3, a3, a5
	lhu	t3, 0(a3)
	li	t2, 1
.LBB0_47:                               # %join_stub156
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s4
.LBB0_48:                               # %join_stub158
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s1
	vx_split_n	s1, t2
                                        # implicit-def: $f26_f
	beqz	t2, .LBB0_52
# %bb.49:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	lw	a3, 180(sp)                     # 4-byte Folded Reload
	and	a3, a3, a1
	vx_split_n	a1, a3
	beqz	a3, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_6 Depth=1
	slli	a3, s6, 1
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	lh	a5, 0(a3)
	slli	a5, a5, 16
.LBB0_51:                               # %join_stub154
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	or	a1, a5, t3
	fmv.w.x	fs10, a1
.LBB0_52:                               # %join_stub155
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s1
	vx_split_n	a1, a6
	beqz	a6, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 44(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a3)
.LBB0_54:                               # %join_stub153
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	li	a1, 0
	li	t3, 0
	lw	a3, 180(sp)                     # 4-byte Folded Reload
	and	a3, a3, s7
	vx_split_n	a6, a3
	li	t2, 1
	beqz	a3, .LBB0_60
# %bb.55:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	xori	a5, s9, 1
	vx_split_n	t2, s9
	beqz	s9, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	lw	a3, 120(sp)                     # 4-byte Folded Reload
	add	a1, a1, a3
	sw	a1, 40(sp)                      # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	a5, a1
	li	a1, 1
.LBB0_57:                               # %join_stub151
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t2
	li	t2, 0
	li	t3, 0
	vx_split_n	s1, a5
	beqz	a5, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	add	a3, a3, a5
	lhu	t3, 0(a3)
	li	t2, 1
.LBB0_59:                               # %join_stub150
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s1
.LBB0_60:                               # %join_stub152
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a6, t2
                                        # implicit-def: $f27_f
	beqz	t2, .LBB0_64
# %bb.61:                               #   in Loop: Header=BB0_6 Depth=1
	li	t2, 0
	lw	a3, 180(sp)                     # 4-byte Folded Reload
	and	a3, a3, s9
	vx_split_n	a5, a3
	beqz	a3, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_6 Depth=1
	slli	a3, t6, 1
	lw	t2, 172(sp)                     # 4-byte Folded Reload
	add	a3, t2, a3
	lh	t2, 0(a3)
	slli	t2, t2, 16
.LBB0_63:                               # %join_stub148
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a3, t2, t3
	fmv.w.x	fs11, a3
.LBB0_64:                               # %join_stub149
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a5, a1
	lw	a6, 164(sp)                     # 4-byte Folded Reload
	lw	t2, 160(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a1)
.LBB0_66:                               # %join_stub147
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	li	s4, 0
	li	s6, 0
	lw	a1, 124(sp)                     # 4-byte Folded Reload
	sub	a1, s0, a1
	addi	a3, a2, 8
	li	s1, 1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, t2
	#NO_APP
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	or	a5, a3, a5
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	or	t3, a3, a1
	slt	s9, a5, a7
	slt	a1, t3, a7
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	and	a3, a3, s9
	vx_split_n	a6, a3
	slli	t6, a5, 1
	beqz	a3, .LBB0_72
# %bb.67:                               #   in Loop: Header=BB0_6 Depth=1
	li	s4, 0
	xori	a5, a1, 1
	vx_split_n	t2, a1
	beqz	a1, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	add	a3, a3, t6
	sw	a3, 36(sp)                      # 4-byte Folded Spill
	andi	a3, a3, 3
	snez	a5, a3
	li	s4, 1
.LBB0_69:                               # %join_stub145
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t2
	li	s1, 0
	li	s6, 0
	vx_split_n	t2, a5
	beqz	a5, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_6 Depth=1
	li	s4, 0
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	add	a3, a3, t6
	lhu	s6, 0(a3)
	li	s1, 1
.LBB0_71:                               # %join_stub144
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t2
.LBB0_72:                               # %join_stub146
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a6, s1
                                        # implicit-def: $f24_f
	beqz	s1, .LBB0_76
# %bb.73:                               #   in Loop: Header=BB0_6 Depth=1
	li	t2, 0
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	and	a3, a3, a1
	vx_split_n	a5, a3
	beqz	a3, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_6 Depth=1
	slli	a3, t3, 1
	lw	t2, 168(sp)                     # 4-byte Folded Reload
	add	a3, t2, a3
	lh	t2, 0(a3)
	slli	t2, t2, 16
.LBB0_75:                               # %join_stub142
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a3, t2, s6
	fmv.w.x	fs8, a3
.LBB0_76:                               # %join_stub143
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a5, s4
	beqz	s4, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a3)
.LBB0_78:                               # %join_stub141
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	t6, 120(sp)                     # 4-byte Folded Spill
	sw	t3, 68(sp)                      # 4-byte Folded Spill
	vx_join	a5
	li	s7, 0
	li	a6, 0
	addi	a2, a2, 12
	li	t2, 1
	lw	a3, 188(sp)                     # 4-byte Folded Reload
	or	s4, a2, a3
	lw	a3, 132(sp)                     # 4-byte Folded Reload
	or	a2, a2, a3
	slt	s6, s4, a7
	slt	t6, a2, a7
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	and	a3, a3, s6
	vx_split_n	t3, a3
	slli	s4, s4, 1
	beqz	a3, .LBB0_84
# %bb.79:                               #   in Loop: Header=BB0_6 Depth=1
	li	s7, 0
	xori	a5, t6, 1
	vx_split_n	a6, t6
	beqz	t6, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	add	a3, a3, s4
	sw	a3, 32(sp)                      # 4-byte Folded Spill
	andi	a3, a3, 3
	snez	a5, a3
	li	s7, 1
.LBB0_81:                               # %join_stub139
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	li	t2, 0
	li	a6, 0
	vx_split_n	s1, a5
	beqz	a5, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_6 Depth=1
	li	s7, 0
	lw	a3, 168(sp)                     # 4-byte Folded Reload
	add	a3, a3, s4
	lhu	a6, 0(a3)
	li	t2, 1
.LBB0_83:                               # %join_stub138
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s1
.LBB0_84:                               # %join_stub140
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t3
	vx_split_n	t3, t2
                                        # implicit-def: $f25_f
	beqz	t2, .LBB0_88
# %bb.85:                               #   in Loop: Header=BB0_6 Depth=1
	li	t2, 0
	lw	a3, 184(sp)                     # 4-byte Folded Reload
	and	a3, a3, t6
	vx_split_n	a5, a3
	beqz	a3, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_6 Depth=1
	slli	a3, a2, 1
	lw	t2, 168(sp)                     # 4-byte Folded Reload
	add	a3, t2, a3
	lh	t2, 0(a3)
	slli	t2, t2, 16
.LBB0_87:                               # %join_stub136
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a3, t2, a6
	fmv.w.x	fs9, a3
.LBB0_88:                               # %join_stub137
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t3
	vx_split_n	a5, s7
	beqz	s7, .LBB0_90
# %bb.89:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 32(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a3)
.LBB0_90:                               # %join_stub135
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	li	a6, 0
	li	t3, 0
	lw	a3, 180(sp)                     # 4-byte Folded Reload
	and	a3, a3, s9
	vx_split_n	s1, a3
	li	t2, 1
	beqz	a3, .LBB0_96
# %bb.91:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	xori	a5, a1, 1
	vx_split_n	t2, a1
	beqz	a1, .LBB0_93
# %bb.92:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	add	a3, a3, a5
	sw	a3, 28(sp)                      # 4-byte Folded Spill
	andi	a3, a3, 3
	snez	a5, a3
	li	a6, 1
.LBB0_93:                               # %join_stub133
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t2
	li	t2, 0
	li	t3, 0
	vx_split_n	s7, a5
	beqz	a5, .LBB0_95
# %bb.94:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	add	a3, a3, a5
	lhu	t3, 0(a3)
	li	t2, 1
.LBB0_95:                               # %join_stub132
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s7
.LBB0_96:                               # %join_stub134
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s1
	vx_split_n	s1, t2
                                        # implicit-def: $f26_f
	beqz	t2, .LBB0_100
# %bb.97:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	lw	a3, 180(sp)                     # 4-byte Folded Reload
	and	a3, a3, a1
	vx_split_n	a1, a3
	beqz	a3, .LBB0_99
# %bb.98:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 68(sp)                      # 4-byte Folded Reload
	slli	a3, a3, 1
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	add	a3, a5, a3
	lh	a5, 0(a3)
	slli	a5, a5, 16
.LBB0_99:                               # %join_stub130
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	or	a1, a5, t3
	fmv.w.x	fs10, a1
.LBB0_100:                              # %join_stub131
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s1
	vx_split_n	a1, a6
	beqz	a6, .LBB0_102
# %bb.101:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a3, 28(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a3)
.LBB0_102:                              # %join_stub129
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	li	a1, 0
	li	t3, 0
	lw	a3, 180(sp)                     # 4-byte Folded Reload
	and	a3, a3, s6
	vx_split_n	a6, a3
	li	t2, 1
	lw	s6, 148(sp)                     # 4-byte Folded Reload
	beqz	a3, .LBB0_108
# %bb.103:                              #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	xori	a5, t6, 1
	vx_split_n	t2, t6
	beqz	t6, .LBB0_105
# %bb.104:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 172(sp)                     # 4-byte Folded Reload
	add	a1, a1, s4
	sw	a1, 24(sp)                      # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	a5, a1
	li	a1, 1
.LBB0_105:                              # %join_stub127
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t2
	li	t2, 0
	li	t3, 0
	vx_split_n	s1, a5
	beqz	a5, .LBB0_107
# %bb.106:                              #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	add	s4, a3, s4
	lhu	t3, 0(s4)
	li	t2, 1
.LBB0_107:                              # %join_stub126
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s1
.LBB0_108:                              # %join_stub128
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a6, t2
                                        # implicit-def: $f27_f
	lw	s4, 152(sp)                     # 4-byte Folded Reload
	beqz	t2, .LBB0_112
# %bb.109:                              #   in Loop: Header=BB0_6 Depth=1
	li	t2, 0
	lw	a3, 180(sp)                     # 4-byte Folded Reload
	and	a3, a3, t6
	vx_split_n	a5, a3
	beqz	a3, .LBB0_111
# %bb.110:                              #   in Loop: Header=BB0_6 Depth=1
	slli	a2, a2, 1
	lw	a3, 172(sp)                     # 4-byte Folded Reload
	add	a2, a3, a2
	lh	t2, 0(a2)
	slli	t2, t2, 16
.LBB0_111:                              # %join_stub124
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a2, t2, t3
	fmv.w.x	fs11, a2
.LBB0_112:                              # %join_stub125
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a2, a1
	lw	a3, 164(sp)                     # 4-byte Folded Reload
	lw	t3, 160(sp)                     # 4-byte Folded Reload
	lw	a6, 176(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_114
# %bb.113:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a1)
.LBB0_114:                              # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	lw	a2, 124(sp)                     # 4-byte Folded Reload
	sub	a1, a1, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a3, t3
	#NO_APP
	j	.LBB0_5
.LBB0_115:
	slli	a2, a2, 4
	or	t4, s8, t0
	j	.LBB0_117
.LBB0_116:                              # %.loopexit.loopexit
	lw	t5, 112(sp)                     # 4-byte Folded Reload
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	lw	s1, 16(sp)                      # 4-byte Folded Reload
	lw	t6, 12(sp)                      # 4-byte Folded Reload
	lw	a2, 8(sp)                       # 4-byte Folded Reload
.LBB0_117:                              # %.loopexit
	lw	a0, 116(sp)                     # 4-byte Folded Reload
	add	a0, a0, t6
	add	t1, t1, a2
	slli	a1, t4, 2
	li	a2, 127
	sub	a5, a2, s1
	lw	a3, 192(sp)                     # 4-byte Folded Reload
	mul	a2, a3, t1
	slli	a2, a2, 2
	add	a2, a2, a1
	slli	a1, a3, 3
	add	a2, t2, a2
	csrr	a4, tmask
	srli	a5, a5, 3
	andi	a5, a5, -2
	add	a5, t1, a5
	addi	a5, a5, 2
	slt	a3, t4, a3
	j	.LBB0_119
.LBB0_118:                              # %join_stub171
                                        #   in Loop: Header=BB0_119 Depth=1
	vx_join	a6
	addi	a0, a0, 64
	add	a2, a2, a1
	addi	t1, t1, 2
	xor	a6, t1, a5
	seqz	a6, a6
	vx_pred_n	a6, a4
	bnez	a6, .LBB0_121
.LBB0_119:                              # =>This Inner Loop Header: Depth=1
	slt	a6, t1, t5
	and	a7, a3, a6
	vx_split_n	a6, a7
	beqz	a7, .LBB0_118
# %bb.120:                              #   in Loop: Header=BB0_119 Depth=1
	flw	fa5, 0(a0)
	fsw	fa5, 0(a2)
	j	.LBB0_118
.LBB0_121:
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
