#!/bin/bash 

input_dir=/home/maloo/lustre/Odongo/non_host


cd   $input_dir

#Create directories to store output files
non_host=/home/maloo/lustre/Odongo/non_host/samtool_out
mkdir -p  $non_host

#convert sam to bam files
for file in $input_dir/*.sam; do 
	 echo "Start" `date`
 	 file_base=$(basename ${file} _unmapped_and_mapped.sam)
 	 samtools view -@ 24 -bS "$file" > "${file_base}.bam"
         echo "Done" 
done

mkdir bam2fastq
#Filter required files using samtools 
for  file in  *.bam; do
        echo "start" `date` `time`
        unmapped_name=$(basename ${file} .bam ) 
        samtools view -@ 24  -b  -f 12 -F 3584  $file  >./bam2fastq/"${unmapped_name}_unmapped.bam"
done 

#samtools sort command
cd bam2fastq

for bamfile in *.bam
do
	 echo "started sorting " `date`
 	 bam_sortedfile=$(basename "${bamfile}" _unmapped.bam)
 	 #samtools sort -n  $bamfile  -o "${bam_sortedfile}_sorted.bam"
         echo "Sorting bam files finished" at `date` `time`
done

Convert sorted bam files into fastq files paired reads using samtools fast


for read in *_sorted.bam; do 
        #Extract the base name without the extension
   	mate_name=$(basename "${read}" _sorted.bam)
        samtools fastq  -@ 24  $read -1 "non_host_${mate_name}_1.fastq.gz" -2 "non_host_${mate_name}_2.fastq.gz"  
done
mv  non_host* $non_host
