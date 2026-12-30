# FUNCTIONS AND FORMATTED OUTPUT IN R
# Question 1
quadratic <- function(x) {
  result <- 3*x^2 - 4*x + 7
  return(result)
}

quadratic(5) # 62

x <- c(-3, -1, 0, 2, 5)

quadratic(x)
# [1] 46 14  7 11 62

# Question 2
# - a) Accept principal, rate and years as parameters.
# - b) Set the default annual interest rate to 5%.
# - c) Return the final amount.
# - d) Test the function using a principal of 10,000 over five years using the default rate
# - e) Test it again using an annual rate of 8%.
compound_amount <- function(P, r = 0.05, t) {
  amount <- P*(1 + r)^t
  return(amount)
}

compound_amount(10000, 5)
####### To use a default parameter you need to omit it

# Question 3
# Create a function called describe_data() that returns a named numerical vector containing:
# - Number of available observations.
# - Number of missing observations.
# - Mean of available observations.
# - Statistical range of available observations.
# - Proportion of available observations that are strictly positive.
# Your function should work with other numerical vectors containing at least one available observation.

x <- c(12, NA, 7, 25, -4, 0, NA, 18, 30, 6)

# describe_data <- function(x) {
#   length <- sum(!is.na(x))
#   missing_observations <- sum(is.na(x))
#   average <- mean(x, na.rm = TRUE)
#   range <- max(x, na.rm = TRUE) - min(x, na.rm = TRUE)
#   positive <- mean(x > 0, na.rm = TRUE)
#   
#   return(c(length, missing_observations, average, range, positive))
#   
# }

describe_data <- function(x) {
  
  available_count <- sum(!is.na(x))
  missing_count <- sum(is.na(x))
  average <- mean(x, na.rm = TRUE)
  data_range <- max(x, na.rm = TRUE) - min(x, na.rm = TRUE)
  positive <- mean(x > 0, na.rm = TRUE)
  
  return(c(
    available = available_count,
    missing = missing_count,
    average = average,
    range = data_range,
    positive_proportion = positive
  ))
}

describe_data(x)

# Question 4
arr <- c(-4, 3, -9, 0, 4, 1)
# Calculate the proportions of elements that are:
# - Strictly positive.
# - Strictly negative.
# - Equal to zero.

# Output requirements
# - Print each proportion on a separate line.
# - Exactly six decimal places.
# - No quotation marks.
# - No [1] prefixes.
# - No descriptive text.
# - Do not hardcode the vector length.

plusMinus <- function(arr) {
  positive <- arr[arr > 0]
  negative <- arr[arr < 0] 
  equal_zero <- arr[arr == 0]
  
  cat(sprintf("%.6f\n", positive))
  cat(sprintf("%.6f\n", negative))
  cat(sprintf("%.6f\n", equal_zero))

}

plusMinus(arr)

# Question 5
region <- c("A", "B", "C", "D", "E")

labour_force <- c(1200, 2500, 1800, 3200, 1500)

unemployed <- c(96, 175, 216, 160, 135)

# Calculate:
# - a) Total labour force.
# - b) Total unemployed individuals.
# - c) National unemployment rate as a percentage.
# - d) Proportion of regions whose unemployment rate exceeds the national unemployment rate.
# - e) Proportion of the total labour force residing in those above-average unemployment regions.

unemployment_analysis <- function(labour_force, unemployed) {
  total_labour_force <- sum(labour_force)
  total_unemployed_individuals <- sum(unemployed)
  national_unemployment_rate <- (total_unemployed_individuals / total_labour_force)
  
  # condition <- sum((unemployed/labour_force) > national_employment_rate)
  # regions_proportion <- condition / length(region)
  
  regional_rates <- unemployed / labour_force
  condition <- regional_rates > national_unemployment_rate
  regions_proportion <- mean(condition)
  
  labour_force_condition <- labour_force[(unemployed/labour_force) > national_employment_rate]
  labour_force_proportion <- sum(labour_force_condition) / sum(labour_force)
  
  cat(sprintf("%d\n", total_labour_force))
  cat(sprintf("%d\n", total_unemployed_individuals))
  cat(sprintf("%.2f%%\n", national_employment_rate * 100))
  cat(sprintf("%.6f\n", regions_proportion))
  cat(sprintf("%.6f\n", labour_force_proportion))
}

unemployment_analysis(labour_force, unemployed)
