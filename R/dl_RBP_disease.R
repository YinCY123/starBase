#' Downlaod RBP-disease relationship data
#' 
#' download RBP-Disease relationship data from StarBase (ENCORI)
#' 
#' 
#' @param genome genome assembly, possible values: hg38, mm10
#' @param RBP the name of RBP
#' @param tissue extract RBP from wich tissue
#' @param disease extract RBP from which disease
#' @param target the target of RBP
#' @param ... currently not used
#' 
#'  
#' @export 
#' @author Yin ChunYou
#' @return a data frame


dl_RBP_diseae <- function(url, 
    genome = "hg38",
    RBP = "all", 
    tissue = "breast", 
    disease = "carcinoma", 
    target = "MYC",
    ...){

        # loading package
        requireNamespace(magrittr)
        requireNamespace(tibble)

        # API: https://rnasysu.com/encori/api/RBPDisease/?assembly=hg38&RBP=all&tissue=breast&disease=carcinoma&target=MYC
        
        base_url <- "https://rnasysu.com/encori/api/RBPDisease/?"
        url <- paste0(
            base_url, 
            "assembly=", genome, 
            "&RBP=", RBP, 
            "&tissue=", tissue, 
            "&disease=", disease, 
            "&target=", target
        )
        print(url)
        tbl <- read.table(url, header = TRUE, sep = "\t", skip = 1) %>% 
            as_tibble()
        
        return(tbl)
    }
