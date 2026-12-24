# ===================================================
# Module 2 - Lesson 4: Scatter plots and line charts
# Goal: See the relationship between two numerical variables; draw change over time
# Data: class_survey.csv, hanoi_weather.csv (simulated data)
# ===================================================

# 0. Setup ----
library(ggplot2)
survey  <- read.csv("class_survey.csv")
weather <- read.csv("hanoi_weather.csv")

# 1. A quick look with base R ----
plot(survey$study_hours, survey$math_score)

# 2. Scatter plot with ggplot2, layer by layer ----
# Step 1: each student is one dot
ggplot(survey, aes(x = study_hours, y = math_score)) +
  geom_point()

# Step 2: bigger, coloured, slightly see-through dots (so overlapping dots show)
ggplot(survey, aes(x = study_hours, y = math_score)) +
  geom_point(size = 3, colour = "#1C9C8C", alpha = 0.7)

# Step 3: add a trend line
ggplot(survey, aes(x = study_hours, y = math_score)) +
  geom_point(size = 3, colour = "#1C9C8C", alpha = 0.7) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE, colour = "#F08A24")

# Step 4: title and theme
ggplot(survey, aes(x = study_hours, y = math_score)) +
  geom_point(size = 3, colour = "#1C9C8C", alpha = 0.7) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE, colour = "#F08A24") +
  labs(title = "More self-study, usually higher math scores",
       subtitle = "Each dot is one student (simulated data)",
       x = "Self-study hours per day", y = "Math score") +
  theme_minimal(base_size = 14)

# 3. No relationship: sleep and math score ----
ggplot(survey, aes(x = sleep_hours, y = math_score)) +
  geom_jitter(width = 0.1, height = 0, size = 3, colour = "#825AB4", alpha = 0.7) +
  labs(title = "Sleep and math score: almost no relationship",
       x = "Hours of sleep per night", y = "Math score") +
  theme_minimal(base_size = 14)

# 4. Line chart: temperature by month ----
# Step 1: one line per year (factor(year) turns the year into a group)
ggplot(weather, aes(x = month, y = temperature, colour = factor(year))) +
  geom_line()

# Step 2: add dots, all 12 months on the axis, a title and a theme
ggplot(weather, aes(x = month, y = temperature, colour = factor(year))) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 2.5) +
  scale_x_continuous(breaks = 1:12) +
  scale_colour_manual(values = c("2024" = "#1C9C8C", "2025" = "#F08A24")) +
  labs(title = "Mean monthly temperature in Hà Nội",
       subtitle = "Simulated data, close to Hà Nội's climate",
       x = "Month", y = "Temperature (°C)", colour = "Year") +
  theme_minimal(base_size = 14)

# 5. Interpretation ----
# Students who study more hours usually have higher math scores: a positive relationship.
# A relationship does NOT mean a cause (see M8).
# Temperature rises until June-July and then falls: both years have a very similar shape.
