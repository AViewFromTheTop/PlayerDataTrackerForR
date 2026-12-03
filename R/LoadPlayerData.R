#' Load Player Data
#'
#' This function loads player data in the appropriate format.
#' @param filePath The location of the file the player data is stored in. Please only define the file's parent directory.
#' @export

loadPlayerData <- function(filePath) {
  endFilePath <- paste(filePath, "PlayerDataTrackerForRData.txt", sep = "/")
  playerDataTable <- read.table(endFilePath, sep = " ", header = FALSE, col.names = c("Name", "JoinTime", "LeaveTime"))
  return(as.data.frame(playerDataTable))
}
