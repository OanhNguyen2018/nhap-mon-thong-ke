# ===================================================
# Module 1 - Lesson 6: Review and mini project
# Goal: Describe a data set with summary statistics
# Data: class_survey.csv (simulated data)
# ===================================================

survey <- read.csv("class_survey.csv")

# 1. Overview ----
nrow(survey)          # [1] 40
summary(survey)

# 2. Categorical variable: gender ----
table(survey$gender)                                 # Female 25, Male 15
round(prop.table(table(survey$gender)) * 100, 1)     # Female 62.5, Male 37.5

# 3. Numerical variable: daily study hours ----
mean(survey$study_hours)     # [1] 2.4625
median(survey$study_hours)   # [1] 2.5
sd(survey$study_hours)       # [1] 0.8502451

# 4. Compare math scores between the two gender groups ----
# tapply(numeric variable, group variable, function): one result per group
tapply(survey$math_score, survey$gender, mean)
# Female   Male
#   6.48   6.75
tapply(survey$math_score, survey$gender, sd)     # Female 1.120, Male 0.726

# 4b. Picture it: math scores for each group ----
stripchart(math_score ~ gender, data = survey, method = "jitter",
           pch = 19, col = c("#F08A24", "#1C9C8C"),
           main = "Math score by gender (simulated data)", xlab = "Math score")

# 5. Interpretation ----
# The class has 40 students, 62.5% of them girls. On average, each student studies
# about 2.5 hours a day. Mean math scores of boys and girls are close (6.75 and 6.48),
# but girls' scores are more spread out (standard deviation 1.12 vs 0.73).
