| Case | Implementation | Tuning | Status | Cycles | Local bytes | LSU | DXA |
| --- | --- | --- | --- | ---: | ---: | ---: | ---: |
| bounded_gemm | triton_t3 | {"enable_dxa": true, "enable_wgmma": true, "num_stages": 2, "reuse_local_buffers": true} | PASS | 3745 | 6656 | 156 | 0 |
| bounded_gemm | triton_t3 | {"enable_dxa": true, "enable_wgmma": true, "num_stages": 2, "reuse_local_buffers": true} | PASS | 10199 | 6656 | 775 | 4 |
| bounded_gemm | triton_t3 | {"enable_dxa": true, "enable_wgmma": true, "num_stages": 2, "reuse_local_buffers": true} | PASS | 3745 | 6656 | 156 | 0 |
| bounded_gemm | triton_t3 | {"enable_dxa": true, "enable_wgmma": true, "num_stages": 2, "reuse_local_buffers": true} | PASS | 7630 | 6656 | 511 | 2 |
| bounded_gemm | triton_t3 | {"enable_dxa": true, "enable_wgmma": true, "num_stages": 2, "reuse_local_buffers": true} | PASS | 40378 | 6656 | 5212 | 32 |
| bounded_gemm | triton_t3 | {"enable_dxa": true, "enable_wgmma": true, "num_stages": 2, "reuse_local_buffers": true} | PASS | 32238 | 6656 | 4156 | 24 |
| bounded_gemm | triton_t3 | {"enable_dxa": true, "enable_wgmma": true, "num_stages": 2, "reuse_local_buffers": true} | PASS | 169707 | 6656 | 21357 | 126 |
| gemm_64 | triton_t3 | {"gemm_bk": 32, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 112606 | 3584 | 20896 | 128 |
| gemm_64 | triton_t3 | {"gemm_bk": 64, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 117971 | 6656 | 15136 | 64 |
| gemm_64 | triton_t3 | {"gemm_bk": 128, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 264877 | 12800 | 16544 | 64 |
| gemm_256 | triton_t3 | {"gemm_bk": 128, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 6625519 | 12800 | 436736 | 2048 |
| gemm_rect_masked | triton_t3 | {"gemm_bk": 128, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 171873 | 12800 | 10395 | 42 |
| gemm_256 | triton_t3 | {"gemm_bk": 64, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 4954213 | 6656 | 629248 | 4096 |
| gemm_rect_masked | triton_t3 | {"gemm_bk": 64, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 78962 | 6656 | 9471 | 42 |
| gemm_256 | triton_t3 | {"gemm_bk": 32, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 5126171 | 3584 | 973312 | 8192 |
| gemm_rect_masked | triton_t3 | {"gemm_bk": 32, "pack_dot_b": false, "reuse_local_buffers": true} | PASS | 53711 | 3584 | 8883 | 42 |
