# Forecast methods and policy scenarios

Forecast date: 27 November 2026. The four target quarters run from 2026 Q4 through 2027 Q3. Rates in the charts are year-over-year changes in percent.

## Real GDP growth

DGBAS forecast Q3 growth of 11.42% in August. Its October advance estimate was 14.36%. In levels, the advance estimate exceeded the August projection by 2.63% (7,484,615 / 7,292,541 − 1). The team asks how much of a surprise of this size historically carried into future quarters.

For each historical pair, take both growth forecasts from the same DGBAS release and compare each with the corresponding first published GDP growth estimate. With growth rates in percent, the historical gap is `(100 + first estimate) / (100 + forecast) − 1`. This growth-factor ratio approximates a relative level gap; revisions to prior-year GDP can make the two measures differ.

For each horizon h, regress the target gap on the origin gap without an intercept. A zero origin gap therefore implies zero adjustment. Apply each fitted slope separately to the observed Q3 level surprise:

```
team growth[h] = (100 + August growth[h]) × (1 + slope[h] × Q3 surprise) − 100
```

| Quarters ahead | Historical pairs | Estimated slope |
|---:|---:|---:|
| 1 | 38 | 1.82 |
| 2 | 15 | 2.14 |
| 3 | 9 | 2.45 |
| 4 | 4 | −0.26 |

This calculation updates the August forecast once. The November DGBAS release provides a subsequent comparison. The fourth-horizon estimate rests on just four pairs.

**One-quarter hypothesis test.** Across quarterly pairs spanning 2017 Q1–2026 Q3, the slope is 1.82 (95% CI 1.37–2.27). Restricting target quarters to 2024 Q4 or earlier leaves 31 pairs and gives 1.11 (0.64–1.58). Both two-sided tests of a zero slope have p < 0.001, using Newey–West standard errors with four lags. The positive relationship persists across the two samples; the estimated size changes.

## Headline CPI inflation

Fit an AR(1) with an intercept to 31 quarterly inflation observations from 2019 Q1 to 2026 Q3 (30 consecutive pairs). In percent, predicted next-quarter inflation equals **0.311 + 0.855 × current inflation**. Start from the observed 2.44% in 2026 Q3 and feed each unrounded forecast into the next step. This gives 2.40%, 2.36%, 2.33% and 2.30%. The model assumes that quarterly persistence continues and has no separate energy-price or wage input.

The two-sided OLS tests against zero give p = 0.096 for the intercept and p < 0.001 for the slope. An expanding-window backtest using the assembled historical series compares the AR(1) with repeating the last observation. Mean absolute errors are in percentage points.

| Quarters ahead | Forecasts tested | AR(1) | Last observation |
|---:|---:|---:|---:|
| 1 | 11 | 0.319 | 0.311 |
| 2 | 10 | 0.467 | 0.471 |
| 3 | 9 | 0.558 | 0.582 |
| 4 | 8 | 0.642 | 0.684 |

## What would change the recommendation?

| Scenario | Evidence and implication |
|---|---|
| Baseline | Near-term growth remains strong and inflation eases. Hold the rediscount rate at 2.00% at this meeting. |
| Stronger demand | Export and investment gains lift wages and household spending. Sustained increases in core and services inflation would strengthen the case for a hike. |
| Weaker demand | Falling orders and investment weaken jobs and household spending. A cut becomes more plausible if core inflation eases as well. |

These alternatives are qualitative. The forecasting models do not estimate the causal effects of a change in policy rates.
