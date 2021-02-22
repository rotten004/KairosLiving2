/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_PROPERTY_HC_DETAILS
AS
SELECT DISTINCT 
        CL.FORMATTED_ADDRESS_ID
        ,RV.price_upr										AS RV_PRICE_UPR
        ,RV.price_lwr								        AS RV_PRICE_LWR
        ,RV.price_mean								        AS RV_PRICE_MEAN
        ,RV.fsd										        AS RV_FSD
        ,F.flood_risk
        ,F.zone										        AS FLOOD_ZONE
        ,F.panel_number
        ,C.block_group								        AS CENSUS_BLOCK_GROUP
        ,C.block									        AS CENSUS_BLOCK
        ,C.county_name								        AS CENSUS_COUNTY_NAME
        ,C.fips										        AS CENSUS_FIPS
        ,C.msa_name									        AS CENSUS_MSA_NAME
        ,C.msa										        AS CENSUS_MSA
        ,C.tract									        AS CENSUS_TRACT
        ,C.tribal_land								        AS CENSUS_TRIBAL_LAND
        ,D.property_air_conditioning
        ,D.property_attic	
        ,D.property_basement
        ,D.property_building_area_sq_ft	
        ,D.property_building_condition_score
        ,D.property_building_quality_score
        ,D.property_construction_type 
        ,D.property_exterior_walls	
        ,D.property_fireplace
        ,D.property_full_bath_count
        ,D.property_garage_parking_of_cars
        ,D.property_garage_type_parking	
        ,D.property_heating		
        ,D.property_heating_fuel_type
        ,D.property_no_of_buildings  
        ,D.property_no_of_stories
        ,D.property_number_of_bedrooms	
        ,D.property_number_of_units		
        ,D.property_partial_bath_count	
        ,D.property_pool	
        ,D.property_property_type	
        ,D.property_roof_cover	
        ,D.property_roof_type	
        ,D.property_site_area_acres	
        ,D.property_style			
        ,D.property_total_bath_count
        ,D.property_total_number_of_rooms		
        ,D.property_sewer		
        ,D.property_subdivision		
        ,D.property_water		
        ,D.property_year_built	
        ,D.property_zoning		
        ,D.assessment_apn		
        ,D.assessment_assessment_year
        ,D.assessment_tax_year		
        ,D.assessment_total_assessed_value 
        ,D.assessment_tax_amount	
        ,V.price_lwr						                        AS V_PRICE_LOWER
        ,V.price_upr						                        AS V_PRICE_UPPER
        ,V.price_mean						                        AS V_PRICE_MEAN 
        ,GREATEST(rv.etl_inserted_date, f.etl_inserted_date, c.etl_inserted_date, d.etl_inserted_date, v.etl_inserted_date) AS ETL_INSERTED_DATE
        ,CURRENT_USER                 								AS ETL_INSERTED_BY
        ,TRUE														AS IS_CURRENT 
FROM HOUSECANARY.RENTAL_VALUE 		AS RV 
JOIN DV_STAGE.VW_HUB_PROPERTY 		AS CL ON CL.FORMATTED_ADDRESS_ID = RV.ADDRESS_FULL 
JOIN housecanary.flood 				AS F  ON F.address_full = RV.address_full AND F.is_current = TRUE
JOIN housecanary.census 			AS C  ON C.address_full = RV.address_full AND C.is_current = TRUE 
JOIN housecanary.property_details   AS D  ON D.address_full = RV.address_full AND D.is_current = TRUE
JOIN housecanary.value 				AS V  ON V.address_full = RV.address_full AND V.is_current = TRUE 
WHERE RV.IS_CURRENT = TRUE AND RV.ADDRESS_FULL <> 'UNKNOWN' 
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_PROPERTY_HC_DETAILS
AS
SELECT DISTINCT 
        NVL(CL.FORMATTED_ADDRESS_ID, RV.ADDRESS_FULL)       AS FORMATTED_ADDRESS_ID
        ,NVL(CL.FORMATTED_ADDRESS, 'UNKNOWN')               AS FORMATTED_ADDRESS
        ,NVL(CL.FORMATTED_ADDRESS_ID, 'UNKNOWN')            AS ORIGINAL_ADDRESS_ID 
        ,RV.price_upr										AS RV_PRICE_UPR
        ,RV.price_lwr								        AS RV_PRICE_LWR
        ,RV.price_mean								        AS RV_PRICE_MEAN
        ,RV.fsd										        AS RV_FSD
        ,F.flood_risk
        ,F.zone										        AS FLOOD_ZONE
        ,F.panel_number
        ,C.block_group								        AS CENSUS_BLOCK_GROUP
        ,C.block									        AS CENSUS_BLOCK
        ,C.county_name								        AS CENSUS_COUNTY_NAME
        ,C.fips										        AS CENSUS_FIPS
        ,C.msa_name									        AS CENSUS_MSA_NAME
        ,C.msa										        AS CENSUS_MSA
        ,C.tract									        AS CENSUS_TRACT
        ,C.tribal_land								        AS CENSUS_TRIBAL_LAND
        ,D.property_air_conditioning
        ,D.property_attic	
        ,D.property_basement
        ,D.property_building_area_sq_ft	
        ,D.property_building_condition_score
        ,D.property_building_quality_score
        ,D.property_construction_type 
        ,D.property_exterior_walls	
        ,D.property_fireplace
        ,D.property_full_bath_count
        ,D.property_garage_parking_of_cars
        ,D.property_garage_type_parking	
        ,D.property_heating		
        ,D.property_heating_fuel_type
        ,D.property_no_of_buildings  
        ,D.property_no_of_stories
        ,D.property_number_of_bedrooms	
        ,D.property_number_of_units		
        ,D.property_partial_bath_count	
        ,D.property_pool	
        ,D.property_property_type	
        ,D.property_roof_cover	
        ,D.property_roof_type	
        ,D.property_site_area_acres	
        ,D.property_style			
        ,D.property_total_bath_count
        ,D.property_total_number_of_rooms		
        ,D.property_sewer		
        ,D.property_subdivision		
        ,D.property_water		
        ,D.property_year_built	
        ,D.property_zoning		
        ,D.assessment_apn		
        ,D.assessment_assessment_year
        ,D.assessment_tax_year		
        ,D.assessment_total_assessed_value 
        ,D.assessment_tax_amount	
        ,V.price_lwr						                        AS V_PRICE_LOWER
        ,V.price_upr						                        AS V_PRICE_UPPER
        ,V.price_mean						                        AS V_PRICE_MEAN 
        ,GREATEST(rv.etl_inserted_date, f.etl_inserted_date, c.etl_inserted_date, d.etl_inserted_date, v.etl_inserted_date) AS ETL_INSERTED_DATE
        ,CURRENT_USER                 								AS ETL_INSERTED_BY
        ,TRUE														AS IS_CURRENT 
FROM HOUSECANARY.RENTAL_VALUE 		AS RV 
JOIN DV_STAGE.VW_HUB_PROPERTY 		AS CL ON CL.FORMATTED_ADDRESS_ID = RV.ADDRESS_FULL 
JOIN housecanary.flood 				AS F  ON F.address_full = RV.address_full AND F.is_current = TRUE
JOIN housecanary.census 			AS C  ON C.address_full = RV.address_full AND C.is_current = TRUE 
JOIN housecanary.property_details   AS D  ON D.address_full = RV.address_full AND D.is_current = TRUE
JOIN housecanary.value 				AS V  ON V.address_full = RV.address_full AND V.is_current = TRUE 
WHERE RV.IS_CURRENT = TRUE AND RV.ADDRESS_FULL <> 'UNKNOWN' 
;