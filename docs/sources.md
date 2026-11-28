# Sources for the 27 November 2026 outlook

Rates are quarterly year-over-year percentage changes. Official statistics are from the Directorate-General of Budget, Accounting and Statistics (DGBAS), Executive Yuan, Taiwan. The P3 team calculated the adjustments, regression results and charts.

| Release | Role in the analysis |
|---|---|
| [DGBAS, 14 August 2026](https://eng.dgbas.gov.tw/News_Content.aspx?n=4438&s=236587) | Quarterly GDP growth and levels and the August CPI path. The GDP model uses this forecast as its starting point. |
| [DGBAS, 30 October 2026](https://www.stat.gov.tw/News_Content.aspx?n=2677&s=236826) | First Q3 GDP growth estimate and observed output level used to calculate the surprise. |
| [DGBAS, 27 November 2026](https://eng.dgbas.gov.tw/News_Content.aspx?n=4438&s=236908) | Official November GDP and CPI forecast comparisons (Tables 1-1 and 2). |
| [DGBAS, October CPI release](https://www.stat.gov.tw/News_Content.aspx?n=2668&s=236836) | Monthly headline and core inflation for economic context. The AR(1) uses quarterly headline inflation. |
| [CBC policy decision](https://www.cbc.gov.tw/tw/cp-302-192864-4319f-1.html) and [economic outlook](https://www.cbc.gov.tw/tw/cp-302-192867-c17a7-1.html) | Policy-rate context and economic transmission. |

## Historical data

Each GDP row in [the R script](../scripts/P3_forecast.R) includes the DGBAS `outlook_id` for its forecast release. To open a release, substitute that ID for the final number in [this historical release URL](https://eng.dgbas.gov.tw/News_Content.aspx?n=4438&s=212090). The [one-quarter source crosswalk](https://github.com/9anna-na/taiwan-monetary-policy/blob/0b056f6de47a7cea02c394cdcd807d72f40d14c0/scripts/estimate_gdp_gap.R) also records the corresponding advance-release IDs.

The CPI history combines Table 2 from DGBAS releases [212144](https://eng.dgbas.gov.tw/News_Content.aspx?n=4438&s=212144), [233686](https://eng.dgbas.gov.tw/News_Content.aspx?n=4438&s=233686) and [236908](https://eng.dgbas.gov.tw/News_Content.aspx?n=4438&s=236908). The embedded series spans 2019 Q1–2026 Q3. It combines multiple release vintages.

DGBAS provides attribution and reuse terms in its [open data statement](https://eng.dgbas.gov.tw/cp.aspx?n=4057). The [Bank of Canada participant guidelines](https://www.bankofcanada.ca/research/engaging-with-the-research-community/governors-challenge/participant-guidelines/) informed the presentation format.

The optional `scripts/collect.py` utility downloads selected August GDP and October CPI workbooks for local inspection. The final R script runs independently of that utility.
