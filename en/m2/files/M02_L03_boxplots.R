# ===================================================
# Module 2 - Lesson 3: Boxplots and comparing groups
# Goal: Read the five-number summary, find outliers, compare groups
# Data: class_survey.csv (simulated data)
# ===================================================

# 0. Setup ----
library(ggplot2)
survey <- read.csv("class_survey.csv")

# 1. The five-number summary ----
quantile(survey$math_score)
#     0%    25%    50%    75%   100%
# 4.2500 6.0000 6.6250 7.0625 9.2500

# 2. The 1.5 × IQR rule to find outliers ----
q1 <- quantile(survey$math_score, 0.25)    # 6
q3 <- quantile(survey$math_score, 0.75)    # 7.0625
iqr <- q3 - q1                             # 1.0625
q1 - 1.5 * iqr    # 4.40625  -> below this is an outlier
q3 + 1.5 * iqr    # 8.65625  -> above this is an outlier
survey$math_score[survey$math_score < q1 - 1.5 * iqr | survey$math_score > q3 + 1.5 * iqr]
# [1] 4.25 9.25

# 3. A quick look with base R ----
boxplot(survey$math_score, horizontal = TRUE)

# 4. ggplot2 layer by layer ----
# Step 1: one box
ggplot(survey, aes(x = math_score)) +
  geom_boxplot()

# Step 2: compare the two gender groups
ggplot(survey, aes(x = gender, y = math_score)) +
  geom_boxplot()

# Step 3: colour by group
ggplot(survey, aes(x = gender, y = math_score, fill = gender)) +
  geom_boxplot(show.legend = FALSE) +
  scale_fill_manual(values = c("Male" = "#1C9C8C", "Female" = "#F08A24"))

# Step 4: sprinkle every data point on top of the boxes
ggplot(survey, aes(x = gender, y = math_score, fill = gender)) +
  geom_boxplot(show.legend = FALSE, alpha = 0.6, outlier.shape = NA) +
  geom_jitter(width = 0.1, size = 2.5, alpha = 0.8, show.legend = FALSE) +
  scale_fill_manual(values = c("Male" = "#1C9C8C", "Female" = "#F08A24"))

# Step 5: title and theme
ggplot(survey, aes(x = gender, y = math_score, fill = gender)) +
  geom_boxplot(show.legend = FALSE, alpha = 0.6, outlier.shape = NA) +
  geom_jitter(width = 0.1, size = 2.5, alpha = 0.8, show.legend = FALSE) +
  scale_fill_manual(values = c("Male" = "#1C9C8C", "Female" = "#F08A24")) +
  labs(title = "Math score by gender",
       subtitle = "Each dot is one student (simulated data)",
       x = "Gender", y = "Math score") +
  theme_minimal(base_size = 14)

# 5. Outliers: pocket money ----
ggplot(survey, aes(x = pocket_money, y = "")) +   # y = "": one horizontal box
  geom_boxplot(fill = "#F08A24", alpha = 0.6, outlier.colour = "red", outlier.size = 4) +
  labs(title = "Pocket money: the red dot is an outlier (HS17)",
       x = "Thousand VND per week", y = NULL) +
  theme_minimal(base_size = 14)

# 6. Interpretation ----
# The median math score of boys (6.75) is a little higher than girls' (6.25),
# but the girls' box is longer: girls' scores are more spread out.
