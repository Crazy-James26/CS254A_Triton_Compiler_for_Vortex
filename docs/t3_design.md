# DXA software pipeline: implementation constraints

The pipeline is a compiler transformation over a proven affine TTIR loop, not
a handwritten GEMM replacement. It requires DXA and an explicit two-stage option.
The first implementation will reject nested loops and global stores in a staged
loop: speculative next-iteration loads must not cross writes or opaque effects.

For each eligible load, reserve two disjoint local tiles. A uniform loop index
selects the current bank; next-iteration DXA writes the other bank. Pipelined
buffers stay reserved for the complete loop, including any pending transaction.

1. If the loop has iterations, register the number of DXA transactions and issue
   the first tiles to bank zero. Empty loops issue no transaction.
2. At each iteration, all CTA warps wait on the transaction barrier. Its phase
   must complete before any consumer reads the current bank.
3. The issuing warp registers and issues the next tiles to the alternate bank,
   guarded by the original upper bound. The other warps can compute the current
   tile while those transactions are pending.
4. Finish all current readers at a CTA barrier before advancing. This makes the
   old current bank available for the following prefetch.
5. The final iteration does not issue a prefetch, leaving no outstanding DMA.

Use barrier 1 for transaction completion and the existing CTA barrier 0 for
reader completion. The pinned public barrier API requires expect_tx before
issuing, and arrive_and_wait consumes the corresponding generation. A shared
transaction barrier counts all staged operands. Preserve descriptor layout,
zero padding, launch grid, tensor work and transfer count versus serial T2.

Validation must include one iteration, odd/even iteration counts, masked final
tiles, empty loops over nonempty buffers, and numerical comparison. Performance
must be measured at identical tile shapes. More local storage can reduce CTA
residency, so a two-stage version is not assumed to be faster.
