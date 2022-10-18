/*CHANGE*/
drop view if exists STAGE.VW_ONE_OFF_FACEBOOK_RETARGETING__INSERT;
CREATE OR REPLACE VIEW RAW_ONE_OFF_ETL.VW_FACEBOOK_RETARGETING AS
WITH CTE AS (
    SELECT UNIQUE_ID
            ,PARSE_JSON($3) AS VAL 
    FROM RAW_ONE_OFF_ETL.FACEBOOK_RETARGETING_JSON
)
,ROOT AS (
    SELECT NULLIF(TRIM(VAL:address_1::STRING),'')                                                           AS ADDRESS_1
            ,NULLIF(TRIM(VAL:address_2::STRING),'')                                                         AS ADDRESS_2
            ,LEFT(NULLIF(TRIM(VAL:city::STRING),''),50)                                                     AS CITY
            ,LEFT(NULLIF(TRIM(VAL:state_code::STRING),''),10)                                               AS STATE_CODE
            ,LEFT(NULLIF(TRIM(VAL:zip::STRING),''),15)                                                      AS ZIP
            ,LEFT(NULLIF(TRIM(VAL:agent_email::STRING),''),225)                                             AS AGENT_EMAIL
            ,LEFT(NULLIF(TRIM(VAL:agent_name::STRING),''),255)                                              AS AGENT_NAME
            ,LEFT(NULLIF(TRIM(VAL:agent_phone::STRING),''),25)                                              AS AGENT_PHONE
            ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:asking_price::STRING),38,0),0)             AS ASKING_PRICE
            ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:bathrooms::STRING),4,1),0)                 AS BATHROOMS
            ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:bedrooms::STRING),4,0),0)                  AS BEDROOMS
            ,NULLIF(TRIM(VAL:buying_location::STRING),'')                                                   AS BUYING_LOCATION
            ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:buying_mortgage_yes_no::STRING),''))                       AS BUYING_MORTGAGE
            ,LEFT(NULLIF(TRIM(VAL:comments::STRING),''),5000)                                               AS COMMENTS
            ,LEFT(NULLIF(TRIM(VAL:external_id_1::STRING),''),255)                                           AS EXTERNAL_ID_1
            ,LEFT(NULLIF(TRIM(VAL:external_id_2::STRING),''),255)                                           AS EXTERNAL_ID_2
            ,LEFT(NULLIF(TRIM(VAL:external_id_3::STRING),''),255)                                           AS EXTERNAL_ID_3
            ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:pool::STRING),''))                                         AS HAS_POOL
            ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:hoa_fee::STRING),38,0),0)                  AS HOA_FEE
            ,LEFT(NULLIF(TRIM(VAL:hoa_frequency::STRING),''),255)                                           AS HOA_FREQUENCY
            ,LEFT(NULLIF(TRIM(VAL:home_condition::STRING),''),255)                                          AS HOME_CONDITION
            ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:hvac_age::STRING),38,0),0)                 AS HVAC_AGE 
            ,TRY_TO_DATE(NULLIF(TRIM(VAL:lease_end_date::STRING),''))                                       AS LEASE_END_DATE
            ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:lot_size::STRING),38,0),0)                 AS LOT_SIZE 
            ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:net_offer::STRING),38,0),0)                AS NET_OFFER
            ,LEFT(NULLIF(TRIM(VAL:occupancy_v_o::STRING),''),255)                                           AS OCCUPANCY_V_O
            ,LEFT(NULLIF(TRIM(VAL:pictures_link::STRING),''),255)                                           AS PICTURES_LINK
            ,LEFT(NULLIF(TRIM(VAL:property_type::STRING),''),255)                                           AS PROPERTY_TYPE
            ,LEFT(NULLIF(TRIM(VAL:reject_reason::STRING),''),5000)                                          AS REJECT_REASON
            ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:rent_monthly_in_place::STRING),38,0),0)    AS RENT_MONTHLY_IN_PLACE
            ,LEFT(NULLIF(TRIM(VAL:result::STRING),''),255)                                                  AS RESULT
            ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:roof_age::STRING),38,0),0)                 AS ROOF_AGE 
            ,LEFT(NULLIF(TRIM(VAL:seller_email_1::STRING),''),255)                                          AS SELLER_EMAIL_1
            ,LEFT(NULLIF(TRIM(VAL:seller_name_1::STRING),''),255)                                           AS SELLER_NAME_1
            ,LEFT(NULLIF(TRIM(VAL:seller_phone_1::STRING),''),25)                                           AS SELLER_PHONE_1
            ,LEFT(NULLIF(TRIM(VAL:seller_email_2::STRING),''),255)                                          AS SELLER_EMAIL_2
            ,LEFT(NULLIF(TRIM(VAL:seller_name_2::STRING),''),255)                                           AS SELLER_NAME_2
            ,LEFT(NULLIF(TRIM(VAL:seller_phone_2::STRING),''),25)                                           AS SELLER_PHONE_2
            ,LEFT(NULLIF(TRIM(VAL:selling_goal::STRING),''),255)                                            AS SELLING_GOAL
            ,LEFT(NULLIF(TRIM(VAL:seller_or_buying::STRING),''),255)                                        AS SELLING_OR_BUYING
            ,LEFT(NULLIF(TRIM(VAL:selling_reason::STRING),''),255)                                          AS SELLING_REASON
            ,LEFT(NULLIF(TRIM(VAL:sewage::STRING),''),255)                                                  AS SEWAGE
            ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:square_footage::STRING),38,0),0)           AS SQUARE_FOOTAGE
            ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:year_built::STRING),38,0),0)               AS YEAR_BUILT
            ,LEFT(NULLIF(TRIM(VAL:future_use_1::STRING),''),255)                                            AS FUTURE_USE_1
            ,LEFT(NULLIF(TRIM(VAL:future_use_2::STRING),''),255)                                            AS FUTURE_USE_2
            ,LEFT(NULLIF(TRIM(VAL:future_use_3::STRING),''),255)                                            AS FUTURE_USE_3
            ,NVL(NULLIF(TRIM(VAL:source_name::STRING),''),'FACEBOOK RETARGETING')                           AS SOURCE_NAME
    FROM CTE 
    WHERE ADDRESS_1 IS NOT NULL AND CITY IS NOT NULL AND STATE_CODE IS NOT NULL AND ZIP IS NOT NULL 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY UPPER(TRIM(ADDRESS_1)), UPPER(TRIM(NVL(ADDRESS_2,''))), UPPER(TRIM(CITY)), UPPER(TRIM(STATE_CODE)), UPPER(TRIM(ZIP)) ORDER BY UNIQUE_ID DESC) = 1
)
SELECT UTILITY.FN_BUILD_ADDRESS_ID(ADDRESS_1, ADDRESS_2, CITY, STATE_CODE, ZIP) AS ADDRESS_FULL_ID 
        ,*
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                    AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                         AS ETL_INSERTED_BY
        ,TRUE                                                                   AS IS_CURRENT 
FROM ROOT 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_ONE_OFF_ETL.VW_FACEBOOK_RETARGETING;