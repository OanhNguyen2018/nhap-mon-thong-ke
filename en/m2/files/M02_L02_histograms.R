# ===================================================
# Module 2 - Lesson 2: Histograms and the shape of data
# Goal: Draw histograms, choose a bin width, recognise the shape of a distribution
# Data: class_survey.csv, hanoi_weather.csv (simulated data)
# ===================================================

# 0. Setup ----
library(ggplot2)
survey  <- read.csv("class_survey.csv")
weather <- read.csv("hanoi_weather.csv")

# 1. A quick look with base R ----
hist(survey$math_score)

# 2. ggplot2 layer by layer ----
# Step 1: default histogram (R picks 30 bins and gives a reminder)
ggplot(survey, aes(x = math_score)) +
  geom_histogram()

# Step 2: bin width = 0.5 points, bins start at round numbers (boundary = 0)
ggplot(survey, aes(x = math_score)) +
  geom_histogram(binwidth = 0.5, boundary = 0)

# Step 3: colour, and white borders to separate the bars
ggplot(survey, aes(x = math_score)) +
  geom_histogram(binwidth = 0.5, boundary = 0, fill = "#1C9C8C", colour = "white")

# Step 4: add lines for the mean (orange) and median (dashed)
ggplot(survey, aes(x = math_score)) +
  geom_histogram(binwidth = 0.5, boundary = 0, fill = "#1C9C8C", colour = "white") +
  geom_vline(xintercept = mean(survey$math_score), colour = "#F08A24", linewidth = 1.5) +
  geom_vline(xintercept = median(survey$math_score), linetype = "dashed", linewidth = 1)

# Step 5: title, axis labels and theme
ggplot(survey, aes(x = math_score)) +
  geom_histogram(binwidth = 0.5, boundary = 0, fill = "#1C9C8C", colour = "white") +
  geom_vline(xintercept = mean(survey$math_score), colour = "#F08A24", linewidth = 1.5) +
  geom_vline(xintercept = median(survey$math_score), linetype = "dashed", linewidth = 1) +
  labs(title = "Math scores in class 10A",
       subtitle = "Orange line: mean · Dashed line: median",
       x = "Math score", y = "Number of students") +
  theme_minimal(base_size = 14)

# 3. The bin width changes the picture ----
ggplot(survey, aes(x = math_score)) +
  geom_histogram(binwidth = 0.25, boundary = 0, fill = "#1C9C8C", colour = "white") +
  labs(title = "Bins too narrow (0.25): spiky", x = "Math score", y = "Number of students") +
  theme_minimal(base_size = 14)
ggplot(survey, aes(x = math_score)) +
  geom_histogram(binwidth = 2, boundary = 0, fill = "#1C9C8C", colour = "white") +
  labs(title = "Bins too wide (2): details are lost", x = "Math score", y = "Number of students") +
  theme_minimal(base_size = 14)

# 4. Shape: right-skewed (pocket money) ----
ggplot(survey, aes(x = pocket_money)) +
  geom_histogram(binwidth = 50, boundary = 0, fill = "#F08A24", colour = "white") +
  labs(title = "Pocket money: right-skewed, with one outlier",
       x = "Thousand VND per week", y = "Number of students") +
  theme_minimal(base_size = 14)

# 5. Shape: two peaks (Hà Nội temperature) ----
ggplot(weather, aes(x = temperature)) +
  geom_histogram(binwidth = 2, boundary = 0, fill = "#4678C8", colour = "white") +
  labs(title = "Monthly temperature in Hà Nội: two peaks (cold and hot seasons)",
       x = "Mean monthly temperature (°C)", y = "Number of months") +
  theme_minimal(base_size = 14)

# 6. Interpretation ----
# Math scores are roughly symmetric, with many students around 6-7 points.
# Pocket money is right-skewed; temperature has two peaks because Hà Nội has a cold and a hot season.
