/*CHANGE*/
CREATE OR REPLACE TABLE ETL_MGMT.PIPELINE_SYSTEM (
  SYSTEM_KEY VARCHAR NOT NULL --Uniquely defined key that will be used to refer to this system, this will be referenced by Metadata.Process and other stored procedures. It should not be environment specific.
, SYSTEM_NAME VARCHAR NULL --[Informational] A human readable description of the system 
, ENVIRONMENT_TIER VARCHAR NULL --[Informational] A description of the environment tier of the systen when more than one is available for that source/target system. This is environment specific but is purely informational
, PLATFORM VARCHAR NULL --'SQL Server Database', 'Azure SQL Database', 
, QUALIFIED_HOST_NAME VARCHAR NULL --Fully qualified name of the host system. This is environment specific
, DATABASE_NAME VARCHAR NULL --Name of the datbase on the host system. This can be environment specific but not always
, IS_META_DATA_REPOSITORY BOOLEAN NULL --Tells Procedure Metadata.GetSourceSystemMetadataQuery which SystemKey should be the target for loading source system metadata
, IS_DATA_WAREHOUSE BOOLEAN NULL --Tells Procedure Metadata.AddNewObjectToFramework which SystemKey should be the target for landing and staging as well as the source for staging
, CONSTRAINT PK_PIPELINE_SYSTEM PRIMARY KEY (SYSTEM_KEY)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS ETL_MGMT.PIPELINE_SYSTEM;