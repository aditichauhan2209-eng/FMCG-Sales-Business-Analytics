# Power BI Dashboard — FMCG Sales Analytics

## Files

| File | Description |
|---|---|
| `FMCG_Sales_Dashboard.pbix` | Main Power BI report file (add after building) |
| `dashboard_export.pdf` | PDF export for sharing without Power BI Desktop |

## Dashboard Pages

| Page | Content |
|---|---|
| **Executive Summary** | Total revenue, units, AOV, top category KPI cards |
| **Sales Trend** | Monthly revenue line chart, MoM growth %, order volume bar |
| **Category Analysis** | Revenue by category donut, sub-category bar chart |
| **Product Performance** | Top 10 SKUs table, brand ranking, price vs volume scatter |
| **Regional View** | Map visual, zone-wise revenue, region comparison |
| **Delivery Dashboard** | On-time rate gauge, avg days by partner, delay trend |
| **Customer Reviews** | Avg rating by category, rating distribution, review volume |

## Setup Instructions

1. Open `FMCG_Sales_Dashboard.pbix` in Power BI Desktop.
2. Go to **Transform Data → Data Source Settings**.
3. Update file paths to point to your local `data/raw/` CSV files or database connection string.
4. Click **Refresh** to load data.
5. Publish to Power BI Service (optional) for online sharing.

## Color Theme

| Element | Color |
|---|---|
| Primary | `#1E3A5F` (Navy Blue) |
| Accent | `#F4A261` (Amber) |
| Positive | `#2A9D8F` (Teal) |
| Negative | `#E76F51` (Coral) |
| Background | `#F8F9FA` (Light Grey) |
