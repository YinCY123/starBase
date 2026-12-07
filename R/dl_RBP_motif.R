#' Download RBP-binding motifs
#' 
#' downlaod RBP mitif from de novo identified RBP-binding motifs library based on CLIP-seq data
#' 
#' @param genome Geneome assembly; possible values: hg38, mm10
#' @param length The length of motif
#' @param motif The motif sequence
#' @param rankLimit Rank limit of RNA binding motifs
#' @param ... currently not used 
#' 
#' @return a data frame contain mitof position weight matrix and target region url
#' @author Yin ChunYou
#' @export

dl_RBP_motif <- function(
    genome = "hg38", 
    length = "short", 
    motif = "UGCAUG", 
    rankLimit = 10,
    ...
){
    # loading package
    requireNamespace(magrittr)
    requireNamespace(tibble)

    
    # API https://rnasysu.com/encori/api/RBPMotifScan/?assembly=hg38&length=short&motif=UGCAUG&rankLimit=10

    base_url <- "https://rnasysu.com/encori/api/RBPMotifScan/?"
    url <- paste0(
        base_url, 
        "assembly=", genome, 
        "&length=", length, 
        "&motif=", motif,
        "&rankLimit=", rankLimit
    )

    tbl <- read.table(url, header = TRUE, sep = "\t", skip = 1) %>% 
        as_tibble()

    return(tbl)
}
