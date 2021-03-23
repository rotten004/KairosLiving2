/*CHANGE*/
DELETE FROM etl_mgmt.etl_config WHERE area = 'DATAHUB_LEAD_ONLY';

INSERT INTO etl_mgmt.etl_config (area,config_order,configuration) 
SELECT Column1 AS area, Column2 AS config_order, PARSE_JSON(Column3) AS configuration
FROM VALUES ('DATAHUB_LEAD_ONLY',1,
'{
   "SourceType":"Snowflake",
   "TaskName":"Load DV.SAT_LEAD_SALESFORCE",
   "TaskGroup":"Load Datahub",
   "PRIMARY_SOURCE_SCHEMA_NAME":"STAGE",
   "PRIMARY_SOURCE_TABLE_NAME":"SAT_LEAD_SALESFORCE",
   "PRIMARY_SOURCE_JOIN_KEYS":"",
   "SYS_CHANGE_VERSION_START":"0",
   "DESTINATION_SCHEMA_NAME":"DV",
   "DESTINATION_TABLE_NAME":"SAT_LEAD_SALESFORCE",
   "DESTINATION_VIEW_NAME":"VW_SAT_LEAD_SALESFORCE",
   "CDCType":"-1",
   "SQLContainer":"etl-management",
   "SQLDirectory":"sql-queries",
   "SQLInsertFileName":"DATAHUB_SAT_LEAD_SALESFORCE_query.json",
   "BlobContainer":"source"
}'),
('DATAHUB',1,
'{
   "SourceType":"Snowflake",
   "TaskName":"Load DV.HUB_LEAD",
   "TaskGroup":"Load Datahub",
   "PRIMARY_SOURCE_DATABASE_NAME":"DATAHUB_v",
   "PRIMARY_SOURCE_SCHEMA_NAME":"STAGE",
   "PRIMARY_SOURCE_TABLE_NAME":"HUB_LEAD",
   "PRIMARY_SOURCE_JOIN_KEYS":"",
   "SYS_CHANGE_VERSION_START":"0",
   "DESTINATION_SCHEMA_NAME":"DV",
   "DESTINATION_TABLE_NAME":"HUB_LEAD",
   "DESTINATION_VIEW_NAME":"VW_HUB_LEAD",
   "CDCType":"-1",
   "SQLContainer":"etl-management",
   "SQLDirectory":"sql-queries",
   "SQLInsertFileName":"DATAHUB_HUB_LEAD_query.json",
   "BlobContainer":"source"
}');

/*ROLLBACK*/
DELETE FROM etl_mgmt.etl_config WHERE area = 'DATAHUB_LEAD_ONLY';
