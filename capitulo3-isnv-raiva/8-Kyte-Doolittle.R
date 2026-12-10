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

# grafico para D. rotundus e referência NC_001542

glicop <- read.csv("all_1-520.csv")
colnames(glicop)
View(glicop)
max(glicop$Pos)
min(glicop$Pos)
max(glicop$Value)
min(glicop$Value)

glicop_bars <- glicop |> subset(Position >= 175 & Position <= 203) |> filter(Sample == "RABV321")
unique(glicop_bars$Sample)
head(glicop_bars)

graph <-  
  ggplot() +
  geom_rect(data= glicop_bars, inherit.aes = FALSE,
              aes(xmin=min(Position), xmax=max(Position), ymin=-Inf, ymax=+Inf), 
              fill='#FCA08D', alpha=0.3) +
  geom_line(data = glicop, aes(x=Position, y=Value, 
                                 group = Sample, linetype = Sample %in% "RABV321")) +
    scale_linetype_manual(name = NULL,
                          values = c("TRUE" = "solid", "FALSE" = "longdash"),
                          labels = c("TRUE" = "RABV D. rotundus", "FALSE" = "RABV NC_001542")
    ) +
  geom_hline(yintercept = 0, color = "black") +
  scale_x_continuous(limits = c(0, 520), expand= c(0,0)) +
  scale_y_continuous(limits = c(-3.1, 3.3), expand= c(0,0)) +
  theme_classic() +
  xlab("Posição") +
  ylab("Valor") +
  theme(
    #panel.grid.major = element_line(color = "gray70", linetype = "dashed", linewidth = 0.4),
    #panel.grid.minor = element_line(color = "gray85", linetype = "dotted", linewidth = 0.3),
    panel.border = element_blank(),
    axis.line.x.bottom = element_line(color="black", linetype = 1),
    axis.line.y.left = element_line(color="black", linetype = 1),
    axis.title = element_text(face="bold", size = 14),
    axis.text = element_text(color = "black", size = 12),
    legend.position = c(.15, .95),
    legend.background = element_rect(size = 0.5, colour = 1)
  )

plot(graph)  
ggsave(plot = graph, filename = "escala_glicoproteína_1-520_nachrs.png", dpi = 300)
  