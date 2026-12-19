#' get_records
#'
#' @description Returns team records and splits. Provide at least a season or team.
#'
#' @param season Filters results to the specified season. Omit to return only seasons the team played.
#' @param team Filters results to the specified team name. Omit when using teamId.
#' @param conference Filters results to the specified conference abbreviation.
#' @param team_id Filters results to the specified team ID.
#'
#' @export
#'
get_records <- function(season = NULL, team = NULL, conference = NULL, team_id = NULL) {
  # ensure arguments are passed in correctly
  if (!is.null(season)) stopifnot(!is.na(as.integer(season)))
  if (!is.null(team)) stopifnot(is.character(team))
  if (!is.null(conference)) stopifnot(is.character(conference))
  if (!is.null(team_id)) stopifnot(!is.na(as.integer(team_id)))
  # perform api call
  query_cbbd("records", list("season" = season, "team" = team, "conference" = conference, "teamId" = team_id))
}
