
library(readr)
library(dplyr)

data <- read_csv("data.csv")
dim(data)
names(data)
summary(data)

# Convert streams into millions
data$streams_millions <- data$streams / 1000000

summary(data$streams_millions)
sd(data$streams_millions)

# create dummmy for summer
data <- data |>
  mutate(summer = ifelse(month_released > 5 & month_released < 9, 1, 0))
table(data$summer)

# Linear regression (predicting streams from month_released)
linear_relationship <- lm(streams_millions ~ as.factor(summer), data = data)
summary(linear_relationship)

# BOX PLOT
plot(month_released, aes(x = as.factor(summer), y = streams_millions)) +
  geom_boxplot() +
  labs(title = "Box Plot of Streams by",
       x = "Month Released",
       y = "Streams") +
  theme_minimal()

library(readr)
library(dplyr)
library(ggplot2)

data <- read_csv("data.csv")
dim(data)
names(data)
summary(data)

# Convert streams into millions
data$streams_millions <- data$streams / 1000000

summary(data$streams_millions)
sd(data$streams_millions, na.rm = TRUE)

# create dummmy for summer
data <- data |>
  mutate(summer = ifelse(month_released > 5 & month_released < 9, 1, 0))
table(data$summer)

# Linear regression (predicting streams_millions from summer)
linear_relationship <- lm(streams_millions ~ as.factor(summer), data = data)
summary(linear_relationship)

# Box plot
ggplot(data, aes(x = as.factor(summer), y = streams_millions)) +
  geom_boxplot() +
  labs(title = "Box Plot of Streams by Summer Release",
       x = "Summer Release (0 = No, 1 = Yes)",
       y = "Streams (in Millions)") +
  theme_minimal()


