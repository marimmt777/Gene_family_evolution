BiocManager::install("enrichplot")

library(enrichplot)
library(stringr)

help(new)


setwd("C:/Marilia/Genomes/Anotation/GeneEvolution_x_KaKs")

data <- read.csv("PstaEXP.csv", header = TRUE)

data$Count <- str_count(data$geneID, "Psta")


data <- new("enrichResult", result = data)

dotplot(data, showCategory = 10)
