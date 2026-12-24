# ===================================================
# Module 1 - Lesson 3: Frequency tables and proportions
# Goal: Summarise a categorical variable with frequencies and relative frequencies
# Data: class_survey.csv (simulated data)
# ===================================================

survey <- read.csv("class_survey.csv")

# 1. Frequency table: how many students in each group? ----
transport_count <- table(survey$transport)
transport_count
#         Bicycle             Bus          E-bike Parent drop-off
#               9              10              12               9

# 2. Relative frequency: divide each frequency by the total ----
prop.table(transport_count)
round(prop.table(transport_count) * 100, 1)   # as percentages
#         Bicycle             Bus          E-bike Parent drop-off
#            22.5            25.0            30.0            22.5

# 3. Sort from most to least common ----
sort(transport_count, decreasing = TRUE)

# 4. Check: the frequencies add up to the number of students ----
sum(transport_count)   # [1] 40

# 5. Two-way table: gender and transport ----
table(survey$gender, survey$transport)

# 5b. Picture it: a bar chart (more in M2) ----
barplot(sort(transport_count, decreasing = TRUE),
        col = c("#1C9C8C", "#F08A24", "#4678C8", "#825AB4"),
        main = "Transport to school (simulated data)",
        ylab = "Number of students")

# 6. Interpretation ----
# E-bikes are the most common: 12 of 40 students, or 30%.
