# Data Warehouse and Analytics Project

Welcome to the **Data Warehouse and Analytics Project** repository! 🚀  
This project demonstrates an end-to-end data warehousing and analytics solution using **SQL Server (T-SQL)**—from ingesting raw CSV data and implementing the Medallion Architecture to building a Star Schema ready for business intelligence and actionable insights.

---

## 🏗️ Data Architecture

The data architecture for this project follows the **Medallion Architecture** with **Bronze**, **Silver**, and **Gold** layers:

![Data Architecture](docs/data_architecture.png)

1. **Bronze Layer**: Stores raw data as-is from source systems. Data is ingested via batch full-load (`TRUNCATE & INSERT`) from CSV files into SQL Server.
2. **Silver Layer**: Applies data cleansing, deduplication, standardization, and normalization to prepare data for integration.
3. **Gold Layer**: Houses business-ready data modeled into a **Star Schema** (`fact_sales`, `dim_customers`, `dim_products`) optimized for reporting and analytics.

---

## 📖 Project Overview

This project covers the core lifecycle of a modern Data Warehouse:

1. **Data Architecture**: Designing a scalable Medallion Architecture (**Bronze**, **Silver**, and **Gold**).
2. **ETL Pipelines**: Extracting, transforming, and loading multi-source data (**CRM** and **ERP**) into SQL Server using T-SQL Stored Procedures.
3. **Data Modeling**: Developing Fact and Dimension tables with Surrogate Keys optimized for analytical queries.
4. **Analytics & Reporting**: Creating SQL-based exploratory data analysis (EDA) and KPI reports.

🎯 **Key Skills Demonstrated:**
- SQL Development (T-SQL)
- Data Architecture & Modeling (Star Schema)
- ETL Pipeline Development (`BULK INSERT`, Stored Procedures, Error Handling)
- Data Quality Auditing & Cleansing
- Business Analytics

---

## 🛠️ Tech Stack & Tools

- **Database Engine**: [SQL Server Express](https://www.microsoft.com/en-us/sql-server/sql-server-downloads)
- **IDE / GUI**: [SQL Server Management Studio (SSMS)](https://learn.microsoft.com/en-us/sql/ssms/download-sql-server-management-studio-ssms)
- **Version Control**: Git & GitHub
- **Diagramming**: [Draw.io](https://www.drawio.com/)
- **Datasets**: Raw CRM and ERP CSV files (located in `datasets/`)

---

## 🚀 Project Requirements

### Building the Data Warehouse (Data Engineering)
- **Objective**: Consolidate sales, customer, and product data from ERP and CRM systems into SQL Server to enable reliable analytical reporting.
- **Data Quality**: Cleanse anomalies (duplicates, nulls, invalid dates, inconsistent formatting) prior to modeling.
- **Integration**: Merge CRM and ERP tables into a unified, user-friendly Star Schema.
- **Scope**: Focused on the latest snapshot dataset (full load).
- **Documentation**: Provide clear data lineage, diagrams, and a data catalog.

### BI: Analytics & Reporting (Data Analysis)
- **Customer Behavior**: Segmentation, demographics, and purchasing patterns.
- **Product Performance**: Top-performing categories, subcategories, and pricing analysis.
- **Sales Trends**: Revenue growth, order volume, and delivery performance over time.

---

## 📂 Repository Structure

```text
SQL-DataWarehouse-Project/
│
├── datasets/                           # Raw datasets (source_crm/ and source_erp/)
│
├── docs/                               # Documentation and architecture diagrams
│   ├── data_architecture.png           # Rendered architecture diagram
│   ├── data_architecture.drawio        # Editable Draw.io architecture file
│   ├── data_flow.drawio                # Data flow diagram (Bronze -> Silver -> Gold)
│   ├── data_models.drawio              # Star Schema data model diagram
│   ├── data_catalog.md                 # Data dictionary and field descriptions
│   └── naming-conventions.md           # Naming guidelines for schemas, tables, and columns
│
├── scripts/                            # SQL scripts for ETL and modeling
│   ├── bronze/                         # DDL and Stored Procedure for raw data loading
│   ├── silver/                         # DDL and Stored Procedure for data cleansing
│   └── gold/                           # SQL Views for Star Schema (dim & fact)
│
├── tests/                              # Data quality and integrity check scripts
│
├── README.md                           # Project overview and instructions
├── LICENSE                             # MIT License
└── .gitignore                          # Files ignored by Git
