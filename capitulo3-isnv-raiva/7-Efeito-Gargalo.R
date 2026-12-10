"""
Código para análise de efeito gargalo entre tecidos doador e recptor utilizando a biblioteca ViralBottleneck
"""

### instalar bibliotecas (se necessário)
#install_packages("devtools")
#library(devtools)
#install_github("BowenArchaman/ViralBottleneck", build_vignettes = TRUE)

### carregar biblioteca necessárias
library(tidyverse)
library(ViralBottleneck)

### ajustar diretório atual onde os arquivos que serão utilizados na análise se encontram
setwd("~/Documents/efeito_gargalo/")


### preparar conjuntos de dados ###

## retirar todos os dados ausentes ##

snc <- read.csv("snc_isnv.csv", header = TRUE)
head(snc)

tgi <- read.csv("tgi_isnv.csv", header = TRUE)
head(tgi)

rim <- read.csv("rim_isnv.csv", header = TRUE)
head(rim)

feto <- read.csv("feto_isnv.csv", header = TRUE)
head(feto)

snc_noNA <- snc |> filter(is.na(A) == FALSE)
tgi_noNA <- tgi |> filter(is.na(A) == FALSE)
rim_noNA <- rim |> filter(is.na(A) == FALSE)
feto_noNA <- feto |> filter(is.na(A) == FALSE)

### preencher todos os dados com os mesmo número de posições nucleotídicas ###

# tamanho do genoma completo: 11922 nt

# snc
for (i in 1:11922) {
  if (!(i %in% snc_noNA$Pos)) {
    row <- c(i, 0, 0, 0, 0, 0, "Syn")
    snc_noNA[nrow(snc_noNA) + 1,] <- row
  }
}

# tgi
for (i in 1:11922) {
  if (!(i %in% tgi_noNA$Pos)) {
    row <- c(i, 0, 0, 0, 0, 0, "Syn")
    tgi_noNA[nrow(tgi_noNA) + 1,] <- row
  }
}

# rim
for (i in 1:11922) {
  if (!(i %in% rim_noNA$Pos)) {
    row <- c(i, 0, 0, 0, 0, 0, "Syn")
    rim_noNA[nrow(rim_noNA) + 1,] <- row
  }
}

#f eto
for (i in 1:11922) {
  if (!(i %in% feto_noNA$Pos)) {
    row <- c(i, 0, 0, 0, 0, 0, "Syn")
    feto_noNA[nrow(feto_noNA) + 1,] <- row
  }
}


### converter para número inteiro e ordenar linhas por posição no genoma ###
# conversão para inteiro
snc_final <- snc_noNA
snc_final[,c("Pos", "segment", "A", "T", "C", "G")] <- sapply(snc_final[,c("Pos", "segment", "A", "T", "C", "G")], as.integer)
str(snc_final)

tgi_final <- tgi_noNA
tgi_final[,c("Pos", "segment", "A", "T", "C", "G")] <- sapply(tgi_final[,c("Pos", "segment", "A", "T", "C", "G")], as.integer)
str(tgi_final)

rim_final <- rim_noNA
rim_final[,c("Pos", "segment", "A", "T", "C", "G")] <- sapply(rim_final[,c("Pos", "segment", "A", "T", "C", "G")], as.integer)
str(rim_final)

feto_final <- feto_noNA
feto_final[,c("Pos", "segment", "A", "T", "C", "G")] <- sapply(feto_final[,c("Pos", "segment", "A", "T", "C", "G")], as.integer)
str(feto_final)

# ordenar por posição no genoma
snc_csv <- snc_final[order(snc_final$Pos),]
tgi_csv <- tgi_final[order(tgi_final$Pos),]
rim_csv <- rim_final[order(rim_final$Pos),]
feto_csv <- feto_final[order(feto_final$Pos),]

# checar dados finais
View(snc_csv)
View(tgi_csv)
View(rim_csv)
View(feto_csv)

### salvar arquivos finais em csv ###
write.csv(snc_csv, "snc_efeito_gargalo.csv", row.names=FALSE)
write.csv(tgi_csv, "tgi_efeito_gargalo.csv", row.names=FALSE)
write.csv(rim_csv, "rim_efeito_gargalo.csv", row.names=FALSE)
write.csv(feto_csv, "feto_efeito_gargalo.csv", row.names=FALSE)

