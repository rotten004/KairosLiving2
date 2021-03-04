/*CHANGE*/
INSERT INTO DV.SAT_PROPERTY_LEAD_DEAL_UPLOAD 
SELECT * FROM DV.SAT_PROPERTY_LEAD_DEAL_UPLOAD_BKP 
;

update dv.sat_property_lead_deal_upload 
set hash_diff_key =          SHA1(UPPER(CONCAT(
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
                                                                    )));


/*ROLLBACK*/
SELECT 1;