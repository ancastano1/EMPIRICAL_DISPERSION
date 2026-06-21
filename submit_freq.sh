#!/bin/bash
#SBATCH -J TS_v11
#SBATCH -p general
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=20        # Escala al máximo de CPUs del nodo [1]
#SBATCH --mem=40GB          
#SBATCH --mail-user=ancastano@unal.edu.co
#SBATCH --mail-type=ALL
#SBATCH -t 18-00:00:00
#SBATCH -o %J.out
#SBATCH -e %J.err

ml purge
ml intel/2019b
ml g16/B.01

# Sincroniza los hilos con las CPUs reservadas
export OMP_NUM_THREADS=$SLURM_CPUS_PER_TASK

export GAUSS_SCRDIR=/tmp/$SLURM_JOBID
mkdir -p $GAUSS_SCRDIR

srun g16 TS_3ES_3MC_v11_FREQ.inp 
