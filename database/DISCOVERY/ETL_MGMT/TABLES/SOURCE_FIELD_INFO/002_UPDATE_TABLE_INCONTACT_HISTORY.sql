/*CHANGE*/
DELETE FROM ETL_MGMT.SOURCE_FIELD_INFO 
WHERE SYSTEM_KEY = 'InContact_History' AND OBJECT_NAME NOT IN ('Custom_AgentsPerformance', 'Custom_InContactCompleted')
;

/*ROLLBACK*/
SELECT 1;