# VARIABLES, VECTORS & LOGICAL COMPARISONS

x <- c(12, -5, 3, 0, -8, 7, 4, 0, 15, -2)

#  Easy
# Q1. Find the number of elements in the vector. (1 mark)
length(x)

# Q2. Calculate the sum of all elements. (1 mark)
sum(x)

# Q3. Count how many elements are strictly negative. (1 mark)
sum(x<0)

# Intermediate
# Q4. Extract all elements greater than 5. (1 mark)
(x[x>5])

# Q5. Calculate the sum of all negative elements. (1 mark)
negative <- (x[x<0])
sum(negative)

# Q6. Calculate the proportion of elements equal to zero. (1 mark)
total_elements <- length(x)
number_of_zeroes <- length(x[x == 0])
propotion <- number_of_zeroes / total_elements

#Q7. Calculate the average of all strictly positive elements. (1 mark)
positive <- x[x>0]
average_positive <- mean(positive)
