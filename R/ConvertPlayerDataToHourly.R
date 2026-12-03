#' Convert Player Data To Hourly
#'
#' This function converts Player data into a format that contains the length of time played instead of join and leave times.
#' @param playerData The player data to convert.
#' @examples
#' convertPlayerDataToHourly(ExamplePlayerData)
#' @export

convertPlayerDataToHourly <- function(playerData) {
  if (is.null(playerData) || nrow(playerData) == 0) {
    stop("playerData is either NA or contains no data")
  }

  hourlyData <- data.frame(
    Joins = c(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
    Leaves = c(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
  )

  for (index in 1:nrow(playerData)) {
    joinTime <- playerData[index, "JoinTime"] / 1000
    joinHour <- format(as.POSIXct(joinTime), "%H")

    leaveTime <- playerData[index, "LeaveTime"] / 1000
    leaveHour <- format(as.POSIXct(leaveTime), "%H")

    hourlyData[joinHour, "Joins"] <- hourlyData[joinHour, "Joins"] + 1
    hourlyData[leaveHour, "Leaves"] <- hourlyData[leaveHour, "Leaves"] + 1
  }

  colnames(hourlyData) <- c("Joins", "Leaves")
  return(hourlyData)
}
