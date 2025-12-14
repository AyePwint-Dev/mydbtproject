# USGS Earthquake Data Analysis (dbt Team Project)

**Presented by**
Kaung Myat Kyaw,
Aye Pwint Phyu

---

## 1. Project Overview

**Goal**
Build an end-to-end analytics pipeline using **DuckDB + dbt**, transforming raw USGS earthquake data into analytics-ready models and visualizing insights with a Python dashboard.

**Objectives**

* Analyze and visualize USGS earthquake data
* Understand **how frequently earthquakes occur over time**
* Identify **which regions are most affected**
* Observe **magnitude and risk trends** to support decision-making

---

## 2. Architecture Overview

### Pipeline Flow

```
CSV (USGS) → DuckDB → dbt (staging → intermediate → marts) → Python Dashboard
```

### Tech Stack

* **DuckDB** – Local analytical database
* **dbt Core** – Data transformation, testing & modeling
* **SQL** – Analytics and aggregation logic
* **Python + Streamlit** – Interactive dashboard

### Key Features

* Clean & standardized staging models
* Aggregated marts for time-series & location analysis
* Data quality testing with dbt
* Interactive dashboard for insights

---

## 3. Dataset

**Source**: USGS Earthquake Data

**Key Columns**

* `event_id`
* `magnitude`, `magnitude_type`
* `location`
* `event_occurred_timestamp`
* `latitude`, `longitude`, `depth`

---

## 4. Project Structure

```
.
├── README.md
├── analysis
├── dashboard
│   ├── app.py
│   ├── duckdb_conn.py
│   ├── pages
│   │   ├── 1_Earthquake_Frequency.py
│   │   ├── 2_Affected_Areas.py
│   │   ├── 3_Safe_Zones.py
│   │   └── 4_Service_Demand.py
│   └── requirements.txt
├── data
│   ├── duckdb.db
│   └── seeds
│       └── usgs_10k_earthquake.csv
├── models
│   ├── staging
│   │   └── stg_earthquakes.sql
│   ├── intermediate
│   │   ├── int_eq_daily_counts.sql
│   │   ├── int_eq_location_stats.sql
│   │   ├── int_eq_risk_zone.sql
│   │   └── int_eq_services_demand.sql
│   ├── marts
│   │   ├── eq_frequency.sql
│   │   ├── eq_affected_area.sql
│   │   ├── eq_safe_zone_research.sql
│   │   └── eq_service_demand.sql
│   └── schema.yml
├── tests
│   └── magnitude_btw_0_10.sql
├── dbt_project.yml
├── profiles.yml
└── target
```

---

## 5. Data Cleaning & Pre-Processing

### Steps Performed

* Loaded raw USGS CSV data
* Checked null values per column to assess data quality
* Dropped columns with high null percentages
* Removed rows with critical missing fields
* Cleaned text fields:

  * Removed empty strings
  * Trimmed whitespace
  * Fixed dangling quotes
* Exported cleaned dataset (`.csv`) for dbt & DuckDB analytics

---

## 6. dbt Processing Steps

### Step 1 – Load Data into DuckDB

* Seeded cleaned USGS CSV into DuckDB using dbt seeds

### Step 2 – Staging Model (`stg_earthquakes`)

**Key Transformations**

* `CAST(event_occurred_timestamp AS TIMESTAMP) AS occurred_at`
* Split `location` into `sub_region` and `region`
* Removed nulls & unnecessary columns

### Step 3 – Intermediate Models

* `int_eq_daily_counts.sql` → Daily earthquake counts & trends
* `int_eq_location_stats.sql` → Regional statistics
* `int_eq_risk_zone.sql` → High-risk zones based on frequency & magnitude
* `int_eq_services_demand.sql` → Emergency service demand estimation

### Step 4 – Data Marts

Final analytics-ready tables for dashboards:

* `eq_frequency.sql` → Daily earthquake frequency
* `eq_affected_area.sql` → Most impacted regions
* `eq_safe_zone_research.sql` → Safer regions (lower frequency & magnitude)
* `eq_service_demand.sql` → Resource planning insights

**Highlights**

* Optimized queries
* Time-series aggregation
* Location-based analysis

---

## 7. Data Quality Tests

* Magnitude validation (`0 ≤ magnitude ≤ 10`)
* Not-null tests on key columns
* Accepted values & range checks

---

## 8. Running dbt

```bash
dbt debug
dbt seed
dbt run
dbt test
```

---

## 9. Python Dashboard

### Run Dashboard

```bash
pip install -r requirements.txt
streamlit run app.py
```

### Key Visualizations

* Daily earthquake frequency (line chart)
* Average time between earthquakes
* Top affected regions
* Risk & safe zone insights
* Raw data exploration

**Tech**: Python, Streamlit, DuckDB

---

## 10. Key Insights & Use Cases

* Identify earthquake frequency trends
* Highlight most affected regions
* Support disaster preparedness & resource planning
* Provide analytical foundation for emergency response decisions

---

## 11. Conclusion

This project demonstrates a complete **analytics engineering workflow** using **DuckDB + dbt + Python**, showcasing best practices in data cleaning, modeling, testing, and visualization.

---

✅ **Portfolio-ready dbt project**
✅ **Scalable analytics design**
✅ **Clear insights for real-world impact**
