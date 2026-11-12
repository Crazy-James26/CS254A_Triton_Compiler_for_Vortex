| Case | Implementation | Tuning | Status | Cycles | Local bytes | LSU | DXA |
| --- | --- | --- | --- | ---: | ---: | ---: | ---: |
| gemm_64 | triton_t1 | {"gemm_bk": 16, "pack_dot_b": false, "reuse_local_buffers": false} | PASS | 640643 | 2432 | 88832 | 0 |
| gemm_128 | triton_t1 | {"gemm_bk": 16, "pack_dot_b": false, "reuse_local_buffers": false} | PASS | 4923463 | 2432 | 683008 | 0 |
| gemm_256 | triton_t1 | {"gemm_bk": 16, "pack_dot_b": false, "reuse_local_buffers": false} | PASS | 38548415 | 2432 | 5353472 | 0 |
| gemm_rect_masked | triton_t1 | {"gemm_bk": 16, "pack_dot_b": false, "reuse_local_buffers": false} | PASS | 224234 | 2432 | 29470 | 0 |
| gemm_64 | triton_t1 | {"gemm_bk": 16, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 561442 | 1408 | 70528 | 0 |
| gemm_128 | triton_t1 | {"gemm_bk": 16, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 4260352 | 1408 | 538112 | 0 |
| gemm_256 | triton_t1 | {"gemm_bk": 16, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 33806091 | 1408 | 4200448 | 0 |
| gemm_rect_masked | triton_t1 | {"gemm_bk": 16, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 197999 | 1408 | 23338 | 0 |
| gemm_64 | triton_t1 | {"gemm_bk": 16, "pack_dot_b": true, "reuse_local_buffers": true} | PASS | 500747 | 1280 | 64128 | 0 |
| gemm_128 | triton_t1 | {"gemm_bk": 16, "pack_dot_b": true, "reuse_local_buffers": true} | PASS | 3823222 | 1280 | 485888 | 0 |
| gemm_256 | triton_t1 | {"gemm_bk": 16, "pack_dot_b": true, "reuse_local_buffers": true} | PASS | 30189413 | 1280 | 3778560 | 0 |
| gemm_rect_masked | triton_t1 | {"gemm_bk": 16, "pack_dot_b": true, "reuse_local_buffers": true} | PASS | 175188 | 1280 | 21322 | 0 |
