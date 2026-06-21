#!/bin/bash
# ----------------SLURM Parameters----------------
#SBATCH -J sobMECP7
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
#-----------------Toolchain---------------------------
ml purge
ml intel/2019b
# ----------------Módulos-----------------------------
ml g16/B.01
# ----------------Comandos--------------------------
export OMP_NUM_THREADS=1

export GAUSS_SCRDIR=/tmp/$SLURM_JOBID
mkdir $GAUSS_SCRDIR

#Este es primero
#./runfirst.sh

#Este es de segundo
./runMECP.sh





