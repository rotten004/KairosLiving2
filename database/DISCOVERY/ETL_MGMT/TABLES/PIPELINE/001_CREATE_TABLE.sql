/*CHANGE*/
CREATE OR REPLACE TABLE ETL_MGMT.PIPELINE (
  PIPELINE_KEY VARCHAR NOT NULL --Uniquely defined key that will be used to refer to this process
, PIPELINE_GROUP VARCHAR NULL --[Informational] A tag to group different processes together
, PIPELINE_ADF_CHILD VARCHAR NULL --(ADF Copy - Azure SQL Database, ELT - Azure SQL Database) Tells ADF which child pipeline should execute this step in the batch 
, PIPELINE_APPROACH VARCHAR NULL --(<<<ADF>>>: {FullRefresh, DateTimeCDC} <<<ELT>>>: {KillNFill, Upsert,  Append}) Tells ADF which approach should be passed to the pipeline which will execute this step in the batch

, SOURCE_SYSTEM_KEY VARCHAR NULL --Uniquely defined key that will be used to refer to the correct source system, must tie back to Metadata.ProcessSystem.SystemKey
, SOURCE_SCHEMA VARCHAR NULL --The schema containing the source object (the name should be enclosed only when required)
, SOURCE_OBJECT VARCHAR NULL --The source object name can be a table, view or similar construct (the name should be enclosed only when required)
, SOURCE_OBJECT_DESCRIPTION VARCHAR NULL --[Informational] Description of the source object

, TARGET_SYSTEM_KEY VARCHAR NULL --Uniquely defined key that will be used to refer to the correct target system, must tie back to Metadata.ProcessSystem.SystemKey
, TARGET_SCHEMA VARCHAR NULL --The schema containing the target table (the name should be enclosed only when required)
, TARGET_OBJECT VARCHAR NOT NULL --The target object name (enclosure should be omitted, and only applied when refrenced)
, TARGET_BUSINESS_ALIAS VARCHAR NULL --Used when creating automatic views off of data warehouse facts and dimensions (mainly to insert spaces in to table names before BI ingest)
, TARGET_OBJECT_DESCRIPTION VARCHAR NULL --[Informational] Description of the target object

, PROCESS_LAST_RUN_ENDTIME TIMESTAMP_NTZ NULL --Holds the last dateimte when this process completed (success or failure)
, PROCESS_LAST_STATUS VARCHAR NULL --Running, Failed, Completed

, CHANGE_TRACKING_WORKING_REVISION INTEGER  NULL --The Change Tracking Revision is stored in this field after the landing process completes successfuly
, CHANGE_TRACKING_COMPLETED_REVISION INTEGER  NULL --The Change Tracking Revision is stored in this field after the staging process associated with this landing process in Metadata.ProcessDependency completes successfuly

, DATETIME_CDC_FIELD_NAME VARCHAR NULL --The source field which should be used for DateTimeCDC for this process
, DATETIME_CDC_WORKING_VALUE TIMESTAMP_NTZ NULL --The maximum value of the DateTimeCDCFieldName is stored in this field after the landing process completes successfuly
, DATETIME_CDC_COMPLETED_VALUE TIMESTAMP_NTZ NULL --The maximum value of the DateTimeCDCFieldName is stored in this field after the staging process associated with this landing process in Metadata.ProcessDependency completes successfuly
, CONSTRAINT PK_PIPELINE PRIMARY KEY (PIPELINE_KEY)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS ETL_MGMT.PIPELINE;