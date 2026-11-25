# Taiwan GDP forecast misses | information through 2026-11-25
# Source this file in RStudio. Uses only base R.
# One row per quarterly forecast vintage. Both forecasts in a row come
# from the SAME outlook (Table 1-1, real GDP YoY); actuals are separate
# first advance releases. Last three columns are DGBAS release identifiers.
pairs <- read.csv(text = "quarter,next_quarter,fc,adv,fc_next,adv_next,outlook_id,advance_id,next_advance_id
2017Q1,2017Q2,2.45,2.56,2.29,2.1,212090,212312,212071
2017Q2,2017Q3,2.14,2.1,1.87,3.11,212648,212071,212078
2017Q3,2017Q4,1.89,3.11,1.8,3.28,212623,212078,212314
2017Q4,2018Q1,2.3,3.28,2.28,3.04,212558,212314,212426
2018Q1,2018Q2,2.77,3.04,2.9,3.29,212665,212426,212541
2018Q2,2018Q3,3.08,3.29,2.33,2.28,212009,212541,212638
2018Q3,2018Q4,2.36,2.28,2.09,1.76,211962,212638,212505
2018Q4,2019Q1,2.02,1.76,2.28,1.72,212606,212505,212040
2019Q1,2019Q2,1.82,1.72,1.99,2.41,212603,212040,212576
2019Q2,2019Q3,1.78,2.41,2.39,2.91,212360,212576,212433
2019Q3,2019Q4,2.67,2.91,2.9,3.38,212658,212433,212430
2019Q4,2020Q1,3.04,3.38,3.02,1.54,212276,212430,212286
2020Q1,2020Q2,1.8,1.54,2.5,-0.73,212409,212286,212057
2020Q2,2020Q3,0.5,-0.73,1.96,3.33,212508,212057,211980
2020Q3,2020Q4,2.01,3.33,2.56,4.94,212084,211980,212001
2020Q4,2021Q1,3.28,4.94,5.08,8.16,212144,212001,212291
2021Q1,2021Q2,6.2,8.16,7.16,7.47,212331,212291,212524
2021Q2,2021Q3,6.93,7.47,3.33,3.8,212449,212524,212353
2021Q3,2021Q4,3.31,3.8,4.01,4.88,211956,212353,212283
2021Q4,2022Q1,4.15,4.88,2.79,3.06,212194,212283,212082
2022Q1,2022Q2,3.0,3.06,4.54,3.08,212132,212082,226803
2022Q2,2022Q3,3.31,3.08,4.81,4.1,226805,226803,229960
2022Q3,2022Q4,4.71,4.1,3.53,-0.86,226808,229960,230701
2022Q4,2023Q1,1.52,-0.86,1.1,-3.02,230179,230701,231234
2023Q1,2023Q2,-1.2,-3.02,2.73,1.45,230928,231234,231828
2023Q2,2023Q3,1.82,1.45,3.18,2.32,231439,231828,232497
2023Q3,2023Q4,2.54,2.32,5.59,5.12,231926,232497,232968
2023Q4,2024Q1,5.22,5.12,5.94,6.51,234602,232968,233296
2024Q1,2024Q2,5.92,6.51,4.55,5.09,233048,233296,233591
2024Q2,2024Q3,5.18,5.09,3.01,3.97,233393,233591,234077
2024Q3,2024Q4,3.21,3.97,1.12,1.84,233686,234077,234503
2024Q4,2025Q1,1.72,1.84,1.86,5.37,232644,234503,234859
2025Q1,2025Q2,3.46,5.37,3.3,7.96,234638,234859,235154
2025Q2,2025Q3,5.23,7.96,0.8,7.64,234954,235154,235317
2025Q3,2025Q4,2.91,7.64,1.72,12.68,235211,235317,235720
2025Q4,2026Q1,7.91,12.68,5.96,13.69,235533,235720,236205
2026Q1,2026Q2,11.46,13.69,9.3,12.92,235721,236205,236529
2026Q2,2026Q3,10.83,12.92,9.44,14.36,236299,236529,236827", stringsAsFactors = FALSE)
release_url <- function(id) paste0("https://eng.dgbas.gov.tw/News_Content.aspx?n=4438&s=", id)
pairs$outlook <- release_url(pairs$outlook_id)
pairs$actual_source <- release_url(pairs$advance_id)
pairs$next_actual_source <- release_url(pairs$next_advance_id)
# Level-equivalent gap using published growth factors, in percent.
# Using growth factors normalizes different benchmark years. Differences
# in prior-year revisions can make this differ from a raw GDP level ratio.
gap <- function(actual, forecast) 100 * ((100 + actual) / (100 + forecast) - 1)
pairs$x <- with(pairs, gap(adv, fc))
pairs$y <- with(pairs, gap(adv_next, fc_next))
# Match the old rule's zero intercept. Estimate one quarter ahead only.
fit <- lm(y ~ 0 + x, data = pairs)
older <- subset(pairs, next_quarter < "2025Q1")
b <- unname(coef(fit)[1])
b_older <- unname(coef(lm(y ~ 0 + x, data = older))[1])
print(c(full_sample = b, through_2024 = b_older))
print(coef(lm(y ~ x, data = pairs))) # sensitivity allowing a constant
# First 12 pairs for training, then expand after each observed outcome.
test <- 13:nrow(pairs)
error <- sapply(test, function(i) {
  train <- pairs[seq_len(i-1), ]
  b_then <- coef(lm(y ~ 0 + x, data = train))[[1]]
  pairs$y[i] - pairs$x[i] * c(estimated = b_then, half = 0.5, full = 1, no_update = 0)
})
print(sqrt(rowMeans(error^2))) # RMSE in percentage points of the gap
# 2026Q4 conditional calculations; no power-of-b extrapolation.
q3_gap <- 7484615 / 7292541 - 1
q4_growth <- function(slope) 100 * (7479098 * (1 + q3_gap * slope) / 7097849 - 1)
print(round(q4_growth(c(half = 0.5, earlier_sample = b_older, full_sample = b)), 2))
# Optional: View(pairs) to inspect the inputs and release links.
