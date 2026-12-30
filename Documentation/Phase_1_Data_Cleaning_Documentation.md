# Phase 1 — Data Cleaning & Validation

## 1. Project Overview

The Electric Vehicle Market & Registration Analytics project is an end-to-end data analytics project based on electric vehicle registration data.

The project integrates Python, MySQL, Power BI, Excel, and Machine Learning to analyze electric vehicle registrations, vehicle characteristics, market trends, and related business insights.

Phase 1 focuses on preparing reliable and analysis-ready datasets using Python before loading the data into MySQL and building downstream analytics.

---

## 2. Phase 1 Objective

The objective of Phase 1 is to:

- Understand the structure and grain of the source datasets.
- Identify data quality issues.
- Handle missing and inconsistent values appropriately.
- Correct unsuitable data types.
- Preserve the original raw data without modification.
- Validate the cleaned datasets.
- Prepare reliable datasets for the MySQL analysis phase.

The cleaning process follows a data-quality-first approach. Values were not removed simply because they were missing or unusual. Each issue was investigated before deciding whether to modify, retain, or leave the value as NULL.

---

## 3. Tools Used

- Python
- Pandas
- NumPy
- Jupyter Notebook
- CSV

---

## 4. Source Datasets

Two government-provided datasets were used for Phase 1:

### 4.1 Electric Vehicle Population Dataset

This dataset contains individual electric vehicle registration records.

- Records: 299,705
- Columns: 16
- Grain: One row represents one registered vehicle record.
- Unique identifier: DOL Vehicle ID

### 4.2 Electric Vehicle Population Size History Dataset

This dataset contains historical monthly electric vehicle population counts.

- Records: 116
- Columns: 4
- Date range: January 2017 to August 2026
- Grain: One row represents one monthly population snapshot.

---

## 5. Raw Data Preservation

The original source files were preserved without modification.

Project structure:

```text
datasets/
├── raw_dataset/
│   ├── Electric_Vehicle_Population_Data_20260922.csv
│   └── Electric_Vehicle_Population_Size_History_20260922.csv
│
└── cleaned_dataset/
    ├── EV_Population_Cleaned.csv
    └── EV_Population_Size_History_Cleaned.csv

---

## 6. Data Quality Assessment

Before cleaning, both datasets were inspected for:

- Missing values
- Duplicate records
- Duplicate identifiers
- Incorrect data types
- Invalid categorical values
- Formatting inconsistencies
- Unusual or potentially invalid values
- Cross-dataset consistency

### 6.1 Electric Vehicle Population Dataset

The population dataset contained 299,705 records and 16 columns.

Key findings:

| Data Quality Check | Result |
|---|---:|
| Total Records | 299,705 |
| Total Columns | 16 |
| Exact Duplicate Rows | 0 |
| Duplicate DOL Vehicle IDs | 0 |
| Missing County | 11 |
| Missing City | 11 |
| Missing Postal Code | 11 |
| Missing Electric Range | 26 |
| Missing Legislative District | 790 |
| Missing Vehicle Location | 20 |
| Missing Electric Utility | 11 |
| Missing 2020 GEOID | 11 |

### 6.2 Electric Vehicle Population Size History Dataset

The historical dataset contained 116 monthly records and 4 columns.

Key findings:

| Data Quality Check | Result |
|---|---:|
| Total Records | 116 |
| Total Columns | 4 |
| Missing Values | 0 |
| Duplicate Dates | 0 |
| Date Order | Chronological |
| Date Range | January 2017 – August 2026 |

The three vehicle count columns were initially stored as text because the values contained comma separators, such as `7,686` and `14,738`.

---

## 7. Cleaning Decisions & Data Transformation

Each data quality issue was reviewed before applying a transformation. The objective was to improve data usability while preserving the original meaning of the source data.

### 7.1 Electric Range

The `Electric Range` column contained 196,235 records with a value of `0`.

These zero values were investigated rather than being treated as valid zero-mile electric ranges. The dataset contains vehicles for which battery range information is unavailable or not applicable.

Therefore:

- Original raw values were preserved.
- `Electric Range = 0` was converted to `NULL` in the cleaned dataset.
- No external vehicle specifications were added.
- No rows were removed because of missing electric range.

After this transformation, the cleaned dataset contains 196,261 missing values in `Electric Range`, including the 26 records that were originally missing.

### 7.2 Postal Code

The `Postal Code` column was converted from a numeric representation to text.

This was necessary because postal codes are identifiers rather than numerical measurements.

Some postal codes had four digits because leading zeros were not preserved when the data was interpreted numerically.

These values were formatted to five digits.

Example:

```text
4412 → 04412
6903 → 06903
7042 → 07042
---

## 8. Historical Dataset Cleaning

The `Electric Vehicle Population Size History` dataset was cleaned separately from the vehicle population dataset.

### 8.1 Date Conversion

The `Date` column was initially stored as text.

It was converted to a datetime data type to support:

- Time-based analysis
- Monthly trend analysis
- Date filtering
- Power BI and SQL date operations

Final data type:

```text
datetime
---

## 9. Cross-Dataset Validation

After cleaning both datasets, cross-dataset checks were performed to ensure that the datasets are consistent with each other.

### 9.1 Latest Historical Total vs Population Dataset

The latest record in the historical dataset represents August 2026.

The `EV Total` for this latest record was compared with the total number of records in the Electric Vehicle Population dataset.

| Validation | Value |
|---|---:|
| Population Dataset Records | 299,705 |
| Latest Historical EV Total | 299,705 |
| Difference | 0 |
| Match | Yes |

The latest historical EV population total exactly matches the number of records in the Electric Vehicle Population dataset.

### 9.2 Validation Result

The cross-dataset validation confirms that the two datasets are consistent at the latest available reporting point.

This validation provides an additional data-quality check before moving the cleaned data into the MySQL analysis phase.

---

## 10. Final Dataset Validation

Final structural and quality checks were performed on the cleaned datasets.

### Electric Vehicle Population Dataset

| Validation Check | Result |
|---|---:|
| Total Rows | 299,705 |
| Total Columns | 16 |
| Exact Duplicate Rows | 0 |
| Duplicate DOL Vehicle IDs | 0 |
| DOL Vehicle IDs Unique | Yes |
| Electric Range Zero Values | 0 |
| Postal Code Data Type | Text |
| Model Year Range | 1999–2027 |

### Historical Dataset

| Validation Check | Result |
|---|---:|
| Total Rows | 116 |
| Total Columns | 4 |
| Missing Values | 0 |
| Duplicate Dates | 0 |
| Date Data Type | Datetime |
| Count Columns | Integer |
| PHEV + BEV = EV Total | Yes for all 116 records |

All major validation checks passed successfully.
---

## 11. Final Output Files

The cleaned datasets generated during Phase 1 are stored separately from the raw source files.

### Cleaned Datasets

```text
datasets/
└── cleaned_dataset/
    ├── EV_Population_Cleaned.csv
    └── EV_Population_Size_History_Cleaned.csv