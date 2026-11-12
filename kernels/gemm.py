import triton
import triton.language as tl


@triton.jit
def gemm_one_k_tile(a, b, c, M, N, K, BM: tl.constexpr, BN: tl.constexpr, BK: tl.constexpr):
    rows = tl.program_id(0)*BM+tl.arange(0, BM)
    cols = tl.program_id(1)*BN+tl.arange(0, BN)
    inner = tl.arange(0, BK)
    av = tl.load(a+rows[:, None]*K+inner[None, :],
                 (rows[:, None] < M) & (inner[None, :] < K), other=0)
    bv = tl.load(b+inner[:, None]*N+cols[None, :],
                 (inner[:, None] < K) & (cols[None, :] < N), other=0)
    result = tl.dot(av, bv, input_precision='ieee')
    tl.store(c+rows[:, None]*N+cols[None, :], result,
             (rows[:, None] < M) & (cols[None, :] < N))
