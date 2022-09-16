/*CHANGE*/
INSERT OVERWRITE INTO ETL_MGMT.PIPELINE_SYSTEM (SYSTEM_KEY, SYSTEM_NAME, ENVIRONMENT_TIER, PLATFORM, QUALIFIED_HOST_NAME, DATABASE_NAME, IS_META_DATA_REPOSITORY, IS_DATA_WAREHOUSE) 
SELECT 'Discovery', 'Snowflake Discovery Database Development', 'Development', 'Snowflake Database', 'lq23097.east-us-2.azure', 'DISCOVERY_DEV', TRUE, TRUE
UNION ALL
SELECT 'Yardi', 'Yardi SQL Server Replica in Private Cloud', 'Production Replica', 'SQL Server Database', '20.109.66.160', 'ytwkhkkxj_livepc', FALSE, FALSE
UNION ALL
SELECT 'Rently_History', 'Rently History SQL Server in Google Cloud', 'Legacy History', 'SQL Server Database', '35.226.24.177', 'CustomRentlyDatabase', FALSE, FALSE
UNION ALL
SELECT 'InContact_History', 'InContact History SQL Server in Google Cloud', 'Legacy History', 'SQL Server Database', '35.226.24.177', 'CustomRentlyDatabase', FALSE, FALSE
;

/*ROLLBACK*/
TRUNCATE TABLE ETL_MGMT.PIPELINE_SYSTEM;