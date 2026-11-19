	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -304
	sw	ra, 300(sp)                     # 4-byte Folded Spill
	sw	a0, 264(sp)
	lw	a3, 0(a0)
	lw	a1, 8(a0)
	lw	t0, 16(a0)
	lw	a2, 24(a0)
	lw	s5, 28(a0)
	lw	a7, 32(a0)
	sw	a3, 120(sp)                     # 4-byte Folded Spill
	sw	a3, 260(sp)
	sw	a1, 256(sp)
	sw	t0, 252(sp)
	sw	a2, 228(sp)                     # 4-byte Folded Spill
	sw	a2, 248(sp)
	sw	s5, 244(sp)
	sw	a7, 240(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 236(sp)
	#APP
	csrr	a2, 3287
	#NO_APP
	sw	a2, 232(sp)
	#APP
	csrr	t6, 3283
	#NO_APP
	#APP
	csrr	a5, 3295
	#NO_APP
	li	a3, 127
	slli	s10, t6, 2
	sub	a4, a3, t6
	add	a3, a5, s10
	srli	a4, a4, 4
	sw	a5, 124(sp)                     # 4-byte Folded Spill
	add	a5, s10, a5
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
	csrr	a3, 3280
	#NO_APP
	#APP
	csrr	a5, 3282
	#NO_APP
	addi	a4, a7, 63
	sw	a3, 164(sp)                     # 4-byte Folded Spill
	sw	a5, 160(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a3, a5
	#NO_APP
	slli	t5, a2, 3
	li	a3, 63
	andi	s7, t6, 7
	srli	t1, t6, 3
	bge	a3, a4, .LBB0_69
# %bb.3:
	sw	t0, 20(sp)                      # 4-byte Folded Spill
	sw	zero, 168(sp)                   # 4-byte Folded Spill
	srai	t2, a4, 31
	lw	s9, 124(sp)                     # 4-byte Folded Reload
	addi	s0, s9, 512
	sw	s5, 128(sp)                     # 4-byte Folded Spill
	lw	s6, 228(sp)                     # 4-byte Folded Reload
	srai	a6, s6, 31
	slti	t3, s6, 0
	lui	t4, 32768
	srli	t0, a0, 28
	slli	a5, a0, 4
	andi	a3, a7, 1
	sw	a3, 224(sp)                     # 4-byte Folded Spill
	andi	s11, t6, 12
	slli	ra, t6, 5
	lw	s1, 120(sp)                     # 4-byte Folded Reload
	andi	s1, s1, 3
	sw	s1, 56(sp)                      # 4-byte Folded Spill
	or	a3, s7, t5
	mv	s8, t6
	srli	s3, s7, 1
	addi	s4, t1, 2
	addi	t5, s9, 640
	sw	t5, 52(sp)                      # 4-byte Folded Spill
	addi	t5, s9, 768
	sw	t5, 48(sp)                      # 4-byte Folded Spill
	addi	t5, s9, 896
	sw	t5, 44(sp)                      # 4-byte Folded Spill
	addi	t5, t6, 48
	slli	a2, a2, 4
	addi	t6, t6, 32
	addi	s1, s8, 16
	lw	s2, 128(sp)                     # 4-byte Folded Reload
	mul	s2, s2, t1
	srli	t2, t2, 26
	not	t3, t3
	addi	t4, t4, -1
	addi	s5, a5, 16
	srli	t5, t5, 3
	srli	t6, t6, 3
	srli	s1, s1, 3
	slli	s2, s2, 1
	add	a4, a4, t2
	sltu	a0, a0, t4
	sltu	t2, s5, a5
	lw	t4, 128(sp)                     # 4-byte Folded Reload
	mul	t4, t4, t5
	and	a0, t3, a0
	lw	t3, 128(sp)                     # 4-byte Folded Reload
	mul	t3, t3, t6
	add	t0, t0, t2
	xor	t2, t0, a6
	sltu	a6, a6, t0
	lw	t0, 128(sp)                     # 4-byte Folded Reload
	mul	t0, t0, s1
	add	s2, s2, a2
	slli	t4, t4, 1
	slli	t3, t3, 1
	slli	t0, t0, 1
	add	t4, t4, a2
	add	t3, t3, a2
	add	a2, t0, a2
	addi	t0, s9, 1024
	sw	t0, 40(sp)                      # 4-byte Folded Spill
	sltu	t0, s6, s5
	mv	s6, a3
	lw	s5, 128(sp)                     # 4-byte Folded Reload
	czero.eqz	a6, a6, t2
	czero.nez	t0, t0, t2
	addi	a3, s9, 1152
	sw	a3, 36(sp)                      # 4-byte Folded Spill
	add	s2, a1, s2
	add	t4, a1, t4
	add	t3, a1, t3
	add	t2, a1, a2
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	addi	a1, s9, 1280
	sw	a1, 32(sp)                      # 4-byte Folded Spill
	or	a1, t0, a6
	addi	a3, s9, 1408
	sw	a3, 28(sp)                      # 4-byte Folded Spill
	slli	s7, s7, 1
	xori	a1, a1, 1
	and	a0, a0, a1
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	li	a0, 511
	andi	a1, ra, 384
	sw	s8, 16(sp)                      # 4-byte Folded Spill
	sub	a0, a0, s8
	lw	a3, 224(sp)                     # 4-byte Folded Reload
	seqz	a3, a3
	sw	a3, 104(sp)                     # 4-byte Folded Spill
	add	a1, s9, a1
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	srli	a0, a0, 6
	srai	a4, a4, 6
	sw	a4, 96(sp)                      # 4-byte Folded Spill
	slli	a0, a0, 8
	add	a0, a0, s10
	addi	a0, a0, 448
	sw	a0, 92(sp)                      # 4-byte Folded Spill
	sw	s10, 12(sp)                     # 4-byte Folded Spill
	addi	a0, s10, 192
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	slli	a0, s5, 7
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	slli	a3, s5, 4
	sw	a5, 8(sp)                       # 4-byte Folded Spill
	sw	s11, 112(sp)                    # 4-byte Folded Spill
	or	a0, s11, a5
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 2
	sw	a0, 24(sp)                      # 4-byte Folded Spill
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
	mv	s8, t1
	sw	s1, 216(sp)                     # 4-byte Folded Spill
	mv	s9, s1
	sw	t6, 220(sp)                     # 4-byte Folded Spill
	mv	s10, t6
	sw	t5, 224(sp)                     # 4-byte Folded Spill
	mv	s11, t5
	sw	s6, 116(sp)                     # 4-byte Folded Spill
	j	.LBB0_6
.LBB0_4:                                # %.loopexit.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	s5, 128(sp)                     # 4-byte Folded Reload
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	lw	s2, 156(sp)                     # 4-byte Folded Reload
	lw	t4, 152(sp)                     # 4-byte Folded Reload
	lw	t2, 144(sp)                     # 4-byte Folded Reload
	lw	s10, 140(sp)                    # 4-byte Folded Reload
.LBB0_5:                                # %.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 136(sp)                     # 4-byte Folded Reload
	slli	a0, a0, 4
	lw	a1, 132(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 2
	addi	a2, a2, 1
	lw	a5, 84(sp)                      # 4-byte Folded Reload
	add	t4, t4, a5
	addi	s11, s11, 64
	lw	t3, 148(sp)                     # 4-byte Folded Reload
	add	t3, t3, a5
	addi	s10, s10, 64
	andi	a0, a0, -32
	lw	a4, 100(sp)                     # 4-byte Folded Reload
	add	a0, a4, a0
	add	a0, a0, a1
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	lw	a1, 160(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	add	t2, t2, a5
	addi	s9, s9, 64
	add	s2, s2, a5
	addi	s8, s8, 64
	lw	s6, 116(sp)                     # 4-byte Folded Reload
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	beq	a2, a0, .LBB0_70
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
                                        #     Child Loop BB0_21 Depth 2
	li	a0, 0
	sw	a2, 168(sp)                     # 4-byte Folded Spill
	slli	a1, a2, 6
	csrr	a2, tmask
	sw	s2, 156(sp)                     # 4-byte Folded Spill
	mv	a4, s2
	sw	t2, 144(sp)                     # 4-byte Folded Spill
	mv	a5, t2
	sw	t3, 148(sp)                     # 4-byte Folded Spill
	mv	a6, t3
	sw	t4, 152(sp)                     # 4-byte Folded Spill
	mv	t0, t4
	lw	t2, 88(sp)                      # 4-byte Folded Reload
	lw	s2, 92(sp)                      # 4-byte Folded Reload
	j	.LBB0_8
.LBB0_7:                                # %join_stub177
                                        #   in Loop: Header=BB0_8 Depth=2
	lw	t5, 224(sp)                     # 4-byte Folded Reload
	add	t5, t5, a0
	vx_join	t3
	andi	t3, t5, 60
	andi	t5, t2, 4
	addi	t2, t2, 256
	addi	a0, a0, 8
	add	t0, t0, a3
	add	a6, a6, a3
	add	a5, a5, a3
	add	a4, a4, a3
	or	t3, t3, s3
	or	t5, t5, s4
	slli	t3, t3, 3
	or	t3, t3, t5
	xor	t5, t2, s2
	seqz	t5, t5
	slli	t3, t3, 1
	add	t3, s0, t3
	sh	t4, 0(t3)
	vx_pred_n	t5, a2
	bnez	t5, .LBB0_16
.LBB0_8:                                #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t5, 0
	slt	t3, s6, s5
	add	t4, s8, a0
	slt	t4, t4, a7
	and	t6, t3, t4
	vx_split_n	t4, t6
	beqz	t6, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=2
	add	t5, a4, s7
	lh	t5, 0(t5)
.LBB0_10:                               # %join_stub180
                                        #   in Loop: Header=BB0_8 Depth=2
	add	t6, t1, a0
	vx_join	t4
	li	t4, 0
	andi	t6, t6, 60
	addi	s1, t2, -192
	or	t6, t6, s3
	andi	s1, s1, 4
	slli	t6, t6, 3
	or	s1, s1, t1
	or	t6, t6, s1
	slli	t6, t6, 1
	add	t6, s0, t6
	sh	t5, 0(t6)
	add	t5, s9, a0
	slt	t5, t5, a7
	and	t6, t3, t5
	vx_split_n	t5, t6
	beqz	t6, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_8 Depth=2
	add	t4, a5, s7
	lh	t4, 0(t4)
.LBB0_12:                               # %join_stub179
                                        #   in Loop: Header=BB0_8 Depth=2
	lw	t6, 216(sp)                     # 4-byte Folded Reload
	add	t6, t6, a0
	vx_join	t5
	li	t5, 0
	andi	t6, t6, 60
	addi	s1, t2, -128
	or	t6, t6, s3
	andi	s1, s1, 4
	slli	t6, t6, 3
	or	s1, s1, s4
	or	t6, t6, s1
	slli	t6, t6, 1
	add	t6, s0, t6
	sh	t4, 0(t6)
	add	t4, s10, a0
	slt	t4, t4, a7
	and	t6, t3, t4
	vx_split_n	t4, t6
	beqz	t6, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_8 Depth=2
	add	t5, a6, s7
	lh	t5, 0(t5)
.LBB0_14:                               # %join_stub178
                                        #   in Loop: Header=BB0_8 Depth=2
	lw	t6, 220(sp)                     # 4-byte Folded Reload
	add	t6, t6, a0
	vx_join	t4
	li	t4, 0
	andi	t6, t6, 60
	add	s1, s11, a0
	slt	s1, s1, a7
	and	s1, t3, s1
	addi	t3, t2, -64
	or	t6, t6, s3
	andi	t3, t3, 4
	slli	t6, t6, 3
	or	t3, t3, t1
	or	t3, t6, t3
	slli	t3, t3, 1
	add	t3, s0, t3
	sh	t5, 0(t3)
	vx_split_n	t3, s1
	beqz	s1, .LBB0_7
# %bb.15:                               #   in Loop: Header=BB0_8 Depth=2
	add	t4, t0, s7
	lh	t4, 0(t4)
	j	.LBB0_7
.LBB0_16:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 164(sp)                     # 4-byte Folded Reload
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a2
	#NO_APP
	lw	a0, 168(sp)                     # 4-byte Folded Reload
	srli	a0, a0, 26
	addi	a2, a1, 64
	sltu	a4, a2, a1
	sltu	a2, a7, a2
	#APP
	csrr	a6, tid
	#NO_APP
	add	a0, a0, a4
	not	a2, a2
	seqz	a0, a0
	lw	a4, 104(sp)                     # 4-byte Folded Reload
	and	a2, a4, a2
	and	a0, a2, a0
	lw	a5, 108(sp)                     # 4-byte Folded Reload
	and	a5, a5, a0
	srli	a4, a6, 1
	andi	s1, a6, 1
	sw	a6, 136(sp)                     # 4-byte Folded Spill
	slli	a0, a6, 1
	lw	a2, 112(sp)                     # 4-byte Folded Reload
	add	a2, a4, a2
	addi	a6, s1, 2
	addi	t0, s1, 4
	addi	t2, s1, 6
	slli	a2, a2, 3
	or	t3, a2, s1
	addi	t4, a2, 16
	or	t5, a2, a6
	or	t6, a2, t0
	or	a2, a2, t2
	slli	t3, t3, 2
	or	a6, t4, a6
	or	t0, t4, t0
	or	t2, t4, t2
	sw	s1, 132(sp)                     # 4-byte Folded Spill
	or	t4, t4, s1
	slli	t5, t5, 2
	lw	s1, 124(sp)                     # 4-byte Folded Reload
	add	t3, s1, t3
	slli	t4, t4, 2
	add	t5, s1, t5
	slli	a6, a6, 2
	add	t4, s1, t4
	add	a6, s1, a6
	flw	ft0, 0(t3)
	flw	ft1, 0(t4)
	flw	ft2, 0(t5)
	flw	ft3, 0(a6)
	lw	a6, 80(sp)                      # 4-byte Folded Reload
	add	a6, a4, a6
	slli	t6, t6, 2
	slli	a2, a2, 2
	add	t6, s1, t6
	slli	t0, t0, 2
	add	a2, s1, a2
	slli	t2, t2, 2
	add	t0, s1, t0
	add	t2, s1, t2
	flw	ft4, 0(t6)
	flw	ft5, 0(t0)
	flw	ft6, 0(a2)
	flw	ft7, 0(t2)
	andi	t0, a0, 2
	addi	a2, t0, 4
	mul	t2, a6, a7
	or	a0, t0, a1
	sw	a0, 200(sp)                     # 4-byte Folded Spill
	sw	s8, 212(sp)                     # 4-byte Folded Spill
	sw	s9, 208(sp)                     # 4-byte Folded Spill
	sw	s11, 204(sp)                    # 4-byte Folded Spill
	sw	s10, 140(sp)                    # 4-byte Folded Spill
	beqz	a5, .LBB0_19
# %bb.17:                               #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	a0, ng
	#NO_APP
	sw	a0, 196(sp)                     # 4-byte Folded Spill
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	add	a4, a0, a4
	slli	a0, t2, 1
	lw	a5, 200(sp)                     # 4-byte Folded Reload
	slli	a5, a5, 1
	or	t3, a2, a1
	addi	t2, a1, 8
	addi	t4, a1, 16
	addi	t5, a1, 24
	addi	t6, a1, 32
	addi	s1, a1, 40
	addi	s2, a1, 48
	addi	a1, a1, 56
	mul	s5, a4, a7
	lw	a6, 120(sp)                     # 4-byte Folded Reload
	add	a4, a6, a0
	slli	t3, t3, 1
	or	a0, t0, t2
	or	t2, a2, t2
	or	s6, t0, t4
	or	t4, a2, t4
	or	s11, t0, t5
	or	ra, a2, t5
	or	t5, t0, t6
	or	t6, a2, t6
	or	s8, t0, s1
	or	s1, a2, s1
	or	s9, t0, s2
	or	s10, a2, s2
	or	t0, t0, a1
	or	a1, a2, a1
	slli	s5, s5, 1
	add	a2, a4, a5
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	add	s2, a4, t3
	slli	a0, a0, 1
	slli	t2, t2, 1
	slli	s6, s6, 1
	slli	t4, t4, 1
	slli	s11, s11, 1
	slli	ra, ra, 1
	slli	t5, t5, 1
	sw	t5, 68(sp)                      # 4-byte Folded Spill
	slli	a2, t6, 1
	slli	s8, s8, 1
	slli	s1, s1, 1
	sw	s1, 64(sp)                      # 4-byte Folded Spill
	slli	s9, s9, 1
	sw	s9, 72(sp)                      # 4-byte Folded Spill
	slli	s10, s10, 1
	sw	s10, 188(sp)                    # 4-byte Folded Spill
	slli	t0, t0, 1
	sw	t0, 192(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 1
	sw	a1, 200(sp)                     # 4-byte Folded Spill
	add	a6, a6, s5
	add	t0, a4, a0
	add	t6, a4, t2
	add	s1, a4, s6
	add	s5, a4, t4
	add	s9, a4, s11
	add	s10, a4, ra
	add	a1, a4, t5
	sw	a1, 76(sp)                      # 4-byte Folded Spill
	add	a1, a6, a5
	add	t3, a6, t3
	lw	a5, 60(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a5)
	flw	fs9, 0(s2)
	flw	fs10, 0(a1)
	flw	fs11, 0(t3)
	add	t5, a4, a2
	lw	a5, 196(sp)                     # 4-byte Folded Reload
	sub	a1, s0, a5
	add	a0, a6, a0
	add	t2, a6, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t0)
	flw	fs9, 0(t6)
	flw	fs10, 0(a0)
	flw	fs11, 0(t2)
	add	a0, a4, s8
	mv	t2, s8
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a5
	mv	t0, a5
	add	s6, a6, s6
	add	t4, a6, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s1)
	flw	fs9, 0(s5)
	lw	s8, 212(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(s6)
	flw	fs11, 0(t4)
	lw	s1, 64(sp)                      # 4-byte Folded Reload
	add	s6, a4, s1
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	sub	a1, a1, a5
	add	s11, a6, s11
	add	ra, a6, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s9)
	flw	fs9, 0(s10)
	lw	s10, 140(sp)                    # 4-byte Folded Reload
	flw	fs10, 0(s11)
	lw	s11, 204(sp)                    # 4-byte Folded Reload
	flw	fs11, 0(ra)
	lw	a5, 72(sp)                      # 4-byte Folded Reload
	add	s9, a4, a5
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	sub	a1, a1, t0
	lw	s2, 68(sp)                      # 4-byte Folded Reload
	add	s2, a6, s2
	add	s5, a6, a2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	flw	fs8, 0(a1)
	flw	fs9, 0(t5)
	flw	fs10, 0(s2)
	flw	fs11, 0(s5)
	lw	t3, 188(sp)                     # 4-byte Folded Reload
	add	t6, a4, t3
	lw	a1, 40(sp)                      # 4-byte Folded Reload
	sub	a1, a1, t0
	add	a2, a6, t2
	add	s1, a6, s1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a0)
	flw	fs9, 0(s6)
	flw	fs10, 0(a2)
	flw	fs11, 0(s1)
	lw	t2, 192(sp)                     # 4-byte Folded Reload
	add	a0, a4, t2
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	sub	a1, a1, t0
	add	a2, a6, a5
	add	a5, a6, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s9)
	lw	s9, 208(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(t6)
	flw	fs10, 0(a2)
	flw	fs11, 0(a5)
	lw	a5, 200(sp)                     # 4-byte Folded Reload
	add	a4, a4, a5
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	sub	a1, a1, t0
	add	a2, a6, t2
	add	a6, a6, a5
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a0)
	flw	fs9, 0(a4)
	flw	fs10, 0(a2)
	flw	fs11, 0(a6)
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	sub	a1, a0, t0
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	s5, 128(sp)                     # 4-byte Folded Reload
	lw	a2, 168(sp)                     # 4-byte Folded Reload
	lw	s2, 156(sp)                     # 4-byte Folded Reload
	lw	t4, 152(sp)                     # 4-byte Folded Reload
	lw	t2, 144(sp)                     # 4-byte Folded Reload
	j	.LBB0_5
.LBB0_19:                               #   in Loop: Header=BB0_6 Depth=1
	li	a4, 0
	addi	a0, a1, 1
	#APP
	csrr	t3, ng
	#NO_APP
	slli	t2, t2, 1
	addi	s6, a6, 2
	or	a1, a2, a1
	sw	a1, 196(sp)                     # 4-byte Folded Spill
	lw	a5, 120(sp)                     # 4-byte Folded Reload
	add	s1, a5, t2
	or	a1, t0, a0
	sw	a1, 192(sp)                     # 4-byte Folded Spill
	or	a0, a2, a0
	sw	a0, 188(sp)                     # 4-byte Folded Spill
	mul	a0, s6, a7
	slli	a0, a0, 1
	add	a5, a5, a0
	sub	a1, s0, t3
	j	.LBB0_21
.LBB0_20:                               # %join_stub
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	addi	a4, t3, 8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	addi	a1, a1, 128
	li	a0, 56
	bgeu	t3, a0, .LBB0_4
.LBB0_21:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a2, 0
	li	t2, 0
	mv	t3, a4
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	slt	s10, a6, a0
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	or	a4, a4, a0
	lw	a0, 192(sp)                     # 4-byte Folded Reload
	or	s11, t3, a0
	li	t5, 1
	slt	s2, a4, a7
	slt	t4, s11, a7
	and	a0, s10, s2
	vx_split_n	t6, a0
	slli	a4, a4, 1
	beqz	a0, .LBB0_27
# %bb.22:                               #   in Loop: Header=BB0_21 Depth=2
	li	a2, 0
	xori	t0, t4, 1
	vx_split_n	a0, t4
	beqz	t4, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_21 Depth=2
	add	a2, s1, a4
	sw	a2, 184(sp)                     # 4-byte Folded Spill
	andi	a2, a2, 3
	snez	t0, a2
	li	a2, 1
.LBB0_24:                               # %join_stub174
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	li	t5, 0
	li	t2, 0
	vx_split_n	s5, t0
	beqz	t0, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_21 Depth=2
	li	a2, 0
	add	a0, s1, a4
	lhu	t2, 0(a0)
	li	t5, 1
.LBB0_26:                               # %join_stub173
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	s5
.LBB0_27:                               # %join_stub175
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t6
	vx_split_n	t0, t5
                                        # implicit-def: $f24_f
	beqz	t5, .LBB0_31
# %bb.28:                               #   in Loop: Header=BB0_21 Depth=2
	li	t5, 0
	and	t6, s10, t4
	vx_split_n	a0, t6
	beqz	t6, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_21 Depth=2
	slli	t5, s11, 1
	add	t5, s1, t5
	lh	t5, 0(t5)
	slli	t5, t5, 16
.LBB0_30:                               # %join_stub171
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	or	a0, t5, t2
	fmv.w.x	fs8, a0
.LBB0_31:                               # %join_stub172
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t0
	vx_split_n	a0, a2
	beqz	a2, .LBB0_33
# %bb.32:                               #   in Loop: Header=BB0_21 Depth=2
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a2)
.LBB0_33:                               # %join_stub170
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	li	s9, 0
	li	s8, 0
	lw	a0, 196(sp)                     # 4-byte Folded Reload
	or	ra, t3, a0
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	or	a2, t3, a0
	li	t0, 1
	slt	t2, ra, a7
	slt	t6, a2, a7
	and	a0, s10, t2
	vx_split_n	t5, a0
	slli	ra, ra, 1
	beqz	a0, .LBB0_39
