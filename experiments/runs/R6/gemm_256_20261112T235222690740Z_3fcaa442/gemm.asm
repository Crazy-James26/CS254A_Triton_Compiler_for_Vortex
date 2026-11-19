	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"
	.file	"kernel.cpp"
	.section	.text.gemm,"axR",@progbits
	.globl	gemm                            # -- Begin function gemm
	.p2align	2
	.type	gemm,@function
gemm:                                   # @gemm
# %bb.0:
	addi	sp, sp, -336
	sw	ra, 332(sp)                     # 4-byte Folded Spill
	sw	a0, 288(sp)
	lw	a3, 0(a0)
	lw	t4, 8(a0)
	lw	t2, 16(a0)
	lw	a2, 24(a0)
	lw	s6, 28(a0)
	lw	a6, 32(a0)
	sw	a3, 284(sp)
	sw	t4, 280(sp)
	sw	t2, 276(sp)
	sw	a2, 272(sp)
	sw	s6, 268(sp)
	sw	a6, 264(sp)
	#APP
	csrr	a0, 3286
	#NO_APP
	sw	a0, 260(sp)
	#APP
	csrr	a4, 3287
	#NO_APP
	sw	a4, 256(sp)
	#APP
	csrr	s7, 3283
	#NO_APP
	#APP
	csrr	t0, 3295
	#NO_APP
	li	a5, 127
	slli	s11, s7, 2
	sub	a7, a5, s7
	add	a5, t0, s11
	srli	a7, a7, 4
	sw	t0, 148(sp)                     # 4-byte Folded Spill
	add	t0, s11, t0
	slli	a7, a7, 6
	add	a7, a7, t0
	addi	a7, a7, 64
	csrr	t0, tmask
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	sw	zero, 0(a5)
	addi	a5, a5, 64
	xor	t1, a5, a7
	seqz	t1, t1
	vx_pred_n	t1, t0
	beqz	t1, .LBB0_1
# %bb.2:
	#APP
	csrr	t1, 3280
	#NO_APP
	#APP
	csrr	a7, 3282
	#NO_APP
	addi	s9, a6, 63
	sw	a7, 232(sp)                     # 4-byte Folded Spill
	#APP
	.insn r 11, 4, 0, zero, t1, a7
	#NO_APP
	li	a7, 63
	slli	t3, a4, 3
	andi	s0, s7, 7
	srli	t0, s7, 3
	bge	a7, s9, .LBB0_25
