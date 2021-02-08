/*CHANGE*/
INSERT INTO dv.sat_property_hc_lead_feed 
--WITH ROOT AS (
SELECT TABLE_KEY
        ,PROPERTY_KEY
        ,EFFECTIVE_TO_DATE 
        ,ORIGINAL_ADDRESS_ID 
        ,lead_date
        ,market
        ,formatted_address
        ,formatted_address_id
        ,subdivision
        ,street_number
        ,street_name
        ,city
        ,county
        ,state
        ,zip
        ,apn
        ,lat
        ,long
        ,url
        ,baths
        ,beds
        ,gla
        ,construction_type
        ,flood_zone
        ,parking_garage_count
        ,no_of_stories
        ,lot_area
        ,pool
        ,year_built
        ,high_school_score
        ,middle_school_score
        ,elementary_school_score
        ,tax_year
        ,tax_amount
        ,mls
        ,listing_id
        ,list_price
        ,days_on_market
        ,avm
        ,fsd
        ,rental_avm
        ,rental_fsd
        ,gross_yield
        ,hoa_association
        ,hoa_fee
        ,hoa_frequency
        ,hoa_fee_includes
        ,public_remarks
        ,septic
        ,list_blind_avm
        ,private_remarks
        ,lc_score_national
        ,lc_score_local
        ,lc_score_confidence_score
        ,most_recent_tax_year_public
        ,most_recent_tax_amount_public
        ,prior_tax_year_public
        ,prior_tax_amount_public
        ,prior_tax_year_2_public
        ,prior_tax_year_2_amount_public
        ,is_distressed
        ,distressed_keywords
        ,senior_community
        ,total_lien
        ,last_sale_amount
        ,owner
        ,last_sale_date
        ,projected_annual_tax
        ,hoa_association_2
        ,hoa_fee_2
        ,hoa_frequency_2
        ,hoa_fee_includes_2
        ,mls_state
        ,event_type
        ,source_name
        ,source_type
        ,SHA1(UPPER(CONCAT(
               TRIM(NVL(LEAD_DATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(MARKET::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FORMATTED_ADDRESS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FORMATTED_ADDRESS_ID::STRING,'UNKNOWN')),'|',
                TRIM(NVL(SUBDIVISION::STRING,'UNKNOWN')),'|',
                TRIM(NVL(STREET_NUMBER::STRING,'UNKNOWN')),'|',
                TRIM(NVL(STREET_NAME::STRING,'UNKNOWN')),'|',
                TRIM(NVL(CITY::STRING,'UNKNOWN')),'|',
                TRIM(NVL(STATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(ZIP::STRING,'UNKNOWN')),'|',
                TRIM(NVL(COUNTY::STRING,'UNKNOWN')),'|',
                TRIM(NVL(APN::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LAT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LONG::STRING,'UNKNOWN')),'|',
                TRIM(NVL(URL::STRING,'UNKNOWN')),'|',
                TRIM(NVL(BATHS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(BEDS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(GLA::STRING,'UNKNOWN')),'|',
                TRIM(NVL(CONSTRUCTION_TYPE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FLOOD_ZONE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PARKING_GARAGE_COUNT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(NO_OF_STORIES::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LOT_AREA::STRING,'UNKNOWN')),'|',
                TRIM(NVL(POOL::STRING,'UNKNOWN')),'|',
                TRIM(NVL(YEAR_BUILT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(HIGH_SCHOOL_SCORE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(MIDDLE_SCHOOL_SCORE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(ELEMENTARY_SCHOOL_SCORE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(TAX_YEAR::STRING,'UNKNOWN')),'|',
                TRIM(NVL(TAX_AMOUNT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(MLS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LISTING_ID::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LIST_PRICE::STRING,'UNKNOWN')), '|',
                TRIM(NVL(DAYS_ON_MARKET::STRING,'UNKNOWN')), '|',
                TRIM(NVL(AVM::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FSD::STRING,'UNKNOWN')), '|',
                TRIM(NVL(RENTAL_AVM::STRING,'UNKNOWN')),'|',
                TRIM(NVL(RENTAL_FSD::STRING,'UNKNOWN')),'|',
                TRIM(NVL(HOA_ASSOCIATION::STRING,'UNKNOWN')),'|',
                TRIM(NVL(HOA_FEE::STRING,'UNKNOWN')), '|',
                TRIM(NVL(HOA_FREQUENCY::STRING,'UNKNOWN')), '|',
                TRIM(NVL(PUBLIC_REMARKS::STRING,'UNKNOWN')), '|',
                TRIM(NVL(SEPTIC::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LIST_BLIND_AVM::STRING,'UNKNOWN')), '|',
                TRIM(NVL(PRIVATE_REMARKS::STRING,'UNKNOWN')), '|',
                TRIM(NVL(LC_SCORE_NATIONAL::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LC_SCORE_LOCAL::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LC_SCORE_CONFIDENCE_SCORE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(MOST_RECENT_TAX_YEAR_PUBLIC::STRING,'UNKNOWN')),'|',
                TRIM(NVL(MOST_RECENT_TAX_AMOUNT_PUBLIC::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PRIOR_TAX_YEAR_PUBLIC::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PRIOR_TAX_AMOUNT_PUBLIC::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PRIOR_TAX_YEAR_2_PUBLIC::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PRIOR_TAX_YEAR_2_AMOUNT_PUBLIC::STRING,'UNKNOWN')),'|',
                TRIM(NVL(IS_DISTRESSED::STRING,'UNKNOWN')),'|',
                TRIM(NVL(DISTRESSED_KEYWORDS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(SENIOR_COMMUNITY::STRING,'UNKNOWN')),'|',
                TRIM(NVL(TOTAL_LIEN::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LAST_SALE_AMOUNT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(OWNER::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LAST_SALE_DATE::STRING,'UNKNOWN')), '|',
                TRIM(NVL(PROJECTED_ANNUAL_TAX::STRING,'UNKNOWN')), '|',
                TRIM(NVL(HOA_ASSOCIATION_2::STRING,'UNKNOWN')), '|',
                TRIM(NVL(HOA_FEE_2::STRING,'UNKNOWN')),'|',
                TRIM(NVL(HOA_FREQUENCY_2::STRING,'UNKNOWN')),'|',
                TRIM(NVL(HOA_FEE_INCLUDES_2::STRING,'UNKNOWN')),'|',
                TRIM(NVL(MLS_STATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(SOURCE_NAME::STRING,'UNKNOWN')), '|',
                TRIM(NVL(SOURCE_TYPE::STRING,'UNKNOWN'))
                                                                        ))) AS HASH_DIFF_KEY
        ,etl_inserted_date
        ,etl_inserted_by
        ,IFF(EFFECTIVE_TO_DATE = '9999-12-31'::TIMESTAMP_NTZ, TRUE, FALSE)  AS is_current
        ,etl_task_key
FROM dv.sat_property_hc_lead_feed_bkp 
QUALIFY ROW_NUMBER() OVER (PARTITION BY ORIGINAL_ADDRESS_ID, effective_to_date ORDER BY etl_inserted_date DESC) = 1
--)
--SELECT TABLE_KEY, COUNT(1) AS RECS FROM ROOT GROUP BY TABLE_KEY HAVING COUNT(1) > 1
--SELECT ORIGINAL_ADDRESS_ID, EFFECTIVE_TO_DATE, COUNT(1) AS RECS FROM ROOT GROUP BY ORIGINAL_ADDRESS_ID, EFFECTIVE_TO_DATE HAVING COUNT(1) > 1
--SELECT ORIGINAL_ADDRESS_ID, COUNT(1) AS RECS FROM ROOT WHERE IS_CURRENT = TRUE GROUP BY ORIGINAL_ADDRESS_ID HAVING COUNT(1) > 1
;

/*ROLLBACK*/
