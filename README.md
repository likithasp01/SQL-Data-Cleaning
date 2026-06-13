# Cafe Sales Data Cleaning Project (SQL)

## Overview

This project focuses on cleaning and preparing a cafe sales dataset using SQL. The dataset contains transaction records, product information, payment methods, locations, and sales data. The goal is to transform raw data into a clean and reliable dataset suitable for analysis and reporting.

## Dataset Information

The dataset contains 10,000 transaction records with the following fields:

* Transaction ID
* Item
* Quantity
* Price Per Unit
* Total Spent
* Payment Method
* Location
* Transaction Date

## Project Objectives

* Create a staging table for data cleaning.
* Standardize column names.
* Remove inconsistencies in the dataset.
* Handle missing and invalid values.
* Convert data types appropriately.
* Validate calculated fields.
* Prepare the dataset for exploratory data analysis (EDA).

## Tools Used

* MySQL
* SQL
* CSV Dataset

## Files Included

```text
Cafe-SQL-Data-Cleaning/
│
├── cafe.csv
├── SQL Cleaning Cafe Datasets.sql
└── README.md
```

## Data Cleaning Steps

### 1. Created Staging Table

A staging table was created to preserve the original dataset.

```sql
CREATE TABLE cafe_staging
LIKE cafe;
```

### 2. Copied Raw Data

```sql
INSERT INTO cafe_staging
SELECT * FROM cafe;
```

### 3. Renamed Columns

Renamed columns for easier querying and consistency.

Examples:

* Transaction ID → transaction_id
* Transaction Date → transaction_date
* Price Per Unit → price
* Total Spent → total_spent

### 4. Checked for Duplicate Records

Used the ROW_NUMBER() window function to identify potential duplicates.

### 5. Trimmed Unwanted Spaces

```sql
UPDATE cafe_staging
SET Item = TRIM(Item);
```

### 6. Handled Invalid Values

Replaced values such as:

* ERROR
* UNKNOWN
* N/A

with NULL values where appropriate.

### 7. Converted Data Types

Converted:

* total_spent → DOUBLE
* transaction_date → DATE

### 8. Standardized Date Format

```sql
UPDATE cafe_staging
SET transaction_date =
STR_TO_DATE(transaction_date,'%Y-%m-%d');
```

### 9. Data Validation

Verified that:

```sql
Quantity × Price = Total Spent
```

to identify inconsistent records.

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

## Key Learning Outcomes

* Real-world data cleaning workflow
* Data quality assessment
* SQL data transformation techniques
* Data preparation for analytics projects

## Future Improvements

* Remove duplicate records automatically.
* Build exploratory data analysis queries.
* Create SQL views for reporting.
* Connect dataset to Power BI for visualization.


