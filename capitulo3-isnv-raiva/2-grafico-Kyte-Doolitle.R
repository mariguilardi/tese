library(tidyverse)

#Escala para RABV de D rotundus

drot <- read.csv("kyte_doolittle_rabv321.txt", sep="\t")
colnames(drot)
View(drot)
max(drot$Pos)
min(drot$Pos)
max(drot$Values)
min(drot$Values)

graph <- ggplot(drot, aes(x=Pos, y=Values)) +
  geom_line(color="black", linewidth=0.5) +
  geom_hline(yintercept = 0, color = "black") +
  scale_x_continuous(limits = c(0, 430), expand= c(0,0)) +
  scale_y_continuous(limits = c(-2, 2.3), expand= c(0,0)) +
  theme_bw() +
  xlab("Posição") +
  ylab("Valor") +
  theme(
    panel.grid.major = element_line(color = "gray70", linetype = "dashed", linewidth = 0.4),
    panel.grid.minor = element_line(color = "gray85", linetype = "dotted", linewidth = 0.3),
    panel.border = element_blank(),
    axis.line.x.bottom = element_line(color="black", linetype = 1),
    axis.line.y.left = element_line(color="black", linetype = 1),
    axis.title = element_text(face="bold", size = 14),
    axis.text = element_text(color = "black", size = 12),
  )

graph

ggsave(plot = graph, filename = "escala_rabv321.png", dpi = 300)

# EScala para RABV de NC_001542

nc <- read.csv("kyte_doolittle_NC001542.txt", sep="\t")
colnames(nc)
View(nc)
max(nc$Pos)
min(nc$Pos)
max(nc$Values)
min(nc$Values)

graph <- ggplot(drot, aes(x=Pos, y=Values)) +
  geom_line(color="black", linewidth=0.5) +
  geom_hline(yintercept = 0, color = "black") +
  scale_x_continuous(limits = c(0, 430), expand= c(0,0)) +
  scale_y_continuous(limits = c(-2, 2.4), expand= c(0,0)) +
  theme_bw() +
  xlab("Posição") +
  ylab("Valor") +
  theme(
    panel.grid.major = element_line(color = "gray70", linetype = "dashed", linewidth = 0.4),
    panel.grid.minor = element_line(color = "gray85", linetype = "dotted", linewidth = 0.3),
    panel.border = element_blank(),
    axis.line.x.bottom = element_line(color="black", linetype = 1),
    axis.line.y.left = element_line(color="black", linetype = 1),
    axis.title = element_text(face="bold", size = 14),
    axis.text = element_text(color = "black", size = 12),
  )

graph

ggsave(plot = graph, filename = "escala_nc_001542.png", dpi = 300)
