/*CHANGE*/
INSERT INTO DV.SAT_PROPERTY_DEAL_UPLOAD 
WITH ROOT AS (
    SELECT SHA1(CONCAT(UTILITY.FN_CONVERT_ADDRESS_ID(FORMATTED_ADDRESS),'|',UTILITY.FN_CONVERT_ADDRESS_ID(ORIGINAL_ADDRESS),'|',ETL_INSERTED_DATE::STRING)) AS TABLE_KEY
            ,SHA1(UTILITY.FN_CONVERT_ADDRESS_ID(FORMATTED_ADDRESS))                                                                                         AS PROPERTY_KEY
            ,EFFECTIVE_TO_DATE
            ,UTILITY.FN_CONVERT_ADDRESS_ID(FORMATTED_ADDRESS)                                           AS FORMATTED_ADDRESS_ID
            ,UTILITY.FN_CONVERT_ADDRESS_ID(ORIGINAL_ADDRESS)                                            AS ORIGINAL_ADDRESS_ID 
            ,CONCAT(STREET_NUMBER, ' ', STREET_NAME)                                                    AS ADDRESS 
            ,CITY 
            ,STATE_CODE 
            ,ZIP    
            ,NULLIF(TO_NUMBER(BATHROOMS,4,1),0)                 AS BATHROOMS          
            ,NULLIF(TO_NUMBER(BEDROOMS,38,0),0)                 AS BEDROOMS          
            ,NULL                                               AS COMMUNITY_NAME  
            ,NULLIF(TRIM(DEAL_SOURCE),'')                       AS DEAL_SOURCE     
            ,NULLIF(TRIM(DEAL_TYPE),'')                         AS DEAL_TYPE 
            ,NVL(EXTERNAL_ID, 'UNKNOWN')                        AS EXTERNAL_ID     
            ,NULL AS FLOORPLAN_MODEL    
            ,NULL AS HAS_BACKYARD_PATIO      
            ,NULL AS HAS_BASEMENT_FINISHED   
            ,NULL AS HAS_BASEMENT_UNFINISHED 
            ,NULL AS HAS_CARPET              
            ,NULL AS HAS_CEILING_FANS
            ,NULL AS HAS_FENCED_IN_YARD      
            ,NULL AS HAS_FIREPLACE           
            ,NULL AS HAS_GARBAGE_DISPOSAL    
            ,NULL AS HAS_GRANITE_COUNTERTOPS 
            ,NULL AS HAS_HARDWOOD_FLOORS     
            ,NULL AS HAS_HIGH_CEILINGS       
            ,NULL AS HAS_LARGE_BACKYARD      
            ,NULL AS HAS_MASTER_SUITE        
            ,NULL AS HAS_OPEN_LAYOUT_FLOORPLAN   
            ,NULL AS HAS_SCREENED_IN_PORCH   
            ,NULL AS HAS_STAINLESS_STEEL_APPLIANCES  
            ,NULL AS HAS_STORM_SHELTER        
            ,NULL AS HAS_WALK_IN_CLOSETS      
            ,NULLIF(TO_NUMBER(REPLACE(TRIM(NULLIF(TRIM(HOA_FEE::STRING), ''), ' $'), ',', ''),38,0),0)          AS HOA_FEE       
            ,NULLIF(TRIM(HOA_FREQUENCY),'')                                                                     AS HOA_FREQUENCY   
            ,NULL AS HOME_WARRANTY_EXPIRATION_DATE   
            ,NULL AS HOME_WARRANTY_TYPE      
            ,IBUYER_COMMENT
            ,LEAD_DATE
            ,LEASE_END_DATE         
            ,NULLIF(TO_NUMBER(REPLACE(TRIM(NULLIF(TRIM(LIST_PRICE::STRING), ''), ' $'), ',', ''),38,0),0)       AS LIST_PRICE            
            ,NULL                                                                                               AS LOT_NUMBER      
            ,NULLIF(TRIM(MSA),'')                                                                               AS MSA
            ,NULLIF(TRIM(OCCUPANCY_V_O),'')                                                                     AS OCCUPANCY_V_O
            ,NULLIF(TRIM(OFFER),'')                                                                             AS OFFER
            ,NULLIF(TRIM(PIN),'')                                                                               AS PIN
            ,NULLIF(TRIM(PORTFOLIO_TAG),'')                                                                     AS PORTFOLIO_TAG
            ,NULLIF(TRIM(PROPERTY_TYPE),'')                                                                     AS PROPERTY_TYPE
            ,NULL                                                                                                       AS REJECT_REASON            
            ,NULLIF(TO_NUMBER(REPLACE(TRIM(NULLIF(TRIM(RENT_MONTHLY_IN_PLACE::STRING), ''), ' $'), ',', ''),38,0),0)    AS RENT_MONTHLY_IN_PLACE    
            ,NULL                                                                                                       AS RESULT          
            ,NULLIF(TRIM(SOURCE_TYPE),'')                                                                       AS SOURCE_TYPE
            ,SQUARE_FOOTAGE                                                                                     AS SQUARE_FOOTAGE
            ,YEAR_BUILT                                                                                         AS YEAR_BUILT
            ,'DEAL UPLOAD'                                                                                      AS KL_SOURCE 
            ,'ONE OFF - DEAL UPLOAD'                                                                            AS SOURCE_NAME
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
                                                            ))) AS HASH_DIFF_KEY        --CALCULATING HERE FOR ROOT2 COMPARISON PURPOSES ONLY
            ,ETL_INSERTED_DATE
            ,ETL_INSERTED_BY
            ,IS_CURRENT
            ,ETL_TASK_KEY
    FROM DV.SAT_PROPERTY_DEAL_UPLOAD_BKP 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY UTILITY.FN_CONVERT_ADDRESS_ID(FORMATTED_ADDRESS), UTILITY.FN_CONVERT_ADDRESS_ID(ORIGINAL_ADDRESS), EFFECTIVE_TO_DATE ORDER BY ETL_INSERTED_DATE DESC) = 1
)
,ROOT2 AS (
    SELECT FORMATTED_ADDRESS_ID 
            ,ORIGINAL_ADDRESS_ID
            ,HASH_DIFF_KEY 
            ,MAX(EFFECTIVE_TO_DATE)     AS EFFECTIVE_TO_DATE 
    FROM ROOT 
    GROUP BY FORMATTED_ADDRESS_ID, ORIGINAL_ADDRESS_ID, HASH_DIFF_KEY 
)
,ROOT3 AS ( 
    SELECT ROOT.* 
    FROM ROOT 
    JOIN ROOT2 ON ROOT2.FORMATTED_ADDRESS_ID = ROOT.FORMATTED_ADDRESS_ID AND ROOT2.ORIGINAL_ADDRESS_ID = ROOT.ORIGINAL_ADDRESS_ID AND ROOT2.EFFECTIVE_TO_DATE = ROOT.EFFECTIVE_TO_DATE 
)
--be sure the insert above is commented out if you use any of these to test
--SELECT * FROM ROOT3 WHERE FORMATTED_ADDRESS_ID = '2742-COCHRANE-DR-CHARLOTTE-NC-28269' ORDER BY EFFECTIVE_TO_DATE DESC; 
--SELECT FORMATTED_ADDRESS_ID, ETL_INSERTED_DATE, COUNT(1) FROM ROOT3 GROUP BY FORMATTED_ADDRESS_ID, ETL_INSERTED_DATE HAVING COUNT(1) > 1;
--SELECT FORMATTED_ADDRESS_ID, COUNT(1) FROM ROOT3 WHERE IS_CURRENT = TRUE GROUP BY FORMATTED_ADDRESS_ID HAVING COUNT(1) > 1;
--SELECT * FROM ROOT3 WHERE IS_CURRENT = TRUE AND EFFECTIVE_TO_DATE <> '9999-12-31'::TIMESTAMP_NTZ;
--SELECT * FROM ROOT3 WHERE IS_CURRENT = FALSE AND EFFECTIVE_TO_DATE = '9999-12-31'::TIMESTAMP_NTZ;
--uncomment the insert above to use this one
SELECT TABLE_KEY
            ,PROPERTY_KEY
            ,IFF(ROW_NUMBER() OVER (PARTITION BY FORMATTED_ADDRESS_ID, ORIGINAL_ADDRESS_ID ORDER BY EFFECTIVE_TO_DATE DESC) = 1, '9999-12-31'::TIMESTAMP_NTZ, EFFECTIVE_TO_DATE) AS EFFECTIVE_TO_DATE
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
                                                            ))) AS HASH_DIFF_KEY        --RECALCULATING HERE SO VALUE WILL MATCH PIPELINE PROCESS IF APPLICABLE
            ,ETL_INSERTED_DATE
            ,ETL_INSERTED_BY
            ,IFF(ROW_NUMBER() OVER (PARTITION BY FORMATTED_ADDRESS_ID, ORIGINAL_ADDRESS_ID ORDER BY EFFECTIVE_TO_DATE DESC) = 1, TRUE, FALSE) AS IS_CURRENT
            ,ETL_TASK_KEY
FROM ROOT3 
;

/*ROLLBACK*/
SELECT 1;