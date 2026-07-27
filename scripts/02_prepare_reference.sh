#!/bin/bash
set -euo pipefail

REFERENCE="reference/GCF_000005845.2_ASM584v2_genomic.fna"

# Build BWA index
bwa index "$REFERENCE"

# Build FASTA index
samtools faidx "$REFERENCE"
