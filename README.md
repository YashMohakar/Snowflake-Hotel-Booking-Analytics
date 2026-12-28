# 🏨 Hotel Booking Data Analysis

### End-to-End Data Engineering & Analytics Project | Snowflake SQL | Power BI

<p align="center">
  <b>Transforming Raw Hotel Booking Data into Business-Ready Insights</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Snowflake-Cloud%20Data%20Warehouse-29B5E8?style=for-the-badge&logo=snowflake&logoColor=white" />
  <img src="https://img.shields.io/badge/SQL-Data%20Transformation-4479A1?style=for-the-badge&logo=databricks&logoColor=white" />
  <img src="https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" />
  <img src="https://img.shields.io/badge/GitHub-Version%20Control-181717?style=for-the-badge&logo=github&logoColor=white" />
</p>

---

## 📌 Project Overview

The **Hotel Booking Data Analysis Project** is an end-to-end Data Engineering and Analytics project developed using Snowflake SQL and Power BI.

The project focuses on transforming raw hotel booking data into structured, analytics-ready datasets using the **Medallion Architecture (Bronze → Silver → Gold)**.

It covers raw data ingestion, data quality validation, data cleaning, transformation, aggregation, and preparation of business-ready datasets.

The final analytical datasets support a Power BI dashboard that provides insights into hotel booking trends, revenue patterns, booking status, room type distribution, and city-wise performance.

## ✨ Project Highlights

| Project Highlights | Description |
|:--|:--|
| 📦 Raw Dataset | 2,000 booking records |
| 🏗️ Architecture | Bronze → Silver → Gold |
| ❄️ Data Warehouse | Snowflake |
| 🧹 Data Processing | SQL-based cleaning and validation |
| 📊 Visualization | Power BI Dashboard |
| 📈 Analytics | Booking, revenue and hotel city analysis |

## 🎯 Project Objectives

- 🎯 Build an end-to-end data processing pipeline using Snowflake.
- 📥 Ingest raw CSV data using Snowflake internal stages.
- 🏗️ Implement Bronze, Silver, and Gold data layers.
- ⚠️ Identify and handle missing, inconsistent, and invalid records.
- 🧹 Perform data cleaning and transformation using SQL.
- 📊 Create analytical tables for business reporting.
- 📈 Develop a Power BI dashboard to visualize hotel booking performance.
- 💡 Generate meaningful business insights from structured booking data.

## 🛠️ Technology Stack

| Technology | Application |
|:--|:--|
| ❄️ Snowflake | Cloud Data Warehouse |
| 🗄️ SQL | Data Ingestion, Cleaning, Transformation & Analysis |
| ☁️ Snowflake Internal Stage | Raw CSV File Staging |
| 📥 COPY INTO | Bulk Data Loading |
| 🏗️ Medallion Architecture | Bronze, Silver & Gold Data Processing |
| 📊 Power BI | Dashboard Development & Visualization |
| 📁 CSV | Raw Dataset Format |
| 🐙 GitHub | Version Control & Documentation |

---

## 📂 Dataset Overview

**Dataset Name:** `hotel_bookings_raw.csv`

The project uses hotel booking data containing customer, hotel, reservation, room, and payment-related information.

### Dataset Summary

| Dataset Information | Details |
|:--|--:|
| 📦 Total Raw Records | 2,000 |
| 📑 Total Columns | 13 |
| 📁 File Format | CSV |
| 💱 Currency Types | USD, INR, EUR |

### Dataset Attributes

| Column Name | Description |
|:--|:--|
| `booking_id` | Unique booking identifier |
| `hotel_id` | Hotel identifier |
| `hotel_city` | Hotel location |
| `customer_id` | Unique customer identifier |
| `customer_name` | Customer name |
| `customer_email` | Customer email address |
| `check_in_date` | Booking check-in date |
| `check_out_date` | Booking check-out date |
| `room_type` | Type of room booked |
| `num_guests` | Number of guests |
| `total_amount` | Booking amount |
| `currency` | Currency type |
| `booking_status` | Booking status |

---

## 🏗️ Data Engineering Architecture

This project follows the **Medallion Architecture**, organizing data processing into three layers.

### 🔄 End-to-End Workflow

```text
              RAW CSV DATASET
                2,000 Rows
                    |
                    ▼
          SNOWFLAKE INTERNAL STAGE
                    |
                    ▼
               COPY INTO
                    |
                    ▼
           🥉 BRONZE LAYER
            Raw Booking Data
                    |
                    ▼
          DATA QUALITY CHECKS
          CLEANING & VALIDATION
                    |
                    ▼
           🥈 SILVER LAYER
           Cleaned Booking Data
                    |
                    ▼
          DATA TRANSFORMATION
              AGGREGATION
                    |
                    ▼
            🥇 GOLD LAYER
                    |
          ┌─────────┼──────────┐
          ▼         ▼          ▼
       Clean     Daily      City-wise
       Booking   Revenue    Revenue
       Table     Summary    Summary
          |         |          |
          └─────────┼──────────┘
                    |
                    ▼
               POWER BI
               DASHBOARD
                    |
                    ▼
             BUSINESS INSIGHTS
```

