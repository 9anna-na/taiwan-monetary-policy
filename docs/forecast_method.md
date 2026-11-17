# Four-quarter level-update sensitivity

This is a discussion framework, not a validated statistical forecast. The policy stance remains open.

## Published reference

Use the dated DGBAS quarterly GDP and CPI forecasts, preserving the source vintage. Its price table includes quarterly CPI projections. Do not replace these with copies of annual forecasts. Plot observed values as solid lines and future projections as dashed lines.

## Updating a GDP level surprise

1. Measure the difference between a newly observed Q3 real GDP level and the previous Q3 forecast as a relative level gap.
2. At future horizon h, multiply the old forecast level by `1 + gap * rho**h`.
3. Calculate year-on-year growth using the relevant year-earlier level. Update that denominator when the year-earlier quarter now has an observation.

`rho` measures persistence of the relative level gap. Zero represents immediate disappearance, one a constant level gap, and a middle value partial persistence. Any chosen middle value is judgmental unless estimated and validated. These cases do not carry probabilities and are not a statistical confidence interval.

Year-on-year growth can decline because the previous year's level was revised upward. That arithmetic does not establish a recession or a weakening quarter-on-quarter trend. Inspect seasonally adjusted dynamics separately.

## Inflation and joint scenarios

Retaining an official quarterly CPI path is an explicit reference choice, not proof that it remains optimal. A separately specified CPI offset is a sensitivity input, not an estimated effect of output growth. Cross-institution annual forecast dispersion is at most a rough stress-size reference, not a quarterly error distribution.

The numerical sensitivity does not identify policy-rate effects. Stronger output driven by supply expansion need not raise inflation, and adverse supply shocks can lower output while raising inflation. Joint scenario assumptions require an economic explanation.

## Before presentation

- Check current release dates and update new official projections before presenting.
- Explain GDP composition and the evidence supporting persistence assumptions.
- Distinguish an official reference path, a judgmental adjustment and an estimated model.
- Keep local raw data, derived extracts and source binaries outside git pending redistribution review.
