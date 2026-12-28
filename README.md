# 🏨 Hotel Booking Data Engineering & Analytics Project

<p align="center">
  <img src="https://img.shields.io/badge/Snowflake-Cloud%20Data%20Warehouse-29B5E8?logo=snowflake&logoColor=white" />
  <img src="https://img.shields.io/badge/SQL-Data%20Transformation-blue" />
  <img src="https://img.shields.io/badge/Snowsight-Dashboards-29B5E8?logo=snowflake&logoColor=white" />
  <img src="https://img.shields.io/badge/Project-Data%20Engineering-success" />
</p>

## 📌 Project Overview

The **Hotel Booking Data Engineering & Analytics Project** is an end-to-end data engineering and analytics project developed using **Snowflake SQL**.

The project processes raw hotel booking data through the **Medallion Architecture (Bronze, Silver, and Gold layers)**. It focuses on data ingestion, data cleaning, transformation, and analytical reporting to convert raw booking records into structured, business-ready datasets.

The final datasets are analyzed and visualized using **Snowflake's built-in Snowsight Dashboard tool**, providing insights into booking trends, hotel city performance, booking status, room types, and booking amounts.

## 🎯 Project Objectives

- 📥 Ingest raw hotel booking data into Snowflake.
- 🧹 Identify and handle missing, invalid, and inconsistent values.
- 🔄 Transform raw data into structured and reliable datasets.
- 🏗️ Implement Bronze, Silver, and Gold data layers.
- 📊 Create SQL queries for business analysis.
- 📈 Build dashboards using Snowflake Snowsight.
- 💡 Generate meaningful insights to support business decisions.

## ✨ Project Highlights

| Feature | Description |
|---|---|
| 📄 Dataset | 2,000 hotel booking records |
| ❄️ Data Warehouse | Snowflake |
| 💻 Query Language | SQL |
| 🏗️ Architecture | Medallion Architecture |
| 🔄 Data Layers | Bronze, Silver, Gold |
| 📊 Visualization | Snowflake Snowsight Dashboards |
| 📁 Source Format | CSV |
| 🎯 Project Type | Data Engineering & Analytics |

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| ❄️ Snowflake | Cloud data warehouse |
| 💻 Snowflake SQL | Data ingestion, cleaning, and transformation |
| 📊 Snowsight Dashboards | Built-in data visualization and reporting |
| 📄 CSV | Source dataset |
| 🐙 GitHub | Project version control and documentation |

## 📂 Dataset Overview

The project uses a hotel booking dataset containing **2,000 records and 13 columns**.

**Source File:** `hotel_bookings_raw.csv`

### Dataset Attributes

| Column | Description |
|---|---|
| `booking_id` | Unique booking identifier |
| `hotel_id` | Hotel identifier |
| `hotel_city` | City where the hotel is located |
| `customer_id` | Unique customer identifier |
| `customer_name` | Customer name |
| `customer_email` | Customer email address |
| `check_in_date` | Customer check-in date |
| `check_out_date` | Customer check-out date |
| `room_type` | Booked room category |
| `num_guests` | Number of guests |
| `total_amount` | Booking amount |
| `currency` | Transaction currency |
| `booking_status` | Current booking status |

## 🏗️ Data Engineering Architecture

The project follows the **Medallion Architecture**, organizing data into three layers: Bronze, Silver, and Gold.

```text
                 📄 Raw CSV Dataset
                         |
                         ▼
              ┌─────────────────────┐
              │   🥉 BRONZE LAYER   │
              │    Raw Ingestion    │
              └─────────────────────┘
                         |
                         ▼
              ┌─────────────────────┐
              │   🥈 SILVER LAYER   │
              │  Cleaning &         │
              │  Transformation     │
              └─────────────────────┘
                         |
                         ▼
              ┌─────────────────────┐
              │    🥇 GOLD LAYER    │
              │  Business-Ready     │
              │  Data & Marts       │
              └─────────────────────┘
                         |
                         ▼
              ┌─────────────────────┐
              │  📊 SNOWSIGHT       │
              │    DASHBOARDS       │
              └─────────────────────┘
```

### 🥉 1. Bronze Layer – Raw Data Ingestion

The Bronze Layer stores the source hotel booking data in its raw form.

**Key Activities:**

- 📥 Create the Snowflake database and required objects.
- 📄 Define CSV file format settings.
- 📦 Configure an internal stage for file loading.
- ⬇️ Load source records using the `COPY INTO` command.
- 🔍 Retain raw data for further processing and validation.

