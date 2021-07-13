/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SRC_PROPERTY_ATTRIBUTES AS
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
SELECT SHA1(P.FORMATTED_ADDRESS_ID)                         AS PROPERTY_KEY 
        ,P.FORMATTED_ADDRESS_ID
        --Housecanary Detail
        ,HR.price_upr                                       AS RENTAL_UPPER_AMT
        ,HR.price_lwr                                       AS RENTAL_LOWER_AMT
        ,HR.price_mean                                      AS RENTAL_MEAN_AMT
        ,HR.fsd                                             AS RENTAL_FSD
        ,HF.flood_risk                                      AS FLOOD_RISK_CODE
        ,HF.zone                                            AS FLOOD_ZONE_CODE
        ,HF.panel_number                                    AS FLOOD_PANEL_NUMBER
        ,HC.block_group                                     AS CENSUS_BLOCK_GROUP
        ,HC.block                                           AS CENSUS_BLOCK
        ,HC.county_name                                     AS CENSUS_COUNTY_NAME
        ,HC.fips                                            AS CENSUS_FIPS
        ,HC.msa_name                                        AS CENSUS_MSA_NAME
        ,HC.msa                                             AS CENSUS_MSA
        ,HC.tract                                           AS CENSUS_TRACT
        ,HC.tribal_land                                     AS CENSUS_TRIBAL_LAND_NAME
        ,HD.property_air_conditioning                       AS AIR_CONDITIONING_TYPE
        ,CAST(HD.property_attic AS BOOLEAN)                 AS ATTIC_IND
        ,HD.property_basement                               AS BASEMENT_TYPE
        ,HD.property_building_area_sq_ft                    AS BUILDING_SQUARE_FEET_HC	
        ,HD.property_building_condition_score               AS BUILDING_CONDITION_SCORE
        ,HD.property_building_quality_score                 AS BUILDING_QUALITY_SCORE
        ,HD.property_construction_type                      AS CONSTRUCTION_TYPE
        ,HD.property_exterior_walls                         AS EXTERIOR_WALLS_TYPE	
        ,CAST(HD.property_fireplace AS BOOLEAN)             AS FIREPLACE_IND
        ,HD.property_full_bath_count                        AS BATH_FULL_COUNT_HC
        ,HD.property_garage_parking_of_cars                 AS GARAGE_CAR_COUNT
        ,HD.property_garage_type_parking                    AS GARAGE_TYPE
        ,HD.property_heating                                AS HEATING_SYSTEM_TYPE
        ,HD.property_heating_fuel_type                      AS HEATING_FUEL_TYPE
        ,HD.property_no_of_buildings                        AS BUILDING_COUNT
        ,HD.property_no_of_stories                          AS STORIES_COUNT
        ,HD.property_number_of_bedrooms                     AS BEDROOM_COUNT_HC
        ,HD.property_number_of_units                        AS UNIT_COUNT
        ,HD.property_partial_bath_count	                    AS BATH_PARTIAL_COUNT_HC
        ,CAST(HD.property_pool AS BOOLEAN)                  AS POOL_IND 	
        ,HD.property_property_type                          AS PROPERTY_TYPE_CODE	
        ,HD.property_roof_cover                             AS ROOF_COVER_TYPE
        ,HD.property_roof_type                              AS ROOF_TYPE
        ,HD.property_site_area_acres * 43560                AS LOT_SIZE
        ,HD.property_style                                  AS PROPERTY_STYLE_TYPE
        ,HD.property_total_bath_count                       AS BATH_TOTAL_COUNT_HC
        ,HD.property_total_number_of_rooms                  AS ROOM_COUNT
        ,HD.property_sewer                                  AS SEWER_TYPE
        ,HD.property_subdivision                            AS SUBDIVISION_NAME
        ,HD.property_water                                  AS WATER_DELIVERY_TYPE
        ,HD.property_year_built                             AS YEAR_BUILT_HC
        ,HD.property_zoning                                 AS ZONING_TYPE
        ,HD.assessment_apn                                  AS ASSESSMENT_APN
        ,HD.assessment_assessment_year                      AS ASSESSMENT_YEAR_HC
        ,HD.assessment_tax_year                             AS ASSESSMENT_TAX_YEAR_HC
        ,HD.assessment_total_assessed_value                 AS ASSESSMENT_TOTAL_VALUE_HC
        ,HD.assessment_tax_amount                           AS ASSESSMENT_TAX_AMT_HC
        ,HV.price_lwr                                       AS PROPERTY_VALUE_LOWER_AMT
        ,HV.price_upr                                       AS PROPERTY_VALUE_UPPER_AMT
        ,HV.price_mean                                      AS PROPERTY_VALUE_MEAN_AMT
        --Housecanary LTV
        ,HL.as_of_month                                     AS LTV_AS_OF_MONTH
        ,HL.fsd                                             AS LTV_FSD 
        ,HL.in_default                                      AS IN_DEFAULT_IND
        ,HL.last_default_date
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
        ,HL.total_notice_ids
        ,HL.CURRENT_LIENS_INFO 
        --Housecanary School
        ,HS.ELEMENTARY_SCHOOL_SCORE_AVG                     AS ELEMENTARY_SCHOOL_SCORE 
        ,HS.MIDDLE_SCHOOL_SCORE_AVG                         AS MIDDLE_SCHOOL_SCORE
        ,HS.HIGH_SCHOOL_SCORE_AVG                           AS HIGH_SCHOOL_SCORE 
        --Melissa
        ,ML.propertyuseinfo_yearbuilt                       AS YEAR_BUILT_ML
        ,ML.tax_yearassesed                                 AS ASSESSMENT_TAX_YEAR_ML
        ,ML.tax_assessedvaluetotal                          AS ASSESSMENT_TOTAL_VALUE_ML
        ,ML.tax_assessedvalueimprovements                   AS ASSESSMENT_IMPROVEMENTS_VALUE
        ,ML.tax_assessedvalueland                           AS ASSESSMENT_LAND_VALUE
        ,ML.tax_assessedimprovementsperc                    AS ASSESSMENT_IMPROVEMENTS_PCT           
        ,ML.tax_previousassesedvalue                        AS ASSESSMENT_PREVIOUS_VALUE
        ,ML.introominfo_bathcount                           AS BATH_TOTAL_COUNT_ML
        ,ML.introominfo_bedroomscount                       AS BEDROOM_COUNT_ML
        ,ML.propertysize_areabuilding                       AS BUILDING_SQUARE_FEET_ML
        ,ML.estimatedvalue_estimatedvalue                   AS ESTIMATED_VALUE
        ,ML.estimatedvalue_estimatedminvalue                AS ESTIMATED_VALUE_MINIMUM
        ,ML.estimatedvalue_estimatedmaxvalue                AS ESTIMATED_VALUE_MAXIMUM
        ,ML.estimatedvalue_confidancescore                  AS ML_CONFIDENCE_SCORE
        ,ML.estimatedvalue_valuationdate                    AS ML_VALUATION_DATE
        ,ML.introominfo_bathpartialcount::DECIMAL(4, 2)     AS BATH_PARTIAL_COUNT_ML
        --Zillow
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
        --Offmarket
        ,ZO.AIRPORT_NOISE                                   AS ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE
        ,ZO.COLLATERAL_ANALYTICS                            AS ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS
        ,ZO.CORE_LOGIC                                      AS ZILLOW_OFFMARKET_CORE_LOGIC
        ,ZO.FEMA_ZONE                                       AS FEMA_ZONE_CODE 
        ,ZO.FLOOD_FACTOR_SCORE                              AS ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE
        ,ZO.LOCAL_NOISE                                     AS ZILLOW_OFFMARKET_LOCAL_NOISE_CODE
        ,ZO.OFFMARKET_ZESTIMATE                             AS ZESTIMATE_OFFMARKET_AMT
        ,ZO.QUANTARIUM                                      AS ZILLOW_OFFMARKET_QUANTARIUM
        ,ZO.REALTOR_URL
        ,ZO.SCORE_TEXT                                      AS ZILLOW_OFFMARKET_SCORE_CODE 
        ,ZO.TOTAL_SCORE                                     AS ZILLOW_OFFMARKET_TOTAL_SCORE
        ,ZO.TRAFFIC_NOISE                                   AS ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE
        ,ZO.TRANSIT_SCORE                                   AS ZILLOW_OFFMARKET_TRANSIT_SCORE
        ,ZO.WALK_SCORE                                      AS ZILLOW_OFFMARKET_WALK_SCORE
        --Assumptions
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
        ,NVL(ST.TAX_RATE,1.5) / 100                                                             AS STATE_TAX_RATE   --NEEDED FOR EST_TAX_RATE
        ,NVL(COUNTY_AVG, STATE_TAX_RATE)                                                        AS EST_TAX_RATE
        ,CA._2019_EST_TRACT_MEDIAN_FAMILY_INCOME                                                AS EST_TRACT_MEDIAN_FAMILY_INCOME 
        ,NVL(AF.FLOOD_INSURANCE_RATE,0.0000)                                                    AS FLOOD_INSURANCE_RATE
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'HC:Z Rent Basis') / 100, 8, 4)       AS HC_Z_RENT_BASIS 
        ,TO_NUMBER(LTRIM(MSA.RATE, '$'), 8, 4)                                                  AS MSA_RATE
        ,RHB.AUCTION_PSF                                                                        AS REHAB_AUCTION_PSF_AMT
        ,RHB.MLS_PSF                                                                            AS REHAB_MLS_PSF_AMT
        ,ST.GROSS_YIELD                                                                         AS STATE_GROSS_YIELD
        ,NVL(ST.INSURANCE_RATE,0.3)                                                             AS STATE_INSURANCE_RATE
        ,TO_NUMBER((SELECT DVAL FROM ASSUMES WHERE UPPER(CATG) = 'TRADITIONAL'), 8, 2)          AS TRADITIONAL 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Zillow Premium') / 100, 8, 4)        AS ZILLOW_PREMIUM
        --Calculations
        ,CONCAT('https://www.google.com/maps/place/',CONCAT_WS('%20',REPLACE(p.street_address,' ','%20'), p.city, p.state_code, CAST(p.zip AS STRING))) AS GOOGLE_SEARCH_LINK
        --Audit
        ,NVL(HR.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_HR
        ,NVL(HF.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_HF
        ,NVL(HC.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_HC 
        ,NVL(HD.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_HD
        ,NVL(HV.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_HV
        ,NVL(HL.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_HL 
        ,NVL(ML.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_ML
        ,NVL(ZO.etl_inserted_date,'1900-01-01 00:00:00')    AS ETL_INSERTED_DATE_ZO 
        ,P.etl_inserted_date                                AS ETL_INSERTED_DATE_P
        ,TRUE                                               AS IS_CURRENT 
FROM DV_STAGE.VW_HUB_PROPERTY                     AS P
LEFT JOIN HOUSECANARY.RENTAL_VALUE                AS HR  ON HR.address_full = P.FORMATTED_ADDRESS_ID         AND HR.IS_CURRENT = TRUE  
LEFT JOIN HOUSECANARY.FLOOD                       AS HF  ON HF.address_full = P.FORMATTED_ADDRESS_ID         AND Hf.IS_CURRENT = TRUE
LEFT JOIN HOUSECANARY.CENSUS                      AS HC  ON HC.address_full = P.FORMATTED_ADDRESS_ID         AND HC.IS_CURRENT = TRUE 
LEFT JOIN HOUSECANARY.PROPERTY_DETAILS            AS HD  ON HD.address_full = P.FORMATTED_ADDRESS_ID         AND HD.IS_CURRENT = TRUE
LEFT JOIN HOUSECANARY.VALUE                       AS HV  ON HV.address_full = P.FORMATTED_ADDRESS_ID         AND HV.IS_CURRENT = TRUE 
LEFT JOIN HOUSECANARY.LTV_DETAILS                 AS HL  ON HL.address_full = P.FORMATTED_ADDRESS_ID         AND HL.IS_CURRENT = TRUE
LEFT JOIN HOUSECANARY.SCHOOL                      AS HS  ON HS.address_full = P.FORMATTED_ADDRESS_ID         AND HS.IS_CURRENT = TRUE
LEFT JOIN ZILLOW.ZESTIMATES                       AS ZI  ON ZI.address_full = P.FORMATTED_ADDRESS_ID         AND ZI.IS_CURRENT = TRUE 
LEFT JOIN OFFMARKET_ZESTIMATE.OFFMARKET_ZESTIMATE AS ZO  ON ZO.address_full_id = P.FORMATTED_ADDRESS_ID      AND ZO.IS_CURRENT = TRUE
LEFT JOIN MELISSA.LOOKUP_PROPERTY                 AS ML  ON ML.formatted_address_id = P.FORMATTED_ADDRESS_ID AND ML.IS_CURRENT = TRUE AND ML.INTROOMINFO_BATHPARTIALCOUNT < 10.0
LEFT JOIN ADMIN.ZIP_CODE_AMI                      AS AMI ON AMI.ZIP_CODE = P.ZIP
LEFT JOIN ADMIN.COUNTY_TAX                        AS CT  ON TRIM(UPPER(CT.COUNTY)) = CONCAT(TRIM(REPLACE(UPPER(P.COUNTY),'COUNTY','')), ' ', P.STATE_CODE)
LEFT JOIN ADMIN.STATE                             AS ST  ON ST.STATE_CODE = P.STATE_CODE
LEFT JOIN ADMIN.CENSUS                            AS CA  ON CA.FULL_TRACT = HC.TRACT 
LEFT JOIN ADMIN.FLOOD_INSURANCE                   AS AF  ON AF.FLOOD_ZONE = HF.ZONE          
LEFT JOIN ADMIN.MSA                               AS MSA ON UPPER(MSA.MSA) = UPPER(AMI.MSA) 
LEFT JOIN ADMIN.REHAB_MATRIX                      AS RHB ON RHB.YEAR_BUILT = NVL(HD.property_year_built,ML.propertyuseinfo_yearbuilt)
;

/*ROLLBACK*/
SELECT 1;