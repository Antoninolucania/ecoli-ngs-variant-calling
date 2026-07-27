#!/bin/bash
set -euo pipefail

REFERENCE="reference/GCF_000005845.2_ASM584v2_genomic.fna"
R1="data/raw/SRR001666_1.fastq.gz"
R2="data/raw/SRR001666_2.fastq.gz"
PREFIX="alignments/SRR001666"

bwa mem -t 4 "$REFERENCE" "$R1" "$R2" > "${PREFIX}.sam"

samtools view \
  -b \
  -o "${PREFIX}.bam" \
  "${PREFIX}.sam"

samtools sort \
  -o "${PREFIX}.sorted.bam" \
  "${PREFIX}.bam"

samtools index "${PREFIX}.sorted.bam"

samtools flagstat \
  "${PREFIX}.sorted.bam" \
  > results/alignment_flagstat.txt
