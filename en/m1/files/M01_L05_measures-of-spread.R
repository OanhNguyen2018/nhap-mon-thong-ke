# ===================================================
# Module 1 - Lesson 5: Measures of spread
# Goal: Calculate the range, quartiles, IQR, variance and standard deviation
# Data: class_survey.csv (simulated data)
# ===================================================

survey <- read.csv("class_survey.csv")

# 1. Two groups with the same mean but different spread ----
group_a <- c(6, 6.5, 7, 7.5, 8)
group_b <- c(4, 5, 7, 9, 10)
mean(group_a); mean(group_b)    # [1] 7   [1] 7
sd(group_a)                     # [1] 0.7905694
sd(group_b)                     # [1] 2.54951

# Picture it: both groups on the same number line
stripchart(list("Group A" = group_a, "Group B" = group_b),
           pch = 19, cex = 2, col = c("#1C9C8C", "#F08A24"),
           main = "Same mean of 7, different spread", xlab = "Score")
abline(v = 7, lty = 2)

# 2. Range = largest - smallest ----
range(survey$math_score)         # [1] 4.25 9.25
diff(range(survey$math_score))   # [1] 5

# 3. Quartiles and the interquartile range (IQR) ----
quantile(survey$math_score)
#     0%    25%    50%    75%   100%
# 4.2500 6.0000 6.6250 7.0625 9.2500
IQR(survey$math_score)           # [1] 1.0625

# 4. Variance and standard deviation ----
var(survey$math_score)           # [1] 0.9788061
sd(survey$math_score)            # [1] 0.9893463
sqrt(var(survey$math_score))     # same as sd: the SD is the square root of the variance

# 5. Quick summary with summary() ----
summary(survey$math_score)

# 5b. Picture it: the band of ±1 standard deviation around the mean ----
m <- mean(survey$math_score)
s <- sd(survey$math_score)
c(m - s, m + s)     # [1] 5.591904 7.570596
# Count the students inside the band (& means "and")
sum(survey$math_score >= m - s & survey$math_score <= m + s)   # [1] 27
hist(survey$math_score, breaks = seq(4, 9.5, 0.5), col = "lightblue",
     main = "Math scores and the ±1 SD band", xlab = "Math score", ylab = "Number of students")
abline(v = m, col = "orange", lwd = 3)                         # mean
abline(v = c(m - s, m + s), col = "navy", lwd = 3, lty = 2)    # mean ± 1 SD

# 6. Interpretation ----
# Math scores in the class are typically about 0.99 points from the mean (6.58).
# The middle 50% of students scored between 6 and about 7.06 (7.0625).
