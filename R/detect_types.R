#' Detect column types in a dataset
#'
#' Automatically classifies each column as numeric, categorical, or text.
#'
#' @param df A data frame.
#'
#' @return A tibble with column names and detected types.
#' @export
#'
#' @examples
#' # detect_types(df)
detect_types <- function(df) {
  types <- sapply(df, function(col) {
    if (is.numeric(col)) {
      "numeric"
    } else if (is.factor(col) || is.character(col)) {
      "categorical"
    } else {
      "other"
    }
  })
  
  tibble::tibble(
    column = names(types),
    type = unname(types)
  )
}