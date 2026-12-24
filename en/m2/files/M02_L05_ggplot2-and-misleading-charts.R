# ===================================================
# Module 2 - Lesson 5: The grammar of ggplot2 and misleading charts
# Goal: Understand ggplot2 layers, split into panels (facets), save charts, spot misleading charts
# Data: ride_trips.csv, rice_prices.csv (simulated data)
# ===================================================

# 0. Setup ----
library(ggplot2)
trips <- read.csv("ride_trips.csv")
rice  <- read.csv("rice_prices.csv")

# 1. The layers of ggplot2 ----
# Layer 1: data and axes (no shapes yet)
p <- ggplot(trips, aes(x = distance, y = fare))
p

# Layer 2: add dots (geom)
p + geom_point()

# Layer 3: colour by vehicle (add a variable to aes)
p + geom_point(aes(colour = vehicle), size = 3)

# Layer 4: labels
p + geom_point(aes(colour = vehicle), size = 3) +
  labs(title = "The further you go, the higher the fare",
       x = "Distance (km)", y = "Fare (thousand VND)", colour = "Vehicle")

# Layer 5: theme
chart <- p + geom_point(aes(colour = vehicle), size = 3) +
  scale_colour_manual(values = c("Motorbike" = "#1C9C8C", "Car" = "#F08A24")) +
  labs(title = "The further you go, the higher the fare",
       subtitle = "60 ride-hailing trips (simulated data)",
       x = "Distance (km)", y = "Fare (thousand VND)", colour = "Vehicle") +
  theme_minimal(base_size = 14)
chart

# 2. Panels: one panel per vehicle (facet) ----
chart + facet_wrap(~ vehicle)

# 3. Save the chart as an image file ----
ggsave("fare-chart.png", chart, width = 8, height = 5, dpi = 150)

# 4. A misleading chart: a cut-off axis ----
rice_mean <- aggregate(rice_price ~ market, data = rice, FUN = mean)
rice_mean
#     market rice_price
# 1 Market A     15.840
# 2 Market B     16.475

# Misleading: the y axis starts at 15.7 -> Market B looks many times more expensive
ggplot(rice_mean, aes(x = market, y = rice_price)) +
  geom_col(fill = "#D64541") +
  coord_cartesian(ylim = c(15.7, 16.5)) +
  labs(title = "Misleading: the axis starts at 15.7",
       x = NULL, y = "Rice price (thousand VND/kg)") +
  theme_minimal(base_size = 14)

# Honest: a bar chart must start at 0
ggplot(rice_mean, aes(x = market, y = rice_price)) +
  geom_col(fill = "#1C9C8C") +
  labs(title = "Honest: the axis starts at 0",
       x = NULL, y = "Rice price (thousand VND/kg)") +
  theme_minimal(base_size = 14)

# 5. Interpretation ----
# The mean price at Market B is only about 0.64 thousand VND (4%) higher than Market A.
# A cut-off axis makes a small difference look huge.