# %bb.34:                               #   in Loop: Header=BB0_21 Depth=2
	li	s9, 0
	xori	s5, t6, 1
	vx_split_n	a0, t6
	beqz	t6, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_21 Depth=2
	add	t0, s1, ra
	sw	t0, 180(sp)                     # 4-byte Folded Spill
	andi	t0, t0, 3
	snez	s5, t0
	li	s9, 1
.LBB0_36:                               # %join_stub168
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	li	t0, 0
	li	s8, 0
	vx_split_n	a0, s5
	beqz	s5, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_21 Depth=2
	li	s9, 0
	add	t0, s1, ra
	lhu	s8, 0(t0)
	li	t0, 1
.LBB0_38:                               # %join_stub167
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
.LBB0_39:                               # %join_stub169
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t5
	vx_split_n	t5, t0
                                        # implicit-def: $f25_f
	beqz	t0, .LBB0_43
# %bb.40:                               #   in Loop: Header=BB0_21 Depth=2
	li	t0, 0
	and	s5, s10, t6
	vx_split_n	a0, s5
	beqz	s5, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_21 Depth=2
	slli	t0, a2, 1
	add	t0, s1, t0
	lh	t0, 0(t0)
	slli	t0, t0, 16
.LBB0_42:                               # %join_stub165
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	or	a0, t0, s8
	fmv.w.x	fs9, a0
