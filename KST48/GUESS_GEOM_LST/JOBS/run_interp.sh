#!/bin/bash
#SBATCH -J kst_int
#SBATCH -p general
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=12
#SBATCH --mem-per-cpu=1000
#SBATCH --mail-user=ancastano@unal.edu.co
#SBATCH --mail-type=ALL
#SBATCH -t 8-00:00:00
#SBATCH -o %J.out
#SBATCH -e %J.err

ml purge
ml intel/2019b
ml g16/B.01

export OMP_NUM_THREADS=1
export GAUSS_SCRDIR=/tmp/$SLURM_JOBID
mkdir -p $GAUSS_SCRDIR


for i in {1..9}; do
    for state in A B; do
        f="${i}_${state}.gjf"
        echo ">>> Starting $f at $(date)"
        srun g16 "$f"
        echo ">>> Finished $f at $(date)"
        echo ""
    done
done
