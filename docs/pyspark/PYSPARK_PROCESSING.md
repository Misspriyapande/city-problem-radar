# PySpark Data Processing

## 1. Project Overview

CITY PROBLEM RADAR is a multi-city civic complaint intelligence platform.

The PySpark module processes civic complaint data stored in Hadoop HDFS and performs data analysis, data quality validation, category standardization, and Parquet storage.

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

The dataset contains mock civic complaint records from Pune, Mumbai, Nagpur, and Amravati.

## 3. Data Processing and Analytics

The PySpark pipeline performs the following operations:

1. Reads civic complaint CSV data from HDFS.
2. Infers the input schema.
3. Calculates total complaint records.
4. Performs city-wise complaint analysis.
5. Performs category-wise complaint analysis.
6. Performs status-wise complaint analysis.
7. Performs city-wise and category-wise analysis.
8. Standardizes complaint categories using a mapping transformation.

### Category Standardization

The original `category` column is preserved.

A new column named `standardized_category` is added to align CSV categories with the standardized MySQL complaint category names.

| Original Category | Standardized Category |
|---|---|
| Road | Roads and Potholes |
| Water | Water Supply |
| Garbage | Garbage and Sanitation |
| Streetlight | Street Lights |
| Drainage | Drainage |

The transformation uses PySpark column expressions and does not modify the original CSV source.

## 4. Data Quality Validation

The pipeline performs the following validation checks:

1. Missing value validation.
2. Blank value validation.
3. Duplicate complaint ID validation.
4. Complaint status validation.
5. Complaint category validation.
6. City validation.
7. Reported date validation.

All seven validation checks passed successfully on the 15-record sample dataset.

No missing values, blank values, duplicate complaint IDs, or invalid records were detected.

## 5. Parquet Storage

After successful data quality validation, the processed civic complaint data is stored in Apache Parquet format.

**Production HDFS Output Path:**

`/city_problem_radar/processed/civic_complaints_parquet`

**Storage Format:** Apache Parquet

**Write Mode in Main Script:** Overwrite

The pipeline reads the saved Parquet data again and verifies its record count against the original dataset.

### Isolated Pipeline Verification

To protect the existing production Parquet output, the complete pipeline was executed using a temporary test script and a separate HDFS output path.

**Test HDFS Output Path:**

`/city_problem_radar/processed/civic_complaints_parquet_pipeline_test`

**Test Write Mode:** errorifexists

| Metric | Result |
|---|---:|
| Original Records | 15 |
| Parquet Records | 15 |
| Total Columns | 8 |
| Standardized Category Column | Present |
| Data Validation | PASSED |

The saved Parquet output was independently read from HDFS and verified.

The original production Parquet output was not overwritten during this test.

## 6. Technology Stack

- Apache Spark 4.3.0
- PySpark
- Python 3.12
- Hadoop HDFS 3.5.0
- Apache Parquet
- Ubuntu Linux (WSL)

## 7. Execution

Activate the PySpark virtual environment:

```bash
source ~/data_engineering/venvs/pyspark/bin/activate
python backend/spark_processing.py
```
The pipeline reads input data from HDFS, performs analytics and validation, standardizes complaint categories, and writes processed data back to HDFS in Parquet format.

**Important:** The main script uses overwrite mode for its production output path. Verify the target path and protect existing data before executing it.

## 8. Execution Results

The complete isolated pipeline test executed successfully on the sample dataset.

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
| Invalid Statuses | 0 |
| Invalid Categories | 0 |
| Invalid Cities | 0 |
| Invalid Dates | 0 |
| Parquet Records | 15 |
| Parquet Columns | 8 |

All seven data quality validations passed successfully.

All five category mappings were verified.

## 9. Conclusion

The PySpark module successfully processes multi-city civic complaint data using Apache Spark and Hadoop HDFS.

It performs analytical aggregations, data quality checks, category standardization, and Parquet storage.

The processed data is independently verified after being read back from HDFS.

This module establishes the data processing layer of the CITY PROBLEM RADAR platform.
