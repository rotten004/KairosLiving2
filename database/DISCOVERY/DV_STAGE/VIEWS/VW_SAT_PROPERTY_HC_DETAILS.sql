/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_PROPERTY_HC_DETAILS
AS
SELECT DISTINCT 
        NVL(CL.FORMATTED_ADDRESS, 'UNKNOWN')                AS FORMATTED_ADDRESS
        ,NVL(CL.ORIGINAL_ADDRESS_ID, 'UNKNOWN')             AS ORIGINAL_ADDRESS_ID 
        ,NVL(CL.FORMATTED_ADDRESS_ID, RV.ADDRESS_FULL)      AS FORMATTED_ADDRESS_ID
        ,RV.price_upr										AS RV_PRICE_UPR
        ,RV.price_lwr								        AS RV_PRICE_LWR
        ,RV.price_mean								        AS RV_PRICE_MEAN
        ,RV.fsd										        AS RV_FSD
        ,F.flood_risk								        AS FLOOD_RISK
        ,F.zone										        AS FLOOD_ZONE
        ,F.panel_number								        AS PANEL_NUMBER
        ,C.block_group								        AS CENSUS_BLOCK_GROUP
        ,C.block									        AS CENSUS_BLOCK
        ,C.county_name								        AS CENSUS_COUNTY_NAME
        ,C.fips										        AS CENSUS_FIPS
        ,C.msa_name									        AS CENSUS_MSA_NAME
        ,C.msa										        AS CENSUS_MSA
        ,C.tract									        AS CENSUS_TRACT
        ,C.tribal_land								        AS CENSUS_TRIBAL_LAND
        ,D.property_air_conditioning			            AS PROPERTY_AIR_CONDITIONING
        ,D.property_attic							        AS PROPERTY_ATTIC
        ,D.property_basement						        AS PROPERTY_BASEMENT
        ,D.property_building_area_sq_ft				        AS PROPERTY_SQFT
        ,D.property_building_condition_score	            AS PROPERTY_CONDITION_SCORE
        ,D.property_building_quality_score	                AS PROPERTY_QUALITY_SCORE
        ,D.property_construction_type 			            AS PROPERTY_CONSTRUCTION_TYPE
        ,D.property_exterior_walls					        AS PROPERTY_EXTERIOR_WALLS
        ,D.property_fireplace						        AS PROPERTY_FIREPLACE
        ,D.property_full_bath_count					        AS PROPERTY_FULL_BATH_COUNT
        ,D.property_garage_parking_of_cars	                AS PROPERTY_GARAGE_PARKING_OF_CARS
        ,D.property_garage_type_parking			            AS PROPERTY_GARAGE_TYPE_PARKING
        ,D.property_heating							        AS PROPERTY_HEATING
        ,D.property_heating_fuel_type				        AS PROPERTY_HEATING_FUEL_TYPE
        ,D.property_no_of_buildings   			            AS PROPERTY_NO_OF_BUILDINGS
        ,D.property_no_of_stories					        AS PROPERTY_NO_OF_STORIES
        ,D.property_number_of_bedrooms			            AS PROPERTY_NUMBER_OF_BEDROOMS
        ,D.property_number_of_units					        AS PROPERTY_NUMBER_OF_UNITS
        ,D.property_partial_bath_count			            AS PROPERTY_PARTIAL_BATH_COUNT
        ,D.property_pool							        AS PROPERTY_POOL
        ,D.property_property_type					        AS PROPERTY_TYPE
        ,D.property_roof_cover						        AS PROPERTY_ROOF_COVER
        ,D.property_roof_type						        AS PROPERTY_ROOF_TYPE
        ,D.property_site_area_acres					        AS PROPERTY_SITE_AREA_ACRES
        ,D.property_style							        AS PROPERTY_STYLE
        ,D.property_total_bath_count				        AS PROPERTY_TOTAL_BATH_COUNT
        ,D.property_total_number_of_rooms		            AS PROPERTY_TOTAL_NUMBER_OF_ROOMS
        ,D.property_sewer							        AS PROPERTY_SEWER
        ,D.property_subdivision						        AS PROPERTY_SUBDIVISION
        ,D.property_water							        AS PROPERTY_WATER
        ,D.property_year_built						        AS PROPERTY_YEAR_BUILT
        ,D.property_zoning							        AS PROPERTY_ZONING
        ,D.assessment_apn							        AS ASSESSMENT_APN
        ,D.assessment_assessment_year		                AS ASSESSMENT_YEAR
        ,D.assessment_tax_year				                AS ASSESSMENT_TAX_YEAR
        ,D.assessment_total_assessed_value                  AS ASSESSMENT_TOTAL_ASSESSED_VALUE
        ,D.assessment_tax_amount			                AS ASSESSMENT_TAX_AMOUNT
        ,V.price_lwr						                AS V_PRICE_LOWER
        ,V.price_upr						                AS V_PRICE_UPPER
        ,V.price_mean						                        AS V_PRICE_MEAN 
        ,CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::timestamp_ntz	AS ETL_INSERTED_DATE
        ,CURRENT_USER                 								AS ETL_INSERTED_BY
        ,TRUE														AS IS_CURRENT 
