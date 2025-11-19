# Azure ETL Demo: ADLS Gen2 → Azure Data Factory → Synapse → Power BI

This repository contains a minimal, ready-to-use example to demonstrate an end-to-end ETL on Azure:
1. Upload CSV to ADLS Gen2 (raw container)
2. Azure Data Factory (ADF) copies CSV into staging (ADLS or Synapse)
3. Databricks / Synapse Spark or SQL pool transforms data into final table
4. Power BI connects to Synapse (or directly to ADLS via Lakehouse) for visualization

## Contents
- `data/` - sample CSV
- `adf/` - sample ADF ARM template + pipeline JSON
- `synapse/` - SQL scripts for creating and transforming tables
- `databricks/` - sample Databricks notebook (python) for transformation using Delta
- `deploy.sh` - sample az & databricks CLI commands to prepare resources & run jobs
- `requirements.txt` - Python dependencies for Databricks job
- `docs/architecture.md` - architecture explanation

## Prerequisites
- Azure subscription with billing enabled
- az cli & databricks cli installed & authenticated
- Service Principal or user with required permissions
- Storage account with hierarchical namespace (ADLS Gen2)
- (Optional) Databricks workspace or Synapse workspace

## Quickstart (high-level)
1. Edit variables in `deploy.sh` (RESOURCE_GROUP, LOCATION, STORAGE_ACCOUNT, CONTAINER, WORKSPACE)
2. Upload sample CSV: `az storage blob upload ...`
3. Deploy ADF pipeline: use ARM template in `adf/` or create pipeline via Azure Portal
4. Run Databricks notebook or Synapse job to transform data
5. Connect Power BI to the Synapse dedicated SQL pool or to the Delta Lake path

See folder READMEs for details.
