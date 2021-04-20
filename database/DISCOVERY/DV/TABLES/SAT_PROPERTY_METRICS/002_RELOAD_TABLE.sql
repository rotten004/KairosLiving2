/*CHANGE*/
DELETE FROM UTILITY.MERGE_CONTROL WHERE SOURCE_TABLE = 'DV_STAGE.SAT_PROPERTY_METRICS';

--INITIAL LOAD
INSERT OVERWRITE INTO DV_STAGE.SAT_PROPERTY_METRICS
SELECT *, -1 AS ETL_TASK_KEY FROM DV_STAGE.VW_SAT_PROPERTY_METRICS_HIST
;

--SELECT property_key, etl_inserted_date, count(*) FROM dv_stage.sat_property_metrics GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT formatted_address_id, etl_inserted_date, count(*) FROM dv_stage.sat_property_metrics GROUP BY formatted_address_id, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT property_key, count(*) FROM dv_stage.sat_property_metrics GROUP BY property_key HAVING MAX(is_current) = FALSE;
--SELECT property_key, count(*) FROM dv_stage.sat_property_metrics WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1;
--SELECT formatted_address_id, count(*) FROM dv_stage.sat_property_metrics GROUP BY formatted_address_id HAVING MAX(is_current) = FALSE;
--SELECT formatted_address_id, count(*) FROM dv_stage.sat_property_metrics WHERE is_current = TRUE GROUP BY formatted_address_id HAVING COUNT(*) > 1;

CALL UTILITY.PROC_MERGE('DV_STAGE.SAT_PROPERTY_METRICS','DV.SAT_PROPERTY_METRICS','TYPE2','{"FULL_RELOAD":true,"USE_INSERTED_DATE_FROM_SRC":true,"TASK_KEY":-1}');


--INCREMENTAL LOAD
INSERT OVERWRITE INTO DV_STAGE.SAT_PROPERTY_METRICS
SELECT *, 1 AS ETL_TASK_KEY FROM DV_STAGE.VW_SAT_PROPERTY_METRICS WHERE IS_CURRENT = TRUE;

CALL UTILITY.PROC_MERGE('DV_STAGE.SAT_PROPERTY_METRICS','DV.SAT_PROPERTY_METRICS','TYPE2', '{"FORCE_BUILD":true,"TASK_KEY":1}');

--SELECT table_key, count(*) FROM dv.sat_property_metrics GROUP BY table_key HAVING COUNT(*) > 1;
--SELECT property_key, etl_inserted_date, count(*) FROM dv.sat_property_metrics GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT formatted_address_id, etl_inserted_date, count(*) FROM dv.sat_property_metrics GROUP BY formatted_address_id, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT property_key, count(*) FROM dv.sat_property_metrics GROUP BY property_key HAVING MAX(is_current) = FALSE;
--SELECT property_key, count(*) FROM dv.sat_property_metrics WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1;
--SELECT formatted_address_id, count(*) FROM dv.sat_property_metrics GROUP BY formatted_address_id HAVING MAX(is_current) = FALSE;
--SELECT formatted_address_id, count(*) FROM dv.sat_property_metrics WHERE is_current = TRUE GROUP BY formatted_address_id HAVING COUNT(*) > 1;


--ONGOING LOAD (for ADF)
--CALL UTILITY.PROC_MERGE('DV_STAGE.SAT_PROPERTY_METRICS','DV.SAT_PROPERTY_METRICS','TYPE2', '{"TASK_KEY":2}');


/*ROLLBACK*/
SELECT 1;