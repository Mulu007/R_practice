# Q2
classify_score <- function(x) {
  if (x >= 90 && x <= 100) {
    print ("A")
  } else if (x >= 80 && x < 90) {
    print ("B")
  } else if (x >= 70 && x < 80) {
    print ("C")
  } else if (x >= 60 && x < 70) {
    print ("D")
  } else if (x >= 0 && x < 60) {
    print ("F")
  } else {
    print ("Invalid")
  }
}

# Q3
# Create a function called division_count() that accepts a positive number \(n\).
# Repeatedly divide the number by 2 until its value becomes strictly less than 1.
# Your function should return the number of divisions performed.
division_count <- function(n) {
  total <- 0
  
  while (n >= 1) {
    n <- n/2
    total <- total + 1
    
  }
  return (total)
}

# Question 4 — Combining loops and conditions (2 marks)
x <- c(12, NA, -5, 8, 0, 15, NA, 24, -3, 6)

# Create a function called positive_summary() that:
# - Iterates through the vector using a for loop.
# - Skips missing observations using next.
# - Counts strictly positive observations.
# - Calculates their total.
# - Calculates the proportion of available observations that are strictly positive.
# - Returns a named numerical vector containing the positive count, positive total and positive proportion.
# Assume there is at least one available observation.

positive_summary <- function(x) {
  
  # Initialise counters and accumulator
  count <- 0
  total <- 0
  available <- 0
  
  for (i in seq_along(x)) {
    
    # Skip missing observations
    if (is.na(x[i])) {
      next
    }
    
    # Count every available observation
    available <- available + 1
    
    # Count and accumulate positive observations
    if (x[i] > 0) {
      
      count <- count + 1
      total <- total + x[i]
      
    }
  }
  
  # Calculate final proportion
  proportion <- count / available
  
  # Return named numerical vector
  return(c(
    positive_count = count,
    positive_total = total,
    positive_proportion = proportion
  ))
  
}