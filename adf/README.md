Azure Data Factory (ADF) artifacts:
- `adf/arm_template.json`: Sample ARM template for creating a Data Factory instance (edit before use)
- `adf/pipeline_copy.json`: Example pipeline JSON that uses a Copy activity to copy CSV from ADLS (raw) to ADLS (staging) or Synapse

To deploy ADF from ARM template:
az deployment group create --resource-group $RESOURCE_GROUP --template-file adf/arm_template.json --parameters factoryName=$ADF_NAME location=$LOCATION
