#' Donwload miRNA target genes
#' 
#'  the miRNA-target interactions by intersecting the predicting target sites of miRNAs with binding sites of Ago protein, which were derived from CLIP-seq data.
#' 
#' @param genome specifiy the genome to use, possible values: hg38, mm10
#' @param geneType the target gene type of miRNA, possible values: mRNA, lncRNA, circRNA, pseudogene and sncRNA
#' @param miRNA miRNA gene symbol id
#' @param clipExpNum the number of supported AGO-CLIP-seq experiments
#' @param degraExpNum the number of supported degradome-seq experiments
#' @param pancancerNum the number of cancer types with significant co-expression patterns of the miRNA-target interaction
#' @param programNum the number of programs that supports the miRNA-mRNA interactions
#' @param program which program was used for predicting the miRNA-mRNA interaction, possible values: microT, miRanda, miRmap, PITA, RNA22, PicTar and TargetScan
#' @param target the miRNA target gene, if set to all, download all miRNA target genes regulation data
#' @param celltype tissue or celltype to define this interaction, default: all
#' @param ... currently not used
#' 
#' @author Yin ChunYou
#' 
#' @export 
#' 
#' @return a data frame

dl_miRNA_target <- function(
    genome = "hg38", 
    geneType = "mRNA", 
    miRNA = "all", 
    clipExpNum = 5,
    degraExpNum = 0, 
    pancancerNum = 0, 
    programNum = 1, 
    program="PITA", 
    target = "PDCD4", 
    cellType = "all",
    ...
){

    # loading packages
    requireNamespace(magrittr)
    requireNamespace(tibble)

    # example url
    # https://rnasysu.com/encori/api/miRNATarget/?assembly=hg38&geneType=mRNA&miRNA=all&clipExpNum=5&degraExpNum=0&pancancerNum=0&programNum=1&program=PITA,miRanda&target=PDCD4&cellType=HeLa
    
    # base url
    base_url <- "https://rnasysu.com/encori/api/miRNATarget/?"

    url <- paste0(base_url, 
        "assembly=", genome, 
        "&geneType=", geneType, 
        "&miRNA=", miRNA, 
        "&clipExpNum=", clipExpNum, 
        "&degraExpNum=", degraExpNum, 
        "&pancancerNum=", pancancerNum, 
        "&programNum=", programNum,
        "&program=", program,
        ",miRanda&target=", target, 
        "&cellType=", cellType)

    tbl <- read.table(url, sep = "\t", header = TRUE, skip = 1) %>% 
        as_tibble()

    return(tbl)
}
