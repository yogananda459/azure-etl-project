#!/usr/bin/env bash
set -e
# Edit these variables
RESOURCE_GROUP="your-resource-group"
LOCATION="eastus"
STORAGE_ACCOUNT="yourstorageacct"
CONTAINER_RAW="raw"
CONTAINER_STAGING="staging"
CONTAINER_CURATED="curated"
ADF_NAME="your-adf-name"
DATABRICKS_WORKSPACE="https://adb-<workspace>.azuredatabricks.net"
ACTION="$1"

if [ "$ACTION" == "upload_data" ]; then
  echo "Uploading sample CSV to ADLS Gen2 raw container..."
  az storage blob upload --account-name $STORAGE_ACCOUNT --container-name $CONTAINER_RAW --file data/sales_data.csv --name sales_data.csv
elif [ "$ACTION" == "deploy_adf" ]; then
  echo "Deploy ADF via ARM template (edit variables and parameters)"
  az deployment group create --resource-group $RESOURCE_GROUP --template-file adf/arm_template.json --parameters factoryName=$ADF_NAME
elif [ "$ACTION" == "run_databricks" ]; then
  echo "Run Databricks notebook (configure databricks-cli and token)"
  echo "This step assumes you created a job in Databricks that points to databricks/notebooks/transform.py"
  databricks runs submit --json-file databricks/job_payload.json
elif [ "$ACTION" == "run_synapse_transform" ]; then
  echo "Run Synapse transform stored proc via sqlcmd or synapse studio"
  echo "sqlcmd -S <your_synapse_sql_endpoint> -U <user> -P <pass> -d <db> -Q \"EXEC etl_schema.transform_staging_to_clean\""
else
  echo "Usage: bash deploy.sh [upload_data|deploy_adf|run_databricks|run_synapse_transform]"
fi