### 🥉 1. Bronze Layer – Raw Data Ingestion

The Bronze layer stores the original hotel booking data as received from the source CSV file.

**Implementation:**

- 🗄️ Created a Snowflake database and schema.
- ⚙️ Configured a CSV file format.
- ☁️ Created an internal stage to store the raw dataset.
- 📤 Uploaded the CSV file into the Snowflake stage.
- 📥 Used the `COPY INTO` command to load raw records into the Bronze table.
- 🔒 Maintained original source values for further processing.

**🎯 Purpose:** To establish a centralized raw data layer while preserving source information.

### 🥈 2. Silver Layer – Data Cleaning & Transformation

The Silver layer focuses on improving data quality and preparing structured booking records.

#### 🧹 Data Cleaning Operations

| Transformation | SQL Functions / Logic |
|:--|:--|
| 🧽 Remove unwanted spaces | `TRIM()` |
| 🔤 Standardize text formatting | `INITCAP()` |
| 📧 Normalize email addresses | `LOWER()` |
| 📅 Validate and convert dates | `TRY_TO_DATE()` |
| 🔢 Convert booking amounts | `TRY_TO_NUMBER()` |
| ⚠️ Handle missing and invalid values | `NULL` handling |
| 🔄 Standardize booking status | `CASE WHEN` |
| ✅ Validate booking date ranges | Date conditions |

#### 🔍 Data Quality Checks

- ⚠️ **Missing Values:** Identified records containing missing booking information.
- 📧 **Invalid Emails:** Checked malformed customer email addresses.
- 🔄 **Inconsistent Status:** Identified and standardized incorrect booking status values.
- 📅 **Date Validation:** Identified invalid dates and incorrect check-in/check-out ranges.
- 🔢 **Numeric Validation:** Checked booking amounts and guest counts.
- 🧹 **Data Standardization:** Removed unwanted spaces and standardized text formatting.
- ✅ **Data Validation:** Prepared structured records for analytical processing.

#### 📊 Data Validation Results

| Metric | Records |
|:--|--:|
| 📦 Raw Dataset | 2,000 |
| ✅ Records Passing Initial Date Validation | 1,729 |
| ❌ Records Excluded by Initial Date Validation | 271 |

*Note: The 1,729 records represent the initial date-validation result. The final Silver-layer count may differ after applying all cleaning and transformation rules.*

<details>
<summary>🔍 View Raw Dataset Quality Observations</summary>

The initial dataset inspection identified the following inconsistencies:

**Booking Status Distribution**

| Booking Status | Raw Records |
|:--|--:|
| Cancelled | 623 |
| Confirmed | 588 |
| No-Show | 559 |
| Confirmeeed | 227 |
| Missing | 3 |

**Room Type Distribution**

| Room Type | Raw Records |
|:--|--:|
| Suite | 670 |
| Deluxe | 665 |
| Standard | 663 |
| Missing | 2 |

These observations demonstrate why data cleaning and standardization are important before performing business analysis.

</details>

### 🥇 3. Gold Layer – Business-Ready Data

The Gold layer contains structured and aggregated datasets designed for reporting and business analysis.

#### 📊 Gold Tables Created

| Gold Table | Description |
|:--|:--|
| `GOLD_BOOKING_CLEAN` | Cleaned booking-level dataset |
| `GOLD_AGG_DAILY_BOOKING` | Daily booking and revenue aggregation |
| `GOLD_AGG_HOTEL_CITY_SALES` | City-wise revenue analysis |

**Key Operations:**

- 📌 Prepare analytical datasets.
- 🔢 Calculate booking and revenue metrics.
- 📊 Aggregate data for reporting.
- 🎯 Support Power BI dashboard development.

---

## 📈 Business Analysis & Key Findings

The project analyzes booking information to understand reservation patterns, customer activity, hotel performance, and revenue trends.

### 1. 📅 Booking Performance Analysis

- Examines total booking activity.
- Compares confirmed, cancelled, and no-show reservations.
- Helps identify booking patterns and potential cancellation concerns.

### 2. 💰 Revenue Analysis

- Analyzes booking amounts over time.
- Provides insights into revenue trends.
- Helps identify periods with higher or lower booking activity.

### 3. 🌍 Hotel City Performance

- Compares booking revenue across hotel cities.
- Identifies high-performing locations.
- Helps management understand geographical performance differences.

### 4. 🛏️ Room Type Analysis

- Compares Standard, Deluxe, and Suite bookings.
- Helps understand customer room preferences.
- Supports room inventory and pricing decisions.

### 5. 👥 Customer & Guest Analysis

- Analyzes the number of guests associated with bookings.
- Helps understand guest demand.
- Supports capacity and resource planning.

### 📌 Verified Dataset Observations

- 📦 The source dataset contains 2,000 booking records.
- ✅ 1,729 records passed the initial booking-date validation.
- 🛏️ Suite, Deluxe, and Standard room categories have relatively similar raw record counts.
- ⚠️ The raw data contains inconsistent booking statuses and missing values.
- 💱 The dataset contains three currencies: USD, INR, and EUR.

