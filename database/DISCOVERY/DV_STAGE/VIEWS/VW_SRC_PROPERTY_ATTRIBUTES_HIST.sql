/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SRC_PROPERTY_ATTRIBUTES_HIST AS
WITH ASSUMES AS (
    SELECT DISTINCT 
        assumption                                          AS catg
        ,use_type                                           AS utyp
        ,assumption_value                                   AS rval
        ,trim(assumption_value, '%')                        AS pval
        ,replace(ltrim(assumption_value, '$'), ',', '')     AS dval
    FROM admin.global_assumptions 
    WHERE is_current = true
)
,ZI AS (
    SELECT ADDRESS_FULL                                                                                                 AS FORMATTED_ADDRESS_ID 
            ,ZPID                                                                                                       AS ZILLOW_ID 
            ,COORDINATES                                                                                                AS ZILLOW_COORDINATES
            ,ZESTIMATE                                                                                                  AS ZESTIMATE_AMT
            ,ZEST_LOWER                                                                                                 AS ZESTIMATE_LOWER_AMT
            ,ZEST_UPPER                                                                                                 AS ZESTIMATE_UPPER_AMT
            ,ZEST_DATE                                                                                                  AS ZESTIMATE_DATE
            ,RENTAL_ZESTIMATE                                                                                           AS ZESTIMATE_RENTAL_AMT
            ,RENTAL_LOWER                                                                                               AS ZESTIMATE_RENTAL_LOWER_AMT
            ,RENTAL_UPPER                                                                                               AS ZESTIMATE_RENTAL_UPPER_AMT
            ,RENTAL_DATE                                                                                                AS ZESTIMATE_RENTAL_DATE
            ,FORECLOSURE_ZESTIMATE                                                                                      AS ZESTIMATE_FORECLOSURE_AMT
            ,ZILLOW_URL 
            ,DATE_TRUNC(hour,ETL_INSERTED_DATE)                                                                         AS ETL_INSERTED_HOUR
            ,LAG(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR)      AS LAG_DATE 
            ,LEAD(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR)     AS LEAD_DATE 
            ,IFF(LAG_DATE = ETL_INSERTED_HOUR, '2000-01-01 00:00:00.000', ETL_INSERTED_HOUR)                            AS EFFECTIVE_FROM_DATE 
            ,IFF(LEAD_DATE = ETL_INSERTED_HOUR, '9999-12-31 23:59:59.999', TIMEADD(ms, -1, LEAD_DATE))                  AS EFFECTIVE_TO_DATE
    FROM ZILLOW.ZESTIMATES 
) 
,ZO AS (
    SELECT ADDRESS_FULL_ID                                                                                              AS FORMATTED_ADDRESS_ID 
            ,AIRPORT_NOISE                                                                                              AS ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE
            ,COLLATERAL_ANALYTICS                                                                                       AS ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS
            ,CORE_LOGIC                                                                                                 AS ZILLOW_OFFMARKET_CORE_LOGIC
            ,FEMA_ZONE                                                                                                  AS FEMA_ZONE_CODE 
            ,FLOOD_FACTOR_SCORE                                                                                         AS ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE
            ,LOCAL_NOISE                                                                                                AS ZILLOW_OFFMARKET_LOCAL_NOISE_CODE
            ,OFFMARKET_ZESTIMATE                                                                                        AS ZESTIMATE_OFFMARKET_AMT
            ,QUANTARIUM                                                                                                 AS ZILLOW_OFFMARKET_QUANTARIUM
            ,REALTOR_URL
            ,SCORE_TEXT                                                                                                 AS ZILLOW_OFFMARKET_SCORE_CODE 
            ,TOTAL_SCORE                                                                                                AS ZILLOW_OFFMARKET_TOTAL_SCORE
            ,TRAFFIC_NOISE                                                                                              AS ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE
            ,TRANSIT_SCORE                                                                                              AS ZILLOW_OFFMARKET_TRANSIT_SCORE
            ,WALK_SCORE                                                                                                 AS ZILLOW_OFFMARKET_WALK_SCORE
            ,DATE_TRUNC(hour,ETL_INSERTED_DATE)                                                                         AS ETL_INSERTED_HOUR
            ,LAG(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL_ID ORDER BY ETL_INSERTED_HOUR)   AS LAG_DATE 
            ,LEAD(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL_ID ORDER BY ETL_INSERTED_HOUR)  AS LEAD_DATE 
            ,IFF(LAG_DATE = ETL_INSERTED_HOUR, '2000-01-01 00:00:00', ETL_INSERTED_HOUR)                                AS EFFECTIVE_FROM_DATE 
            ,IFF(LEAD_DATE = ETL_INSERTED_HOUR, '9999-12-31 23:59:59.999', TIMEADD(ms, -1, LEAD_DATE))                  AS EFFECTIVE_TO_DATE
    FROM OFFMARKET_ZESTIMATE.OFFMARKET_ZESTIMATE 
) 
,HR AS (
    SELECT ADDRESS_FULL                                                                                             AS FORMATTED_ADDRESS_ID
            ,price_upr                                                                                              AS RENTAL_UPPER_AMT
            ,price_lwr                                                                                              AS RENTAL_LOWER_AMT
            ,price_mean                                                                                             AS RENTAL_MEAN_AMT
            ,fsd                                                                                                    AS RENTAL_FSD
            ,DATE_TRUNC(hour,ETL_INSERTED_DATE)                                                                     AS ETL_INSERTED_HOUR
            ,LAG(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR)  AS LAG_DATE 
            ,LEAD(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR) AS LEAD_DATE 
            ,IFF(LAG_DATE = ETL_INSERTED_HOUR, '2000-01-01 00:00:00.000', ETL_INSERTED_HOUR)                        AS EFFECTIVE_FROM_DATE
            ,IFF(LEAD_DATE = ETL_INSERTED_HOUR, '9999-12-31 23:59:59.999', TIMEADD(ms, -1, LEAD_DATE))              AS EFFECTIVE_TO_DATE
    FROM HOUSECANARY.RENTAL_VALUE 
) 
,HF AS (
    SELECT ADDRESS_FULL                                                                                             AS FORMATTED_ADDRESS_ID 
            ,flood_risk                                                                                             AS FLOOD_RISK_CODE
            ,zone                                                                                                   AS FLOOD_ZONE_CODE
            ,panel_number                                                                                           AS FLOOD_PANEL_NUMBER
            ,DATE_TRUNC(hour,ETL_INSERTED_DATE)                                                                     AS ETL_INSERTED_HOUR
            ,LAG(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR)  AS LAG_DATE 
            ,LEAD(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR) AS LEAD_DATE 
            ,IFF(LAG_DATE = ETL_INSERTED_HOUR, '2000-01-01 00:00:00.000', ETL_INSERTED_HOUR)                        AS EFFECTIVE_FROM_DATE
            ,IFF(LEAD_DATE = ETL_INSERTED_HOUR, '9999-12-31 23:59:59.999', TIMEADD(ms, -1, LEAD_DATE))              AS EFFECTIVE_TO_DATE
    FROM HOUSECANARY.FLOOD 
) 
,HC AS (
    SELECT ADDRESS_FULL                                                                                             AS FORMATTED_ADDRESS_ID
            ,block_group                                                                                            AS CENSUS_BLOCK_GROUP
            ,block                                                                                                  AS CENSUS_BLOCK
            ,county_name                                                                                            AS CENSUS_COUNTY_NAME
            ,fips                                                                                                   AS CENSUS_FIPS
            ,msa_name                                                                                               AS CENSUS_MSA_NAME
            ,msa                                                                                                    AS CENSUS_MSA
            ,tract                                                                                                  AS CENSUS_TRACT
            ,tribal_land                                                                                            AS CENSUS_TRIBAL_LAND_NAME
            ,DATE_TRUNC(hour,ETL_INSERTED_DATE)                                                                     AS ETL_INSERTED_HOUR
            ,LAG(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR)  AS LAG_DATE 
            ,LEAD(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR) AS LEAD_DATE 
            ,IFF(LAG_DATE = ETL_INSERTED_HOUR, '2000-01-01 00:00:00.000', ETL_INSERTED_HOUR)                        AS EFFECTIVE_FROM_DATE 
            ,IFF(LEAD_DATE = ETL_INSERTED_HOUR, '9999-12-31 23:59:59.999', TIMEADD(ms, -1, LEAD_DATE))              AS EFFECTIVE_TO_DATE
    FROM HOUSECANARY.CENSUS
) 
,HD AS (
    SELECT ADDRESS_FULL                                                                                             AS FORMATTED_ADDRESS_ID 
            ,property_air_conditioning                                                                              AS AIR_CONDITIONING_TYPE
            ,CAST(property_attic AS BOOLEAN)                                                                        AS ATTIC_IND
            ,property_basement                                                                                      AS BASEMENT_TYPE
            ,property_building_area_sq_ft                                                                           AS BUILDING_SQUARE_FEET_HC	
            ,property_building_condition_score                                                                      AS BUILDING_CONDITION_SCORE
            ,property_building_quality_score                                                                        AS BUILDING_QUALITY_SCORE
            ,property_construction_type                                                                             AS CONSTRUCTION_TYPE
            ,property_exterior_walls                                                                                AS EXTERIOR_WALLS_TYPE	
            ,CAST(property_fireplace AS BOOLEAN)                                                                    AS FIREPLACE_IND
            ,property_full_bath_count                                                                               AS BATH_FULL_COUNT_HC
            ,property_garage_parking_of_cars                                                                        AS GARAGE_CAR_COUNT
            ,property_garage_type_parking                                                                           AS GARAGE_TYPE
            ,property_heating                                                                                       AS HEATING_SYSTEM_TYPE
            ,property_heating_fuel_type                                                                             AS HEATING_FUEL_TYPE
            ,property_no_of_buildings                                                                               AS BUILDING_COUNT
            ,property_no_of_stories                                                                                 AS STORIES_COUNT
            ,property_number_of_bedrooms                                                                            AS BEDROOM_COUNT_HC
            ,property_number_of_units                                                                               AS UNIT_COUNT
            ,property_partial_bath_count                                                                            AS BATH_PARTIAL_COUNT_HC
            ,CAST(property_pool AS BOOLEAN)                                                                         AS POOL_IND 	
            ,property_property_type                                                                                 AS PROPERTY_TYPE_CODE	
            ,property_roof_cover                                                                                    AS ROOF_COVER_TYPE
            ,property_roof_type                                                                                     AS ROOF_TYPE
            ,property_site_area_acres                                                                               AS PROPERTY_SITE_ACRES_COUNT
            ,property_style                                                                                         AS PROPERTY_STYLE_TYPE
            ,property_total_bath_count                                                                              AS BATH_TOTAL_COUNT_HC
            ,property_total_number_of_rooms                                                                         AS ROOM_COUNT
            ,property_sewer                                                                                         AS SEWER_TYPE
            ,property_subdivision                                                                                   AS SUBDIVISION_NAME
            ,property_water                                                                                         AS WATER_DELIVERY_TYPE
            ,property_year_built                                                                                    AS YEAR_BUILT_HC
            ,property_zoning                                                                                        AS ZONING_TYPE
            ,assessment_apn                                                                                         AS ASSESSMENT_APN
            ,assessment_assessment_year                                                                             AS ASSESSMENT_YEAR_HC
            ,assessment_tax_year                                                                                    AS ASSESSMENT_TAX_YEAR_HC
            ,assessment_total_assessed_value                                                                        AS ASSESSMENT_TOTAL_VALUE_HC
            ,assessment_tax_amount                                                                                  AS ASSESSMENT_TAX_AMT_HC
            ,DATE_TRUNC(hour,ETL_INSERTED_DATE)                                                                     AS ETL_INSERTED_HOUR
            ,LAG(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR)  AS LAG_DATE 
            ,LEAD(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR) AS LEAD_DATE 
            ,IFF(LAG_DATE = ETL_INSERTED_HOUR, '2000-01-01 00:00:00.000', ETL_INSERTED_HOUR)                        AS EFFECTIVE_FROM_DATE 
            ,IFF(LEAD_DATE = ETL_INSERTED_HOUR, '9999-12-31 23:59:59.999', TIMEADD(ms, -1, LEAD_DATE))              AS EFFECTIVE_TO_DATE
    FROM HOUSECANARY.PROPERTY_DETAILS
) 
,HV AS (
    SELECT ADDRESS_FULL                                                                                             AS FORMATTED_ADDRESS_ID 
            ,price_lwr                                                                                              AS PROPERTY_VALUE_LOWER_AMT
            ,price_upr                                                                                              AS PROPERTY_VALUE_UPPER_AMT
            ,price_mean                                                                                             AS PROPERTY_VALUE_MEAN_AMT
            ,DATE_TRUNC(hour,ETL_INSERTED_DATE)                                                                     AS ETL_INSERTED_HOUR
            ,LAG(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR)  AS LAG_DATE 
            ,LEAD(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR) AS LEAD_DATE 
            ,IFF(LAG_DATE = ETL_INSERTED_HOUR, '2000-01-01 00:00:00.000', ETL_INSERTED_HOUR)                        AS EFFECTIVE_FROM_DATE 
            ,IFF(LEAD_DATE = ETL_INSERTED_HOUR, '9999-12-31 23:59:59.999', TIMEADD(ms, -1, LEAD_DATE))              AS EFFECTIVE_TO_DATE
    FROM HOUSECANARY.VALUE
) 
,HS AS (
    SELECT ADDRESS_FULL                                                                                             AS FORMATTED_ADDRESS_ID 
            ,ELEMENTARY_SCHOOL_SCORE_AVG                                                                            AS ELEMENTARY_SCHOOL_SCORE 
            ,MIDDLE_SCHOOL_SCORE_AVG                                                                                AS MIDDLE_SCHOOL_SCORE 
            ,HIGH_SCHOOL_SCORE_AVG                                                                                  AS HIGH_SCHOOL_SCORE 
            ,DATE_TRUNC(hour,ETL_INSERTED_DATE)                                                                     AS ETL_INSERTED_HOUR
            ,LAG(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR)  AS LAG_DATE 
            ,LEAD(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR) AS LEAD_DATE 
            ,IFF(LAG_DATE = ETL_INSERTED_HOUR, '2000-01-01 00:00:00.000', ETL_INSERTED_HOUR)                        AS EFFECTIVE_FROM_DATE 
            ,IFF(LEAD_DATE = ETL_INSERTED_HOUR, '9999-12-31 23:59:59.999', TIMEADD(ms, -1, LEAD_DATE))              AS EFFECTIVE_TO_DATE
    FROM HOUSECANARY.SCHOOL
) 
,HL AS (
    SELECT ADDRESS_FULL                                                                                             AS FORMATTED_ADDRESS_ID 
            ,as_of_month                                                                                            AS LTV_AS_OF_MONTH
            ,fsd                                                                                                    AS LTV_FSD 
            ,in_default                                                                                             AS IN_DEFAULT_IND
            ,last_default_date
            ,ltv_lwr                                                                                                AS LTV_PCT_LOWER_AMT
            ,ltv_mean                                                                                               AS LTV_PCT_MEAN_AMT
            ,ltv_upr                                                                                                AS LTV_PCT_UPPER_AMT
            ,property_value_lwr                                                                                     AS LTV_PROPERTY_VALUE_LOWER_AMT
            ,property_value_mean                                                                                    AS LTV_PROPERTY_VALUE_MEAN_AMT
            ,property_value_upr                                                                                     AS LTV_PROPERTY_VALUE_UPPER_AMT
            ,total_equity_lwr                                                                                       AS TOTAL_EQUITY_LOWER_AMT
            ,total_equity_mean                                                                                      AS TOTAL_EQUITY_MEAN_AMT
            ,total_equity_upr                                                                                       AS TOTAL_EQUITY_UPPER_AMT
            ,total_lien                                                                                             AS TOTAL_LIEN_AMT
            ,total_monthly_payments                                                                                 AS TOTAL_MONTHLY_PAYMENTS
            ,total_notice_ids
            ,CURRENT_LIENS_INFO 
            ,DATE_TRUNC(hour,ETL_INSERTED_DATE)                                                                     AS ETL_INSERTED_HOUR
            ,LAG(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR)  AS LAG_DATE 
            ,LEAD(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_HOUR) AS LEAD_DATE 
            ,IFF(LAG_DATE = ETL_INSERTED_HOUR, '2000-01-01 00:00:00.000', ETL_INSERTED_HOUR)                        AS EFFECTIVE_FROM_DATE 
            ,IFF(LEAD_DATE = ETL_INSERTED_HOUR, '9999-12-31 23:59:59.999', TIMEADD(ms, -1, LEAD_DATE))              AS EFFECTIVE_TO_DATE
    FROM HOUSECANARY.LTV_DETAILS
) 
,ML AS (
    SELECT FORMATTED_ADDRESS_ID
            ,propertyuseinfo_yearbuilt                                                                                      AS YEAR_BUILT_ML
            ,tax_yearassesed                                                                                                AS ASSESSMENT_TAX_YEAR_ML
            ,tax_assessedvaluetotal                                                                                         AS ASSESSMENT_TOTAL_VALUE_ML
            ,tax_assessedvalueimprovements                                                                                  AS ASSESSMENT_IMPROVEMENTS_VALUE
            ,tax_assessedvalueland                                                                                          AS ASSESSMENT_LAND_VALUE
            ,tax_assessedimprovementsperc                                                                                   AS ASSESSMENT_IMPROVEMENTS_PCT           
            ,tax_previousassesedvalue                                                                                       AS ASSESSMENT_PREVIOUS_VALUE
            ,introominfo_bathcount                                                                                          AS BATH_TOTAL_COUNT_ML
            ,introominfo_bedroomscount                                                                                      AS BEDROOM_COUNT_ML
            ,propertysize_areabuilding                                                                                      AS BUILDING_SQUARE_FEET_ML
            ,estimatedvalue_estimatedvalue                                                                                  AS ESTIMATED_VALUE
            ,estimatedvalue_estimatedminvalue                                                                               AS ESTIMATED_VALUE_MINIMUM
            ,estimatedvalue_estimatedmaxvalue                                                                               AS ESTIMATED_VALUE_MAXIMUM
            ,estimatedvalue_confidancescore                                                                                 AS ML_CONFIDENCE_SCORE
            ,estimatedvalue_valuationdate                                                                                   AS ML_VALUATION_DATE
            ,introominfo_bathpartialcount::DECIMAL(4, 2)                                                                    AS BATH_PARTIAL_COUNT_ML
            ,DATE_TRUNC(hour,ETL_INSERTED_DATE)                                                                             AS ETL_INSERTED_HOUR
            ,LAG(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY FORMATTED_ADDRESS_ID ORDER BY ETL_INSERTED_HOUR)  AS LAG_DATE 
            ,LEAD(ETL_INSERTED_HOUR,1,ETL_INSERTED_HOUR) OVER(PARTITION BY FORMATTED_ADDRESS_ID ORDER BY ETL_INSERTED_HOUR) AS LEAD_DATE 
            ,IFF(LAG_DATE = ETL_INSERTED_HOUR, '2000-01-01 00:00:00.000', ETL_INSERTED_HOUR)                                AS EFFECTIVE_FROM_DATE 
            ,IFF(LEAD_DATE = ETL_INSERTED_HOUR, '9999-12-31 23:59:59.999', TIMEADD(ms, -1, LEAD_DATE))                      AS EFFECTIVE_TO_DATE
    FROM MELISSA.LOOKUP_PROPERTY 
    WHERE INTROOMINFO_BATHPARTIALCOUNT < 10.0
) 
,P0 AS (
    SELECT SHA1(FORMATTED_ADDRESS_ID)                                           AS PROPERTY_KEY
            ,FORMATTED_ADDRESS_ID 
            ,ZIP
            ,STATE_CODE
            ,CONCAT(TRIM(REPLACE(UPPER(COUNTY),'COUNTY','')), ' ', STATE_CODE)  AS COUNTY_STATE
            ,CONCAT('https://www.google.com/maps/place/'
                    ,CONCAT_WS('%20'
                                ,STREET_ADDRESS
                                ,CITY
                                ,STATE_CODE
                                ,CAST(ZIP AS STRING)))                          AS GOOGLE_SEARCH_LINK
            ,ETL_INSERTED_BY
            ,TO_TIMESTAMP_NTZ('2000-01-01 00:00:00.000')                        AS EFFECTIVE_FROM_DATE 
            ,TO_TIMESTAMP_NTZ('9999-12-31 23:59:59.999')                        AS EFFECTIVE_TO_DATE
    FROM DV_STAGE.VW_HUB_PROPERTY  
) 
,P1 AS (
    SELECT P0.PROPERTY_KEY
            ,P0.FORMATTED_ADDRESS_ID 
            ,P0.ZIP
            ,P0.STATE_CODE
            ,P0.COUNTY_STATE
            ,P0.GOOGLE_SEARCH_LINK
            ,ZI.ZILLOW_ID
            ,ZI.ZILLOW_COORDINATES
            ,ZI.ZESTIMATE_AMT 
            ,ZI.ZESTIMATE_LOWER_AMT
            ,ZI.ZESTIMATE_UPPER_AMT
            ,ZI.ZESTIMATE_DATE 
            ,ZI.ZESTIMATE_RENTAL_AMT 
            ,ZI.ZESTIMATE_RENTAL_LOWER_AMT
            ,ZI.ZESTIMATE_RENTAL_UPPER_AMT 
            ,ZI.ZESTIMATE_RENTAL_DATE
            ,ZI.ZESTIMATE_FORECLOSURE_AMT
            ,ZI.ZILLOW_URL 
            ,P0.ETL_INSERTED_BY
            ,GREATEST(P0.EFFECTIVE_FROM_DATE, NVL(ZI.EFFECTIVE_FROM_DATE,'2000-01-01 00:00:00.000'))    AS EFFECTIVE_FROM_DATE
            ,LEAST(P0.EFFECTIVE_TO_DATE, NVL(ZI.EFFECTIVE_TO_DATE,'9999-12-31 23:59:59.999'))           AS EFFECTIVE_TO_DATE
    FROM P0
    LEFT JOIN ZI ON ZI.FORMATTED_ADDRESS_ID = P0.FORMATTED_ADDRESS_ID  
            AND (ZI.EFFECTIVE_FROM_DATE BETWEEN P0.EFFECTIVE_FROM_DATE AND P0.EFFECTIVE_TO_DATE OR ZI.EFFECTIVE_TO_DATE BETWEEN P0.EFFECTIVE_FROM_DATE AND P0.EFFECTIVE_TO_DATE)
) 
,P2 AS (
    SELECT P1.PROPERTY_KEY
            ,P1.FORMATTED_ADDRESS_ID 
            ,P1.ZIP
            ,P1.STATE_CODE
            ,P1.COUNTY_STATE
            ,P1.GOOGLE_SEARCH_LINK
            ,P1.ZILLOW_ID
            ,P1.ZILLOW_COORDINATES
            ,P1.ZESTIMATE_AMT 
            ,P1.ZESTIMATE_LOWER_AMT
            ,P1.ZESTIMATE_UPPER_AMT
            ,P1.ZESTIMATE_DATE 
            ,P1.ZESTIMATE_RENTAL_AMT 
            ,P1.ZESTIMATE_RENTAL_LOWER_AMT
            ,P1.ZESTIMATE_RENTAL_UPPER_AMT 
            ,P1.ZESTIMATE_RENTAL_DATE
            ,P1.ZESTIMATE_FORECLOSURE_AMT
            ,P1.ZILLOW_URL 
            ,ZO.ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE
            ,ZO.ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS
            ,ZO.ZILLOW_OFFMARKET_CORE_LOGIC
            ,ZO.FEMA_ZONE_CODE
            ,ZO.ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE
            ,ZO.ZILLOW_OFFMARKET_LOCAL_NOISE_CODE 
            ,ZO.ZESTIMATE_OFFMARKET_AMT
            ,ZO.ZILLOW_OFFMARKET_QUANTARIUM
            ,ZO.REALTOR_URL
            ,ZO.ZILLOW_OFFMARKET_SCORE_CODE
            ,ZO.ZILLOW_OFFMARKET_TOTAL_SCORE
            ,ZO.ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE
            ,ZO.ZILLOW_OFFMARKET_TRANSIT_SCORE
            ,ZO.ZILLOW_OFFMARKET_WALK_SCORE
            ,P1.ETL_INSERTED_BY
            ,GREATEST(P1.EFFECTIVE_FROM_DATE, NVL(ZO.EFFECTIVE_FROM_DATE,'2000-01-01 00:00:00.000'))    AS EFFECTIVE_FROM_DATE
            ,LEAST(P1.EFFECTIVE_TO_DATE, NVL(ZO.EFFECTIVE_TO_DATE,'9999-12-31 23:59:59.999'))           AS EFFECTIVE_TO_DATE
    FROM P1
    LEFT JOIN ZO ON ZO.FORMATTED_ADDRESS_ID = P1.FORMATTED_ADDRESS_ID  
            AND (ZO.EFFECTIVE_FROM_DATE BETWEEN P1.EFFECTIVE_FROM_DATE AND P1.EFFECTIVE_TO_DATE OR ZO.EFFECTIVE_TO_DATE BETWEEN P1.EFFECTIVE_FROM_DATE AND P1.EFFECTIVE_TO_DATE)
) 
,P3 AS (
    SELECT P2.PROPERTY_KEY
            ,P2.FORMATTED_ADDRESS_ID 
            ,P2.ZIP
            ,P2.STATE_CODE
            ,P2.COUNTY_STATE
            ,P2.GOOGLE_SEARCH_LINK
            ,P2.ZILLOW_ID
            ,P2.ZILLOW_COORDINATES
            ,P2.ZESTIMATE_AMT 
            ,P2.ZESTIMATE_LOWER_AMT
            ,P2.ZESTIMATE_UPPER_AMT
            ,P2.ZESTIMATE_DATE 
            ,P2.ZESTIMATE_RENTAL_AMT 
            ,P2.ZESTIMATE_RENTAL_LOWER_AMT
            ,P2.ZESTIMATE_RENTAL_UPPER_AMT 
            ,P2.ZESTIMATE_RENTAL_DATE
            ,P2.ZESTIMATE_FORECLOSURE_AMT
            ,P2.ZILLOW_URL 
            ,P2.ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE
            ,P2.ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS
            ,P2.ZILLOW_OFFMARKET_CORE_LOGIC
            ,P2.FEMA_ZONE_CODE
            ,P2.ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE
            ,P2.ZILLOW_OFFMARKET_LOCAL_NOISE_CODE 
            ,P2.ZESTIMATE_OFFMARKET_AMT
            ,P2.ZILLOW_OFFMARKET_QUANTARIUM
            ,P2.REALTOR_URL
            ,P2.ZILLOW_OFFMARKET_SCORE_CODE
            ,P2.ZILLOW_OFFMARKET_TOTAL_SCORE
            ,P2.ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE
            ,P2.ZILLOW_OFFMARKET_TRANSIT_SCORE
            ,P2.ZILLOW_OFFMARKET_WALK_SCORE
            ,HR.RENTAL_UPPER_AMT
            ,HR.RENTAL_LOWER_AMT
            ,HR.RENTAL_MEAN_AMT
            ,HR.RENTAL_FSD
            ,P2.ETL_INSERTED_BY
            ,GREATEST(P2.EFFECTIVE_FROM_DATE, NVL(HR.EFFECTIVE_FROM_DATE,'2000-01-01 00:00:00.000'))    AS EFFECTIVE_FROM_DATE
            ,LEAST(P2.EFFECTIVE_TO_DATE, NVL(HR.EFFECTIVE_TO_DATE,'9999-12-31 23:59:59.999'))           AS EFFECTIVE_TO_DATE
    FROM P2
    LEFT JOIN HR ON HR.FORMATTED_ADDRESS_ID = P2.FORMATTED_ADDRESS_ID 
            AND (HR.EFFECTIVE_FROM_DATE BETWEEN P2.EFFECTIVE_FROM_DATE AND P2.EFFECTIVE_TO_DATE OR HR.EFFECTIVE_TO_DATE BETWEEN P2.EFFECTIVE_FROM_DATE AND P2.EFFECTIVE_TO_DATE)
) 
,P4 AS (
    SELECT P3.PROPERTY_KEY
            ,P3.FORMATTED_ADDRESS_ID 
            ,P3.ZIP
            ,P3.STATE_CODE
            ,P3.COUNTY_STATE
            ,P3.GOOGLE_SEARCH_LINK
            ,P3.ZILLOW_ID
            ,P3.ZILLOW_COORDINATES
            ,P3.ZESTIMATE_AMT 
            ,P3.ZESTIMATE_LOWER_AMT
            ,P3.ZESTIMATE_UPPER_AMT
            ,P3.ZESTIMATE_DATE 
            ,P3.ZESTIMATE_RENTAL_AMT 
            ,P3.ZESTIMATE_RENTAL_LOWER_AMT
            ,P3.ZESTIMATE_RENTAL_UPPER_AMT 
            ,P3.ZESTIMATE_RENTAL_DATE
            ,P3.ZESTIMATE_FORECLOSURE_AMT
            ,P3.ZILLOW_URL 
            ,P3.ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE
            ,P3.ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS
            ,P3.ZILLOW_OFFMARKET_CORE_LOGIC
            ,P3.FEMA_ZONE_CODE
            ,P3.ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE
            ,P3.ZILLOW_OFFMARKET_LOCAL_NOISE_CODE 
            ,P3.ZESTIMATE_OFFMARKET_AMT
            ,P3.ZILLOW_OFFMARKET_QUANTARIUM
            ,P3.REALTOR_URL
            ,P3.ZILLOW_OFFMARKET_SCORE_CODE
            ,P3.ZILLOW_OFFMARKET_TOTAL_SCORE
            ,P3.ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE
            ,P3.ZILLOW_OFFMARKET_TRANSIT_SCORE
            ,P3.ZILLOW_OFFMARKET_WALK_SCORE
            ,P3.RENTAL_UPPER_AMT
            ,P3.RENTAL_LOWER_AMT
            ,P3.RENTAL_MEAN_AMT
            ,P3.RENTAL_FSD
            ,HF.FLOOD_RISK_CODE
            ,HF.FLOOD_ZONE_CODE
            ,HF.FLOOD_PANEL_NUMBER
            ,P3.ETL_INSERTED_BY
            ,GREATEST(P3.EFFECTIVE_FROM_DATE, NVL(HF.EFFECTIVE_FROM_DATE,'2000-01-01 00:00:00.000'))    AS EFFECTIVE_FROM_DATE
            ,LEAST(P3.EFFECTIVE_TO_DATE, NVL(HF.EFFECTIVE_TO_DATE,'9999-12-31 23:59:59.999'))           AS EFFECTIVE_TO_DATE
    FROM P3
    LEFT JOIN HF ON HF.FORMATTED_ADDRESS_ID = P3.FORMATTED_ADDRESS_ID 
            AND (HF.EFFECTIVE_FROM_DATE BETWEEN P3.EFFECTIVE_FROM_DATE AND P3.EFFECTIVE_TO_DATE OR HF.EFFECTIVE_TO_DATE BETWEEN P3.EFFECTIVE_FROM_DATE AND P3.EFFECTIVE_TO_DATE)
) 
,P5 AS (
    SELECT P4.PROPERTY_KEY
            ,P4.FORMATTED_ADDRESS_ID 
            ,P4.ZIP
            ,P4.STATE_CODE
            ,P4.COUNTY_STATE
            ,P4.GOOGLE_SEARCH_LINK
            ,P4.ZILLOW_ID
            ,P4.ZILLOW_COORDINATES
            ,P4.ZESTIMATE_AMT 
            ,P4.ZESTIMATE_LOWER_AMT
            ,P4.ZESTIMATE_UPPER_AMT
            ,P4.ZESTIMATE_DATE 
            ,P4.ZESTIMATE_RENTAL_AMT 
            ,P4.ZESTIMATE_RENTAL_LOWER_AMT
            ,P4.ZESTIMATE_RENTAL_UPPER_AMT 
            ,P4.ZESTIMATE_RENTAL_DATE
            ,P4.ZESTIMATE_FORECLOSURE_AMT
            ,P4.ZILLOW_URL 
            ,P4.ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE
            ,P4.ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS
            ,P4.ZILLOW_OFFMARKET_CORE_LOGIC
            ,P4.FEMA_ZONE_CODE
            ,P4.ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE
            ,P4.ZILLOW_OFFMARKET_LOCAL_NOISE_CODE 
            ,P4.ZESTIMATE_OFFMARKET_AMT
            ,P4.ZILLOW_OFFMARKET_QUANTARIUM
            ,P4.REALTOR_URL
            ,P4.ZILLOW_OFFMARKET_SCORE_CODE
            ,P4.ZILLOW_OFFMARKET_TOTAL_SCORE
            ,P4.ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE
            ,P4.ZILLOW_OFFMARKET_TRANSIT_SCORE
            ,P4.ZILLOW_OFFMARKET_WALK_SCORE
            ,P4.RENTAL_UPPER_AMT
            ,P4.RENTAL_LOWER_AMT
            ,P4.RENTAL_MEAN_AMT
            ,P4.RENTAL_FSD
            ,P4.FLOOD_RISK_CODE
            ,P4.FLOOD_ZONE_CODE
            ,P4.FLOOD_PANEL_NUMBER
            ,HC.CENSUS_BLOCK_GROUP
            ,HC.CENSUS_BLOCK
            ,HC.CENSUS_COUNTY_NAME
            ,HC.CENSUS_FIPS
            ,HC.CENSUS_MSA_NAME
            ,HC.CENSUS_MSA
            ,HC.CENSUS_TRACT
            ,HC.CENSUS_TRIBAL_LAND_NAME
            ,P4.ETL_INSERTED_BY
            ,GREATEST(P4.EFFECTIVE_FROM_DATE, NVL(HC.EFFECTIVE_FROM_DATE,'2000-01-01 00:00:00.000'))    AS EFFECTIVE_FROM_DATE
            ,LEAST(P4.EFFECTIVE_TO_DATE, NVL(HC.EFFECTIVE_TO_DATE,'9999-12-31 23:59:59.999'))           AS EFFECTIVE_TO_DATE
    FROM P4
    LEFT JOIN HC ON HC.FORMATTED_ADDRESS_ID = P4.FORMATTED_ADDRESS_ID 
            AND (HC.EFFECTIVE_FROM_DATE BETWEEN P4.EFFECTIVE_FROM_DATE AND P4.EFFECTIVE_TO_DATE OR HC.EFFECTIVE_TO_DATE BETWEEN P4.EFFECTIVE_FROM_DATE AND P4.EFFECTIVE_TO_DATE)
) 
,P6 AS (
    SELECT P5.PROPERTY_KEY
            ,P5.FORMATTED_ADDRESS_ID 
            ,P5.ZIP
            ,P5.STATE_CODE
            ,P5.COUNTY_STATE
            ,P5.GOOGLE_SEARCH_LINK
            ,P5.ZILLOW_ID
            ,P5.ZILLOW_COORDINATES
            ,P5.ZESTIMATE_AMT 
            ,P5.ZESTIMATE_LOWER_AMT
            ,P5.ZESTIMATE_UPPER_AMT
            ,P5.ZESTIMATE_DATE 
            ,P5.ZESTIMATE_RENTAL_AMT 
            ,P5.ZESTIMATE_RENTAL_LOWER_AMT
            ,P5.ZESTIMATE_RENTAL_UPPER_AMT 
            ,P5.ZESTIMATE_RENTAL_DATE
            ,P5.ZESTIMATE_FORECLOSURE_AMT
            ,P5.ZILLOW_URL 
            ,P5.ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE
            ,P5.ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS
            ,P5.ZILLOW_OFFMARKET_CORE_LOGIC
            ,P5.FEMA_ZONE_CODE
            ,P5.ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE
            ,P5.ZILLOW_OFFMARKET_LOCAL_NOISE_CODE 
            ,P5.ZESTIMATE_OFFMARKET_AMT
            ,P5.ZILLOW_OFFMARKET_QUANTARIUM
            ,P5.REALTOR_URL
            ,P5.ZILLOW_OFFMARKET_SCORE_CODE
            ,P5.ZILLOW_OFFMARKET_TOTAL_SCORE
            ,P5.ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE
            ,P5.ZILLOW_OFFMARKET_TRANSIT_SCORE
            ,P5.ZILLOW_OFFMARKET_WALK_SCORE
            ,P5.RENTAL_UPPER_AMT
            ,P5.RENTAL_LOWER_AMT
            ,P5.RENTAL_MEAN_AMT
            ,P5.RENTAL_FSD
            ,P5.FLOOD_RISK_CODE
            ,P5.FLOOD_ZONE_CODE
            ,P5.FLOOD_PANEL_NUMBER
            ,P5.CENSUS_BLOCK_GROUP
            ,P5.CENSUS_BLOCK
            ,P5.CENSUS_COUNTY_NAME
            ,P5.CENSUS_FIPS
            ,P5.CENSUS_MSA_NAME
            ,P5.CENSUS_MSA
            ,P5.CENSUS_TRACT
            ,P5.CENSUS_TRIBAL_LAND_NAME
            ,HD.AIR_CONDITIONING_TYPE
            ,HD.ATTIC_IND
            ,HD.BASEMENT_TYPE
            ,HD.BUILDING_SQUARE_FEET_HC	
            ,HD.BUILDING_CONDITION_SCORE
            ,HD.BUILDING_QUALITY_SCORE
            ,HD.CONSTRUCTION_TYPE
            ,HD.EXTERIOR_WALLS_TYPE	
            ,HD.FIREPLACE_IND
            ,HD.BATH_FULL_COUNT_HC
            ,HD.GARAGE_CAR_COUNT
            ,HD.GARAGE_TYPE
            ,HD.HEATING_SYSTEM_TYPE
            ,HD.HEATING_FUEL_TYPE
            ,HD.BUILDING_COUNT
            ,HD.STORIES_COUNT
            ,HD.BEDROOM_COUNT_HC
            ,HD.UNIT_COUNT
            ,HD.BATH_PARTIAL_COUNT_HC
            ,HD.POOL_IND 	
            ,HD.PROPERTY_TYPE_CODE	
            ,HD.ROOF_COVER_TYPE
            ,HD.ROOF_TYPE
            ,HD.PROPERTY_SITE_ACRES_COUNT
            ,HD.PROPERTY_STYLE_TYPE
            ,HD.BATH_TOTAL_COUNT_HC
            ,HD.ROOM_COUNT
            ,HD.SEWER_TYPE
            ,HD.SUBDIVISION_NAME
            ,HD.WATER_DELIVERY_TYPE
            ,HD.YEAR_BUILT_HC
            ,HD.ZONING_TYPE
            ,HD.ASSESSMENT_APN
            ,HD.ASSESSMENT_YEAR_HC
            ,HD.ASSESSMENT_TAX_YEAR_HC
            ,HD.ASSESSMENT_TOTAL_VALUE_HC
            ,HD.ASSESSMENT_TAX_AMT_HC
            ,P5.ETL_INSERTED_BY
            ,GREATEST(P5.EFFECTIVE_FROM_DATE, NVL(HD.EFFECTIVE_FROM_DATE,'2000-01-01 00:00:00.000'))    AS EFFECTIVE_FROM_DATE
            ,LEAST(P5.EFFECTIVE_TO_DATE, NVL(HD.EFFECTIVE_TO_DATE,'9999-12-31 23:59:59.999'))           AS EFFECTIVE_TO_DATE
    FROM P5
    LEFT JOIN HD ON HD.FORMATTED_ADDRESS_ID = P5.FORMATTED_ADDRESS_ID 
            AND (HD.EFFECTIVE_FROM_DATE BETWEEN P5.EFFECTIVE_FROM_DATE AND P5.EFFECTIVE_TO_DATE OR HD.EFFECTIVE_TO_DATE BETWEEN P5.EFFECTIVE_FROM_DATE AND P5.EFFECTIVE_TO_DATE)
)
,P7 AS (
    SELECT P6.PROPERTY_KEY
            ,P6.FORMATTED_ADDRESS_ID 
            ,P6.ZIP
            ,P6.STATE_CODE
            ,P6.COUNTY_STATE
            ,P6.GOOGLE_SEARCH_LINK
            ,P6.ZILLOW_ID
            ,P6.ZILLOW_COORDINATES
            ,P6.ZESTIMATE_AMT 
            ,P6.ZESTIMATE_LOWER_AMT
            ,P6.ZESTIMATE_UPPER_AMT
            ,P6.ZESTIMATE_DATE 
            ,P6.ZESTIMATE_RENTAL_AMT 
            ,P6.ZESTIMATE_RENTAL_LOWER_AMT
            ,P6.ZESTIMATE_RENTAL_UPPER_AMT
            ,P6.ZESTIMATE_RENTAL_DATE
            ,P6.ZESTIMATE_FORECLOSURE_AMT
            ,P6.ZILLOW_URL 
            ,P6.ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE
            ,P6.ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS
            ,P6.ZILLOW_OFFMARKET_CORE_LOGIC
            ,P6.FEMA_ZONE_CODE
            ,P6.ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE
            ,P6.ZILLOW_OFFMARKET_LOCAL_NOISE_CODE 
            ,P6.ZESTIMATE_OFFMARKET_AMT
            ,P6.ZILLOW_OFFMARKET_QUANTARIUM
            ,P6.REALTOR_URL
            ,P6.ZILLOW_OFFMARKET_SCORE_CODE
            ,P6.ZILLOW_OFFMARKET_TOTAL_SCORE
            ,P6.ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE
            ,P6.ZILLOW_OFFMARKET_TRANSIT_SCORE
            ,P6.ZILLOW_OFFMARKET_WALK_SCORE
            ,P6.RENTAL_UPPER_AMT
            ,P6.RENTAL_LOWER_AMT
            ,P6.RENTAL_MEAN_AMT
            ,P6.RENTAL_FSD
            ,P6.FLOOD_RISK_CODE
            ,P6.FLOOD_ZONE_CODE
            ,P6.FLOOD_PANEL_NUMBER
            ,P6.CENSUS_BLOCK_GROUP
            ,P6.CENSUS_BLOCK
            ,P6.CENSUS_COUNTY_NAME
            ,P6.CENSUS_FIPS
            ,P6.CENSUS_MSA_NAME
            ,P6.CENSUS_MSA
            ,P6.CENSUS_TRACT
            ,P6.CENSUS_TRIBAL_LAND_NAME
            ,P6.AIR_CONDITIONING_TYPE
            ,P6.ATTIC_IND
            ,P6.BASEMENT_TYPE
            ,P6.BUILDING_SQUARE_FEET_HC	
            ,P6.BUILDING_CONDITION_SCORE
            ,P6.BUILDING_QUALITY_SCORE
            ,P6.CONSTRUCTION_TYPE
            ,P6.EXTERIOR_WALLS_TYPE	
            ,P6.FIREPLACE_IND
            ,P6.BATH_FULL_COUNT_HC
            ,P6.GARAGE_CAR_COUNT
            ,P6.GARAGE_TYPE
            ,P6.HEATING_SYSTEM_TYPE
            ,P6.HEATING_FUEL_TYPE
            ,P6.BUILDING_COUNT
            ,P6.STORIES_COUNT
            ,P6.BEDROOM_COUNT_HC
            ,P6.UNIT_COUNT
            ,P6.BATH_PARTIAL_COUNT_HC
            ,P6.POOL_IND 	
            ,P6.PROPERTY_TYPE_CODE	
            ,P6.ROOF_COVER_TYPE
            ,P6.ROOF_TYPE
            ,P6.PROPERTY_SITE_ACRES_COUNT
            ,P6.PROPERTY_STYLE_TYPE
            ,P6.BATH_TOTAL_COUNT_HC
            ,P6.ROOM_COUNT
            ,P6.SEWER_TYPE
            ,P6.SUBDIVISION_NAME
            ,P6.WATER_DELIVERY_TYPE
            ,P6.YEAR_BUILT_HC
            ,P6.ZONING_TYPE
            ,P6.ASSESSMENT_APN
            ,P6.ASSESSMENT_YEAR_HC
            ,P6.ASSESSMENT_TAX_YEAR_HC
            ,P6.ASSESSMENT_TOTAL_VALUE_HC
            ,P6.ASSESSMENT_TAX_AMT_HC
            ,HV.PROPERTY_VALUE_LOWER_AMT
            ,HV.PROPERTY_VALUE_UPPER_AMT
            ,HV.PROPERTY_VALUE_MEAN_AMT
            ,P6.ETL_INSERTED_BY
            ,GREATEST(P6.EFFECTIVE_FROM_DATE, NVL(HV.EFFECTIVE_FROM_DATE,'2000-01-01 00:00:00.000'))    AS EFFECTIVE_FROM_DATE
            ,LEAST(P6.EFFECTIVE_TO_DATE, NVL(HV.EFFECTIVE_TO_DATE,'9999-12-31 23:59:59.999'))           AS EFFECTIVE_TO_DATE
    FROM P6
    LEFT JOIN HV ON HV.FORMATTED_ADDRESS_ID = P6.FORMATTED_ADDRESS_ID 
            AND (HV.EFFECTIVE_FROM_DATE BETWEEN P6.EFFECTIVE_FROM_DATE AND P6.EFFECTIVE_TO_DATE OR HV.EFFECTIVE_TO_DATE BETWEEN P6.EFFECTIVE_FROM_DATE AND P6.EFFECTIVE_TO_DATE)
)
,P8 AS (
    SELECT P7.PROPERTY_KEY
            ,P7.FORMATTED_ADDRESS_ID 
            ,P7.ZIP
            ,P7.STATE_CODE
            ,P7.COUNTY_STATE
            ,P7.GOOGLE_SEARCH_LINK
            ,P7.ZILLOW_ID
            ,P7.ZILLOW_COORDINATES
            ,P7.ZESTIMATE_AMT 
            ,P7.ZESTIMATE_LOWER_AMT
            ,P7.ZESTIMATE_UPPER_AMT
            ,P7.ZESTIMATE_DATE 
            ,P7.ZESTIMATE_RENTAL_AMT 
            ,P7.ZESTIMATE_RENTAL_LOWER_AMT
            ,P7.ZESTIMATE_RENTAL_UPPER_AMT 
            ,P7.ZESTIMATE_RENTAL_DATE
            ,P7.ZESTIMATE_FORECLOSURE_AMT
            ,P7.ZILLOW_URL 
            ,P7.ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE
            ,P7.ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS
            ,P7.ZILLOW_OFFMARKET_CORE_LOGIC
            ,P7.FEMA_ZONE_CODE
            ,P7.ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE
            ,P7.ZILLOW_OFFMARKET_LOCAL_NOISE_CODE 
            ,P7.ZESTIMATE_OFFMARKET_AMT
            ,P7.ZILLOW_OFFMARKET_QUANTARIUM
            ,P7.REALTOR_URL
            ,P7.ZILLOW_OFFMARKET_SCORE_CODE
            ,P7.ZILLOW_OFFMARKET_TOTAL_SCORE
            ,P7.ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE
            ,P7.ZILLOW_OFFMARKET_TRANSIT_SCORE
            ,P7.ZILLOW_OFFMARKET_WALK_SCORE
            ,P7.RENTAL_UPPER_AMT
            ,P7.RENTAL_LOWER_AMT
            ,P7.RENTAL_MEAN_AMT
            ,P7.RENTAL_FSD
            ,P7.FLOOD_RISK_CODE
            ,P7.FLOOD_ZONE_CODE
            ,P7.FLOOD_PANEL_NUMBER
            ,P7.CENSUS_BLOCK_GROUP
            ,P7.CENSUS_BLOCK
            ,P7.CENSUS_COUNTY_NAME
            ,P7.CENSUS_FIPS
            ,P7.CENSUS_MSA_NAME
            ,P7.CENSUS_MSA
            ,P7.CENSUS_TRACT
            ,P7.CENSUS_TRIBAL_LAND_NAME
            ,P7.AIR_CONDITIONING_TYPE
            ,P7.ATTIC_IND
            ,P7.BASEMENT_TYPE
            ,P7.BUILDING_SQUARE_FEET_HC	
            ,P7.BUILDING_CONDITION_SCORE
            ,P7.BUILDING_QUALITY_SCORE
            ,P7.CONSTRUCTION_TYPE
            ,P7.EXTERIOR_WALLS_TYPE	
            ,P7.FIREPLACE_IND
            ,P7.BATH_FULL_COUNT_HC
            ,P7.GARAGE_CAR_COUNT
            ,P7.GARAGE_TYPE
            ,P7.HEATING_SYSTEM_TYPE
            ,P7.HEATING_FUEL_TYPE
            ,P7.BUILDING_COUNT
            ,P7.STORIES_COUNT
            ,P7.BEDROOM_COUNT_HC
            ,P7.UNIT_COUNT
            ,P7.BATH_PARTIAL_COUNT_HC
            ,P7.POOL_IND 	
            ,P7.PROPERTY_TYPE_CODE	
            ,P7.ROOF_COVER_TYPE
            ,P7.ROOF_TYPE
            ,P7.PROPERTY_SITE_ACRES_COUNT
            ,P7.PROPERTY_STYLE_TYPE
            ,P7.BATH_TOTAL_COUNT_HC
            ,P7.ROOM_COUNT
            ,P7.SEWER_TYPE
            ,P7.SUBDIVISION_NAME
            ,P7.WATER_DELIVERY_TYPE
            ,P7.YEAR_BUILT_HC
            ,P7.ZONING_TYPE
            ,P7.ASSESSMENT_APN
            ,P7.ASSESSMENT_YEAR_HC
            ,P7.ASSESSMENT_TAX_YEAR_HC
            ,P7.ASSESSMENT_TOTAL_VALUE_HC
            ,P7.ASSESSMENT_TAX_AMT_HC
            ,P7.PROPERTY_VALUE_LOWER_AMT
            ,P7.PROPERTY_VALUE_UPPER_AMT
            ,P7.PROPERTY_VALUE_MEAN_AMT
            ,HL.LTV_AS_OF_MONTH
            ,HL.LTV_FSD 
            ,HL.IN_DEFAULT_IND
            ,HL.LAST_DEFAULT_DATE 
            ,HL.LTV_PCT_LOWER_AMT
            ,HL.LTV_PCT_MEAN_AMT
            ,HL.LTV_PCT_UPPER_AMT
            ,HL.LTV_PROPERTY_VALUE_LOWER_AMT
            ,HL.LTV_PROPERTY_VALUE_MEAN_AMT
            ,HL.LTV_PROPERTY_VALUE_UPPER_AMT
            ,HL.TOTAL_EQUITY_LOWER_AMT
            ,HL.TOTAL_EQUITY_MEAN_AMT
            ,HL.TOTAL_EQUITY_UPPER_AMT
            ,HL.TOTAL_LIEN_AMT
            ,HL.TOTAL_MONTHLY_PAYMENTS
            ,HL.TOTAL_NOTICE_IDS 
            ,HL.CURRENT_LIENS_INFO 
            ,P7.ETL_INSERTED_BY
            ,GREATEST(P7.EFFECTIVE_FROM_DATE, NVL(HL.EFFECTIVE_FROM_DATE,'2000-01-01 00:00:00.000'))    AS EFFECTIVE_FROM_DATE
            ,LEAST(P7.EFFECTIVE_TO_DATE, NVL(HL.EFFECTIVE_TO_DATE,'9999-12-31 23:59:59.999'))           AS EFFECTIVE_TO_DATE
    FROM P7
    LEFT JOIN HL ON HL.FORMATTED_ADDRESS_ID = P7.FORMATTED_ADDRESS_ID 
            AND (HL.EFFECTIVE_FROM_DATE BETWEEN P7.EFFECTIVE_FROM_DATE AND P7.EFFECTIVE_TO_DATE OR HL.EFFECTIVE_TO_DATE BETWEEN P7.EFFECTIVE_FROM_DATE AND P7.EFFECTIVE_TO_DATE)
)
,P9 AS (
    SELECT P8.PROPERTY_KEY
            ,P8.FORMATTED_ADDRESS_ID 
            ,P8.ZIP
            ,P8.STATE_CODE
            ,P8.COUNTY_STATE
            ,P8.GOOGLE_SEARCH_LINK
            ,P8.ZILLOW_ID
            ,P8.ZILLOW_COORDINATES
            ,P8.ZESTIMATE_AMT 
            ,P8.ZESTIMATE_LOWER_AMT
            ,P8.ZESTIMATE_UPPER_AMT
            ,P8.ZESTIMATE_DATE 
            ,P8.ZESTIMATE_RENTAL_AMT 
            ,P8.ZESTIMATE_RENTAL_LOWER_AMT
            ,P8.ZESTIMATE_RENTAL_UPPER_AMT 
            ,P8.ZESTIMATE_RENTAL_DATE
            ,P8.ZESTIMATE_FORECLOSURE_AMT
            ,P8.ZILLOW_URL 
            ,P8.ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE
            ,P8.ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS
            ,P8.ZILLOW_OFFMARKET_CORE_LOGIC
            ,P8.FEMA_ZONE_CODE
            ,P8.ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE
            ,P8.ZILLOW_OFFMARKET_LOCAL_NOISE_CODE 
            ,P8.ZESTIMATE_OFFMARKET_AMT
            ,P8.ZILLOW_OFFMARKET_QUANTARIUM
            ,P8.REALTOR_URL
            ,P8.ZILLOW_OFFMARKET_SCORE_CODE
            ,P8.ZILLOW_OFFMARKET_TOTAL_SCORE
            ,P8.ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE
            ,P8.ZILLOW_OFFMARKET_TRANSIT_SCORE
            ,P8.ZILLOW_OFFMARKET_WALK_SCORE
            ,P8.RENTAL_UPPER_AMT
            ,P8.RENTAL_LOWER_AMT
            ,P8.RENTAL_MEAN_AMT
            ,P8.RENTAL_FSD
            ,P8.FLOOD_RISK_CODE
            ,P8.FLOOD_ZONE_CODE
            ,P8.FLOOD_PANEL_NUMBER
            ,P8.CENSUS_BLOCK_GROUP
            ,P8.CENSUS_BLOCK
            ,P8.CENSUS_COUNTY_NAME
            ,P8.CENSUS_FIPS
            ,P8.CENSUS_MSA_NAME
            ,P8.CENSUS_MSA
            ,P8.CENSUS_TRACT
            ,P8.CENSUS_TRIBAL_LAND_NAME
            ,P8.AIR_CONDITIONING_TYPE
            ,P8.ATTIC_IND
            ,P8.BASEMENT_TYPE
            ,P8.BUILDING_SQUARE_FEET_HC	
            ,P8.BUILDING_CONDITION_SCORE
            ,P8.BUILDING_QUALITY_SCORE
            ,P8.CONSTRUCTION_TYPE
            ,P8.EXTERIOR_WALLS_TYPE	
            ,P8.FIREPLACE_IND
            ,P8.BATH_FULL_COUNT_HC
            ,P8.GARAGE_CAR_COUNT
            ,P8.GARAGE_TYPE
            ,P8.HEATING_SYSTEM_TYPE
            ,P8.HEATING_FUEL_TYPE
            ,P8.BUILDING_COUNT
            ,P8.STORIES_COUNT
            ,P8.BEDROOM_COUNT_HC
            ,P8.UNIT_COUNT
            ,P8.BATH_PARTIAL_COUNT_HC
            ,P8.POOL_IND 	
            ,P8.PROPERTY_TYPE_CODE	
            ,P8.ROOF_COVER_TYPE
            ,P8.ROOF_TYPE
            ,P8.PROPERTY_SITE_ACRES_COUNT
            ,P8.PROPERTY_STYLE_TYPE
            ,P8.BATH_TOTAL_COUNT_HC
            ,P8.ROOM_COUNT
            ,P8.SEWER_TYPE
            ,P8.SUBDIVISION_NAME
            ,P8.WATER_DELIVERY_TYPE
            ,P8.YEAR_BUILT_HC
            ,P8.ZONING_TYPE
            ,P8.ASSESSMENT_APN
            ,P8.ASSESSMENT_YEAR_HC
            ,P8.ASSESSMENT_TAX_YEAR_HC
            ,P8.ASSESSMENT_TOTAL_VALUE_HC
            ,P8.ASSESSMENT_TAX_AMT_HC
            ,P8.PROPERTY_VALUE_LOWER_AMT
            ,P8.PROPERTY_VALUE_UPPER_AMT
            ,P8.PROPERTY_VALUE_MEAN_AMT
            ,P8.LTV_AS_OF_MONTH
            ,P8.LTV_FSD 
            ,P8.IN_DEFAULT_IND
            ,P8.LAST_DEFAULT_DATE 
            ,P8.LTV_PCT_LOWER_AMT
            ,P8.LTV_PCT_MEAN_AMT
            ,P8.LTV_PCT_UPPER_AMT
            ,P8.LTV_PROPERTY_VALUE_LOWER_AMT
            ,P8.LTV_PROPERTY_VALUE_MEAN_AMT
            ,P8.LTV_PROPERTY_VALUE_UPPER_AMT
            ,P8.TOTAL_EQUITY_LOWER_AMT
            ,P8.TOTAL_EQUITY_MEAN_AMT
            ,P8.TOTAL_EQUITY_UPPER_AMT
            ,P8.TOTAL_LIEN_AMT
            ,P8.TOTAL_MONTHLY_PAYMENTS
            ,P8.TOTAL_NOTICE_IDS 
            ,P8.CURRENT_LIENS_INFO 
            ,ML.YEAR_BUILT_ML
            ,ML.ASSESSMENT_TAX_YEAR_ML
            ,ML.ASSESSMENT_TOTAL_VALUE_ML
            ,ML.ASSESSMENT_IMPROVEMENTS_VALUE
            ,ML.ASSESSMENT_LAND_VALUE
            ,ML.ASSESSMENT_IMPROVEMENTS_PCT           
            ,ML.ASSESSMENT_PREVIOUS_VALUE
            ,ML.BATH_TOTAL_COUNT_ML
            ,ML.BEDROOM_COUNT_ML
            ,ML.BUILDING_SQUARE_FEET_ML
            ,ML.ESTIMATED_VALUE
            ,ML.ESTIMATED_VALUE_MINIMUM
            ,ML.ESTIMATED_VALUE_MAXIMUM
            ,ML.ML_CONFIDENCE_SCORE
            ,ML.ML_VALUATION_DATE
            ,ML.BATH_PARTIAL_COUNT_ML
            ,P8.ETL_INSERTED_BY
            ,GREATEST(P8.EFFECTIVE_FROM_DATE, NVL(ML.EFFECTIVE_FROM_DATE,'2000-01-01 00:00:00.000'))    AS EFFECTIVE_FROM_DATE
            ,LEAST(P8.EFFECTIVE_TO_DATE, NVL(ML.EFFECTIVE_TO_DATE,'9999-12-31 23:59:59.999'))           AS EFFECTIVE_TO_DATE
    FROM P8
    LEFT JOIN ML ON ML.FORMATTED_ADDRESS_ID = P8.FORMATTED_ADDRESS_ID 
            AND (ML.EFFECTIVE_FROM_DATE BETWEEN P8.EFFECTIVE_FROM_DATE AND P8.EFFECTIVE_TO_DATE OR ML.EFFECTIVE_TO_DATE BETWEEN P8.EFFECTIVE_FROM_DATE AND P8.EFFECTIVE_TO_DATE)
)
,P10 AS (
    SELECT P9.PROPERTY_KEY
            ,P9.FORMATTED_ADDRESS_ID 
            ,P9.ZIP
            ,P9.STATE_CODE
            ,P9.COUNTY_STATE
            ,P9.GOOGLE_SEARCH_LINK
            ,P9.ZILLOW_ID
            ,P9.ZILLOW_COORDINATES
            ,P9.ZESTIMATE_AMT 
            ,P9.ZESTIMATE_LOWER_AMT
            ,P9.ZESTIMATE_UPPER_AMT
            ,P9.ZESTIMATE_DATE 
            ,P9.ZESTIMATE_RENTAL_AMT 
            ,P9.ZESTIMATE_RENTAL_LOWER_AMT
            ,P9.ZESTIMATE_RENTAL_UPPER_AMT 
            ,P9.ZESTIMATE_RENTAL_DATE
            ,P9.ZESTIMATE_FORECLOSURE_AMT
            ,P9.ZILLOW_URL 
            ,P9.ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE
            ,P9.ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS
            ,P9.ZILLOW_OFFMARKET_CORE_LOGIC
            ,P9.FEMA_ZONE_CODE
            ,P9.ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE
            ,P9.ZILLOW_OFFMARKET_LOCAL_NOISE_CODE 
            ,P9.ZESTIMATE_OFFMARKET_AMT
            ,P9.ZILLOW_OFFMARKET_QUANTARIUM
            ,P9.REALTOR_URL
            ,P9.ZILLOW_OFFMARKET_SCORE_CODE
            ,P9.ZILLOW_OFFMARKET_TOTAL_SCORE
            ,P9.ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE
            ,P9.ZILLOW_OFFMARKET_TRANSIT_SCORE
            ,P9.ZILLOW_OFFMARKET_WALK_SCORE
            ,P9.RENTAL_UPPER_AMT
            ,P9.RENTAL_LOWER_AMT
            ,P9.RENTAL_MEAN_AMT
            ,P9.RENTAL_FSD
            ,P9.FLOOD_RISK_CODE
            ,P9.FLOOD_ZONE_CODE
            ,P9.FLOOD_PANEL_NUMBER
            ,P9.CENSUS_BLOCK_GROUP
            ,P9.CENSUS_BLOCK
            ,P9.CENSUS_COUNTY_NAME
            ,P9.CENSUS_FIPS
            ,P9.CENSUS_MSA_NAME
            ,P9.CENSUS_MSA
            ,P9.CENSUS_TRACT
            ,P9.CENSUS_TRIBAL_LAND_NAME
            ,P9.AIR_CONDITIONING_TYPE
            ,P9.ATTIC_IND
            ,P9.BASEMENT_TYPE
            ,P9.BUILDING_SQUARE_FEET_HC	
            ,P9.BUILDING_CONDITION_SCORE
            ,P9.BUILDING_QUALITY_SCORE
            ,P9.CONSTRUCTION_TYPE
            ,P9.EXTERIOR_WALLS_TYPE	
            ,P9.FIREPLACE_IND
            ,P9.BATH_FULL_COUNT_HC
            ,P9.GARAGE_CAR_COUNT
            ,P9.GARAGE_TYPE
            ,P9.HEATING_SYSTEM_TYPE
            ,P9.HEATING_FUEL_TYPE
            ,P9.BUILDING_COUNT
            ,P9.STORIES_COUNT
            ,P9.BEDROOM_COUNT_HC
            ,P9.UNIT_COUNT
            ,P9.BATH_PARTIAL_COUNT_HC
            ,P9.POOL_IND 	
            ,P9.PROPERTY_TYPE_CODE	
            ,P9.ROOF_COVER_TYPE
            ,P9.ROOF_TYPE
            ,P9.PROPERTY_SITE_ACRES_COUNT
            ,P9.PROPERTY_STYLE_TYPE
            ,P9.BATH_TOTAL_COUNT_HC
            ,P9.ROOM_COUNT
            ,P9.SEWER_TYPE
            ,P9.SUBDIVISION_NAME
            ,P9.WATER_DELIVERY_TYPE
            ,P9.YEAR_BUILT_HC
            ,P9.ZONING_TYPE
            ,P9.ASSESSMENT_APN
            ,P9.ASSESSMENT_YEAR_HC
            ,P9.ASSESSMENT_TAX_YEAR_HC
            ,P9.ASSESSMENT_TOTAL_VALUE_HC
            ,P9.ASSESSMENT_TAX_AMT_HC
            ,P9.PROPERTY_VALUE_LOWER_AMT
            ,P9.PROPERTY_VALUE_UPPER_AMT
            ,P9.PROPERTY_VALUE_MEAN_AMT
            ,P9.LTV_AS_OF_MONTH
            ,P9.LTV_FSD 
            ,P9.IN_DEFAULT_IND
            ,P9.LAST_DEFAULT_DATE 
            ,P9.LTV_PCT_LOWER_AMT
            ,P9.LTV_PCT_MEAN_AMT
            ,P9.LTV_PCT_UPPER_AMT
            ,P9.LTV_PROPERTY_VALUE_LOWER_AMT
            ,P9.LTV_PROPERTY_VALUE_MEAN_AMT
            ,P9.LTV_PROPERTY_VALUE_UPPER_AMT
            ,P9.TOTAL_EQUITY_LOWER_AMT
            ,P9.TOTAL_EQUITY_MEAN_AMT
            ,P9.TOTAL_EQUITY_UPPER_AMT
            ,P9.TOTAL_LIEN_AMT
            ,P9.TOTAL_MONTHLY_PAYMENTS
            ,P9.TOTAL_NOTICE_IDS 
            ,P9.CURRENT_LIENS_INFO 
            ,P9.YEAR_BUILT_ML
            ,P9.ASSESSMENT_TAX_YEAR_ML
            ,P9.ASSESSMENT_TOTAL_VALUE_ML
            ,P9.ASSESSMENT_IMPROVEMENTS_VALUE
            ,P9.ASSESSMENT_LAND_VALUE
            ,P9.ASSESSMENT_IMPROVEMENTS_PCT           
            ,P9.ASSESSMENT_PREVIOUS_VALUE
            ,P9.BATH_TOTAL_COUNT_ML
            ,P9.BEDROOM_COUNT_ML
            ,P9.BUILDING_SQUARE_FEET_ML
            ,P9.ESTIMATED_VALUE
            ,P9.ESTIMATED_VALUE_MINIMUM
            ,P9.ESTIMATED_VALUE_MAXIMUM
            ,P9.ML_CONFIDENCE_SCORE
            ,P9.ML_VALUATION_DATE
            ,P9.BATH_PARTIAL_COUNT_ML
            ,P9.ETL_INSERTED_BY
            ,HS.ELEMENTARY_SCHOOL_SCORE 
            ,HS.MIDDLE_SCHOOL_SCORE 
            ,HS.HIGH_SCHOOL_SCORE
            ,GREATEST(P9.EFFECTIVE_FROM_DATE, NVL(HS.EFFECTIVE_FROM_DATE,'2000-01-01 00:00:00.000'))    AS EFFECTIVE_FROM_DATE
            ,LEAST(P9.EFFECTIVE_TO_DATE, NVL(HS.EFFECTIVE_TO_DATE,'9999-12-31 23:59:59.999'))           AS EFFECTIVE_TO_DATE
    FROM P9
    LEFT JOIN HS ON HS.FORMATTED_ADDRESS_ID = P9.FORMATTED_ADDRESS_ID 
            AND (HS.EFFECTIVE_FROM_DATE BETWEEN P9.EFFECTIVE_FROM_DATE AND P9.EFFECTIVE_TO_DATE OR HS.EFFECTIVE_TO_DATE BETWEEN P9.EFFECTIVE_FROM_DATE AND P9.EFFECTIVE_TO_DATE)
)
,P11 AS (
    SELECT P10.*
            ,AMI.GEOGRAPHY                                                                          AS AMI_GEOGRAPHY
            ,AMI.GINI                                                                               AS AMI_GINI
            ,AMI.INCLUDE_ZIP                                                                        AS AMI_INCLUDE_ZIP_IND
            ,AMI.MEDIAN_INCOME_HOUSEHOLDS                                                           AS AMI_MEDIAN_INCOME_HOUSEHOLDS
            ,AMI.MSA                                                                                AS AMI_MSA
            ,AMI.ZILLOW_RENT                                                                        AS AMI_ZILLOW_RENT
            ,TO_NUMBER((SELECT RVAL FROM ASSUMES WHERE CATG = 'Amortization (mths)'),38,0)          AS AMORTIZATION_MONTHS 
            ,TO_NUMBER((SELECT DVAL FROM ASSUMES WHERE CATG = 'Annual Vacanct Utilities'), 8, 2)    AS ANNUAL_VACANT_UTILITIES 
            ,TO_NUMBER((SELECT DVAL FROM ASSUMES WHERE CATG = 'Auction'), 8, 2)                     AS AUCTION 
            ,CT.COUNTY                                                                              AS COUNTY
            ,TO_NUMBER(TRIM(CT.AVG_RATE, '%') / 100, 18, 4)                                         AS COUNTY_AVG
            ,NVL(ST.TAX_RATE,1.5) / 100                                                             AS STATE_TAX_RATE
            ,NVL(COUNTY_AVG, STATE_TAX_RATE)                                                        AS EST_TAX_RATE
            ,CA._2019_EST_TRACT_MEDIAN_FAMILY_INCOME                                                AS EST_TRACT_MEDIAN_FAMILY_INCOME 
            ,NVL(AF.FLOOD_INSURANCE_RATE,0.0000)                                                    AS FLOOD_INSURANCE_RATE
            ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'HC:Z Rent Basis') / 100, 8, 4)  	    AS HC_Z_RENT_BASIS 
            ,TO_NUMBER(LTRIM(MSA.RATE, '$'), 8, 4)                                                  AS MSA_RATE
            ,RHB.AUCTION_PSF                                                                        AS REHAB_AUCTION_PSF_AMT
            ,RHB.MLS_PSF                                                                            AS REHAB_MLS_PSF_AMT
            ,ST.GROSS_YIELD                                                                         AS STATE_GROSS_YIELD
            ,NVL(ST.INSURANCE_RATE,0.3)                                                             AS STATE_INSURANCE_RATE
            ,TO_NUMBER((SELECT DVAL FROM ASSUMES WHERE UPPER(CATG) = 'TRADITIONAL'), 8, 2)          AS TRADITIONAL 
            ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Zillow Premium') / 100, 8, 4)        AS ZILLOW_PREMIUM
    FROM P10
    LEFT JOIN ADMIN.ZIP_CODE_AMI    AS AMI ON AMI.ZIP_CODE = P10.ZIP
    LEFT JOIN ADMIN.MSA             AS MSA ON UPPER(MSA.MSA) = UPPER(AMI.MSA) 
    LEFT JOIN ADMIN.COUNTY_TAX      AS CT  ON TRIM(UPPER(CT.COUNTY)) = P10.COUNTY_STATE
    LEFT JOIN ADMIN.STATE           AS ST  ON ST.STATE_CODE = P10.STATE_CODE
    LEFT JOIN ADMIN.CENSUS          AS CA  ON CA.FULL_TRACT = P10.CENSUS_TRACT 
    LEFT JOIN ADMIN.FLOOD_INSURANCE AS AF  ON AF.FLOOD_ZONE = P10.FLOOD_ZONE_CODE          
    LEFT JOIN ADMIN.REHAB_MATRIX    AS RHB ON RHB.YEAR_BUILT = NVL(P10.YEAR_BUILT_HC,P10.YEAR_BUILT_ML)
)
SELECT *
        ,EFFECTIVE_FROM_DATE                                                        AS ETL_INSERTED_DATE 
        ,IFF(EFFECTIVE_TO_DATE = '9999-12-31 23:59:59.999', TRUE, FALSE)            AS IS_CURRENT 
FROM P11
;

/*ROLLBACK*/
SELECT 1;