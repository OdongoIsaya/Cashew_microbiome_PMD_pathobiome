#!/bin/bash
#PBS -l select=1:ncpus=24:mpiprocs=24:mem=120gb
#PBS -P CBBI1470
#PBS -q smp
#PBS -l walltime=96:00:00
#PBS -m abe
#PBS -M odongoi12@gmail.com
#PBS -N ctrl_reads


## Initialize the job environments and load SqueezeMeta module 
module load chpc/BIOMODULES
module load SqueezeMeta/1.6.5

# FILE AND DIRECTORY PATHS DECLARED AS VARIABLE

sample_file=/mnt/lustre/users/maloo/Odongo/squeezemeta/ctrl_sample_file.txt
fastq_reads=/home/maloo/lustre/Odongo/non_host/odongo_reads
workdir=/mnt/lustre/users/maloo/Odongo/squeezemeta/final_sqm_reads

#Change to the working directory on lustre

cd ${workdir}

#Run the SqueezeMeta pipeline within Singularity
singularity run $SIF  /opt/SqueezeMeta/utils/sqm_reads.pl -m sequential \
       -p ctrl_kash \
       -s $sample_file \
       -f "$fastq_reads" \
       --nopfam --nocog \
       --D --euk \
       -t 20  
