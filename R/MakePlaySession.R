#' Make Play Session
#'
#' @param name The name of the Player.
#' @param joinTime The join time, in UNIX format (measured in milliseconds.)
#' @param leaveTime The leave time, in UNIX format (measured in milliseconds.)
#' @export

make_playSession <- function(name, joinTime, leaveTime) {
  structure(.Data = list(name = name, joinTime = joinTime, leaveTime = leaveTime), class = "playSession")
}
