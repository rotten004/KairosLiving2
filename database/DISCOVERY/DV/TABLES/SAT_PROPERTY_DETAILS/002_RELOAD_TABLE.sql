/*CHANGE*/
DELETE FROM UTILITY.MERGE_CONTROL WHERE SOURCE_TABLE = 'DV_STAGE.SAT_PROPERTY_DETAILS';

--INITIAL LOAD
INSERT OVERWRITE INTO DV_STAGE.SAT_PROPERTY_DETAILS
SELECT *, -1 AS ETL_TASK_KEY FROM DV_STAGE.VW_SAT_PROPERTY_DETAILS_HIST
;

--SELECT property_key, etl_inserted_date, count(*) FROM dv_stage.sat_property_details GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT formatted_address_id, etl_inserted_date, count(*) FROM dv_stage.sat_property_details GROUP BY formatted_address_id, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT property_key, count(*) FROM dv_stage.sat_property_details GROUP BY property_key HAVING MAX(is_current) = FALSE;
--SELECT property_key, count(*) FROM dv_stage.sat_property_details WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1;
--SELECT formatted_address_id, count(*) FROM dv_stage.sat_property_details GROUP BY formatted_address_id HAVING MAX(is_current) = FALSE;
--SELECT formatted_address_id, count(*) FROM dv_stage.sat_property_details WHERE is_current = TRUE GROUP BY formatted_address_id HAVING COUNT(*) > 1;

CALL UTILITY.PROC_MERGE('DV_STAGE.SAT_PROPERTY_DETAILS','DV.SAT_PROPERTY_DETAILS','TYPE2','{"FULL_RELOAD":true,"USE_INSERTED_DATE_FROM_SRC":true,"TASK_KEY":-1}');


--INCREMENTAL LOAD
INSERT OVERWRITE INTO DV_STAGE.SAT_PROPERTY_DETAILS
SELECT *, 1 AS ETL_TASK_KEY FROM DV_STAGE.VW_SAT_PROPERTY_DETAILS WHERE IS_CURRENT = TRUE;

CALL UTILITY.PROC_MERGE('DV_STAGE.SAT_PROPERTY_DETAILS','DV.SAT_PROPERTY_DETAILS','TYPE2', '{"FORCE_BUILD":true,"TASK_KEY":1}');

--SELECT table_key, count(*) FROM dv.sat_property_details GROUP BY table_key HAVING COUNT(*) > 1;
--SELECT property_key, etl_inserted_date, count(*) FROM dv.sat_property_details GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT formatted_address_id, etl_inserted_date, count(*) FROM dv.sat_property_details GROUP BY formatted_address_id, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT property_key, count(*) FROM dv.sat_property_details GROUP BY property_key HAVING MAX(is_current) = FALSE;
--SELECT property_key, count(*) FROM dv.sat_property_details WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1;
--SELECT formatted_address_id, count(*) FROM dv.sat_property_details GROUP BY formatted_address_id HAVING MAX(is_current) = FALSE;
--SELECT formatted_address_id, count(*) FROM dv.sat_property_details WHERE is_current = TRUE GROUP BY formatted_address_id HAVING COUNT(*) > 1;
--SELECT * FROM DV.SAT_PROPERTY_DETAILS WHERE ETL_TASK_KEY = 1;
--SELECT * FROM DV.SAT_PROPERTY_DETAILS WHERE FORMATTED_ADDRESS_ID = '7701-W-SOLANO-DR-GLENDALE-AZ-85303' ORDER BY EFFECTIVE_FROM_DATE;
--SELECT * FROM DV.SAT_PROPERTY_DETAILS WHERE FORMATTED_ADDRESS_ID = '425-AUBURN-PARK-SELMA-TX-78154' ORDER BY EFFECTIVE_FROM_DATE;
--SELECT * FROM DV.SAT_PROPERTY_DETAILS WHERE FORMATTED_ADDRESS_ID = '2501-WESTMINISTER-DR-SAINT-CHARLES-MO-63301' ORDER BY EFFECTIVE_FROM_DATE;


--ONGOING LOAD (for ADF)
--CALL UTILITY.PROC_MERGE('DV_STAGE.SAT_PROPERTY_DETAILS','DV.SAT_PROPERTY_DETAILS','TYPE2', '{"TASK_KEY":2}');


/*ROLLBACK*/
SELECT 1;