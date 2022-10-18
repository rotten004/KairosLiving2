/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SRC_PROPERTY_ATTRIBUTES AS 
SELECT SHA1(P.FORMATTED_ADDRESS_ID)                         AS PROPERTY_KEY 
        ,P.FORMATTED_ADDRESS_ID
        --Housecanary Flood
        ,HF.panel_number                                    AS FLOOD_PANEL_NUMBER
        ,HF.flood_risk                                      AS FLOOD_RISK_CODE
        ,HF.zone                                            AS FLOOD_ZONE_CODE
        --Housecanary Census
        ,HC.block                                           AS BLOCK_HC
        ,HC.block_group                                     AS BLOCK_GROUP_HC
        ,HC.county_name                                     AS COUNTY_NAME_HC
        ,HC.fips                                            AS FIPS_HC
        ,HC.msa                                             AS MSA_HC
        ,HC.msa_name                                        AS MSA_NAME_HC
        ,HC.tract                                           AS TRACT_HC
        ,HC.tribal_land                                     AS TRIBAL_LAND_NAME_HC
        --Housecanary Detail
        ,HD.property_air_conditioning                       AS AIR_CONDITIONING_TYPE
        ,HD.assessment_apn                                  AS ASSESSMENT_APN_HC 
        ,HD.assessment_tax_amount                           AS ASSESSMENT_TAX_AMT_HC
        ,HD.assessment_tax_year                             AS ASSESSMENT_TAX_YEAR_HC
        ,HD.assessment_total_assessed_value                 AS ASSESSMENT_TOTAL_VALUE_HC
        ,HD.assessment_assessment_year                      AS ASSESSMENT_YEAR_HC
        ,CAST(HD.property_attic AS BOOLEAN)                 AS ATTIC_IND
        ,HD.property_basement                               AS BASEMENT_TYPE
        ,HD.property_number_of_bedrooms                     AS BEDROOM_COUNT_HC
        ,HD.property_full_bath_count                        AS BATH_FULL_COUNT_HC
        ,HD.property_partial_bath_count	                    AS BATH_PARTIAL_COUNT_HC
        ,HD.property_total_bath_count                       AS BATH_TOTAL_COUNT_HC
        ,HD.property_no_of_buildings                        AS BUILDING_COUNT_HC
        ,HD.property_building_area_sq_ft                    AS BUILDING_SQUARE_FEET_HC	
        ,HD.property_construction_type                      AS CONSTRUCTION_TYPE
        ,HD.property_exterior_walls                         AS EXTERIOR_WALLS_TYPE	
        ,CAST(HD.property_fireplace AS BOOLEAN)             AS FIREPLACE_IND
        ,HD.property_garage_parking_of_cars                 AS GARAGE_CAR_COUNT_HC
        ,HD.property_garage_type_parking                    AS GARAGE_TYPE_HC
        ,HD.property_heating_fuel_type                      AS HEATING_FUEL_TYPE
        ,HD.property_heating                                AS HEATING_SYSTEM_TYPE
        ,HD.property_site_area_acres                        AS LOT_SIZE_ACRES_HC 
        ,HD.property_site_area_acres * 43560                AS LOT_SIZE_SQUARE_FEET_HC 
        ,CAST(HD.property_pool AS BOOLEAN)                  AS POOL_IND_HC 	
        ,HD.property_building_condition_score::STRING       AS PROPERTY_CONDITION_HC
        ,HD.property_building_quality_score::STRING         AS PROPERTY_QUALITY_HC
        ,HD.property_style                                  AS PROPERTY_STYLE_TYPE
        ,HD.property_property_type                          AS PROPERTY_TYPE_CODE	
        ,HD.property_roof_cover                             AS ROOF_COVER_TYPE
        ,HD.property_roof_type                              AS ROOF_TYPE
        ,HD.property_total_number_of_rooms                  AS ROOM_COUNT
        ,HD.property_sewer                                  AS SEWER_TYPE_HC
        ,HD.property_no_of_stories                          AS STORIES_COUNT
        ,HD.property_subdivision                            AS SUBDIVISION_NAME
        ,HD.property_water                                  AS WATER_DELIVERY_TYPE_HC 
        ,HD.property_number_of_units                        AS UNIT_COUNT
        ,HD.property_year_built                             AS YEAR_BUILT_HC
        ,HD.property_zoning                                 AS ZONING_TYPE
        --Housecanary LTV
        ,HL.CURRENT_LIENS_INFO                              AS CURRENT_LIENS_INFO  
        ,HL.in_default                                      AS IN_DEFAULT_IND
        ,HL.as_of_month                                     AS LTV_AS_OF_MONTH
        ,HL.fsd                                             AS LTV_FSD 
        ,HL.last_default_date                               AS LAST_DEFAULT_DATE 
        ,HL.ltv_lwr                                         AS LTV_PCT_LOWER_AMT
        ,HL.ltv_mean                                        AS LTV_PCT_MEAN_AMT
        ,HL.ltv_upr                                         AS LTV_PCT_UPPER_AMT
        ,HL.property_value_lwr                              AS LTV_PROPERTY_VALUE_LOWER_AMT
        ,HL.property_value_mean                             AS LTV_PROPERTY_VALUE_MEAN_AMT
        ,HL.property_value_upr                              AS LTV_PROPERTY_VALUE_UPPER_AMT
        ,HL.total_equity_lwr                                AS TOTAL_EQUITY_LOWER_AMT
        ,HL.total_equity_mean                               AS TOTAL_EQUITY_MEAN_AMT
        ,HL.total_equity_upr                                AS TOTAL_EQUITY_UPPER_AMT
        ,HL.total_lien                                      AS TOTAL_LIEN_AMT
        ,HL.total_monthly_payments                          AS TOTAL_MONTHLY_PAYMENTS
        ,HL.total_notice_ids                                AS TOTAL_NOTICE_IDS 
        --Housecanary Rental
        ,HR.fsd                                             AS RENTAL_FSD
        ,HR.price_lwr                                       AS RENTAL_LOWER_AMT
        ,HR.price_mean                                      AS RENTAL_MEAN_AMT
        ,HR.price_upr                                       AS RENTAL_UPPER_AMT
        --Housecanary School
        ,HS.ELEMENTARY_SCHOOL_SCORE_AVG                     AS ELEMENTARY_SCHOOL_SCORE 
        ,HS.MIDDLE_SCHOOL_SCORE_AVG                         AS MIDDLE_SCHOOL_SCORE
        ,HS.HIGH_SCHOOL_SCORE_AVG                           AS HIGH_SCHOOL_SCORE 
        --Housecanary Value
        ,HV.price_lwr                                       AS PROPERTY_VALUE_LOWER_AMT
        ,HV.price_mean                                      AS PROPERTY_VALUE_MEAN_AMT
        ,HV.price_upr                                       AS PROPERTY_VALUE_UPPER_AMT
        --Housecanary Sales History
        ,HH.sale_amount                                     AS LAST_SALE_AMOUNT
        ,HH.record_date                                     AS LAST_SALE_DATE 
        ,HH.grantee_1                                       AS LAST_SALE_GRANTEE_1
        ,HH.grantee_1_forenames                             AS LAST_SALE_GRANTEE_1_FORENAMES 
        ,HH.grantee_2                                       AS LAST_SALE_GRANTEE_2
        ,HH.grantee_2_forenames                             AS LAST_SALE_GRANTEE_2_FORENAMES 
        ,HH.grantor_1                                       AS LAST_SALE_GRANTOR_1
        ,HH.grantor_1_forenames                             AS LAST_SALE_GRANTOR_1_FORENAMES 
        ,HH.grantor_2                                       AS LAST_SALE_GRANTOR_2
        ,HH.grantor_2_forenames                             AS LAST_SALE_GRANTOR_2_FORENAMES 
        ,HH.event_type                                      AS LAST_SALE_TYPE 
        --Melissa
        ,ML.tax_yearassesed                                 AS ASSESSMENT_TAX_YEAR_ML
        ,ML.tax_assessedvaluetotal                          AS ASSESSMENT_TOTAL_VALUE_ML
        ,ML.tax_assessedvalueimprovements                   AS ASSESSMENT_IMPROVEMENTS_VALUE
        ,ML.tax_assessedvalueland                           AS ASSESSMENT_LAND_VALUE
        ,ML.tax_assessedimprovementsperc                    AS ASSESSMENT_IMPROVEMENTS_PCT           
        ,ML.tax_previousassesedvalue                        AS ASSESSMENT_PREVIOUS_VALUE
        ,ML.estimatedvalue_confidancescore                  AS CONFIDENCE_SCORE_ML
        ,ML.introominfo_bathpartialcount::DECIMAL(4, 2)     AS BATH_PARTIAL_COUNT_ML
        ,ML.introominfo_bathcount                           AS BATH_TOTAL_COUNT_ML
        ,ML.introominfo_bedroomscount                       AS BEDROOM_COUNT_ML
        ,ML.propertysize_areabuilding                       AS BUILDING_SQUARE_FEET_ML
        ,ML.estimatedvalue_estimatedvalue                   AS ESTIMATED_VALUE
        ,ML.estimatedvalue_estimatedminvalue                AS ESTIMATED_VALUE_MINIMUM
        ,ML.estimatedvalue_estimatedmaxvalue                AS ESTIMATED_VALUE_MAXIMUM
        ,ML.estimatedvalue_valuationdate                    AS VALUATION_DATE_ML
        ,ML.propertyuseinfo_yearbuilt                       AS YEAR_BUILT_ML
        --Zillow Zestimate 
        ,ZI.ZPID                                            AS ZILLOW_ID 
        ,ZI.COORDINATES                                     AS ZILLOW_COORDINATES
        ,ZI.ZESTIMATE                                       AS ZESTIMATE_AMT
        ,ZI.ZEST_LOWER                                      AS ZESTIMATE_LOWER_AMT
        ,ZI.ZEST_UPPER                                      AS ZESTIMATE_UPPER_AMT
        ,ZI.ZEST_DATE                                       AS ZESTIMATE_DATE
        ,ZI.RENTAL_ZESTIMATE                                AS ZESTIMATE_RENTAL_AMT
        ,ZI.RENTAL_LOWER                                    AS ZESTIMATE_RENTAL_LOWER_AMT
        ,ZI.RENTAL_UPPER                                    AS ZESTIMATE_RENTAL_UPPER_AMT
        ,ZI.RENTAL_DATE                                     AS ZESTIMATE_RENTAL_DATE
        ,ZI.FORECLOSURE_ZESTIMATE                           AS ZESTIMATE_FORECLOSURE_AMT
        ,ZI.ZILLOW_URL
        ,ZI.FORECAST_STD_DEVIATION                          AS ZESTIMATE_FORECAST_STD_DEVIATION 
        ,ZI.MINUS_30                                        AS ZESTIMATE_MINUS_30 
        --Zillow Offmarket
        ,ZO.AIRPORT_NOISE                                   AS ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE
        ,ZO.COLLATERAL_ANALYTICS                            AS ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS
        ,ZO.CORE_LOGIC                                      AS ZILLOW_OFFMARKET_CORE_LOGIC
        ,ZO.FEMA_ZONE                                       AS FEMA_ZONE_CODE 
        ,ZO.FLOOD_FACTOR_SCORE                              AS ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE
        ,ZO.HOME_STATUS                                     AS ZILLOW_OFFMARKET_HOME_STATUS 
        ,ZO.LOCAL_NOISE                                     AS ZILLOW_OFFMARKET_LOCAL_NOISE_CODE
        ,ZO.OFFMARKET_ZESTIMATE                             AS ZESTIMATE_OFFMARKET_AMT
        ,ZO.QUANTARIUM                                      AS ZILLOW_OFFMARKET_QUANTARIUM
        ,ZO.REALTOR_URL                                     AS REALTOR_URL 
        ,ZO.SCORE_TEXT                                      AS ZILLOW_OFFMARKET_SCORE_CODE 
        ,ZO.TOTAL_SCORE                                     AS ZILLOW_OFFMARKET_TOTAL_SCORE
        ,ZO.TRAFFIC_NOISE                                   AS ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE
        ,ZO.TRANSIT_SCORE                                   AS ZILLOW_OFFMARKET_TRANSIT_SCORE
        ,ZO.WALK_SCORE                                      AS ZILLOW_OFFMARKET_WALK_SCORE
        --Zillow Public Parcel 
        ,ZP.ASSESSMENT_APN                                  AS ASSESSMENT_APN_ZP                                              
        ,ZP.BATH_FULL_COUNT                                 AS BATH_FULL_COUNT_ZP
        ,ZP.BATH_1Q_COUNT                                   AS BATH_1Q_COUNT_ZP
        ,ZP.BATH_HALF_COUNT                                 AS BATH_HALF_COUNT_ZP
        ,ZP.BATH_3Q_COUNT                                   AS BATH_3Q_COUNT_ZP
        ,ZP.BATH_TOTAL_COUNT                                AS BATH_TOTAL_COUNT_ZP
        ,ZP.BEDROOM_COUNT                                   AS BEDROOM_COUNT_ZP
        ,ZP.BUILDING_COUNT                                  AS BUILDING_COUNT_ZP 
        ,ZP.BUILDING_SQUARE_FEET                            AS BUILDING_SQUARE_FEET_ZP 
        ,ZP.CALCULATED_SQUARE_FEET                          AS CALCULATED_SQUARE_FEET
        ,ZP.COUNTY_NAME                                     AS COUNTY_NAME_ZP 
        ,ZP.GARAGE_CAR_COUNT                                AS GARAGE_CAR_COUNT_ZP
        ,ZP.GARAGE_TYPE                                     AS GARAGE_TYPE_ZP 
        ,ZP.LAND_USE_DESC                                   AS LAND_USE_DESC 
        ,ZP.LOT_SIZE_ACRES                                  AS LOT_SIZE_ACRES_ZP
        ,ZP.LOT_SIZE_SQUARE_FEET                            AS LOT_SIZE_SQUARE_FEET_ZP 
        ,ZP.OCCUPANCY_STATUS                                AS OCCUPANCY_STATUS 
        ,ZP.OWNER_NAMES                                     AS OWNER_NAMES 
        ,ZP.POOL_IND                                        AS POOL_IND_ZP
        ,ZP.PROPERTY_CONDITION                              AS PROPERTY_CONDITION_ZP
        ,ZP.PROPERTY_QUALITY                                AS PROPERTY_QUALITY_ZP 
        ,ZP.SEWER_TYPE                                      AS SEWER_TYPE_ZP 
        ,ZP.WATER_TYPE                                      AS WATER_DELIVERY_TYPE_ZP 
        ,ZP.YEAR_BUILT                                      AS YEAR_BUILT_ZP 
        --Assumptions
        ,AMI.GEOGRAPHY                                      AS AMI_GEOGRAPHY
        ,AMI.GINI                                           AS AMI_GINI
        ,AMI.INCLUDE_ZIP                                    AS AMI_INCLUDE_ZIP_IND
        ,AMI.MEDIAN_INCOME_HOUSEHOLDS                       AS AMI_MEDIAN_INCOME_HOUSEHOLDS
        ,AMI.MSA                                            AS MSA_AMI
        ,AMI.ZILLOW_RENT                                    AS AMI_ZILLOW_RENT
        ,CT.COUNTY                                          AS COUNTY_NAME_CT 
        ,TO_NUMBER(TRIM(CT.AVG_RATE, '%') / 100, 18, 4)     AS COUNTY_AVG
        ,NVL(ST.TAX_RATE,1.5) / 100                         AS STATE_TAX_RATE   --NEEDED FOR EST_TAX_RATE
        ,NVL(COUNTY_AVG, STATE_TAX_RATE)                    AS EST_TAX_RATE
        ,CA._2019_EST_TRACT_MEDIAN_FAMILY_INCOME            AS EST_TRACT_MEDIAN_FAMILY_INCOME 
        ,NVL(AF.FLOOD_INSURANCE_RATE,0.0000)                AS FLOOD_INSURANCE_RATE
        ,TO_NUMBER(LTRIM(MSA.RATE, '$'), 8, 4)              AS MSA_RATE
        ,RHB.AUCTION_PSF                                    AS REHAB_AUCTION_PSF_AMT
        ,RHB.MLS_PSF                                        AS REHAB_MLS_PSF_AMT
        ,ST.GROSS_YIELD                                     AS STATE_GROSS_YIELD
        ,NVL(ST.INSURANCE_RATE,0.3)                         AS STATE_INSURANCE_RATE
        --Calculations
        ,CONCAT('https://www.google.com/maps/place/',CONCAT_WS('%20',REPLACE(p.street_address,' ','%20'), p.city, p.state_code, CAST(p.zip AS STRING))) 
                                                            AS GOOGLE_SEARCH_LINK
        --Audit
        ,NVL(HR.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_HR
        ,NVL(HF.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_HF
        ,NVL(HC.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_HC 
        ,NVL(HD.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_HD
        ,NVL(HV.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_HV
        ,NVL(HL.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_HL 
        ,NVL(ML.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_ML
        ,NVL(ZI.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_ZI 
        ,NVL(ZO.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_ZO 
        ,NVL(ZP.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_ZP 
        ,P.etl_inserted_date                                AS ETL_INSERTED_DATE_P
        ,TRUE                                               AS IS_CURRENT 
FROM DV_STAGE.VW_HUB_PROPERTY           AS P
LEFT JOIN HOUSECANARY.CENSUS            AS HC  ON HC.address_full = P.FORMATTED_ADDRESS_ID         AND HC.IS_CURRENT = TRUE 
LEFT JOIN HOUSECANARY.FLOOD             AS HF  ON HF.address_full = P.FORMATTED_ADDRESS_ID         AND Hf.IS_CURRENT = TRUE
LEFT JOIN HOUSECANARY.LTV_DETAILS       AS HL  ON HL.address_full = P.FORMATTED_ADDRESS_ID         AND HL.IS_CURRENT = TRUE
LEFT JOIN HOUSECANARY.PROPERTY_DETAILS  AS HD  ON HD.address_full = P.FORMATTED_ADDRESS_ID         AND HD.IS_CURRENT = TRUE
LEFT JOIN HOUSECANARY.RENTAL_VALUE      AS HR  ON HR.address_full = P.FORMATTED_ADDRESS_ID         AND HR.IS_CURRENT = TRUE  
LEFT JOIN HOUSECANARY.SALES_HISTORY     AS HH  ON HH.address_full = P.FORMATTED_ADDRESS_ID         AND HH.IS_CURRENT = TRUE
LEFT JOIN HOUSECANARY.SCHOOL            AS HS  ON HS.address_full = P.FORMATTED_ADDRESS_ID         AND HS.IS_CURRENT = TRUE
LEFT JOIN HOUSECANARY.VALUE             AS HV  ON HV.address_full = P.FORMATTED_ADDRESS_ID         AND HV.IS_CURRENT = TRUE 
LEFT JOIN MELISSA.LOOKUP_PROPERTY       AS ML  ON ML.formatted_address_id = P.FORMATTED_ADDRESS_ID AND ML.IS_CURRENT = TRUE AND ML.INTROOMINFO_BATHPARTIALCOUNT < 10.0
LEFT JOIN ZILLOW.OFFMARKET              AS ZO  ON ZO.address_full_id = P.FORMATTED_ADDRESS_ID      AND ZO.IS_CURRENT = TRUE
LEFT JOIN ZILLOW.PUBLIC_PARCEL          AS ZP  ON ZP.address_full = P.FORMATTED_ADDRESS_ID         AND ZP.IS_CURRENT = TRUE
LEFT JOIN ZILLOW.ZESTIMATES             AS ZI  ON ZI.address_full = P.FORMATTED_ADDRESS_ID         AND ZI.IS_CURRENT = TRUE 
LEFT JOIN RAW_ADMIN.ZIP_CODE_AMI        AS AMI ON AMI.ZIP_CODE = P.ZIP                             AND AMI.IS_CURRENT = TRUE AND AMI.IS_ACTIVE = TRUE 
LEFT JOIN RAW_ADMIN.COUNTY_TAX          AS CT  ON TRIM(UPPER(CT.COUNTY)) = CONCAT(TRIM(REPLACE(UPPER(P.COUNTY),'COUNTY','')), ' ', P.STATE_CODE) AND CT.IS_CURRENT = TRUE AND CT.IS_ACTIVE = TRUE
LEFT JOIN RAW_ADMIN.STATE               AS ST  ON ST.STATE_CODE = P.STATE_CODE                     AND ST.IS_CURRENT = TRUE AND ST.IS_ACTIVE = TRUE
LEFT JOIN RAW_ADMIN.CENSUS              AS CA  ON CA.FULL_TRACT = HC.TRACT                         AND CA.IS_CURRENT = TRUE AND CA.IS_ACTIVE = TRUE
LEFT JOIN RAW_ADMIN.FLOOD_INSURANCE     AS AF  ON AF.FLOOD_ZONE = HF.ZONE                          AND AF.IS_CURRENT = TRUE AND AF.IS_ACTIVE = TRUE
LEFT JOIN RAW_ADMIN.MSA                 AS MSA ON UPPER(MSA.MSA) = UPPER(AMI.MSA)                  AND MSA.IS_CURRENT = TRUE AND MSA.IS_ACTIVE = TRUE
LEFT JOIN RAW_ADMIN.REHAB_MATRIX        AS RHB ON RHB.YEAR_BUILT = NVL(HD.property_year_built,ML.propertyuseinfo_yearbuilt) AND RHB.IS_CURRENT = TRUE AND RHB.IS_ACTIVE = TRUE
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV_STAGE.VW_SRC_PROPERTY_ATTRIBUTES;