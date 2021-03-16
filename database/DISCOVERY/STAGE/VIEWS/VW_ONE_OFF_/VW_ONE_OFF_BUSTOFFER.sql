/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ONE_OFF_BUSTOFFER
AS 
WITH SRC AS (
    SELECT SHA1(CONCAT(UTILITY.FN_BUILD_ADDRESS_ID(ADDRESS_1, ADDRESS_2, CITY, STATE_CODE, ZIP),'|',ETL_INSERTED_DATE::STRING)) AS TABLE_KEY
            ,UTILITY.FN_BUILD_ADDRESS_ID(ADDRESS_1, ADDRESS_2, CITY, STATE_CODE, ZIP)                                           AS ADDRESS_FULL_ID 
            ,*
            ,SHA1(UPPER(CONCAT(
                   TRIM(NVL(AGENT_EMAIL::STRING, 'UNKNOWN')), '|'    
                  ,TRIM(NVL(AGENT_NAME::STRING, 'UNKNOWN')), '|'      
                  ,TRIM(NVL(AGENT_PHONE::STRING, 'UNKNOWN')), '|'
	              ,TRIM(NVL(ASKING_PRICE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(BATHROOMS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(BEDROOMS::STRING, 'UNKNOWN')), '|'
	              ,TRIM(NVL(BUYING_LOCATION::STRING, 'UNKNOWN')), '|'
	              ,TRIM(NVL(BUYING_MORTGAGE::STRING, 'UNKNOWN')), '|' 
                  ,TRIM(NVL(COMMENTS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(EXTERNAL_ID_1::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(EXTERNAL_ID_2::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(EXTERNAL_ID_3::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_POOL::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HOA_FEE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HOA_FREQUENCY::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HOME_CONDITION::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HVAC_AGE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(LEASE_END_DATE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(LOT_SIZE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(NET_OFFER::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(OCCUPANCY_V_O::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(PICTURES_LINK::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(PROPERTY_TYPE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(REJECT_REASON::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(RENT_MONTHLY_IN_PLACE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(RESULT::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(ROOF_AGE::STRING, 'UNKNOWN')), '|'
	              ,TRIM(NVL(SELLER_EMAIL_1::STRING, 'UNKNOWN')), '|'
	              ,TRIM(NVL(SELLER_NAME_1::STRING, 'UNKNOWN')), '|'
	              ,TRIM(NVL(SELLER_PHONE_1::STRING, 'UNKNOWN')), '|'
	              ,TRIM(NVL(SELLER_EMAIL_2::STRING, 'UNKNOWN')), '|'
	              ,TRIM(NVL(SELLER_NAME_2::STRING, 'UNKNOWN')), '|' 
	              ,TRIM(NVL(SELLER_PHONE_2::STRING, 'UNKNOWN')), '|'
	              ,TRIM(NVL(SELLING_GOAL::STRING, 'UNKNOWN')), '|'  
	              ,TRIM(NVL(SELLING_OR_BUYING::STRING, 'UNKNOWN')), '|'
	              ,TRIM(NVL(SELLING_REASON::STRING, 'UNKNOWN')), '|'
	              ,TRIM(NVL(SEWAGE::STRING, 'UNKNOWN')), '|'        
                  ,TRIM(NVL(SQUARE_FOOTAGE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(YEAR_BUILT::STRING, 'UNKNOWN'))
	              ,TRIM(NVL(FUTURE_USE_1::STRING, 'UNKNOWN')), '|' 
	              ,TRIM(NVL(FUTURE_USE_2::STRING, 'UNKNOWN')), '|' 
	              ,TRIM(NVL(FUTURE_USE_3::STRING, 'UNKNOWN')), '|' 
                  ,TRIM(NVL(SOURCE_NAME::STRING, 'UNKNOWN'))
                                                            ))) AS HASH_DIFF_KEY
    FROM STAGE.ONE_OFF_BUSTOFFER  
)
,TGT AS (
    SELECT *
    FROM ONE_OFF.BUSTOFFER  
    WHERE IS_CURRENT = TRUE 
)
-- ALL TARGET RECORDS THAT AREN'T CURRENT AND WON'T BE INCLUDED IN UPDATES
SELECT *
FROM ONE_OFF.BUSTOFFER  
WHERE IS_CURRENT = FALSE

UNION ALL

--CURRENT TARGET RECORDS NOT FOUND IN SOURCE 
SELECT TGT.*
FROM TGT
LEFT JOIN SRC ON SRC.ADDRESS_FULL_ID = TGT.ADDRESS_FULL_ID 
WHERE SRC.TABLE_KEY IS NULL OR TGT.HASH_DIFF_KEY = SRC.HASH_DIFF_KEY

UNION ALL

--ALL SOURCE RECORDS NOT CURRENTLY FOUND IN TARGET OR WHOSE VALUES HAVE BEEN UPDATED
SELECT SRC.*
FROM SRC
LEFT JOIN TGT ON TGT.ADDRESS_FULL_ID = SRC.ADDRESS_FULL_ID 
WHERE TGT.TABLE_KEY IS NULL OR SRC.HASH_DIFF_KEY <> TGT.HASH_DIFF_KEY 

UNION ALL

--ALL TARGET RECORDS WITH CHANGES IN THE SOURCE, IS_CURRENT VALUE WILL BE UPDATED TO FALSE 
SELECT TGT.TABLE_KEY                     
        ,TGT.ADDRESS_FULL_ID    
        ,TGT.ADDRESS_1      
        ,TGT.ADDRESS_2     
        ,TGT.CITY          
        ,TGT.STATE_CODE    
        ,TGT.ZIP             
        ,TGT.AGENT_EMAIL   
        ,TGT.AGENT_NAME    
        ,TGT.AGENT_PHONE   
        ,TGT.ASKING_PRICE       
        ,TGT.BATHROOMS          
        ,TGT.BEDROOMS                   
        ,TGT.BUYING_LOCATION            
        ,TGT.BUYING_MORTGAGE  
        ,TGT.COMMENTS      
        ,TGT.EXTERNAL_ID_1 
        ,TGT.EXTERNAL_ID_2 
        ,TGT.EXTERNAL_ID_3 
        ,TGT.HAS_POOL           
        ,TGT.HOA_FEE                    
        ,TGT.HOA_FREQUENCY 
        ,TGT.HOME_CONDITION
        ,TGT.HVAC_AGE                   
        ,TGT.LEASE_END_DATE       
        ,TGT.LOT_SIZE      
        ,TGT.NET_OFFER                  
        ,TGT.OCCUPANCY_V_O 
        ,TGT.PICTURES_LINK         
        ,TGT.PROPERTY_TYPE 
        ,TGT.REJECT_REASON 
        ,TGT.RENT_MONTHLY_IN_PLACE      
        ,TGT.RESULT        
        ,TGT.ROOF_AGE                   
        ,TGT.SELLER_EMAIL_1
        ,TGT.SELLER_NAME_1 
        ,TGT.SELLER_PHONE_1
        ,TGT.SELLER_EMAIL_2
        ,TGT.SELLER_NAME_2 
        ,TGT.SELLER_PHONE_2
        ,TGT.SELLING_GOAL  
        ,TGT.SELLING_OR_BUYING          
        ,TGT.SELLING_REASON
        ,TGT.SEWAGE        
        ,TGT.SQUARE_FOOTAGE             
        ,TGT.YEAR_BUILT                 
        ,TGT.FUTURE_USE_1  
        ,TGT.FUTURE_USE_2  
        ,TGT.FUTURE_USE_3  
        ,TGT.SOURCE_NAME   
        ,TGT.ETL_INSERTED_DATE     
        ,TGT.ETL_INSERTED_BY    
        ,FALSE                  AS IS_CURRENT  
        ,TGT.ETL_TASK_KEY                
        ,TGT.HASH_DIFF_KEY
FROM TGT
JOIN SRC ON SRC.ADDRESS_FULL_ID = TGT.ADDRESS_FULL_ID 
WHERE TGT.HASH_DIFF_KEY <> SRC.HASH_DIFF_KEY
;

/*ROLLBACK*/
SELECT 1;