#' Download RBP interactions from starBase (ENCORI)
#' 
#' download RNA binding protein interaction data from starBase (ENCORI)
#' 
#' @param genome genome to use, possible values: hg38, mm10
#' @param geneType RBP interaction gene type, possible values: sncRNA, lncRNA, mRNA, pseudogene and mRNA
#' @param RBP the name of the RBP (RNA binding protein)
#' @param clipExpNum the number of interactions for the selected RNA
#' @param target the RBP target genes
#' @param celltype the celltype in which the interaction occurs
#' @param ... currently not used

#' 
#' @return a data frame
#' 
#' @author Yin ChunYou
#' 
#' @export 

dl_RBP_target <- function(
    genome = "hg38", 
    geneType = "mRNA", 
    RBP = "all", 
    clipExpNum = 5, 
    pancancerNum = 0, 
    target = "TP53", 
    celltype = "all",
    ...
){

    # loading packages
    requireNamespace(magrittr)
    requireNamespace(tibble)

    # example url
    # https://rnasysu.com/encori/api/RBPTarget/?assembly=hg38&geneType=mRNA&RBP=all&clipExpNum=5&pancancerNum=0&target=TP53&cellType=HeLa

    # base url
    base_url <- "https://rnasysu.com/encori/api/RBPTarget/?"
    url <- paste0(
        base_url, 
        "assembly=", genome, 
        "&geneType=", geneType, 
        "&RBP=", RBP, 
        "&clipExpNum=", clipExpNum, 
        "&pancancerNum=", pancancerNum, 
        "&target=", target, 
        "&celltype=", celltype
    )

    tbl <- read.table(url, skip = 1, header = TRUE, sep = "\t") %>% 
        as_tibble()
    
    return(tbl)
}
