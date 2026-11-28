# Taiwan monetary policy outlook, 27 November 2026. Run from the repository root.
# Embedded DGBAS inputs are documented in docs/sources.md. Growth rates are YoY (%).
d <- read.csv(text = "origin,target_horizon,origin_forecast,origin_advance,target_forecast,target_advance,outlook_id
2017Q1,1,2.45,2.56,2.29,2.1,212090
2017Q2,1,2.14,2.1,1.87,3.11,212648
2017Q3,1,1.89,3.11,1.8,3.28,212623
2017Q4,1,2.3,3.28,2.28,3.04,212558
2018Q1,1,2.77,3.04,2.9,3.29,212665
2018Q2,1,3.08,3.29,2.33,2.28,212009
2018Q3,1,2.36,2.28,2.09,1.76,211962
2018Q4,1,2.02,1.76,2.28,1.72,212606
2019Q1,1,1.82,1.72,1.99,2.41,212603
2019Q2,1,1.78,2.41,2.39,2.91,212360
2019Q3,1,2.67,2.91,2.9,3.38,212658
2019Q4,1,3.04,3.38,3.02,1.54,212276
2020Q1,1,1.8,1.54,2.5,-0.73,212409
2020Q2,1,0.5,-0.73,1.96,3.33,212508
2020Q3,1,2.01,3.33,2.56,4.94,212084
2020Q4,1,3.28,4.94,5.08,8.16,212144
2021Q1,1,6.2,8.16,7.16,7.47,212331
2021Q2,1,6.93,7.47,3.33,3.8,212449
2021Q3,1,3.31,3.8,4.01,4.88,211956
2021Q4,1,4.15,4.88,2.79,3.06,212194
2022Q1,1,3.0,3.06,4.54,3.08,212132
2022Q2,1,3.31,3.08,4.81,4.1,226805
2022Q3,1,4.71,4.1,3.53,-0.86,226808
2022Q4,1,1.52,-0.86,1.1,-3.02,230179
2023Q1,1,-1.2,-3.02,2.73,1.45,230928
2023Q2,1,1.82,1.45,3.18,2.32,231439
2023Q3,1,2.54,2.32,5.59,5.12,231926
2023Q4,1,5.22,5.12,5.94,6.51,234602
2024Q1,1,5.92,6.51,4.55,5.09,233048
2024Q2,1,5.18,5.09,3.01,3.97,233393
2024Q3,1,3.21,3.97,1.12,1.84,233686
2024Q4,1,1.72,1.84,1.86,5.37,232644
2025Q1,1,3.46,5.37,3.3,7.96,234638
2025Q2,1,5.23,7.96,0.8,7.64,234954
2025Q3,1,2.91,7.64,1.72,12.68,235211
2025Q4,1,7.91,12.68,5.96,13.69,235533
2026Q1,1,11.46,13.69,9.3,12.92,235721
2026Q2,1,10.83,12.92,9.44,14.36,236299
2017Q1,2,2.45,2.56,2.45,3.11,212090
2018Q4,2,2.02,1.76,2.18,2.41,212606
2019Q4,2,3.04,3.38,2.85,-0.73,212276
2021Q1,2,6.2,8.16,3.19,3.8,212331
2021Q4,2,4.15,4.88,3.97,3.08,212194
2022Q1,2,3.0,3.06,5.09,4.1,212132
2022Q2,2,3.31,3.08,4.29,-0.86,226805
2023Q1,2,-1.2,-3.02,2.25,2.32,230928
2023Q2,2,1.82,1.45,5.77,5.12,231439
2024Q2,2,5.18,5.09,1.39,1.84,233393
2024Q3,2,3.21,3.97,1.89,5.37,233686
2025Q1,2,3.46,5.37,3.18,7.64,234638
2025Q2,2,5.23,7.96,1.19,12.68,234954
2025Q4,2,7.91,12.68,4.21,12.92,235533
2026Q1,2,11.46,13.69,7.76,14.36,235721
2018Q4,3,2.02,1.76,2.53,2.91,212606
2019Q4,3,3.04,3.38,2.65,3.33,212276
2021Q1,3,6.2,8.16,2.44,4.88,212331
2021Q4,3,4.15,4.88,4.89,4.1,212194
2022Q1,3,3.0,3.06,4.94,-0.86,212132
2023Q1,3,-1.2,-3.02,4.55,5.12,230928
2024Q3,3,3.21,3.97,2.88,7.96,233686
2025Q1,3,3.46,5.37,2.69,12.68,234638
2025Q4,3,7.91,12.68,2.39,14.36,235533
2018Q4,4,2.02,1.76,2.64,3.38,212606
2019Q4,4,3.04,3.38,2.38,4.94,212276
2021Q4,4,4.15,4.88,4.86,-0.86,212194
2024Q3,4,3.21,3.97,3.61,7.64,233686")
gap <- function(a, f) (100 + a) / (100 + f) - 1
d$x <- with(d, gap(origin_advance, origin_forecast))
d$y <- with(d, gap(target_advance, target_forecast))
b <- sapply(split(d, d$target_horizon), function(z) unname(coef(lm(y ~ 0 + x, z))))
aug <- c(5.37, 5.43, 6.48, 5.94)
nov <- c(10.42, 8.53, 7.19, 5.55)
model <- (100 + aug) * (1 + b * (7484615 / 7292541 - 1)) - 100
print(data.frame(h = 1:4, n = as.integer(table(d$target_horizon)), b, aug, model, nov))

# November 2026 presentation. Standalone base R; use Source in RStudio.
# The team updates August forecasts. November is a comparison, never updated again.
out <- "P3_results"
dir.create(out, showWarnings = FALSE)
quarters <- c("2026 Q4", "2027 Q1", "2027 Q2", "2027 Q3")
gdp <- data.frame(quarter = quarters, pairs = as.integer(table(d$target_horizon)),
                  beta = as.numeric(b), august = aug, november = nov, team = as.numeric(model))

# GDP hypothesis H0: one-quarter slope = 0. Bartlett HAC with four lags,
# no prewhitening, n/(n-1) finite-sample adjustment and t reference.
gdp_test <- function(rows) {
  rows <- rows[order(rows$origin), ]
  fit <- lm(y ~ 0 + x, data = rows)
  n <- nrow(rows)
  slope <- unname(coef(fit)[1])
  score <- rows$x * residuals(fit)
  variance_sum <- sum(score^2)
  for (lag in 1:4) {
    cross <- sum(tail(score, -lag) * head(score, -lag))
    variance_sum <- variance_sum + 2 * (1 - lag / 5) * cross
  }
  se <- sqrt(variance_sum * n / (n - 1)) / sum(rows$x^2)
  margin <- qt(.975, n - 1) * se
  data.frame(pairs = n, beta = slope, se = se, t = slope / se,
             lower = slope - margin, upper = slope + margin,
             p_value = 2 * pt(-abs(slope / se), n - 1))
}
one <- subset(d, target_horizon == 1)
# Last origin 2024Q3 implies last target 2024Q4.
gdp_tests <- rbind(full = gdp_test(one),
                   through_2024 = gdp_test(subset(one, origin <= "2024Q3")))
print(gdp_tests)
write.csv(gdp_tests, file.path(out, "GDP_tests.csv"))
# Quarterly headline CPI inflation (YoY, %), 2019Q1-2026Q3.
# DGBAS Table 2, releases 212144, 233686, 236908 (different vintages).
inflation <- c(0.33, 0.81, 0.41, 0.7, 0.54, -0.97, -0.48, -0.04, 0.8, 2.12, 2.28, 2.67, 2.81, 3.44, 2.93, 2.6, 2.61, 2.04, 2.45, 2.88, 2.34, 2.2, 2.23, 1.96, 2.21, 1.65, 1.46, 1.32, 1.23, 2.15, 2.44)
forecast_ar1 <- function(z, h=4) {
  fit <- lm(z[-1] ~ head(z, -1))
  path <- numeric(h)
  last <- tail(z, 1)
  for (i in seq_len(h)) {
    last <- unname(coef(fit)[1] + coef(fit)[2] * last)
    path[i] <- last
  }
  path
}
print(round(forecast_ar1(inflation), 2))
# Expanding-window backtest from 2023Q4 origin, using available historical vintages.
for (h in 1:4) {
  origins <- 20:(length(inflation)-h)
  err <- sapply(origins, function(i) forecast_ar1(inflation[1:i],h)[h]-inflation[i+h])
  naive <- inflation[origins]-inflation[origins+h]
  print(c(h=h,n=length(origins),ar_mae=mean(abs(err)),naive_mae=mean(abs(naive))))
}

# CPI: two-sided OLS t tests of intercept = 0 and lag coefficient = 0.
cpi_fit <- lm(tail(inflation, -1) ~ head(inflation, -1))
cpi_tests <- cbind(coef(summary(cpi_fit)), confint(cpi_fit))
rownames(cpi_tests) <- c("Intercept", "Prior quarter inflation")
print(cpi_tests)
write.csv(cpi_tests, file.path(out, "CPI_tests.csv"))
cpi <- data.frame(quarter = quarters, august = c(2.40, 2.38, 1.90, 1.69),
                  november = c(2.45, 2.46, 1.98, 1.74), team = forecast_ar1(inflation))
write.csv(gdp, file.path(out, "GDP_forecasts.csv"), row.names = FALSE)
write.csv(cpi, file.path(out, "CPI_forecasts.csv"), row.names = FALSE)

draw_outlook <- function(data, title, unit, filename, show_pairs = FALSE) {
  png(file.path(out, filename), width = 1500, height = 850, res = 145)
  on.exit(dev.off())
  par(mar = c(5, 5, 4.5, 1), las = 1)
  q <- seq_len(nrow(data))
  limits <- range(data$august, data$november, data$team)
  pad <- diff(limits)
  plot(q, data$team, type = "n", ylim = limits + c(-.22, .32) * pad,
       xlim = c(.85, 4.15), xaxt = "n", bty = "l", xlab = "", ylab = unit, main = title)
  axis(1, at = q, labels = data$quarter)
  lines(q, data$august, type = "o", pch = 1, lty = 3, col = "gray55", lwd = 2)
  lines(q, data$november, type = "o", pch = 0, lty = 2, col = "gray25", lwd = 2)
  team_line <- if (show_pairs) 0 else 1
  lines(q, data$team, type = "o", pch = 16, lty = team_line, col = "#007C83", lwd = 2)
  if (show_pairs) mtext(paste("Historical pairs, in quarter order:",
                              paste(data$pairs, collapse = ", ")), side = 1, line = 3)
  legend("top", c("Team forecast", "DGBAS (Aug 2026)", "DGBAS (Nov 2026)"),
         horiz = TRUE, bty = "n", cex = .8, lwd = 2, pch = c(16, 1, 0),
         lty = c(team_line, 3, 2), col = c("#007C83", "gray55", "gray25"))
}
draw_outlook(gdp, "Taiwan real GDP growth outlook", "Real GDP growth (% YoY)", "GDP.png", TRUE)
draw_outlook(cpi, "Taiwan inflation outlook", "Headline CPI inflation (% YoY)", "CPI.png")
message("Saved charts and tables to ", normalizePath(out))
