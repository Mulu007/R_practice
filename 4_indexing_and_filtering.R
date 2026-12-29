# Q1. Numerical Indexing
x <- c(14, 28, 35, 42, 56, 63, 77, 84) 

x[c(2, 5, 7)]          #  28 56 77

x[-c(1, 4)]            #  28 35 56 63 77 84

x[c(3, 3, 1)]          #  35 35 14

x[length(x) - 1]       #  77

# Q2. Slicing and exclusion (1 mark)
# Using the same vector, write R code to:
# a) Extract the first four elements.
x[1:4]
# b) Extract the last three elements.
x[c(length(x) - 2, length(x) - 1, length(x)) ]
# c) Exclude the first and last elements.
x[-c(1, length(x))]
# d) Reverse the entire vector without using rev().
x[length(x):1]

# Q3. Values versus positions (2 marks)
x <- c(18, 7, 25, 12, 31, 25, 4, 31, 16, 9)

# Determine:
# a) The positions of all elements greater than 20.
which(x > 20)
# b) The actual values greater than 20.
x[which(x > 20)]
# c) Every position containing the maximum value.
which(x == max(x))
# d) The average of all elements strictly below the overall mean.
overall_mean <- mean(x)
elements <- x[x < overall_mean]
average <- mean(elements)

# Q4. Character indexing and modification (2 marks)
scores <- c(Amara = 84, Brian = 72, Chen = 91,
            David = 48, Esther = 65, Fatima = 39,
            George = 91, Hassan = 56)

# Write R code to:
# a) Extract Brian's, Esther's and Hassan's scores using character indexing.
scores[c("Brian", "Esther", "Hassan")]
# b) Identify the names of all students who scored at least 80.
names(scores)[scores >= 80]
# c) Identify the names of every student who achieved the highest score.
names(scores)[which(scores == max(scores))]
# d) Create a copy of the scores and replace every score below 50 with 50, preserving the original vector.
scores_copy <- scores
condition <- scores < 50
scores_copy[condition] <- 50

# Q5. HackerRank-style challenge (4 marks)
# Airport baggage allocation
# An airport operates eight baggage conveyor belts.
 belts <- c("B1", "B2", "B3", "B4", "B5", "B6", "B7", "B8")

 capacity <- c(500, 800, 600, 1000, 750, 400, 900, 650)

 processed <- c(450, 840, 300, 950, 825, 280, 990, 520)

 delays <- c(4, 12, 3, 9, 15, 2, 11, 6)

# Delays are measured in minutes.

# The utilization rate is defined as:
#  \[
#    U_i=\frac{\text{Bags processed}_i}{\text{Maximum capacity}_i}\times100
#    \]
# A conveyor belt requires immediate inspection if:
# - Its utilization rate exceeds 100%.
# - OR its average delay is at least 10 minutes.
# Each belt requires 45 minutes of inspection time. The same maintenance team inspects each belt separately.

# Calculate:
# - a) The utilization rate of each conveyor belt.
utilisation_rate = processed / capacity * 100
# - b) The names of all conveyor belts requiring immediate inspection.
condition_1 <- utilisation_rate > 100
condition_2 <- delays >= 10
inspection <- condition_1 | condition_2
belts[inspection]

# - c) The proportion of belts requiring inspection and total maintenance time.

# - d) Among the belts that do not require inspection, identify the name of the belt with the highest utilization rate.

# Constraints
# - Base R only.
# - No loops.
# - No hardcoding qualifying positions.





















