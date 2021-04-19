/*CHANGE*/
INSERT OVERWRITE INTO HOUSECANARY.RENTAL_VALUE 
SELECT DISTINCT 
        TABLE_KEY
        ,ADDRESS_FULL
        ,PRICE_UPR          
        ,PRICE_LWR            
        ,PRICE_MEAN          
        ,FSD                  
        ,ETL_INSERTED_DATE     
        ,ETL_INSERTED_BY        
        ,IS_CURRENT             
        ,ETL_TASK_KEY          
        ,HASH_DIFF_KEY
FROM HOUSECANARY.RENTAL_VALUE_BKP
;

/*ROLLBACK*/
SELECT 1;