/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SRC_PROPERTY_ATTRIBUTES 
AS
WITH Z AS (
    SELECT * 
    FROM ZILLOW.ZESTIMATES 
    WHERE IS_CURRENT = TRUE 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_DATE DESC, ZPID DESC) = 1
)
, O AS (
    SELECT *
    FROM OFFMARKET_ZESTIMATE.OFFMARKET_ZESTIMATE 
    WHERE IS_CURRENT = TRUE
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ADDRESS_FULL_ID ORDER BY ETL_INSERTED_DATE DESC, ZPID DESC) = 1
)
,ZO AS (
    SELECT NVL(Z.ADDRESS_FULL, O.ADDRESS_FULL_ID) AS ADDRESS_FULL 
            ,Z.ZPID
            ,Z.COORDINATES
            ,Z.ZESTIMATE 
            ,Z.ZEST_LOWER
            ,Z.ZEST_UPPER
            ,Z.ZEST_DATE 
            ,Z.RENTAL_ZESTIMATE 
            ,Z.RENTAL_LOWER
            ,Z.RENTAL_UPPER 
            ,Z.RENTAL_DATE
            ,Z.FORECLOSURE_ZESTIMATE
            ,Z.ZILLOW_URL 
            ,O.AIRPORT_NOISE
            ,O.COLLATERAL_ANALYTICS
            ,O.CORE_LOGIC
            ,O.FEMA_ZONE
            ,O.FLOOD_FACTOR_SCORE
            ,O.LOCAL_NOISE 
            ,O.OFFMARKET_ZESTIMATE
            ,O.QUANTARIUM
            ,O.REALTOR_URL
            ,O.SCORE_TEXT
            ,O.TOTAL_SCORE
            ,O.TRAFFIC_NOISE
            ,O.TRANSIT_SCORE
            ,O.WALK_SCORE
            ,GREATEST(NVL(Z.ETL_INSERTED_DATE,'1900-01-01'::TIMESTAMP_NTZ), NVL(O.ETL_INSERTED_DATE,'1900-01-01'::TIMESTAMP_NTZ)) AS ETL_INSERTED_DATE 
    FROM Z
    FULL JOIN O ON O.ADDRESS_FULL_ID = Z.ADDRESS_FULL 
)
SELECT DISTINCT 
        SHA1(P.FORMATTED_ADDRESS_ID)                                AS PROPERTY_KEY 
        ,P.FORMATTED_ADDRESS_ID
        --Housecanary Detai
        ,HR.price_upr                                               AS RENTAL_UPPER_AMT
        ,HR.price_lwr                                               AS RENTAL_LOWER_AMT
        ,HR.price_mean                                              AS RENTAL_MEAN_AMT
        ,HR.fsd                                                     AS RENTAL_FSD
        ,HF.flood_risk                                              AS FLOOD_RISK_CODE
        ,HF.zone                                                    AS FLOOD_ZONE_CODE
        ,HF.panel_number                                            AS FLOOD_PANEL_NUMBER
        ,HC.block_group                                             AS CENSUS_BLOCK_GROUP
        ,HC.block                                                   AS CENSUS_BLOCK
        ,HC.county_name                                             AS CENSUS_COUNTY_NAME
        ,HC.fips                                                    AS CENSUS_FIPS
        ,HC.msa_name                                                AS CENSUS_MSA_NAME
        ,HC.msa                                                     AS CENSUS_MSA
        ,HC.tract                                                   AS CENSUS_TRACT
        ,HC.tribal_land                                             AS CENSUS_TRIBAL_LAND_NAME
        ,HD.property_air_conditioning                               AS AIR_CONDITIONING_TYPE
        ,CAST(HD.property_attic AS BOOLEAN)                         AS ATTIC_IND
        ,HD.property_basement                                       AS BASEMENT_TYPE
        ,HD.property_building_area_sq_ft                            AS BUILDING_SQUARE_FEET_HC	
        ,HD.property_building_condition_score                       AS BUILDING_CONDITION_SCORE
        ,HD.property_building_quality_score                         AS BUILDING_QUALITY_SCORE
        ,HD.property_construction_type                              AS CONSTRUCTION_TYPE
        ,HD.property_exterior_walls                                 AS EXTERIOR_WALLS_TYPE	
        ,CAST(HD.property_fireplace AS BOOLEAN)                     AS FIREPLACE_IND
        ,HD.property_full_bath_count                                AS BATH_FULL_COUNT_HC
        ,HD.property_garage_parking_of_cars                         AS GARAGE_CAR_COUNT
        ,HD.property_garage_type_parking                            AS GARAGE_TYPE
        ,HD.property_heating                                        AS HEATING_SYSTEM_TYPE
        ,HD.property_heating_fuel_type                              AS HEATING_FUEL_TYPE
        ,HD.property_no_of_buildings                                AS BUILDING_COUNT
        ,HD.property_no_of_stories                                  AS STORIES_COUNT
        ,HD.property_number_of_bedrooms                             AS BEDROOM_COUNT_HC
        ,HD.property_number_of_units                                AS UNIT_COUNT
        ,HD.property_partial_bath_count	                            AS BATH_PARTIAL_COUNT_HC
        ,CAST(HD.property_pool AS BOOLEAN)                          AS POOL_IND 	
        ,HD.property_property_type                                  AS PROPERTY_TYPE_CODE	
        ,HD.property_roof_cover                                     AS ROOF_COVER_TYPE
        ,HD.property_roof_type                                      AS ROOF_TYPE
        ,HD.property_site_area_acres                                AS PROPERTY_SITE_ACRES_COUNT
        ,HD.property_style                                          AS PROPERTY_STYLE_TYPE
        ,HD.property_total_bath_count                               AS BATH_TOTAL_COUNT_HC
        ,HD.property_total_number_of_rooms                          AS ROOM_COUNT
        ,HD.property_sewer                                          AS SEWER_TYPE
        ,HD.property_subdivision		                            AS SUBDIVISION_NAME
        ,HD.property_water		                                    AS WATER_DELIVERY_TYPE
        ,HD.property_year_built                                     AS YEAR_BUILT_HC
        ,HD.property_zoning                                         AS ZONING_TYPE
        ,HD.assessment_apn                                          AS ASSESSMENT_APN
        ,HD.assessment_assessment_year                              AS ASSESSMENT_YEAR_HC
        ,HD.assessment_tax_year                                     AS ASSESSMENT_TAX_YEAR_HC
        ,HD.assessment_total_assessed_value                         AS ASSESSMENT_TOTAL_VALUE_HC
        ,HD.assessment_tax_amount                                   AS ASSESSMENT_TAX_AMT_HC
        ,HV.price_lwr                                               AS PROPERTY_VALUE_LOWER_AMT
        ,HV.price_upr                                               AS PROPERTY_VALUE_UPPER_AMT
        ,HV.price_mean                                              AS PROPERTY_VALUE_MEAN_AMT
        --Housecanary LTV
        ,HL.as_of_month                                             AS LTV_AS_OF_MONTH
        ,HL.fsd                                                     AS LTV_FSD 
        ,HL.in_default                                              AS IN_DEFAULT_IND
        ,HL.last_default_date
        ,HL.ltv_lwr                                                 AS LTV_PCT_LOWER_AMT
        ,HL.ltv_mean                                                AS LTV_PCT_MEAN_AMT
        ,HL.ltv_upr                                                 AS LTV_PCT_UPPER_AMT
        ,HL.property_value_lwr                                      AS LTV_PROPERTY_VALUE_LOWER_AMT
        ,HL.property_value_mean                                     AS LTV_PROPERTY_VALUE_MEAN_AMT
        ,HL.property_value_upr                                      AS LTV_PROPERTY_VALUE_UPPER_AMT
        ,HL.total_equity_lwr                                        AS TOTAL_EQUITY_LOWER_AMT
        ,HL.total_equity_mean                                       AS TOTAL_EQUITY_MEAN_AMT
        ,HL.total_equity_upr                                        AS TOTAL_EQUITY_UPPER_AMT
        ,HL.total_lien                                              AS TOTAL_LIEN_AMT
        ,HL.total_monthly_payments                                  AS TOTAL_MONTHLY_PAYMENTS
        ,HL.total_notice_ids
        ,HL.CURRENT_LIENS_INFO 
        --Melissa
        ,ML.propertyuseinfo_yearbuilt                               AS YEAR_BUILT_ML
        ,ML.tax_yearassesed                                         AS ASSESSMENT_TAX_YEAR_ML
        ,ML.tax_assessedvaluetotal                                  AS ASSESSMENT_TOTAL_VALUE_ML
        ,ML.tax_assessedvalueimprovements                           AS ASSESSMENT_IMPROVEMENTS_VALUE
        ,ML.tax_assessedvalueland                                   AS ASSESSMENT_LAND_VALUE
        ,ML.tax_assessedimprovementsperc                            AS ASSESSMENT_IMPROVEMENTS_PCT           
        ,ML.tax_previousassesedvalue                                AS ASSESSMENT_PREVIOUS_VALUE
        ,ML.introominfo_bathcount                                   AS BATH_TOTAL_COUNT_ML
        ,ML.introominfo_bedroomscount                               AS BEDROOM_COUNT_ML
        ,ML.propertysize_areabuilding                               AS BUILDING_SQUARE_FEET_ML
        ,ML.estimatedvalue_estimatedvalue                           AS ESTIMATED_VALUE
        ,ML.estimatedvalue_estimatedminvalue                        AS ESTIMATED_VALUE_MINIMUM
        ,ML.estimatedvalue_estimatedmaxvalue                        AS ESTIMATED_VALUE_MAXIMUM
        ,ML.estimatedvalue_confidancescore                          AS ML_CONFIDENCE_SCORE
        ,ML.estimatedvalue_valuationdate                            AS ML_VALUATION_DATE
        ,ML.introominfo_bathpartialcount::DECIMAL(4, 2)             AS BATH_PARTIAL_COUNT_ML
        --Zillow & Offmarket
        ,ZO.ZPID                                                    AS ZILLOW_ID 
        ,ZO.COORDINATES                                             AS ZILLOW_COORDINATES
        ,ZO.ZESTIMATE                                               AS ZESTIMATE_AMT
        ,ZO.ZEST_LOWER                                              AS ZESTIMATE_LOWER_AMT
        ,ZO.ZEST_UPPER                                              AS ZESTIMATE_UPPER_AMT
        ,ZO.ZEST_DATE                                               AS ZESTIMATE_DATE
        ,ZO.RENTAL_ZESTIMATE                                        AS ZESTIMATE_RENTAL_AMT
        ,ZO.RENTAL_LOWER                                            AS ZESTIMATE_RENTAL_LOWER_AMT
        ,ZO.RENTAL_UPPER                                            AS ZESTIMATE_RENTAL_UPPER_AMT
        ,ZO.RENTAL_DATE                                             AS ZESTIMATE_RENTAL_DATE
        ,ZO.FORECLOSURE_ZESTIMATE                                   AS ZESTIMATE_FORECLOSURE_AMT
        ,ZO.ZILLOW_URL
        ,ZO.AIRPORT_NOISE                                           AS ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE
        ,ZO.COLLATERAL_ANALYTICS                                    AS ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS
        ,ZO.CORE_LOGIC                                              AS ZILLOW_OFFMARKET_CORE_LOGIC
        ,ZO.FEMA_ZONE                                               AS FEMA_ZONE_CODE 
        ,ZO.FLOOD_FACTOR_SCORE                                      AS ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE
        ,ZO.LOCAL_NOISE                                             AS ZILLOW_OFFMARKET_LOCAL_NOISE_CODE
        ,ZO.OFFMARKET_ZESTIMATE                                     AS ZESTIMATE_OFFMARKET_AMT
        ,ZO.QUANTARIUM                                              AS ZILLOW_OFFMARKET_QUANTARIUM
        ,ZO.REALTOR_URL
        ,ZO.SCORE_TEXT                                              AS ZILLOW_OFFMARKET_SCORE_CODE 
        ,ZO.TOTAL_SCORE                                             AS ZILLOW_OFFMARKET_TOTAL_SCORE
        ,ZO.TRAFFIC_NOISE                                           AS ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE
        ,ZO.TRANSIT_SCORE                                           AS ZILLOW_OFFMARKET_TRANSIT_SCORE
        ,ZO.WALK_SCORE                                              AS ZILLOW_OFFMARKET_WALK_SCORE
        ,NVL(HR.etl_inserted_date,'1900-01-01 00:00:00')            AS ETL_INSERTED_DATE_HR
        ,NVL(HF.etl_inserted_date,'1900-01-01 00:00:00')            AS ETL_INSERTED_DATE_HF
        ,NVL(HC.etl_inserted_date,'1900-01-01 00:00:00')            AS ETL_INSERTED_DATE_HC 
        ,NVL(HD.etl_inserted_date,'1900-01-01 00:00:00')            AS ETL_INSERTED_DATE_HD
        ,NVL(HV.etl_inserted_date,'1900-01-01 00:00:00')            AS ETL_INSERTED_DATE_HV
        ,NVL(HL.etl_inserted_date,'1900-01-01 00:00:00')            AS ETL_INSERTED_DATE_HL 
        ,NVL(ML.etl_inserted_date,'1900-01-01 00:00:00')            AS ETL_INSERTED_DATE_ML
        ,NVL(ZO.etl_inserted_date,'1900-01-01 00:00:00')            AS ETL_INSERTED_DATE_ZO 
        ,P.etl_inserted_date                                        AS ETL_INSERTED_DATE_P
        ,TRUE                                                       AS IS_CURRENT 
