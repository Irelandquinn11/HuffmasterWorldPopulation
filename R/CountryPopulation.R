#' Plot UN Country Population (1950-2020)
#'
#' Creates a time-series plot of annual population estimates (in thousands)
#' from 1950 to 2020 for a specified UN country.
#'
#' @param country_name A character string giving the exact UN country name
#'   (e.g., `"Italy"` or `"United Kingdom"`).
#'
#' @return A `ggplot` object showing population over time for the requested country.
#' @importFrom dplyr filter
#' @importFrom magrittr %>%
#' @importFrom rlang .data
#' @import ggplot2
#' @export
#'
#' @examples
#' CountryPopulation("Italy")
CountryPopulation <- function(country_name) {
  if (!(country_name %in% HuffmasterWorldPopulation::WorldPopulation$Country)) {
    stop("Country name not found in WorldPopulation.")
  }

  HuffmasterWorldPopulation::WorldPopulation %>%
    filter(.data$Country == country_name) %>%
    ggplot(aes(x = .data$Year, y = .data$Population)) +
    geom_line(linewidth = 1) +
    geom_point(size = 1.2, alpha = 0.6) +
    labs(
      title = country_name,
      x = "Year",
      y = "Pop. (thousands)"
    ) +
    theme_bw(base_size = 8)
}
