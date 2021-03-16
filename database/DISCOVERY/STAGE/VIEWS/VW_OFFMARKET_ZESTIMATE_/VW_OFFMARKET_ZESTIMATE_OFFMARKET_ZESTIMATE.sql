/*CHANGE*/
CREATE OR REPLACE VIEW stage.vw_offmarket_zestimate_offmarket_zestimate AS 
WITH SRC AS (
    SELECT SHA1(CONCAT(ADDRESS_FULL_ID, '|', ETL_INSERTED_DATE::STRING))    AS TABLE_KEY
            ,ADDRESS_FULL_ID
            ,AIRPORT_NOISE
            ,COLLATERAL_ANALYTICS
            ,CORE_LOGIC
            ,FEMA_ZONE
            ,FLOOD_FACTOR_SCORE
            ,LOCAL_NOISE 
            ,OFFMARKET_ZESTIMATE
            ,QUANTARIUM
            ,REALTOR_URL
            ,SCORE_TEXT
            ,TOTAL_SCORE
            ,TRAFFIC_NOISE
            ,TRANSIT_SCORE
            ,WALK_SCORE
            ,ETL_INSERTED_DATE
            ,ETL_INSERTED_BY 
            ,TRUE                       AS IS_CURRENT 
            ,ETL_TASK_KEY
            ,SHA1(UPPER(CONCAT(
                    TRIM(NVL(AIRPORT_NOISE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(COLLATERAL_ANALYTICS::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(CORE_LOGIC::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(FEMA_ZONE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(FLOOD_FACTOR_SCORE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(LOCAL_NOISE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(OFFMARKET_ZESTIMATE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(QUANTARIUM::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(REALTOR_URL::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(SCORE_TEXT::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(TOTAL_SCORE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(TRAFFIC_NOISE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(TRANSIT_SCORE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(WALK_SCORE::STRING, 'UNKNOWN'))  
                                                                    ))) AS HASH_DIFF_KEY 
    FROM STAGE.OFFMARKET_ZESTIMATE_OFFMARKET_ZESTIMATE 
)
, TGT AS (
    SELECT * 
    FROM OFFMARKET_ZESTIMATE.OFFMARKET_ZESTIMATE 
    WHERE IS_CURRENT = TRUE
)
--NON-CURRENT RECORDS FROM TARGET 
SELECT * 
FROM OFFMARKET_ZESTIMATE.OFFMARKET_ZESTIMATE 
WHERE IS_CURRENT = FALSE 

UNION ALL 

--CURRENT TARGET RECORDS NOT FOUND IN SOURCE OR UNCHANGED IN THIS RUN
SELECT TGT.*
FROM TGT
LEFT JOIN SRC ON SRC.ADDRESS_FULL_ID = TGT.ADDRESS_FULL_ID 
WHERE SRC.TABLE_KEY IS NULL OR TGT.HASH_DIFF_KEY = SRC.HASH_DIFF_KEY

UNION ALL

--ALL SOURCE RECORDS NOT CURRENTLY FOUND IN TARGET OR WHOSE VALUES HAVE BEEN UPDATED
SELECT SRC.*
FROM SRC
LEFT JOIN TGT ON SRC.ADDRESS_FULL_ID = TGT.ADDRESS_FULL_ID 
WHERE TGT.TABLE_KEY IS NULL OR SRC.HASH_DIFF_KEY <> TGT.HASH_DIFF_KEY 

UNION ALL

--ALL CURRENT TARGET RECORDS CHANGED IN THIS RUN WHOSE IS_CURRENT IS NOW FALSE 
SELECT TGT.TABLE_KEY
       ,TGT.ADDRESS_FULL_ID
       ,TGT.AIRPORT_NOISE
       ,TGT.COLLATERAL_ANALYTICS
       ,TGT.CORE_LOGIC
       ,TGT.FEMA_ZONE
       ,TGT.FLOOD_FACTOR_SCORE
       ,TGT.LOCAL_NOISE 
       ,TGT.OFFMARKET_ZESTIMATE
       ,TGT.QUANTARIUM
       ,TGT.REALTOR_URL
       ,TGT.SCORE_TEXT
       ,TGT.TOTAL_SCORE
       ,TGT.TRAFFIC_NOISE
       ,TGT.TRANSIT_SCORE
       ,TGT.WALK_SCORE
       ,TGT.ETL_INSERTED_DATE
       ,TGT.ETL_INSERTED_BY 
       ,FALSE                      AS IS_CURRENT 
       ,TGT.ETL_TASK_KEY
       ,TGT.HASH_DIFF_KEY 
FROM TGT 
JOIN SRC ON SRC.ADDRESS_FULL_ID = TGT.ADDRESS_FULL_ID 
WHERE SRC.HASH_DIFF_KEY <> TGT.HASH_DIFF_KEY 
;


/*ROLLBACK*/
CREATE OR REPLACE VIEW stage.vw_offmarket_zestimate_offmarket_zestimate AS 
WITH src AS (
    SELECT SHA1(CONCAT(address_full, '|', etl_inserted_date)) AS table_key
            ,address_full
            ,offmarket_zestimate
            ,CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ AS etl_inserted_date
            ,etl_inserted_by
            ,true             as is_current 
            ,etl_task_key
            ,SHA1(UPPER(TRIM(NVL(offmarket_zestimate::STRING, 'UNKNOWN')))) AS hash_diff_key
    FROM stage.offmarket_zestimate_offmarket_zestimate    
)
-- No Changes
SELECT tgt.*
  FROM offmarket_zestimate.offmarket_zestimate AS tgt
  LEFT JOIN src 
       ON tgt.address_full = src.address_full
 WHERE tgt.is_current = false                   --old records that don't get compared
    OR src.address_full IS NULL                 --no incoming records
    OR src.hash_diff_key = tgt.hash_diff_key    --no differences

UNION ALL

-- Inserts and Insert portion of Type2 Updates
SELECT src.* 
  FROM src
  LEFT JOIN offmarket_zestimate.offmarket_zestimate AS tgt 
         ON tgt.address_full = src.address_full 
        AND tgt.is_current = true
 WHERE tgt.address_full IS NULL                 --new record
    OR src.hash_diff_key <> tgt.hash_diff_key   --Type2 Change (insert portion)

UNION ALL 

-- Expire Old Record for Type2 Updates
SELECT tgt.table_key
       ,tgt.address_full
       ,tgt.offmarket_zestimate
       ,tgt.etl_inserted_date
       ,tgt.etl_inserted_by
       ,false                    AS is_current
       ,tgt.etl_task_key
       ,tgt.hash_diff_key
  FROM src
  JOIN offmarket_zestimate.offmarket_zestimate AS tgt 
         ON tgt.address_full = src.address_full 
        AND tgt.is_current = true
 WHERE src.hash_diff_key <> tgt.hash_diff_key
;
