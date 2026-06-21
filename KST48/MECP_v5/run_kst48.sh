#!/bin/bash
#SBATCH -J kst_mecp1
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


#Para que el codigo corra se necesita una version especifica de numpy

pip install "numpy<2" --user --force-reinstall 2>/dev/null

python3 kst48.py mecp.inp
