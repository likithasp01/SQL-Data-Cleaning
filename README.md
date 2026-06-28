# Cafe Sales Data Cleaning Project (SQL)

## Problem Statement

Raw transactional data often contains inconsistencies, missing values, invalid entries, and formatting issues that can impact the accuracy of business analysis. This project focuses on cleaning and preparing a cafe sales dataset using SQL to create a reliable and analysis-ready dataset for reporting and future analytics.

---

## Dataset

The dataset contains **10,000 cafe transaction records** with the following information:

* Transaction ID
* Item
* Quantity
* Price Per Unit
* Total Spent
* Payment Method
* Location
* Transaction Date

---

## Tools Used

* **MySQL**
* **SQL**
* **CSV Dataset**

---

## Process

###  Data Collection

* Imported the cafe sales dataset into MySQL.

###  Data Cleaning

* Created a staging table to preserve the original dataset.
* Renamed columns for consistency and readability.
* Trimmed unwanted spaces from text fields.
* Identified duplicate records using window functions.
* Replaced invalid values such as **ERROR**, **UNKNOWN**, and **N/A** with appropriate NULL values.
* Converted columns to appropriate data types.
* Standardized transaction date formats.
* Validated calculated fields to ensure data accuracy.

###  Data Validation

* Verified that:

  * **Quantity × Price = Total Spent**
* Identified inconsistent records requiring further review.

### Final Dataset Preparation

* Produced a clean, standardized dataset ready for exploratory data analysis (EDA), reporting, and dashboard development.

---

## Key Findings

* Identified and corrected inconsistent data entries.
* Improved data quality by standardizing formats and handling invalid values.
* Ensured numerical calculations matched recorded transaction totals.
* Prepared a reliable dataset suitable for business analysis and visualization.
* Established a structured SQL data-cleaning workflow applicable to real-world datasets.

---

## SQL Concepts Demonstrated

* CREATE TABLE
* INSERT INTO
* ALTER TABLE
* UPDATE
* TRIM()
* STR_TO_DATE()
* Window Functions
* ROW_NUMBER()
* GROUP BY
* HAVING
* Data Type Conversion
* Data Validation

---

