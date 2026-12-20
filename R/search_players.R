#' search_players
#'
#' @description Returns roster history for up to 100 players matching the specified name.
#'
#' @param search_term A full or partial name containing at least three letters or digits.
#' @param season Filters results to players on a roster in the specified season.
#' @param team Filters results to the specified team name.
#' @param position Filters results to the specified position abbreviation.
#'
#' @export
#'
search_players <- function(search_term, season = NULL, team = NULL, position = NULL) {
  # ensure arguments are passed in correctly
  stopifnot(is.character(search_term))
  if (!is.null(season)) stopifnot(!is.na(as.integer(season)))
  if (!is.null(team)) stopifnot(is.character(team))
  if (!is.null(position)) stopifnot(is.character(position))
  # perform api call
  query_cbbd("player/search", list("searchTerm" = search_term, "season" = season, "team" = team, "position" = position))
}
