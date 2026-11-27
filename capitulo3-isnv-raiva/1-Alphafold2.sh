#!/bin/bash

INPUTFILE="/media/mariana/HDD/Apps/localcolabfold/0721_NC001542/ap2_glycoprotein_NC001542_1-430_0721.fasta"
OUTPUTDIR="/media/mariana/HDD/Apps/localcolabfold/0721_NC001542"
RANDOMSEED=2

export PATH="/media/mariana/HDD/Apps/localcolabfold/.pixi/envs/default/bin"

colabfold_batch \
  --num-recycle 3 \
  --num-relax 5 \
  --amber \
  --relax-max-iterations 200 \
  --templates \
  --use-gpu-relax \
  --num-models 5 \
  --model-order 1,2,3,4,5 \
  --random-seed ${RANDOMSEED} \
  --calc-extra-ptm \
  ${INPUTFILE} \
  ${OUTPUTDIR} \
  --jobname-prefix ap2_glycoprotein_NC001542_1-430_0721
