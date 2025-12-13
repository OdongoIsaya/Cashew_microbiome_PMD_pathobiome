
#!/bin/bash
#PBS -l select=1:ncpus=24:mpiprocs=24:mem=120gb
#PBS -P CBBI1470
#PBS -q smp
#PBS -l walltime=02:00:00
#PBS -m abe
#PBS -M odongoi12@gmail.com
#PBS -N	sqm_reads2table


## Initialize the job environments and load SqueezeMeta module
module load chpc/BIOMODULES
module load SqueezeMeta/1.6.5
workdir=/mnt/lustre/users/maloo/Odongo/squeezemeta/final_sqm_reads

#Change to the working directory on lustre

cd ${workdir}



singularity  run -B /mnt:/mnt  $SIF  /opt/SqueezeMeta/utils/sqmreads2tables.py ctrl_kash Archaea_ctrl -q "(SUPERKINGDOM ==Archaea)" --trusted-functions --force-overwrite
singularity  run -B /mnt:/mnt  $SIF  /opt/SqueezeMeta/utils/sqmreads2tables.py ctrl_kash Bacteria_ctrl -q "(SUPERKINGDOM ==Bacteria)" --trusted-functions --force-overwrite
singularity  run -B /mnt:/mnt  $SIF  /opt/SqueezeMeta/utils/sqmreads2tables.py ctrl_kash Viruses_ctrl -q "(SUPERKINGDOM ==Viruses)" --trusted-functions --force-overwrite
singularity  run -B /mnt:/mnt  $SIF \
  /opt/SqueezeMeta/utils/sqmreads2tables.py ctrl_kash Fungi_ctrl \
  -q  "(PHYLUM IN [Ascomycota, Basidiomycota, Blastocladiomycota, Chytridiomycota, Cryptomycota, Entomophthoromycota, Glomeromycota, Kickxellomycota, Mortierellomycota,\
   Mucoromycota, Neocallimastigomycota, Zoopagomycota, fungal ])" \
   --trusted-functions --force-overwrite

singularity  run -B /mnt:/mnt  $SIF \
   /opt/SqueezeMeta/utils/sqmreads2tables.py ctrl_kash Protists_ctrl \
  -q  "(PHYLUM IN [Bacillariophyta, Cercozoa,Apusomonadida, Chlorophyta,Ciliophora, \
   Foraminifera, Haptophyta,Perkinsozoa, Oomycota , Evosea,Euglenozoa, Discosea , Fornicata ,\
   Apicomplexa,Parabasalia ,  Parabasalia,  Aphelidea , Apusomonadida, Filasterea ,Dinophyceae, Cryptophyceae ,\
   Anaeramoebidae,  Vitrellaceae  , Bolidophyceae, Rotosphaerida , \
   Phaeophyceae, Bigyra, Endomyxa, Preaxostyla, Pelagophyceae, \
   Choanoflagellata ,Eustigmatophyceae, Glaucocystophyceae , \
   Ichthyosporea , Synurophyceae , Centroplasthelida , Nebulidia,Phaeophyceae ,Bolidophyceae ,Bigyra ])" \
    --trusted-functions --force-overwrite

#sym_kash samples
singularity  run -B /mnt:/mnt  $SIF  /opt/SqueezeMeta/utils/sqmreads2tables.py sym_kash Archaea_sym -q "(SUPERKINGDOM ==Archaea)" --trusted-functions --force-overwrite
singularity  run -B /mnt:/mnt  $SIF  /opt/SqueezeMeta/utils/sqmreads2tables.py sym_kash Bacteria_sym -q "(SUPERKINGDOM ==Bacteria)" --trusted-functions --force-overwrite
singularity  run -B /mnt:/mnt  $SIF  /opt/SqueezeMeta/utils/sqmreads2tables.py sym_kash Viruses_sym -q "(SUPERKINGDOM ==Viruses)" --trusted-functions --force-overwrite
singularity  run -B /mnt:/mnt  $SIF \
  /opt/SqueezeMeta/utils/sqmreads2tables.py sym_kash Fungi_sym \
  -q  "(PHYLUM IN [Ascomycota, Basidiomycota, Blastocladiomycota, Chytridiomycota, Cryptomycota, Entomophthoromycota, Glomeromycota, Kickxellomycota, Mortierellomycota,\
   Mucoromycota, Neocallimastigomycota, Zoopagomycota, fungal ])"\
   --trusted-functions --force-overwrite

singularity  run -B /mnt:/mnt  $SIF \
   /opt/SqueezeMeta/utils/sqmreads2tables.py sym_kash Protists_sym \
  -q  "(PHYLUM IN [Bacillariophyta, Cercozoa,Apusomonadida, Chlorophyta,Ciliophora, \
   Foraminifera, Haptophyta,Perkinsozoa, Oomycota , Evosea,Euglenozoa, Discosea , Fornicata ,\ 
   Apicomplexa,Parabasalia ,  Parabasalia,  Aphelidea , Apusomonadida, Filasterea ,Dinophyceae, Cryptophyceae ,\  
   Anaeramoebidae,  Vitrellaceae  , Bolidophyceae, Rotosphaerida , \
   Phaeophyceae, Bigyra, Endomyxa, Preaxostyla, Pelagophyceae, \
   Choanoflagellata ,Eustigmatophyceae, Glaucocystophyceae , \
   Ichthyosporea , Synurophyceae ,  Centroplasthelida , Nebulidia,Phaeophyceae ,Bolidophyceae ,Bigyra ])" \ 
   --trusted-functions --force-overwrite
