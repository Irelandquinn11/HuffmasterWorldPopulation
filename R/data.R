#' United Nations World Population Estimates (1950-2020)
#'
#' Annual population estimates for UN countries from 1950 to 2020.
#'
#' @format A tibble with 16,685 rows and 3 variables:
#' \describe{
#'   \item{Country}{Name of the UN country (character)}
#'   \item{Year}{Calendar year from 1950 to 2020 (numeric)}
#'   \item{Population}{Estimated population in thousands (numeric)}
#' }
#' @source United Nations Department of Economic and Social Affairs, Population Division.
"WorldPopulation"

#' FIFA World Cup Tournament Statistics
#'
#' Historical FIFA World Cup matches, goals, and attendance statistics by tournament.
#'
#' @format A tibble with 5 variables:
#' \describe{
#'   \item{WorldCup}{Combined tournament year and host country name (character)}
#'   \item{Matches}{Total number of matches played (numeric)}
#'   \item{Goals}{Total number of goals scored (numeric)}
#'   \item{Totalattendance}{Total tournament attendance (numeric)}
#'   \item{Averageattendance}{Average attendance per match (numeric)}
#' }
#' @source Wikipedia: FIFA World Cup records and statistics.
"World_Cup"
