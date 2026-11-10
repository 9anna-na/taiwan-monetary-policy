# Taiwan Monetary Policy Outlook

Research workspace for a four-quarter outlook for Taiwan's real GDP growth and CPI inflation. The policy recommendation will follow the analysis; no rate decision is assumed in advance.

## Current stage

Forecasting framework and source inventory established. Historical data collection, model estimation and numerical scenario calibration remain in progress.

## Research design

- Proposed horizon: 2026Q4–2027Q3, including a nowcast for 2026Q4.
- Initial information cutoff: 2026-11-10.
- Targets: quarterly real GDP growth and year-on-year growth of the quarterly average CPI index.
- Use dated published projections as benchmarks and document adjustments based on newer evidence.
- Evaluate baseline, stronger-demand and weaker-demand scenarios; examine supply-cost risks separately where relevant.
- Consider an AR benchmark after obtaining sufficient historical data. A predictive model does not establish the causal effect of a policy-rate change.

## Local data workflow

```bash
python -m pip install -r requirements.txt
python scripts/collect.py
```

This downloads five dated DGBAS tables to ignored local folders and extracts GDP and CPI CSVs. These tables do not provide a complete long-run modeling sample. The August GDP release contains both actual observations and forecasts; the October CPI tables are a monthly snapshot.

## Sources and redistribution

See [source inventory](docs/sources.md). This repository distributes original code and research design only. Official spreadsheets, PDFs, images, extracted datasets and generated reports are excluded while their redistribution terms are unverified. Access to a public website is not treated as permission to redistribute all its contents. Consult each provider's terms before sharing downloaded data.

No course handouts, group documents, personal information or credentials are included. No broad license is assigned to third-party source materials.
