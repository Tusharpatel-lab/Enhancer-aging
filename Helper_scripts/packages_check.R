# List of CRAN packages
cran_packages <- c("ggplot2","pheatmap","ggsci","viridis","ggrepel","RColorBrewer",
  "stringr","plyr","dplyr","tidyr","tidyverse","tibble","circlize","knitr",
  "ggpubr","Rtsne","mgcv","ggridges","paletteer","data.table","ggrastr",
  "cowplot","VennDiagram","patchwork","reshape2","UpSetR","glmnet","caret",
  "ape","qqman","ggwordcloud","tidytext","gghalves","ggseqlogo","xgboost")

# List of Bioconductor packages
bioc_packages <- c("GenomicRanges","DESeq2","apeglm","ComplexHeatmap","ChIPseeker",
  "EnhancedVolcano","TxDb.Hsapiens.UCSC.hg38.knownGene","ensembldb",
  "clusterProfiler","limma","biomaRt","org.Hs.eg.db",
  "BSgenome.Hsapiens.UCSC.hg38","regioneR","Rsubread","Biostrings","rtracklayer")
  
# Install missing CRAN packages
install_if_missing_cran <- function(pkg) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg, repos = "https://cloud.r-project.org/")
  }
}
invisible(lapply(cran_packages, install_if_missing_cran))

# Install missing Bioconductor packages
if (!requireNamespace("BiocManager", quietly = TRUE)) {
  install.packages("BiocManager", repos = "https://cloud.r-project.org/")
}

install_if_missing_bioc <- function(pkg) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    BiocManager::install(pkg, ask = FALSE, update = FALSE)
  }
}
invisible(lapply(bioc_packages, install_if_missing_bioc))

# Load all packages
all_packages <- c(cran_packages, bioc_packages)
invisible(lapply(all_packages, library, character.only = TRUE))

message("All packages are installed and loaded successfully!")
