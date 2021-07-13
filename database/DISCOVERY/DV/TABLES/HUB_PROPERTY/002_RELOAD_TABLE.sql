/*CHANGE*/
TRUNCATE TABLE dv.hub_property;
DELETE FROM utility.merge_control WHERE target_table = 'DV.HUB_PROPERTY';

INSERT OVERWRITE INTO dv_stage.hub_property
SELECT *, -1 AS Task_Key FROM dv_stage.vw_hub_property;

CALL UTILITY.PROC_MERGE('DV_STAGE.HUB_PROPERTY','DV.HUB_PROPERTY','TYPE1', '{"FORCE_BUILD":true,"USE_INSERTED_DATE_FROM_SRC":true}');


/*ROLLBACK*/
SELECT 1;