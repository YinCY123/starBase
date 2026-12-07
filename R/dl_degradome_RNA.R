#' Download RBP interaction information from starBase (ENCORI)
#' 
#' the cleavage events of miRNAs on genes supported by degradome-seq data.
#' 
#' @param genome the genome to use, possible values: hg38, mm10
#' @param geneType the RBP targets type
#' @param gene the symbol id for the RBP, default: all
#' @param degraExpNum the number of target sites
#' @param target symbol id for the RBP target gene
#' @param celltype which cell the interaction occurs
#' @param ... currently not used
#' 
#' @export 
#' @author Yin ChunYou
#' @return a data frame

dl_degradome_RNA <- function(
    genome = "hg38", 
    geneType = "mRNA", 
    miRNA = "all", 
    degraExpNum = 1, 
    target = "TP53", 
    celltype = "all",
    ...
){
    # loading package
    requireNamespace(magrittr)
    requireNamespace(tibble)

    # example url 
    # https://rnasysu.com/encori/api/degradomeRNA/?assembly=hg38&geneType=mRNA&miRNA=all&degraExpNum=1&target=TP53&cellType=all
    base_url <- "https://rnasysu.com/encori/api/degradomeRNA/?"

    url <- paste0(
        base_url, 
        "assembly=", genome,
        "&geneType=", geneType,
        "&miRNA=", miRNA,
        "&degraExpNum=", degraExpNum,
        "&target=", target,
        "&celltype=", celltype
    )

    tbl <- read.table(url, header = TRUE, sep = "\t", skip = 1) %>% 
        as_tibble()

    return(tbl)
}
