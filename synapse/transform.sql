-- Transform staging into clean_sales with business rule
CREATE OR ALTER PROCEDURE etl_schema.transform_staging_to_clean
AS
BEGIN
  SET NOCOUNT ON;

  INSERT INTO etl_schema.clean_sales (order_id, customer, amount, order_date, amount_category)
  SELECT
    order_id,
    customer,
    amount,
    order_date,
    CASE
      WHEN amount >= 3000 THEN 'High'
      WHEN amount >= 1500 THEN 'Medium'
      ELSE 'Low'
    END as amount_category
  FROM etl_schema.staging_sales;
END