---

## 💼 Business Benefits & Practical Applications

The analysis can help hotel management make more informed operational and business decisions.

| Business Area | 💡 Business Application |
|:--|:--|
| 📅 Booking Management | Monitor reservation trends and identify changes in booking activity. |
| 💰 Revenue Management | Understand revenue patterns and support pricing decisions. |
| ❌ Cancellation Analysis | Monitor cancellations and no-shows to improve reservation policies. |
| 🛏️ Room Inventory | Understand room-type demand and support inventory planning. |
| 🌍 Location Performance | Identify high-performing and low-performing hotel locations. |
| 👥 Customer Experience | Understand guest demand and improve service planning. |
| 🏢 Operational Planning | Use booking trends to plan staffing and hotel resources. |

### 🎯 Overall Business Value

- 📌 Better visibility into hotel booking performance.
- 📌 Improved understanding of booking and cancellation patterns.
- 📌 More informed room inventory and resource planning.
- 📌 Structured reporting for business performance monitoring.
- 📌 A foundation for future data-driven business strategies.

*These are potential business applications of the analysis, not measured improvements in revenue or profitability.*

---

## ⚠️ Data Quality Considerations

The following considerations are important when interpreting the analytical results.

### 💱 1. Multiple Currencies

The dataset contains USD, INR, and EUR. Revenue values must be converted into a common reporting currency using appropriate exchange rates before calculating consolidated revenue.

### ⚠️ 2. Missing and Invalid Values

Missing values, malformed email addresses, and inconsistent booking statuses require proper validation and handling.

### 📅 3. Booking Date Validation

Bookings with missing or invalid dates and incorrect date ranges are excluded from the initial validated dataset.

### 🔢 4. Negative Booking Amounts

Negative amounts require business-rule validation before deciding whether they represent refunds, adjustments, or incorrect data.

### 📊 5. Revenue Interpretation

Revenue aggregation across different currencies without conversion can produce misleading financial comparisons. Currency normalization is an important improvement for future reporting.

---

## 📊 Power BI Dashboard & Visual Insights

The Power BI dashboard presents the analytical results through visual reports, helping users understand booking performance and business trends.

**Dashboard Analysis Includes:**

- 📌 Key performance indicators.
- 💰 Revenue and booking trends.
- 🌍 Hotel city performance.
- 🔄 Booking status distribution.
- 🛏️ Room type distribution.
- 👥 Guest analysis.

**📄 [View Full Power BI Dashboard (PDF)](dashboard/Hotel_Booking_Dashboard.pdf)**

---

## 📁 GitHub Repository Structure

```text
Hotel-Booking-Data-Analysis/
│
├── dataset/
│   └── hotel_bookings_raw.csv
│
├── data_cleaning/
│   └── data_cleaning.sql
│
├── dashboard/
│   ├── dashboard_queries.sql
│   ├── Hotel_Booking_Dashboard.pdf
│   ├── dashboard_preview.png
│   ├── revenue_analysis.png
│   ├── city_performance.png
│   └── booking_analysis.png
│
└── README.md
```

---

## 🚀 Future Enhancements

- ⚡ Implement automated data ingestion using Snowpipe.
- 🔄 Introduce incremental data loading.
- 💱 Integrate foreign exchange rates for accurate revenue reporting.
- 🛡️ Implement automated data quality monitoring.
- ⏱️ Schedule data transformations using Snowflake Tasks or Apache Airflow.
- 🔗 Connect Power BI directly to Gold-layer analytical tables.
- 📊 Enhance reporting with additional business KPIs.

---

## 📊 Dashboard Gallery

The following images provide a visual representation of the Power BI dashboard and its analytical views.

### 📌 1. Hotel Booking Dashboard Overview

A consolidated view of hotel booking performance, including key metrics and booking activity.

![Hotel Booking Dashboard Overview](dashboard/dashboard_preview.png)

### 💰 2. Revenue & Booking Trend Analysis

Visualizes booking activity and revenue patterns over time, helping identify changes in business performance.

![Revenue and Booking Analysis](dashboard/revenue_analysis.png)

### 🌍 3. Hotel City Performance Analysis

Compares revenue across hotel cities to identify high-performing locations and geographical business patterns.

![Hotel City Performance](dashboard/city_performance.png)

### 🛏️ 4. Booking Status & Room Type Analysis

Displays booking status distribution and room-type preferences to understand reservation behavior.

![Booking Status and Room Type Analysis](dashboard/booking_analysis.png)

---

## 👨‍💻 About the Author

**Yash Mohakar**

Final-Year Engineering Student | Aspiring Data Engineer

Interested in building data pipelines, cloud data warehouses, and analytical solutions.

**Technical Skills:**

Python | SQL | PySpark | Snowflake | ETL | PostgreSQL | Power BI

🔗 **GitHub:** [Yash Mohakar](https://github.com/YashMohakar)

---

<p align="center">
  <b>⭐ If you find this project interesting, feel free to explore the repository!</b>
</p>
