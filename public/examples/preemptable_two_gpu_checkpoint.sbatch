#!/usr/bin/env bash
#SBATCH --job-name=big-run
#SBATCH --partition=preemptable
#SBATCH --nodes=1
#SBATCH --gres=gpu:2
#SBATCH --comment=vram=40G             # per GPU: RTX A6000, may borrow RTX PRO 6000
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=3-00:00:00
#SBATCH --requeue
#SBATCH --mail-user=discord
#SBATCH --mail-type=REQUEUE,FAIL,END
#SBATCH --output=%x-%j.out
set -euo pipefail
# Activate your environment. Replace train.py with your application.

CKPT_DIR=$HOME/checkpoints/$SLURM_JOB_NAME
mkdir -p "$CKPT_DIR"
echo "Start #${SLURM_RESTART_COUNT:-0} on $(hostname)"   # > 0 after a requeue

# train.py must save checkpoints to CKPT_DIR regularly and on SIGTERM (sent ~7 min
# before a preemption kill) and, on every start, resume from the latest complete one.
trap 'echo "SIGTERM received at $(date), waiting for the program to save"' TERM
srun python train.py --ckpt-dir "$CKPT_DIR" &
pid=$!
while kill -0 "$pid" 2>/dev/null; do wait "$pid" || true; done   # keep waiting after SIGTERM
wait "$pid"                                                      # exit with the program's status
