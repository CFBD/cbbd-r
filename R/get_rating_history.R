#' get_rating_history
#'
#' @description Returns daily snapshots of adjusted efficiency and SRS ratings. Provide at least a date or team. This endpoint requires Patreon Tier 2 access or higher. Earlier seasons require Tier 3 access or higher.
#'
#' @param season Filters results to the specified season.
#' @param date Filters results to the specified UTC rating date (YYYY-MM-DD). Required when team is not provided.
#' @param team Filters results to the specified team name. Required when date is not provided.
#' @param conference Filters results to the specified conference abbreviation.
#'
#' @export
#'
get_rating_history <- function(season, date = NULL, team = NULL, conference = NULL) {
  # ensure arguments are passed in correctly
  stopifnot(!is.na(as.integer(season)))
  if (!is.null(date)) stopifnot(is.character(date))
  if (!is.null(team)) stopifnot(is.character(team))
  if (!is.null(conference)) stopifnot(is.character(conference))
  # perform api call
  query_cbbd("ratings/history", list("season" = season, "date" = date, "team" = team, "conference" = conference))
}
