-- Create schema and tables in Synapse (or in dedicated SQL pool)
CREATE SCHEMA IF NOT EXISTS etl_schema;

CREATE TABLE IF NOT EXISTS etl_schema.staging_sales (
  order_id BIGINT,
  customer NVARCHAR(100),
  amount FLOAT,
  order_date DATE
);

CREATE TABLE IF NOT EXISTS etl_schema.clean_sales (
  order_id BIGINT,
  customer NVARCHAR(100),
  amount FLOAT,
  order_date DATE,
  amount_category NVARCHAR(20)
);
