#!/bin/bash

#SBATCH --job-name=file-cut
#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno19/lab_git/lab-git
#SBATCH --output=git-lab.out

#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=2000
#SBATCH --time=1:00:00

lineas=$(cat $1 | wc -l)
head -n $(($lineas / 19)) $1 > $1.cut
echo "Se ha cortado $1"
