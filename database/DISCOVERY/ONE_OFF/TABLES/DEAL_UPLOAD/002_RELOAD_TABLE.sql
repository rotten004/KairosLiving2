/*CHANGE*/
INSERT INTO ONE_OFF.DEAL_UPLOAD 
SELECT * 
FROM ONE_OFF.DEAL_UPLOAD_BKP 
;

update one_off.deal_upload 
set hash_diff_key = SHA1(UPPER(CONCAT(
                  TRIM(NVL(AGENT_COMPANY::STRING, 'UNKNOWN')), '|'  
                  ,TRIM(NVL(AGENT_EMAIL::STRING, 'UNKNOWN')), '|'    
                  ,TRIM(NVL(AGENT_NAME::STRING, 'UNKNOWN')), '|'      
                  ,TRIM(NVL(AGENT_PHONE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(BATHROOMS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(BEDROOMS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(COMMUNITY_NAME::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(DEAL_SOURCE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(DEAL_TYPE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(EXTERNAL_ID::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(FLOORPLAN_MODEL::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_BACKYARD_PATIO::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_BASEMENT_FINISHED::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_BASEMENT_UNFINISHED::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_CARPET::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_CEILING_FANS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_FENCED_IN_YARD::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_FIREPLACE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_GARBAGE_DISPOSAL::STRING, 'UNKNOWN')), '|'              
                  ,TRIM(NVL(HAS_GRANITE_COUNTERTOPS::STRING, 'UNKNOWN')), '|'              
                  ,TRIM(NVL(HAS_HARDWOOD_FLOORS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_HIGH_CEILINGS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_LARGE_BACKYARD::STRING, 'UNKNOWN')), '|'              
                  ,TRIM(NVL(HAS_MASTER_SUITE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_OPEN_LAYOUT_FLOORPLAN::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_SCREENED_IN_PORCH::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_STAINLESS_STEEL_APPLIANCES::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_STORM_SHELTER::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_WALK_IN_CLOSETS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HOA_FEE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HOA_FREQUENCY::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HOME_WARRANTY_EXPIRATION_DATE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HOME_WARRANTY_TYPE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(IBUYER_COMMENT::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(LEASE_END_DATE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(LIST_PRICE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(LOT_NUMBER::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(MSA::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(OCCUPANCY_V_O::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(OFFER::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(PIN::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(PORTFOLIO_TAG::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(PROPERTY_TYPE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(REJECT_REASON::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(RENT_MONTHLY_IN_PLACE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(RESULT::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(SOURCE_TYPE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(SQUARE_FOOTAGE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(YEAR_BUILT::STRING, 'UNKNOWN')))))
                                                                ;

/*ROLLBACK*/
SELECT 1;
/*
INSERT INTO ONE_OFF.DEAL_UPLOAD
WITH ROOT AS (
    SELECT SHA1(CONCAT(UTILITY.FN_BUILD_ADDRESS_ID(ADDRESS, NULL, CITY, STATE_CODE, ZIP),'|',ETL_INSERTED_DATE::STRING))    AS TABLE_KEY
            ,UTILITY.FN_BUILD_ADDRESS_ID(ADDRESS, NULL, CITY, STATE_CODE, ZIP)                                              AS ADDRESS_FULL_ID 
            ,ADDRESS
            ,CITY
            ,STATE_CODE
            ,ZIP
            ,NULLIF(TRIM(AGENT_COMPANY),'')             AS AGENT_COMPANY
            ,NULLIF(TRIM(AGENT_EMAIL),'')               AS AGENT_EMAIL
            ,NULLIF(TRIM(AGENT_NAME),'')                AS AGENT_NAME
            ,NULLIF(TRIM(AGENT_PHONE),'')               AS AGENT_PHONE
            ,NULLIF(TO_NUMBER(BATHROOMS,4,1),0)         AS BATHROOMS
            ,NULLIF(TO_NUMBER(BEDROOMS,38,0),0)         AS BEDROOMS
            ,NULL                                       AS COMMUNITY_NAME 
            ,NULLIF(TRIM(DEAL_SOURCE),'')               AS DEAL_SOURCE
            ,NULLIF(TRIM(DEAL_TYPE),'')                 AS DEAL_TYPE
            ,NULLIF(TRIM(EXTERNAL_ID),'')               AS EXTERNAL_ID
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
            ,NULLIF(TO_NUMBER(REPLACE(TRIM(NULLIF(TRIM(HOA_FEE::STRING),''), ' $'), ',', ''),38,0),0)       AS HOA_FEE
            ,NULLIF(TRIM(HOA_FREQUENCY),'')                                                                 AS HOA_FREQUENCY
            ,NULL AS HOME_WARRANTY_EXPIRATION_DATE
            ,NULL AS HOME_WARRANTY_TYPE
            ,NULLIF(TRIM(IBUYER_COMMENT),'')                                                                AS IBUYER_COMMENT
            ,LEAS_END_DATE                                                                                  AS LEASE_END_DATE 
            ,NULLIF(TO_NUMBER(REPLACE(TRIM(NULLIF(TRIM(LIST_PRICE::STRING),''), ' $'), ',', ''),38,0),0)    AS LIST_PRICE
            ,NULL AS LOT_NUMBER
            ,NULLIF(TRIM(MSA),'')                                                                           AS MSA
            ,NULLIF(TRIM(OCCUPANCY_V_O),'')                                                                 AS OCCUPANCY_V_O
            ,NULLIF(TRIM(OFFER),'')                                                                         AS OFFER
            ,NULLIF(TRIM(PIN),'')                                                                           AS PIN
            ,NULLIF(TRIM(PORTFOLIO_TAG),'')                                                                 AS PORTFOLIO_TAG
            ,NULLIF(TRIM(PROPERTY_TYPE),'')                                                                 AS PROPERTY_TYPE
            ,NULLIF(TRIM(REJECT_REASON),'')                                                                         AS REJECT_REASON
            ,NULLIF(TO_NUMBER(REPLACE(TRIM(NULLIF(TRIM(RENT_MONTHLY_IN_PLACE::STRING),''), ' $'), ',', ''),38,0),0) AS RENT_MONTHLY_IN_PLACE            
            ,NULLIF(TRIM(RESULT),'')                                                                                AS RESULT
            ,NULLIF(TRIM(SOURCE_TYPE),'')                                                                   AS SOURCE_TYPE
            ,NULLIF(SQUARE_FOOTAGE,0)                                                                       AS SQUARE_FOOTAGE
            ,NULLIF(YEAR_BUILT,0)                                                                           AS YEAR_BUILT
            ,ETL_INSERTED_DATE
            ,ETL_INSERTED_BY
            ,IS_CURRENT 
            ,ETL_TASK_KEY 
    FROM ONE_OFF.DEAL_UPLOAD_BKP 
)
SELECT *
        ,SHA1(UPPER(CONCAT(
                  TRIM(NVL(AGENT_COMPANY::STRING, 'UNKNOWN')), '|'  
                  ,TRIM(NVL(AGENT_EMAIL::STRING, 'UNKNOWN')), '|'    
                  ,TRIM(NVL(AGENT_NAME::STRING, 'UNKNOWN')), '|'      
                  ,TRIM(NVL(AGENT_PHONE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(BATHROOMS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(BEDROOMS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(COMMUNITY_NAME::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(DEAL_SOURCE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(DEAL_TYPE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(EXTERNAL_ID::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(FLOORPLAN_MODEL::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_BACKYARD_PATIO::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_BASEMENT_FINISHED::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_BASEMENT_UNFINISHED::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_CARPET::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_CEILING_FANS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_FENCED_IN_YARD::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_FIREPLACE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_GARBAGE_DISPOSAL::STRING, 'UNKNOWN')), '|'              
                  ,TRIM(NVL(HAS_GRANITE_COUNTERTOPS::STRING, 'UNKNOWN')), '|'              
                  ,TRIM(NVL(HAS_HARDWOOD_FLOORS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_HIGH_CEILINGS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_LARGE_BACKYARD::STRING, 'UNKNOWN')), '|'              
                  ,TRIM(NVL(HAS_MASTER_SUITE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_OPEN_LAYOUT_FLOORPLAN::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_SCREENED_IN_PORCH::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_STAINLESS_STEEL_APPLIANCES::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_STORM_SHELTER::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HAS_WALK_IN_CLOSETS::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HOA_FEE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HOA_FREQUENCY::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HOME_WARRANTY_EXPIRATION_DATE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(HOME_WARRANTY_TYPE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(IBUYER_COMMENT::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(LEASE_END_DATE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(LIST_PRICE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(LOT_NUMBER::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(MSA::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(OCCUPANCY_V_O::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(OFFER::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(PIN::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(PORTFOLIO_TAG::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(PROPERTY_TYPE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(REJECT_REASON::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(RENT_MONTHLY_IN_PLACE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(RESULT::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(SOURCE_TYPE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(SQUARE_FOOTAGE::STRING, 'UNKNOWN')), '|'
                  ,TRIM(NVL(YEAR_BUILT::STRING, 'UNKNOWN'))
                                                                ))) AS HASH_DIFF_KEY
FROM ROOT
--SELECT * FROM ROOT
--SELECT ADDRESS_FULL, ETL_INSERTED_DATE, COUNT(1) FROM ROOT GROUP BY ADDRESS_FULL, ETL_INSERTED_DATE HAVING COUNT(1) > 1
--SELECT ADDRESS_FULL, COUNT(1) FROM ROOT WHERE IS_CURRENT = TRUE GROUP BY ADDRESS_FULL HAVING COUNT(1) > 1
--SELECT COUNT(1) FROM ONE_OFF.DEAL_UPLOAD WHERE IS_CURRENT = TRUE
;
*/