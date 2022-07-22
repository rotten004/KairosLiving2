/*CHANGE*/
DELETE FROM ETL_MGMT.SOURCE_FIELD_INFO 
WHERE SYSTEM_KEY = 'Rently_History' AND OBJECT_NAME IN ('Custom_AgentsPerformance', 'Custom_InContactCompleted')
;

/*ROLLBACK*/
SELECT 1;