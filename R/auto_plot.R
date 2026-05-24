#' Automatically generate an appropriate plot
#'
#' Creates a plot based on the types of the selected columns.
#'
#' @param df A data frame.
#' @param x Name of the x variable (string).
#' @param y Name of the y variable (string, optional).
#'
#' @return A ggplot2 plot.
#' @export
#'
#' @examples
#' # auto_plot(df, "age")
#' # auto_plot(df, "age", "height")
#' @importFrom rlang .data
auto_plot <- function(df, x, y = NULL) {
  if (is.null(y)) {
    # One variable → histogram or barplot
    if (is.numeric(df[[x]])) {
      return(ggplot2::ggplot(df, ggplot2::aes(.data[[x]])) +
               ggplot2::geom_histogram())
    } else {
      return(ggplot2::ggplot(df, ggplot2::aes(.data[[x]])) +
               ggplot2::geom_bar())
    }
  }
  
  # Two variables → scatterplot or boxplot
  if (is.numeric(df[[x]]) && is.numeric(df[[y]])) {
    ggplot2::ggplot(df, ggplot2::aes(.data[[x]], .data[[y]])) +
      ggplot2::geom_point()
  } else {
    ggplot2::ggplot(df, ggplot2::aes(.data[[x]], .data[[y]])) +
      ggplot2::geom_boxplot()
  }
}