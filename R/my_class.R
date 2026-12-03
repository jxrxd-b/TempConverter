setClass(
  "Temperature",
  slots = c(value = "numeric", scale = "character")
)


#' Create a Temperature object
#' @param value A singular numeric temperature or a vector of temperatures
#' @param scale The scale of the temperature, "C" for Celsius and "F" for Fahrenheit
#' @return A Temperature object that slots "value" and "scale"
#' @export
temperature <- function(value, scale = c("C", "F")) {
  scale <- match.arg(scale)
  new("Temperature", value = value, scale = scale)
}
