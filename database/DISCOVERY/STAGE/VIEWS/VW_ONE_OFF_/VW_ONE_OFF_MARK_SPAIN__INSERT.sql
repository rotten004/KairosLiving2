/*CHANGE*/
create or replace table stage.one_off_mark_spain_json (
source varchar, imported_at timestamp_ntz(9), data variant, unique_id number(38,0) autoincrement)
;
CREATE OR REPLACE VIEW STAGE.VW_ONE_OFF_MARK_SPAIN__INSERT 
AS
WITH CTE AS (
    SELECT UNIQUE_ID
            ,PARSE_JSON($3) AS VAL 
    FROM STAGE.ONE_OFF_MARK_SPAIN_JSON
)
SELECT NULLIF(TRIM(VAL:address_1::STRING),'')                                                           AS ADDRESS_1
        ,NULLIF(TRIM(VAL:address_2::STRING),'')                                                         AS ADDRESS_2
        ,NULLIF(TRIM(VAL:city::STRING),'')                                                              AS CITY
        ,NULLIF(TRIM(VAL:state_code::STRING),'')                                                        AS STATE_CODE
        ,NULLIF(TRIM(VAL:zip::STRING),'')                                                               AS ZIP
        ,NULLIF(TRIM(VAL:agent_email::STRING),'')                                                       AS AGENT_EMAIL
        ,NULLIF(TRIM(VAL:agent_name::STRING),'')                                                        AS AGENT_NAME
        ,NULLIF(TRIM(VAL:agent_phone::STRING),'')                                                       AS AGENT_PHONE
        ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:asking_price::STRING),38,0),0)             AS ASKING_PRICE
        ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:bathrooms::STRING),4,1),0)                 AS BATHROOMS
        ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:bedrooms::STRING),38,0),0)                 AS BEDROOMS
        ,NULLIF(TRIM(VAL:buying_location::STRING),'')                                                   AS BUYING_LOCATION
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:buying_mortgage_yes_no::STRING),''))                       AS BUYING_MORTGAGE
        ,NULLIF(TRIM(VAL:comments::STRING),'')                                                          AS COMMENTS
        ,NULLIF(TRIM(VAL:external_id_1::STRING),'')                                                     AS EXTERNAL_ID_1
        ,NULLIF(TRIM(VAL:external_id_2::STRING),'')                                                     AS EXTERNAL_ID_2
        ,NULLIF(TRIM(VAL:external_id_3::STRING),'')                                                     AS EXTERNAL_ID_3
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:pool::STRING),''))                                         AS HAS_POOL
        ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:hoa_fee::STRING),38,0),0)                  AS HOA_FEE
        ,NULLIF(TRIM(VAL:hoa_frequency::STRING),'')                                                     AS HOA_FREQUENCY
        ,NULLIF(TRIM(VAL:home_condition::STRING),'')                                                    AS HOME_CONDITION
        ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:hvac_age::STRING),38,0),0)                 AS HVAC_AGE 
        ,TRY_TO_DATE(NULLIF(TRIM(VAL:lease_end_date::STRING),''))                                       AS LEASE_END_DATE
        ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:lot_size::STRING),38,0),0)                 AS LOT_SIZE 
        ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:net_offer::STRING),38,0),0)                AS NET_OFFER
        ,NULLIF(TRIM(VAL:occupancy_v_o::STRING),'')                                                     AS OCCUPANCY_V_O
        ,NULLIF(TRIM(VAL:pictures_link::STRING),'')                                                     AS PICTURES_LINK
        ,NULLIF(TRIM(VAL:property_type::STRING),'')                                                     AS PROPERTY_TYPE
        ,NULLIF(TRIM(VAL:reject_reason::STRING),'')                                                     AS REJECT_REASON
        ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:rent_monthly_in_place::STRING),38,0),0)    AS RENT_MONTHLY_IN_PLACE
        ,NULLIF(TRIM(VAL:result::STRING),'')                                                            AS RESULT
        ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:roof_age::STRING),38,0),0)                 AS ROOF_AGE 
        ,NULLIF(TRIM(VAL:seller_email_1::STRING),'')                                                    AS SELLER_EMAIL_1
        ,NULLIF(TRIM(VAL:seller_name_1::STRING),'')                                                     AS SELLER_NAME_1
        ,NULLIF(TRIM(VAL:seller_phone_1::STRING),'')                                                    AS SELLER_PHONE_1
        ,NULLIF(TRIM(VAL:seller_email_2::STRING),'')                                                    AS SELLER_EMAIL_2
        ,NULLIF(TRIM(VAL:seller_name_2::STRING),'')                                                     AS SELLER_NAME_2
        ,NULLIF(TRIM(VAL:seller_phone_2::STRING),'')                                                    AS SELLER_PHONE_2
        ,NULLIF(TRIM(VAL:selling_goal::STRING),'')                                                      AS SELLING_GOAL
        ,NULLIF(TRIM(VAL:seller_or_buying::STRING),'')                                                  AS SELLING_OR_BUYING
        ,NULLIF(TRIM(VAL:selling_reason::STRING),'')                                                    AS SELLING_REASON
        ,NULLIF(TRIM(VAL:sewage::STRING),'')                                                            AS SEWAGE
        ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:square_footage::STRING),38,0),0)           AS SQUARE_FOOTAGE
        ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(VAL:year_built::STRING),38,0),0)               AS YEAR_BUILT
        ,NULLIF(TRIM(VAL:future_use_1::STRING),'')                                                      AS FUTURE_USE_1
        ,NULLIF(TRIM(VAL:future_use_2::STRING),'')                                                      AS FUTURE_USE_2
        ,NULLIF(TRIM(VAL:future_use_3::STRING),'')                                                      AS FUTURE_USE_3
        ,NVL(NULLIF(TRIM(VAL:source_name::STRING),''),'MARK SPAIN')                                     AS SOURCE_NAME
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                            AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                 AS ETL_INSERTED_BY
        ,TRUE                                                                                           AS IS_CURRENT 
FROM CTE 
WHERE ADDRESS_1 IS NOT NULL AND CITY IS NOT NULL AND STATE_CODE IS NOT NULL AND ZIP IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY UPPER(TRIM(ADDRESS_1)), UPPER(TRIM(NVL(ADDRESS_2,''))), UPPER(TRIM(CITY)), UPPER(TRIM(STATE_CODE)), UPPER(TRIM(ZIP)) ORDER BY UNIQUE_ID DESC) = 1
;
drop table if exists stage.one_off_mark_spain_json;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ONE_OFF_MARK_SPAIN__INSERT 
;