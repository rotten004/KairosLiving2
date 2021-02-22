/*CHANGE*/
INSERT OVERWRITE INTO DV.SAT_PROPERTY_LEAD_HOUSECANARY (
            TABLE_KEY
            ,PROPERTY_KEY
            ,EFFECTIVE_TO_DATE
            ,ORIGINAL_ADDRESS_ID
            ,FORMATTED_ADDRESS_ID
            ,LEAD_DATE
            ,MARKET
            ,SUBDIVISION 
            ,STREET_NUMBER 
            ,STREET_NAME  
            ,CITY 
            ,STATE 
            ,ZIP 
            ,COUNTY 
            ,URL 
            ,APN 
            ,LAT 
            ,LONG 
            ,BATHS 
            ,BEDS
            ,GLA 
            ,CONSTRUCTION_TYPE 
            ,FLOOD_ZONE
            ,PARKING_GARAGE_COUNT 
            ,NO_OF_STORIES 
            ,LOT_AREA
            ,POOL 
            ,YEAR_BUILT 
            ,HIGH_SCHOOL_SCORE 
            ,MIDDLE_SCHOOL_SCORE 
            ,ELEMENTARY_SCHOOL_SCORE 
            ,TAX_YEAR 
            ,TAX_AMOUNT 
            ,MLS
            ,LISTING_ID 
            ,DAYS_ON_MARKET 
            ,AVM 
            ,FSD 
            ,RENTAL_AVM 
            ,RENTAL_FSD 
            ,GROSS_YIELD 
            ,HOA_ASSOCIATION 
            ,HOA_FEE
            ,HOA_FREQUENCY 
            ,HOA_FEE_INCLUDES 
            ,PUBLIC_REMARKS
            ,SEPTIC 
            ,LIST_BLIND_AVM 
            ,PRIVATE_REMARKS
            ,LC_SCORE_NATIONAL 
            ,LC_SCORE_LOCAL 
            ,LC_SCORE_CONFIDENCE_SCORE 
            ,LIST_PRICE 
            ,MOST_RECENT_TAX_AMOUNT_PUBLIC 
            ,MOST_RECENT_TAX_YEAR_PUBLIC
            ,PRIOR_TAX_YEAR_PUBLIC 
            ,PRIOR_TAX_AMOUNT_PUBLIC 
            ,PRIOR_TAX_YEAR_2_PUBLIC 
            ,PRIOR_TAX_YEAR_2_AMOUNT_PUBLIC 
            ,IS_DISTRESSED
            ,DISTRESSED_KEYWORDS 
            ,SENIOR_COMMUNITY 
            ,TOTAL_LIEN 
            ,LAST_SALE_AMOUNT 
            ,OWNER 
            ,LAST_SALE_DATE 
            ,PROJECTED_ANNUAL_TAX 
            ,HOA_ASSOCIATION_2 
            ,HOA_FEE_2 
            ,HOA_FREQUENCY_2 
            ,HOA_FEE_INCLUDES_2 
            ,MLS_STATE 
            ,EVENT_TYPE 
            ,SOURCE_NAME
            ,SOURCE_TYPE
            ,ETL_INSERTED_DATE
            ,ETL_INSERTED_BY
            ,IS_CURRENT
            ,ETL_TASK_KEY
            ,HASH_DIFF_KEY
)
WITH ROOT AS (
    SELECT SHA1(CONCAT(ORIGINAL_ADDRESS_ID,'|',ETL_INSERTED_DATE::STRING))     AS TABLE_KEY
            ,SHA1(FORMATTED_ADDRESS_ID)                                        AS PROPERTY_KEY
            ,IFF(ROW_NUMBER() OVER(PARTITION BY ORIGINAL_ADDRESS_ID ORDER BY ETL_INSERTED_DATE DESC) = 1, '9999-12-31'::TIMESTAMP_NTZ(9), EFFECTIVE_TO_DATE) AS EFFECTIVE_TO_DATE
            ,ORIGINAL_ADDRESS_ID
            ,FORMATTED_ADDRESS_ID
            ,LEAD_DATE
            ,MARKET
            ,SUBDIVISION 
            ,STREET_NUMBER 
            ,STREET_NAME  
            ,CITY 
            ,STATE 
            ,ZIP 
            ,COUNTY 
            ,URL 
            ,APN 
            ,LAT 
            ,LONG 
            ,BATHS 
            ,BEDS
            ,GLA 
            ,CONSTRUCTION_TYPE 
            ,FLOOD_ZONE
            ,PARKING_GARAGE_COUNT 
            ,NO_OF_STORIES 
            ,LOT_AREA
            ,POOL 
            ,YEAR_BUILT 
            ,HIGH_SCHOOL_SCORE 
            ,MIDDLE_SCHOOL_SCORE 
            ,ELEMENTARY_SCHOOL_SCORE 
            ,TAX_YEAR 
            ,TAX_AMOUNT 
            ,MLS
            ,LISTING_ID 
            ,DAYS_ON_MARKET 
            ,AVM 
            ,FSD 
            ,RENTAL_AVM 
            ,RENTAL_FSD 
            ,GROSS_YIELD 
            ,HOA_ASSOCIATION 
            ,HOA_FEE
            ,HOA_FREQUENCY 
            ,HOA_FEE_INCLUDES 
            ,REPLACE(NULLIF(TRIM(PUBLIC_REMARKS),''),'\\','\\\\')   AS PUBLIC_REMARKS
            ,SEPTIC 
            ,LIST_BLIND_AVM 
            ,REPLACE(NULLIF(TRIM(PRIVATE_REMARKS),''),'\\','\\\\')  AS PRIVATE_REMARKS
            ,LC_SCORE_NATIONAL 
            ,LC_SCORE_LOCAL 
            ,LC_SCORE_CONFIDENCE_SCORE 
            ,LIST_PRICE 
            ,MOST_RECENT_TAX_AMOUNT_PUBLIC 
            ,MOST_RECENT_TAX_YEAR_PUBLIC
            ,PRIOR_TAX_YEAR_PUBLIC 
            ,PRIOR_TAX_AMOUNT_PUBLIC 
            ,PRIOR_TAX_YEAR_2_PUBLIC 
            ,PRIOR_TAX_YEAR_2_AMOUNT_PUBLIC 
            ,IS_DISTRESSED
            ,DISTRESSED_KEYWORDS 
            ,SENIOR_COMMUNITY 
            ,TOTAL_LIEN 
            ,LAST_SALE_AMOUNT 
            ,OWNER 
            ,LAST_SALE_DATE 
            ,PROJECTED_ANNUAL_TAX 
            ,HOA_ASSOCIATION_2 
            ,HOA_FEE_2 
            ,HOA_FREQUENCY_2 
            ,HOA_FEE_INCLUDES_2 
            ,MLS_STATE 
            ,EVENT_TYPE 
            ,'HOUSE CANARY LEAD FEED'                  AS SOURCE_NAME
            ,'UNKNOWN'                                 AS SOURCE_TYPE
            ,ETL_INSERTED_DATE
            ,ETL_INSERTED_BY
            ,IFF(ROW_NUMBER() OVER(PARTITION BY ORIGINAL_ADDRESS_ID ORDER BY ETL_INSERTED_DATE DESC) = 1, TRUE, FALSE) AS IS_CURRENT
            ,ETL_TASK_KEY
    FROM DV.SAT_PROPERTY_LEAD_HOUSECANARY_BKP
)
--SELECT table_key, count(*) FROM ROOT GROUP BY table_key HAVING COUNT(*) > 1;
--SELECT property_key, original_address_id, etl_inserted_date, count(*) FROM ROOT GROUP BY property_key, original_address_id, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT original_address_id, etl_inserted_date, count(*) FROM ROOT GROUP BY original_address_id, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT property_key, original_address_id, count(*) FROM ROOT WHERE is_current = TRUE GROUP BY property_key, original_address_id HAVING COUNT(*) > 1;
--SELECT original_address_id, count(*) FROM ROOT GROUP BY original_address_id HAVING MAX(is_current) = FALSE;
--SELECT original_address_id, count(*) FROM ROOT WHERE is_current = TRUE GROUP BY original_address_id HAVING COUNT(*) > 1;
SELECT *
            ,SHA1(UPPER(CONCAT(
                NVL(TRIM(FORMATTED_ADDRESS_ID::STRING),'UNKNOWN'),'|',
                NVL(TRIM(LEAD_DATE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(MARKET::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SUBDIVISION::STRING),'UNKNOWN'),'|',
                NVL(TRIM(STREET_NUMBER::STRING),'UNKNOWN'),'|',
                NVL(TRIM(STREET_NAME::STRING),'UNKNOWN'),'|',
                NVL(TRIM(CITY::STRING),'UNKNOWN'),'|',
                NVL(TRIM(STATE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(ZIP::STRING),'UNKNOWN'),'|',
                NVL(TRIM(COUNTY::STRING),'UNKNOWN'),'|',
                NVL(TRIM(APN::STRING),'UNKNOWN'),'|',
                NVL(TRIM(LAT::STRING),'UNKNOWN'),'|',
                NVL(TRIM(LONG::STRING),'UNKNOWN'),'|',
                NVL(TRIM(URL::STRING),'UNKNOWN'),'|',
                NVL(TRIM(BATHS::STRING),'UNKNOWN'),'|',
                NVL(TRIM(BEDS::STRING),'UNKNOWN'),'|',
                NVL(TRIM(GLA::STRING),'UNKNOWN'),'|',
                NVL(TRIM(CONSTRUCTION_TYPE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(FLOOD_ZONE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(PARKING_GARAGE_COUNT::STRING),'UNKNOWN'),'|',
                NVL(TRIM(NO_OF_STORIES::STRING),'UNKNOWN'),'|',
                NVL(TRIM(LOT_AREA::STRING),'UNKNOWN'),'|',
                NVL(TRIM(POOL::STRING),'UNKNOWN'),'|',
                NVL(TRIM(YEAR_BUILT::STRING),'UNKNOWN'),'|',
                NVL(TRIM(HIGH_SCHOOL_SCORE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(MIDDLE_SCHOOL_SCORE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(ELEMENTARY_SCHOOL_SCORE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(TAX_YEAR::STRING),'UNKNOWN'),'|',
                NVL(TRIM(TAX_AMOUNT::STRING),'UNKNOWN'),'|',
                NVL(TRIM(MLS::STRING),'UNKNOWN'),'|',
                NVL(TRIM(LISTING_ID::STRING),'UNKNOWN'),'|',
                NVL(TRIM(LIST_PRICE::STRING),'UNKNOWN'), '|',
                NVL(TRIM(DAYS_ON_MARKET::STRING),'UNKNOWN'), '|',
                NVL(TRIM(AVM::STRING),'UNKNOWN'),'|',
                NVL(TRIM(FSD::STRING),'UNKNOWN'), '|',
                NVL(TRIM(RENTAL_AVM::STRING),'UNKNOWN'),'|',
                NVL(TRIM(RENTAL_FSD::STRING),'UNKNOWN'),'|',
                NVL(TRIM(HOA_ASSOCIATION::STRING),'UNKNOWN'),'|',
                NVL(TRIM(HOA_FEE::STRING),'UNKNOWN'), '|',
                NVL(TRIM(HOA_FREQUENCY::STRING),'UNKNOWN'), '|',
                NVL(TRIM(PUBLIC_REMARKS::STRING),'UNKNOWN'), '|',
                NVL(TRIM(SEPTIC::STRING),'UNKNOWN'),'|',
                NVL(TRIM(LIST_BLIND_AVM::STRING),'UNKNOWN'), '|',
                NVL(TRIM(PRIVATE_REMARKS::STRING),'UNKNOWN'), '|',
                NVL(TRIM(LC_SCORE_NATIONAL::STRING),'UNKNOWN'),'|',
                NVL(TRIM(LC_SCORE_LOCAL::STRING),'UNKNOWN'),'|',
                NVL(TRIM(LC_SCORE_CONFIDENCE_SCORE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(MOST_RECENT_TAX_YEAR_PUBLIC::STRING),'UNKNOWN'),'|',
                NVL(TRIM(MOST_RECENT_TAX_AMOUNT_PUBLIC::STRING),'UNKNOWN'),'|',
                NVL(TRIM(PRIOR_TAX_YEAR_PUBLIC::STRING),'UNKNOWN'),'|',
                NVL(TRIM(PRIOR_TAX_AMOUNT_PUBLIC::STRING),'UNKNOWN'),'|',
                NVL(TRIM(PRIOR_TAX_YEAR_2_PUBLIC::STRING),'UNKNOWN'),'|',
                NVL(TRIM(PRIOR_TAX_YEAR_2_AMOUNT_PUBLIC::STRING),'UNKNOWN'),'|',
                NVL(TRIM(IS_DISTRESSED::STRING),'UNKNOWN'),'|',
                NVL(TRIM(DISTRESSED_KEYWORDS::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SENIOR_COMMUNITY::STRING),'UNKNOWN'),'|',
                NVL(TRIM(TOTAL_LIEN::STRING),'UNKNOWN'),'|',
                NVL(TRIM(LAST_SALE_AMOUNT::STRING),'UNKNOWN'),'|',
                NVL(TRIM(OWNER::STRING),'UNKNOWN'),'|',
                NVL(TRIM(LAST_SALE_DATE::STRING),'UNKNOWN'), '|',
                NVL(TRIM(PROJECTED_ANNUAL_TAX::STRING),'UNKNOWN'), '|',
                NVL(TRIM(HOA_ASSOCIATION_2::STRING),'UNKNOWN'), '|',
                NVL(TRIM(HOA_FEE_2::STRING),'UNKNOWN'),'|',
                NVL(TRIM(HOA_FREQUENCY_2::STRING),'UNKNOWN'),'|',
                NVL(TRIM(HOA_FEE_INCLUDES_2::STRING),'UNKNOWN'),'|',
                NVL(TRIM(MLS_STATE::STRING),'UNKNOWN'),'|',
                NVL(TRIM(SOURCE_NAME::STRING),'UNKNOWN'), '|',
                NVL(TRIM(SOURCE_TYPE::STRING),'UNKNOWN')
                                                                    ))) AS HASH_DIFF_KEY
FROM ROOT
;

/*ROLLBACK*/
SELECT 1;