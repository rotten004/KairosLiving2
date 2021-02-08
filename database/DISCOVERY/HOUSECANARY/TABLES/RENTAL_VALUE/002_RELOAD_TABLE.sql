/*CHANGE*/
INSERT INTO HOUSECANARY.RENTAL_VALUE 
--WITH ROOT AS (
    SELECT SHA1(CONCAT(UTILITY.FN_CONVERT_ADDRESS_ID(ADDRESS_FULL),'|',ETL_INSERTED_DATE::STRING))  AS TABLE_KEY
            ,UTILITY.FN_CONVERT_ADDRESS_ID(ADDRESS_FULL)                                            AS ADDRESS_FULL
            ,PRICE_UPR          
	        ,PRICE_LWR            
	        ,PRICE_MEAN          
	        ,FSD                  
	        ,ETL_INSERTED_DATE     
	        ,ETL_INSERTED_BY        
	        ,IS_CURRENT             
  	        ,ETL_TASK_KEY          
            ,SHA1(UPPER(CONCAT(
                    TRIM(NVL(PRICE_UPR::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(PRICE_LWR::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(PRICE_MEAN::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(FSD::STRING, 'UNKNOWN'))
                                                        ))) AS HASH_DIFF_KEY
FROM HOUSECANARY.RENTAL_VALUE_BKP
--) 
;

/*ROLLBACK*/
