/*CHANGE*/
INSERT INTO HOUSECANARY.LEAD_FEED 
SELECT DISTINCT
            SHA1(CONCAT(UTILITY.FN_CONVERT_ADDRESS_ID(ID),'|',ETL_INSERTED_DATE::STRING))   AS TABLE_KEY 
            ,UTILITY.FN_CONVERT_ADDRESS_ID(ID)                                              AS ID 
            ,RECORDED_AT
            ,MARKET
            ,ADDRESS
            ,SUBDIVISION
            ,CITY
            ,COUNTY
            ,STATE
        	,ZIP
            ,APN
            ,LAT
            ,LNG
            ,URL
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
            ,LIST_PRICE
            ,DAYS_ON_MARKET
            ,AVM
            ,FSD
            ,RENTAL_AVM
            ,RENTAL_FSD
            ,GROSS_YIELD
            ,LISTING_OFFICE_NAME
            ,LISTING_AGENT_NAME
            ,LISTING_AGENT_PHONE
            ,LISTING_AGENT_EMAIL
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
            ,MOST_RECENT_TAX_YEAR_PUBLIC
            ,MOST_RECENT_TAX_AMOUNT_PUBLIC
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
            ,DIRTY_ADDRESS_FILENAME
            ,ETL_INSERTED_DATE
            ,ETL_INSERTED_BY
            ,IFF(ROW_NUMBER() OVER(PARTITION BY UTILITY.FN_CONVERT_ADDRESS_ID(ID) ORDER BY RECORDED_AT DESC) = 1, TRUE, FALSE) AS IS_CURRENT 
            ,ETL_TASK_KEY
            ,SHA1(UPPER(CONCAT(
                TRIM(NVL(RECORDED_AT::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(MARKET::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(ADDRESS::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(SUBDIVISION::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(CITY::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(COUNTY::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(STATE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(ZIP::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(APN::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LAT::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LNG::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(URL::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(BATHS::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(BEDS::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(GLA::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(CONSTRUCTION_TYPE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(FLOOD_ZONE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(PARKING_GARAGE_COUNT::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(NO_OF_STORIES::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LOT_AREA::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(POOL::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(YEAR_BUILT::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(HIGH_SCHOOL_SCORE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(MIDDLE_SCHOOL_SCORE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(ELEMENTARY_SCHOOL_SCORE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(TAX_YEAR::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(TAX_AMOUNT::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(MLS::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LISTING_ID::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LIST_PRICE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(DAYS_ON_MARKET::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(AVM::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(FSD::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(RENTAL_AVM::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(RENTAL_FSD::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(GROSS_YIELD::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LISTING_OFFICE_NAME::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LISTING_AGENT_NAME::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LISTING_AGENT_PHONE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LISTING_AGENT_EMAIL::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(HOA_ASSOCIATION::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(HOA_FEE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(HOA_FREQUENCY::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(HOA_FEE_INCLUDES::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(PUBLIC_REMARKS::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(SEPTIC::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LIST_BLIND_AVM::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(PRIVATE_REMARKS::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LC_SCORE_NATIONAL::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LC_SCORE_LOCAL::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LC_SCORE_CONFIDENCE_SCORE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(MOST_RECENT_TAX_YEAR_PUBLIC::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(MOST_RECENT_TAX_AMOUNT_PUBLIC::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(PRIOR_TAX_YEAR_PUBLIC::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(PRIOR_TAX_AMOUNT_PUBLIC::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(PRIOR_TAX_YEAR_2_PUBLIC::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(PRIOR_TAX_YEAR_2_AMOUNT_PUBLIC::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(IS_DISTRESSED::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(DISTRESSED_KEYWORDS::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(SENIOR_COMMUNITY::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(TOTAL_LIEN::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LAST_SALE_AMOUNT::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(OWNER::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(LAST_SALE_DATE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(PROJECTED_ANNUAL_TAX::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(HOA_ASSOCIATION_2::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(HOA_FEE_2::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(HOA_FREQUENCY_2::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(HOA_FEE_INCLUDES_2::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(MLS_STATE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(EVENT_TYPE::STRING, 'UNKNOWN')), '|'
                ,TRIM(NVL(DIRTY_ADDRESS_FILENAME::STRING, 'UNKNOWN'))
                            ))) AS HASH_DIFF_KEY
FROM HOUSECANARY.LEAD_FEED_BKP 
;

/*ROLLBACK*/
