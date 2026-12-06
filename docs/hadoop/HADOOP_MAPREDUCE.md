# Hadoop MapReduce - CITY PROBLEM RADAR

## 1. Overview

This module processes civic complaint data using Hadoop MapReduce.

## 2. Input Dataset

- File: civic_complaints.csv
- Storage: Hadoop Distributed File System (HDFS)
- Total records: 15 complaints
- Cities: Pune, Mumbai, Nagpur, Amravati

## 3. HDFS Input Location

`/city_problem_radar/raw/civic_complaints.csv`

## 4. MapReduce Components

### Mapper

File: `backend/mapper.py`

- Reads CSV records.
- Skips the header.
- Extracts city names.
- Emits city name with count 1.

### Reducer

File: `backend/reducer.py`

- Receives city-wise records.
- Aggregates complaint counts.
- Produces total complaints per city.

## 5. Hadoop Streaming

Hadoop Streaming executes Python Mapper and Reducer scripts using Hadoop MapReduce.

## 6. Output Location

`/city_problem_radar/output/city_wise_complaints`

## 7. Final Results

| City | Complaint Count |
|---|---:|
| Amravati | 3 |
| Mumbai | 4 |
| Nagpur | 4 |
| Pune | 4 |
| **Total** | **15** |

## 8. Job Execution Results

- Map input records: 16
- Map output records: 15
- Reduce input groups: 4
- Reduce output records: 4
- Failed shuffles: 0
- Job status: SUCCESS

## 9. Conclusion

The Hadoop MapReduce pipeline successfully processes civic complaint data and generates city-wise complaint counts.
