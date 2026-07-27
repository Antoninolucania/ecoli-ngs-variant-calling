#!/bin/bash
set -euo pipefail

REFERENCE="reference/GCF_000005845.2_ASM584v2_genomic.fna"
BAM="alignments/SRR001666.sorted.bam"
OUTPUT="variants/SRR001666.haploid.raw.vcf.gz"

bcftools mpileup \
  -f "$REFERENCE" \
  "$BAM" \
  -Ou \
| bcftools call \
  --ploidy 1 \
  -mv \
  -Oz \
  -o "$OUTPUT"

bcftools index "$OUTPUT"
