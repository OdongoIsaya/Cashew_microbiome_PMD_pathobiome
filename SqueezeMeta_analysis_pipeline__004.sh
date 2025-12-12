#!/bin/bash
#PBS -l select=1:ncpus=52:mpiprocs=52:mem=900gb
#PBS -P CBBI1470
#PBS -q bigmem
#PBS -W group_list=bigmemq
#PBS -l walltime=48:00:00
#PBS -m abe
#PBS -M odongoi12@gmail.com
#PBS -N ctrl_reads


## Initialize the job environments and load SqueezeMeta module 
module load chpc/BIOMODULES
module load SqueezeMeta/1.6.5

# FILE AND DIRECTORY PATHS DECLARED AS VARIABLE

sample_file=/mnt/lustre/users/maloo/Odongo/squeezemeta/copy_sample_file.txt
fastq_reads=/home/maloo/lustre/Odongo/non_host/odongo_reads
workdir=/mnt/lustre/users/maloo/Odongo/squeezemeta/final_sqm_reads

#Change to the working directory on lustre

cd ${workdir}

#Run the SqueezeMeta pipeline within Singularity
singularity run $SIF  /opt/SqueezeMeta/utils/sqm_reads.pl -m sequential \
       -p Kash_project_ctrl \
       -s $sample_file \
       -f "$fastq_reads" \
       --nopfam --nocog \
       --D --euk \
       -t 50  
