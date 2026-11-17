"""A transparent level-update sensitivity, not an estimated forecasting model.

Usage: python scripts/scenario.py local_inputs.json outputs/scenario.json
Required JSON keys: old_q3_level, observed_q3_level, future_levels,
prior_year_levels, rho, cpi_reference, cpi_offset_pp.
The four horizons start in Q4. Horizon four's year-earlier denominator is
the newly observed Q3 level, rather than its earlier forecast.
"""
import json
from pathlib import Path
import sys


def update_path(old_q3_level, observed_q3_level, future_levels,
                prior_year_levels, rho, cpi_reference, cpi_offset_pp=0):
    if not 0 <= rho <= 1:
        raise ValueError('rho must lie between zero and one')
    if any(len(x) != 4 for x in [future_levels, prior_year_levels, cpi_reference]):
        raise ValueError('Exactly four quarterly observations are required')
    if min(old_q3_level, observed_q3_level, *future_levels, *prior_year_levels) <= 0:
        raise ValueError('GDP levels must be strictly positive')
    gap = observed_q3_level / old_q3_level - 1
    result = []
    for h, (level, denominator, inflation) in enumerate(
            zip(future_levels, prior_year_levels, cpi_reference), 1):
        adjusted = level * (1 + gap * rho ** h)
        if h == 4:
            denominator = observed_q3_level
        result.append({'horizon': h, 'gdp_level': adjusted,
                       'yoy_denominator': denominator,
                       'gdp_yoy_pct': (adjusted / denominator - 1) * 100,
                       'cpi_yoy_pct': inflation + cpi_offset_pp})
    return result


def main():
    if len(sys.argv) != 3:
        raise SystemExit(__doc__)
    inputs = json.loads(Path(sys.argv[1]).read_text())
    result = update_path(**inputs)
    output = Path(sys.argv[2]); output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
