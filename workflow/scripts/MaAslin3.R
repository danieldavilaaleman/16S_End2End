# MaAslin3 script
library("maaslin3")

# Set input files from Snakemake

ASV_table <- snakemake@input[["asv_table_maaslin"]]
Meta <- snakemake@input[["metadata_maaslin"]]
Taxa <- snakemake@input[["taxonomy_maaslin"]]

# Set output files from Snakemake

output_dir <- snakemake@output[["maaslin_output"]]

#Set param files from Snakemake

m_formula <- snakemake@params[["maaslin_formula"]]
m_normalization <- snakemake@params[["normalization"]]
trans <- snakemake@params[["transformation"]]

# Read RDS files output from phyloseq
asv_table <- readRDS(ASV_table)
metadata <- readRDS(Meta)
taxonomy <- readRDS(Taxa)

# Running MaAsLin3
set.seed(1)
fit_out <- maaslin3(input_data = asv_table, 
                    input_metadata = metadata,
                    output = output_dir,
                    formula = m_formula,
                    normalization = m_normalization,
                    transform = trans,
                    augment = TRUE,
                    standardize = TRUE,
                    max_significance = 0.1,
                    median_comparison_abundance = TRUE,
                    median_comparison_prevalence = FALSE,
                    max_pngs = 250,
                    cores = 1)
