#' get_game_preview
#'
#' @description Returns game details and pregame analysis when available. This endpoint requires Patreon Tier 2 access or higher.
#'
#' @param game_id The game ID.
#'
#' @export
#'
get_game_preview <- function(game_id) {
  # ensure arguments are passed in correctly
  stopifnot(!is.na(as.integer(game_id)))
  # perform api call
  query_cbbd(sprintf("games/%s/preview", game_id))
}
