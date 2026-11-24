#!/bin/bash
#SBATCH --job-name=mpich-arm
#SBATCH --partition=accel
#SBATCH --gpus=0
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --time=4:00:00
#SBATCH --output=mpich-arm-%j.out
set -euo pipefail
cd "$SLURM_SUBMIT_DIR"

SIF=ubuntu2404-rb.sif
if [ ! -f "$SIF" ]; then
  apptainer build "$SIF" arm.def
fi

export HOME="$SLURM_SUBMIT_DIR"
srun apptainer exec --bind "$PWD:$PWD" "$SIF" bash build-arm-inner.sh
