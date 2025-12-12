#! usr/bin/bash env

input_dir=/home/maloo/lustre/Odongo/squeezemeta/quality_control
#change input directory according to your cwd
cd $input_dir


for  mate1 in *_1.fastq.gz;
do
    mate2=$(echo ${mate1} | sed 's/_1/_2/g')
    seq_name=$(basename ${mate1} _1.fastq.gz)
    fastp -i ${mate1}  -I ${mate2}  --out1 "fastp_trimmed_${mate1}" --out2 "fastp_trimmed_${mate2}"  --detect_adapter_for_pe -g -x  --thread 24 --verbose
    echo "FASTP STARTED " `time``date`,
done