### preparar objeto de transmissão ###
# código baseado em https://github.com/BowenArchaman/ViralBottleneck/blob/main/manual_and_tutorial/ViralBottleneck_Tutorial.pdf
# arquivo pares_de_transmissão.csv deve estar no formato do tutorial da biblioteca ViralBottleneck
pair <- read.csv("pares_de_transmissão.csv", header = TRUE)
View(pair)
pair_object <- CreateTransmissionObject(pair)

# verificar formatação do objeto de transmissão
pair_object_sub <- pair_object[1:2]
print(pair_object_sub)

# número de alelos compartilhados entre pares de transmissão
pair_sum <- Summary_ob(pair_object)
print(pair_sum)

### efeito gargalo pelo método beta-binomial aproximado ###
# criar diretório para resultados
mainDir=getwd()
subDir="beta_binomial"
dir.create(file.path(mainDir, subDir), showWarnings = FALSE)
setwd("_~/Documents/efeito_gargalo/beta_binomial")

# análise de efeito gargalo
beta_bino <- Bottleneck_size_Calculation(
  transmission_ob = pair_object,
  method = "Beta_binomial_Approximate",
  variant_calling = 0.02,
  error_filtering = 0,
  Nbmin = 1,
  Nbmax = 500,
  donor_depth_threshold = 0,
  recipient_depth_threshold = 0,
  plot = TRUE,
  log = TRUE
)

# ver resultado final e salvar em tabela .csv
View(beta_bino)
write_csv(beta_bino, "beta_binomial_resultados.csv")

### efeito gargalo pelo método KL###

# criar diretório para resultados
subDir="kl"
dir.create(file.path(mainDir, subDir), showWarnings = FALSE)
setwd("_~/Documents/efeito_gargalo/kl")

# análise de efeito gargalo
kl <- Bottleneck_size_Calculation(
  transmission_ob = pair_object,
  method = "KL",
  variant_calling = 0.03,
  error_filtering = 0,
  Nbmin = 1,
  Nbmax = 500,
  donor_depth_threshold = 0,
  recipient_depth_threshold = 0,
  plot = TRUE,
  log = TRUE
)

# ver resultado final e salvar em tabela .csv
View(kl)
write_csv(kl, "kl_resultados.csv")


### efeito gargalo pelo método Presença-Ausência ###

# criar diretório para resultados
subDir="presence_abscence"
dir.create(file.path(mainDir, subDir), showWarnings = FALSE)
setwd("_~/Documents/efeito_gargalo/presence_abscence")

# análise de efeito gargalo
pres_abs <- Bottleneck_size_Calculation(
  transmission_ob = pair_object,
  method = "Presence-Absence",
  variant_calling = 0.03,
  error_filtering = 0,
  Nbmin = 1,
  Nbmax = 500,
  donor_depth_threshold = 0,
  recipient_depth_threshold = 0,
  plot = TRUE,
  log = TRUE
)

# ver resultado final e salvar em tabela .csv
View(pres_abs)
write_csv(pres_abs, "pres_abs_resultados.csv")

### efeito gargalo pelo método Binomial###

# criar diretório para resultados
subDir="binomial"
dir.create(file.path(mainDir, subDir), showWarnings = FALSE)
setwd("_~/Documents/efeito_gargalo/binomial")

# análise de efeito gargalo
binomial <- Bottleneck_size_Calculation(
  transmission_ob = pair_object,
  method = "Binomial",
  variant_calling = 0.03,
  error_filtering = 0,
  Nbmin = 1,
  Nbmax = 500,
  donor_depth_threshold = 0,
  recipient_depth_threshold = 0,
  plot = TRUE,
  log = TRUE
)

# ver resultado final e salvar em tabela .csv
View(binomial)
write_csv(binomial, "binomial_resultados.csv")

### efeito gargalo pelo método Betabinomial Exato###

# criar diretório para resultados
subDir="beta_binomial_exact"
dir.create(file.path(mainDir, subDir), showWarnings = FALSE)
setwd("_~/Documents/efeito_gargalo/beta_binomial_exact")

# análise de efeito gargalo
binom_ex <- Bottleneck_size_Calculation(
  transmission_ob = pair_object,
  method = "Beta_binomial_Exact",
  variant_calling = 0.03,
  error_filtering = 0,
  Nbmin = 1,
  Nbmax = 500,
  donor_depth_threshold = 0,
  recipient_depth_threshold = 0,
  plot = TRUE,
  log = TRUE
)

# ver resultado final e salvar em tabela .csv
View(binom_ex)
write_csv(binom_ex, "beta_bin_exac_resultados.csv")