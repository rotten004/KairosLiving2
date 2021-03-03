/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_SAT_PROPERTY_LEAD_DEAL_UPLOAD 
AS 
WITH A AS (
    SELECT SHA1(CONCAT(FORMATTED_ADDRESS_ID,'|',ORIGINAL_ADDRESS_ID,'|',ETL_INSERTED_DATE::STRING)) AS TABLE_KEY
            ,SHA1(FORMATTED_ADDRESS_ID)                                                             AS PROPERTY_KEY
            ,ETL_INSERTED_DATE                                                                      AS EFFECTIVE_TO_DATE
            ,FORMATTED_ADDRESS_ID
            ,ORIGINAL_ADDRESS_ID 
            ,ADDRESS
            ,CITY 
            ,STATE_CODE 
            ,ZIP    
            ,BATHROOMS          
            ,BEDROOMS          
            ,COMMUNITY_NAME  
            ,DEAL_SOURCE     
            ,DEAL_TYPE       
            ,EXTERNAL_ID     
            ,FLOORPLAN_MODEL    
            ,HAS_BACKYARD_PATIO      
            ,HAS_BASEMENT_FINISHED   
            ,HAS_BASEMENT_UNFINISHED 
            ,HAS_CARPET              
            ,HAS_CEILING_FANS
            ,HAS_FENCED_IN_YARD      
            ,HAS_FIREPLACE           
            ,HAS_GARBAGE_DISPOSAL    
            ,HAS_GRANITE_COUNTERTOPS 
            ,HAS_HARDWOOD_FLOORS     
            ,HAS_HIGH_CEILINGS       
            ,HAS_LARGE_BACKYARD      
            ,HAS_MASTER_SUITE        
            ,HAS_OPEN_LAYOUT_FLOORPLAN   
            ,HAS_SCREENED_IN_PORCH   
            ,HAS_STAINLESS_STEEL_APPLIANCES  
            ,HAS_STORM_SHELTER        
            ,HAS_WALK_IN_CLOSETS      
            ,HOA_FEE        
            ,HOA_FREQUENCY   
            ,HOME_WARRANTY_EXPIRATION_DATE   
            ,HOME_WARRANTY_TYPE      
            ,IBUYER_COMMENT
            ,LEAD_DATE
            ,LEASE_END_DATE         
            ,LIST_PRICE              
            ,LOT_NUMBER      
            ,MSA             
            ,OCCUPANCY_V_O   
            ,OFFER                       
            ,PIN             
            ,PORTFOLIO_TAG   
            ,PROPERTY_TYPE   
            ,REJECT_REASON            
            ,RENT_MONTHLY_IN_PLACE    
            ,RESULT          
            ,SOURCE_TYPE     
            ,SQUARE_FOOTAGE                 
            ,YEAR_BUILT     
            ,KL_SOURCE 
            ,SOURCE_NAME
            ,SHA1(UPPER(CONCAT(
                TRIM(NVL(BATHROOMS::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(BEDROOMS::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(COMMUNITY_NAME::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(DEAL_SOURCE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(DEAL_TYPE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(EXTERNAL_ID::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(FLOORPLAN_MODEL::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_BACKYARD_PATIO::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_BASEMENT_FINISHED::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_BASEMENT_UNFINISHED::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_CARPET::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_CEILING_FANS::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_FENCED_IN_YARD::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_FIREPLACE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_GARBAGE_DISPOSAL::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_GRANITE_COUNTERTOPS::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_HARDWOOD_FLOORS::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_HIGH_CEILINGS::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_LARGE_BACKYARD::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_MASTER_SUITE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_OPEN_LAYOUT_FLOORPLAN::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_SCREENED_IN_PORCH::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_STAINLESS_STEEL_APPLIANCES::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_STORM_SHELTER::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HAS_WALK_IN_CLOSETS::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HOA_FEE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HOA_FREQUENCY::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HOME_WARRANTY_EXPIRATION_DATE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(HOME_WARRANTY_TYPE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(IBUYER_COMMENT::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(LEAD_DATE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(LEASE_END_DATE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(LIST_PRICE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(LOT_NUMBER::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(MSA::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(OCCUPANCY_V_O::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(OFFER::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(PIN::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(PORTFOLIO_TAG::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(PROPERTY_TYPE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(REJECT_REASON::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(RENT_MONTHLY_IN_PLACE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(RESULT::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(SOURCE_TYPE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(SQUARE_FOOTAGE::STRING,'UNKNOWN')),'|'
                ,TRIM(NVL(YEAR_BUILT::STRING,'UNKNOWN'))
                                                                    ))) AS HASH_DIFF_KEY
            ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ                           AS ETL_INSERTED_DATE
            ,CURRENT_USER()                                             AS ETL_INSERTED_BY
            ,IS_CURRENT
            ,ETL_TASK_KEY
    FROM STAGE.SAT_PROPERTY_LEAD_DEAL_UPLOAD 
)
,T AS (
    SELECT * 
    FROM DV.SAT_PROPERTY_LEAD_DEAL_UPLOAD 
    WHERE IS_CURRENT = TRUE 
)
-- ALL TARGET RECORDS THAT AREN'T CURRENT AND WON'T BE INCLUDED IN UPDATES
SELECT * 
FROM DV.SAT_PROPERTY_LEAD_DEAL_UPLOAD  
WHERE IS_CURRENT = FALSE

UNION ALL 

--ALL SOURCE RECORDS NOT CURRENTLY FOUND IN TARGET OR WHOSE VALUES HAVE BEEN UPDATED
SELECT A.TABLE_KEY
        ,A.PROPERTY_KEY
        ,'9999-12-31'::DATETIME                     AS EFFECTIVE_TO_DATE        --CURRENT RECORD EFFECTIVE UNTIL INFINITY
        ,A.FORMATTED_ADDRESS_ID
        ,A.ORIGINAL_ADDRESS_ID 
        ,A.ADDRESS
        ,A.CITY 
        ,A.STATE_CODE 
        ,A.ZIP    
        ,A.BATHROOMS          
        ,A.BEDROOMS          
        ,A.COMMUNITY_NAME  
        ,A.DEAL_SOURCE     
        ,A.DEAL_TYPE       
        ,A.EXTERNAL_ID     
        ,A.FLOORPLAN_MODEL    
        ,A.HAS_BACKYARD_PATIO      
        ,A.HAS_BASEMENT_FINISHED   
        ,A.HAS_BASEMENT_UNFINISHED 
        ,A.HAS_CARPET              
        ,A.HAS_CEILING_FANS
        ,A.HAS_FENCED_IN_YARD      
        ,A.HAS_FIREPLACE           
        ,A.HAS_GARBAGE_DISPOSAL    
        ,A.HAS_GRANITE_COUNTERTOPS 
        ,A.HAS_HARDWOOD_FLOORS     
        ,A.HAS_HIGH_CEILINGS       
        ,A.HAS_LARGE_BACKYARD      
        ,A.HAS_MASTER_SUITE        
        ,A.HAS_OPEN_LAYOUT_FLOORPLAN   
        ,A.HAS_SCREENED_IN_PORCH   
        ,A.HAS_STAINLESS_STEEL_APPLIANCES  
        ,A.HAS_STORM_SHELTER        
        ,A.HAS_WALK_IN_CLOSETS      
        ,A.HOA_FEE        
        ,A.HOA_FREQUENCY   
        ,A.HOME_WARRANTY_EXPIRATION_DATE   
        ,A.HOME_WARRANTY_TYPE      
        ,A.IBUYER_COMMENT
        ,A.LEAD_DATE
        ,A.LEASE_END_DATE         
        ,A.LIST_PRICE              
        ,A.LOT_NUMBER      
        ,A.MSA             
        ,A.OCCUPANCY_V_O   
        ,A.OFFER                       
        ,A.PIN             
        ,A.PORTFOLIO_TAG   
        ,A.PROPERTY_TYPE   
        ,A.REJECT_REASON            
        ,A.RENT_MONTHLY_IN_PLACE    
        ,A.RESULT          
        ,A.SOURCE_TYPE     
        ,A.SQUARE_FOOTAGE                 
        ,A.YEAR_BUILT     
        ,A.KL_SOURCE 
        ,A.SOURCE_NAME
        ,A.HASH_DIFF_KEY
        ,A.ETL_INSERTED_DATE
        ,A.ETL_INSERTED_BY
        ,A.IS_CURRENT
        ,A.ETL_TASK_KEY
FROM A
LEFT JOIN T ON T.FORMATTED_ADDRESS_ID = A.FORMATTED_ADDRESS_ID AND T.ORIGINAL_ADDRESS_ID = A.ORIGINAL_ADDRESS_ID  
WHERE T.PROPERTY_KEY IS NULL OR A.HASH_DIFF_KEY <> T.HASH_DIFF_KEY 

UNION ALL

--ALL TARGET RECORDS WITH CHANGES IN THE SOURCE, IS_CURRENT VALUE WILL BE UPDATED TO FALSE AND EFFECTIVE_TO_DATE UPDATED TO REFLECT RECORD REPLACING IT 
SELECT T.TABLE_KEY
        ,T.PROPERTY_KEY
        ,A.EFFECTIVE_TO_DATE                  -- USING NEW SOURCE DATE AS EXPIRATION FOR PREVIOUS      
        ,T.FORMATTED_ADDRESS_ID
        ,T.ORIGINAL_ADDRESS_ID 
        ,T.ADDRESS 
        ,T.CITY 
        ,T.STATE_CODE 
        ,T.ZIP    
        ,T.BATHROOMS          
        ,T.BEDROOMS          
        ,T.COMMUNITY_NAME  
        ,T.DEAL_SOURCE     
        ,T.DEAL_TYPE       
        ,T.EXTERNAL_ID     
        ,T.FLOORPLAN_MODEL    
        ,T.HAS_BACKYARD_PATIO      
        ,T.HAS_BASEMENT_FINISHED   
        ,T.HAS_BASEMENT_UNFINISHED 
        ,T.HAS_CARPET              
        ,T.HAS_CEILING_FANS
        ,T.HAS_FENCED_IN_YARD      
        ,T.HAS_FIREPLACE           
        ,T.HAS_GARBAGE_DISPOSAL    
        ,T.HAS_GRANITE_COUNTERTOPS 
        ,T.HAS_HARDWOOD_FLOORS     
        ,T.HAS_HIGH_CEILINGS       
        ,T.HAS_LARGE_BACKYARD      
        ,T.HAS_MASTER_SUITE        
        ,T.HAS_OPEN_LAYOUT_FLOORPLAN   
        ,T.HAS_SCREENED_IN_PORCH   
        ,T.HAS_STAINLESS_STEEL_APPLIANCES  
        ,T.HAS_STORM_SHELTER        
        ,T.HAS_WALK_IN_CLOSETS      
        ,T.HOA_FEE        
        ,T.HOA_FREQUENCY   
        ,T.HOME_WARRANTY_EXPIRATION_DATE   
        ,T.HOME_WARRANTY_TYPE      
        ,T.IBUYER_COMMENT
        ,T.LEAD_DATE
        ,T.LEASE_END_DATE         
        ,T.LIST_PRICE              
        ,T.LOT_NUMBER      
        ,T.MSA             
        ,T.OCCUPANCY_V_O   
        ,T.OFFER                       
        ,T.PIN             
        ,T.PORTFOLIO_TAG   
        ,T.PROPERTY_TYPE   
        ,T.REJECT_REASON            
        ,T.RENT_MONTHLY_IN_PLACE    
        ,T.RESULT          
        ,T.SOURCE_TYPE     
        ,T.SQUARE_FOOTAGE                 
        ,T.YEAR_BUILT     
        ,T.KL_SOURCE 
        ,T.SOURCE_NAME
        ,T.HASH_DIFF_KEY
        ,T.ETL_INSERTED_DATE
        ,T.ETL_INSERTED_BY
        ,FALSE                  AS IS_CURRENT
        ,T.ETL_TASK_KEY
FROM T
JOIN A ON A.FORMATTED_ADDRESS_ID = T.FORMATTED_ADDRESS_ID AND A.ORIGINAL_ADDRESS_ID = T.ORIGINAL_ADDRESS_ID 
WHERE A.HASH_DIFF_KEY <> T.HASH_DIFF_KEY 

UNION ALL

--CURRENT TARGET RECORDS NOT FOUND IN SOURCE OR NOT UPDATED IN THIS RUN
SELECT T.*
FROM T
LEFT JOIN A ON A.FORMATTED_ADDRESS_ID = T.FORMATTED_ADDRESS_ID AND A.ORIGINAL_ADDRESS_ID = T.ORIGINAL_ADDRESS_ID 
WHERE A.FORMATTED_ADDRESS_ID IS NULL OR A.HASH_DIFF_KEY = T.HASH_DIFF_KEY 
;       



/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_SAT_PROPERTY_LEAD_DEAL_UPLOAD
;