# %bb.3:
	sw	t1, 228(sp)                     # 4-byte Folded Spill
	sw	t2, 20(sp)                      # 4-byte Folded Spill
	sw	zero, 208(sp)                   # 4-byte Folded Spill
	srai	a7, s9, 31
	slli	s10, a0, 4
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	addi	a0, a0, 2047
	slli	t1, s7, 5
	slli	a1, s7, 7
	or	ra, s0, t3
	srli	t6, s0, 1
	addi	t3, s7, 48
	mv	a5, t4
	srli	t4, s7, 6
	addi	t5, s7, 32
	addi	s2, s7, 16
	slli	s0, s0, 1
	slli	a4, a4, 4
	mul	s3, s6, t0
	srli	a7, a7, 26
	addi	s1, a0, 513
	andi	t1, t1, 384
	sw	t1, 248(sp)                     # 4-byte Folded Spill
	andi	a1, a1, 1536
	sw	a1, 252(sp)                     # 4-byte Folded Spill
	addi	s4, a0, 641
	sw	s4, 136(sp)                     # 4-byte Folded Spill
	srli	s4, t3, 6
	add	t4, t4, s10
	srli	a1, t5, 6
	srli	s5, s2, 6
	srli	s8, t3, 3
	srli	t2, t5, 3
	srli	t1, s2, 3
	slli	s3, s3, 1
	add	a7, s9, a7
	sw	a7, 244(sp)                     # 4-byte Folded Spill
	add	s9, s4, s10
	add	a1, a1, s10
	sw	t4, 132(sp)                     # 4-byte Folded Spill
	mul	a7, a6, t4
	sw	s10, 12(sp)                     # 4-byte Folded Spill
	add	s5, s5, s10
	mul	t3, s6, s8
	mul	t4, s6, t2
	mul	t5, s6, t1
	add	s3, s3, a4
	mul	s2, a6, s9
	sw	a1, 112(sp)                     # 4-byte Folded Spill
	mul	s4, a6, a1
	slli	a7, a7, 1
	slli	t3, t3, 1
	slli	t4, t4, 1
	slli	t5, t5, 1
	add	t3, t3, a4
	add	t4, t4, a4
	add	a4, t5, a4
	sw	s5, 108(sp)                     # 4-byte Folded Spill
	mul	t5, a6, s5
	slli	s2, s2, 1
	slli	s4, s4, 1
	add	s5, a3, a7
	slli	t5, t5, 1
	add	s2, s2, a3
	add	s4, s4, a3
	add	t5, t5, a3
	addi	a1, a0, 769
	sw	a1, 104(sp)                     # 4-byte Folded Spill
	add	s3, a5, s3
	sw	s3, 224(sp)                     # 4-byte Folded Spill
	add	t3, a5, t3
	sw	t3, 220(sp)                     # 4-byte Folded Spill
	add	t4, a5, t4
	sw	t4, 216(sp)                     # 4-byte Folded Spill
	add	a4, a5, a4
	sw	a4, 212(sp)                     # 4-byte Folded Spill
	lw	a4, 208(sp)                     # 4-byte Folded Reload
	addi	a1, a0, 897
	sw	a1, 100(sp)                     # 4-byte Folded Spill
	addi	a1, a0, 1025
	sw	a1, 96(sp)                      # 4-byte Folded Spill
	addi	a1, a0, 1153
	sw	a1, 92(sp)                      # 4-byte Folded Spill
	addi	a1, a0, 1281
	sw	a1, 88(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 1409
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	li	a0, 1023
	sub	a0, a0, s7
	li	a1, 511
	sub	a1, a1, s7
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	lw	a7, 248(sp)                     # 4-byte Folded Reload
	add	a7, a3, a7
	sw	a7, 80(sp)                      # 4-byte Folded Spill
	addi	a7, a3, 512
	sw	a7, 76(sp)                      # 4-byte Folded Spill
	lw	a3, 252(sp)                     # 4-byte Folded Reload
	add	a7, a7, a3
	srli	a0, a0, 6
	srli	a1, a1, 6
	lw	a5, 244(sp)                     # 4-byte Folded Reload
	srai	a5, a5, 6
	sw	a5, 68(sp)                      # 4-byte Folded Spill
	sw	s9, 116(sp)                     # 4-byte Folded Spill
	add	a0, s9, a0
	slli	a1, a1, 8
	addi	a0, a0, 1
	sw	a0, 236(sp)                     # 4-byte Folded Spill
	add	a1, a1, s11
	addi	a0, a1, 448
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	addi	a5, s2, 96
	addi	a1, s4, 64
	addi	t3, t5, 32
	andi	a0, s7, 12
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	addi	a0, t0, 2
	slli	s10, s7, 1
	slli	s9, a6, 1
	sw	s11, 16(sp)                     # 4-byte Folded Spill
	addi	a3, s11, 192
	sw	a3, 56(sp)                      # 4-byte Folded Spill
	slli	a3, s6, 7
	sw	a3, 52(sp)                      # 4-byte Folded Spill
	addi	a3, a7, 16
	sw	a3, 48(sp)                      # 4-byte Folded Spill
	addi	a3, a7, 32
	sw	a3, 44(sp)                      # 4-byte Folded Spill
	addi	a3, a7, 48
	sw	a3, 40(sp)                      # 4-byte Folded Spill
	addi	a3, a7, 64
	sw	a3, 36(sp)                      # 4-byte Folded Spill
	addi	a3, a7, 80
	sw	a3, 32(sp)                      # 4-byte Folded Spill
	addi	a3, a7, 96
	sw	a3, 28(sp)                      # 4-byte Folded Spill
	sw	a7, 72(sp)                      # 4-byte Folded Spill
	addi	a3, a7, 112
	sw	a3, 24(sp)                      # 4-byte Folded Spill
	slli	a3, s6, 4
	sw	t0, 252(sp)                     # 4-byte Folded Spill
	sw	t1, 120(sp)                     # 4-byte Folded Spill
	sw	t1, 248(sp)                     # 4-byte Folded Spill
	sw	t2, 124(sp)                     # 4-byte Folded Spill
	sw	t2, 244(sp)                     # 4-byte Folded Spill
	sw	s8, 128(sp)                     # 4-byte Folded Spill
	sw	s8, 240(sp)                     # 4-byte Folded Spill
	mv	s8, a1
	sw	s6, 204(sp)                     # 4-byte Folded Spill
	sw	s7, 144(sp)                     # 4-byte Folded Spill
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	j	.LBB0_5
.LBB0_4:                                #   in Loop: Header=BB0_5 Depth=1
	lw	a1, 228(sp)                     # 4-byte Folded Reload
	lw	a4, 232(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, a4
	#NO_APP
	#APP
	csrr	a1, tid
	#NO_APP
	srli	t5, a1, 1
	andi	t2, a1, 1
	sw	a1, 184(sp)                     # 4-byte Folded Spill
	slli	a1, a1, 2
	lw	t1, 60(sp)                      # 4-byte Folded Reload
	add	t1, t5, t1
	addi	a4, t2, 2
	addi	a7, t2, 4
	addi	t4, t2, 6
	andi	s11, a1, 4
	slli	t5, t5, 7
	sw	t5, 176(sp)                     # 4-byte Folded Spill
	slli	t1, t1, 3
	or	t3, t5, s11
	lw	s8, 72(sp)                      # 4-byte Folded Reload
	add	a1, s8, s11
	sw	a1, 172(sp)                     # 4-byte Folded Spill
	lw	a5, 48(sp)                      # 4-byte Folded Reload
	add	a1, a5, s11
	sw	a1, 168(sp)                     # 4-byte Folded Spill
	lw	t5, 44(sp)                      # 4-byte Folded Reload
	add	a1, t5, s11
	sw	a1, 164(sp)                     # 4-byte Folded Spill
	mv	s6, t2
	sw	t2, 180(sp)                     # 4-byte Folded Spill
	or	t2, t1, t2
	addi	s4, t1, 16
	or	s5, t1, a4
	slli	t2, t2, 2
	lw	s7, 148(sp)                     # 4-byte Folded Reload
	add	t2, s7, t2
	flw	ft0, 0(t2)
	or	s2, t1, a7
	or	t1, t1, t4
	or	s3, s4, a4
	or	a4, s4, a7
	or	a1, s4, t4
	sw	a1, 152(sp)                     # 4-byte Folded Spill
	or	a7, s4, s6
	slli	a7, a7, 2
	add	a7, s7, a7
	flw	ft1, 0(a7)
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	add	a1, s4, s11
	sw	a1, 156(sp)                     # 4-byte Folded Spill
	slli	s5, s5, 2
	add	s5, s7, s5
	flw	ft2, 0(s5)
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	add	a1, s5, s11
	sw	a1, 160(sp)                     # 4-byte Folded Spill
	lw	t2, 176(sp)                     # 4-byte Folded Reload
	lw	s6, 172(sp)                     # 4-byte Folded Reload
	add	s6, s6, t2
	slli	s3, s3, 2
	add	s3, s7, s3
	flw	ft3, 0(s3)
	addi	s3, t3, 8
	slli	s2, s2, 2
	add	s2, s7, s2
	flw	ft4, 0(s2)
	addi	t4, t3, 256
	addi	a7, t3, 264
	slli	t1, t1, 2
	slli	t3, a4, 2
	add	t3, s7, t3
	flw	ft5, 0(t3)
	add	a1, s8, s3
	add	t1, s7, t1
	flw	ft6, 0(t1)
	add	t1, s8, t4
	lw	a4, 152(sp)                     # 4-byte Folded Reload
	slli	a4, a4, 2
	add	a4, s7, a4
	flw	ft7, 0(a4)
	#APP
	csrr	s7, ng
	#NO_APP
	flw	fs8, 0(s6)
	lw	s6, 204(sp)                     # 4-byte Folded Reload
	add	a4, s8, a7
	flw	fs9, 0(a1)
	flw	fs10, 0(t1)
	flw	fs11, 0(a4)
	lw	a4, 168(sp)                     # 4-byte Folded Reload
	add	a4, a4, t2
	mv	t3, t2
	add	t1, a5, s3
	sub	a1, s1, s7
	add	t2, a5, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, a5, a7
	flw	fs9, 0(t1)
	flw	fs10, 0(t2)
	flw	fs11, 0(a1)
	lw	a4, 164(sp)                     # 4-byte Folded Reload
	add	a4, a4, t3
	add	t1, t5, s3
	lw	a1, 136(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s7
	add	t2, t5, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, t5, a7
	flw	fs9, 0(t1)
	flw	fs10, 0(t2)
	flw	fs11, 0(a1)
	lw	a4, 156(sp)                     # 4-byte Folded Reload
	add	a4, a4, t3
	add	t1, s4, s3
	lw	a1, 104(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s7
	add	t2, s4, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, s4, a7
	flw	fs9, 0(t1)
	flw	fs10, 0(t2)
	flw	fs11, 0(a1)
	lw	a4, 160(sp)                     # 4-byte Folded Reload
	add	a4, a4, t3
	add	t1, s5, s3
	lw	a1, 100(sp)                     # 4-byte Folded Reload
	sub	a1, a1, s7
	add	t2, s5, t4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, s5, a7
	flw	fs9, 0(t1)
	flw	fs10, 0(t2)
	flw	fs11, 0(a1)
	lw	a5, 32(sp)                      # 4-byte Folded Reload
	add	a1, a5, s11
	add	a4, a1, t3
	lw	a1, 96(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s7
	add	t1, a5, s3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, a5, t4
	flw	fs9, 0(t1)
	add	a4, a5, a7
	flw	fs10, 0(a1)
	flw	fs11, 0(a4)
	lw	a5, 28(sp)                      # 4-byte Folded Reload
	add	a4, a5, s11
	lw	a1, 92(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s7
	add	a4, a4, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(a4)
	add	a1, a5, s3
	flw	fs9, 0(a1)
	add	a1, a5, t4
	flw	fs10, 0(a1)
	add	a1, a5, a7
	flw	fs11, 0(a1)
	lw	a4, 24(sp)                      # 4-byte Folded Reload
	add	s11, a4, s11
	lw	a1, 88(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s7
	add	t5, s11, t3
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	flw	fs8, 0(t5)
	add	s3, a4, s3
	flw	fs9, 0(s3)
	add	a5, a4, t4
	flw	fs10, 0(a5)
	add	a7, a4, a7
	flw	fs11, 0(a7)
	lw	a1, 184(sp)                     # 4-byte Folded Reload
	slli	a1, a1, 4
	andi	a1, a1, -32
	lw	a4, 180(sp)                     # 4-byte Folded Reload
	slli	a4, a4, 2
	lw	a5, 80(sp)                      # 4-byte Folded Reload
	add	a5, a5, a1
	lw	a1, 84(sp)                      # 4-byte Folded Reload
	sub	a1, a1, s7
	add	a4, a5, a4
	#APP
	.insn r 11, 1, 2, zero, sp, zero
	#NO_APP
	fsw	ft0, 0(a4)
	fsw	ft2, 8(a4)
	fsw	ft4, 16(a4)
	fsw	ft6, 24(a4)
	fsw	ft1, 64(a4)
	fsw	ft3, 72(a4)
	fsw	ft5, 80(a4)
	fsw	ft7, 88(a4)
	lw	a4, 208(sp)                     # 4-byte Folded Reload
	addi	a4, a4, 1
	lw	a5, 196(sp)                     # 4-byte Folded Reload
	addi	a5, a5, 128
	lw	s8, 192(sp)                     # 4-byte Folded Reload
	addi	s8, s8, 128
	lw	s5, 200(sp)                     # 4-byte Folded Reload
	addi	s5, s5, 128
	lw	t3, 188(sp)                     # 4-byte Folded Reload
	addi	t3, t3, 128
	lw	a1, 220(sp)                     # 4-byte Folded Reload
	lw	a7, 52(sp)                      # 4-byte Folded Reload
	add	a1, a1, a7
	sw	a1, 220(sp)                     # 4-byte Folded Spill
	lw	a1, 240(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 64
	sw	a1, 240(sp)                     # 4-byte Folded Spill
	lw	a1, 216(sp)                     # 4-byte Folded Reload
	add	a1, a1, a7
	sw	a1, 216(sp)                     # 4-byte Folded Spill
	lw	a1, 244(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 64
	sw	a1, 244(sp)                     # 4-byte Folded Spill
	lw	a1, 228(sp)                     # 4-byte Folded Reload
	lw	t1, 232(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a1, t1
	#NO_APP
	lw	a1, 212(sp)                     # 4-byte Folded Reload
	add	a1, a1, a7
	sw	a1, 212(sp)                     # 4-byte Folded Spill
	lw	a1, 248(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 64
	sw	a1, 248(sp)                     # 4-byte Folded Spill
	lw	a1, 224(sp)                     # 4-byte Folded Reload
	add	a1, a1, a7
	sw	a1, 224(sp)                     # 4-byte Folded Spill
	lw	a1, 252(sp)                     # 4-byte Folded Reload
	addi	a1, a1, 64
	sw	a1, 252(sp)                     # 4-byte Folded Spill
	lw	s7, 144(sp)                     # 4-byte Folded Reload
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	beq	a4, a1, .LBB0_26
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_17 Depth 2
	sw	a4, 208(sp)                     # 4-byte Folded Spill
	slli	a4, a4, 6
	csrr	a1, tmask
	mv	s4, a5
	or	a5, a4, s7
	addi	a4, a5, 16
	addi	t1, a5, 32
	addi	t2, a5, 48
	slt	a7, a4, a6
	slt	t5, t1, a6
	slt	s3, t2, a6
	lw	s7, 76(sp)                      # 4-byte Folded Reload
	lw	s11, 108(sp)                    # 4-byte Folded Reload
	sw	t3, 188(sp)                     # 4-byte Folded Spill
	sw	s5, 200(sp)                     # 4-byte Folded Spill
	mv	s2, s5
	lw	t4, 112(sp)                     # 4-byte Folded Reload
	sw	s8, 192(sp)                     # 4-byte Folded Spill
	mv	t1, s8
	lw	ra, 132(sp)                     # 4-byte Folded Reload
	lw	s8, 116(sp)                     # 4-byte Folded Reload
	sw	s4, 196(sp)                     # 4-byte Folded Spill
	mv	a4, s4
	j	.LBB0_7
.LBB0_6:                                # %join_stub122
                                        #   in Loop: Header=BB0_7 Depth=2
	vx_join	s6
	sh	s5, 96(t2)
	add	a4, a4, s9
	addi	s8, s8, 1
	addi	ra, ra, 1
	add	t1, t1, s9
	addi	t4, t4, 1
	add	s2, s2, s9
	add	t3, t3, s9
	addi	s11, s11, 1
	addi	s7, s7, 128
	lw	t2, 236(sp)                     # 4-byte Folded Reload
	xor	t2, s8, t2
	seqz	t2, t2
	vx_pred_n	t2, a1
	bnez	t2, .LBB0_15
.LBB0_7:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	s6, 0
	slt	t2, a5, a6
	slt	s5, ra, a2
	and	s5, t2, s5
	vx_split_n	t2, s5
	beqz	s5, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=2
	add	s5, s2, s10
	lh	s6, 0(s5)
.LBB0_9:                                # %join_stub125
                                        #   in Loop: Header=BB0_7 Depth=2
	vx_join	t2
	li	s5, 0
	add	t2, s7, s10
	slt	s4, s11, a2
	sh	s6, 0(t2)
	and	s4, a7, s4
	vx_split_n	s6, s4
	beqz	s4, .LBB0_11
# %bb.10:                               #   in Loop: Header=BB0_7 Depth=2
	add	s4, t3, s10
	lh	s5, 0(s4)
.LBB0_11:                               # %join_stub124
                                        #   in Loop: Header=BB0_7 Depth=2
	vx_join	s6
	li	s6, 0
	sh	s5, 32(t2)
	slt	s4, t4, a2
	and	s4, t5, s4
	vx_split_n	s5, s4
	beqz	s4, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_7 Depth=2
	add	s4, t1, s10
	lh	s6, 0(s4)
.LBB0_13:                               # %join_stub123
                                        #   in Loop: Header=BB0_7 Depth=2
	vx_join	s5
	li	s5, 0
	sh	s6, 64(t2)
	slt	s4, s8, a2
	and	s4, s3, s4
	vx_split_n	s6, s4
	beqz	s4, .LBB0_6
# %bb.14:                               #   in Loop: Header=BB0_7 Depth=2
	add	s4, a4, s10
	lh	s5, 0(s4)
	j	.LBB0_6
.LBB0_15:                               #   in Loop: Header=BB0_5 Depth=1
	li	a1, 0
	lw	a4, 232(sp)                     # 4-byte Folded Reload
	lw	a5, 228(sp)                     # 4-byte Folded Reload
	#APP
	.insn r 11, 4, 0, zero, a5, a4
	#NO_APP
	csrr	a5, tmask
	lw	a7, 224(sp)                     # 4-byte Folded Reload
	lw	t5, 212(sp)                     # 4-byte Folded Reload
	lw	s3, 216(sp)                     # 4-byte Folded Reload
	lw	s7, 220(sp)                     # 4-byte Folded Reload
	lw	s11, 56(sp)                     # 4-byte Folded Reload
	lw	s6, 204(sp)                     # 4-byte Folded Reload
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s2, 128(sp)                     # 4-byte Folded Reload
	lw	s4, 124(sp)                     # 4-byte Folded Reload
	lw	s5, 120(sp)                     # 4-byte Folded Reload
	lw	s8, 64(sp)                      # 4-byte Folded Reload
	j	.LBB0_17
.LBB0_16:                               # %join_stub118
                                        #   in Loop: Header=BB0_17 Depth=2
	add	t2, s2, a1
	vx_join	a4
	andi	a4, t2, 60
	andi	t2, s11, 4
	addi	s11, s11, 256
	addi	a1, a1, 8
	add	s7, s7, a3
	add	s3, s3, a3
	add	t5, t5, a3
	add	a7, a7, a3
	or	a4, a4, t6
	or	t2, t2, a0
	slli	a4, a4, 3
	or	a4, a4, t2
	xor	t2, s11, s8
	seqz	t2, t2
	slli	a4, a4, 1
	add	a4, s1, a4
	sh	t1, 0(a4)
	vx_pred_n	t2, a5
	bnez	t2, .LBB0_4
.LBB0_17:                               #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	t2, 0
	slt	a4, ra, s6
	lw	t1, 252(sp)                     # 4-byte Folded Reload
	add	t1, t1, a1
	slt	t1, t1, a6
	and	t3, a4, t1
	vx_split_n	t1, t3
	beqz	t3, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=2
	add	t2, a7, s0
	lh	t2, 0(t2)
.LBB0_19:                               # %join_stub121
                                        #   in Loop: Header=BB0_17 Depth=2
	add	t3, t0, a1
	vx_join	t1
	li	t1, 0
	andi	t3, t3, 60
	addi	t4, s11, -192
	or	t3, t3, t6
	andi	t4, t4, 4
	slli	t3, t3, 3
	or	t4, t4, t0
	or	t3, t3, t4
	slli	t3, t3, 1
	add	t3, s1, t3
	sh	t2, 0(t3)
	lw	t2, 248(sp)                     # 4-byte Folded Reload
	add	t2, t2, a1
	slt	t2, t2, a6
	and	t3, a4, t2
	vx_split_n	t2, t3
	beqz	t3, .LBB0_21
# %bb.20:                               #   in Loop: Header=BB0_17 Depth=2
	add	t1, t5, s0
	lh	t1, 0(t1)
.LBB0_21:                               # %join_stub120
                                        #   in Loop: Header=BB0_17 Depth=2
	add	t3, s5, a1
	vx_join	t2
	li	t2, 0
	andi	t3, t3, 60
	addi	t4, s11, -128
	or	t3, t3, t6
	andi	t4, t4, 4
	slli	t3, t3, 3
	or	t4, t4, a0
	or	t3, t3, t4
	slli	t3, t3, 1
	add	t3, s1, t3
	sh	t1, 0(t3)
	lw	t1, 244(sp)                     # 4-byte Folded Reload
	add	t1, t1, a1
	slt	t1, t1, a6
	and	t3, a4, t1
	vx_split_n	t1, t3
	beqz	t3, .LBB0_23
# %bb.22:                               #   in Loop: Header=BB0_17 Depth=2
	add	t2, s3, s0
	lh	t2, 0(t2)
.LBB0_23:                               # %join_stub119
                                        #   in Loop: Header=BB0_17 Depth=2
	add	t3, s4, a1
	vx_join	t1
	li	t1, 0
	andi	t3, t3, 60
	lw	t4, 240(sp)                     # 4-byte Folded Reload
	add	t4, t4, a1
	slt	t4, t4, a6
	and	t4, a4, t4
	addi	a4, s11, -64
	or	t3, t3, t6
	andi	a4, a4, 4
	slli	t3, t3, 3
	or	a4, a4, t0
	or	a4, t3, a4
	slli	a4, a4, 1
	add	a4, s1, a4
	sh	t2, 0(a4)
	vx_split_n	a4, t4
	beqz	t4, .LBB0_16
# %bb.24:                               #   in Loop: Header=BB0_17 Depth=2
	add	t1, s7, s0
	lh	t1, 0(t1)
	j	.LBB0_16
.LBB0_25:
	slli	a1, a0, 4
	or	ra, t3, s0
	j	.LBB0_27
.LBB0_26:                               # %.loopexit.loopexit
	lw	t2, 20(sp)                      # 4-byte Folded Reload
	lw	s11, 16(sp)                     # 4-byte Folded Reload
	lw	a1, 12(sp)                      # 4-byte Folded Reload
.LBB0_27:                               # %.loopexit
	lw	a0, 148(sp)                     # 4-byte Folded Reload
	add	a0, a0, s11
	add	t0, t0, a1
	slli	a1, ra, 2
	li	a3, 127
	sub	a5, a3, s7
	mul	a3, s6, t0
	slli	a3, a3, 2
	add	a3, a3, a1
	slli	a1, s6, 3
	add	a3, t2, a3
	csrr	a4, tmask
	srli	a5, a5, 3
	andi	a5, a5, -2
	add	a5, t0, a5
	addi	a5, a5, 2
	slt	a6, ra, s6
	j	.LBB0_29
.LBB0_28:                               # %join_stub
                                        #   in Loop: Header=BB0_29 Depth=1
	vx_join	a7
	addi	a0, a0, 64
	add	a3, a3, a1
	addi	t0, t0, 2
	xor	a7, t0, a5
	seqz	a7, a7
	vx_pred_n	a7, a4
	bnez	a7, .LBB0_31
.LBB0_29:                               # =>This Inner Loop Header: Depth=1
	slt	a7, t0, a2
	and	t1, a6, a7
	vx_split_n	a7, t1
	beqz	t1, .LBB0_28
# %bb.30:                               #   in Loop: Header=BB0_29 Depth=1
	flw	fa5, 0(a0)
	fsw	fa5, 0(a3)
	j	.LBB0_28
.LBB0_31:
	lw	ra, 332(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 336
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
