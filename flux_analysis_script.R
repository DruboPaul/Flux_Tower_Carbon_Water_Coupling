# PROJECT 2: Flux Tower Carbon–Water Coupling Analysis
# Tool: R Programming
# Objective: Statistical analysis of GPP vs ET during drought years.

# 1. Load Libraries
library(tidyverse)
library(lubridate)
library(ggplot2)
library(stats)

# 2. Load FLUXNET Data (assuming you downloaded AU-Tum CSV)
# flux_data <- read_csv("data/AU-Tum_daily_data.csv")

# --- MOCK DATA FOR OUTLINE ---
# (Replace this block with your loaded data)
flux_data <- data.frame(
  date = seq(as.Date("2017-01-01"), as.Date("2020-12-31"), by="day"),
  GPP = runif(1461, 2, 10),
  ET = runif(1461, 0.5, 5),
  VPD = runif(1461, 0.1, 3)
)

# 3. Calculate Water Use Efficiency (WUE)
flux_data <- flux_data %>%
  mutate(WUE = GPP / ET)

# 4. Filter for specific drought vs normal years
# Example: 2019 was a severe drought year in Australia
drought_year_data <- flux_data %>% filter(year(date) == 2019)
normal_year_data <- flux_data %>% filter(year(date) == 2018)

# 5. Visualizations
# Plot GPP comparison
ggplot(flux_data, aes(x=date, y=GPP)) +
  geom_line(color="darkgreen") +
  theme_minimal() +
  labs(title="GPP Time Series (2017-2020)", x="Date", y="GPP (gC m-2 d-1)")

# GPP vs ET Regression
ggplot(flux_data, aes(x=ET, y=GPP)) +
  geom_point(alpha=0.3) +
  geom_smooth(method="lm", color="red") +
  theme_minimal() +
  labs(title="Carbon-Water Coupling Strength")

# 6. Statistical Test
# t.test(drought_year_data$GPP, normal_year_data$GPP)
