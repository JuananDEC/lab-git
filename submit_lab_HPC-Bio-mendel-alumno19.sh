#!/bin/bash

#SBATCH --job-name=submit_lab_hpc-bio-mendel-alumno19
#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno19/lab_git/lab-git 
#SBATCH --output=git-lab.out

#SBATCH --ntasks=4
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=10000
#SBATCH --time=1:00:00

for i in ./Sample*
do
	./file-cut.sh $i &
done
wait
