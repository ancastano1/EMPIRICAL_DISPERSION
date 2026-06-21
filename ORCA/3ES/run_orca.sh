#!/bin/bash
# ----------------SLURM Parameters----------------
#SBATCH -J PtX5_NCN_Scan
#SBATCH -p general
##SBATCH --nodes=1
#SBATCH -n 12
#SBATCH --ntasks-per-node=12
#SBATCH --cpus-per-task=1
#SBATCH --mem=12G
#SBATCH --mail-user=ancastano@unal.edu.co
#SBATCH --mail-type=ALL
##SBATCH -o prueba_%A_%a.out
##SBATCH -e prueba_%A_%a.err
#SBATCH -t 08:00:00


# Section for defining job variables and settings:

#ml purge

module load orca/6.1.1-skylake-3

ORCA_DIR=/home/modules/spack/opt/spack/linux-skylake_avx512/orca-6.1.1-3elkq23iys5eezou534sxybq44lzr7fi/bin

# Ejecución de ORCA usando la ruta absoluta
$(which orca) Pt_NCN_Scan.inp > Pt_NCN_Scan.out

