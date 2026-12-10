library(tidyverse)
library(ggpubr)

### prepare dataset with all pools ###
pool <- read.csv("pools_isnv_metricas.csv")
colnames(pool)

pool <- pool |>
  mutate(Sample = recode(Sample, 
                         "MG1" = "CNS", 
                         "MG2" = "GIT", 
                         "MG3" = "Kidney", 
                         "MG4" = "Fetus"))

df <- pool[,c(1,3:6,9:14,16)]

head(df)


### UMAP visualization ###
# install.packages("uwot")
library(uwot)

# UMAP on the position and four nucleotides
# https://www.datanovia.com/learn/machine-learning/dimension-reduction/umap
set.seed(42)

embedding <- umap(df, n_neighbors = 15, min_dist = 0.01)

# Tidy into a data frame: one row per position, two coordinates + the pool label
umap_df <- data.frame(
  UMAP1   = embedding[, 1],
  UMAP2   = embedding[, 2],
  Tecido = pool$Sample
)
head(umap_df)

# visualize and interpret the embedding
#install.packages("ggpubr")

ggscatter(umap_df, x = "UMAP1", y = "UMAP2",
          color = "Tecido", palette = c("#2c7bb6", "#7b3294", "#e66101", "#008837"),
          size = 1.5, alpha = 0.7,
          ellipse = TRUE, ellipse.type = "norm",
          font.family = "Arial",
          font.label = c(14, "black", "bold"),
          font.tickslab = c(14, "bold", "black"),
          font.x = c(14, "bold", "black"),
          font.y = c(14, "bold", "black"),
          font.legend = c("14", "black", "bold"))

ggsave("umap_PoolsMetrics.png", plot = get_last_plot(), dpi = 600)
