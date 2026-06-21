#!/bin/bash
#SBATCH -J kst_guess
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

pip install numpy
python3 kst48.py interpolation.inp
