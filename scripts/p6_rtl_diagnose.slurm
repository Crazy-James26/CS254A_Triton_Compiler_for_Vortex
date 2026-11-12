#!/bin/bash
#SBATCH --job-name=triton-vortex-rtl-evidence
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --time=00:03:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P6/rtl-evidence-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
generated=/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/build_rtl/sw/runtime/librtlsim.so.obj_dir
destination="$project/experiments/runs/P6/rtl-failure-evidence"
mkdir -p "$destination"
cp "$generated/Vrtlsim_shim_VX_lmem_switch__pi34__DepSet_h6901553d__0.cpp" "$destination/"
cp "$generated/Vrtlsim_shim.mk" "$destination/"
sed -n '330,410p' "$generated/Vrtlsim_shim_VX_lmem_switch__pi34__DepSet_h6901553d__0.cpp"
