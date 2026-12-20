#' get_player_season_stats
#'
#' @description Returns player statistics by team and season. Provide a season or athlete ID.
#'
#' @param season Filters results to the specified season. Omit for the player's full career.
#' @param season_type Filters results to the specified season type.
#' @param team Filters results to the specified team name.
#' @param conference Filters results to the specified conference abbreviation.
#' @param start_date_range Includes games starting at or after this ISO 8601 timestamp.
#' @param end_date_range Includes games starting at or before this ISO 8601 timestamp.
#' @param athlete_id Filters results to the specified athlete ID.
#'
#' @export
#'
get_player_season_stats <- function(season = NULL, season_type = NULL, team = NULL, conference = NULL, start_date_range = NULL, end_date_range = NULL, athlete_id = NULL) {
  # ensure arguments are passed in correctly
  if (!is.null(season)) stopifnot(!is.na(as.integer(season)))
  if (!is.null(season_type)) stopifnot(season_type %in% c("postseason", "preseason", "regular") & is.character(season_type))
  if (!is.null(team)) stopifnot(is.character(team))
  if (!is.null(conference)) stopifnot(is.character(conference))
  if (!is.null(start_date_range)) stopifnot(is_iso_8601(start_date_range))
  if (!is.null(end_date_range)) stopifnot(is_iso_8601(end_date_range))
  if (!is.null(athlete_id)) stopifnot(!is.na(as.integer(athlete_id)))
  # perform api call
  query_cbbd("stats/player/season", list("season" = season, "seasonType" = season_type, "team" = team, "conference" = conference, "startDateRange" = start_date_range, "endDateRange" = end_date_range, "athleteId" = athlete_id))
}
