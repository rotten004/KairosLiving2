/*CHANGE*/
INSERT INTO OFFMARKET_ZESTIMATE.OFFMARKET_ZESTIMATE 
SELECT DISTINCT 
        SHA1(CONCAT(UTILITY.FN_CONVERT_ADDRESS_ID(address),'|',etl_inserted_date::STRING)) AS table_key,
        UTILITY.FN_CONVERT_ADDRESS_ID(address) AS address_full,
        offmarket_zestimate,
        etl_inserted_date,
        etl_inserted_by,
        IFF(ROW_NUMBER() OVER (PARTITION BY UTILITY.FN_CONVERT_ADDRESS_ID(address) ORDER BY ETL_INSERTED_DATE DESC) = 1, TRUE, FALSE) AS is_current,
        etl_task_key,
        SHA1(UPPER(TRIM(NVL(offmarket_zestimate::STRING, 'UNKNOWN')))) AS hash_diff_key
  FROM offmarket_zestimate.offmarket_zestimate_bkp;

/*ROLLBACK*/
SELECT 1;