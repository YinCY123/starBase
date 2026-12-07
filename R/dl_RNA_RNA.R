#' extract RNA-RNA interaction from starBase (ENCORI)
#' 
#' the interaction network of mRNA-RNA identified from high-throughput sequencing data of RNA-RNA interactome, such as LIGR-Seq, PARIS, SPLASH.

#' @param genome specifiy genome, possible values: hg38, mm10
#' @param geneType RNA interaction gene type, possible values: mRNA, sncRNA, lncRNA, mRNA, pseudogene and miRNA
#' @param RNA gene RNA symbol id
#' @param interNum the number of interactions for the selected RNA
#' @param expNum the number of supported RNA-interactome sequencing experiments for the RNA-RNA interactions
#' @param cellType celltype for the interaction occurs
#' @param ... currently not used
#' 
#' @return a data frame
#' 
#' @author Yin ChunYou
#' @export 

dl_RNA_RNA <- function(
    genome = "hg38", 
    geneType = "mRNA", 
    RNA = "TP53", 
    interNum = 1,
    expNum = 1, 
    cellType = "all", 
    ...
){

    # loading packages
    requireNamespace(magrittr)
    requireNamespace(tibble)

    # exmaple url
    # https://rnasysu.com/encori/api/RNARNA/?assembly=hg38&geneType=mRNA&RNA=TP53&interNum=1&expNum=1&cellType=all

    # base url
    base_url <- "https://rnasysu.com/encori/api/RNARNA/?"

    url <- paste0(base_url, 
        "assembly=", genome, 
        "&geneType=", geneType,
        "&RNA=", RNA,
        "&interNum=", interNum,
        "&expNum=", expNum,
        "&cellType=", cellType)

    # print(url)

    tbl <- read.table(url, skip = 1, header = TRUE, sep = "\t") %>% 
        as_tibble()

    return(tbl)
}

