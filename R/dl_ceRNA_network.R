#' Download ceRNA target from starBase (ENCORI)
#' 
#' ceRNA networks from thousands of interactions of miRNA-targets supported by CLIP-seq data
#' 
#' @param genome genome to use, possible values: hg38, mm10
#' @param geneType ceRNA target gene type, possible values: mRNA, lncRNA and pseudogene
#' @param ceRNA symbol id for ceRNA, default: all
#' @param miRNAnum the ceRNA interactions that share a minimum number of common miRNA families
#' @param family the miRNA family
#' @param pval statistics for interaction potnetial
#' @param fdr multi-test correction for pval
#' @param pancancerNum the number of cancer types with significant co-expression patterns of the miRNA-target interaction
#' @param ... currently not used
#' 
#' @export 
#' @author Yin ChunYou
#' @return a data frame

dl_ceRNA_network <- function(
    genome = "hg38", 
    geneType = "lncRNA", 
    ceRNA = "HOTAIR", 
    miRNAnum = 2, 
    family = "all", 
    pval = 0.05, 
    fdr = 0.05, 
    pancancerNum = 0, 
    ...
){
    # loading packages
    requireNamespace(magrittr)
    requireNamespace(tibble)

    # example url 
    # https://rnasysu.com/encori/api/ceRNA/?assembly=hg38&geneType=mRNA&ceRNA=all&miRNAnum=2&family="miR-10-5p"&pval=0.01&fdr=0.01&pancancerNum=0
    # https://rnasysu.com/encori/moduleDownload.php?source=ceRNA&type=txt&value=hg38;mRNA;MYC;2;0.05;0.05;0
    # https://rnasysu.com/encori/moduleDownload.php?source=ceRNA&type=txt&value=hg38;mRNA;all;2;0.01;0.01;0

    # base_url <- "https://rnasysu.com/encori/api/ceRNA/?"
    base_url <- "https://rnasysu.com/encori/moduleDownload.php?source=ceRNA&type=txt&value="

    # url <- paste0(
    #     base_url, 
    #     "assembly=", genome, 
    #     "&geneType=", geneType, 
    #     "&ceRNA=", ceRNA, 
    #     "&miRNAnum=", miRNAnum, 
    #     "&family=", "'",family, "'", 
    #     "&pval=", pval, 
    #     "&fdr=", fdr, 
    #     "&pancancerNum=", pancancerNum
    # )
    url <- paste0(base_url, genome, ";", geneType, ";", ceRNA, ";", miRNAnum, ";", pval, ";", fdr, ";", pancancerNum)
    print(url)
    tbl <- read.table(url, header = TRUE, sep = "\t", skip = 1) %>% 
        as_tibble()

    return(tbl)
}
