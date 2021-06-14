/*CHANGE*/
DROP VIEW IF EXISTS DV_STAGE.VW_SAT_PROPERTY_SWIFT;

CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_PROPERTY_LEAD_SWIFT 
AS
SELECT DISTINCT 
        C.FORMATTED_ADDRESS_ID 
        ,C.ORIGINAL_ADDRESS_ID 
        ,L.SOURCE_NAME                  AS KL_SOURCE_NAME         
        ,l.ADDRESS_1
        ,l.ADDRESS_2
        ,l.CITY
        ,l.STATE_CODE
        ,l.ZIP
        ,L.ETL_INSERTED_DATE            AS LEAD_DATE 
        ,L.ASKING_PRICE       
        ,L.BATHROOMS          
        ,L.BEDROOMS                   
        ,L.BUYING_LOCATION            
        ,L.BUYING_MORTGAGE  
        ,L.COMMENTS      
        ,L.EXTERNAL_ID_1 
        ,L.EXTERNAL_ID_2 
        ,L.EXTERNAL_ID_3 
        ,L.HAS_POOL           
        ,L.HOA_FEE                    
        ,L.HOA_FREQUENCY 
        ,L.HOME_CONDITION
        ,L.HVAC_AGE                   
        ,L.LEASE_END_DATE       
        ,L.LOT_SIZE      
        ,L.NET_OFFER                  
        ,L.OCCUPANCY_V_O 
        ,L.PICTURES_LINK         
        ,L.PROPERTY_TYPE 
        ,L.REJECT_REASON 
        ,L.RENT_MONTHLY_IN_PLACE      
        ,L.RESULT        
        ,L.ROOF_AGE                   
        ,L.SELLER_EMAIL_1
        ,L.SELLER_NAME_1 
        ,L.SELLER_PHONE_1
        ,L.SELLER_EMAIL_2
        ,L.SELLER_NAME_2 
        ,L.SELLER_PHONE_2
        ,L.SELLING_GOAL  
        ,L.SELLING_OR_BUYING          
        ,L.SELLING_REASON
        ,L.SEWAGE        
        ,L.SQUARE_FOOTAGE             
        ,L.YEAR_BUILT                 
        ,L.FUTURE_USE_1  
        ,L.FUTURE_USE_2  
        ,L.FUTURE_USE_3  
        ,L.ETL_INSERTED_DATE 
        ,CURRENT_USER()                     AS ETL_INSERTED_BY
        ,TRUE                               AS IS_CURRENT 
FROM ONE_OFF.VW_SWIFT    AS L 
JOIN GOOGLE.CLEAN_ADDRESS AS C ON C.ORIGINAL_ADDRESS_ID = L.ADDRESS_FULL_ID AND C.IS_PROCESSED = TRUE 
WHERE L.IS_CURRENT = TRUE
;

/*ROLLBACK*/
SELECT 1;