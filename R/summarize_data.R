#' Summarize a dataset
#'
#' Provides a quick overview of each column: type, missing values,
#' and basic statistics for numeric columns.
#'
#' @param df A data frame.
#'
#' @return A tibble with summary statistics.
#' @export
#'
#' @examples
#' # summarize_data(df)
summarize_data <- function(df) {
  tibble::tibble(
    column = names(df),
    type = sapply(df, class),
    missing = sapply(df, function(x) sum(is.na(x))),
    unique_values = sapply(df, function(x) length(unique(x))),
    mean = sapply(df, function(x) if (is.numeric(x)) mean(x, na.rm = TRUE) else NA),
    min = sapply(df, function(x) if (is.numeric(x)) min(x, na.rm = TRUE) else NA),
    max = sapply(df, function(x) if (is.numeric(x)) max(x, na.rm = TRUE) else NA)
  )
}