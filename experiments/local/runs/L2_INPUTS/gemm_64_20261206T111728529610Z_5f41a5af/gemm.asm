	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -368
	sw	ra, 364(sp)                     # 4-byte Folded Spill
	sw	a0, 328(sp)
	lw	a2, 0(a0)
	lw	a1, 8(a0)
	lw	t0, 16(a0)
	lw	s9, 24(a0)
	lw	s10, 28(a0)
	lw	a7, 32(a0)
	sw	a2, 184(sp)                     # 4-byte Folded Spill
	sw	a2, 324(sp)
	sw	a1, 320(sp)
	sw	t0, 316(sp)
	sw	s9, 312(sp)
	sw	s10, 308(sp)
	sw	a7, 304(sp)
	#APP
	csrr	a2, 3286
	#NO_APP
	sw	a2, 300(sp)
	#APP
	csrr	a3, 3287
	#NO_APP
	sw	a3, 296(sp)
	#APP
	csrr	s11, 3283
	#NO_APP
	#APP
	csrr	a5, 3295
	#NO_APP
	li	a0, 127
	slli	ra, s11, 2
	sub	a4, a0, s11
	add	a0, a5, ra
	srli	a4, a4, 4
	sw	a5, 188(sp)                     # 4-byte Folded Spill
	add	a5, ra, a5
	slli	a4, a4, 6
	add	a4, a4, a5
	addi	a4, a4, 64
	csrr	a5, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a0)
	addi	a0, a0, 64
	xor	a6, a0, a4
	seqz	a6, a6
	vx_pred_n	a6, a5
	beqz	a6, .LBB0_1
