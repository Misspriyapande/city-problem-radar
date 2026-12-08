# PySpark Data Processing

## 1. Project Overview

CITY PROBLEM RADAR is a multi-city civic complaint intelligence platform.

The PySpark module processes civic complaint data stored in Hadoop HDFS and performs data analysis, data quality validation, and Parquet storage.

The pipeline uses Apache Spark in local execution mode.
## 2. Input Data

Source: Hadoop Distributed File System (HDFS)

Input file:
`/city_problem_radar/raw/civic_complaints.csv`

Total records: 15

The dataset contains the following columns:

- complaint_id
- city
- category
- description
- location
- reported_at
- status

- complaint_id
- city
- category
- description
- location
- reported_at
- status

The dataset contains mock civic complaint records from Pune, Mumbai, Nagpur, and Amravati.

## 3. Data Processing and Analytics

The PySpark pipeline performs the following operations:

1. Reads civic complaint CSV data from HDFS.
2. Applies a structured schema to the input data.
3. Calculates total complaint records.
4. Performs city-wise complaint analysis.
5. Performs category-wise complaint analysis.
6. Performs status-wise complaint analysis.
7. Performs city-wise and category-wise analysis.

These transformations help identify complaint distribution across cities, categories, and statuses.
## 4. Data Quality Validation

The pipeline performs data quality checks to ensure reliable data.

Validation checks include:

1. Missing value validation.
2. Blank value validation.
3. Duplicate complaint ID validation.
4. Complaint status validation.
5. Complaint category validation.
6. City validation.
7. Reported date validation.

All seven validation checks passed successfully on the sample dataset.

No missing values, blank values, duplicate complaint IDs, or invalid records were detected.


## 5. Parquet Storage

After successful data quality validation, the processed civic complaint data is stored in Apache Parquet format.

**HDFS Output Path:**

`/city_problem_radar/processed/civic_complaints_parquet`

**Storage Format:** Apache Parquet

**Write Mode:** Overwrite

The pipeline reads the saved Parquet data again and verifies its record count against the original dataset.

- Original Records: 15
- Parquet Records: 15
- Data Validation: PASSED

## 6. Technology Stack

The PySpark processing module uses the following technologies:

- Apache Spark 4.3.0
- PySpark
- Python 3.12
- Hadoop HDFS 3.5.0
- Apache Parquet
- Ubuntu Linux (WSL)

## 7. Execution

The PySpark pipeline can be executed from the project root directory using:

```bash
python backend/spark_processing.py
```

The pipeline reads input data from HDFS, performs analytics and validation, and writes processed data back to HDFS in Parquet format.

## 8. Execution Results

The pipeline executed successfully on the sample dataset.

| Metric | Result |
|---|---:|
| Total Complaints | 15 |
| Pune | 4 |
| Mumbai | 4 |
| Nagpur | 4 |
| Amravati | 3 |
| Missing Values | 0 |
| Blank Values | 0 |
| Duplicate IDs | 0 |
| Parquet Records | 15 |

All seven data quality validations passed successfully.

## 9. Conclusion

The PySpark module successfully processes multi-city civic complaint data using Apache Spark and Hadoop HDFS.

It performs distributed data processing transformations, data quality checks, analytical aggregations, and Parquet storage.

This module establishes the data processing layer of the CITY PROBLEM RADAR platform.

