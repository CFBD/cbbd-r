#' get_user_info
#'
#' @description Returns the authenticated key's advertised tier and reset time and the current balance of the shared CBB and CFB monthly allowance. This request consumes no calls.
#'
#' @export
#'
get_user_info <- function() {
  # perform api call
  query_cbbd("info")
}