# %bb.2:
	#APP
	csrr	a0, 3280
	#NO_APP
	#APP
	csrr	a5, 3282
	#NO_APP
	addi	a6, a7, 63
	sw	a0, 244(sp)                     # 4-byte Folded Spill
	sw	a5, 240(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, a0, a5
	#NO_APP
	li	a5, 63
	slli	a0, a3, 3
	andi	t3, s11, 7
	srli	t1, s11, 3
	bge	a5, a6, .LBB0_76
# %bb.3:
	sw	t0, 8(sp)                       # 4-byte Folded Spill
	sw	zero, 236(sp)                   # 4-byte Folded Spill
	srai	t2, a6, 31
	srai	a4, s10, 31
	sw	a4, 284(sp)                     # 4-byte Folded Spill
	srli	a5, a3, 29
	sw	a5, 292(sp)                     # 4-byte Folded Spill
	addi	t4, a0, 8
	sw	a0, 272(sp)                     # 4-byte Folded Spill
	srai	a4, s9, 31
	sw	a4, 280(sp)                     # 4-byte Folded Spill
	sw	ra, 16(sp)                      # 4-byte Folded Spill
	or	t5, a7, s9
	lui	t6, 32768
	srli	a5, a2, 28
	sw	a5, 288(sp)                     # 4-byte Folded Spill
	slli	s8, a2, 4
	srli	a5, s11, 2
	sw	a5, 180(sp)                     # 4-byte Folded Spill
	addi	s5, s11, 48
	slli	s0, a3, 4
	addi	s2, s11, 32
	addi	s3, s11, 16
	mul	s4, s10, t1
	lui	s6, 65536
	srli	t2, t2, 26
	sltu	t0, t4, a0
	sltu	t4, s10, t4
	slti	t5, t5, 0
	addi	t6, t6, -1
	sw	s8, 12(sp)                      # 4-byte Folded Spill
	addi	a4, s8, 16
	srli	s1, s5, 3
	sw	s1, 176(sp)                     # 4-byte Folded Spill
	srli	s7, s2, 3
	srli	ra, s3, 3
	slli	s4, s4, 1
	srli	a0, s5, 2
	sw	t1, 116(sp)                     # 4-byte Folded Spill
	mv	t1, t3
	srli	s5, s2, 2
	srli	s3, s3, 2
	add	a6, a6, t2
	sw	a6, 276(sp)                     # 4-byte Folded Spill
	mul	t2, s10, a5
	addi	s6, s6, -1
	lw	a5, 292(sp)                     # 4-byte Folded Reload
	add	t0, a5, t0
	not	t5, t5
	sltu	a2, a2, t6
	sltu	t6, a4, s8
	mul	s2, s10, s1
	sltu	a3, a3, s6
	sw	a3, 92(sp)                      # 4-byte Folded Spill
	lw	a5, 284(sp)                     # 4-byte Folded Reload
	xor	a3, t0, a5
	sltu	a5, a5, t0
	mul	t0, s10, s7
	and	a2, t5, a2
	mul	t5, s10, ra
	add	s4, s4, s0
	lw	t3, 288(sp)                     # 4-byte Folded Reload
	add	t3, t3, t6
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	mul	t6, s10, a0
	czero.eqz	a5, a5, a3
	czero.nez	a3, t4, a3
	lw	a0, 280(sp)                     # 4-byte Folded Reload
	xor	t4, t3, a0
	sltu	a6, a0, t3
	sw	s5, 44(sp)                      # 4-byte Folded Spill
	mul	t3, s10, s5
	slli	t2, t2, 1
	slli	s1, s2, 1
	slli	t0, t0, 1
	slli	t5, t5, 1
	slli	t6, t6, 1
	slli	t3, t3, 1
	sw	s3, 40(sp)                      # 4-byte Folded Spill
	mul	s2, s10, s3
	slli	s2, s2, 1
	add	t2, t2, s0
	add	s1, s1, s0
	add	t0, t0, s0
	add	t5, t5, s0
	add	t6, t6, s0
	add	t3, t3, s0
	add	s0, s2, s0
	or	a3, a3, a5
	andi	a5, s10, 1
	sltu	s2, s9, a4
	czero.eqz	a6, a6, t4
	czero.nez	t4, s2, t4
	andi	s2, a7, 1
	or	a6, t4, a6
	slli	t4, s11, 5
	add	s3, a1, s4
	add	t2, a1, t2
	add	s1, a1, s1
	add	t0, a1, t0
	add	t5, a1, t5
	add	s4, a1, t6
	add	s6, a1, t3
	add	s8, a1, s0
	mv	s0, t5
	mv	t3, t0
	mv	t6, s1
	andi	a1, a1, 3
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	or	a0, t1, a0
	sw	a0, 112(sp)                     # 4-byte Folded Spill
	seqz	a0, a5
	xori	a1, a3, 1
	and	a0, a0, a1
	sw	a0, 88(sp)                      # 4-byte Folded Spill
	srli	t0, t1, 1
	slli	s5, t1, 1
	xori	a0, a6, 1
	and	a0, a2, a0
	sw	a0, 160(sp)                     # 4-byte Folded Spill
	li	a0, 511
	andi	a1, t4, 384
	lw	t4, 180(sp)                     # 4-byte Folded Reload
	sub	a0, a0, s11
	seqz	a2, s2
	sw	a2, 156(sp)                     # 4-byte Folded Spill
	lw	a2, 188(sp)                     # 4-byte Folded Reload
	add	a1, a2, a1
	sw	a1, 152(sp)                     # 4-byte Folded Spill
	srli	a0, a0, 6
	lw	a4, 276(sp)                     # 4-byte Folded Reload
	srai	a4, a4, 6
	sw	a4, 148(sp)                     # 4-byte Folded Spill
	mv	a4, t2
	slli	a0, a0, 8
	lw	a3, 16(sp)                      # 4-byte Folded Reload
	add	a0, a0, a3
	addi	a0, a0, 448
	sw	a0, 108(sp)                     # 4-byte Folded Spill
	addi	t5, a2, 512
	andi	a1, s11, 12
	andi	a5, s11, 3
	lw	a0, 184(sp)                     # 4-byte Folded Reload
	andi	a0, a0, 3
	sw	a0, 96(sp)                      # 4-byte Folded Spill
	lw	a6, 116(sp)                     # 4-byte Folded Reload
	addi	a0, a6, 2
	sw	a0, 104(sp)                     # 4-byte Folded Spill
	addi	a0, a2, 640
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 768
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 896
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 1024
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 1152
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 1280
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	addi	a0, a2, 1408
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	sw	s11, 4(sp)                      # 4-byte Folded Spill
	addi	a0, s11, -64
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	mv	s11, s8
	mv	s2, s6
	mv	s1, s4
	mv	s8, ra
	lw	s6, 176(sp)                     # 4-byte Folded Reload
	lw	s4, 236(sp)                     # 4-byte Folded Reload
	addi	a0, a3, 192
	sw	a0, 100(sp)                     # 4-byte Folded Spill
	slli	a0, s10, 7
	sw	a0, 140(sp)                     # 4-byte Folded Spill
	slli	a3, s10, 4
	slli	t2, s10, 5
	sw	a1, 144(sp)                     # 4-byte Folded Spill
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	or	a0, a1, a0
	addi	t1, t4, 4
	slli	ra, a5, 2
	sw	a0, 136(sp)                     # 4-byte Folded Spill
	addi	a0, a0, 2
	sw	a0, 56(sp)                      # 4-byte Folded Spill
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
                                        # implicit-def: $x10
                                        # kill: killed $x10
	sw	a6, 292(sp)                     # 4-byte Folded Spill
	sw	s8, 288(sp)                     # 4-byte Folded Spill
	sw	s7, 284(sp)                     # 4-byte Folded Spill
	sw	s6, 280(sp)                     # 4-byte Folded Spill
	sw	s9, 276(sp)                     # 4-byte Folded Spill
	sw	s10, 172(sp)                    # 4-byte Folded Spill
	sw	s7, 168(sp)                     # 4-byte Folded Spill
	sw	s8, 164(sp)                     # 4-byte Folded Spill
	sw	t1, 132(sp)                     # 4-byte Folded Spill
	sw	ra, 128(sp)                     # 4-byte Folded Spill
	sw	a5, 36(sp)                      # 4-byte Folded Spill
	sw	t2, 28(sp)                      # 4-byte Folded Spill
	sw	s5, 24(sp)                      # 4-byte Folded Spill
	sw	t0, 20(sp)                      # 4-byte Folded Spill
	j	.LBB0_6
.LBB0_4:                                # %.loopexit.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	t1, 192(sp)                     # 4-byte Folded Spill
	lw	t4, 180(sp)                     # 4-byte Folded Reload
	lw	s7, 168(sp)                     # 4-byte Folded Reload
	lw	a4, 228(sp)                     # 4-byte Folded Reload
	lw	t6, 224(sp)                     # 4-byte Folded Reload
	lw	t3, 220(sp)                     # 4-byte Folded Reload
	lw	s0, 216(sp)                     # 4-byte Folded Reload
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	lw	a1, 196(sp)                     # 4-byte Folded Reload
.LBB0_5:                                # %.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a0, a0, 4
	slli	a1, a1, 2
	lw	s4, 236(sp)                     # 4-byte Folded Reload
	addi	s4, s4, 1
	lw	a6, 140(sp)                     # 4-byte Folded Reload
	add	t6, t6, a6
	lw	a2, 280(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 64
	sw	a2, 280(sp)                     # 4-byte Folded Spill
	add	t3, t3, a6
	lw	a2, 284(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 64
	sw	a2, 284(sp)                     # 4-byte Folded Spill
	add	s0, s0, a6
	lw	a2, 288(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 64
	sw	a2, 288(sp)                     # 4-byte Folded Spill
	lw	s3, 232(sp)                     # 4-byte Folded Reload
	add	s3, s3, a6
	lw	a2, 292(sp)                     # 4-byte Folded Reload
	addi	a2, a2, 64
	sw	a2, 292(sp)                     # 4-byte Folded Spill
	andi	a0, a0, -32
	lw	a2, 152(sp)                     # 4-byte Folded Reload
	add	a0, a2, a0
	add	a0, a0, a1
	fsw	ft0, 0(a0)
	fsw	ft2, 8(a0)
	fsw	ft4, 16(a0)
	fsw	ft6, 24(a0)
	fsw	ft1, 64(a0)
	fsw	ft3, 72(a0)
	fsw	ft5, 80(a0)
	fsw	ft7, 88(a0)
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	lw	s1, 212(sp)                     # 4-byte Folded Reload
	add	s1, s1, a6
	lw	s2, 208(sp)                     # 4-byte Folded Reload
	add	s2, s2, a6
	lw	s11, 204(sp)                    # 4-byte Folded Reload
	add	s11, s11, a6
	add	a4, a4, a6
	lw	s10, 172(sp)                    # 4-byte Folded Reload
	lw	s6, 176(sp)                     # 4-byte Folded Reload
	lw	s8, 164(sp)                     # 4-byte Folded Reload
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	lw	t1, 132(sp)                     # 4-byte Folded Reload
	lw	ra, 128(sp)                     # 4-byte Folded Reload
	beq	s4, a0, .LBB0_77
.LBB0_6:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_11 Depth 2
                                        #     Child Loop BB0_74 Depth 2
                                        #     Child Loop BB0_25 Depth 2
	srli	a0, s4, 26
	sw	s4, 236(sp)                     # 4-byte Folded Spill
	sw	s3, 232(sp)                     # 4-byte Folded Spill
	sw	a4, 228(sp)                     # 4-byte Folded Spill
	sw	t6, 224(sp)                     # 4-byte Folded Spill
	sw	t3, 220(sp)                     # 4-byte Folded Spill
	sw	s0, 216(sp)                     # 4-byte Folded Spill
	sw	s1, 212(sp)                     # 4-byte Folded Spill
	sw	s2, 208(sp)                     # 4-byte Folded Spill
	sw	s11, 204(sp)                    # 4-byte Folded Spill
	bltz	s10, .LBB0_9
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	slli	a5, s4, 6
	addi	a1, a5, 64
	sltu	a2, a1, a5
	sw	a1, 268(sp)                     # 4-byte Folded Spill
	sltu	a6, a7, a1
	add	a2, a0, a2
	not	a6, a6
	seqz	t2, a2
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	and	a6, a1, a6
	and	a6, a6, t2
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	and	a6, a6, a1
	beqz	a6, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_6 Depth=1
	lw	a1, 52(sp)                      # 4-byte Folded Reload
	beqz	a1, .LBB0_73
.LBB0_9:                                #   in Loop: Header=BB0_6 Depth=1
	li	a2, 0
	slli	a1, s4, 6
	sw	a1, 264(sp)                     # 4-byte Folded Spill
	csrr	a4, tmask
	mv	a6, s3
	mv	t2, s0
	mv	t4, t6
	lw	t6, 100(sp)                     # 4-byte Folded Reload
	lw	s11, 112(sp)                    # 4-byte Folded Reload
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	lw	a5, 104(sp)                     # 4-byte Folded Reload
	lw	t1, 116(sp)                     # 4-byte Folded Reload
	j	.LBB0_11
.LBB0_10:                               # %join_stub
                                        #   in Loop: Header=BB0_11 Depth=2
	add	s2, s6, a2
	vx_join	s1
	andi	a1, s2, 60
	andi	s1, t6, 4
	addi	t6, t6, 256
	addi	a2, a2, 8
	add	t4, t4, a3
	add	t3, t3, a3
	add	t2, t2, a3
	add	a6, a6, a3
	or	a1, a1, t0
	or	s1, s1, a5
	slli	a1, a1, 3
	or	a1, a1, s1
	xor	s1, t6, ra
	seqz	s1, s1
	slli	a1, a1, 1
	add	a1, t5, a1
	sh	s0, 0(a1)
	vx_pred_n	s1, a4
	bnez	s1, .LBB0_19
.LBB0_11:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s2, 0
	slt	s1, s11, s10
	lw	a1, 292(sp)                     # 4-byte Folded Reload
	add	a1, a1, a2
	slt	a1, a1, a7
	and	a1, s1, a1
	vx_split_n	s0, a1
	beqz	a1, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_11 Depth=2
	add	a1, a6, s5
	lh	s2, 0(a1)
.LBB0_13:                               # %join_stub200
                                        #   in Loop: Header=BB0_11 Depth=2
	add	s3, t1, a2
	vx_join	s0
	li	s0, 0
	andi	a1, s3, 60
	addi	s3, t6, -192
	or	a1, a1, t0
	andi	s3, s3, 4
	slli	a1, a1, 3
	or	s3, s3, t1
	or	a1, a1, s3
	slli	a1, a1, 1
	add	a1, t5, a1
	sh	s2, 0(a1)
	lw	a1, 288(sp)                     # 4-byte Folded Reload
	add	a1, a1, a2
	slt	a1, a1, a7
	and	a1, s1, a1
	vx_split_n	s2, a1
	beqz	a1, .LBB0_15
# %bb.14:                               #   in Loop: Header=BB0_11 Depth=2
	add	a1, t2, s5
	lh	s0, 0(a1)
.LBB0_15:                               # %join_stub199
                                        #   in Loop: Header=BB0_11 Depth=2
	add	s3, s8, a2
	vx_join	s2
	li	s2, 0
	andi	a1, s3, 60
	addi	s3, t6, -128
	or	a1, a1, t0
	andi	s3, s3, 4
	slli	a1, a1, 3
	or	s3, s3, a5
	or	a1, a1, s3
	slli	a1, a1, 1
	add	a1, t5, a1
	sh	s0, 0(a1)
	lw	a1, 284(sp)                     # 4-byte Folded Reload
	add	a1, a1, a2
	slt	a1, a1, a7
	and	a1, s1, a1
	vx_split_n	s0, a1
	beqz	a1, .LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_11 Depth=2
	add	a1, t3, s5
	lh	s2, 0(a1)
.LBB0_17:                               # %join_stub198
                                        #   in Loop: Header=BB0_11 Depth=2
	add	s3, s7, a2
	vx_join	s0
	li	s0, 0
	andi	a1, s3, 60
	lw	s3, 280(sp)                     # 4-byte Folded Reload
	add	s3, s3, a2
	slt	s3, s3, a7
	and	s3, s1, s3
	addi	s1, t6, -64
	or	a1, a1, t0
	andi	s1, s1, 4
	slli	a1, a1, 3
	or	s1, s1, t1
	or	a1, a1, s1
	slli	a1, a1, 1
	add	a1, t5, a1
	sh	s2, 0(a1)
	vx_split_n	s1, s3
	beqz	s3, .LBB0_10
# %bb.18:                               #   in Loop: Header=BB0_11 Depth=2
	add	a1, t4, s5
	lh	s0, 0(a1)
	j	.LBB0_10
.LBB0_19:                               # %.loopexit21.loopexit37
                                        #   in Loop: Header=BB0_6 Depth=1
	slli	a1, s4, 6
	addi	a4, a1, 64
	sltu	a1, a4, a1
	add	a2, a0, a1
.LBB0_20:                               # %.loopexit21
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 244(sp)                     # 4-byte Folded Reload
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a0, a1
	#NO_APP
	sltu	a0, a7, a4
	#APP
	csrr	a5, tid
	#NO_APP
	seqz	a1, a2
	not	a0, a0
	and	a0, a0, a1
	srli	t4, a5, 1
	andi	t1, a5, 1
	lw	a1, 144(sp)                     # 4-byte Folded Reload
	add	a1, t4, a1
	addi	a2, t1, 2
	addi	a4, t1, 4
	addi	a6, t1, 6
	slli	a1, a1, 3
	or	t2, a1, t1
	addi	t3, a1, 16
	or	t6, a1, a2
	or	s0, a1, a4
	or	a1, a1, a6
	slli	t2, t2, 2
	or	a2, t3, a2
	or	a4, t3, a4
	or	a6, t3, a6
	sw	t1, 196(sp)                     # 4-byte Folded Spill
	or	t3, t3, t1
	slli	t6, t6, 2
	lw	s1, 188(sp)                     # 4-byte Folded Reload
	add	t2, s1, t2
	slli	t3, t3, 2
	add	t6, s1, t6
	slli	a2, a2, 2
	add	t3, s1, t3
	add	a2, s1, a2
	flw	ft0, 0(t2)
	flw	ft1, 0(t3)
	flw	ft2, 0(t6)
	flw	ft3, 0(a2)
	lw	a2, 156(sp)                     # 4-byte Folded Reload
	and	a0, a2, a0
	lw	a2, 160(sp)                     # 4-byte Folded Reload
	and	a0, a2, a0
	slli	s0, s0, 2
	slli	a1, a1, 2
	add	s0, s1, s0
	slli	a4, a4, 2
	add	a1, s1, a1
	slli	a6, a6, 2
	add	a4, s1, a4
	add	a6, s1, a6
	flw	ft4, 0(s0)
	flw	ft5, 0(a4)
	flw	ft6, 0(a1)
	flw	ft7, 0(a6)
	lw	t3, 136(sp)                     # 4-byte Folded Reload
	add	t3, t4, t3
	sw	a5, 200(sp)                     # 4-byte Folded Spill
	slli	a4, a5, 1
	andi	a4, a4, 2
	lw	t1, 192(sp)                     # 4-byte Folded Reload
	beqz	a0, .LBB0_23
# %bb.21:                               # %.loopexit21
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	a0, 96(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_6 Depth=1
	#APP
	csrr	t1, ng
	#NO_APP
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	add	t4, a0, t4
	addi	a0, a4, 4
	mul	t3, t3, a7
	lw	a5, 264(sp)                     # 4-byte Folded Reload
	or	t6, a4, a5
	addi	a2, a5, 8
	addi	a6, a5, 16
	addi	s2, a5, 24
	addi	s3, a5, 32
	addi	s1, a5, 40
	addi	a1, a5, 48
	addi	s0, a5, 56
	mul	t4, t4, a7
	slli	t3, t3, 1
	slli	s6, t6, 1
	or	t6, a0, a5
	or	s4, a4, a2
	or	s7, a0, a2
	or	s8, a4, a6
	or	t2, a0, a6
	or	s11, a4, s2
	or	ra, a0, s2
	or	s2, a4, s3
	or	s3, a0, s3
	or	s9, a4, s1
	or	s1, a0, s1
	or	s10, a4, a1
	or	a1, a0, a1
	or	a4, a4, s0
	or	s0, a0, s0
	slli	a6, t4, 1
	lw	a2, 184(sp)                     # 4-byte Folded Reload
	add	t3, a2, t3
	slli	t6, t6, 1
	slli	s4, s4, 1
	slli	s7, s7, 1
	slli	s8, s8, 1
	slli	t2, t2, 1
	slli	s11, s11, 1
	slli	ra, ra, 1
	slli	s2, s2, 1
	slli	s3, s3, 1
	slli	t4, s9, 1
	slli	s1, s1, 1
	slli	s10, s10, 1
	sw	s10, 124(sp)                    # 4-byte Folded Spill
	slli	a1, a1, 1
	sw	a1, 264(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 1
	sw	a4, 268(sp)                     # 4-byte Folded Spill
	slli	s0, s0, 1
	sw	s0, 272(sp)                     # 4-byte Folded Spill
	add	a6, a2, a6
	add	a1, t3, s6
	add	a2, t3, t6
	add	a4, t3, s4
	add	a5, t3, s7
	add	s0, t3, s8
	add	s9, t3, t2
	add	a0, t3, s11
	sw	a0, 120(sp)                     # 4-byte Folded Spill
	add	s10, t3, ra
	add	a0, t3, s2
	sw	a0, 260(sp)                     # 4-byte Folded Spill
	add	s6, a6, s6
	add	t6, a6, t6
	flw	fs8, 0(a1)
	flw	fs9, 0(a2)
	flw	fs10, 0(s6)
	flw	fs11, 0(t6)
	add	s6, t3, s3
	sub	a1, t5, t1
	add	s4, a6, s4
	add	s7, a6, s7
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	flw	fs9, 0(a5)
	flw	fs10, 0(s4)
	flw	fs11, 0(s7)
	lw	s7, 168(sp)                     # 4-byte Folded Reload
	add	t6, t3, t4
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	sub	a1, a1, t1
	add	s8, a6, s8
	add	t2, a6, t2
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s0)
	flw	fs9, 0(s9)
	flw	fs10, 0(s8)
	flw	fs11, 0(t2)
	add	s9, t3, s1
	lw	a1, 80(sp)                      # 4-byte Folded Reload
	sub	a1, a1, t1
	add	s11, a6, s11
	add	ra, a6, ra
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a0, 120(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	flw	fs9, 0(s10)
	flw	fs10, 0(s11)
	flw	fs11, 0(ra)
	lw	a5, 124(sp)                     # 4-byte Folded Reload
	add	s4, t3, a5
	lw	a1, 76(sp)                      # 4-byte Folded Reload
	sub	a1, a1, t1
	add	s2, a6, s2
	add	s3, a6, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	flw	fs8, 0(a0)
	flw	fs9, 0(s6)
	flw	fs10, 0(s2)
	flw	fs11, 0(s3)
	lw	a4, 264(sp)                     # 4-byte Folded Reload
	add	s0, t3, a4
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	sub	a1, a1, t1
	add	t4, a6, t4
	add	s1, a6, s1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t6)
	flw	fs9, 0(s9)
	lw	s9, 276(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(t4)
	flw	fs11, 0(s1)
	lw	t2, 268(sp)                     # 4-byte Folded Reload
	add	t6, t3, t2
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	sub	a1, a1, t1
	add	a2, a6, a5
	add	a4, a6, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(s4)
	flw	fs9, 0(s0)
	flw	fs10, 0(a2)
	flw	fs11, 0(a4)
	lw	a4, 272(sp)                     # 4-byte Folded Reload
	add	a2, t3, a4
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	sub	a1, a0, t1
	add	a0, a6, t2
	add	a6, a6, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t6)
	flw	fs9, 0(a2)
	flw	fs10, 0(a0)
	flw	fs11, 0(a6)
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	sub	a1, a0, t1
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	lw	t4, 180(sp)                     # 4-byte Folded Reload
	lw	a4, 228(sp)                     # 4-byte Folded Reload
	lw	t6, 224(sp)                     # 4-byte Folded Reload
	lw	t3, 220(sp)                     # 4-byte Folded Reload
	lw	s0, 216(sp)                     # 4-byte Folded Reload
	lw	a0, 200(sp)                     # 4-byte Folded Reload
	lw	a1, 196(sp)                     # 4-byte Folded Reload
	j	.LBB0_5
.LBB0_23:                               #   in Loop: Header=BB0_6 Depth=1
	li	a2, 0
	lw	a5, 264(sp)                     # 4-byte Folded Reload
	addi	a0, a5, 1
	#APP
	csrr	a1, ng
	#NO_APP
	mul	a6, t3, a7
	addi	t2, a4, 4
	addi	s3, t3, 2
	or	t4, a4, a5
	sw	t4, 272(sp)                     # 4-byte Folded Spill
	slli	a6, a6, 1
	or	a4, a4, a0
	sw	a4, 268(sp)                     # 4-byte Folded Spill
	or	a4, t2, a5
	sw	a4, 264(sp)                     # 4-byte Folded Spill
	or	a0, t2, a0
	sw	a0, 260(sp)                     # 4-byte Folded Spill
	mul	a0, s3, a7
	lw	s11, 184(sp)                    # 4-byte Folded Reload
	add	s10, s11, a6
	slli	a0, a0, 1
	add	s11, s11, a0
	sub	a1, t5, a1
	li	a5, 56
	j	.LBB0_25
.LBB0_24:                               # %join_stub201
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a0
	addi	a2, ra, 8
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	addi	a1, a1, 128
	bgeu	ra, a5, .LBB0_4
.LBB0_25:                               #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a6, 0
	li	t2, 0
	mv	ra, a2
	slt	s2, t3, s9
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	or	s7, a2, a0
	lw	a0, 268(sp)                     # 4-byte Folded Reload
	or	a4, a2, a0
	li	s0, 1
	slt	a2, s7, a7
	slt	s4, a4, a7
	and	a0, s2, a2
	vx_split_n	t4, a0
	slli	s7, s7, 1
	beqz	a0, .LBB0_31
# %bb.26:                               #   in Loop: Header=BB0_25 Depth=2
	li	a6, 0
	xori	t6, s4, 1
	vx_split_n	a0, s4
	beqz	s4, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_25 Depth=2
	add	t1, s10, s7
	andi	a6, t1, 3
	snez	t6, a6
	li	a6, 1
.LBB0_28:                               # %join_stub223
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a0
	li	s0, 0
	li	t2, 0
	vx_split_n	a0, t6
	beqz	t6, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_25 Depth=2
	li	a6, 0
	add	t2, s10, s7
	lhu	t2, 0(t2)
	li	s0, 1
.LBB0_30:                               # %join_stub222
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a0
.LBB0_31:                               # %join_stub224
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t4
	vx_split_n	t4, s0
                                        # implicit-def: $f24_f
	beqz	s0, .LBB0_35
# %bb.32:                               #   in Loop: Header=BB0_25 Depth=2
	li	t6, 0
	and	s0, s2, s4
	vx_split_n	a0, s0
	beqz	s0, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_25 Depth=2
	slli	t6, a4, 1
	add	t6, s10, t6
	lh	t6, 0(t6)
	slli	t6, t6, 16
.LBB0_34:                               # %join_stub220
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a0
	or	a0, t6, t2
	fmv.w.x	fs8, a0
.LBB0_35:                               # %join_stub221
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t4
	vx_split_n	a0, a6
	beqz	a6, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_25 Depth=2
	flw	fs8, 0(t1)
.LBB0_37:                               # %join_stub219
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a0
	li	s1, 0
	li	s0, 0
	lw	a0, 264(sp)                     # 4-byte Folded Reload
	or	s6, ra, a0
	lw	a0, 260(sp)                     # 4-byte Folded Reload
	or	t4, ra, a0
	li	t6, 1
	slt	a6, s6, a7
	slt	t2, t4, a7
	and	a0, s2, a6
	vx_split_n	s9, a0
	slli	s6, s6, 1
	beqz	a0, .LBB0_43
# %bb.38:                               #   in Loop: Header=BB0_25 Depth=2
	li	s1, 0
	xori	a0, t2, 1
	vx_split_n	t6, t2
	beqz	t2, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_25 Depth=2
	add	a0, s10, s6
	sw	a0, 256(sp)                     # 4-byte Folded Spill
	andi	a0, a0, 3
	snez	a0, a0
	li	s1, 1
.LBB0_40:                               # %join_stub217
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t6
	li	t6, 0
	li	s0, 0
	vx_split_n	s8, a0
	beqz	a0, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_25 Depth=2
	li	s1, 0
	add	a0, s10, s6
	lhu	s0, 0(a0)
	li	t6, 1
.LBB0_42:                               # %join_stub216
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	s8
.LBB0_43:                               # %join_stub218
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	s9
	vx_split_n	s9, t6
                                        # implicit-def: $f25_f
	beqz	t6, .LBB0_47
# %bb.44:                               #   in Loop: Header=BB0_25 Depth=2
	li	t6, 0
	and	s2, s2, t2
	vx_split_n	a0, s2
	beqz	s2, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_25 Depth=2
	slli	t6, t4, 1
	add	t6, s10, t6
	lh	t6, 0(t6)
	slli	t6, t6, 16
.LBB0_46:                               # %join_stub214
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a0
	or	a0, t6, s0
	fmv.w.x	fs9, a0
.LBB0_47:                               # %join_stub215
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	s9
	vx_split_n	a0, s1
	lw	s9, 276(sp)                     # 4-byte Folded Reload
	beqz	s1, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_25 Depth=2
	lw	t6, 256(sp)                     # 4-byte Folded Reload
	flw	fs9, 0(t6)
.LBB0_49:                               # %join_stub213
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a0
	li	s1, 0
	li	s0, 0
	slt	s2, s3, s9
	and	a0, s2, a2
	vx_split_n	a2, a0
	li	t6, 1
	beqz	a0, .LBB0_55
# %bb.50:                               #   in Loop: Header=BB0_25 Depth=2
	li	s1, 0
	xori	a0, s4, 1
	vx_split_n	t6, s4
	beqz	s4, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_25 Depth=2
	add	a0, s11, s7
	sw	a0, 252(sp)                     # 4-byte Folded Spill
	andi	a0, a0, 3
	snez	a0, a0
	li	s1, 1
.LBB0_52:                               # %join_stub211
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t6
	li	t6, 0
	li	s0, 0
	vx_split_n	s8, a0
	beqz	a0, .LBB0_54
# %bb.53:                               #   in Loop: Header=BB0_25 Depth=2
	li	s1, 0
	add	s7, s11, s7
	lhu	s0, 0(s7)
	li	t6, 1
.LBB0_54:                               # %join_stub210
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	s8
.LBB0_55:                               # %join_stub212
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a2
	vx_split_n	a2, t6
                                        # implicit-def: $f26_f
	beqz	t6, .LBB0_59
# %bb.56:                               #   in Loop: Header=BB0_25 Depth=2
	li	t6, 0
	and	s4, s2, s4
	vx_split_n	a0, s4
	beqz	s4, .LBB0_58
# %bb.57:                               #   in Loop: Header=BB0_25 Depth=2
	slli	a4, a4, 1
	add	a4, s11, a4
	lh	t6, 0(a4)
	slli	t6, t6, 16
.LBB0_58:                               # %join_stub208
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a0
	or	a0, t6, s0
	fmv.w.x	fs10, a0
.LBB0_59:                               # %join_stub209
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a2
	vx_split_n	a0, s1
	beqz	s1, .LBB0_61
# %bb.60:                               #   in Loop: Header=BB0_25 Depth=2
	lw	a2, 252(sp)                     # 4-byte Folded Reload
	flw	fs10, 0(a2)
.LBB0_61:                               # %join_stub207
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a0
	li	a2, 0
	li	s0, 0
	and	a0, s2, a6
	vx_split_n	a4, a0
	li	a6, 1
	beqz	a0, .LBB0_67
# %bb.62:                               #   in Loop: Header=BB0_25 Depth=2
	li	a2, 0
	xori	a0, t2, 1
	vx_split_n	a6, t2
	beqz	t2, .LBB0_64
# %bb.63:                               #   in Loop: Header=BB0_25 Depth=2
	add	a0, s11, s6
	sw	a0, 248(sp)                     # 4-byte Folded Spill
	andi	a0, a0, 3
	snez	a0, a0
	li	a2, 1
.LBB0_64:                               # %join_stub205
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a6
	li	a6, 0
	li	s0, 0
	vx_split_n	t6, a0
	beqz	a0, .LBB0_66
# %bb.65:                               #   in Loop: Header=BB0_25 Depth=2
	li	a2, 0
	add	s6, s11, s6
	lhu	s0, 0(s6)
	li	a6, 1
.LBB0_66:                               # %join_stub204
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	t6
.LBB0_67:                               # %join_stub206
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a4
	vx_split_n	a4, a6
                                        # implicit-def: $f27_f
	beqz	a6, .LBB0_71
# %bb.68:                               #   in Loop: Header=BB0_25 Depth=2
	li	a6, 0
	and	t2, s2, t2
	vx_split_n	a0, t2
	beqz	t2, .LBB0_70
# %bb.69:                               #   in Loop: Header=BB0_25 Depth=2
	slli	t4, t4, 1
	add	t4, s11, t4
	lh	a6, 0(t4)
	slli	a6, a6, 16
.LBB0_70:                               # %join_stub202
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a0
	or	a0, a6, s0
	fmv.w.x	fs11, a0
.LBB0_71:                               # %join_stub203
                                        #   in Loop: Header=BB0_25 Depth=2
	vx_join	a4
	vx_split_n	a0, a2
	beqz	a2, .LBB0_24
# %bb.72:                               #   in Loop: Header=BB0_25 Depth=2
	lw	a2, 248(sp)                     # 4-byte Folded Reload
	flw	fs11, 0(a2)
	j	.LBB0_24
.LBB0_73:                               # %.preheader.preheader
                                        #   in Loop: Header=BB0_6 Depth=1
	sw	a2, 260(sp)                     # 4-byte Folded Spill
	sw	a5, 264(sp)                     # 4-byte Folded Spill
	csrr	a0, tmask
	sw	a0, 272(sp)                     # 4-byte Folded Spill
	mv	a6, a4
	mv	t2, t4
	mv	t3, s11
	mv	a4, t4
	lw	t4, 40(sp)                      # 4-byte Folded Reload
	mv	t6, s2
	lw	s2, 44(sp)                      # 4-byte Folded Reload
	mv	s3, s1
	lw	s4, 48(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	lw	a5, 36(sp)                      # 4-byte Folded Reload
	lw	s5, 28(sp)                      # 4-byte Folded Reload
	mv	s8, ra
.LBB0_74:                               # %.preheader
                                        #   Parent Loop BB0_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	add	s7, a6, s8
	andi	s9, t2, 60
	add	s0, t3, s8
	andi	s10, t4, 60
	add	s1, t6, s8
	andi	s11, s2, 60
	add	t0, s3, s8
	andi	ra, s4, 60
	addi	s6, s6, 64
	addi	s4, s4, 16
	add	s3, s3, s5
	addi	s2, s2, 16
	add	t6, t6, s5
	addi	t4, t4, 16
	add	t3, t3, s5
	addi	t2, t2, 16
	add	a6, a6, s5
	lw	s7, 0(s7)
	or	s9, s9, a5
	or	s10, s10, a5
	or	s11, s11, a5
	or	ra, ra, a5
	sltiu	a1, s6, 192
	slli	s9, s9, 3
	slli	s10, s10, 3
	slli	s11, s11, 3
	slli	ra, ra, 3
	or	a2, s9, a4
	or	s9, s9, t1
	slli	a2, a2, 1
	slli	s9, s9, 1
	add	a2, t5, a2
	srli	a0, s7, 16
	add	s9, t5, s9
	sh	s7, 0(a2)
	sh	a0, 0(s9)
	or	a0, s10, a4
	or	a2, s10, t1
	slli	a0, a0, 1
	lw	s0, 0(s0)
	slli	a2, a2, 1
	add	a0, t5, a0
	add	a2, t5, a2
	srli	s7, s0, 16
	sh	s0, 0(a0)
	sh	s7, 0(a2)
	or	a0, s11, a4
	or	a2, s11, t1
	slli	a0, a0, 1
	lw	s0, 0(s1)
	slli	a2, a2, 1
	add	a0, t5, a0
	add	a2, t5, a2
	srli	s1, s0, 16
	sh	s0, 0(a0)
	sh	s1, 0(a2)
	or	a0, ra, a4
	or	a2, ra, t1
	slli	a0, a0, 1
	lw	s0, 0(t0)
	slli	a2, a2, 1
	add	a0, t5, a0
	add	a2, t5, a2
	srli	s1, s0, 16
	sh	s0, 0(a0)
	sh	s1, 0(a2)
	lw	a0, 272(sp)                     # 4-byte Folded Reload
	vx_pred	a1, a0
	bnez	a1, .LBB0_74
# %bb.75:                               # %.loopexit21.loopexit
                                        #   in Loop: Header=BB0_6 Depth=1
	lw	s9, 276(sp)                     # 4-byte Folded Reload
	lw	s5, 24(sp)                      # 4-byte Folded Reload
	lw	t0, 20(sp)                      # 4-byte Folded Reload
	lw	a2, 260(sp)                     # 4-byte Folded Reload
	lw	a4, 268(sp)                     # 4-byte Folded Reload
	j	.LBB0_20
.LBB0_76:
	slli	a2, a2, 4
	or	a5, a0, t3
	j	.LBB0_78
.LBB0_77:                               # %.loopexit23.loopexit
	lw	t0, 8(sp)                       # 4-byte Folded Reload
	lw	s11, 4(sp)                      # 4-byte Folded Reload
	lw	ra, 16(sp)                      # 4-byte Folded Reload
	lw	a2, 12(sp)                      # 4-byte Folded Reload
	lw	a5, 112(sp)                     # 4-byte Folded Reload
	lw	t1, 116(sp)                     # 4-byte Folded Reload
.LBB0_78:                               # %.loopexit23
	lw	a0, 188(sp)                     # 4-byte Folded Reload
	add	a0, a0, ra
	add	t1, t1, a2
	slli	a1, a5, 2
	li	a2, 127
	sub	a4, a2, s11
	mul	a2, s10, t1
	slli	a2, a2, 2
	add	a2, a2, a1
	slli	a1, s10, 3
	add	a2, t0, a2
	csrr	a3, tmask
	srli	a4, a4, 3
	andi	a4, a4, -2
	add	a4, t1, a4
	addi	a4, a4, 2
	slt	a5, a5, s10
	j	.LBB0_80
.LBB0_79:                               # %join_stub225
                                        #   in Loop: Header=BB0_80 Depth=1
	vx_join	a6
	addi	a0, a0, 64
	add	a2, a2, a1
	addi	t1, t1, 2
	xor	a6, t1, a4
	seqz	a6, a6
	vx_pred_n	a6, a3
	bnez	a6, .LBB0_82
.LBB0_80:                               # =>This Inner Loop Header: Depth=1
	slt	a6, t1, s9
	and	a7, a5, a6
	vx_split_n	a6, a7
	beqz	a7, .LBB0_79
# %bb.81:                               #   in Loop: Header=BB0_80 Depth=1
	flw	fa5, 0(a0)
	fsw	fa5, 0(a2)
	j	.LBB0_79
.LBB0_82:
	lw	ra, 364(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 368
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
