# Predicting D&D Monster Hit Points

A statistics course project (STAT 481) in R that uses multiple linear regression to find which characteristics best predict the hit points (HP) of 401 Dungeons & Dragons 5th Edition monsters.

This was a two-person project with equal contributions.

## Skills demonstrated

- **Multiple linear regression in R:** modeled HP from size, armor class, legendary status and ability scores
- **Multicollinearity analysis:** used variance inflation factors (VIF) to remove five overlapping predictors
- **Regression diagnostics:** checked residual plots and Q-Q plots, and ran Durbin-Watson and Shapiro-Wilk tests
- **Data transformation:** used the Box-Cox procedure to guide a square-root transformation of HP
- **Hypothesis testing:** interpreted the overall F-test and individual t-tests
- **Model selection:** applied backward elimination using AIC
- **Influence analysis:** identified high-leverage observations

## Results

The final model explains **78.7%** of the variation in the square root of HP (R² = 0.787, adjusted R² = 0.784):

```
sqrt(HP) = -4.8662 + 0.8629(size) + 0.4209(ac) + 2.7976(legendary)
           + 0.3181(str) - 0.0714(dex) + 0.1793(wis)
```

- Strength, armor class and legendary status had the largest t-statistics.
- Dexterity was not significant at the 0.03 level (p = 0.086), but backward elimination kept all six predictors.
- The transformation brought the residuals closer to normal (Shapiro-Wilk W rose from 0.917 to 0.971).
- The same 10 monsters were high-leverage points in both the initial and final models.

These figures come from the original project report.

## Limitations

- After the transformation, the residuals still failed the normality and independence tests and showed some curvature, so the p-values should be read with caution.
- Challenge rating was removed because of its high VIF (37.3), so its predictive value was not tested on its own.
- The model was not tested on held-out data.

## Run it

The dataset is not included. The script expects `STAT481Data.csv` in this folder, with these columns:

`hp`, `cr`, `size`, `ac`, `legendary`, `str`, `dex`, `con`, `int`, `wis`, `cha`, `proficiency_bonus`

`size` is coded 0 for small and 1 for large. `legendary` is coded 0 for no and 1 for yes.

```r
install.packages(c("car", "lmtest", "MASS"))
source("analysis.R")
```
