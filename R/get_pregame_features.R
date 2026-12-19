#' get_pregame_features
#'
#' @description Returns up to 500 rows of pregame features, one per team per game. This endpoint requires Patreon Tier 2 access or higher. Earlier seasons require Tier 3 access or higher.
#'
#' @param season The season to return.
#' @param game_id Filters results to the specified game ID.
#' @param team_id Filters results to the specified team ID.
#' @param date Filters results to the specified Eastern date (YYYY-MM-DD).
#' @param cursor The nextCursor value from the previous page.
#'
#' @export
#'
get_pregame_features <- function(season, game_id = NULL, team_id = NULL, date = NULL, cursor = NULL) {
  # ensure arguments are passed in correctly
  stopifnot(!is.na(as.integer(season)))
  if (!is.null(game_id)) stopifnot(!is.na(as.integer(game_id)))
  if (!is.null(team_id)) stopifnot(!is.na(as.integer(team_id)))
  if (!is.null(date)) stopifnot(is.character(date))
  if (!is.null(cursor)) stopifnot(is.character(cursor))
  # perform api call
  query_cbbd("games/pregame/features", list("season" = season, "gameId" = game_id, "teamId" = team_id, "date" = date, "cursor" = cursor))
}
