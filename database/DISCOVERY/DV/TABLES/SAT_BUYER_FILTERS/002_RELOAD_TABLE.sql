/*CHANGE*/
DELETE FROM utility.merge_controL WHERE source_table = 'DV_STAGE.SAT_BUYER_FILTERS';

--INITIAL LOAD
TRUNCATE TABLE dv.sat_buyer_filters;

INSERT OVERWRITE INTO dv_stage.sat_buyer_filters
SELECT *, -1 AS etl_task_key FROM dv_stage.vw_sat_buyer_filters;

CALL UTILITY.PROC_MERGE('DV_STAGE.SAT_BUYER_FILTERS','DV.SAT_BUYER_FILTERS','TYPE2','{"FULL_RELOAD":true,"USE_INSERTED_DATE_FROM_SRC":true,"TASK_KEY":-1}');

--INCREMENTAL LOAD
INSERT OVERWRITE INTO dv_stage.sat_buyer_filters
SELECT *, 1 AS etl_task_key FROM dv_stage.vw_sat_buyer_filters WHERE is_current = TRUE;

CALL UTILITY.PROC_MERGE('DV_STAGE.SAT_BUYER_FILTERS','DV.SAT_BUYER_FILTERS','TYPE2', '{"FORCE_BUILD":true,"TASK_KEY":1}');


/*ROLLBACK*/
SELECT 1;