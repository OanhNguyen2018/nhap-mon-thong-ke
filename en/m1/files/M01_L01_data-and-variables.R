# ===================================================
# Module 1 - Lesson 1: What is statistics? Data and variables
# Goal: Meet RStudio, use R as a calculator, create objects and vectors
# Data: typed in directly (simulated data)
# ===================================================

# 1. R is a calculator ----
2 + 3          # [1] 5
10 / 4         # [1] 2.5   (R uses a dot for decimals)
3^2            # [1] 9
sqrt(16)       # [1] 4

# 2. Save a value under a name (an object) ----
# The arrow <- means "assign": store a number in a name so we can reuse it
math_score       <- 8.5
literature_score <- 7
(math_score + literature_score) / 2   # [1] 7.75

# 3. Vector: a list of values of the same variable ----
# Math scores of 5 students in a group (simulated data)
scores <- c(8.5, 6, 7.25, 9, 5.5)
scores          # [1] 8.50 6.00 7.25 9.00 5.50
length(scores)  # [1] 5   (5 observational units)
sum(scores)     # [1] 36.25

# 4. Numerical and categorical variables ----
# Numerical: numbers you can add and subtract (scores, height, sleep hours)
# Categorical: groups / categories (gender, transport to school)
transport <- c("Bicycle", "Bus", "Bicycle", "Parent drop-off", "Walk")
class(scores)     # [1] "numeric"    -> numerical
class(transport)  # [1] "character"  -> categorical

# 5. Interpretation ----
# The group of 5 students has a total math score of 36.25.
# "scores" is a numerical variable, "transport" is a categorical variable.
