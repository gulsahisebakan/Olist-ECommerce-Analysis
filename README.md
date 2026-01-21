# 📦 Olist E-Commerce Order & Delivery Performance Analysis

## 📌 Project Overview
![Power BI Dashboard Overview](powerbi/screenshots/powerbi_dashboard.png)

This project analyzes order and delivery performance data from the Olist e-commerce platform with a focus on understanding growth patterns, delivery efficiency, and late delivery risks over time.

The main objective is to transform raw transactional data into actionable business insights by combining Python-based analytical exploration with Power BI-based business visualization.

---

## 📊 Business Questions Addressed

- How has order volume evolved over time?
- What is the average delivery duration per month?
- How frequently do late deliveries occur?
- Are late deliveries stable, seasonal, or volatile?
- Can we distinguish long-term trends from short-term fluctuations?

---

## 🗂️ Dataset

- **Source:** Olist Brazilian E-Commerce Dataset (Kaggle)
- **Primary raw dataset:** `olist_orders_dataset.csv`
- **Processed analytical dataset:** `olist_monthly_summary.csv`
- **Granularity:**
  - Raw data: Individual orders
  - Processed data: Monthly aggregated metrics
- **Time range:** Multi-year transactional history

---

## 🛠️ Tools & Technologies

### 🔹 Python (Data Analysis & Validation)

Python was used for **data preparation, metric calculation, and analytical depth**, including:

- Data cleaning and datetime conversion
- Feature engineering:
  - Delivery duration (in days)
  - Late delivery flag
  - Monthly aggregation
- Statistical aggregation:
  - Total orders per month
  - Average delivery days
  - Late delivery rate (%)
- Time series analysis:
  - Monthly trends
  - 3-month moving average
  - Volatility vs trend interpretation

**Libraries used:**

- pandas  
- numpy  
- matplotlib  

Python provided full control over calculations and ensured that all business metrics were **validated before visualization**.

---

### 🔹 Power BI (Business Visualization & Storytelling)

Power BI was used to translate analytical results into an **interactive, stakeholder-friendly dashboard** that focuses on **revenue performance, customer purchasing behavior, and delivery efficiency**.

The dashboard includes the following key components:

- **KPI Cards**
  - Total Revenue (BRL)
  - Total Orders
  - Average Basket Size (BRL)

- **Category Performance**
  - Top product categories by revenue

- **Time-Based Trends**
  - Monthly revenue trend
  - Average delivery time trend

- **Executive Summary (Text Insight)**
  - Revenue shows steady growth with seasonal peaks  
  - *Beauty & Health*, *Gifts & Watches*, and *Bed Bath & Table* are the top revenue-generating categories  
  - Delivery performance stabilizes between **7–16 days** after 2017

Power BI visuals are designed specifically for:

- Managers  
- Operations teams  
- Non-technical stakeholders  

The dashboard prioritizes **clarity, usability, and decision support**, enabling stakeholders to quickly understand performance drivers and operational health without deep technical knowledge.

---

## 📈 Python Visual Analysis

![Growth and Delivery Performance](python/visuals/growth_and_delivery_performance.png)

![Late Delivery Rate with Threshold](python/visuals/late_delivery_rate_with_threshold.png)

![Late Delivery Rate Trend vs Volatility](python/visuals/late_delivery_rate_trend_vs_volatility.png)

Python was used to create **analysis-focused, metric-accurate visualizations** that support deeper analytical exploration and validation of business behavior.

Key Python-generated visuals include:

- Monthly order volume trend
- Late delivery rate trend
- 3-month moving average to smooth short-term volatility
- Identification of potential operational risk periods

These visuals prioritize **analytical accuracy and transparency**, helping answer the critical question:

> *“Is the observed behavior driven by a long-term trend or short-term noise?”*

Python analysis complements Power BI by ensuring that all metrics are correctly calculated, statistically sound, and analytically interpretable before being presented in a business dashboard.

---

## 📊 Power BI Dashboard

Power BI complements Python analysis by providing:

- Interactive exploration
- Clear KPI representation
- Time-based comparisons
- Business-ready visuals

The same dataset is intentionally reused to demonstrate how **one source of truth** can support **multiple analytical perspectives**.

---

## 🔍 Key Insights

- Order volume shows clear growth patterns over time.
- Average delivery duration remains relatively stable with minor fluctuations.
- Late delivery rate generally stays within a low range but exhibits noticeable short-term volatility.
- Moving average analysis reveals the underlying delivery performance trend.
- Occasional spikes indicate periods that may require operational investigation.

---

## 💡 Why Both Python and Power BI?

This project deliberately combines both tools:

| Tool     | Purpose |
|----------| --------|
| Python   | Data validation, feature engineering, trend analysis |
| Power BI | Business communication, dashboarding, stakeholder reporting |

Using both demonstrates the ability to:

- Think analytically  
- Validate metrics  
- Communicate insights effectively  
- Choose the right tool for the right task  

---

## 🚀 Project Structure
olist-ecommerce-analysis/
│
├── data/
│ ├── raw/ # Original Kaggle datasets
│ │ ├── olist_customers_dataset.csv
│ │ ├── olist_geolocation_dataset.csv
│ │ ├── olist_order_items_dataset.csv
│ │ ├── olist_order_payments_dataset.csv
│ │ ├── olist_order_reviews_dataset.csv
│ │ ├── olist_orders_dataset.csv
│ │ ├── olist_products_dataset.csv
│ │ ├── olist_sellers_dataset.csv
│ │ └── product_category_name_translation.csv
│ │
│ └── processed/ # Cleaned & aggregated datasets
│ ├── olist_monthly_summary.csv
│ └── monthly_orders_summary.csv
│
├── excel/
│ └── olist_orders_excel_view.xlsx # Initial Excel inspection & validation
│
├── notebooks/
│ └── olist_analysis.ipynb # Python analysis & visualizations
│
├── powerbi/
│ ├── olist_powerbi_dashboard.pbix # Power BI dashboard file
│ └── screenshots/
│ ├── powerbi_dashboard.png
│
├── python/
│ └── load_data_to_sqlite.py # Load CSV data into SQLite database
│ ├── visuals/
│ ├── growth_and_delivery_performance.png
│ ├── late_delivery_rate_trend_vs_volatility.png
│ └── late_delivery_rate_with_threshold.png
│
├── sql/
│ └── olist_analysis.sql # Exploratory SQL queries
│
├── olist.db # SQLite database
│
└── README.md

---

## 📌 Conclusion

This project showcases an **end-to-end analytical workflow**, from raw data to business insight, emphasizing both **technical accuracy** and **business relevance**.

It reflects a **real-world analytics approach** where **Python and Power BI complement each other rather than compete**.


