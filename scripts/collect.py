"""Download dated official tables locally; retain vintage and data status."""
import csv
from pathlib import Path
import re
import urllib.request

from openpyxl import load_workbook

ROOT = Path(__file__).resolve().parents[1]
BASE = 'https://ws.dgbas.gov.tw/001/Upload/463/relfile/10980/'
SOURCES = {
    'GDP_20260814_t1-1.xlsx': '236591/t1-1.xlsx',
    'GDP_20260814_t3-3.xlsx': '236591/t3-3.xlsx',
    'GDP_20260814_t3-4.xlsx': '236591/t3-4.xlsx',
    'CPI_202610_t1.xlsx': '236836/t11510_1.xlsx',
    'CPI_202610_t2.xlsx': '236836/t11510_2.xlsx',
}


def write_csv(path, headers, rows):
    with path.open('w', encoding='utf-8-sig', newline='') as stream:
        writer = csv.writer(stream)
        writer.writerow(headers)
        writer.writerows(rows)


def extract(raw, clean):
    gdp = []
    year = None
    sheet = load_workbook(raw / 'GDP_20260814_t1-1.xlsx', data_only=True).active
    for row in sheet.iter_rows(min_row=5, values_only=True):
        label = str(row[0] or '')
        annual = re.match(r'(\d+)年', label)
        quarter = re.match(r'第(\d)季', label)
        if annual:
            year = int(annual[1]) + 1911
            period, frequency = str(year), 'annual'
        elif quarter and year:
            period, frequency = f'{year}Q{quarter[1]}', 'quarterly'
        else:
            continue
        if not isinstance(row[5], (int, float)):
            raise ValueError(f'Unexpected GDP table structure: {label}')
        status = ('forecast' if '(f)' in label else 'preliminary' if '(p)' in label
                  else 'revised' if '(r)' in label else 'actual_at_release')
        numeric = [x if isinstance(x, (int, float)) else None for x in row[3:8]]
        gdp.append([period, frequency, numeric[0], numeric[2], numeric[3], numeric[4], status, '2026-08-14'])
    if not gdp:
        raise ValueError('No GDP observations extracted')
    write_csv(clean / 'gdp_august_vintage.csv',
              ['period', 'frequency', 'real_gdp_nsa_twd_million', 'yoy_pct', 'saqr_pct', 'saar_pct', 'status', 'release_date'], gdp)

    cpi = []
    sheet = load_workbook(raw / 'CPI_202610_t1.xlsx', data_only=True).active
    for row in sheet.iter_rows(values_only=True):
        if row[1] and isinstance(row[2], (int, float)) and isinstance(row[3], (int, float)):
            cpi.append(['2026-10', str(row[1]).strip(), *row[2:11], '2026-11-05'])
    if not cpi:
        raise ValueError('No CPI rows extracted')
    write_csv(clean / 'cpi_october_snapshot.csv',
              ['period', 'category', 'weight_per_mille', 'index', 'mom_pct', 'mom_contribution_pp',
               'yoy_pct', 'yoy_contribution_pp', 'jan_oct_average_index', 'jan_oct_yoy_pct',
               'jan_oct_contribution_pp', 'release_date'], cpi)
    return len(gdp), len(cpi)


def main():
    raw, clean = ROOT / 'data/raw', ROOT / 'data/processed'
    raw.mkdir(parents=True, exist_ok=True)
    clean.mkdir(parents=True, exist_ok=True)
    for name, suffix in SOURCES.items():
        target = raw / name
        if not target.exists():
            with urllib.request.urlopen(BASE + suffix, timeout=30) as response:
                content = response.read()
            if not content.startswith(b'PK'):
                raise ValueError(f'Expected XLSX, received another format: {name}')
            target.write_bytes(content)
    counts = extract(raw, clean)
    print(f'Extracted {counts[0]} GDP and {counts[1]} CPI records into ignored data/ folders.')


if __name__ == '__main__':
    main()
