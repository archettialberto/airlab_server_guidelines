#!/usr/bin/env bash
#SBATCH --job-name=preemptable-example
#SBATCH --partition=preemptable        # the default queue: this line is optional
#SBATCH --nodes=1
#SBATCH --gres=gpu:1
#SBATCH --comment=vram=10G             # peak VRAM per GPU: L4, may borrow a larger GPU
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G                      # host RAM, not VRAM
#SBATCH --time=12:00:00
#SBATCH --requeue
#SBATCH --mail-user=discord
#SBATCH --mail-type=REQUEUE,FAIL
#SBATCH --output=%x-%j.out
set -euo pipefail
# Activate your environment. Replace train.py with your application.
# After 3 h of run time this job can be preempted, and it then restarts from
# the first line: save checkpoints and resume from the latest one.
srun python train.py
