  GNU nano 7.2                                                                                      bowtie_mapping.sh                                                                                               
#!/usr/bin/env bash

input_dir=$HOME/odongo_data/fastp_adapter_removal/trimmed

cd $input_dir
mkdir bowtie_output
#Downlaod cashew ref  gene accession number : GCA_026122585.1 using NCBI dataset cli
datasets download  genome accession GCA_026122585.1 --filename cashew_ref_genome.zip

# Unzip reference genome zipped file
unzip  cashew_ref_genome.zip

mv $HOMEodongo_data/fastp_adapter_removal/trimmed/ncbi_dataset/data/GCA_026122585.1/GCA_026122585.1_DCI_ANoc_v1_genomic.fna ./
bowtie2-build  GCA_026122585.1_DCI_ANoc_v1_genomic.fna  cashew_ref

# REMOVE HOST SEQ FROM READ FILES
echo "Bowtie started" `date`

for read1 in *_1P.fastq.gz; do
  read2=$(echo ${read1} | sed 's/1P/2P/g')
  sample_name=$(basename ${read1} _1P.fastq.gz)
  echo "BOWTIE STARTED " `date`
  bowtie2 -p 13 -x cashew_ref -1 ${read1} -2 ${read2} -S ./bowtie_output/"${sample_name}.sam" 2> "${sample_name}_bowtie_out.stderr"
#  rm $read1 $read2
done

#Check whether files were created 
cd bowtie_output

