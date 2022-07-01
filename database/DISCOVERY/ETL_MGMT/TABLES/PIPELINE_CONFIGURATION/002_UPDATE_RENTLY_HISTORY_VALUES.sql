/* DO NOT RUN AS PART OF AN INSTALLATION */
UPDATE etl_mgmt.batch_pipeline_configuration SET batch_configuration_key = 'Land data from Rently History' WHERE pipeline_key LIKE 'RAW_RENTLY_HISTORY_ETL.%';
UPDATE etl_mgmt.batch_pipeline_configuration SET batch_configuration_key = 'Stage data from Rently History' WHERE pipeline_key LIKE 'RAW_RENTLY_HISTORY.%';