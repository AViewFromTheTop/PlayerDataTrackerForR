#' Print (playSession Class)
#'
#' @rdname make_playSession
#' @param playSession The playSession instance to print from.
#' @export

print.playSession <- function(playSession) {
  cat("Player Name:", playSession$name, "\n")
  cat("Join Timestamp:", playSession$joinTime, "\n")
  cat("Leave Timestamp:", playSession$leaveTime, "\n")
}
