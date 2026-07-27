# Human Chromosome 20 Variant-Calling Project

## Objective

Process human Illumina paired-end sequencing reads and identify high-quality germline variants on chromosome 20.

## Planned workflow

1. Download public sequencing data
2. Inspect FASTQ files
3. Run FastQC and MultiQC
4. Trim adapters and low-quality bases
5. Align reads to the human reference genome
6. Sort, index, and assess BAM files
7. Mark or remove duplicate reads
8. Call variants using BCFtools
9. Filter variants
10. Inspect selected variants in IGV
