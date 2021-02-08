/*CHANGE*/
INSERT INTO HOUSECANARY.VALUE 
WITH ROOT AS (
    SELECT UTILITY.FN_CONVERT_ADDRESS_ID(ADDRESS_FULL)  AS ADDRESS_FULL 
            ,FSD
            ,PRICE_LWR
            ,PRICE_MEAN
            ,PRICE_UPR
            ,ETL_INSERTED_DATE
            ,ETL_INSERTED_BY
            ,IS_CURRENT
            ,ETL_TASK_KEY    
    FROM HOUSECANARY.VALUE_BKP
)
SELECT SHA1(CONCAT(ADDRESS_FULL,'|',ETL_INSERTED_DATE))     AS TABLE_KEY 
            ,*
            ,SHA1(UPPER(CONCAT(
                    TRIM(NVL(FSD::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(PRICE_LWR::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(PRICE_MEAN::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(PRICE_UPR::STRING, 'UNKNOWN'))
                                                        ))) AS HASH_DIFF_KEY
FROM ROOT 
;

/*ROLLBACK*/
