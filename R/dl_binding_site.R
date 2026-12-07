#' Get the binding sites of CLIP-seq.
#' Download the binding sites of CLIP-seq in `bed` format

#' @param genome genome assembly to use
#' @param datasetID dataset ID number
#' @param dir where the bed file to save, if not set, bed file will saved to the currently working directory. 
#' @param ... parameters passed th utils::download.file()
#' 
#' @export 
#' @return nothing returned, directly download bed file to the `dir` directory
#' @author Yin ChunYou

dl_binding_site <- function(
    genome = "hg38", 
    datasetID = "SBH2131",
    dir = NULL,
    ...
){
    # API: https://rnasysu.com/encori/api/bindingSite/?assembly=hg38&datasetID=SBDH2131
    base_url <- "https://rnasysu.com/encori/api/bindingSite/?"

    url <- paste0(
        base_url, 
        "assembly=", genome, 
        "&datasetID=", datasetID
    )

    if(!is.null(dir)){
        dir = ifelse(grepl("/$", dir), dir, paste0(dir, "/"))
    }else{
        dir = getwd()
    }

    file <- paste0(dir, paste0("ENCORI_", genome, "_", datasetID, "_", "RBP_bingding_site.bed"))

    utils::download.file(url = url,
        destfile = file,
        ...)
}
