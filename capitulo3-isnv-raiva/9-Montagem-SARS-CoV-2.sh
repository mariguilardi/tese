#!/bin/bash

export FOLDER="/media/mariana/HDD Externo/Mari/assemblies"
export FASTQ="$FOLDER/FASTQ"
export REF="$FOLDER/EPI_ISL_402124.fasta"


# indexar genoma de referência
bwa index "$REF"

# criar diretório para arquivos SAM e BAM
for file in "$FASTQ"/*_R1.fastq.gz; do
	filename=$(basename "$file" .fastq.gz)   # SRX25615199_R1
    	filename="${filename%_R1}"

# checar se FASTQ já foi processado
	if [ -f "$FOLDER/$filename/${filename}"_sort.bam ]; then
        	echo "Amostra $filename já processada"
        	continue
	fi     
# se não foi processado, fazer montagem	
	mkdir -p "$FOLDER/$filename"
	bwa mem "$REF" "$FASTQ/${filename}"_R1.fastq.gz "$FASTQ/${filename}"_R2.fastq.gz  > "$FOLDER/$filename/${filename}".sam
	echo "bwa mem $REF $FOLDER/$FASTQ/${filename}_R1.fastq.gz $FOLDER/$FASTQ/${filename}_R2.fastq.gz  > $FOLDER/$filename/${filename}.sam"
	# create BAM file - BAM files are smaller than SAMs
	samtools view -bS -o "$FOLDER/$filename/${filename}".bam "$FOLDER/$filename/${filename}".sam
	echo "samtools view -bS -o $FOLDER/$filename/${filename}.bam $FOLDER/$filename/${filename}.sam"
	# sort BAM file
	samtools sort "$FOLDER/$filename/${filename}".bam -o "$FOLDER/$filename/${filename}"_sort.bam
	echo "samtools sort $FOLDER/$filename/${filename}.bam -o $FOLDER/$filename/${filename}_sort.bam"
	# index BAM file 
	samtools index "$FOLDER/$filename/${filename}"_sort.bam
	echo "samtools index $FOLDER/$filename/${filename}_sort.bam"
	# indicar análise da amostra foi finalizada
	echo "Montagem $filename terminada"
done 2>&1 | tee -a "$FOLDER"/sars-cov-2.log
