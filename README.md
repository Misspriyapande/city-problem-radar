# CITY PROBLEM RADAR

A Multi-City Civic Complaint Intelligence and Data Engineering Project.

## 1. Project Overview

CITY PROBLEM RADAR is a civic intelligence platform concept designed to collect, organize, track and analyze civic complaints across multiple Indian cities.

The project demonstrates how civic complaint data can be stored, processed, validated and transformed into analytical datasets.

## 2. Target Users

- Citizens
- City Administrators
- Data Analysts

## 3. Supported Cities

- Pune
- Mumbai
- Nagpur
- Amravati

## 4. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data processing |
| SQL | Database operations |
| MySQL 8.0 | Relational database |
| Apache Hadoop 3.5 | Distributed storage and MapReduce |
| HDFS | Distributed file storage |
| Apache Spark / PySpark 4.3 | Data processing and analytics |
| Parquet | Processed data storage |
| Git and GitHub | Version control |

## 5. Project Architecture

1. Source: Civic complaints CSV.
2. Storage: Hadoop Distributed File System (HDFS).
3. Processing: Hadoop MapReduce and PySpark.
4. Validation: Data quality checks and category standardization.
5. Output: Processed Parquet datasets.
6. Database: MySQL relational schema and master data.

## 6. Project Structure

- `backend/` — Python MapReduce and PySpark scripts.
- `data/` — Sample civic complaints CSV.
- `database/` — MySQL schema and seed data exports.
- `docs/` — Business, database, ERD and processing documentation.

## 7. Sample Dataset

The sample dataset contains 15 civic complaints from four cities.

Categories:
- Road
- Water
- Garbage
- Streetlight
- Drainage

## 8. Data Processing

The PySpark pipeline performs:
- CSV ingestion from HDFS.
- City-wise, category-wise and status-wise analysis.
- Missing and blank value checks.
- Duplicate complaint ID validation.
- Invalid status, category, city and date validation.
- Standardization of five complaint categories.
- Parquet output generation.

## 9. Data Quality Results

| Validation | Result |
|---|---:|
| Total records | 15 |
| Missing values | 0 |
| Blank values | 0 |
| Duplicate IDs | 0 |
| Invalid statuses | 0 |
| Invalid categories | 0 |
| Invalid cities | 0 |
| Invalid dates | 0 |
| Parquet records | 15 |

All seven data quality validations passed on the sample dataset.

## 10. Documentation

- [Business Requirements](docs/BRD.md)
- [Database Design](docs/database_design/DATABASE_DESIGN.md)
- [Entity Relationship Diagram](docs/erd/ENTITY_RELATIONSHIP_DIAGRAM.md)
- [Hadoop MapReduce](docs/hadoop/HADOOP_MAPREDUCE.md)
- [PySpark Processing](docs/pyspark/PYSPARK_PROCESSING.md)

## 11. Project Status and Scope

Completed modules include database schema design, master data, Hadoop MapReduce processing, PySpark data processing, category standardization, Parquet generation and data quality verification.

This repository currently demonstrates the data engineering foundation of the platform. A complete application interface, REST API and production deployment are not yet implemented.

## 12. Author

Developed as a Data Engineering portfolio project.
