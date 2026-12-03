#' Find Most Sessions
#'
#' This function returns the name of the Player with the least individual sessions (joined and left.)
#' @param playerData The player data to use.
#' @examples
#' findLeastSessions(ExamplePlayerData)
#' @export

findLeastSessions <- function(playerData) {
  if (is.null(playerData) || nrow(playerData) == 0) {
    stop("playerData is either NA or contains no data")
  }

  leastSessionsPlayer <- names(which.min(table(factor(playerData[,"Name"]))))
  return(leastSessionsPlayer)
}
