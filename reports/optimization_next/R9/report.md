# R9: full-output T3 and first-load K pipeline

Acceptance: True; matched pairs: 8/8.
Correctness: True. Target cycle ratio: 0.6888953179017254, required<=0.75.

| Case | Variant | Control cycles | Candidate cycles | Ratio | Local bytes | Status |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| gemm_128 | triton_t1 | 1395460 | 1395460 | 1.0 | 1536 | PASS |
| gemm_256 | triton_t1 | 10454988 | 10454988 | 1.0 | 1536 | PASS |
| gemm_256 | triton_t2 | 3924178 | 3924178 | 1.0 | 3584 | PASS |
| gemm_256 | triton_t3 | 4686938 | 4686938 | 1.0 | 6656 | PASS |
| attention_s128_d64 | triton_t2 | 9696308 | 9696308 | 1.0 | 15744 | PASS |
| attention_s128_d128 | triton_t2 | 14982325 | 14982325 | 1.0 | 16000 | PASS |
| attention_s128_d64 | triton_t3 | 10605516 | 10605516 | 1.0 | 11904 | PASS |
| attention_s128_d128 | triton_t3 | 22592029 | 15563543 | 0.6888953179017254 | 16000 | PASS |

Controls must reproduce frozen R8 binaries/cycles, inputs and hardware.
Target work is1179648 TCU uops and1152 DXA transfers with distinct K/V barriers,
full BO128 output and shared<=16384. Other work counts must remain identical.
No missing cycles or large-shape performance are inferred.
