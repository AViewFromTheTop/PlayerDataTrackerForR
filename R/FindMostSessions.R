#' Find Most Sessions
#'
#' This function returns the name of the Player with the most individual sessions (joined and left.)
#' @param playerData The player data to use.
#' @examples
#' findMostSessions(ExamplePlayerData)
#' @export

findMostSessions <- function(playerData) {
  if (is.null(playerData) || nrow(playerData) == 0) {
    stop("playerData is either NA or contains no data")
  }

  mostSessionsPlayer <- names(which.max(table(factor(playerData[,"Name"]))))
  return(mostSessionsPlayer)
}
