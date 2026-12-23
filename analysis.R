# Predicting D&D 5th Edition monster hit points with multiple linear regression.
# Requires STAT481Data.csv in the working directory.

library(car)
library(lmtest)
library(MASS)

data <- read.csv("STAT481Data.csv")

# Multicollinearity check ------------------------------------------------------
vif_model <- lm(hp ~ cr + size + ac + legendary + str + dex + con + int + wis +
                  cha + proficiency_bonus,
                data = data)
print(vif(vif_model))
model_initial <- lm(hp ~ size + ac + legendary + str + dex + wis, data = data)

# Assumption checks on the initial model ---------------------------------------
par(mfrow = c(2, 2))
plot(model_initial)
print(dwtest(model_initial))
print(shapiro.test(residuals(model_initial)))

# Box-Cox transformation -------------------------------------------------------
bc <- boxcox(model_initial)
lambda_best <- bc$x[which.max(bc$y)]
print(lambda_best)
data$hp_transformed <- sqrt(data$hp)

# Assumption checks on the transformed model -----------------------------------
model_transformed <- lm(hp_transformed ~ size + ac + legendary + str + dex + wis,
                        data = data)

par(mfrow = c(2, 2))
plot(model_transformed)
print(dwtest(model_transformed))
print(shapiro.test(residuals(model_transformed)))

# Hypothesis tests -------------------------------------------------------------
print(summary(model_transformed))
print(anova(model_transformed))

# Backward elimination ---------------------------------------------------------
step_model <- step(model_transformed, direction = "backward")
print(summary(step_model))
print(coef(step_model))

# High-leverage points ---------------------------------------------------------
lev_initial <- hatvalues(model_initial)
lev_best <- hatvalues(step_model)
cutoff_initial <- 3 * (length(coef(model_initial)) / nrow(data))
cutoff_best <- 3 * (length(coef(step_model)) / nrow(data))
high_initial <- which(lev_initial > cutoff_initial)
high_best <- which(lev_best > cutoff_best)

print(high_initial)
print(high_best)
