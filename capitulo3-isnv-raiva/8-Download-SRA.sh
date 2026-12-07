#! /usr/bin/bash
export HDD="/media/mariana/HDD Externo/Mari"
export FOLDER="$HDD/assemblies"
export CODE="$FOLDER/codes.txt"
export 

#dowload
{
    # ativar shell
    eval "$(micromamba shell hook --shell bash)"
    
 
    
    # ativar ambiente - com Python 3.13 e  fastq-dl versão 4.0.0 instalado
    micromamba activate fastqdl_env

    # download de cada FASTQ de um lista de códigos de acesso
    while IFS="" read -r p || [ -n "$p" ]
    do
        fastq-dl --accession "$p" --provider sra --group-by-experiment --outdir "$FOLDER"  
        mv fastq-run-info.tsv "$p".tsv
    done  < "$CODE"

    echo "Download terminado"

} 2>&1 | tee -a "$FOLDER/download_fastqs.log"

