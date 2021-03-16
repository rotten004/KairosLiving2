/*CHANGE*/
INSERT INTO OFFMARKET_ZESTIMATE.OFFMARKET_ZESTIMATE 
(TABLE_KEY, ADDRESS_FULL_ID, OFFMARKET_ZESTIMATE, ETL_INSERTED_DATE, ETL_INSERTED_BY, IS_CURRENT, ETL_TASK_KEY, HASH_DIFF_KEY)
SELECT table_key,
        address_full,
        offmarket_zestimate,
        etl_inserted_date,
        etl_inserted_by,
        is_current,
        etl_task_key,
        hash_diff_key
FROM offmarket_zestimate.offmarket_zestimate_bkp
;

/*ROLLBACK*/
SELECT 1;