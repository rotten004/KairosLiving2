/*CHANGE*/ 
INSERT INTO DV.SAT_PROPERTY_HC_LTV 
--WITH ROOT AS (
    SELECT SHA1(CONCAT(UTILITY.FN_CONVERT_ADDRESS_ID(FORMATTED_ADDRESS),'|',ETL_INSERTED_DATE::STRING)) AS TABLE_KEY
            ,SHA1(UTILITY.FN_CONVERT_ADDRESS_ID(FORMATTED_ADDRESS))                                     AS PROPERTY_KEY
            ,EFFECTIVE_TO_DATE
            ,UTILITY.FN_CONVERT_ADDRESS_ID(FORMATTED_ADDRESS)                                           AS FORMATTED_ADDRESS_ID
            ,ADDRESS                                                                                    AS FORMATTED_ADDRESS
            ,ORIGINAL_ADDRESS                                                                           AS ORIGINAL_ADDRESS_ID
            ,AS_OF_MONTH
            ,FSD 
            ,IN_DEFAULT 
            ,LAST_DEFAULT_DATE
            ,LTV_LWR 
            ,LTV_MEAN 
            ,LTV_UPR 
            ,PROPERTY_VALUE_LWR 
            ,PROPERTY_VALUE_MEAN 
            ,PROPERTY_VALUE_UPR
            ,TOTAL_EQUITY_LWR
            ,TOTAL_EQUITY_MEAN
            ,TOTAL_EQUITY_UPR
            ,TOTAL_LIEN 
            ,TOTAL_MONTHLY_PAYMENTS 
            ,TOTAL_NOTICE_IDS
            ,NULL                                                   AS CURRENT_LIENS_INFO 
            ,'HC ANCILLARY LTV'                                     AS SOURCE_NAME
            ,SHA1(UPPER(CONCAT(
                TRIM(NVL(ADDRESS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(ORIGINAL_ADDRESS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AS_OF_MONTH::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FSD::STRING,'UNKNOWN')),'|',
                TRIM(NVL(IN_DEFAULT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LAST_DEFAULT_DATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LTV_LWR::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LTV_MEAN::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LTV_UPR::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PROPERTY_VALUE_LWR::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PROPERTY_VALUE_MEAN::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PROPERTY_VALUE_UPR::STRING,'UNKNOWN')),'|',
                TRIM(NVL(TOTAL_EQUITY_LWR::STRING,'UNKNOWN')),'|',
                TRIM(NVL(TOTAL_EQUITY_MEAN::STRING,'UNKNOWN')),'|',
                TRIM(NVL(TOTAL_EQUITY_UPR::STRING,'UNKNOWN')),'|',
                TRIM(NVL(TOTAL_LIEN::STRING,'UNKNOWN')),'|',
                TRIM(NVL(TOTAL_MONTHLY_PAYMENTS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(TOTAL_NOTICE_IDS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(CURRENT_LIENS_INFO::STRING,'UNKNOWN'))
                                                                ))) AS HASH_DIFF_KEY
	        ,ETL_INSERTED_DATE
	        ,ETL_INSERTED_BY
            ,IS_CURRENT
            ,ETL_TASK_KEY
    FROM DV.SAT_PROPERTY_HC_LTV_BKP 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY FORMATTED_ADDRESS_ID, EFFECTIVE_TO_DATE ORDER BY ETL_INSERTED_DATE DESC) = 1
--) 
--SELECT FORMATTED_ADDRESS_ID, EFFECTIVE_TO_DATE, COUNT(1) AS RECS FROM ROOT GROUP BY FORMATTED_ADDRESS_ID, EFFECTIVE_TO_DATE HAVING COUNT(1) > 1
--SELECT FORMATTED_ADDRESS_ID, COUNT(1) AS RECS FROM ROOT WHERE IS_CURRENT = TRUE GROUP BY FORMATTED_ADDRESS_ID HAVING COUNT(1) > 1
;

/*ROLLBACK*/
