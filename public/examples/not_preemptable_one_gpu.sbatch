#!/usr/bin/env bash
#SBATCH --job-name=not-preemptable-example
#SBATCH --partition=not_preemptable
#SBATCH --nodes=1
#SBATCH --gres=gpu:1
#SBATCH --comment=vram=20G             # waits for an L4, never borrows a larger GPU
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G
#SBATCH --time=24:00:00                # at most 24 h
#SBATCH --mail-user=discord
#SBATCH --mail-type=END,FAIL
#SBATCH --output=%x-%j.out
set -euo pipefail
# Activate your environment. Replace evaluate.py with your application.
srun python evaluate.py
