#' get_player_season_summary
#'
#' @description Returns season totals and shooting breakdowns by player and team, up to 500 rows per page. This endpoint requires Patreon Tier 2 access or higher.
#'
#' @param season The season to return.
#' @param athlete_id Filters results to the specified athlete ID.
#' @param team Filters results to the specified team name.
#' @param conference Filters results to the specified conference abbreviation.
#' @param position Filters results to the specified position abbreviation.
#' @param min_minutes Includes players with at least this many minutes for the team.
#' @param min_attempts Includes players with at least this many field goal attempts in the box scores.
#' @param cursor The nextCursor value from the previous page.
#'
#' @export
#'
get_player_season_summary <- function(season, athlete_id = NULL, team = NULL, conference = NULL, position = NULL, min_minutes = NULL, min_attempts = NULL, cursor = NULL) {
  # ensure arguments are passed in correctly
  stopifnot(!is.na(as.integer(season)))
  if (!is.null(athlete_id)) stopifnot(!is.na(as.integer(athlete_id)))
  if (!is.null(team)) stopifnot(is.character(team))
  if (!is.null(conference)) stopifnot(is.character(conference))
  if (!is.null(position)) stopifnot(is.character(position))
  if (!is.null(min_minutes)) stopifnot(!is.na(as.integer(min_minutes)))
  if (!is.null(min_attempts)) stopifnot(!is.na(as.integer(min_attempts)))
  if (!is.null(cursor)) stopifnot(is.character(cursor))
  # perform api call
  query_cbbd("stats/player/summary", list("season" = season, "athleteId" = athlete_id, "team" = team, "conference" = conference, "position" = position, "minMinutes" = min_minutes, "minAttempts" = min_attempts, "cursor" = cursor))
}
