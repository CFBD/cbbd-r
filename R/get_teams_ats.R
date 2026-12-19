#' get_teams_ats
#'
#' @description Returns against-the-spread records for a season.
#'
#' @param season The season to return.
#' @param team Filters results to the specified team name. Omit when using teamId.
#' @param conference Filters results to the specified conference abbreviation.
#' @param team_id Filters results to the specified team ID.
#'
#' @export
#'
get_teams_ats <- function(season, team = NULL, conference = NULL, team_id = NULL) {
  # ensure arguments are passed in correctly
  stopifnot(!is.na(as.integer(season)))
  if (!is.null(team)) stopifnot(is.character(team))
  if (!is.null(conference)) stopifnot(is.character(conference))
  if (!is.null(team_id)) stopifnot(!is.na(as.integer(team_id)))
  # perform api call
  query_cbbd("teams/ats", list("season" = season, "team" = team, "conference" = conference, "teamId" = team_id))
}
