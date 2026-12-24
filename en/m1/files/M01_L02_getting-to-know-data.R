# ===================================================
# Module 1 - Lesson 2: Getting to know data in R
# Goal: Read a CSV file and take a quick look at a data table
# Data: class_survey.csv - class 10A survey (simulated data)
# Note: put the CSV file in the same folder as this script, then choose
#       Session > Set Working Directory > To Source File Location
# ===================================================

# 1. Read the data ----
survey <- read.csv("class_survey.csv")

# 2. Take a quick look ----
head(survey)     # first 6 rows
nrow(survey)     # [1] 40   (40 students = 40 observational units)
ncol(survey)     # [1] 7    (7 variables)
names(survey)    # variable (column) names
str(survey)      # type of each variable: chr = categorical, num/int = numerical

# 3. Take one variable with $ ----
survey$math_score         # math scores of all 40 students
survey$math_score[1]      # [1] 6      (the first student, HS01)
survey$transport[1:3]     # [1] "Bus" "E-bike" "Parent drop-off"

# 4. Take rows and columns with [row, column] ----
survey[2, ]                                  # all information about HS02
survey[1:3, c("student_id", "math_score")]

# 5. Interpretation ----
# The table has 40 rows (40 students) and 7 columns (7 variables).
# Each row is an observational unit, each column is a variable.
