/*CHANGE*/
DELETE FROM etl_mgmt.etl_config WHERE area = 'PRELEAD_VIEW';

INSERT INTO etl_mgmt.etl_config (area,config_order,configuration) 
SELECT Column1 AS area, Column2 AS config_order, PARSE_JSON(Column3) AS configuration
FROM VALUES ('PRELEAD_VIEW',1,
'{
   "SourceType": "Snowflake",
   "TaskName": "Load SFDC Lead",
   "TaskGroup": "Load SFDC",
   "PRIMARY_SOURCE_SCHEMA_NAME": "SALESFORCE",
   "PRIMARY_SOURCE_TABLE_NAME": "LEAD",
   "PRIMARY_SOURCE_JOIN_KEYS": "ON a.Id = ct.Id",
   "SYS_CHANGE_VERSION_START": "0",
   "DESTINATION_SCHEMA_NAME": "STAGE",
   "DESTINATION_TABLE_NAME": "SALESFORCE_LEAD",
   "DESTINATION_VIEW_NAME": "VW_SALESFORCE_LEAD",
   "CDCType": "0",
   "SQLContainer": "etl-management",
   "SQLDirectory": "sql-queries/DV",
   "SQLInsertFileName": "DATAHUB_PRE_LEAD_query.json",
   "BlobContainer": "source"
}');

/*ROLLBACK*/
DELETE FROM etl_mgmt.etl_config WHERE area = 'PRELEAD_VIEW';
