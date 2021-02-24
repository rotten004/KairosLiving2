/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ONE_OFF_DEAL_UPLOAD__INSERT 
AS 
WITH CTE AS (
    SELECT UNIQUE_ID 
            ,PARSE_JSON($3) AS VAL
    FROM STAGE.ONE_OFF_DEAL_UPLOAD_JSON 
)
SELECT NULLIF(TRIM(VAL:address::STRING),'')                                                                         AS ADDRESS
        ,NULLIF(TRIM(VAL:city::STRING),'')                                                                          AS CITY
        ,NULLIF(TRIM(VAL:state_code::STRING),'')                                                                    AS STATE_CODE
        ,UTILITY.FN_VALIDATE_ZIP_CODE(NULLIF(TRIM(VAL:zip::STRING),''))                                             AS ZIP
        ,NULLIF(TRIM(VAL:agent_company::STRING),'')                                                                 AS AGENT_COMPANY
        ,NULLIF(TRIM(VAL:agent_email::STRING),'')                                                                   AS AGENT_EMAIL
        ,NULLIF(TRIM(VAL:agent_name::STRING),'')                                                                    AS AGENT_NAME
        ,NULLIF(TRIM(VAL:agent_phone::STRING),'')                                                                   AS AGENT_PHONE
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(VAL:bathrooms::STRING),''),4,1),0)                                            AS BATHROOMS
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(VAL:bedrooms::STRING),''),38,0),0)                                            AS BEDROOMS
        ,NULLIF(TRIM(VAL:community_name::STRING),'')                                                                AS COMMUNITY_NAME 
        ,NULLIF(TRIM(VAL:deal_source::STRING),'')                                                                   AS DEAL_SOURCE
        ,NULLIF(TRIM(VAL:deal_type::STRING),'')                                                                     AS DEAL_TYPE
        ,NULLIF(TRIM(VAL:external_id::STRING),'')                                                                   AS EXTERNAL_ID
        ,NULLIF(TRIM(VAL:floorplan_model::STRING),'')                                                               AS FLOORPLAN_MODEL
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_patio::STRING),''))                                               AS HAS_BACKYARD_PATIO
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_basement_finished::STRING),''))                                   AS HAS_BASEMENT_FINISHED
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_basement_unfinished::STRING),''))                                 AS HAS_BASEMENT_UNFINISHED
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_carpet::STRING),''))                                              AS HAS_CARPET
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_ceilingfan::STRING),''))                                          AS HAS_CEILING_FANS 
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_fencedyard::STRING),''))                                          AS HAS_FENCED_IN_YARD
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_fireplace::STRING),''))                                           AS HAS_FIREPLACE 
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_disposal::STRING),''))                                            AS HAS_GARBAGE_DISPOSAL
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_granite::STRING),''))                                             AS HAS_GRANITE_COUNTERTOPS        
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_hardwood::STRING),''))                                            AS HAS_HARDWOOD_FLOORS
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_highceilings::STRING),''))                                        AS HAS_HIGH_CEILINGS           
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_largebackyard::STRING),''))                                       AS HAS_LARGE_BACKYARD
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_mastersuite::STRING),''))                                         AS HAS_MASTER_SUITE 
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_openfloorplan::STRING),''))                                       AS HAS_OPEN_LAYOUT_FLOORPLAN 
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_screenedporch::STRING),''))                                       AS HAS_SCREENED_IN_PORCH
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_screenedporch::STRING),''))                                       AS HAS_STAINLESS_STEEL_APPLIANCES 
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_stormshelter::STRING),''))                                        AS HAS_STORM_SHELTER 
        ,UTILITY.FN_YESNO_TF(NULLIF(TRIM(VAL:amen_walkinclosets::STRING),''))                                       AS HAS_WALK_IN_CLOSETS 
        ,NULLIF(TO_NUMBER(REPLACE(TRIM(NULLIF(TRIM(VAL:hoa_fee::STRING),''), ' $'), ',', ''),38,0),0)               AS HOA_FEE
        ,NULLIF(TRIM(VAL:hoa_frequency::STRING),'')                                                                 AS HOA_FREQUENCY
        ,TO_DATE(NULLIF(TRIM(VAL:homewarranty_expiration::STRING),''))                                              AS HOME_WARRANTY_EXPIRATION_DATE
        ,NULLIF(TRIM(VAL:homewarranty_type::STRING),'')                                                             AS HOME_WARRANTY_TYPE
        ,NULLIF(TRIM(VAL:ibuyer_comment::STRING),'')                                                                AS IBUYER_COMMENT
        ,TO_DATE(NULLIF(TRIM(VAL:lease_end_date::STRING),''))                                                       AS LEASE_END_DATE
        ,NULLIF(TO_NUMBER(REPLACE(TRIM(NULLIF(TRIM(VAL:list_price::STRING),''), ' $'), ',', ''),38,0),0)            AS LIST_PRICE
        ,NULLIF(TRIM(VAL:lot_number::STRING),'')                                                                    AS LOT_NUMBER
        ,NULLIF(TRIM(VAL:msa::STRING),'')                                                                           AS MSA
        ,NULLIF(TRIM(VAL:occupancy_v_o::STRING),'')                                                                 AS OCCUPANCY_V_O
        ,NULLIF(TRIM(VAL:offer::STRING),'')                                                                         AS OFFER
        ,NULLIF(TRIM(VAL:pin::STRING),'')                                                                           AS PIN
        ,NULLIF(TRIM(VAL:portfolio_tag::STRING),'')                                                                 AS PORTFOLIO_TAG
        ,NULLIF(TRIM(VAL:property_type::STRING),'')                                                                 AS PROPERTY_TYPE
        ,NULLIF(TRIM(VAL:reject_reason::STRING),'')                                                                 AS REJECT_REASON
        ,NULLIF(TO_NUMBER(REPLACE(TRIM(NULLIF(TRIM(VAL:rent_monthly_in_place::STRING),''), ' $'), ',', ''),38,0),0) AS RENT_MONTHLY_IN_PLACE
        ,NULLIF(TRIM(VAL:result::STRING),'')                                                                        AS RESULT
        ,NULLIF(TRIM(VAL:source_type::STRING),'')                                                                   AS SOURCE_TYPE
        ,TO_NUMBER(REPLACE(NULLIF(TRIM(VAL:square_footage::STRING),''),',',''),38,0)                                AS SQUARE_FOOTAGE
        ,TO_NUMBER(NULLIF(TRIM(VAL:year_built::STRING),''),38,0)                                                    AS YEAR_BUILT
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                                        AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                             AS ETL_INSERTED_BY
        ,TRUE                                                                                                       AS IS_CURRENT 
FROM CTE 
WHERE ADDRESS IS NOT NULL AND CITY IS NOT NULL AND STATE_CODE IS NOT NULL AND ZIP IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY ADDRESS, CITY, STATE_CODE, ZIP ORDER BY UNIQUE_ID DESC) = 1
;

/*ROLLBACK*/
SELECT 1;