
from pyspark.sql import SparkSession
from pyspark.sql import functions as F

# Initialize Spark Session
spark = SparkSession.builder \
    .appName("CITY_PROBLEM_RADAR") \
    .master("local[2]") \
    .getOrCreate()

try:
    # Read civic complaints from HDFS
    input_path = "hdfs://localhost:9000/city_problem_radar/raw/civic_complaints.csv"

    df = spark.read \
        .option("header", "true") \
        .option("inferSchema", "true") \
        .csv(input_path)

    print("Civic complaints data loaded successfully!")

    # Display DataFrame structure and records
    df.printSchema()
    df.show(5, truncate=False)

    # Count total complaints
    total_complaints = df.count()
    print("Total Complaints:", total_complaints)

    # City-wise analysis
    city_counts = df.groupBy("city").count().orderBy("city")
    print("City-wise Complaint Analysis:")
    city_counts.show()

    # Category-wise analysis
    category_counts = df.groupBy("category").count().orderBy("category")
    print("Category-wise Complaint Analysis:")
    category_counts.show()

    # Status-wise analysis
    status_counts = df.groupBy("status").count().orderBy("status")
    print("Status-wise Complaint Analysis:")
    status_counts.show()

    # City and category analysis
    city_category_counts = df.groupBy("city", "category") \
        .count().orderBy("city", "category")
    print("City-wise Category Analysis:")
    city_category_counts.show()

    # Check missing values
    null_counts = df.select([
        F.sum(F.col(c).isNull().cast("int")).alias(c)
        for c in df.columns
    ])
    print("Missing Values Analysis:")
    null_counts.show()

    # Check blank values
    blank_counts = df.select([
        F.sum(
            F.when(F.trim(F.col(c).cast("string")) == "", 1).otherwise(0)
        ).alias(c)
        for c in df.columns
    ])
    print("Blank Values Analysis:")
    blank_counts.show()

    # Validate missing and blank values
    null_total = sum(
        row[c] or 0 for row in null_counts.collect()
        for c in df.columns
    )
    blank_total = sum(
        row[c] or 0 for row in blank_counts.collect()
        for c in df.columns
    )

    if null_total > 0 or blank_total > 0:
        raise ValueError("DATA QUALITY FAILED: Missing or blank values found!")
    else:
        print("MISSING AND BLANK VALIDATION: PASSED")

    # Check duplicate complaint IDs
    duplicate_ids = df.groupBy("complaint_id") \
        .count().filter(F.col("count") > 1)

    print("Duplicate Complaint ID Analysis:")
    duplicate_ids.show()

    duplicate_count = duplicate_ids.count()
    print("Total Duplicate Complaint IDs:", duplicate_count)

    if duplicate_count > 0:
        raise ValueError("DATA QUALITY FAILED: Duplicate complaint IDs found!")
    else:
        print("DUPLICATE ID VALIDATION: PASSED")

    # Validate complaint statuses
    valid_statuses = [
        "Verified", "Assigned", "In Progress",
        "Resolved", "Rejected", "Reopen"
    ]

    invalid_statuses = df.filter(
        F.col("status").isNull() |
        (~F.col("status").isin(valid_statuses))
    )

    invalid_status_count = invalid_statuses.count()
    print("Total Invalid Complaint Statuses:", invalid_status_count)

    if invalid_status_count > 0:
        invalid_statuses.select("complaint_id", "status").show()
        raise ValueError("DATA QUALITY FAILED: Invalid complaint statuses found!")
    else:
        print("STATUS VALIDATION: PASSED")

    # Validate complaint categories
    valid_categories = [
        "Road", "Water", "Garbage", "Streetlight", "Drainage"
    ]

    invalid_categories = df.filter(
        F.col("category").isNull() |
        (~F.col("category").isin(valid_categories))
    )

    invalid_category_count = invalid_categories.count()
    print("Total Invalid Complaint Categories:", invalid_category_count)

    if invalid_category_count > 0:
        invalid_categories.select("complaint_id", "category").show()
        raise ValueError("DATA QUALITY FAILED: Invalid complaint categories found!")
    else:
        print("CATEGORY VALIDATION: PASSED")
    # Map CSV categories to standardized MySQL categories
    category_mapping = {
        "Road": "Roads and Potholes",
        "Water": "Water Supply",
        "Garbage": "Garbage and Sanitation",
        "Streetlight": "Street Lights",
        "Drainage": "Drainage"
    }

    mapping_expr = F.create_map(
        *[
            item
            for pair in category_mapping.items()
            for item in (F.lit(pair[0]), F.lit(pair[1]))
        ]
    )

    df = df.withColumn(
        "standardized_category",
        F.element_at(mapping_expr, F.col("category"))
    )

    print("STANDARDIZED CATEGORY MAPPING:")
    df.select("category", "standardized_category").distinct().show()

    # Validate complaint cities
    valid_cities = ["Pune", "Mumbai", "Nagpur", "Amravati"]

    invalid_cities = df.filter(
        F.col("city").isNull() |
        (~F.col("city").isin(valid_cities))
    )

    invalid_city_count = invalid_cities.count()
    print("Total Invalid Complaint Cities:", invalid_city_count)

    if invalid_city_count > 0:
        invalid_cities.select("complaint_id", "city").show()
        raise ValueError("DATA QUALITY FAILED: Invalid complaint cities found!")
    else:
        print("CITY VALIDATION: PASSED")

    # Validate complaint reported dates
    invalid_dates = df.filter(F.col("reported_at").isNull())

    invalid_date_count = invalid_dates.count()
    print("Total Invalid Complaint Dates:", invalid_date_count)

    if invalid_date_count > 0:
        invalid_dates.select("complaint_id", "reported_at").show()
        raise ValueError("DATA QUALITY FAILED: Invalid complaint dates found!")
    else:
        print("DATE VALIDATION: PASSED")

    # Save processed data in Parquet format
    output_path = "hdfs://localhost:9000/city_problem_radar/processed/civic_complaints_parquet"

    df.write \
        .mode("overwrite") \
        .parquet(output_path)

    print("Data successfully saved in Parquet format!")

    # Read and validate saved Parquet data
    parquet_df = spark.read.parquet(output_path)
    parquet_count = parquet_df.count()

    print("Parquet Records Count:", parquet_count)

    if total_complaints == parquet_count:
        print("DATA VALIDATION: PASSED")
    else:
        raise ValueError("DATA VALIDATION: FAILED - Record count mismatch!")

    print("Spark Session created successfully!")
    print("Spark Version:", spark.version)

finally:
    # Always stop Spark Session
    spark.stop()
