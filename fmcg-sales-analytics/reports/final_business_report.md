# Final Business Report — FMCG Sales Analytics

**Author:** Suhani Bisht  
**Project Duration:** *(start date)* to *(end date)*  
**Submitted to:** *(Mentor / Manager name)*

---

## Executive Summary

*(2–3 paragraph summary of the entire project: what was analysed, key findings, and top recommendations)*

---

## 1. Business Objective

To analyse FMCG transactional sales data to identify revenue drivers, category performance patterns, delivery efficiency, and customer sentiment — enabling data-driven decisions for sales, supply chain, and product teams.

---

## 2. Dataset Description

| Dataset | Rows | Time Period | Source |
|---|---|---|---|
| Orders | — | — | Kaggle |
| Products | — | — | Kaggle |
| Reviews | — | — | Kaggle |
| Deliveries | — | — | Kaggle |

---

## 3. Methodology

1. **Data Ingestion** — Loaded CSV files into SQLite/MySQL database using schema in `sql/01_schema.sql`
2. **Data Cleaning** — Documented and resolved quality issues (see `excel/data_quality_checklist.xlsx`)
3. **SQL Analysis** — Ran KPI, join, and category queries from `sql/02_kpi_queries.sql`
4. **Visualisation** — Built interactive Power BI dashboard (`powerbi/FMCG_Sales_Dashboard.pbix`)

---

## 4. Key Findings

### 4.1 Revenue & Growth
- Total Revenue: ₹ *(value)*
- Best Month: *(month, ₹ value)*
- MoM Growth (latest): *(value)%*

### 4.2 Category Performance
- Top Category by Revenue: *(name)* — *(% share)*
- Fastest Growing Category: *(name)*
- Underperforming Category: *(name)*

### 4.3 Product Performance
- Top SKU: *(product name)* — ₹ *(revenue)*
- Top Brand: *(brand name)*

### 4.4 Delivery Performance
- On-Time Delivery Rate: *(value)%*
- Average Delivery Days: *(value)*
- Best Logistics Partner: *(name)*

### 4.5 Customer Reviews
- Overall Avg Rating: *(value)* / 5.0
- Highest Rated Category: *(name)*
- Lowest Rated Category: *(name)*

---

## 5. Recommendations

| # | Recommendation | Impact | Effort |
|---|---|---|---|
| 1 | *(recommendation)* | High / Medium / Low | High / Medium / Low |
| 2 | | | |
| 3 | | | |

---

## 6. Limitations

- Dataset may not represent real-world seasonality perfectly
- Review data coverage is partial (not all orders have reviews)
- No cost/margin data available for profitability analysis

---

## 7. Appendix

- SQL queries: `sql/02_kpi_queries.sql`
- Power BI dashboard: `powerbi/FMCG_Sales_Dashboard.pbix`
- Data dictionary: `excel/data_dictionary.xlsx`
