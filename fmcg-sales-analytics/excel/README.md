# Excel Files — FMCG Sales Analytics

This folder contains Excel workbooks used during data exploration and quality checks.

## Files

| File | Purpose |
|---|---|
| `data_dictionary.xlsx` | Column definitions, data types, sample values for all 7 tables |
| `data_quality_checklist.xlsx` | Null value counts, duplicate checks, outlier flags, data completeness % |
| `pivot_analysis.xlsx` | Exploratory pivot tables: revenue by category, monthly trends, brand ranking |

## How to Use

1. **data_dictionary.xlsx** — Reference this first to understand each column before writing SQL.
2. **data_quality_checklist.xlsx** — Document issues found in raw data (nulls, wrong formats, outliers). Log fixes applied.
3. **pivot_analysis.xlsx** — Quick exploratory analysis before moving to Power BI. Use slicers for interactive filtering.

## Notes

- Keep all pivots connected to the same data source for consistency.
- Highlight any data anomalies in red within the quality checklist.
- Do not rename column headers in raw CSV files; update the dictionary instead.
