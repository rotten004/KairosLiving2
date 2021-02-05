/*CHANGE*/
INSERT INTO HOUSECANARY.LTV_DETAILS 
WITH ROOT AS(
    SELECT UTILITY.FN_CONVERT_ADDRESS_ID(ADDRESS_FULL)  AS ADDRESS_FULL
            ,MAX(AS_OF_MONTH)                           AS AS_OF_MONTH 
            ,MAX(FSD)                                   AS FSD
            ,MAX(IN_DEFAULT)                            AS IN_DEFAULT
            ,MAX(LAST_DEFAULT_DATE)                     AS LAST_DEFAULT_DATE 
            ,MAX(LTV_LWR)                               AS LTV_LWR
            ,MAX(LTV_MEAN)                              AS LTV_MEAN
            ,MAX(LTV_UPR)                               AS LTV_UPR
            ,MAX(PROPERTY_VALUE_LWR)                    AS PROPERTY_VALUE_LWR
            ,MAX(PROPERTY_VALUE_MEAN)                   AS PROPERTY_VALUE_MEAN
            ,MAX(PROPERTY_VALUE_UPR)                    AS PROPERTY_VALUE_UPR
            ,MAX(TOTAL_EQUITY_LWR)                      AS TOTAL_EQUITY_LWR
            ,MAX(TOTAL_EQUITY_MEAN)                     AS TOTAL_EQUITY_MEAN
            ,MAX(TOTAL_EQUITY_UPR)                      AS TOTAL_EQUITY_UPR
            ,MAX(TOTAL_LIEN)                            AS TOTAL_LIEN 
            ,MAX(TOTAL_MONTHLY_PAYMENTS)                AS TOTAL_MONTHLY_PAYMENTS 
            ,PARSE_JSON(MAX(TOTAL_NOTICE_IDS))          AS TOTAL_NOTICE_IDS
            ,NULL                                       AS CURRENT_LIENS_INFO 
            ,ETL_INSERTED_DATE
            ,MAX(ETL_INSERTED_BY)                       AS ETL_INSERTED_BY 
            ,IFF(ROW_NUMBER() OVER(PARTITION BY UTILITY.FN_CONVERT_ADDRESS_ID(ADDRESS_FULL) ORDER BY ETL_INSERTED_DATE DESC) = 1, TRUE, FALSE) AS IS_CURRENT 
            ,MAX(ETL_TASK_KEY)                          AS ETL_TASK_KEY 
    FROM HOUSECANARY.LTV_DETAILS_BKP 
    GROUP BY UTILITY.FN_CONVERT_ADDRESS_ID(ADDRESS_FULL), ETL_INSERTED_DATE 
)
SELECT SHA1(CONCAT(ADDRESS_FULL, '|', ETL_INSERTED_DATE::STRING)) AS TABLE_KEY
        , *
        ,SHA1(UPPER(CONCAT(
                 TRIM(NVL(AS_OF_MONTH::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(FSD::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(IN_DEFAULT::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LAST_DEFAULT_DATE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LTV_LWR::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LTV_MEAN::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LTV_UPR::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(PROPERTY_VALUE_LWR::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(PROPERTY_VALUE_MEAN::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(PROPERTY_VALUE_UPR::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(TOTAL_EQUITY_LWR::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(TOTAL_EQUITY_MEAN::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(TOTAL_EQUITY_UPR::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(TOTAL_LIEN::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(TOTAL_MONTHLY_PAYMENTS::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(TOTAL_NOTICE_IDS::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(CURRENT_LIENS_INFO::STRING, 'UNKNOWN')) 
                                                ))) AS HASH_DIFF_KEY
FROM ROOT 
;

/*ROLLBACK*/
