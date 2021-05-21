/*CHANGE*/
DELETE FROM utility.merge_controL WHERE source_table = 'DV_STAGE.SAT_BUYER_MODEL';

--INITIAL LOAD
TRUNCATE TABLE dv.sat_buyer_model;

INSERT OVERWRITE INTO dv_stage.sat_buyer_model
SELECT *, -1 AS etl_task_key FROM dv_stage.vw_sat_buyer_model;

CALL UTILITY.PROC_MERGE('DV_STAGE.SAT_BUYER_MODEL','DV.SAT_BUYER_MODEL','TYPE2','{"FULL_RELOAD":true,"USE_INSERTED_DATE_FROM_SRC":true,"TASK_KEY":-1}');

--INCREMENTAL LOAD
INSERT OVERWRITE INTO dv_stage.sat_buyer_model
SELECT *, 1 AS etl_task_key FROM dv_stage.vw_sat_buyer_model WHERE is_current = TRUE;

CALL UTILITY.PROC_MERGE('DV_STAGE.SAT_BUYER_MODEL','DV.SAT_BUYER_MODEL','TYPE2', '{"FORCE_BUILD":true,"TASK_KEY":1}');


/*ROLLBACK*/
SELECT 1;