	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.write_between_load_and_dot,"axR",@progbits
	.globl	write_between_load_and_dot      # -- Begin function write_between_load_and_dot
	.p2align	2
	.type	write_between_load_and_dot,@function
write_between_load_and_dot:             # @write_between_load_and_dot
# %bb.0:
	addi	sp, sp, -288
	sw	ra, 284(sp)                     # 4-byte Folded Spill
	sw	a0, 236(sp)
	lw	s0, 0(a0)
	lw	s7, 8(a0)
	lw	a1, 16(a0)
	lw	t1, 24(a0)
	lw	a2, 32(a0)
	lw	a5, 36(a0)
	lw	s9, 40(a0)
	lw	a0, 44(a0)
	sw	s0, 232(sp)
	sw	s7, 228(sp)
	sw	a1, 224(sp)
	sw	t1, 220(sp)
	sw	a2, 216(sp)
	sw	a5, 200(sp)                     # 4-byte Folded Spill
	sw	a5, 212(sp)
	sw	s9, 208(sp)
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	sw	a0, 204(sp)
	#APP
	csrr	s8, 3283
	#NO_APP
	#APP
	csrr	a7, 3295
	#NO_APP
	li	a5, 127
	slli	a3, s8, 2
	sub	a6, a5, s8
	add	a5, a7, a3
	srli	a6, a6, 4
	sw	a7, 156(sp)                     # 4-byte Folded Spill
	add	a7, a3, a7
	slli	a6, a6, 6
	add	a6, a6, a7
	addi	a6, a6, 64
	csrr	a7, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	addi	a5, a5, 64
	xor	t0, a5, a6
	seqz	t0, t0
	vx_pred_n	t0, a7
	beqz	t0, .LBB0_1
