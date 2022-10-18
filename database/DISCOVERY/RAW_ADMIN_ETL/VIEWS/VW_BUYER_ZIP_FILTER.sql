/*CHANGE*/
CREATE OR REPLACE VIEW RAW_ADMIN_ETL.VW_BUYER_ZIP_FILTER AS
WITH CTE AS (
    SELECT UNIQUE_ID 
            ,SOURCE         AS BUYER
            ,PARSE_JSON($3) AS VAL
    FROM RAW_ADMIN_ETL.BUYER_ZIP_FILTER_JSON 
)
SELECT NULLIF(BUYER,'')                                             AS BUYER	
        ,UTILITY.FN_VALIDATE_ZIP_CODE(NULLIF(VAL:zip::STRING,''))   AS ZIP
        ,TRUE                                                       AS IS_ACTIVE 
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)                        AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                             AS ETL_INSERTED_BY
        ,TRUE                                                       AS IS_CURRENT 
FROM CTE 
WHERE BUYER IS NOT NULL AND ZIP IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY UPPER(TRIM(BUYER)), ZIP ORDER BY UNIQUE_ID DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_ADMIN_ETL.VW_BUYER_ZIP_FILTER;