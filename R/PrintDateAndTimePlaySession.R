#' Print Date & Time (playSession Class)
#'
#' @rdname make_playSession
#' @param playSession The playSession instance to print from.
#' @export

printDateAndTime.playSession <- function(playSession) {
  cat("Player Name:", playSession$name, "\n")
  cat("Join Date & Time:", format(as.POSIXct(playSession$joinTime / 1000)), "\n")
  cat("Leave Date & Time:", format(as.POSIXct(playSession$leaveTime / 1000)), "\n")
}
