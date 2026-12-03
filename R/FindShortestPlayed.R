#' Find Shortest Played
#'
#' This function returns the name of the Player with the shortest amount of time played.
#' @param playerData The player data to use.
#' @examples
#' findShortestPlayed(ExamplePlayerData)
#' @export

findShortestPlayed <- function(playerData) {
  if (is.null(playerData) || nrow(playerData) == 0) {
    stop("playerData is either NA or contains no data")
  }

  playTimeData <- meltPlayerData(playerData)
  groupedPlayTimeData <- aggregate(PlayTime ~ Name, data = playTimeData, FUN = sum)
  shortestPlayedPlayer <- groupedPlayTimeData[which.min(groupedPlayTimeData[,"PlayTime"]),"Name"]
  return(shortestPlayedPlayer)
}
