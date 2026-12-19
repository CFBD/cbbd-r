#' get_matchup
#'
#' @description Returns historical matchups between two teams.
#'
#' @param team_1 The first team name. Provide either team1 or team1Id.
#' @param team_2 The second team name. Provide either team2 or team2Id.
#' @param min_season Includes games in or after this season.
#' @param max_season Includes games in or before this season.
#' @param team_1_id The first team's ID.
#' @param team_2_id The second team's ID.
#'
#' @export
#'
get_matchup <- function(team_1 = NULL, team_2 = NULL, min_season = NULL, max_season = NULL, team_1_id = NULL, team_2_id = NULL) {
  # ensure arguments are passed in correctly
  if (!is.null(team_1)) stopifnot(is.character(team_1))
  if (!is.null(team_2)) stopifnot(is.character(team_2))
  if (!is.null(min_season)) stopifnot(!is.na(as.integer(min_season)))
  if (!is.null(max_season)) stopifnot(!is.na(as.integer(max_season)))
  if (!is.null(team_1_id)) stopifnot(!is.na(as.integer(team_1_id)))
  if (!is.null(team_2_id)) stopifnot(!is.na(as.integer(team_2_id)))
  # perform api call
  query_cbbd("teams/matchup", list("team1" = team_1, "team2" = team_2, "minSeason" = min_season, "maxSeason" = max_season, "team1Id" = team_1_id, "team2Id" = team_2_id))
}
