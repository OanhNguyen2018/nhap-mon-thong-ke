# ===================================================
# Module 2 - Lesson 1: Charts for categorical variables
# Goal: Draw bar charts and grouped bar charts, and improve them step by step with ggplot2
# Data: class_survey.csv (simulated data)
# ===================================================

# 0. Setup ----
library(ggplot2)  # install once: install.packages("ggplot2")
survey <- read.csv("class_survey.csv")

# 1. A quick look with base R ----
barplot(table(survey$transport))

# 2. ggplot2: build the chart layer by layer ----
# Recipe: ggplot(data, aes(axes)) + shape (geom)

# Step 1: data + x axis + bars
ggplot(survey, aes(x = transport)) +
  geom_bar()

# Step 2: sort bars from tallest to shortest (easier to compare)
transport_order <- names(sort(table(survey$transport), decreasing = TRUE))
survey$transport <- factor(survey$transport, levels = transport_order)
ggplot(survey, aes(x = transport)) +
  geom_bar()

# Step 3: colour the bars
ggplot(survey, aes(x = transport)) +
  geom_bar(fill = "#1C9C8C")

# Step 4: add a title and axis labels
ggplot(survey, aes(x = transport)) +
  geom_bar(fill = "#1C9C8C") +
  labs(title = "How do students in class 10A get to school?",
       subtitle = "Simulated data, 40 students",
       x = "Transport", y = "Number of students")

# Step 5: write the count on top of each bar
ggplot(survey, aes(x = transport)) +
  geom_bar(fill = "#1C9C8C") +
  geom_text(stat = "count", aes(label = after_stat(count)), vjust = -0.5, size = 5) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.12))) +  # leave room for the numbers
  labs(title = "How do students in class 10A get to school?",
       subtitle = "Simulated data, 40 students",
       x = "Transport", y = "Number of students")

# Step 6: choose a clean look (theme)
ggplot(survey, aes(x = transport)) +
  geom_bar(fill = "#1C9C8C") +
  geom_text(stat = "count", aes(label = after_stat(count)), vjust = -0.5, size = 5) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.12))) +  # leave room for the numbers
  labs(title = "How do students in class 10A get to school?",
       subtitle = "Simulated data, 40 students",
       x = "Transport", y = "Number of students") +
  theme_minimal(base_size = 14)

# 3. Grouped bar chart: two categorical variables ----
# fill = gender: colour by gender; position = "dodge": bars side by side
ggplot(survey, aes(x = transport, fill = gender)) +
  geom_bar(position = "dodge") +
  scale_fill_manual(values = c("Male" = "#1C9C8C", "Female" = "#F08A24")) +
  labs(title = "Transport to school by gender",
       x = "Transport", y = "Number of students", fill = "Gender") +
  theme_minimal(base_size = 14)

# position = "fill": every bar is 100% tall, so we compare PROPORTIONS, not counts
ggplot(survey, aes(x = gender, fill = transport)) +
  geom_bar(position = "fill") +
  scale_y_continuous(labels = function(x) paste0(x * 100, "%")) +
  scale_fill_manual(values = c("#1C9C8C", "#F08A24", "#4678C8", "#825AB4")) +
  labs(title = "Share of each transport within each gender",
       x = "Gender", y = "Proportion", fill = "Transport") +
  theme_minimal(base_size = 14)

# 4. Compare: a pie chart ----
pie(table(survey$transport), main = "Hard to compare: which slice is bigger?")

# 5. Interpretation ----
# E-bikes are the most common transport (12 students). A bar chart makes groups easier
# to compare than a pie chart, because our eyes compare heights better than angles.
