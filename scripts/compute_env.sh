# Source inside an allocation. Node-local scratch is never assumed to be shared.
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/host_env.sh"
case "$(hostname -s)" in
  c00)
    python=/scratch/jameszhang23/Triton_2_Vortex_Compiler/frontend-643911/venv/bin/python
    export TRITON_VORTEX_BUILD=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899/build32_tensor_dxa ;;
  c02|c03|c04)
    python=/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/venv/bin/python
    export TRITON_VORTEX_BUILD=/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/build ;;
  *) echo 'Prepare and register this node before execution'; exit 1 ;;
esac
export TRITON_VORTEX=1 PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=${SLURM_CPUS_PER_TASK:-1}
export LD_LIBRARY_PATH="$TRITON_VORTEX_BUILD/sw/runtime:$LD_LIBRARY_PATH"
