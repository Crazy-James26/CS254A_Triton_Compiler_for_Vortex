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
	lw	ra, 8(a0)
	lw	t3, 16(a0)
	lw	t0, 24(a0)
	lw	a2, 28(a0)
	lw	a7, 32(a0)
	sw	a3, 132(sp)                     # 4-byte Folded Spill
	sw	a3, 224(sp)
	sw	ra, 220(sp)
	sw	t3, 216(sp)
	sw	t0, 212(sp)
	sw	a2, 192(sp)                     # 4-byte Folded Spill
	sw	a2, 208(sp)
	sw	a7, 204(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 200(sp)
	#APP
	csrr	a2, 3287
	#NO_APP
	sw	a2, 196(sp)
	#APP
	csrr	s2, 3283
	#NO_APP
	#APP
	csrr	a5, 3295
	#NO_APP
	li	a3, 127
	slli	s1, s2, 2
	sub	a4, a3, s2
	add	a3, a5, s1
	srli	a4, a4, 4
	sw	a5, 116(sp)                     # 4-byte Folded Spill
	add	a5, s1, a5
	slli	a4, a4, 6
	add	a4, a4, a5
	addi	a4, a4, 64
	csrr	a5, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a3)
	addi	a3, a3, 64
	xor	a6, a3, a4
	seqz	a6, a6
	vx_pred_n	a6, a5
	beqz	a6, .LBB0_1
# %bb.2:
	#APP
	csrr	a5, 3280
	#NO_APP
	#APP
	csrr	a6, 3282
	#NO_APP
	addi	a3, a7, 15
	#APP
	.insn r 11, 4, 0, zero, a5, a6
	#NO_APP
	slli	t2, a2, 3
	li	a4, 15
	andi	s8, s2, 7
	srli	t1, s2, 3
	bge	a4, a3, .LBB0_115
# %bb.3:
	sw	a6, 164(sp)                     # 4-byte Folded Spill
	sw	a5, 168(sp)                     # 4-byte Folded Spill
	sw	t3, 16(sp)                      # 4-byte Folded Spill
	sw	zero, 180(sp)                   # 4-byte Folded Spill
	srai	t3, a3, 31
	lw	a4, 116(sp)                     # 4-byte Folded Reload
	addi	s0, a4, 512
	srai	a5, t0, 31
	mv	s10, t0
	slti	t5, t0, 0
	lui	t6, 32768
	srli	t0, a0, 28
	slli	a1, a0, 4
	andi	a6, a7, 1
	sw	a6, 188(sp)                     # 4-byte Folded Spill
	andi	a6, s2, 12
	slli	t4, s2, 5
	sw	t4, 184(sp)                     # 4-byte Folded Spill
	lw	t4, 132(sp)                     # 4-byte Folded Reload
	andi	t4, t4, 3
	sw	t4, 60(sp)                      # 4-byte Folded Spill
	or	t4, s8, t2
	srli	s3, s8, 1
	addi	t2, a4, 640
	sw	t2, 108(sp)                     # 4-byte Folded Spill
	addi	s5, t1, 2
	addi	t2, s2, -64
	sw	t2, 104(sp)                     # 4-byte Folded Spill
	sw	s1, 8(sp)                       # 4-byte Folded Spill
	addi	t2, s1, 192
	sw	t2, 100(sp)                     # 4-byte Folded Spill
	addi	t2, s2, 48
	slli	s8, s8, 1
	slli	a2, a2, 4
	addi	s1, s2, 32
	sw	s2, 12(sp)                      # 4-byte Folded Spill
	addi	s2, s2, 16
	lw	s11, 192(sp)                    # 4-byte Folded Reload
	mul	s7, s11, t1
	srli	t3, t3, 28
	not	t5, t5
	addi	t6, t6, -1
	addi	s9, a1, 16
	srli	s4, t2, 3
	srli	s6, s1, 3
	srli	s1, s2, 3
	slli	s7, s7, 1
	add	t3, a3, t3
	sltu	a0, a0, t6
	sltu	a3, s9, a1
	mul	t2, s11, s4
	and	a0, t5, a0
	mul	t5, s11, s6
	add	a3, t0, a3
	xor	t0, a3, a5
	sltu	a3, a5, a3
	mul	a5, s11, s1
	add	s7, s7, a2
	slli	t2, t2, 1
	slli	t5, t5, 1
	slli	a5, a5, 1
	add	t2, t2, a2
	add	t5, t5, a2
	add	a2, a5, a2
	slli	a5, s11, 5
	sw	a5, 96(sp)                      # 4-byte Folded Spill
	sw	s10, 56(sp)                     # 4-byte Folded Spill
	sltu	a5, s10, s9
	czero.eqz	t6, a3, t0
	czero.nez	a5, a5, t0
	slli	a3, s11, 4
	add	t0, ra, s7
	add	s2, ra, t2
	add	t5, ra, t5
	add	ra, ra, a2
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	sw	a1, 4(sp)                       # 4-byte Folded Spill
	sw	a6, 112(sp)                     # 4-byte Folded Spill
	or	a6, a6, a1
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	andi	a1, a1, 384
	add	a1, a4, a1
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	or	a1, a5, t6
	sw	a6, 92(sp)                      # 4-byte Folded Spill
	addi	a6, a6, 2
	sw	a6, 52(sp)                      # 4-byte Folded Spill
	srai	a4, t3, 4
	sw	a4, 84(sp)                      # 4-byte Folded Spill
	mv	a5, t5
	xori	a1, a1, 1
	and	a0, a0, a1
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	seqz	a0, a0
	sw	a0, 76(sp)                      # 4-byte Folded Spill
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
	mv	s7, t1
	mv	s11, s1
	mv	s10, s6
	mv	s9, s4
	j	.LBB0_6
