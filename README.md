# Taiwan monetary policy outlook

**Forecast date: 27 November 2026.** Our team recommends holding the CBC rediscount rate at 2.00% at this meeting. Both forecasts point to strong near-term growth and lower inflation by 2027 Q3. Our inflation model projects a slower decline than the November official forecast.

| Year-over-year change (%) | 2026 Q4 | 2027 Q1 | 2027 Q2 | 2027 Q3 |
|---|---:|---:|---:|---:|
| Real GDP, team | 10.43 | 11.37 | 13.36 | 5.21 |
| Real GDP, DGBAS November | 10.42 | 8.53 | 7.19 | 5.55 |
| Headline CPI, team | 2.40 | 2.36 | 2.33 | 2.30 |
| Headline CPI, DGBAS November | 2.45 | 2.46 | 1.98 | 1.74 |

## Reproduce the presentation

Run the following from the repository root in RStudio. Only base R is required. The script includes its inputs, prints the estimates and CPI backtest, and writes two PNG charts and four CSV tables to P3_results.

```r
source("scripts/P3_forecast.R")
```

[Forecast script](scripts/P3_forecast.R) · [Charts and tables](P3_results)

**GDP.** We adjust the August baseline using the October Q3 GDP surprise. We fit a separate slope without an intercept for each horizon, using 38, 15, 9 and 4 historical forecast pairs. The November forecast is a subsequent comparison. The next-quarter slope is 1.82 in the full sample and 1.11 through 2024 Q4. Both two-sided tests against zero use four-lag Newey–West standard errors. Longer horizons have fewer observations.

**CPI.** We estimate an AR(1) with an intercept on quarterly headline inflation from 2019 Q1 to 2026 Q3 and forecast recursively. The intercept is 0.311 (OLS p = 0.096) and the slope is 0.855 (p < 0.001). In the expanding-window backtest, the last-observation forecast had slightly lower mean absolute error at one quarter and the AR(1) had lower error at horizons two to four.

## Sources

GDP and CPI statistics are from Taiwan's Directorate-General of Budget, Accounting and Statistics (DGBAS), Executive Yuan. Forecast adjustments, statistical tests and figures are team calculations. The GDP input rows identify historical outlook releases by ID. The CPI series combines DGBAS Table 2 releases 212144, 233686 and 236908.

- [November 2026 DGBAS outlook](https://eng.dgbas.gov.tw/News_Content.aspx?n=4438&s=236908)
- [DGBAS open data statement and attribution terms](https://eng.dgbas.gov.tw/cp.aspx?n=4057)
- [Earlier source inventory](docs/sources.md)

Earlier scripts and methodology notes document prior drafts. Use P3_forecast.R and P3_results for the November 27 presentation.
