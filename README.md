# Transcriptome Analysis

R scripts and analysis for transcriptome studies.

## Files Overview

### R Markdown Analysis Files:
- `Anage_Aging_Longevity-related-genes_Hyphy_Relax.Rmd` - Aging and longevity gene analysis
- `BMAL_Limma.Rmd` - Differential expression analysis for BMAL
- `Bmal_Ellsm_MolFunction.Rmd` - Molecular function analysis
- `GeneExp_Brain_RELAX.Rmd` - Brain gene expression with RELAX
- `GeneExp_Kidney_RELAX.Rmd` - Kidney gene expression with RELAX  
- `GeneExp_Liver_RELAX.Rmd` - Liver gene expression with RELAX
- `GO_of_Significant_genes_BMAL_ELLSM.Rmd` - GO enrichment analysis
- `Group_Variance.Rmd` - Variance analysis by group
- `LMM_Expression_25-08-15.Rmd` - Linear mixed models for expression
- `Mam_LHT_Kval_cor.Rmd` - Correlation analysis
- `Phylo_Expression_byGroup.Rmd` - Phylogenetic expression patterns
- `RELAX_analysis_Ellsm_Bmal.Rmd` - RELAX selection analysis
- `Stratified_Regression_for_RELAX.Rmd` - Stratified regression
- `tRACCER_relax_Kvalue_Analysis.Rmd` - tRACCER analysis

### R Scripts:
- `longevity_bodymass.R` - Longevity and body mass analysis

### Perl Script:
- `Fasta2Phylip.pl` - FASTA to Phylip format converter

### Data:
- `Expression_Matrix.RData` - Expression matrix (not versioned due to size)

## Analysis Pipeline

1. **Data Preparation**: Quality control and normalization
2. **Differential Expression**: Using Limma and other methods
3. **Functional Enrichment**: GO analysis of significant genes
4. **Evolutionary Analysis**: RELAX and tRACCER for selection
5. **Visualization**: Generate reports and figures

## Requirements

- R (>= 4.0.0)
- R packages: limma, DESeq2, clusterProfiler, ggplot2, etc.
- Perl (for format conversion)

## Usage

Open R Markdown files in RStudio and knit to generate HTML reports.

## Note

Large data files (like `Expression_Matrix.RData`) are not included in version control.
Contact the author for data access.
