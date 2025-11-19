# Architecture

ADLS Gen2 (raw/staging/curated) -> Azure Data Factory (Copy Activity) -> Databricks/Synapse transformations -> Synapse dedicated pool or Lakehouse -> Power BI

Notes:
- Use service principal authentication for programmatic access
- Protect secrets with Key Vault and ADF Linked Services or Databricks secrets
- For production, add monitoring, retries, DLQ handling, and CI/CD via Azure DevOps or GitHub Actions
