/*CHANGE*/

TRUNCATE TABLE dv.sat_property_source;
DELETE FROM utility.merge_control WHERE target_table = 'DV.SAT_PROPERTY_SOURCE';

--INITIAL LOAD
INSERT OVERWRITE INTO dv_stage.sat_property_source
SELECT *, -1 as TaskKey 
  FROM dv_stage.vw_sat_property_source;

CALL UTILITY.PROC_MERGE('DV_STAGE.SAT_PROPERTY_SOURCE','DV.SAT_PROPERTY_SOURCE','TYPE2', '{"FULL_RELOAD":true,"USE_INSERTED_DATE_FROM_SRC":true}');

--INCREMENTAL LOAD
INSERT OVERWRITE INTO dv_stage.sat_property_source
SELECT *, -1 as TaskKey 
  FROM dv_stage.vw_sat_property_source
 WHERE is_current = true;

CALL UTILITY.PROC_MERGE('DV_STAGE.SAT_PROPERTY_SOURCE','DV.SAT_PROPERTY_SOURCE','TYPE2', '{"FORCE_BUILD":true}');


/*ROLLBACK*/
SELECT 1;