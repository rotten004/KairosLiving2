--INSERT INTO datahub_prod.stage.sat_property_hc_details 
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_hc_details AS
SELECT DISTINCT Nvl(Coalesce(CL.formatted_address, RV.address_full), 'UNKNOWN')                 AS ADDRESS, 
       CL.original_address                 AS ORIGINAL_ADDRESS, 
       Upper(REPLACE(Trim(REPLACE(Nvl(Coalesce(CL.formatted_address,address),  'UNKNOWN'),  ',', '')), ' ', '-'))                 AS FORMATTED_ADDRESS, 
       RV.price_upr                 AS RV_PRICE_UPR, 
       RV.price_lwr                 AS RV_PRICE_LWR, 
       RV.price_mean                AS RV_PRICE_MEAN, 
       RV.fsd                       AS RV_FSD, 
       F.flood_risk                 AS FLOOD_RISK, 
       F.zone                       AS FLOOD_ZONE, 
       F.panel_number               AS PANEL_NUMBER, 
       C.block_group                AS CENSUS_BLOCK_GROUP, 
       C.block                      AS CENSUS_BLOCK, 
       C.county_name                AS CENSUS_COUNTY_NAME, 
       C.fips                       AS CENSUS_FIPS, 
       C.msa_name                   AS CENSUS_MSA_NAME, 
       C.msa                        AS CENSUS_MSA, 
       C.tract                      AS CENSUS_TRACT, 
       C.tribal_land                AS CENSUS_TRIBAL_LAND, 
       D.property_air_conditioning  AS PROPERTY_AIR_CONDITIONING, 
       D.property_attic             AS PROPERTY_ATTIC, 
       D.property_basement          AS PROPERTY_BASEMENT, 
       D.property_building_area_sq_ft        AS PROPERTY_SQFT, 
       D.property_building_condition_score        AS PROPERTY_CONDITION_SCORE, 
       D.property_building_quality_score        AS PROPERTY_QUALITY_SCORE, 
       D.property_construction_type AS PROPERTY_CONSTRUCTION_TYPE, 
       D.property_exterior_walls    AS PROPERTY_EXTERIOR_WALLS, 
       D.property_fireplace         AS PROPERTY_FIREPLACE, 
       D.property_full_bath_count   AS PROPERTY_FULL_BATH_COUNT, 
       D.property_garage_parking_of_cars        AS PROPERTY_GARAGE_PARKING_OF_CARS, 
       D.property_garage_type_parking        AS PROPERTY_GARAGE_TYPE_PARKING, 
       D.property_heating           AS PROPERTY_HEATING, 
       D.property_heating_fuel_type AS PROPERTY_HEATING_FUEL_TYPE, 
       D.property_no_of_buildings   AS PROPERTY_NO_OF_BUILDINGS, 
       D.property_no_of_stories     AS PROPERTY_NO_OF_STORIES, 
       D.property_number_of_bedrooms        AS PROPERTY_NUMBER_OF_BEDROOMS, 
       D.property_number_of_units   AS PROPERTY_NUMBER_OF_UNITS, 
       D.property_partial_bath_count        AS PROPERTY_PARTIAL_BATH_COUNT, 
       D.property_pool              AS PROPERTY_POOL, 
       D.property_property_type        AS PROPERTY_TYPE, 
       D.property_roof_cover        AS PROPERTY_ROOF_COVER, 
       D.property_roof_type         AS PROPERTY_ROOF_TYPE, 
       D.property_site_area_acres   AS PROPERTY_SITE_AREA_ACRES, 
       D.property_style             AS PROPERTY_STYLE, 
       D.property_total_bath_count  AS PROPERTY_TOTAL_BATH_COUNT, 
       D.property_total_number_of_rooms        AS PROPERTY_TOTAL_NUMBER_OF_ROOMS, 
       D.property_sewer             AS PROPERTY_SEWER, 
       D.property_subdivision       AS PROPERTY_SUBDIVISION, 
       D.property_water             AS PROPERTY_WATER, 
       D.property_year_built        AS PROPERTY_YEAR_BUILT, 
       D.property_zoning            AS PROPERTY_ZONING, 
       D.assessment_apn             AS ASSESSMENT_APN, 
       D.assessment_assessment_year AS ASSESSMENT_YEAR, 
       D.assessment_tax_year        AS ASSESSMENT_TAX_YEAR, 
       D.assessment_total_assessed_value        AS ASSESSMENT_TOTAL_ASSESSED_VALUE, 
       D.assessment_tax_amount      AS ASSESSMENT_TAX_AMOUNT, 
       V.price_lwr                  AS V_PRICE_LOWER, 
       V.price_upr                  AS V_PRICE_UPPER, 
       V.price_mean                 AS V_PRICE_MEAN, 
       -- @taskkey             AS ETL_TASK_KEY, 
       Convert_timezone('UTC', CURRENT_TIMESTAMP) :: timestamp_ntz        AS ETL_INSERTED_DATE, 
       CURRENT_USER                 AS ETL_INSERTED_BY, 
       true                         AS IS_CURRENT 

  FROM google.clean_address CL 
  JOIN housecanary.rental_value RV 
    ON Trim(Upper(REPLACE(REPLACE(CL.formatted_address, ',', ''), ' ', '-'))) = Trim(Upper(REPLACE(RV.address_full, ' ', '-'))) 
   AND RV.is_current = TRUE
  JOIN housecanary.flood F 
    ON RV.address_full = F.address_full 
   AND F.is_current = TRUE
  JOIN housecanary.census C 
    ON RV.address_full = C.address_full 
   AND C.is_current = TRUE 
  JOIN housecanary.property_details D 
    ON RV.address_full = D.address_full 
   AND D.is_current = TRUE
  JOIN housecanary.value V 
    ON RV.address_full = V.address_full 
   AND V.is_current = TRUE 

 WHERE CL.is_current = TRUE 
      --  AND RV.etl_inserted_date >= To_date('@CDCMinDate') 
      --  AND F.etl_inserted_date >= To_date('@CDCMinDate') 
      --  AND C.etl_inserted_date >= To_date('@CDCMinDate') 
      --  AND D.etl_inserted_date >= To_date('@CDCMinDate') 
      --  AND V.etl_inserted_date >= To_date('@CDCMinDate') 
       AND CL.is_processed = true;