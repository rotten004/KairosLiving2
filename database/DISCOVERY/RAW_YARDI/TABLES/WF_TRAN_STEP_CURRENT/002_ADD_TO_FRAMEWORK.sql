/*CHANGE*/
CALL ETL_MGMT.ADD_NEW_SOURCE_OBJECT_TO_PIPELINE_FRAMEWORK('Yardi', 'ytwkhkkxj_livepc', 'dbo', 'wf_tran_step_current', TRUE, FALSE);

/*ROLLBACK*/
SELECT 1;