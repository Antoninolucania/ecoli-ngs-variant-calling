#!/bin/bash
set -euo pipefail

# Run FastQC on paired-end raw reads
fastqc \
  -o qc \
  data/raw/SRR001666_1.fastq.gz \
  data/raw/SRR001666_2.fastq.gz

# Summarize FastQC reports
multiqc qc -o qc
