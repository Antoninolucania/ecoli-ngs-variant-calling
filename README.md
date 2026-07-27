# E. coli Whole Genome Variant Calling Pipeline

End-to-end next-generation sequencing (NGS) variant calling workflow using publicly available *Escherichia coli* whole genome sequencing data.

---

## Project Overview

This project demonstrates an end-to-end bacterial whole genome variant calling workflow, beginning with raw Illumina sequencing reads and culminating in the identification and visualization of high-confidence variants using Integrative Genomics Viewer (IGV).

The analysis includes:

- Quality control of raw sequencing reads
- Reference genome preparation
- Read alignment
- BAM processing
- Variant calling
- Variant filtering
- Manual validation in IGV

This project was completed to strengthen practical bioinformatics skills commonly required in academic research and the biotechnology industry.

---

## Dataset

**Organism**

*Escherichia coli* K-12 MG1655

**Sequencing Platform**

Illumina

**Reference Genome**

NCBI RefSeq ASM584v2

---

## Workflow

```
Raw FASTQ
     │
     ▼
 FastQC
     │
     ▼
 MultiQC
     │
     ▼
 Reference Genome
     │
     ▼
 BWA-MEM Alignment
     │
     ▼
 SAMtools
     │
     ▼
 BCFtools Variant Calling
     │
     ▼
 Variant Filtering
     │
     ▼
 IGV Validation
```

---

## Software

| Software | Purpose |
|-----------|---------|
| FastQC | Read quality assessment |
| MultiQC | QC report aggregation |
| BWA-MEM | Read alignment |
| SAMtools | BAM processing |
| BCFtools | Variant calling and filtering |
| IGV | Manual variant validation |

---

## Directory Structure

```
ecoli-ngs-variant-calling/
│
├── scripts/
├── qc/
├── results/
├── variants/
├── reference/
├── figures/
├── notes/
├── environment.yml
└── README.md
```

---

# Pipeline

## 1. Quality Control

Raw sequencing reads were evaluated using **FastQC**, and results were summarized with **MultiQC** to assess sequencing quality before downstream analysis.

Quality metrics included:

- Per-base sequence quality
- GC content
- Adapter contamination
- Sequence duplication
- Sequence length distribution

### MultiQC Summary

![MultiQC Summary](figures/multiqc_summary.png)

---

## 2. Read Alignment

Sequencing reads were aligned to the *E. coli* K-12 MG1655 reference genome using **BWA-MEM**.

The resulting SAM file was converted to a sorted, indexed BAM file using **SAMtools** for downstream analysis.

---

## 3. Variant Calling

Variants were identified using:

- `bcftools mpileup`
- `bcftools call`

Because *E. coli* is a haploid organism, variants were recalled using:

```bash
--ploidy 1
```

to generate biologically appropriate genotype calls.

---

## 4. Variant Filtering

Variants were filtered using the following criteria:

- QUAL > 30
- Read Depth > 10
- Mapping Quality ≥ 30

---

# Results

## Alignment Statistics

| Metric | Value |
|---------|------:|
| Total Reads | 14,095,336 |
| Mapped Reads | 98.02% |
| Properly Paired | 97.34% |

---

## Final High-Confidence Variant

Following haploid-aware variant calling and quality filtering, one high-confidence insertion remained.

| Chromosome | Position | REF | ALT |
|------------|---------:|-----|-----|
| NC_000913.3 | 4,296,380 | AC | ACGC |

The variant was subsequently validated through manual inspection in IGV, where multiple aligned reads supported the insertion.

---

# Variant Validation

The final insertion was manually inspected using **Integrative Genomics Viewer (IGV)** to verify read support and alignment quality.

**Variant Details**

- Chromosome: NC_000913.3
- Position: 4,296,380
- Reference Allele: AC
- Alternate Allele: ACGC

![IGV Variant Validation](figures/igv_variant.png)

---

# Reproducibility

The complete analysis can be reproduced using the provided pipeline scripts:

```
00_download_data.sh
01_quality_control.sh
02_prepare_reference.sh
03_alignment.sh
04_variant_calling.sh
05_variant_filtering.sh
```

The Conda environment used for this analysis is included in:

```
environment.yml
```

---

# Skills Demonstrated

- Linux command line
- Bash scripting
- Conda environment management
- FastQC
- MultiQC
- BWA-MEM
- SAMtools
- BCFtools
- IGV
- Whole genome variant calling
- Variant filtering
- Next-generation sequencing (NGS) analysis
- Reproducible bioinformatics workflows

---

# Future Improvements

- Duplicate read marking
- Variant annotation
- Functional impact prediction
- Workflow automation using Snakemake or Nextflow
- Containerization with Docker

---

# Conclusion

This project demonstrates an end-to-end bacterial whole genome variant calling workflow using widely adopted bioinformatics tools. The pipeline integrates quality control, reference-based alignment, variant detection, quality filtering, and manual validation to produce reproducible and biologically meaningful variant calls.

The workflow highlights practical experience with Linux-based bioinformatics analysis and tools commonly used in genomics research and biotechnology.