### 🥈 2. Silver Layer – Data Cleaning & Transformation

The Silver Layer focuses on improving data quality and preparing the data for analysis.

**Key Activities:**

- 🧹 Handle missing and invalid values.
- ✉️ Validate and standardize email addresses.
- 📅 Validate check-in and check-out dates.
- 🔢 Convert columns into appropriate data types.
- 🏷️ Standardize inconsistent booking statuses.
- 🏙️ Clean and standardize text fields.
- 💰 Validate booking amounts.

### 🥇 3. Gold Layer – Business-Ready Data

The Gold Layer contains structured datasets designed for analytical queries and reporting.

**Key Activities:**

- 📊 Prepare cleaned booking datasets.
- 📅 Create daily booking aggregations.
- 🏙️ Prepare hotel city-level analytical datasets.
- 📈 Support business reporting and dashboard visualizations.

## 🧹 Data Quality & Validation

Data quality checks help ensure that analytical results are based on reliable records.

| Data Quality Check | Description |
|---|---|
| ❌ Missing Values | Identify and handle null or missing values |
| ⚠️ Invalid Emails | Identify malformed email addresses |
| 📅 Date Validation | Check invalid dates and date ranges |
| 🔢 Data Types | Convert columns into appropriate data types |
| 🏷️ Status Standardization | Correct inconsistent booking status values |
| 💰 Amount Validation | Identify invalid or negative booking amounts |
| 🛏️ Room Type Validation | Identify missing or inconsistent room categories |

### 📊 Data Validation Summary

| Metric | Records |
|---|---:|
| 📥 Initial Raw Records | 2,000 |
| ✅ Records Remaining After Initial Date Validation | 1,729 |
| ⚠️ Records Excluded by Initial Date Validation | 271 |

<details>
<summary>🔍 View Raw Dataset Quality Observations</summary>

**Booking Status Distribution**

| Booking Status | Records |
|---|---:|
| Cancelled | 623 |
| Confirmed | 588 |
| No-Show | 559 |
| Confirmeeed (inconsistent spelling) | 227 |
| Missing | 3 |

**Room Type Distribution**

| Room Type | Records |
|---|---:|
| Suite | 670 |
| Deluxe | 665 |
| Standard | 663 |
| Missing | 2 |

These figures represent observations in the raw dataset before cleaning and standardization.

</details>

## 📈 Business Analysis & Key Insights

The cleaned and transformed datasets support analysis of different aspects of hotel booking operations.

| Analysis Area | Business Purpose |
|---|---|
| 📅 Booking Trends | Understand booking patterns over time |
| 🏙️ City Performance | Compare booking amounts across hotel cities |
| 🛏️ Room Type Analysis | Identify booking distribution across room categories |
| 📋 Booking Status | Understand confirmed, cancelled, and no-show bookings |
| 💰 Booking Amount Analysis | Examine booking amounts across available records |

### 💡 Business Benefits

- 📊 Helps understand hotel booking patterns.
- 🏙️ Supports comparison of hotel city performance.
- 🛏️ Helps identify demand across room categories.
- 📋 Provides visibility into booking status distribution.
- 🔎 Improves data quality and reporting reliability.
- 📈 Supports data-driven business decisions.

## ⚠️ Important Data Considerations

- **Multiple Currencies:** The dataset contains USD, INR, and EUR. Booking amounts should not be combined into a single comparable revenue figure without currency conversion.
- **Missing Values:** Missing records and attributes require appropriate handling before analysis.
- **Invalid Dates:** Date validation is necessary to prevent incorrect booking-duration calculations.
- **Inconsistent Statuses:** Typographical variations should be standardized before generating booking-status reports.
- **Invalid Amounts:** Negative or incorrectly formatted amounts should be investigated before financial analysis.

## 📊 Snowflake Snowsight Dashboard & Visualizations

The project uses **Snowflake's built-in Snowsight Dashboard tool** to visualize analytical results directly within the Snowflake environment.

SQL queries generate the datasets and metrics displayed in the dashboards.

### Dashboard Components

| Visualization | Description |
|---|---|
| 💰 Average Booking Value | Displays the average booking amount |
| 👥 Total Guests | Shows the total number of guests |
| 🏨 Total Bookings | Displays the total booking count |
| 💵 Total Revenue | Shows the aggregated booking amount |
| 📈 Monthly Revenue Trend | Visualizes booking amounts over time |
| 📉 Monthly Booking Trend | Shows monthly booking volume |
| 🏙️ Top 5 Cities by Revenue | Compares the five highest-ranking cities by booking amount |
| 📋 Booking Status Analysis | Displays booking status distribution |
| 🛏️ Bookings by Room Type | Compares bookings across room categories |

