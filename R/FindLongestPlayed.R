#' Find Longest Played
#'
#' This function returns the name of the Player with the longest amount of time played.
#' @param playerData The player data to use.
#' @examples
#' findLongestPlayed(ExamplePlayerData)
#' @export

findLongestPlayed <- function(playerData) {
  if (is.null(playerData) || nrow(playerData) == 0) {
    stop("playerData is either NA or contains no data")
  }

  playTimeData <- meltPlayerData(playerData)
  groupedPlayTimeData <- aggregate(PlayTime ~ Name, data = playTimeData, FUN = sum)
  longestPlayedPlayer <- groupedPlayTimeData[which.max(groupedPlayTimeData[,"PlayTime"]),"Name"]
  return(longestPlayedPlayer)
}
