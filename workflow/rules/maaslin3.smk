rule maaslin:
    input:
        asv_table_maaslin = "results/phyloseq/ASVs_table.rds",
        metadata_maaslin = "results/phyloseq/Metadata_table.rds",
        taxonomy_maaslin = "results/phyloseq/Taxonomy_table.rds"
    output:
        maaslin_significant = "results/maaslin/significant_results.tsv",
        maaslin_output = "results/maaslin_output"
    params:
        maaslin_formula = config["maaslin"]["formula"],
        normalization = config["maaslin"]["normalization"],
        transformation = config["maaslin"]["transformation"]
    conda:
        "../../envs/maaslin3.yaml"
    script:
        "../scripts/MaAslin3.R"