.LBB0_43:                               # %join_stub166
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t5
	vx_split_n	a0, s9
	beqz	s9, .LBB0_45
# %bb.44:                               #   in Loop: Header=BB0_21 Depth=2
	lw	t0, 180(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(t0)
.LBB0_45:                               # %join_stub164
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	li	s9, 0
	li	s8, 0
	lw	a0, 228(sp)                     # 4-byte Folded Reload
	slt	s10, s6, a0
	and	a0, s10, s2
	vx_split_n	s2, a0
	li	t0, 1
	beqz	a0, .LBB0_51
# %bb.46:                               #   in Loop: Header=BB0_21 Depth=2
	li	s9, 0
	xori	t5, t4, 1
	vx_split_n	a0, t4
	beqz	t4, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_21 Depth=2
	add	t0, a5, a4
	sw	t0, 176(sp)                     # 4-byte Folded Spill
	andi	t0, t0, 3
	snez	t5, t0
	li	s9, 1
.LBB0_48:                               # %join_stub162
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	li	t0, 0
	li	s8, 0
	vx_split_n	a0, t5
	beqz	t5, .LBB0_50
# %bb.49:                               #   in Loop: Header=BB0_21 Depth=2
	li	s9, 0
	add	a4, a5, a4
	lhu	s8, 0(a4)
	li	t0, 1
.LBB0_50:                               # %join_stub161
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
.LBB0_51:                               # %join_stub163
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	s2
	vx_split_n	a4, t0
                                        # implicit-def: $f26_f
	beqz	t0, .LBB0_55
# %bb.52:                               #   in Loop: Header=BB0_21 Depth=2
	li	t0, 0
	and	t4, s10, t4
	vx_split_n	a0, t4
	beqz	t4, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_21 Depth=2
	slli	s11, s11, 1
	add	s11, a5, s11
	lh	t0, 0(s11)
	slli	t0, t0, 16
.LBB0_54:                               # %join_stub159
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	or	a0, t0, s8
	fmv.w.x	fs10, a0
.LBB0_55:                               # %join_stub160
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a4
	vx_split_n	a0, s9
	lw	s8, 212(sp)                     # 4-byte Folded Reload
	lw	s11, 204(sp)                    # 4-byte Folded Reload
	beqz	s9, .LBB0_57
# %bb.56:                               #   in Loop: Header=BB0_21 Depth=2
	lw	a4, 176(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a4)
.LBB0_57:                               # %join_stub158
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	li	a4, 0
	li	t4, 0
	and	a0, s10, t2
	vx_split_n	t2, a0
	li	t0, 1
	lw	s9, 208(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_63
# %bb.58:                               #   in Loop: Header=BB0_21 Depth=2
	li	a4, 0
	xori	t5, t6, 1
	vx_split_n	a0, t6
	beqz	t6, .LBB0_60
# %bb.59:                               #   in Loop: Header=BB0_21 Depth=2
	add	a4, a5, ra
	sw	a4, 172(sp)                     # 4-byte Folded Spill
	andi	a4, a4, 3
	snez	t5, a4
	li	a4, 1
.LBB0_60:                               # %join_stub156
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	li	t0, 0
	li	t4, 0
	vx_split_n	a0, t5
	beqz	t5, .LBB0_62
# %bb.61:                               #   in Loop: Header=BB0_21 Depth=2
	li	a4, 0
	add	ra, a5, ra
	lhu	t4, 0(ra)
	li	t0, 1
.LBB0_62:                               # %join_stub155
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
.LBB0_63:                               # %join_stub157
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t2
	vx_split_n	t2, t0
                                        # implicit-def: $f27_f
	beqz	t0, .LBB0_67
# %bb.64:                               #   in Loop: Header=BB0_21 Depth=2
	li	t0, 0
	and	t5, s10, t6
	vx_split_n	a0, t5
	beqz	t5, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_21 Depth=2
	slli	a2, a2, 1
	add	a2, a5, a2
	lh	t0, 0(a2)
	slli	t0, t0, 16
.LBB0_66:                               # %join_stub153
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	a0
	or	a0, t0, t4
	fmv.w.x	fs11, a0
.LBB0_67:                               # %join_stub154
                                        #   in Loop: Header=BB0_21 Depth=2
	vx_join	t2
	vx_split_n	a0, a4
	beqz	a4, .LBB0_20
# %bb.68:                               #   in Loop: Header=BB0_21 Depth=2
	lw	a2, 172(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a2)
	j	.LBB0_20
.LBB0_69:
	slli	a1, a0, 4
	or	s6, s7, t5
	j	.LBB0_71
.LBB0_70:                               # %.loopexit21.loopexit
	lw	t0, 20(sp)                      # 4-byte Folded Reload
	lw	t6, 16(sp)                      # 4-byte Folded Reload
	lw	s10, 12(sp)                     # 4-byte Folded Reload
	lw	a1, 8(sp)                       # 4-byte Folded Reload
.LBB0_71:                               # %.loopexit21
	lw	a0, 124(sp)                     # 4-byte Folded Reload
	add	a0, a0, s10
	add	t1, t1, a1
	slli	a1, s6, 2
	li	a2, 127
	sub	a4, a2, t6
	mul	a2, s5, t1
	slli	a2, a2, 2
	add	a2, a2, a1
	slli	a1, s5, 3
	add	a2, t0, a2
	csrr	a3, tmask
	srli	a4, a4, 3
	andi	a4, a4, -2
	add	a4, t1, a4
	addi	a4, a4, 2
	slt	a5, s6, s5
	j	.LBB0_73
.LBB0_72:                               # %join_stub176
                                        #   in Loop: Header=BB0_73 Depth=1
	vx_join	a6
	addi	a0, a0, 64
	add	a2, a2, a1
	addi	t1, t1, 2
	xor	a6, t1, a4
	seqz	a6, a6
	vx_pred_n	a6, a3
	bnez	a6, .LBB0_75
.LBB0_73:                               # =>This Inner Loop Header: Depth=1
	lw	a6, 228(sp)                     # 4-byte Folded Reload
	slt	a6, t1, a6
	and	a7, a5, a6
	vx_split_n	a6, a7
	beqz	a7, .LBB0_72
# %bb.74:                               #   in Loop: Header=BB0_73 Depth=1
	flw	fa5, 0(a0)
	fsw	fa5, 0(a2)
	j	.LBB0_72
.LBB0_75:
	lw	ra, 300(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 304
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