FROM HOUSECANARY.RENTAL_VALUE 		AS RV 
JOIN GOOGLE.CLEAN_ADDRESS 			AS CL ON CL.FORMATTED_ADDRESS_ID = RV.ADDRESS_FULL AND CL.IS_PROCESSED = TRUE
JOIN housecanary.flood 				AS F  ON F.address_full = RV.address_full AND F.is_current = TRUE
JOIN housecanary.census 			AS C  ON C.address_full = RV.address_full AND C.is_current = TRUE 
JOIN housecanary.property_details   AS D  ON D.address_full = RV.address_full AND D.is_current = TRUE
JOIN housecanary.value 				AS V  ON V.address_full = RV.address_full AND V.is_current = TRUE 
WHERE RV.IS_CURRENT = TRUE
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_hc_details 
AS
SELECT DISTINCT 
        COALESCE(CL.formatted_address, RV.address_full, 'UNKNOWN')                                          AS ADDRESS
        ,CL.original_address
        ,UPPER(REPLACE(TRIM(REPLACE(COALESCE(CL.formatted_address,address,'UNKNOWN'), ',', '')), ' ', '-'))	AS FORMATTED_ADDRESS
        ,RV.price_upr																						AS RV_PRICE_UPR
        ,RV.price_lwr								        AS RV_PRICE_LWR
        ,RV.price_mean								        AS RV_PRICE_MEAN
        ,RV.fsd										        AS RV_FSD
        ,F.flood_risk								        AS FLOOD_RISK
        ,F.zone										        AS FLOOD_ZONE
        ,F.panel_number								        AS PANEL_NUMBER
        ,C.block_group								        AS CENSUS_BLOCK_GROUP
        ,C.block									        AS CENSUS_BLOCK
        ,C.county_name								        AS CENSUS_COUNTY_NAME
        ,C.fips										        AS CENSUS_FIPS
        ,C.msa_name									        AS CENSUS_MSA_NAME
        ,C.msa										        AS CENSUS_MSA
        ,C.tract									        AS CENSUS_TRACT
        ,C.tribal_land								        AS CENSUS_TRIBAL_LAND
        ,D.property_air_conditioning			            AS PROPERTY_AIR_CONDITIONING
        ,D.property_attic							        AS PROPERTY_ATTIC
        ,D.property_basement						        AS PROPERTY_BASEMENT
        ,D.property_building_area_sq_ft				        AS PROPERTY_SQFT
        ,D.property_building_condition_score	            AS PROPERTY_CONDITION_SCORE
        ,D.property_building_quality_score	                AS PROPERTY_QUALITY_SCORE
        ,D.property_construction_type 			            AS PROPERTY_CONSTRUCTION_TYPE
        ,D.property_exterior_walls					        AS PROPERTY_EXTERIOR_WALLS
        ,D.property_fireplace						        AS PROPERTY_FIREPLACE
        ,D.property_full_bath_count					        AS PROPERTY_FULL_BATH_COUNT
        ,D.property_garage_parking_of_cars	                AS PROPERTY_GARAGE_PARKING_OF_CARS
        ,D.property_garage_type_parking			            AS PROPERTY_GARAGE_TYPE_PARKING
        ,D.property_heating							        AS PROPERTY_HEATING
        ,D.property_heating_fuel_type				        AS PROPERTY_HEATING_FUEL_TYPE
        ,D.property_no_of_buildings   			            AS PROPERTY_NO_OF_BUILDINGS
        ,D.property_no_of_stories					        AS PROPERTY_NO_OF_STORIES
        ,D.property_number_of_bedrooms			            AS PROPERTY_NUMBER_OF_BEDROOMS
        ,D.property_number_of_units					        AS PROPERTY_NUMBER_OF_UNITS
        ,D.property_partial_bath_count			            AS PROPERTY_PARTIAL_BATH_COUNT
        ,D.property_pool							        AS PROPERTY_POOL
        ,D.property_property_type					        AS PROPERTY_TYPE
        ,D.property_roof_cover						        AS PROPERTY_ROOF_COVER
        ,D.property_roof_type						        AS PROPERTY_ROOF_TYPE
        ,D.property_site_area_acres					        AS PROPERTY_SITE_AREA_ACRES
        ,D.property_style							        AS PROPERTY_STYLE
        ,D.property_total_bath_count				        AS PROPERTY_TOTAL_BATH_COUNT
        ,D.property_total_number_of_rooms		            AS PROPERTY_TOTAL_NUMBER_OF_ROOMS
        ,D.property_sewer							        AS PROPERTY_SEWER
        ,D.property_subdivision						        AS PROPERTY_SUBDIVISION
        ,D.property_water							        AS PROPERTY_WATER
        ,D.property_year_built						        AS PROPERTY_YEAR_BUILT
        ,D.property_zoning							        AS PROPERTY_ZONING
        ,D.assessment_apn							        AS ASSESSMENT_APN
        ,D.assessment_assessment_year		                AS ASSESSMENT_YEAR
        ,D.assessment_tax_year				                AS ASSESSMENT_TAX_YEAR
        ,D.assessment_total_assessed_value                  AS ASSESSMENT_TOTAL_ASSESSED_VALUE
        ,D.assessment_tax_amount			                AS ASSESSMENT_TAX_AMOUNT
        ,V.price_lwr						                AS V_PRICE_LOWER
        ,V.price_upr						                AS V_PRICE_UPPER
        ,V.price_mean						                        AS V_PRICE_MEAN 
        ,CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::timestamp_ntz	AS ETL_INSERTED_DATE
        ,CURRENT_USER                 								AS ETL_INSERTED_BY
        ,TRUE														AS IS_CURRENT 
FROM google.clean_address 			AS CL 
JOIN housecanary.rental_value 		AS RV ON TRIM(UPPER(REPLACE(REPLACE(CL.formatted_address,',',''),' ','-'))) = TRIM(UPPER(REPLACE(RV.address_full, ' ', '-'))) AND RV.is_current = TRUE
JOIN housecanary.flood 				AS F  ON RV.address_full = F.address_full AND F.is_current = TRUE
JOIN housecanary.census 			AS C  ON RV.address_full = C.address_full AND C.is_current = TRUE 
JOIN housecanary.property_details   AS D  ON RV.address_full = D.address_full AND D.is_current = TRUE
JOIN housecanary.value 				AS V  ON RV.address_full = V.address_full AND V.is_current = TRUE 
WHERE CL.is_current = TRUE AND CL.is_processed = TRUE
;