/*CHANGE*/
TRUNCATE TABLE dv.link_lead;
DELETE FROM utility.merge_control WHERE target_table = 'DV.LINK_LEAD';

INSERT OVERWRITE INTO dv_stage.link_lead
SELECT *, -1 AS etl_task_key FROM dv_stage.vw_link_lead;

CALL UTILITY.PROC_MERGE('DV_STAGE.LINK_LEAD','DV.LINK_LEAD','TYPE1', '{"FORCE_BUILD":true,"USE_INSERTED_DATE_FROM_SRC":true}');


/*ROLLBACK*/
SELECT 1;