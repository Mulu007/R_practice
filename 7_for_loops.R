# for loops
# Question 1 
# A
for (i in 2:6) {
  print(i * 3)
}
# 6 9 12 15 18

# B -> loops over the positions
x <- c(5, 12, 8, 20)

for (i in seq_along(x)) {
  print(i)
}
# 1 2 3 4

# C - loops over the values of the numbers
x <- c(5, 12, 8, 20)

for (i in x) {
  print(i)
}
# 5 12 8 20

# D
x <- c(5, 12, 8, 20)

for (i in seq_along(x)) {
  print(x[i] + i)
}
# 6 14 11 24

# Question 2 — Sequence generation (2 marks)
# Using for loops:
# - a) Print all integers from 1 to 15.
for (i in 1: 15){
  print(i)
}

# - b) Print all even integers from 2 to 30.
for (i in seq(2, 30, by = 2)) {
  print(i)
}

# - c) Print the numbers from 50 to 0 in decrements of 5.
for (i in seq(50, 0, by = -5)) {
  print(i)
}
# - d) Print the cubes of all odd integers between 1 and 15, inclusive.
for (i in seq(1, 15, by = 2)) {
  result <- i^3
  print(result)
}

# Question 3 — Preallocation and mathematical transformations (2 marks)
# Given:
x <- c(-5, 3, 8, 0, -2, 7, 12)

# Create a function called transform_vector() that evaluates:
#   \[
#     y_i=2x_i^2-3x_i+4
#     \]
# Your function must:
# - Accept a numerical vector.
# - Preallocate a result vector.
# - Use a for loop to calculate each element.
# - Return the completed numerical vector.
# - Work for numerical vectors of different lengths.
# Test your function using the supplied vector.

transform_vector <- function(x) {
  y <- numeric(length(x))
  
    for (i in seq_along(x)) {
      y[i] <- 2*x[i]^2 - 3*x[i] + 4
    }
  print(y)
}

transform_vector(x)

# Question 4 — Mathematical summation (2 marks)
# Create a function called sum_of_squares() that calculates:
#   \[
#     S=\sum_{i=1}^{n}i^2
#     \]
# For any positive integer \(n\).
# 
# Complete:
  sum_of_squares <- function(n) {
    total <- 0
      
      for (i in 1:n) {
        total <- total + i^2
      }
    return(total)
    
  }

# Test using:
sum_of_squares(5)
# sum_of_squares(10)
# sum_of_squares(100)
# 
# Restrictions
# - Do not use sum().
# - Do not use the closed-form mathematical formula.
# - Use a for loop and an accumulator.


Practice (one at a time)


