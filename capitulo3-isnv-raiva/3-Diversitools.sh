#!/bin/bash

export DOCUMENTS=/home/mariana/Documents
export DATA=$DOCUMENTS/2027_Intra_Host/iSNV/NC_001542_BAM
export DIVERSIUTILS=$DOCUMENTS/Apps/DiversiTools/bin/diversiutils_linux
export DIVERSIFILTER=$DOCUMENTS/Apps/DiversiTools/bin/diversifilter_linux
export BAM=$DATA/BAM/*.bam
export REF=$DATA/NC_001542.1.fasta
export ORF=$DATA/NC_001542_CodingRegion.txt
export ISNV=$DATA/iSNV
export FILTER=$DATA/iSNV_filter

#calcular iSNVs
{
for file in $BAM
do
    # criar pasta com nome da amostra a ser analisada
    filename=$(basename -- "$file")
    filename="${filename%.*}"
    
    # criar matrix de iSNVs
    $DIVERSIUTILS -bam $file -ref $REF -orfs $ORF -stub $ISNV/${filename}_iSNV
    echo "Matrix de iSNV de $filename terminada"

    # filter iSNVs com base em teste de Fisher e  com p < 0.05
    $DIVERSIFILTER -in $ISNV/${filename}_iSNV -pQ 0.05 -pS 0.05 -stub $FILTER/$filename
    echo "Filtro de iSNV de $filename terminado"
    
    # indicar análise da amostra foi finalizada
    echo "Análise $filename terminada"
done
} 2>&1 | tee -a $DATA/diversitools.log
