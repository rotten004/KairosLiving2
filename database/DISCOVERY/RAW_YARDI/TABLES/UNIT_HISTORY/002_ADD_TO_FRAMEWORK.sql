/*CHANGE*/
CALL ETL_MGMT.ADD_NEW_SOURCE_OBJECT_TO_PIPELINE_FRAMEWORK('Yardi', 'ytwkhkkxj_livepc', 'dbo', 'unit_history', TRUE, FALSE);

/*ROLLBACK*/
SELECT 1;