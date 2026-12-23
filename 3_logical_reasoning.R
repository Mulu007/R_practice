# Logical reasoning
(5 > 3) & (8 < 4)     # FALSE

(7 == 7) | (3 > 10)   # TRUE

!(12 %% 3 == 0)       # FALSE

xor(TRUE, TRUE)       # FALSE

# Q2. Conditional filtering 
x <- c(-12, -7, -2, 0, 3, 6, 8, 11, 15, 20)

# a) All elements between -2 and 11, inclusive
elements <- x[x >= -2 & x <= 11]

# b) All elements strictly below -7 or strictly above 15
strict_elements <- x[xor(x < -7, x > 15)]

# Q3. Combining arithmetic and logic
x <- c(-15, -8, -3, 0, 4, 6, 9, 12, 17, 21, 24)
# a) The number of strictly positive elements divisble by 3
# -> this is a count therefore sum of elements
# positive_elements_three <- x[x > 0 & x %% 3 == 0] => this is wrong
positive_elements_three <- sum(x > 0 & x %% 3 == 0)

# b) The proportion of all elements that are either negative or even
# negative_or_even <- x[x < 0 | x %% 2 == 0] => this is wrong
negative_or_even <- mean(x < 0 | x %% 2 == 0)

# Q4. Logical aggregation
changes <- c(-4, 2, 6, -8, 3, 0, 11, -2, 5, 7)

# a) Whether at least one observation has an absolute change greater than 10.
absolute_change <- changes[abs(changes) > 10]
atleast_one <- any(absolute_change)

# b) Whether every observation lies between -10 and 10, inclusive.
every_observation <- all(changes[changes <= 10 & changes >= -10])

# c) The proportion of observations strictly between -5 and 5.
mean(changes < 5 & changes > -5)

# d) The average of observations that are positive and greater than the overall mean.
overall_mean <- mean(changes)
average <- mean(changes > 0 & changes > overall_mean)

# Q5. HACKERRANK STYLE CHALLENGE
# An agricultural research organization is evaluating eight farms to determine eligibility 
# for a productivity improvement grant.
# Land is measured in hectares, production in tonnes and cost in dollars.
# A farm qualifies if it satisfies both requirements:
# Productivity is at least 5 tonnes per hectare.
# Production cost is strictly below $5 per tonne.

farms <- c("A", "B", "C", "D", "E", "F", "G", "H")
land <- c(10, 15, 8, 20, 12, 25, 16, 5)
production <- c(50, 90, 32, 140, 72, 100, 96, 35)
cost <- c(200, 450, 160, 700, 300, 600, 384, 210)

# a) Productivity and production cost per tonne for each farm.
productivity <- production/land
production_cost <- cost/production

# b) The names of all qualifying farms.
productivity_qualifiers <- productivity >= 5
prduction_cost_qualifiers <- production_cost < 5
qualifiers <- productivity_qualifiers & prduction_cost_qualifiers
qualifying_farms <- farms[qualifiers]

# c) The proportion of farms qualifying for the grant.
proportion_qualifying <- mean(qualifiers)

# d) The total agricultural production contributed by qualifying farms.
total_qualifying_production <- sum(production[qualifiers])


