# 🛒 Superstore Sales Analysis

An end-to-end data analysis project exploring sales, profitability, and discount patterns in a retail dataset — from raw data to business recommendations.

---

## 📌 Project Overview

| | |
|---|---|
| **Dataset** | Sample Superstore (Kaggle) — 9,994 orders, 2014–2017 |
| **Tools** | Python (pandas, matplotlib, seaborn), SQL (SQLite), Google Sheets, Power BI |
| **Goal** | Identify revenue drivers, profit leakage, and actionable business recommendations |

---

## 📊 Headline Numbers

| Metric | Value |
|---|---|
| Total Revenue | $2,297,201 |
| Total Profit | $286,397 |
| Overall Profit Margin | 12.5% |

---

## 🔍 Key Findings

### 1. Discounts above 20% turn orders into losses
Orders with **31–50% discounts** average a **$156 loss per order** (-24.8% margin), and orders with **51%+ discounts** average an **$89 loss** (-119% margin). Together, these brackets account for over **1,100 unprofitable orders** — nearly 12% of all sales. **Recommendation:** cap discounts at 20% to eliminate this entire category of loss-making sales.

### 2. "Tables" is the biggest drag on profit; "Copiers" is the strongest performer
The **Copiers** sub-category is the most profitable at **$55,618** in total profit, while **Tables** loses the most money overall at **-$17,725** despite reasonable sales volume. At the category level, **Furniture** receives the heaviest average discount (17.4%) yet has by far the lowest profit margin (2.49%) — compared to 17.4% for Technology and 17.04% for Office Supplies. **Recommendation:** review Furniture's discount policy and consider discontinuing or repricing chronically unprofitable products like Tables.

### 3. West leads revenue, but Central lags on margin
The **West** region generates the most revenue ($725K) with a healthy **14.9% margin**, while **Central** has the lowest revenue and the weakest margin at just **7.9%** — less than half of West's. **Recommendation:** investigate Central's pricing and discount practices to close the margin gap with top-performing regions.

---

## 📈 Dashboards

### Python (matplotlib/seaborn) charts

| | |
|---|---|
| ![Monthly Trend](dashboard/01_monthly_trend.png) | ![Region Margin](dashboard/02_region_margin.png) |
| ![Discount vs Profit](dashboard/03_discount_profit.png) | ![Sub-Category Profit](dashboard/04_subcat_profit.png) |

### Power BI interactive dashboard

📄 [View full dashboard PDF](dashboard/superstore_dashboard.pdf)

The Power BI dashboard combines all four views (monthly sales trend, profit by region, profit by sub-category, and discount vs. profit scatter) into a single interactive report.

---

## 🗂️ SQL Analysis

All queries were run against the dataset using DB Browser for SQLite. Result screenshots are in the `dashboard/` folder:

| Query | What it answers |
|---|---|
| `01_revenue_by_region.sql` | Which regions drive the most revenue and profit? |
| `02_top_bottom_products.sql` | Which products are the biggest winners and losers? |
| `03_monthly_trend.sql` | How do sales trend month over month? |
| `04_discount_vs_profit.sql` | At what discount level do orders become unprofitable? |
| `05_customer_segments.sql` | Which customer segment is most valuable? |

---

## 📁 Project Structure

```
superstore-analysis/
│
├── data/
│   └── superstore.csv              # Raw dataset (download from Kaggle)
│
├── sql/
│   ├── 01_revenue_by_region.sql
│   ├── 02_top_bottom_products.sql
│   ├── 03_monthly_trend.sql
│   ├── 04_discount_vs_profit.sql
│   └── 05_customer_segments.sql
│
├── notebooks/
│   └── superstore_analysis.ipynb   # Full Python analysis
│
├── dashboard/
│   ├── 01_monthly_trend.png
│   ├── 02_region_margin.png
│   ├── 03_discount_profit.png
│   ├── 04_subcat_profit.png
│   ├── superstore_dashboard.pdf    # Power BI export
│   ├── sql_01_region.png
│   ├── sql_02_products.png
│   ├── sql_03_monthly_trend.png
│   ├── sql_04_discount_buckets.png
│   ├── sql_04_discount_profit.png
│   ├── sql_05_segments.png
│   ├── pivot_region_sales.png
│   └── pivot_category_profit.png
│
├── .gitignore
└── README.md
```

---

## ▶️ How to Run

**Python notebook:**
```bash
pip install pandas numpy matplotlib seaborn jupyter
jupyter notebook notebooks/superstore_analysis.ipynb
```

**SQL queries:**
1. Download [DB Browser for SQLite](https://sqlitebrowser.org/) (free)
2. Import `data/superstore.csv` as a table named `superstore`
3. Open and run any file from the `sql/` folder

**Pivot tables:**
Open `data/superstore.csv` in Google Sheets → Insert → Pivot table (Region → Sales, Category → Profit)

**Power BI dashboard:**
Open Power BI Desktop → Get Data → Text/CSV → load `data/superstore.csv` → recreate the 4 visuals described above

---

## 🛠️ Tools Used

- **Python** — data cleaning, feature engineering, visualizations
- **pandas** — data manipulation
- **matplotlib / seaborn** — charts
- **SQL (SQLite)** — aggregation queries
- **Google Sheets** — pivot table exploration
- **Power BI** — interactive dashboard

---

## 📬 Connect

**Shristi Sharma**
[LinkedIn](https://linkedin.com/in/shristisharma310)

---

*Dataset source: [Sample Superstore on Kaggle](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final) — publicly available*
