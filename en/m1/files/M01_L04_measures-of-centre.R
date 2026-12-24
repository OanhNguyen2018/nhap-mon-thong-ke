# ===================================================
# Module 1 - Lesson 4: Measures of centre
# Goal: Calculate the mean, median and mode; see the effect of an outlier
# Data: class_survey.csv (simulated data)
# ===================================================

survey <- read.csv("class_survey.csv")

# 1. Mean and median of math scores ----
mean(survey$math_score)     # [1] 6.58125
median(survey$math_score)   # [1] 6.625

# 2. Find the median "by hand" for 5 numbers ----
small <- c(7, 5.5, 9, 6, 8)
sort(small)       # [1] 5.5 6.0 7.0 8.0 9.0  -> the middle number is 7
median(small)     # [1] 7

# 3. Mode: the most common value ----
# R has no built-in mode function, so we use a frequency table
sleep_count <- table(survey$sleep_hours)
sleep_count
names(which.max(sleep_count))   # [1] "7.5"   -> most students sleep 7.5 hours (9 students)

# 4. An outlier: pocket money (thousand VND per week) ----
mean(survey$pocket_money)     # [1] 149.5
median(survey$pocket_money)   # [1] 130
max(survey$pocket_money)      # [1] 1000  (student HS17)
stripchart(survey$pocket_money, method = "stack", pch = 19,
           main = "Weekly pocket money (simulated data)",
           xlab = "Thousand VND")
# Add two lines: the mean (orange) and the median (dashed)
abline(v = mean(survey$pocket_money), col = "orange", lwd = 3)
abline(v = median(survey$pocket_money), lty = 2, lwd = 3)
legend("topright", legend = c("Mean", "Median"),
       col = c("orange", "black"), lty = c(1, 2), lwd = 3)

# 5. What if we remove the outlier? ----
pocket_no_outlier <- survey$pocket_money[survey$pocket_money < 1000]
mean(pocket_no_outlier)     # [1] 127.6923
median(pocket_no_outlier)   # [1] 130

# 5b. Experiment: change HS17's money and watch where the mean "moves" ----
pocket <- survey$pocket_money   # a copy to play with; the original data stays the same
pocket[17] <- 200
mean(pocket); median(pocket)    # [1] 129.5   [1] 130
pocket[17] <- 500
mean(pocket); median(pocket)    # [1] 137     [1] 130
pocket[17] <- 1000
mean(pocket); median(pocket)    # [1] 149.5   [1] 130
# The mean grows with HS17's money; the median stays at 130.

# 6. Interpretation ----
# One student with 1,000 thousand VND pulls the mean up by almost 22 thousand,
# while the median stays the same. With an outlier, the median describes the
# "typical student" better.