FROM DV_STAGE.VW_HUB_PROPERTY           AS P
LEFT JOIN                                  ZO ON ZO.address_full = P.FORMATTED_ADDRESS_ID 
LEFT JOIN HOUSECANARY.RENTAL_VALUE      AS HR ON HR.address_full = P.FORMATTED_ADDRESS_ID AND HR.is_current = TRUE  
LEFT JOIN HOUSECANARY.FLOOD             AS HF ON HF.address_full = P.FORMATTED_ADDRESS_ID AND Hf.is_current = TRUE
LEFT JOIN HOUSECANARY.CENSUS            AS HC ON HC.address_full = P.FORMATTED_ADDRESS_ID AND HC.is_current = TRUE 
LEFT JOIN HOUSECANARY.PROPERTY_DETAILS  AS HD ON HD.address_full = P.FORMATTED_ADDRESS_ID AND HD.is_current = TRUE
LEFT JOIN HOUSECANARY.VALUE             AS HV ON HV.address_full = P.FORMATTED_ADDRESS_ID AND HV.is_current = TRUE 
LEFT JOIN HOUSECANARY.LTV_DETAILS       AS HL ON HL.address_full = P.FORMATTED_ADDRESS_ID AND HL.is_current = TRUE
LEFT JOIN MELISSA.LOOKUP_PROPERTY       AS ML ON ML.formatted_address_id = P.FORMATTED_ADDRESS_ID AND ML.IS_CURRENT = TRUE AND ML.INTROOMINFO_BATHPARTIALCOUNT < 10.0
;

/*ROLLBACK*/
SELECT 1;