# %bb.2:
	#APP
	csrr	a0, 3280
	#NO_APP
	#APP
	csrr	a5, 3282
	#NO_APP
	sw	a0, 192(sp)                     # 4-byte Folded Spill
	sw	a5, 188(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a0, a5
	#NO_APP
	srli	t2, s8, 3
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	blez	a0, .LBB0_32
# %bb.3:
	sw	t2, 8(sp)                       # 4-byte Folded Spill
	sw	t1, 12(sp)                      # 4-byte Folded Spill
	li	ra, 0
	slti	a6, s9, 16
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	slti	t0, a0, 8
	andi	t2, a0, 1
	andi	t4, a1, 3
	andi	s4, s8, 3
	sw	s4, 180(sp)                     # 4-byte Folded Spill
	srli	t5, s8, 2
	slli	a4, s8, 4
	sw	a4, 196(sp)                     # 4-byte Folded Spill
	srli	a7, s8, 3
	sw	a7, 4(sp)                       # 4-byte Folded Spill
	slli	t6, s8, 1
	addi	t3, s8, 48
	srli	s10, s8, 4
	sw	s10, 184(sp)                    # 4-byte Folded Spill
	addi	a4, s8, 32
	addi	s1, s8, 16
	not	t1, a6
	not	t0, t0
	seqz	t2, t2
	seqz	t4, t4
	mul	s2, t5, a0
	slli	s3, t5, 1
	slli	s4, s4, 4
	addi	s5, t5, 4
	addi	s6, t5, 8
	addi	t5, t5, 12
	srli	a5, t3, 4
	srli	a6, a4, 4
	sw	s7, 176(sp)                     # 4-byte Folded Spill
	mul	s7, s9, s10
	sw	a3, 16(sp)                      # 4-byte Folded Spill
	srli	a3, s1, 4
	srli	s10, t3, 3
	srli	a4, a4, 3
	srli	s11, s1, 3
	mul	t3, a0, a7
	and	a7, t0, t1
	and	t2, t2, t4
	slli	s2, s2, 1
	or	t0, s4, s3
	mul	t4, s5, a0
	mul	s6, s6, a0
	mul	t5, t5, a0
	lw	t1, 196(sp)                     # 4-byte Folded Reload
	or	t1, t1, s3
	sw	a5, 148(sp)                     # 4-byte Folded Spill
	mul	s1, s9, a5
	sw	a6, 144(sp)                     # 4-byte Folded Spill
	mul	s3, s9, a6
	slli	s7, s7, 1
	sw	a3, 140(sp)                     # 4-byte Folded Spill
	mul	s4, s9, a3
	sw	s10, 76(sp)                     # 4-byte Folded Spill
	mul	s5, a0, s10
	and	a3, a7, t2
	sw	a3, 136(sp)                     # 4-byte Folded Spill
	sw	a4, 72(sp)                      # 4-byte Folded Spill
	mul	a7, a0, a4
	slli	s1, s1, 1
	slli	s3, s3, 1
	slli	s4, s4, 1
	add	s1, s0, s1
	sw	s1, 132(sp)                     # 4-byte Folded Spill
	add	s3, s0, s3
	sw	s3, 128(sp)                     # 4-byte Folded Spill
	add	s4, s0, s4
	sw	s4, 124(sp)                     # 4-byte Folded Spill
	add	a3, s0, s7
	sw	a3, 120(sp)                     # 4-byte Folded Spill
	add	s7, s7, t6
	lw	a3, 176(sp)                     # 4-byte Folded Reload
	add	s7, a3, s7
	sw	s7, 116(sp)                     # 4-byte Folded Spill
	sw	s11, 68(sp)                     # 4-byte Folded Spill
	mul	a3, a0, s11
	slli	t3, t3, 1
	add	s2, a1, s2
	slli	t4, t4, 1
	slli	s0, s6, 1
	slli	t5, t5, 1
	slli	s5, s5, 1
	slli	a7, a7, 1
	slli	a3, a3, 1
	add	t3, a1, t3
	sw	t3, 64(sp)                      # 4-byte Folded Spill
	add	t4, a1, t4
	add	s0, a1, s0
	add	t5, a1, t5
	add	s5, a1, s5
	sw	s5, 60(sp)                      # 4-byte Folded Spill
	add	a7, a1, a7
	sw	a7, 56(sp)                      # 4-byte Folded Spill
	add	a1, a1, a3
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	slli	a1, s8, 5
	lw	a6, 180(sp)                     # 4-byte Folded Reload
	slli	a6, a6, 2
	add	s2, s2, a6
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	add	t4, t4, a6
	sw	t4, 44(sp)                      # 4-byte Folded Spill
	add	s0, s0, a6
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	add	a6, t5, a6
	sw	a6, 36(sp)                      # 4-byte Folded Spill
	li	a3, 255
	andi	a1, a1, 384
	sub	a3, a3, s8
	lui	a4, 4
	addi	a4, a4, 512
	sw	a4, 112(sp)                     # 4-byte Folded Spill
	lw	a5, 156(sp)                     # 4-byte Folded Reload
	addi	a4, a5, 512
	add	a6, a5, a1
	sw	a6, 104(sp)                     # 4-byte Folded Spill
	sw	a4, 108(sp)                     # 4-byte Folded Spill
	add	t2, a4, a1
	srli	a3, a3, 4
	addi	a7, a5, 1024
	add	t0, a7, t0
	sw	t0, 32(sp)                      # 4-byte Folded Spill
	ori	a1, t1, 192
	ori	a4, t1, 200
	lw	a6, 184(sp)                     # 4-byte Folded Reload
	add	a3, a6, a3
	add	a1, a7, a1
	sw	a1, 28(sp)                      # 4-byte Folded Spill
	add	a4, a7, a4
	sw	a4, 24(sp)                      # 4-byte Folded Spill
	addi	a3, a3, 1
	sw	a3, 96(sp)                      # 4-byte Folded Spill
	andi	a1, s8, 12
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	andi	s11, s8, 7
	addi	a1, a5, 1152
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	mv	a5, s8
	addi	a1, s8, -64
	sw	a1, 160(sp)                     # 4-byte Folded Spill
	slli	a6, s9, 3
	slli	s10, s9, 1
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	addi	a1, a1, 192
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	srli	a4, s11, 1
	lw	t5, 4(sp)                       # 4-byte Folded Reload
	mv	s2, t5
	addi	t5, t5, 2
	sw	s11, 196(sp)                    # 4-byte Folded Spill
	slli	s11, s11, 1
	sw	t2, 100(sp)                     # 4-byte Folded Spill
	addi	t2, t2, 16
	sw	t2, 84(sp)                      # 4-byte Folded Spill
	slli	s4, a0, 4
	sw	s10, 80(sp)                     # 4-byte Folded Spill
	j	.LBB0_6
.LBB0_4:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	lw	a0, 0(a0)
	srli	a1, a0, 16
	lw	a3, 32(sp)                      # 4-byte Folded Reload
	sh	a0, 0(a3)
	sh	a1, 8(a3)
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	lw	a0, 0(a0)
	srli	a1, a0, 16
	sh	a0, 64(a3)
	sh	a1, 72(a3)
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	lw	a0, 0(a0)
	srli	a1, a0, 16
	sh	a0, 128(a3)
	sh	a1, 136(a3)
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	lw	a0, 0(a0)
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	sh	a0, 0(a1)
	srli	a0, a0, 16
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	sh	a0, 0(a1)
.LBB0_5:                                # %.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	#APP
	csrr	a3, tid
	#NO_APP
	srli	a1, a3, 1
	andi	s3, a3, 1
	slli	t0, a3, 2
	slli	a3, a3, 4
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	addi	t1, s3, 2
	addi	t2, s3, 4
	addi	t3, s3, 6
	andi	t0, t0, 4
	slli	a1, a1, 5
	andi	a3, a3, -32
	sw	a3, 176(sp)                     # 4-byte Folded Spill
	slli	a0, a0, 3
	or	t4, a1, t0
	lw	s0, 100(sp)                     # 4-byte Folded Reload
	add	a3, s0, t0
	lw	s8, 84(sp)                      # 4-byte Folded Reload
	add	t0, s8, t0
	or	s1, a0, s3
	sw	s3, 172(sp)                     # 4-byte Folded Spill
	addi	s5, a0, 16
	or	s6, a0, t1
	or	s7, a0, t2
	or	a0, a0, t3
	add	a3, a3, a1
	sw	a3, 164(sp)                     # 4-byte Folded Spill
	addi	s10, t4, 8
	addi	ra, t4, 64
	addi	t4, t4, 72
	add	a1, t0, a1
	sw	a1, 168(sp)                     # 4-byte Folded Spill
	slli	s1, s1, 2
	or	a1, s5, s3
	slli	s6, s6, 2
	or	t1, s5, t1
	slli	s7, s7, 2
	or	t2, s5, t2
	slli	a3, a0, 2
	or	t3, s5, t3
	add	s5, s0, s10
	add	t0, s0, ra
	lw	a0, 156(sp)                     # 4-byte Folded Reload
	add	s1, a0, s1
	slli	a1, a1, 2
	add	s6, a0, s6
	slli	t1, t1, 2
	add	a1, a0, a1
	add	t1, a0, t1
	flw	ft0, 0(s1)
	flw	ft1, 0(a1)
	flw	ft2, 0(s6)
	flw	ft3, 0(t1)
	add	a1, s0, t4
	add	s7, a0, s7
	slli	t2, t2, 2
	add	a3, a0, a3
	slli	t3, t3, 2
	add	t2, a0, t2
	add	t3, a0, t3
	flw	ft4, 0(s7)
	flw	ft5, 0(t2)
	flw	ft6, 0(a3)
	flw	ft7, 0(t3)
	#APP
	csrr	a0, ng
	#NO_APP
	lw	a3, 164(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a3)
	flw	fs9, 0(s5)
	flw	fs10, 0(t0)
	flw	fs11, 0(a1)
	add	s3, s8, s10
	add	ra, s8, ra
	sub	a1, a7, a0
	add	t4, s8, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	t0, 188(sp)                     # 4-byte Folded Reload
	lw	t1, 192(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, t1, t0
	#NO_APP
	lw	a1, 168(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(s3)
	flw	fs10, 0(ra)
	flw	fs11, 0(t4)
	lw	s3, 172(sp)                     # 4-byte Folded Reload
	slli	s3, s3, 2
	lw	a3, 104(sp)                     # 4-byte Folded Reload
	lw	a1, 176(sp)                     # 4-byte Folded Reload
	add	a3, a3, a1
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a0
	add	a3, a3, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	#APP
	.insn r 11, 4, 0, zero, t1, t0
	#NO_APP
	fsw	ft0, 0(a3)
	fsw	ft2, 8(a3)
	fsw	ft4, 16(a3)
	fsw	ft6, 24(a3)
	fsw	ft1, 64(a3)
	fsw	ft3, 72(a3)
	fsw	ft5, 80(a3)
	fsw	ft7, 88(a3)
	#APP
	.insn r 11, 4, 0, zero, t1, t0
	#NO_APP
	lw	ra, 180(sp)                     # 4-byte Folded Reload
	addi	ra, ra, 1
	lw	a0, 152(sp)                     # 4-byte Folded Reload
	lw	s10, 80(sp)                     # 4-byte Folded Reload
	beq	ra, a0, .LBB0_31
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
                                        #     Child Loop BB0_18 Depth 2
                                        #     Child Loop BB0_23 Depth 2
	sw	ra, 180(sp)                     # 4-byte Folded Spill
	csrr	a3, tmask
	lw	t0, 108(sp)                     # 4-byte Folded Reload
	lw	t2, 140(sp)                     # 4-byte Folded Reload
	lw	t4, 124(sp)                     # 4-byte Folded Reload
	lw	s0, 120(sp)                     # 4-byte Folded Reload
	lw	s1, 144(sp)                     # 4-byte Folded Reload
	lw	s3, 128(sp)                     # 4-byte Folded Reload
	lw	s5, 184(sp)                     # 4-byte Folded Reload
	lw	s7, 148(sp)                     # 4-byte Folded Reload
	lw	s8, 132(sp)                     # 4-byte Folded Reload
	lw	ra, 160(sp)                     # 4-byte Folded Reload
	j	.LBB0_8
.LBB0_7:                                # %join_stub114
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	t1
	sh	s6, 96(t3)
	addi	ra, ra, 64
	add	s8, s8, a6
	addi	s7, s7, 4
	addi	s5, s5, 4
	add	s3, s3, a6
	addi	s1, s1, 4
	add	s0, s0, a6
	add	t4, t4, a6
	addi	t2, t2, 4
	addi	t0, t0, 128
	sltiu	a0, ra, 192
	xori	a0, a0, 1
	vx_pred_n	a0, a3
	bnez	a0, .LBB0_16
.LBB0_8:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t1, 0
	slt	a1, a5, s9
	slt	t3, s5, a2
	and	s6, a1, t3
	vx_split_n	t3, s6
	beqz	s6, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=2
	add	t1, s0, t6
	lh	t1, 0(t1)
.LBB0_10:                               # %join_stub117
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	t3
	li	s6, 0
	add	t3, t0, t6
	slt	a0, t2, a2
	sh	t1, 0(t3)
	and	a0, a1, a0
	vx_split_n	t1, a0
	beqz	a0, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_8 Depth=2
	add	a0, t4, t6
	lh	s6, 0(a0)
.LBB0_12:                               # %join_stub116
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	t1
	li	t1, 0
	sh	s6, 32(t3)
	slt	a0, s1, a2
	and	a0, a1, a0
	vx_split_n	s6, a0
	beqz	a0, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_8 Depth=2
	add	a0, s3, t6
	lh	t1, 0(a0)
.LBB0_14:                               # %join_stub115
                                        #   in Loop: Header=BB0_8 Depth=2
	vx_join	s6
	li	s6, 0
	sh	t1, 64(t3)
	slt	a0, s7, a2
	and	a0, a1, a0
	vx_split_n	t1, a0
	beqz	a0, .LBB0_7
# %bb.15:                               #   in Loop: Header=BB0_8 Depth=2
	add	a0, s8, t6
	lh	s6, 0(a0)
	j	.LBB0_7
.LBB0_16:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	lw	a3, 188(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a3
	#NO_APP
	csrr	a3, tmask
	lw	t0, 184(sp)                     # 4-byte Folded Reload
	lw	t1, 116(sp)                     # 4-byte Folded Reload
	lw	t3, 112(sp)                     # 4-byte Folded Reload
	lw	t4, 96(sp)                      # 4-byte Folded Reload
	j	.LBB0_18
.LBB0_17:                               # %join_stub113
                                        #   in Loop: Header=BB0_18 Depth=2
	vx_join	t2
	add	t1, t1, s10
	addi	t0, t0, 1
	xor	a0, t0, t4
	seqz	a0, a0
	vx_pred_n	a0, a3
	bnez	a0, .LBB0_20
.LBB0_18:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slt	a0, t0, a2
	and	a0, a1, a0
	vx_split_n	t2, a0
	beqz	a0, .LBB0_17
# %bb.19:                               #   in Loop: Header=BB0_18 Depth=2
	sh	t3, 0(t1)
	j	.LBB0_17
.LBB0_20:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	lw	a1, 188(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	bnez	a0, .LBB0_4
# %bb.21:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_6 Depth=1
	csrr	a1, tmask
	mv	s3, s2
	lw	a3, 64(sp)                      # 4-byte Folded Reload
	lw	s0, 68(sp)                      # 4-byte Folded Reload
	lw	s7, 52(sp)                      # 4-byte Folded Reload
	lw	s5, 72(sp)                      # 4-byte Folded Reload
	lw	s8, 56(sp)                      # 4-byte Folded Reload
	lw	t2, 76(sp)                      # 4-byte Folded Reload
	lw	s1, 60(sp)                      # 4-byte Folded Reload
	lw	t4, 20(sp)                      # 4-byte Folded Reload
	lw	t0, 160(sp)                     # 4-byte Folded Reload
	j	.LBB0_23
.LBB0_22:                               # %join_stub
                                        #   in Loop: Header=BB0_23 Depth=2
	vx_join	t1
	andi	a0, t2, 12
	andi	t1, t4, 4
	or	a0, a0, a4
	or	t1, t1, t5
	slli	a0, a0, 3
	or	a0, a0, t1
	addi	t1, t0, 64
	addi	t4, t4, 256
	add	s1, s1, s4
	addi	t2, t2, 8
	add	s8, s8, s4
	addi	s5, s5, 8
	add	s7, s7, s4
	addi	s0, s0, 8
	add	a3, a3, s4
	addi	s3, s3, 8
	sltu	t0, t1, t0
	xori	s6, t0, 1
	slli	a0, a0, 1
	add	a0, a7, a0
	sh	t3, 0(a0)
	vx_pred_n	s6, a1
	mv	t0, t1
	bnez	s6, .LBB0_5
.LBB0_23:                               # %.preheader
                                        #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t1, 0
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	lw	t3, 196(sp)                     # 4-byte Folded Reload
	slt	ra, t3, a0
	slt	a0, s3, s9
	and	a0, ra, a0
	vx_split_n	t3, a0
	beqz	a0, .LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_23 Depth=2
	add	a0, a3, s11
	lh	t1, 0(a0)
.LBB0_25:                               # %join_stub111
                                        #   in Loop: Header=BB0_23 Depth=2
	vx_join	t3
	li	t3, 0
	andi	a0, s3, 12
	addi	s6, t4, -192
	or	a0, a0, a4
	andi	s6, s6, 4
	slli	a0, a0, 3
	or	s6, s6, s2
	or	a0, a0, s6
	slli	a0, a0, 1
	add	a0, a7, a0
	sh	t1, 0(a0)
	slt	a0, s0, s9
	and	a0, ra, a0
	vx_split_n	t1, a0
	beqz	a0, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_23 Depth=2
	add	a0, s7, s11
	lh	t3, 0(a0)
.LBB0_27:                               # %join_stub110
                                        #   in Loop: Header=BB0_23 Depth=2
	vx_join	t1
	li	t1, 0
	andi	a0, s0, 12
	addi	s6, t4, -128
	or	a0, a0, a4
	andi	s6, s6, 4
	slli	a0, a0, 3
	or	s6, s6, t5
	or	a0, a0, s6
	slli	a0, a0, 1
	add	a0, a7, a0
	sh	t3, 0(a0)
	slt	a0, s5, s9
	and	a0, ra, a0
	vx_split_n	t3, a0
	beqz	a0, .LBB0_29
# %bb.28:                               #   in Loop: Header=BB0_23 Depth=2
	add	a0, s8, s11
	lh	t1, 0(a0)
.LBB0_29:                               # %join_stub109
                                        #   in Loop: Header=BB0_23 Depth=2
	vx_join	t3
	li	t3, 0
	andi	a0, s5, 12
	slt	s6, t2, s9
	and	s6, ra, s6
	addi	ra, t4, -64
	or	a0, a0, a4
	andi	ra, ra, 4
	slli	a0, a0, 3
	or	ra, ra, s2
	or	a0, a0, ra
	slli	a0, a0, 1
	add	a0, a7, a0
	sh	t1, 0(a0)
	vx_split_n	t1, s6
	beqz	s6, .LBB0_22
# %bb.30:                               #   in Loop: Header=BB0_23 Depth=2
	add	a0, s1, s11
	lh	t3, 0(a0)
	j	.LBB0_22
.LBB0_31:                               # %.loopexit19.loopexit
	lw	t1, 12(sp)                      # 4-byte Folded Reload
	lw	t2, 8(sp)                       # 4-byte Folded Reload
	mv	s8, a5
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	lw	a7, 196(sp)                     # 4-byte Folded Reload
	j	.LBB0_33
.LBB0_32:
	andi	a7, s8, 7
.LBB0_33:                               # %.loopexit19
	lw	a1, 156(sp)                     # 4-byte Folded Reload
	add	a1, a1, a3
	lw	a6, 200(sp)                     # 4-byte Folded Reload
	mul	a3, a6, t2
	li	a4, 127
	sub	a5, a4, s8
	slli	a0, a7, 2
	slli	a3, a3, 2
	add	a3, a3, a0
	slli	a0, a6, 3
	add	a3, t1, a3
	csrr	a4, tmask
	srli	a5, a5, 3
	andi	a5, a5, -2
	add	a5, t2, a5
	addi	a5, a5, 2
	slt	a6, a7, a6
	j	.LBB0_35
.LBB0_34:                               # %join_stub112
                                        #   in Loop: Header=BB0_35 Depth=1
	vx_join	a7
	addi	a1, a1, 64
	add	a3, a3, a0
	addi	t2, t2, 2
	xor	a7, t2, a5
	seqz	a7, a7
	vx_pred_n	a7, a4
	bnez	a7, .LBB0_37
.LBB0_35:                               # =>This Inner Loop Header: Depth=1
	slt	a7, t2, a2
	and	t0, a6, a7
	vx_split_n	a7, t0
	beqz	t0, .LBB0_34
# %bb.36:                               #   in Loop: Header=BB0_35 Depth=1
	flw	fa5, 0(a1)
	fsw	fa5, 0(a3)
	j	.LBB0_34
.LBB0_37:
	lw	ra, 284(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 288
	ret
.Lfunc_end0:
	.size	write_between_load_and_dot, .Lfunc_end0-write_between_load_and_dot
                                        # -- End function
	.globl	__vx_kentry_write_between_load_and_dot
	.type	__vx_kentry_write_between_load_and_dot,@function
.set __vx_kentry_write_between_load_and_dot, write_between_load_and_dot
	.ident	"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym write_between_load_and_dot
