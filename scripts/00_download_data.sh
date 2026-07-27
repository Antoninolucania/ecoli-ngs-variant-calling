#!/bin/bash
set -euo pipefail

mkdir -p data/raw reference

wget -c \
  https://ftp.sra.ebi.ac.uk/vol1/fastq/SRR001/SRR001666/SRR001666_1.fastq.gz \
  -O data/raw/SRR001666_1.fastq.gz

wget -c \
  https://ftp.sra.ebi.ac.uk/vol1/fastq/SRR001/SRR001666/SRR001666_2.fastq.gz \
  -O data/raw/SRR001666_2.fastq.gz

wget -c \
  https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/005/845/GCF_000005845.2_ASM584v2/GCF_000005845.2_ASM584v2_genomic.fna.gz \
  -O reference/GCF_000005845.2_ASM584v2_genomic.fna.gz

gunzip -f reference/GCF_000005845.2_ASM584v2_genomic.fna.gz
