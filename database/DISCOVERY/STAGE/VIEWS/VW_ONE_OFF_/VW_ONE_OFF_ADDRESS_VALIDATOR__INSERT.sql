/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ONE_OFF_ADDRESS_VALIDATOR__INSERT 
AS 
WITH CTE AS (
    SELECT UNIQUE_ID 
            ,PARSE_JSON($3) AS VAL
    FROM STAGE.ONE_OFF_ADDRESS_VALIDATOR_JSON 
)
SELECT UTILITY.FN_FORMAT_ADDRESS_PIECES(NULLIF(TRIM(VAL:address::STRING),''))                       AS ADDRESS
        ,UTILITY.FN_FORMAT_ADDRESS_PIECES(NULLIF(TRIM(VAL:city::STRING),''))                        AS CITY
        ,NULLIF(TRIM(VAL:state_code::STRING),'')                                                    AS STATE_CODE
        ,UTILITY.FN_VALIDATE_ZIP_CODE(NULLIF(TRIM(VAL:zip::STRING),''))                             AS ZIP
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                        AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                             AS ETL_INSERTED_BY
        ,TRUE                                                                                       AS IS_CURRENT 
FROM CTE 
WHERE ADDRESS IS NOT NULL AND CITY IS NOT NULL AND STATE_CODE IS NOT NULL AND ZIP IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY UPPER(TRIM(ADDRESS)), UPPER(TRIM(CITY)), UPPER(TRIM(STATE_CODE)), UPPER(TRIM(ZIP)) ORDER BY UNIQUE_ID DESC) = 1
;

/*ROLLBACK*/
SELECT 1;