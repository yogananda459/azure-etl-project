# Databricks / PySpark simple ETL example (run as a job)
from pyspark.sql import SparkSession
from pyspark.sql.functions import when, col, to_date

spark = SparkSession.builder.appName("azure-etl-demo").getOrCreate()

raw_path = "abfss://raw@<STORAGE_ACCOUNT>.dfs.core.windows.net/sales_data.csv"
staging_delta_path = "abfss://staging@<STORAGE_ACCOUNT>.dfs.core.windows.net/staging/sales_delta"
clean_delta_path = "abfss://curated@<STORAGE_ACCOUNT>.dfs.core.windows.net/curated/clean_sales"

df = spark.read.option("header", "true").csv(raw_path)
df = df.withColumn("order_id", col("order_id").cast("long"))                .withColumn("amount", col("amount").cast("double"))                .withColumn("order_date", to_date(col("order_date"), "yyyy-MM-dd"))

# write staging as Delta
df.write.format("delta").mode("overwrite").save(staging_delta_path)

# transformation and write clean data
df_clean = df.withColumn("amount_category", when(col("amount") >= 3000, "High")
                                         .when(col("amount") >= 1500, "Medium")
                                         .otherwise("Low"))
df_clean.write.format("delta").mode("overwrite").save(clean_delta_path)

print("ETL job completed.")