## 📁 GitHub Repository Structure

```text
Hotel-Booking-Data-Analysis/
│
├── dataset/
│   └── hotel_bookings_raw.csv
│
├── Data_Processing/
│   └── Hotel_booking_analysis.sql
│
├── Dashboard/
│   ├── Dashboard_queries.sql
│   ├── Hotel_Booking_Dashboard.pdf
│   ├── Screenshots
│  
│
└── README.md
```

| Folder / File | Description |
|---|---|
| 📂 `Dataset/` | Contains the original raw CSV dataset |
| 📂 `Data_Processing/` | Contains SQL queries for data cleaning and transformation |
| 📂 `Dashboard/` | Contains dashboard SQL queries, PDF, and screenshots |
| 📄 `README.md` | Project documentation |

## 🚀 Future Enhancements

- 🔄 Implement automated data ingestion using Snowpipe.
- ⏰ Schedule transformations using Snowflake Tasks.
- 📊 Expand dashboard metrics and business KPIs.
- 🌐 Integrate additional hotel booking datasets.
- 💱 Implement currency conversion for consolidated financial reporting.
- ⚙️ Improve data quality monitoring and validation.

## 📸 Dashboard Gallery

The following dashboards were created using **Snowflake Snowsight** to explore hotel booking data and present business insights through KPI cards and visualizations.

### 1. 📊 Hotel Booking Overview & Trend Analysis

This dashboard provides a high-level overview of hotel booking performance through four key performance indicators (KPIs):

- 💰 **Average Booking Value:** 334
- 👥 **Total Guests:** Approximately 5K
- 🏨 **Total Bookings:** Approximately 2K
- 💵 **Total Revenue:** 577K

It also includes two monthly trend visualizations:

- 📈 **Monthly Revenue Trend:** Displays changes in aggregated booking amounts over time.
- 📉 **Monthly Booking Trend:** Shows changes in booking volume across different months.

These visualizations help users understand overall booking activity and observe trends over time.

![Hotel Booking Overview & Trend Analysis](https://github.com/YashMohakar/Snowflake-Hotel-Booking-Analytics/blob/main/Dashboard/screenshoots/Screenshot%202026-12-28%20143453.png)
![Hotel Booking Overview & Trend Analysis](https://github.com/YashMohakar/Snowflake-Hotel-Booking-Analytics/blob/main/Dashboard/screenshoots/Screenshot%202026-12-28%20143530.png)
![Hotel Booking Overview & Trend Analysis](https://github.com/YashMohakar/Snowflake-Hotel-Booking-Analytics/blob/main/Dashboard/screenshoots/Screenshot%202026-12-28%20143539.png?raw=true)

### 2. 📈 Hotel Booking Business Analysis

This dashboard presents three analytical visualizations to explore hotel booking performance in more detail.

**🏙️ Top 5 Cities by Revenue**

Compares the five highest-ranking hotel cities based on aggregated booking amounts. It helps identify cities with higher recorded booking values.

**📋 Booking Status Analysis**

Displays the distribution of booking statuses, including Confirmed, Cancelled, and No-Show bookings. It provides an overview of booking outcomes.
![Hotel Booking status](https://github.com/YashMohakar/Snowflake-Hotel-Booking-Analytics/blob/main/Dashboard/screenshoots/Screenshot%202026-12-28%20143556.png?raw=true)
**🛏️ Bookings by Room Type**

Compares booking volumes across Deluxe, Suite, and Standard room categories. It helps understand the distribution of bookings among different room types.

![Hotel Booking Business Analysis_by_Roomtype](https://github.com/YashMohakar/Snowflake-Hotel-Booking-Analytics/blob/main/Dashboard/screenshoots/Screenshot%202026-12-28%20143613.png?raw=true)

---

## 👨‍💻 About the Author

**Yash Mohakar**

Final-Year Engineering Student | Aspiring Data Engineer

Interested in building data pipelines, working with cloud data warehouses, and transforming raw data into meaningful business insights.

📌 **GitHub:** [Yash Mohakar](https://github.com/YashMohakar)
📌 **linkedin:** [Yash Mohakar](https://www.linkedin.com/in/yash-mohakar-a72424291/)
📌 **Email:** [yashmohakar02@gmail.com](mailto:yashmohakar02@gmail.com)

---

<p align="center">
  ⭐ If you find this project useful, consider giving it a star!
</p>
