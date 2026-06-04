# 🛒 FMCG Sales Business Analytics

**Author:** Suhani Bisht | Internship Project  
**Domain:** Fast-Moving Consumer Goods (FMCG) | Sales Analytics  
**Tools:** SQL (SQLite/MySQL/PostgreSQL) · Excel · Power BI · Python (optional)

---

## 📌 Business Objective

To analyze FMCG sales data and derive actionable insights that help stakeholders:

- Monitor **revenue, volume, and margin** trends across product categories
- Identify **top-performing SKUs, brands, and regions**
- Evaluate **delivery performance** and supply chain efficiency
- Understand **customer review sentiment** and its impact on repeat sales
- Build an interactive **Power BI dashboard** for executive decision-making

---

## 📂 Dataset Source

| Dataset | Source | Description |
|---|---|---|
| FMCG Sales Data | [Kaggle](https://www.kaggle.com/) | Transactional sales records |
| Product Master | Kaggle / Simulated | SKU details, category, brand, MRP |
| Customer Reviews | Kaggle | Ratings and review text |
| Delivery Logs | Kaggle / Simulated | Order fulfilment and delivery timelines |

> **Note:** Place all original CSV files under `data/raw/` without modification.

---

## ⚙️ Setup Steps

### 1. Clone the Repository
```bash
git clone https://github.com/<your-username>/fmcg-sales-analytics.git
cd fmcg-sales-analytics
```

### 2. Load Data into Database
```bash
# Option A — SQLite (no install needed)
sqlite3 fmcg.db < sql/01_schema.sql

# Option B — MySQL
mysql -u root -p fmcg_db < sql/01_schema.sql

# Option C — PostgreSQL
psql -U postgres -d fmcg_db -f sql/01_schema.sql
```

### 3. Import CSV Files
Import the files from `data/raw/` using your DB client (DBeaver / MySQL Workbench / pgAdmin) or the CLI `COPY`/`.import` commands described inside `sql/01_schema.sql`.

### 4. Run KPI Queries
```bash
sqlite3 fmcg.db < sql/02_kpi_queries.sql
```

### 5. Open Power BI Dashboard
Open `powerbi/FMCG_Sales_Dashboard.pbix` in **Power BI Desktop** and refresh the data source paths.

---

## 📊 KPI Definitions

| KPI | Definition | Formula |
|---|---|---|
| **Total Revenue** | Gross sales value | `SUM(quantity × unit_price)` |
| **Units Sold** | Total volume dispatched | `SUM(quantity)` |
| **Avg Order Value (AOV)** | Revenue per order | `Total Revenue / COUNT(orders)` |
| **Category Revenue Share** | % contribution by category | `Category Revenue / Total Revenue × 100` |
| **Top SKUs** | Best-selling products | `Ranked by revenue DESC` |
| **Avg Review Rating** | Mean customer rating | `AVG(rating)` per product |
| **On-Time Delivery Rate** | % orders delivered on/before ETA | `On-time orders / Total orders × 100` |
| **Avg Delivery Days** | Mean fulfilment time | `AVG(delivery_date − order_date)` |
| **Return Rate** | % returned orders | `Returned orders / Total orders × 100` |
| **Month-over-Month Growth** | Revenue change vs prior month | `(Current − Previous) / Previous × 100` |

---

## 🔍 Final Findings

*(To be updated after analysis is complete)*

- [ ] Revenue trend analysis (monthly/quarterly)
- [ ] Top 10 revenue-generating SKUs
- [ ] Category performance comparison
- [ ] Regional sales breakdown
- [ ] Delivery performance summary
- [ ] Review rating distribution and correlation with sales
- [ ] Key recommendations for business

---

## 📁 Repository Structure

```
fmcg-sales-analytics/
│
├── README.md                    ← This file
├── data/
│   └── raw/                     ← Original Kaggle CSV files (unmodified)
│
├── sql/
│   ├── 01_schema.sql            ← Table creation + import notes
│   └── 02_kpi_queries.sql       ← All KPI, join, and analysis queries
│
├── excel/
│   ├── data_dictionary.xlsx     ← Column definitions for all tables
│   ├── data_quality_checklist.xlsx ← Null checks, duplicates, outliers
│   └── pivot_analysis.xlsx      ← Exploratory pivot tables
│
├── powerbi/
│   ├── FMCG_Sales_Dashboard.pbix ← Main Power BI file
│   └── dashboard_export.pdf     ← PDF export for offline sharing
│
├── reports/
│   ├── week1_insights.md        ← Weekly memo — data exploration
│   ├── week2_insights.md        ← Weekly memo — SQL analysis
│   ├── week3_insights.md        ← Weekly memo — visualisation
│   └── final_business_report.md ← Comprehensive final report
│
├── presentations/
│   ├── week1_slides.pptx
│   ├── week2_slides.pptx
│   ├── week3_slides.pptx
│   └── final_executive_deck.pptx
│
└── screenshots/
    ├── dashboard_overview.png
    ├── category_analysis.png
    └── delivery_performance.png
```

---

## 🛠️ Tech Stack

| Layer | Tool |
|---|---|
| Data Storage | SQLite / MySQL / PostgreSQL |
| Data Exploration | Excel (Pivot Tables, Charts) |
| SQL Analysis | DBeaver / MySQL Workbench |
| Visualisation | Power BI Desktop |
| Version Control | Git + GitHub |

---

## 📬 Contact

**Suhani Bisht**  
Intern — Business Analytics  
📧 your-email@example.com  
🔗 [LinkedIn](https://linkedin.com/in/your-profile)
