#' get_game_schedule
#'
#' @description Returns up to 500 games for the specified date. Defaults to today or the next day with games.
#'
#' @param date The Eastern date to return (YYYY-MM-DD).
#' @param cursor The nextCursor value from the previous page.
#'
#' @export
#'
get_game_schedule <- function(date = NULL, cursor = NULL) {
  # ensure arguments are passed in correctly
  if (!is.null(date)) stopifnot(is.character(date))
  if (!is.null(cursor)) stopifnot(is.character(cursor))
  # perform api call
  query_cbbd("games/schedule", list("date" = date, "cursor" = cursor))
}