.LBB0_4:                                #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	a4, ng
	#NO_APP
	slli	a5, a5, 1
	slli	a6, s2, 1
	lw	t3, 188(sp)                     # 4-byte Folded Reload
	or	t0, a0, t3
	lw	t2, 52(sp)                      # 4-byte Folded Reload
	add	a1, t2, a1
	addi	t2, t3, 8
	lw	t5, 132(sp)                     # 4-byte Folded Reload
	add	a5, t5, a5
	slli	t0, t0, 1
	mul	a1, a1, a7
	or	a2, a2, t2
	or	a0, a0, t2
	add	t2, a5, a6
	add	t3, a5, t0
	slli	a1, a1, 1
	slli	a2, a2, 1
	slli	a0, a0, 1
	add	t5, t5, a1
	add	t6, a5, a2
	add	a6, t5, a6
	add	t0, t5, t0
	flw	fs8, 0(t2)
	flw	fs9, 0(t3)
	flw	fs10, 0(a6)
	flw	fs11, 0(t0)
	add	a5, a5, a0
	sub	a1, s0, a4
	add	a2, t5, a2
	add	a0, t5, a0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a6, 168(sp)                     # 4-byte Folded Reload
	lw	t2, 164(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a6, t2
	#NO_APP
	flw	fs8, 0(t6)
	flw	fs9, 0(a5)
	flw	fs10, 0(a2)
	flw	fs11, 0(a0)
	lw	a1, 108(sp)                     # 4-byte Folded Reload
	sub	a1, a1, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, t2
	#NO_APP
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	lw	t0, 160(sp)                     # 4-byte Folded Reload
	lw	s2, 156(sp)                     # 4-byte Folded Reload
	lw	a5, 152(sp)                     # 4-byte Folded Reload
.LBB0_5:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 140(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 4
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 2
	addi	a2, a2, 1
	lw	a4, 96(sp)                      # 4-byte Folded Reload
	add	s2, s2, a4
	addi	s9, s9, 16
	add	a5, a5, a4
	addi	s10, s10, 16
	andi	a0, a0, -32
	lw	t3, 88(sp)                      # 4-byte Folded Reload
	add	a0, t3, a0
	add	a0, a0, a1
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	#APP
	.insn r 11, 4, 0, zero, a6, t2
	#NO_APP
	lw	ra, 148(sp)                     # 4-byte Folded Reload
	add	ra, ra, a4
	addi	s11, s11, 16
	add	t0, t0, a4
	addi	s7, s7, 16
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	beq	a2, a0, .LBB0_116
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
	li	t5, 0
	sw	a2, 180(sp)                     # 4-byte Folded Spill
	slli	a2, a2, 4
	sw	a2, 188(sp)                     # 4-byte Folded Spill
	csrr	a1, tmask
	sw	t0, 160(sp)                     # 4-byte Folded Spill
	mv	a2, t0
	sw	ra, 148(sp)                     # 4-byte Folded Spill
	mv	a4, ra
	sw	a5, 152(sp)                     # 4-byte Folded Spill
	sw	s2, 156(sp)                     # 4-byte Folded Spill
	mv	t0, s2
	lw	t3, 100(sp)                     # 4-byte Folded Reload
	lw	t6, 104(sp)                     # 4-byte Folded Reload
	j	.LBB0_8
.LBB0_7:                                # %join_stub170
                                        #   in Loop: Header=BB0_8 Depth=2
	add	a0, s4, t5
	vx_join	t2
	andi	a0, a0, 12
	andi	t2, t3, 4
	or	a0, a0, s3
	or	t2, t2, s5
	slli	a0, a0, 3
	or	a0, a0, t2
	addi	t2, t6, 64
	addi	t3, t3, 256
	addi	t5, t5, 8
	add	t0, t0, a3
	add	a5, a5, a3
	add	a4, a4, a3
	add	a2, a2, a3
	sltu	t6, t2, t6
	xori	s2, t6, 1
	slli	a0, a0, 1
	add	a0, s0, a0
	sh	a6, 0(a0)
	vx_pred_n	s2, a1
	mv	t6, t2
	bnez	s2, .LBB0_16
.LBB0_8:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t2, 0
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	slt	s2, t4, a0
	add	a0, s7, t5
	slt	a0, a0, a7
	and	a0, s2, a0
	vx_split_n	a6, a0
	beqz	a0, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=2
	add	a0, a2, s8
	lh	t2, 0(a0)
.LBB0_10:                               # %join_stub173
                                        #   in Loop: Header=BB0_8 Depth=2
	add	a0, t1, t5
	vx_join	a6
	li	a6, 0
	andi	a0, a0, 12
	addi	ra, t3, -192
	or	a0, a0, s3
	andi	ra, ra, 4
	slli	a0, a0, 3
	or	ra, ra, t1
	or	a0, a0, ra
	slli	a0, a0, 1
	add	a0, s0, a0
	sh	t2, 0(a0)
	add	a0, s11, t5
	slt	a0, a0, a7
	and	a0, s2, a0
	vx_split_n	t2, a0
	beqz	a0, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_8 Depth=2
	add	a0, a4, s8
	lh	a6, 0(a0)
.LBB0_12:                               # %join_stub172
                                        #   in Loop: Header=BB0_8 Depth=2
	add	a0, s1, t5
	vx_join	t2
	li	t2, 0
	andi	a0, a0, 12
	addi	ra, t3, -128
	or	a0, a0, s3
	andi	ra, ra, 4
	slli	a0, a0, 3
	or	ra, ra, s5
	or	a0, a0, ra
	slli	a0, a0, 1
	add	a0, s0, a0
	sh	a6, 0(a0)
	add	a0, s10, t5
	slt	a0, a0, a7
	and	a0, s2, a0
	vx_split_n	a6, a0
	beqz	a0, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_8 Depth=2
	add	a0, a5, s8
	lh	t2, 0(a0)
.LBB0_14:                               # %join_stub171
                                        #   in Loop: Header=BB0_8 Depth=2
	add	a0, s6, t5
	vx_join	a6
	li	a6, 0
	andi	a0, a0, 12
	add	ra, s9, t5
	slt	ra, ra, a7
	and	s2, s2, ra
	addi	ra, t3, -64
	or	a0, a0, s3
	andi	ra, ra, 4
	slli	a0, a0, 3
	or	ra, ra, t1
	or	a0, a0, ra
	slli	a0, a0, 1
	add	a0, s0, a0
	sh	t2, 0(a0)
	vx_split_n	t2, s2
	beqz	s2, .LBB0_7
# %bb.15:                               #   in Loop: Header=BB0_8 Depth=2
	add	a0, t0, s8
	lh	a6, 0(a0)
	j	.LBB0_7
.LBB0_16:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	lw	a1, 164(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	lw	a0, 180(sp)                     # 4-byte Folded Reload
	srli	a0, a0, 28
	lw	ra, 188(sp)                     # 4-byte Folded Reload
	addi	a1, ra, 16
	sltu	a2, a1, ra
	sltu	a1, a7, a1
	#APP
	csrr	a5, tid
	#NO_APP
	add	a0, a0, a2
	not	a1, a1
	seqz	a0, a0
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	and	a1, a2, a1
	and	a0, a1, a0
	lw	a4, 80(sp)                      # 4-byte Folded Reload
	and	a4, a4, a0
	srli	a1, a5, 1
	andi	s2, a5, 1
	sw	a5, 140(sp)                     # 4-byte Folded Spill
	slli	a2, a5, 1
	lw	a0, 112(sp)                     # 4-byte Folded Reload
	add	a0, a1, a0
	addi	a5, s2, 2
	addi	a6, s2, 4
	addi	t0, s2, 6
	slli	a0, a0, 3
	or	t2, a0, s2
	addi	t3, a0, 16
	or	t5, a0, a5
	or	t6, a0, a6
	or	a0, a0, t0
	slli	t2, t2, 2
	or	a5, t3, a5
	or	a6, t3, a6
	or	t0, t3, t0
	sw	s2, 144(sp)                     # 4-byte Folded Spill
	or	t3, t3, s2
	slli	t5, t5, 2
	lw	s2, 116(sp)                     # 4-byte Folded Reload
	add	t2, s2, t2
	slli	t3, t3, 2
	add	t5, s2, t5
	slli	a5, a5, 2
	add	t3, s2, t3
	add	a5, s2, a5
	flw	ft0, 0(t2)
	flw	ft1, 0(t3)
	flw	ft2, 0(t5)
	flw	ft3, 0(a5)
	lw	t3, 92(sp)                      # 4-byte Folded Reload
	add	t3, a1, t3
	slli	t6, t6, 2
	slli	a0, a0, 2
	add	t6, s2, t6
	slli	a6, a6, 2
	add	a0, s2, a0
	slli	t0, t0, 2
	add	a6, s2, a6
	add	t0, s2, t0
	flw	ft4, 0(t6)
	flw	ft5, 0(a6)
	flw	ft6, 0(a0)
	flw	ft7, 0(t0)
	andi	a2, a2, 2
	mul	a5, t3, a7
	or	s2, a2, ra
	addi	a0, a2, 4
	beqz	a4, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a4, 60(sp)                      # 4-byte Folded Reload
	beqz	a4, .LBB0_4
.LBB0_18:                               #   in Loop: Header=BB0_6 Depth=1
	li	a4, 0
	li	t6, 0
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	addi	t0, a1, 1
	#APP
	csrr	a1, ng
	#NO_APP
	sw	a1, 128(sp)                     # 4-byte Folded Spill
	lw	t5, 56(sp)                      # 4-byte Folded Reload
	slt	a6, t3, t5
	slli	a5, a5, 1
	slt	ra, s2, a7
	li	t2, 1
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	add	a1, a1, a5
	sw	a1, 172(sp)                     # 4-byte Folded Spill
	sw	a6, 184(sp)                     # 4-byte Folded Spill
	sw	ra, 72(sp)                      # 4-byte Folded Spill
	and	a5, a6, ra
	sw	t0, 136(sp)                     # 4-byte Folded Spill
	or	a1, a2, t0
	vx_split_n	a6, a5
	sw	a1, 68(sp)                      # 4-byte Folded Spill
	slt	a1, a1, a7
	slli	s2, s2, 1
	sw	s2, 124(sp)                     # 4-byte Folded Spill
	beqz	a5, .LBB0_24
# %bb.19:                               #   in Loop: Header=BB0_6 Depth=1
	li	a4, 0
	xori	s2, a1, 1
	vx_split_n	a5, a1
	beqz	a1, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a4, 172(sp)                     # 4-byte Folded Reload
	lw	t0, 124(sp)                     # 4-byte Folded Reload
	add	a4, a4, t0
	sw	a4, 48(sp)                      # 4-byte Folded Spill
	andi	a4, a4, 3
	snez	s2, a4
	li	a4, 1
.LBB0_21:                               # %join_stub167
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	li	t2, 0
	li	t6, 0
	vx_split_n	a5, s2
	beqz	s2, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_6 Depth=1
	li	a4, 0
	lw	t0, 172(sp)                     # 4-byte Folded Reload
	lw	t2, 124(sp)                     # 4-byte Folded Reload
	add	t0, t0, t2
	lhu	t6, 0(t0)
	li	t2, 1
.LBB0_23:                               # %join_stub166
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
.LBB0_24:                               # %join_stub168
                                        #   in Loop: Header=BB0_6 Depth=1
	addi	t3, t3, 2
	mul	a5, t3, a7
	slli	a5, a5, 1
	lw	t0, 132(sp)                     # 4-byte Folded Reload
	add	a5, t0, a5
	sw	a5, 176(sp)                     # 4-byte Folded Spill
	vx_join	a6
	vx_split_n	a6, t2
                                        # implicit-def: $f24_f
	beqz	t2, .LBB0_28
# %bb.25:                               #   in Loop: Header=BB0_6 Depth=1
	li	t0, 0
	lw	a5, 184(sp)                     # 4-byte Folded Reload
	and	t2, a5, a1
	vx_split_n	a5, t2
	beqz	t2, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_6 Depth=1
	lw	t0, 68(sp)                      # 4-byte Folded Reload
	slli	t0, t0, 1
	lw	t2, 172(sp)                     # 4-byte Folded Reload
	add	t0, t2, t0
	lh	t0, 0(t0)
	slli	t0, t0, 16
.LBB0_27:                               # %join_stub164
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a5, t0, t6
	fmv.w.x	fs8, a5
.LBB0_28:                               # %join_stub165
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a5, a4
	beqz	a4, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a4, 48(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a4)
.LBB0_30:                               # %join_stub163
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	li	t6, 0
	li	a6, 0
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	or	a5, a0, a5
	lw	a4, 136(sp)                     # 4-byte Folded Reload
	or	a4, a0, a4
	li	t2, 1
	slt	a0, a5, a7
	sw	a4, 64(sp)                      # 4-byte Folded Spill
	slt	a4, a4, a7
	lw	t0, 184(sp)                     # 4-byte Folded Reload
	and	t0, t0, a0
	vx_split_n	s2, t0
	slli	a5, a5, 1
	sw	a5, 120(sp)                     # 4-byte Folded Spill
	beqz	t0, .LBB0_36
# %bb.31:                               #   in Loop: Header=BB0_6 Depth=1
	li	t6, 0
	xori	a5, a4, 1
	vx_split_n	a6, a4
	beqz	a4, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	lw	t0, 120(sp)                     # 4-byte Folded Reload
	add	a5, a5, t0
	sw	a5, 44(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 3
	snez	a5, a5
	li	t6, 1
.LBB0_33:                               # %join_stub161
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	li	t2, 0
	li	a6, 0
	vx_split_n	t0, a5
	beqz	a5, .LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_6 Depth=1
	li	t6, 0
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	lw	a6, 120(sp)                     # 4-byte Folded Reload
	add	a5, a5, a6
	lhu	a6, 0(a5)
	li	t2, 1
.LBB0_35:                               # %join_stub160
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
.LBB0_36:                               # %join_stub162
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s2
	vx_split_n	s2, t2
                                        # implicit-def: $f25_f
	beqz	t2, .LBB0_40
# %bb.37:                               #   in Loop: Header=BB0_6 Depth=1
	li	t0, 0
	lw	a5, 184(sp)                     # 4-byte Folded Reload
	and	t2, a5, a4
	vx_split_n	a5, t2
	beqz	t2, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_6 Depth=1
	lw	t0, 64(sp)                      # 4-byte Folded Reload
	slli	t0, t0, 1
	lw	t2, 172(sp)                     # 4-byte Folded Reload
	add	t0, t2, t0
	lh	t0, 0(t0)
	slli	t0, t0, 16
.LBB0_39:                               # %join_stub158
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a5, t0, a6
	fmv.w.x	fs9, a5
.LBB0_40:                               # %join_stub159
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s2
	vx_split_n	a5, t6
	beqz	t6, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a6, 44(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a6)
.LBB0_42:                               # %join_stub157
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	li	t6, 0
	li	s2, 0
	slt	t3, t3, t5
	lw	a5, 72(sp)                      # 4-byte Folded Reload
	and	a5, t3, a5
	vx_split_n	a6, a5
	li	t0, 1
	lw	t5, 164(sp)                     # 4-byte Folded Reload
	beqz	a5, .LBB0_48
# %bb.43:                               #   in Loop: Header=BB0_6 Depth=1
	li	t6, 0
	xori	a5, a1, 1
	vx_split_n	t0, a1
	beqz	a1, .LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	lw	t2, 124(sp)                     # 4-byte Folded Reload
	add	a5, a5, t2
	sw	a5, 40(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 3
	snez	a5, a5
	li	t6, 1
.LBB0_45:                               # %join_stub155
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	li	t0, 0
	li	s2, 0
	vx_split_n	t2, a5
	beqz	a5, .LBB0_47
# %bb.46:                               #   in Loop: Header=BB0_6 Depth=1
	li	t6, 0
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	lw	t0, 124(sp)                     # 4-byte Folded Reload
	add	a5, a5, t0
	lhu	s2, 0(a5)
	li	t0, 1
.LBB0_47:                               # %join_stub154
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t2
.LBB0_48:                               # %join_stub156
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a6, t0
                                        # implicit-def: $f26_f
	beqz	t0, .LBB0_52
# %bb.49:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	and	t0, t3, a1
	vx_split_n	a1, t0
	beqz	t0, .LBB0_51
# %bb.50:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 68(sp)                      # 4-byte Folded Reload
	slli	a5, a5, 1
	lw	t0, 176(sp)                     # 4-byte Folded Reload
	add	a5, t0, a5
	lh	a5, 0(a5)
	slli	a5, a5, 16
.LBB0_51:                               # %join_stub152
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	or	a1, a5, s2
	fmv.w.x	fs10, a1
.LBB0_52:                               # %join_stub153
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a1, t6
	beqz	t6, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 40(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a5)
.LBB0_54:                               # %join_stub151
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	li	a1, 0
	li	a6, 0
	and	a5, t3, a0
	vx_split_n	a0, a5
	li	t0, 1
	beqz	a5, .LBB0_60
# %bb.55:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	xori	a5, a4, 1
	vx_split_n	a6, a4
	beqz	a4, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	add	a1, a1, a5
	sw	a1, 36(sp)                      # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	a5, a1
	li	a1, 1
.LBB0_57:                               # %join_stub149
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	li	t0, 0
	li	a6, 0
	vx_split_n	t2, a5
	beqz	a5, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	lw	a6, 120(sp)                     # 4-byte Folded Reload
	add	a5, a5, a6
	lhu	a6, 0(a5)
	li	t0, 1
.LBB0_59:                               # %join_stub148
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t2
.LBB0_60:                               # %join_stub150
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	vx_split_n	a0, t0
                                        # implicit-def: $f27_f
	beqz	t0, .LBB0_64
# %bb.61:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	and	t0, t3, a4
	vx_split_n	a4, t0
	beqz	t0, .LBB0_63
# %bb.62:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 64(sp)                      # 4-byte Folded Reload
	slli	a5, a5, 1
	lw	t0, 176(sp)                     # 4-byte Folded Reload
	add	a5, t0, a5
	lh	a5, 0(a5)
	slli	a5, a5, 16
.LBB0_63:                               # %join_stub146
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	or	a4, a5, a6
	fmv.w.x	fs11, a4
.LBB0_64:                               # %join_stub147
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	vx_split_n	a0, a1
	beqz	a1, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a1)
.LBB0_66:                               # %join_stub145
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	li	a0, 0
	li	a4, 0
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	sub	a1, s0, a1
	addi	a5, a2, 8
	li	a6, 1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t5
	#NO_APP
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	or	t2, a5, a1
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	or	t5, a5, a1
	slt	t6, t2, a7
	slt	a1, t5, a7
	lw	a5, 184(sp)                     # 4-byte Folded Reload
	and	a5, a5, t6
	vx_split_n	t0, a5
	slli	t2, t2, 1
	sw	t2, 124(sp)                     # 4-byte Folded Spill
	beqz	a5, .LBB0_72
# %bb.67:                               #   in Loop: Header=BB0_6 Depth=1
	li	a0, 0
	xori	a5, a1, 1
	vx_split_n	a4, a1
	beqz	a1, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 172(sp)                     # 4-byte Folded Reload
	lw	a5, 124(sp)                     # 4-byte Folded Reload
	add	a0, a0, a5
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	andi	a0, a0, 3
	snez	a5, a0
	li	a0, 1
.LBB0_69:                               # %join_stub143
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a4
	li	a6, 0
	li	a4, 0
	vx_split_n	t2, a5
	beqz	a5, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_6 Depth=1
	li	a0, 0
	lw	a4, 172(sp)                     # 4-byte Folded Reload
	lw	a5, 124(sp)                     # 4-byte Folded Reload
	add	a4, a4, a5
	lhu	a4, 0(a4)
	li	a6, 1
.LBB0_71:                               # %join_stub142
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t2
.LBB0_72:                               # %join_stub144
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	vx_split_n	t0, a6
                                        # implicit-def: $f24_f
	beqz	a6, .LBB0_76
# %bb.73:                               #   in Loop: Header=BB0_6 Depth=1
	li	a6, 0
	lw	a5, 184(sp)                     # 4-byte Folded Reload
	and	t2, a5, a1
	vx_split_n	a5, t2
	beqz	t2, .LBB0_75
# %bb.74:                               #   in Loop: Header=BB0_6 Depth=1
	slli	a6, t5, 1
	lw	t2, 172(sp)                     # 4-byte Folded Reload
	add	a6, t2, a6
	lh	a6, 0(a6)
	slli	a6, a6, 16
.LBB0_75:                               # %join_stub140
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a5
	or	a4, a6, a4
	fmv.w.x	fs8, a4
.LBB0_76:                               # %join_stub141
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	t0
	vx_split_n	a4, a0
	beqz	a0, .LBB0_78
# %bb.77:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a0)
.LBB0_78:                               # %join_stub139
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	t5, 120(sp)                     # 4-byte Folded Spill
	vx_join	a4
	li	t0, 0
	li	a6, 0
	addi	a2, a2, 12
	li	t2, 1
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	or	t5, a2, a0
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	or	a2, a2, a0
	slt	a0, t5, a7
	sw	a2, 188(sp)                     # 4-byte Folded Spill
	slt	a4, a2, a7
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	and	a2, a2, a0
	vx_split_n	s2, a2
	slli	t5, t5, 1
	beqz	a2, .LBB0_84
# %bb.79:                               #   in Loop: Header=BB0_6 Depth=1
	li	t0, 0
	xori	a5, a4, 1
	vx_split_n	a2, a4
	beqz	a4, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	add	a5, a5, t5
	sw	a5, 28(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 3
	snez	a5, a5
	li	t0, 1
.LBB0_81:                               # %join_stub137
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	li	t2, 0
	li	a6, 0
	vx_split_n	a2, a5
	beqz	a5, .LBB0_83
# %bb.82:                               #   in Loop: Header=BB0_6 Depth=1
	li	t0, 0
	lw	a5, 172(sp)                     # 4-byte Folded Reload
	add	a5, a5, t5
	lhu	a6, 0(a5)
	li	t2, 1
.LBB0_83:                               # %join_stub136
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
.LBB0_84:                               # %join_stub138
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s2
	vx_split_n	s2, t2
                                        # implicit-def: $f25_f
	beqz	t2, .LBB0_88
# %bb.85:                               #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	and	t2, a2, a4
	vx_split_n	a2, t2
	beqz	t2, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 188(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 1
	lw	t2, 172(sp)                     # 4-byte Folded Reload
	add	a5, t2, a5
	lh	a5, 0(a5)
	slli	a5, a5, 16
.LBB0_87:                               # %join_stub134
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	or	a2, a5, a6
	fmv.w.x	fs9, a2
.LBB0_88:                               # %join_stub135
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	s2
	vx_split_n	a2, t0
	beqz	t0, .LBB0_90
# %bb.89:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 28(sp)                      # 4-byte Folded Reload
	flw	fs9, 0(a5)
.LBB0_90:                               # %join_stub133
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	li	t0, 0
	li	s2, 0
	and	a2, t3, t6
	vx_split_n	a6, a2
	li	t2, 1
	beqz	a2, .LBB0_96
# %bb.91:                               #   in Loop: Header=BB0_6 Depth=1
	li	t0, 0
	xori	a5, a1, 1
	vx_split_n	a2, a1
	beqz	a1, .LBB0_93
# %bb.92:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	lw	t0, 124(sp)                     # 4-byte Folded Reload
	add	a5, a5, t0
	sw	a5, 24(sp)                      # 4-byte Folded Spill
	andi	a5, a5, 3
	snez	a5, a5
	li	t0, 1
.LBB0_93:                               # %join_stub131
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	li	t2, 0
	li	s2, 0
	vx_split_n	a2, a5
	beqz	a5, .LBB0_95
# %bb.94:                               #   in Loop: Header=BB0_6 Depth=1
	li	t0, 0
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	lw	t2, 124(sp)                     # 4-byte Folded Reload
	add	a5, a5, t2
	lhu	s2, 0(a5)
	li	t2, 1
.LBB0_95:                               # %join_stub130
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
.LBB0_96:                               # %join_stub132
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a6, t2
                                        # implicit-def: $f26_f
	beqz	t2, .LBB0_100
# %bb.97:                               #   in Loop: Header=BB0_6 Depth=1
	li	a2, 0
	and	a5, t3, a1
	vx_split_n	a1, a5
	beqz	a5, .LBB0_99
# %bb.98:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 120(sp)                     # 4-byte Folded Reload
	slli	a2, a2, 1
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	add	a2, a5, a2
	lh	a2, 0(a2)
	slli	a2, a2, 16
.LBB0_99:                               # %join_stub128
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	or	a1, a2, s2
	fmv.w.x	fs10, a1
.LBB0_100:                              # %join_stub129
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a6
	vx_split_n	a1, t0
	lw	s2, 156(sp)                     # 4-byte Folded Reload
	beqz	t0, .LBB0_102
# %bb.101:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	flw	fs10, 0(a2)
.LBB0_102:                              # %join_stub127
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a1
	li	a1, 0
	li	a6, 0
	and	a2, t3, a0
	vx_split_n	a0, a2
	li	t0, 1
	beqz	a2, .LBB0_108
# %bb.103:                              #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	xori	a5, a4, 1
	vx_split_n	a2, a4
	beqz	a4, .LBB0_105
# %bb.104:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	add	a1, a1, t5
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	andi	a1, a1, 3
	snez	a5, a1
	li	a1, 1
.LBB0_105:                              # %join_stub125
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	li	t0, 0
	li	a6, 0
	vx_split_n	a2, a5
	beqz	a5, .LBB0_107
# %bb.106:                              #   in Loop: Header=BB0_6 Depth=1
	li	a1, 0
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	add	t5, a5, t5
	lhu	a6, 0(t5)
	li	t0, 1
.LBB0_107:                              # %join_stub124
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
.LBB0_108:                              # %join_stub126
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	vx_split_n	a0, t0
                                        # implicit-def: $f27_f
	lw	t2, 164(sp)                     # 4-byte Folded Reload
	beqz	t0, .LBB0_112
# %bb.109:                              #   in Loop: Header=BB0_6 Depth=1
	li	a5, 0
	and	a4, t3, a4
	vx_split_n	a2, a4
	beqz	a4, .LBB0_111
# %bb.110:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a4, 188(sp)                     # 4-byte Folded Reload
	slli	a4, a4, 1
	lw	a5, 176(sp)                     # 4-byte Folded Reload
	add	a4, a5, a4
	lh	a5, 0(a4)
	slli	a5, a5, 16
.LBB0_111:                              # %join_stub122
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a2
	or	a2, a5, a6
	fmv.w.x	fs11, a2
.LBB0_112:                              # %join_stub123
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	vx_split_n	a0, a1
	lw	a6, 168(sp)                     # 4-byte Folded Reload
	lw	a2, 180(sp)                     # 4-byte Folded Reload
	lw	t0, 160(sp)                     # 4-byte Folded Reload
	lw	a5, 152(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_114
# %bb.113:                              #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	flw	fs11, 0(a1)
.LBB0_114:                              # %join_stub
                                        #   in Loop: Header=BB0_6 Depth=1
	vx_join	a0
	lw	a0, 108(sp)                     # 4-byte Folded Reload
	lw	a1, 128(sp)                     # 4-byte Folded Reload
	sub	a1, a0, a1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, a6, t2
	#NO_APP
	j	.LBB0_5
.LBB0_115:
	slli	a1, a0, 4
	or	t4, s8, t2
	j	.LBB0_117
.LBB0_116:                              # %.loopexit.loopexit
	lw	t0, 56(sp)                      # 4-byte Folded Reload
	lw	t3, 16(sp)                      # 4-byte Folded Reload
	lw	s2, 12(sp)                      # 4-byte Folded Reload
	lw	s1, 8(sp)                       # 4-byte Folded Reload
	lw	a1, 4(sp)                       # 4-byte Folded Reload
.LBB0_117:                              # %.loopexit
	lw	a0, 116(sp)                     # 4-byte Folded Reload
	add	a0, a0, s1
	add	t1, t1, a1
	slli	a1, t4, 2
	li	a2, 127
	sub	a4, a2, s2
	lw	a5, 192(sp)                     # 4-byte Folded Reload
	mul	a2, a5, t1
	slli	a2, a2, 2
	add	a2, a2, a1
	slli	a1, a5, 3
	add	a2, t3, a2
	csrr	a3, tmask
	srli	a4, a4, 3
	andi	a4, a4, -2
	add	a4, t1, a4
	addi	a4, a4, 2
	slt	a5, t4, a5
	j	.LBB0_119
.LBB0_118:                              # %join_stub169
                                        #   in Loop: Header=BB0_119 Depth=1
	vx_join	a6
	addi	a0, a0, 64
	add	a2, a2, a1
	addi	t1, t1, 2
	xor	a6, t1, a4
	seqz	a6, a6
	vx_pred_n	a6, a3
	bnez	a6, .LBB0_121
.LBB0_119:                              # =>This Inner Loop Header: Depth=1
	slt	a6, t1, t0
	and	a7, a5, a6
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
