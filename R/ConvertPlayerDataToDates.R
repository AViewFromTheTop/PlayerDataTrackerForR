#' Convert Player Data To Dates
#'
#' This function converts Player data into a format that provides join and leave times as dates instead of numbers.
#' @param playerData The player data to convert.
#' @examples
#' convertPlayerDataToDates(ExamplePlayerData)
#' @export

convertPlayerDataToDates <- function(playerData) {
  if (is.null(playerData) || nrow(playerData) == 0) {
    stop("playerData is either NA or contains no data")
  }

  datedData <- data.frame(
    Name = c(),
    JoinDateAndTime = c(),
    LeaveDateAndTime = c()
  )

  for (index in 1:nrow(playerData)) {
    playerName <- playerData[index, "Name"]

    joinTime <- playerData[index, "JoinTime"] / 1000
    joinDateAndTime <- format(as.POSIXct(joinTime))

    leaveTime <- playerData[index, "LeaveTime"] / 1000
    leaveDateAndTime <- format(as.POSIXct(leaveTime))

    datedData <- rbind(datedData, c(playerName, joinDateAndTime, leaveDateAndTime))
  }

  colnames(datedData) <- c("Name", "JoinDateAndTime", "LeaveDateAndTime")
  return(datedData)
}
