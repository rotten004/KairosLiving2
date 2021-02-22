/*CHANGE*/ 
INSERT INTO DV.SAT_PROPERTY_HC_LTV 
WITH ROOT AS (
    SELECT SHA1(CONCAT(FORMATTED_ADDRESS_ID,'|',ETL_INSERTED_DATE::STRING)) AS TABLE_KEY
            ,SHA1(FORMATTED_ADDRESS_ID)                                     AS PROPERTY_KEY
            ,EFFECTIVE_TO_DATE
            ,FORMATTED_ADDRESS_ID
            ,ORIGINAL_ADDRESS_ID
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
            ,CURRENT_LIENS_INFO 
            ,SOURCE_NAME
            ,SHA1(UPPER(CONCAT(
                TRIM(NVL(ORIGINAL_ADDRESS_ID::STRING,'UNKNOWN')),'|',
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
) 
--SELECT table_key, count(*) FROM ROOT GROUP BY table_key HAVING COUNT(*) > 1;
--SELECT property_key, etl_inserted_date, count(*) FROM ROOT GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT formatted_address_id, etl_inserted_date, count(*) FROM ROOT GROUP BY formatted_address_id, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT property_key, count(*) FROM ROOT GROUP BY property_key HAVING MAX(is_current) = FALSE;
--SELECT property_key, count(*) FROM ROOT WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1;
--SELECT formatted_address_id, count(*) FROM ROOT GROUP BY formatted_address_id HAVING MAX(is_current) = FALSE;
--SELECT formatted_address_id, count(*) FROM ROOT WHERE is_current = TRUE GROUP BY formatted_address_id HAVING COUNT(*) > 1;
SELECT * 
FROM ROOT 
;

/*ROLLBACK*/
SELECT 1;