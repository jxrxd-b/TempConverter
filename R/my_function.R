#' Fahrenheit conversion
#'
#' Turn Fahrenheit temperature into Celsius
#'  @param F_Temp Temperature in Fahrenheit
#'  @return The temperature in Celsius
#'  @examples
#'  F_to_C(68)
#'  @export
F_to_C <- function(F_Temp) {
  C_temp <- (F_Temp-32) * 5/9;
  return(C_temp);
}

#' Celsius conversion
#'
#' Turn Celsius temperature into Fahrenheit
#' @param C_temp Temperature in Celsius
#' @return The temperature in Fahrenhei
#' @examples
#' C_to_F(17)
#' @export
C_to_F <- function(C_temp){
  F_temp <- (C_temp * 9/5) + 32;
  return(F_temp)
}

#' Convert a Temperature object into another scale
#' @param reading A Temperature object
#' @param scale The scale I want to convert to "C" for Celsius and "F" for Fahrenheit
#' @return A Temperature object converted into the target scale.
#' @examples
#' temp_object <- temperature(83,"F")
#' converted_temp <- convert_temperature(temp_object, "C")
#' converted_temp@value # 28.33333
#' converted_temp@scale # "C"
#' @export
convert_temperature <- function(reading,scale) {
  scale <- match.arg(scale, c("C","F"))
  if (reading@scale == scale) {
    return(reading)
  }

  value <- if (scale == "C") {
    F_to_C(reading@value)
  } else {
    C_to_F(reading@value)
  }

  return(temperature(value, scale))
}

