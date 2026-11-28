# Taiwan monetary policy outlook

**Recommendation for the next meeting, 27 November 2026.** Hold Taiwan’s central bank rediscount rate at **2.00% (0 basis points)**. Our model and the November official outlook both put near-term growth around 10.4%. Both project lower inflation by 2027 Q3, although our model shows a slower decline.

| Year-over-year change (%) | 2026 Q4 | 2027 Q1 | 2027 Q2 | 2027 Q3 |
|---|---:|---:|---:|---:|
| Real GDP growth, team | 10.43 | 11.37 | 13.36 | 5.21 |
| Real GDP growth, DGBAS November | 10.42 | 8.53 | 7.19 | 5.55 |
| Headline CPI inflation, team | 2.40 | 2.36 | 2.33 | 2.30 |
| Headline CPI inflation, DGBAS November | 2.45 | 2.46 | 1.98 | 1.74 |

![Real GDP growth forecasts](P3_results/GDP.png)

The team estimates each GDP horizon separately. Only nine historical pairs inform 2027 Q2 and four inform Q3, so the later points warrant more caution.

![Headline CPI inflation forecasts](P3_results/CPI.png)

By 2027 Q3, our inflation forecast is 0.56 percentage points above the November DGBAS forecast. Both paths support waiting at this meeting. The team would reassess if price pressures spread or weaker growth reaches household spending and employment.

## Reproduce the results

Open R or RStudio in the repository root and run:

```r
source("scripts/P3_forecast.R")
```

The script includes the inputs and uses base R. It writes the two charts, four-quarter forecasts and hypothesis tests to `P3_results/` and prints the inflation backtest in the console.

[Forecast code](scripts/P3_forecast.R) · [Methods and scenarios](docs/forecast_method.md) · [Official data sources](docs/sources.md)

| Output | GDP | CPI |
|---|---|---|
| Quarterly forecasts | [GDP table](P3_results/GDP_forecasts.csv) | [CPI table](P3_results/CPI_forecasts.csv) |
| Coefficients and hypothesis tests | [GDP tests](P3_results/GDP_tests.csv) | [CPI tests](P3_results/CPI_tests.csv) |
