# ARITHMETIC & VECTORIZATION IN R
# Example 1.
# Given a vector of integers, calculate the sum of the squares of all even numbers
x <- c(2, 5, 8, 3, 4, 7)

even_numbers <- x[x %% 2 == 0]
square_even_numbers <- even_numbers^2
sum <- sum(square_even_numbers)

# Assessment
# Queston 1
23 %/% 4        # 5
23 %% 4         # 3
2 ^ 3 + 4 * 2   # 16
27 %% 10        # 7

# Question 2
# Write R code to calculate the following for every corresponding pair of elements.
# z_i=2x_i^2-3y_i

x <- c(2, 4, 6, 8)
y <- c(3, 2, 1, 5)

z <- (x+x)*(x^2) - (y+y+y)

# Queston 4
x <- c(3, 8, 12, 5, 18, 7, 21, 10, 15)

# a) Calculate the proportion of elements divisible by 3.
divisible <- x[x %% 3 == 0]

# b) Calculate the sum of the cubes of all odd numbers.
odd_numbers <- x[x %% 2 != 0]
cubes <- odd_numbers^3
sum <- sum(cubes)

# Question 5
# A manufacturing company operates six factories. Each factory produces a different number of products daily.
# Products are packaged into boxes containing exactly 12 products each.
# Each factory packages its own products independently, and incomplete boxes cannot be shipped.
# Each complete box generates $25 in revenue.

production <- c(127, 245, 180, 93, 310, 156)

box_capacity <- 12
price_per_box <- 25

# a) Complete boxes
complete_boxes <- production %/% box_capacity

# b) Remaining products
remaining_products <- production %% box_capacity

# c) Total revenue
total_revenue <- complete_boxes * price_per_box

# d) Proportion of factories with no leftovers
no_leftovers <- length(remaining_products[remaining_products == 0])
total_length <- length(remaining_products)
proportions <- no_leftovers/total_length
