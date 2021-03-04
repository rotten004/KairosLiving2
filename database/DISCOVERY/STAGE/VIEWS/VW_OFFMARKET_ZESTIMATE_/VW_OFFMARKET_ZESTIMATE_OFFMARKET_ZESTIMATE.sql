/*CHANGE*/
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

/*ROLLBACK*/
CREATE OR REPLACE VIEW DISCOVERY_PROD.STAGE.VW_OFFMARKET_ZESTIMATE_OFFMARKET_ZESTIMATE AS (
SELECT TGT.TABLE_KEY
,TGT.ADDRESS
,TGT.OFFMARKET_ZESTIMATE
,TGT.ETL_TASK_KEY
,TGT.ETL_INSERTED_DATE
,TGT.ETL_INSERTED_BY
,TGT.IS_CURRENT
,TGT.HASH_DIFF_KEY
FROM OFFMARKET_ZESTIMATE.OFFMARKET_ZESTIMATE AS TGT
WHERE TGT.IS_CURRENT = 0

UNION ALL

SELECT SHA1(UPPER(CONCAT(NVL(SRC.ADDRESS::STRING, 'UNKNOWN'), '|', 'DISCOVERY_PROD'))) AS TABLE_KEY
,SRC.ADDRESS
,SRC.OFFMARKET_ZESTIMATE
,SRC.ETL_TASK_KEY
,SRC.ETL_INSERTED_DATE
,SRC.ETL_INSERTED_BY
,TRUE
,SHA1(UPPER(CONCAT(
TRIM(NVL(SRC.ADDRESS::STRING, 'UNKNOWN')), '|',
TRIM(NVL(SRC.OFFMARKET_ZESTIMATE::STRING, 'UNKNOWN'))))) AS NEW_HASH_DIFF_KEY
FROM STAGE.OFFMARKET_ZESTIMATE_OFFMARKET_ZESTIMATE AS SRC
LEFT JOIN OFFMARKET_ZESTIMATE.OFFMARKET_ZESTIMATE AS TGT
ON SRC.ADDRESS = TGT.ADDRESS
WHERE TGT.TABLE_KEY IS NULL
OR (
TGT.TABLE_KEY IS NOT NULL
AND NEW_HASH_DIFF_KEY <> TGT.HASH_DIFF_KEY
AND TGT.IS_CURRENT <> FALSE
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

SELECT TGT.TABLE_KEY
,TGT.ADDRESS
,TGT.OFFMARKET_ZESTIMATE
,TGT.ETL_TASK_KEY
,TGT.ETL_INSERTED_DATE
,TGT.ETL_INSERTED_BY
,TGT.IS_CURRENT
,TGT.HASH_DIFF_KEY
FROM OFFMARKET_ZESTIMATE.OFFMARKET_ZESTIMATE AS TGT
LEFT JOIN STAGE.OFFMARKET_ZESTIMATE_OFFMARKET_ZESTIMATE AS SRC
ON SRC.ADDRESS = TGT.ADDRESS
WHERE TGT.IS_CURRENT = 1
AND (
TGT.HASH_DIFF_KEY IN (
SELECT SHA1(UPPER(CONCAT(
TRIM(NVL(SRC.ADDRESS::STRING, 'UNKNOWN')), '|',
TRIM(NVL(SRC.OFFMARKET_ZESTIMATE::STRING, 'UNKNOWN'))))) AS NEW_HASH_DIFF_KEY
FROM STAGE.OFFMARKET_ZESTIMATE_OFFMARKET_ZESTIMATE AS SRC
)
OR (
SRC.ADDRESS IS NULL
)
)
);
