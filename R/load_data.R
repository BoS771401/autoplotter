#' Load data automatically
#'
#' Loads a dataset from CSV, Excel, or RDS based on file extension.
#'
#' @param path Path to the file.
#'
#' @return A data frame.
#' @export
#'
#' @examples
#' # load_data("data/myfile.csv")
load_data <- function(path) {
  ext <- tools::file_ext(path)

  if (ext == "csv") {
    df <- readr::read_csv(path)
  } else if (ext %in% c("xls", "xlsx")) {
    df <- readxl::read_excel(path)
  } else if (ext == "rds") {
    df <- readRDS(path)
  } else {
    stop("Unsupported file type.")
  }

  df
}
