/*CHANGE*/
DROP VIEW IF EXISTS STAGE.VW_SAT_PROPERTY_SWIFT;

CREATE OR REPLACE VIEW STAGE.VW_SAT_PROPERTY_LEAD_SWIFT 
AS 
WITH A AS (
    SELECT DISTINCT 
            SHA1(CONCAT(FORMATTED_ADDRESS_ID, '|', ORIGINAL_ADDRESS_ID, '|', ETL_INSERTED_DATE::STRING))    AS TABLE_KEY 
            ,SHA1(FORMATTED_ADDRESS_ID)                                                                     AS PROPERTY_KEY 
            ,ETL_INSERTED_DATE                                                                              AS EFFECTIVE_TO_DATE 
            ,FORMATTED_ADDRESS_ID 
            ,ORIGINAL_ADDRESS_ID 
            ,KL_SOURCE_NAME         
            ,ADDRESS_1 
            ,ADDRESS_2 
            ,CITY 
            ,STATE_CODE 
            ,ZIP 
            ,LEAD_DATE 
            ,ASKING_PRICE       
            ,BATHROOMS          
            ,BEDROOMS                   
            ,BUYING_LOCATION            
            ,BUYING_MORTGAGE  
            ,COMMENTS      
            ,EXTERNAL_ID_1 
            ,EXTERNAL_ID_2 
            ,EXTERNAL_ID_3 
            ,HAS_POOL           
            ,HOA_FEE                    
            ,HOA_FREQUENCY 
            ,HOME_CONDITION
            ,HVAC_AGE                   
            ,LEASE_END_DATE       
            ,LOT_SIZE      
            ,NET_OFFER                  
            ,OCCUPANCY_V_O 
            ,PICTURES_LINK         
            ,PROPERTY_TYPE 
            ,REJECT_REASON 
            ,RENT_MONTHLY_IN_PLACE      
            ,RESULT        
            ,ROOF_AGE                   
            ,SELLER_EMAIL_1
            ,SELLER_NAME_1 
            ,SELLER_PHONE_1
            ,SELLER_EMAIL_2
            ,SELLER_NAME_2 
            ,SELLER_PHONE_2
            ,SELLING_GOAL  
            ,SELLING_OR_BUYING          
            ,SELLING_REASON
            ,SEWAGE        
            ,SQUARE_FOOTAGE             
            ,YEAR_BUILT                 
            ,FUTURE_USE_1  
            ,FUTURE_USE_2  
            ,FUTURE_USE_3  
            ,SHA1(UPPER(CONCAT(
                NVL(TRIM(LEAD_DATE::STRING),'UNKNOWN'),'|', 
                NVL(TRIM(ASKING_PRICE::STRING),'UNKNOWN'),'|', 
                NVL(TRIM(BATHROOMS::STRING),'UNKNOWN'),'|',           
                NVL(TRIM(BEDROOMS::STRING),'UNKNOWN'),'|',                    
                NVL(TRIM(BUYING_LOCATION::STRING),'UNKNOWN'),'|',
                NVL(TRIM(BUYING_MORTGAGE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(COMMENTS::STRING),'UNKNOWN'),'|',
                NVL(TRIM(EXTERNAL_ID_1::STRING),'UNKNOWN'),'|',
                NVL(TRIM(EXTERNAL_ID_2::STRING),'UNKNOWN'),'|',
                NVL(TRIM(EXTERNAL_ID_3::STRING),'UNKNOWN'),'|',
                NVL(TRIM(HAS_POOL::STRING),'UNKNOWN'),'|',
                NVL(TRIM(HOA_FEE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(HOA_FREQUENCY::STRING),'UNKNOWN'),'|',
                NVL(TRIM(HOME_CONDITION::STRING),'UNKNOWN'),'|',
                NVL(TRIM(HVAC_AGE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(LEASE_END_DATE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(LOT_SIZE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(NET_OFFER::STRING),'UNKNOWN'),'|',
                NVL(TRIM(OCCUPANCY_V_O::STRING),'UNKNOWN'),'|',
                NVL(TRIM(PICTURES_LINK::STRING),'UNKNOWN'),'|',
                NVL(TRIM(PROPERTY_TYPE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(REJECT_REASON::STRING),'UNKNOWN'),'|',
                NVL(TRIM(RENT_MONTHLY_IN_PLACE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(RESULT::STRING),'UNKNOWN'),'|',
                NVL(TRIM(ROOF_AGE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SELLER_EMAIL_1::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SELLER_NAME_1::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SELLER_PHONE_1::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SELLER_EMAIL_2::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SELLER_NAME_2::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SELLER_PHONE_2::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SELLING_GOAL::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SELLING_OR_BUYING::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SELLING_REASON::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SEWAGE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SQUARE_FOOTAGE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(YEAR_BUILT::STRING),'UNKNOWN'),'|',
                NVL(TRIM(FUTURE_USE_1::STRING),'UNKNOWN'),'|',
                NVL(TRIM(FUTURE_USE_2::STRING),'UNKNOWN'),'|',
                NVL(TRIM(FUTURE_USE_3::STRING),'UNKNOWN'),'|'
                                            ))) AS HASH_DIFF_KEY
            ,CURRENT_DATE()::TIMESTAMP_NTZ(9)   AS ETL_INSERTED_DATE 
            ,ETL_INSERTED_BY 
            ,IS_CURRENT 
            ,ETL_TASK_KEY 
    FROM STAGE.SAT_PROPERTY_LEAD_SWIFT 
)
,T AS (
    SELECT * 
    FROM DV.SAT_PROPERTY_LEAD_SWIFT 
    WHERE IS_CURRENT = TRUE
)
-- RECORDS THAT AREN'T CURRENT AND WON'T BE PART OF LOAD
SELECT * 
FROM DV.SAT_PROPERTY_LEAD_SWIFT 
WHERE IS_CURRENT = FALSE 

UNION ALL 

--RECORDS THAT AREN'T CHANGED AS PART OF THIS RUN
SELECT T.* 
FROM T 
LEFT JOIN A ON A.FORMATTED_ADDRESS_ID = T.FORMATTED_ADDRESS_ID AND A.ORIGINAL_ADDRESS_ID = T.ORIGINAL_ADDRESS_ID AND A.KL_SOURCE_NAME = T.KL_SOURCE_NAME 
WHERE A.TABLE_KEY IS NULL OR A.HASH_DIFF_KEY = T.HASH_DIFF_KEY 

UNION ALL 

-- INCOMING RECORDS THAT EITHER ARE NEW OR ARE CHANGING AS PART OF THIS RUN 
SELECT A.TABLE_KEY 
        ,A.PROPERTY_KEY 
        ,'9999-12-31'::TIMESTAMP_NTZ(9)         AS EFFECTIVE_TO_DATE        --CURRENT RECORD EFFECTIVE TO INFINITY
        ,A.FORMATTED_ADDRESS_ID 
        ,A.ORIGINAL_ADDRESS_ID 
        ,A.KL_SOURCE_NAME         
        ,A.ADDRESS_1 
        ,A.ADDRESS_2 
        ,A.CITY 
        ,A.STATE_CODE 
        ,A.ZIP 
        ,A.LEAD_DATE 
        ,A.ASKING_PRICE       
        ,A.BATHROOMS          
        ,A.BEDROOMS                   
        ,A.BUYING_LOCATION            
        ,A.BUYING_MORTGAGE  
        ,A.COMMENTS      
        ,A.EXTERNAL_ID_1 
        ,A.EXTERNAL_ID_2 
        ,A.EXTERNAL_ID_3 
        ,A.HAS_POOL           
        ,A.HOA_FEE                    
        ,A.HOA_FREQUENCY 
        ,A.HOME_CONDITION
        ,A.HVAC_AGE                   
        ,A.LEASE_END_DATE       
        ,A.LOT_SIZE      
        ,A.NET_OFFER                  
        ,A.OCCUPANCY_V_O 
        ,A.PICTURES_LINK         
        ,A.PROPERTY_TYPE 
        ,A.REJECT_REASON 
        ,A.RENT_MONTHLY_IN_PLACE      
        ,A.RESULT        
        ,A.ROOF_AGE                   
        ,A.SELLER_EMAIL_1
        ,A.SELLER_NAME_1 
        ,A.SELLER_PHONE_1
        ,A.SELLER_EMAIL_2
        ,A.SELLER_NAME_2 
        ,A.SELLER_PHONE_2
        ,A.SELLING_GOAL  
        ,A.SELLING_OR_BUYING          
        ,A.SELLING_REASON
        ,A.SEWAGE        
        ,A.SQUARE_FOOTAGE             
        ,A.YEAR_BUILT                 
        ,A.FUTURE_USE_1  
        ,A.FUTURE_USE_2  
        ,A.FUTURE_USE_3  
        ,A.HASH_DIFF_KEY
        ,A.ETL_INSERTED_DATE 
        ,A.ETL_INSERTED_BY 
        ,A.IS_CURRENT 
        ,A.ETL_TASK_KEY 
FROM A 
LEFT JOIN T ON T.FORMATTED_ADDRESS_ID = A.FORMATTED_ADDRESS_ID AND T.ORIGINAL_ADDRESS_ID = A.ORIGINAL_ADDRESS_ID AND T.KL_SOURCE_NAME = A.KL_SOURCE_NAME 
WHERE T.TABLE_KEY IS NULL OR T.HASH_DIFF_KEY <> A.HASH_DIFF_KEY

UNION ALL 

-- CURRENT RECORDS THAT ARE CHANGING AND NEED TO BE EXPIRED/NOT CURRENT
SELECT T.TABLE_KEY 
        ,T.PROPERTY_KEY 
        ,A.ETL_INSERTED_DATE                    AS EFFECTIVE_TO_DATE        --USE CURRENT RECORD'S INSERTION
        ,T.FORMATTED_ADDRESS_ID 
        ,T.ORIGINAL_ADDRESS_ID 
        ,T.KL_SOURCE_NAME         
        ,T.ADDRESS_1 
        ,T.ADDRESS_2 
        ,T.CITY 
        ,T.STATE_CODE 
        ,T.ZIP 
        ,T.LEAD_DATE 
        ,T.ASKING_PRICE       
        ,T.BATHROOMS          
        ,T.BEDROOMS                   
        ,T.BUYING_LOCATION            
        ,T.BUYING_MORTGAGE  
        ,T.COMMENTS      
        ,T.EXTERNAL_ID_1 
        ,T.EXTERNAL_ID_2 
        ,T.EXTERNAL_ID_3 
        ,T.HAS_POOL           
        ,T.HOA_FEE                    
        ,T.HOA_FREQUENCY 
        ,T.HOME_CONDITION
        ,T.HVAC_AGE                   
        ,T.LEASE_END_DATE       
        ,T.LOT_SIZE      
        ,T.NET_OFFER                  
        ,T.OCCUPANCY_V_O 
        ,T.PICTURES_LINK         
        ,T.PROPERTY_TYPE 
        ,T.REJECT_REASON 
        ,T.RENT_MONTHLY_IN_PLACE      
        ,T.RESULT        
        ,T.ROOF_AGE                   
        ,T.SELLER_EMAIL_1
        ,T.SELLER_NAME_1 
        ,T.SELLER_PHONE_1
        ,T.SELLER_EMAIL_2
        ,T.SELLER_NAME_2 
        ,T.SELLER_PHONE_2
        ,T.SELLING_GOAL  
        ,T.SELLING_OR_BUYING          
        ,T.SELLING_REASON
        ,T.SEWAGE        
        ,T.SQUARE_FOOTAGE             
        ,T.YEAR_BUILT                 
        ,T.FUTURE_USE_1  
        ,T.FUTURE_USE_2  
        ,T.FUTURE_USE_3  
        ,T.HASH_DIFF_KEY
        ,T.ETL_INSERTED_DATE 
        ,T.ETL_INSERTED_BY 
        ,FALSE                      AS IS_CURRENT 
        ,T.ETL_TASK_KEY 
FROM T 
JOIN A ON A.FORMATTED_ADDRESS_ID = T.FORMATTED_ADDRESS_ID AND A.ORIGINAL_ADDRESS_ID = T.ORIGINAL_ADDRESS_ID AND A.KL_SOURCE_NAME = T.KL_SOURCE_NAME 
WHERE T.HASH_DIFF_KEY <> A.HASH_DIFF_KEY
;

/*ROLLBACK*/
SELECT 1;