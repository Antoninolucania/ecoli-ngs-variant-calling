#!/bin/bash
set -euo pipefail

INPUT="variants/SRR001666.haploid.raw.vcf.gz"
OUTPUT="variants/SRR001666.haploid.filtered.vcf.gz"
SUMMARY="results/filtered_variant_summary.tsv"

bcftools filter \
  -i 'QUAL>30 && INFO/DP>10 && INFO/MQ>=30' \
  -Oz \
  -o "$OUTPUT" \
  "$INPUT"

bcftools index "$OUTPUT"

bcftools stats \
  "$OUTPUT" \
  > results/SRR001666.haploid.filtered.stats.txt

bcftools query \
  -f '%CHROM\t%POS\t%REF\t%ALT\t%QUAL\t%INFO/DP\t%INFO/MQ\t[%GT\t%AD]\n' \
  "$OUTPUT" \
  > "$SUMMARY"

sed -i '1iCHROM\tPOS\tREF\tALT\tQUAL\tDP\tMQ\tGT\tAD' "$SUMMARY"
