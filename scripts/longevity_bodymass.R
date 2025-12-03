setwd("C:/Users/hp/Documents/Analysis_Evo")
dir()

# Load the package
#install.packages("readxl")
library(readxl)
t <- read_excel("Mammal_evo_longevity.xlsx")
str(t)
head(t)
############################################################################
install.packages("ggplot2")
library(ggplot2)
library(tidyr)
library(dplyr)

# Load data
df <- read_excel("Mammal_evo_longevity.xlsx")

# Log-transform
df <- df %>%
  mutate(log_mass = log10(body_mass),
         log_lifespan = log10(longevity))

# Stratified regression plots
ggplot(df, aes(x = log_mass, y = log_lifespan, color = group)) +
  geom_point(size = 2) +
  geom_smooth(method = "lm", se = FALSE) +
  theme_minimal() +
  labs(title = "Stratified Regression of Longevity vs Body Mass by Evolutionary Group",
       x = "Log10 Body Mass (g)",
       y = "Log10 Longevity (years)")


ggsave("longevity_plot.pdf", plot = pp, width = 8, height = 6)


###########################################################
model <- lm(log_lifespan ~ log_mass * group, data = df)
summary(model)


############################
#plot interactions

library(ggplot2)

ggplot(df, aes(x = log_mass, y = log_lifespan, color = group)) +
  geom_point(size = 2) +
  geom_smooth(method = "lm", se = FALSE, aes(group = group)) +
  theme_minimal() +
  labs(title = "Body Mass vs Longevity by Evolutionary Group",
       x = "Log10 Body Mass (g)",
       y = "Log10 Longevity (years)")


########################


library(dplyr)
df %>% group_by(group) %>%
  do(model = summary(lm(log_lifespan ~ log_mass, data = .)))

########################

library(dplyr)
install.packages("rlang")

install.packages("broom")
library(broom)

df %>%
  group_by(group) %>%
  do(tidy(lm(log_lifespan ~ log_mass, data = .)))


#################################################

#Get R-squared and model fit statistics

df %>%
  group_by(group) %>%
  summarise(
    model = list(lm(log_lifespan ~ log_mass, data = .)),
    summary = list(summary(model[[1]]))
  ) %>%
  mutate(r_squared = sapply(summary, function(x) x$r.squared),
         adj_r_squared = sapply(summary, function(x) x$adj.r.squared),
         intercept = sapply(model, function(x) coef(x)[1]),
         slope = sapply(model, function(x) coef(x)[2]))


#####################################################

models <- df %>%
  group_by(group) %>%
  group_map(~ summary(lm(log_lifespan ~ log_mass, data = .x)))

names(models) <- unique(df$group)
models

models$ellsm
models$bmal
models$typical


############################################



model_typical <- lm(log10_lifespan ~ log10_mass, data = df[df$group == "typical", ])
model_ellsm   <- lm(log10_lifespan ~ log10_mass, data = df[df$group == "ellsm", ])
model_bmal    <- lm(log10_lifespan ~ log10_mass, data = df[df$group == "bmal", ])
