#' Melt Player Data
#'
#' This function converts Player data into a format that contains the length of time played instead of join and leave times.
#' @param playerData The player data to melt.
#' @examples
#' meltPlayerData(ExamplePlayerData)
#' @export

meltPlayerData <- function(playerData) {
  if (is.null(playerData) || nrow(playerData) == 0) {
    stop("playerData is either NA or contains no data")
  }

  moltenData <- data.frame(
    Name = c(),
    PlayTime = c()
  )

  for (index in 1:nrow(playerData)) {
    playerName <- playerData[index, "Name"]
    joinTime <- playerData[index, "JoinTime"]
    leaveTime <- playerData[index, "LeaveTime"]
    moltenData <- rbind(moltenData, c(playerName, leaveTime - joinTime))
  }

  colnames(moltenData) <- c("Name", "PlayTime")
  moltenData[,"PlayTime"] <- as.numeric(moltenData[,"PlayTime"])
  return(moltenData)
}
