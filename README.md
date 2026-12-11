# Attila_mitogenomics

This repository corresponds the manuscript "Mitogenomic differentiation supports the existence of cryptic speciation in Attila spadiceus (Gmelin, 1789) (Aves: Tyrannidae)" authored by Patrícia Mendonça, Juliana Araripe, Adolfo G. Navarro-Sigüenza, Alexander Llanes-Quevedo, Lincoln Silva Carneiro, and Péricles S. Rêgo.

This repository contains the R and Python scripts to calculate the metrics reported in the article.

The Python script (using Biopython) automates the extraction of protein-coding sequences (CDSs) from annotated genomes and calculates basic nucleotide composition statistics for each extracted gene, saving all results in batch.
Summary of its functionality: 
1. Scans an input directory (--input) for genomic files in two formats:
  GenBank (.gbk / .gbff): reads annotations directly using SeqIO.parse.
  FASTA (.fasta / .fa) + GFF3 (.gff3): looks for a .gff3 file with the same base name (genome_id + ".gff3"). If no matching file is found, the genome file is skipped with a warning.

2. Extracts each CDS region (applying reverse complementation when the sequence is located on the - strand in the GFF3 case), retrieving the gene name or assigning "unknown_gene" if neither gene nor Name is available.

3. Saves an individual FASTA file for each gene in results/genes_fasta/, using the naming convention <genome_id>_<gene_name>.fasta.

4. Calculates nucleotide metrics for each sequence using nucleotide_stats:

-- Total sequence length (Length) and absolute counts of A, T, G, and C.

-- AT content (%): percentage of A and T bases relative to the total sequence length.

-- AT skew: ((A - T) / (A + T)).

-- GC skew: ((G - C) / (G + C)).

5. Exports a summary CSV file (by default, results/genes_stats.csv, or the filename specified with --output), containing one row for each processed CDS.
