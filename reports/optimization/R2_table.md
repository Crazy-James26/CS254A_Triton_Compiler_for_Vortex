| Case | Implementation | Tuning | Status | Cycles | Local bytes | LSU | DXA |
| --- | --- | --- | --- | ---: | ---: | ---: | ---: |
| gemm_64 | triton_t2 | {"gemm_bk": 16, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 131058 | 1280 | 23936 | 256 |
| gemm_256 | triton_t2 | {"gemm_bk": 16, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 6147434 | 1280 | 1144832 | 16384 |
| gemm_rect_masked | triton_t2 | {"gemm_bk": 16, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 57955 | 1280 | 9884 | 84 |
| gemm_64 | triton_t2 | {"gemm_bk": 32, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 111474 | 2048 | 21376 | 128 |
| gemm_256 | triton_t2 | {"gemm_bk": 32, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 4821196 | 2048 | 894976 | 8192 |
| gemm_rect_masked | triton_t2 | {"gemm_bk": 32, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 51636 | 2048 | 9632 | 42 |
| gemm_64 | triton_t2 | {"gemm_bk": 64, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 100803 | 3584 | 17920 | 64 |
| gemm_256 | triton_t2 | {"gemm_bk": 64, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 4146457 | 3584 | 686080 | 4096 |
| gemm_rect_masked | triton_t2 | {"gemm_bk": 64, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 65260 | 3584 | 11144 | 42 |
| gemm_64 | triton_t2 | {"gemm_bk": 128, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 160241 | 6656 | 16064 | 64 |
| gemm_256 | triton_t2 | {"gemm_bk": 128, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 4304412 | 6656 | 423936 | 2048 |
| gemm_rect_masked | triton_t2 | {"gemm_bk": 128, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 106546 | 6656 | 10080 | 42 |
| gemm_64 | triton_t2 | {"gemm_bk": 256, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 390790 | 12800 | 24256 | 64 |
| gemm_256 | triton_t2 | {"gemm_bk": 256, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 6424217 | 12800 | 388096 | 1024 |
| gemm_rect_masked | triton_t2 | {"gemm_bk": 256, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 256373 | 12800 | 15456 | 42 |
| gemm_64 | triton_t1 | {"gemm_bk": 64, "pack_dot_b": true, "reuse_local_buffers": true} | PASS | 520184 | 3584 | 53120 | 0 |
| gemm_256 | triton_t1 | {"gemm_bk": 64, "pack_dot_b": true, "reuse_local_buffers": true} | PASS | 29328016 | 3584 | 3043328 | 0 |
| gemm_1024 | native_wgmma_dxa | {"gemm_bk": 16, "pack_dot_b": false, "reuse_local_buffers": false} | FAIL | — | — | — | — |
| gemm_1024 | triton_t2 | {"gemm_bk": 64, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 232457396 | 3584 | 36536320 | 262144 |
| gemm_1024 | native_wgmma_dxa | {"gemm_bk": 16, "pack_dot_b": false, "reuse_local_buffers": false} | PASS | 354166373 | — | — | — |
| gemm_256 | triton_t1 | {"attention_bn": 8, "attention_bo": 0, "attention_layout": "legacy", "direct_b_views": false, "gemm_bk": 64, "pack_dot_b": true, "relax_readonly_sync": false, "reuse_local_buffers": true, "wgmma_nrc": 8} | PASS | 29328016 | 3584 | 3043328 | 0 |
| gemm_1024 | triton_t1 | {"gemm_bk": 64, "pack_dot_b": true, "reuse_local_buffers": true} | CANCELLED | — | 3584 | — | — |
| gemm_1024 | triton_t1 | {"gemm_bk": 64, "pack_dot_b": true, "reuse_local_buffers": true} | PREEMPTED | — | 3584 | — | — |
| gemm_256 | triton_t1 | {"attention_bn": 8, "attention_bo": 0, "attention_layout": "legacy", "direct_b_views": false, "gemm_bk": 64, "pack_dot_b": true, "relax_readonly_sync": false, "reuse_local_buffers": true, "wgmma_nrc": 8} | PASS | 29328016 | 3584 | 3043328 | 0 |
| gemm_1024 | triton_t1 | {} | CANCELLED | — | 3584 | — | — |
| gemm_1024 | triton_t1 | {} | PREEMPTED | — | 3584 | — | — |
| gemm_1024 | triton_t1 | {"attention_bn": 8, "attention_bo": 0, "attention_layout": "legacy", "direct_b_views": false, "gemm_bk": 64, "pack_dot_b": true, "relax_readonly_sync": false, "reuse_local_buffers": true, "wgmma_nrc": 8} | PASS | 1839374799 | 3584 | 189071360 | 0 |
