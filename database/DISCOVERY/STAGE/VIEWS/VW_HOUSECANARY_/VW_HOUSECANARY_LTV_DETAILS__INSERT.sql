/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_LTV_DETAILS__INSERT AS 
WITH CTE AS (
    SELECT PARSE_JSON(a.$1['property/ltv_details']['result'])   AS RESULT_DATA  
            ,PARSE_JSON(a.$1['address_info'])                   AS ADDRESS_INFO 
    FROM @STAGE.AZSTAGE/HOUSECANARY/LTV_DETAILS (file_format => 'STAGE.JSON_FORMAT') AS a 
)
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(ADDRESS_INFO:address_full)                                 AS address_full
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:as_of_month)                                  AS as_of_month
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:fsd),18,4)                      AS fsd
        ,TRY_TO_BOOLEAN(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:in_default))                   AS in_default
        ,TRY_TO_DATE(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:last_default_date))               AS last_default_date
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:ltv_lwr),18,4)                  AS ltv_lwr
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:ltv_mean),18,4)                 AS ltv_mean
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:ltv_upr),18,4)                  AS ltv_upr
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property_value_lwr),38,0)       AS property_value_lwr
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property_value_mean),38,0)      AS property_value_mean
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property_value_upr),38,0)       AS property_value_upr
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:total_equity_lwr),38,0)         AS total_equity_lwr
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:total_equity_mean),38,0)        AS total_equity_mean
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:total_equity_upr),38,0)         AS total_equity_upr
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:total_lien),38,0)               AS total_lien
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:total_monthly_payments),38,0)   AS total_monthly_payments
        ,PARSE_JSON(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:total_notice_ids))                 AS total_notice_ids 
        ,PARSE_JSON(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:current_liens))                    AS CURRENT_LIENS_INFO 
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                    AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                         AS ETL_INSERTED_BY
        ,TRUE                                                                                   AS IS_CURRENT
FROM CTE 
WHERE address_full IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY address_full ORDER BY ETL_INSERTED_DATE) = 1
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_LTV_DETAILS__INSERT 
AS 
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(metadata$filename, '/', 3), '_', 1), '')) AS address_full
        ,NULLIF(a.$1['property/ltv_details']['result']['as_of_month'], '')::STRING                          AS as_of_month
        ,TO_NUMBER((NULLIF(a.$1['property/ltv_details']['result']['fsd'], ''))::STRING,18,4)                AS fsd
        ,TO_BOOLEAN(NULLIF(a.$1['property/ltv_details']['result']['in_default'], '')::STRING)               AS in_default
        ,TO_DATE(NULLIF(a.$1['property/ltv_details']['result']['last_default_date'], '')::STRING)           AS last_default_date
        ,TO_NUMBER((NULLIF(a.$1['property/ltv_details']['result']['ltv_lwr'], '')),18,4)                    AS ltv_lwr
        ,TO_NUMBER((NULLIF(a.$1['property/ltv_details']['result']['ltv_mean'], '')),18,4)                   AS ltv_mean
        ,TO_NUMBER((NULLIF(a.$1['property/ltv_details']['result']['ltv_upr'], '')),18,4)                    AS ltv_upr
        ,TO_NUMBER((NULLIF(a.$1['property/ltv_details']['result']['property_value_lwr'], '')),38,0)         AS property_value_lwr
        ,TO_NUMBER((NULLIF(a.$1['property/ltv_details']['result']['property_value_mean'], '')),38,0)        AS property_value_mean
        ,TO_NUMBER((NULLIF(a.$1['property/ltv_details']['result']['property_value_upr'], '')),38,0)         AS property_value_upr
        ,TO_NUMBER((NULLIF(a.$1['property/ltv_details']['result']['total_equity_lwr'], '')),38,0)           AS total_equity_lwr
        ,TO_NUMBER((NULLIF(a.$1['property/ltv_details']['result']['total_equity_mean'], '')),38,0)          AS total_equity_mean
        ,TO_NUMBER((NULLIF(a.$1['property/ltv_details']['result']['total_equity_upr'], '')),38,0)           AS total_equity_upr
        ,TO_NUMBER((NULLIF(a.$1['property/ltv_details']['result']['total_lien'], '')),38,0)                 AS total_lien
        ,TO_NUMBER((NULLIF(a.$1['property/ltv_details']['result']['total_monthly_payments'], '')),38,0)     AS total_monthly_payments
        ,PARSE_JSON(NULLIF(a.$1['property/ltv_details']['result']['total_notice_ids'], '')::STRING)         AS total_notice_ids 
        ,PARSE_JSON(NULLIF(a.$1['property/ltv_details']['result']['current_liens'], ''))                    AS CURRENT_LIENS_INFO 
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                                AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                     AS ETL_INSERTED_BY
        ,TRUE                                                                                               AS IS_CURRENT
FROM @STAGE.AZSTAGE/HOUSECANARY/LTV_DETAILS(file_format => 'STAGE.JSON_FORMAT') AS a 
WHERE address_full IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY address_full ORDER BY ETL_INSERTED_DATE) = 1
;