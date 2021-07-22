/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_PROPERTY_DETAILS__INSERT AS 
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(metadata$filename, '/', 3), '_', 1), '')) AS address_full
        ,NULLIF(a.$1['property/details']['result']['property']['air_conditioning'], '')                     AS property_air_conditioning
        ,NULLIF(a.$1['property/details']['result']['property']['attic'], '')                                AS property_attic
        ,NULLIF(a.$1['property/details']['result']['property']['basement'], '')                             AS property_basement
        ,NULLIF(a.$1['property/details']['result']['property']['building_area_sq_ft'], '')                  AS property_building_area_sq_ft
        ,NULLIF(a.$1['property/details']['result']['property']['building_condition_score'], '')             AS property_building_condition_score
        ,NULLIF(a.$1['property/details']['result']['property']['building_quality_score'], '')               AS property_building_quality_score
        ,NULLIF(a.$1['property/details']['result']['property']['construction_type'], '')                    AS property_construction_type
        ,NULLIF(a.$1['property/details']['result']['property']['exterior_walls'], '')                       AS property_exterior_walls
        ,NULLIF(a.$1['property/details']['result']['property']['fireplace'], '')                            AS property_fireplace
        ,NULLIF(a.$1['property/details']['result']['property']['full_bath_count'], '')                      AS property_full_bath_count
        ,NULLIF(a.$1['property/details']['result']['property']['garage_parking_of_cars'], '')               AS property_garage_parking_of_cars
        ,NULLIF(a.$1['property/details']['result']['property']['garage_type_parking'], '')                  AS property_garage_type_parking
        ,NULLIF(a.$1['property/details']['result']['property']['heating'], '')                              AS property_heating
        ,NULLIF(a.$1['property/details']['result']['property']['heating_fuel_type'], '')                    AS property_heating_fuel_type
        ,NULLIF(a.$1['property/details']['result']['property']['no_of_buildings'], '')                      AS property_no_of_buildings
        ,NULLIF(a.$1['property/details']['result']['property']['no_of_stories'], '')                        AS property_no_of_stories
        ,NULLIF(a.$1['property/details']['result']['property']['number_of_bedrooms'], '')                   AS property_number_of_bedrooms
        ,NULLIF(a.$1['property/details']['result']['property']['number_of_units'], '')                      AS property_number_of_units
        ,NULLIF(a.$1['property/details']['result']['property']['partial_bath_count'], '')                   AS property_partial_bath_count
        ,NULLIF(a.$1['property/details']['result']['property']['pool'], '')                                 AS property_pool
        ,NULLIF(a.$1['property/details']['result']['property']['property_type'], '')                        AS property_property_type
        ,NULLIF(a.$1['property/details']['result']['property']['roof_cover'], '')                           AS property_roof_cover
        ,NULLIF(a.$1['property/details']['result']['property']['roof_type'], '')                            AS property_roof_type
        ,NULLIF(a.$1['property/details']['result']['property']['site_area_acres'], '')                      AS property_site_area_acres
        ,NULLIF(a.$1['property/details']['result']['property']['style'], '')                                AS property_style
        ,NULLIF(a.$1['property/details']['result']['property']['total_bath_count'], '')                     AS property_total_bath_count
        ,NULLIF(a.$1['property/details']['result']['property']['total_number_of_rooms'], '')                AS total_number_of_rooms
        ,NULLIF(a.$1['property/details']['result']['property']['sewer'], '')                                AS property_sewer
        ,NULLIF(a.$1['property/details']['result']['property']['subdivision'], '')                          AS property_subdivision
        ,NULLIF(a.$1['property/details']['result']['property']['water'], '')                                AS property_water
        ,NULLIF(a.$1['property/details']['result']['property']['year_built'], '')                           AS property_year_built
        ,NULLIF(a.$1['property/details']['result']['property']['zoning'], '')                               AS property_zoning
        ,NULLIF(a.$1['property/details']['result']['assessment']['apn'], '')                                AS assessment_apn
        ,NULLIF(a.$1['property/details']['result']['assessment']['assessment_year'], '')                    AS assessment_year
        ,NULLIF(a.$1['property/details']['result']['assessment']['tax_year'], '')                           AS assessment_tax_year
        ,NULLIF(a.$1['property/details']['result']['assessment']['total_assessed_value'], '')               AS assessment_total_assessed_value
        ,NULLIF(a.$1['property/details']['result']['assessment']['tax_amount'], '')                         AS assessment_tax_amount
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                                AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                     AS ETL_INSERTED_BY
        ,TRUE                                                                                               AS IS_CURRENT 
FROM @STAGE.AZSTAGE/HOUSECANARY/PROPERTY_DETAILS (file_format => 'STAGE.JSON_FORMAT') a 
WHERE address_full IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY address_full ORDER BY ETL_INSERTED_DATE) = 1
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_PROPERTY_DETAILS__INSERT 
AS 
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(a.$1['address_info']['address_full'], '')) AS address_full
        ,NULLIF(a.$1['property/details']['result']['property']['air_conditioning'], '') AS property_air_conditioning
        , NULLIF(a.$1['property/details']['result']['property']['attic'], '') AS property_attic
        , NULLIF(a.$1['property/details']['result']['property']['basement'], '') AS property_basement
        , NULLIF(a.$1['property/details']['result']['property']['building_area_sq_ft'], '') AS property_building_area_sq_ft
        , NULLIF(a.$1['property/details']['result']['property']['building_condition_score'], '') AS property_building_condition_score
        , NULLIF(a.$1['property/details']['result']['property']['building_quality_score'], '') AS property_building_quality_score
        , NULLIF(a.$1['property/details']['result']['property']['construction_type'], '') AS property_construction_type
        , NULLIF(a.$1['property/details']['result']['property']['exterior_walls'], '') AS property_exterior_walls
        , NULLIF(a.$1['property/details']['result']['property']['fireplace'], '') AS property_fireplace
        , NULLIF(a.$1['property/details']['result']['property']['full_bath_count'], '') AS property_full_bath_count
        , NULLIF(a.$1['property/details']['result']['property']['garage_parking_of_cars'], '') AS property_garage_parking_of_cars
        , NULLIF(a.$1['property/details']['result']['property']['garage_type_parking'], '') AS property_garage_type_parking
        , NULLIF(a.$1['property/details']['result']['property']['heating'], '') AS property_heating
        , NULLIF(a.$1['property/details']['result']['property']['heating_fuel_type'], '') AS property_heating_fuel_type
        , NULLIF(a.$1['property/details']['result']['property']['no_of_buildings'], '') AS property_no_of_buildings
        , NULLIF(a.$1['property/details']['result']['property']['no_of_stories'], '') AS property_no_of_stories
        , NULLIF(a.$1['property/details']['result']['property']['number_of_bedrooms'], '') AS property_number_of_bedrooms
        , NULLIF(a.$1['property/details']['result']['property']['number_of_units'], '') AS property_number_of_units
        , NULLIF(a.$1['property/details']['result']['property']['partial_bath_count'], '') AS property_partial_bath_count
        , NULLIF(a.$1['property/details']['result']['property']['pool'], '') AS property_pool
        , NULLIF(a.$1['property/details']['result']['property']['property_type'], '') AS property_property_type
        , NULLIF(a.$1['property/details']['result']['property']['roof_cover'], '') AS property_roof_cover
        , NULLIF(a.$1['property/details']['result']['property']['roof_type'], '') AS property_roof_type
        , NULLIF(a.$1['property/details']['result']['property']['site_area_acres'], '') AS property_site_area_acres
        , NULLIF(a.$1['property/details']['result']['property']['style'], '') AS property_style
        , NULLIF(a.$1['property/details']['result']['property']['total_bath_count'], '') AS property_total_bath_count
        , NULLIF(a.$1['property/details']['result']['property']['total_number_of_rooms'], '') AS total_number_of_rooms
        , NULLIF(a.$1['property/details']['result']['property']['sewer'], '') AS property_sewer
        , NULLIF(a.$1['property/details']['result']['property']['subdivision'], '') AS property_subdivision
        , NULLIF(a.$1['property/details']['result']['property']['water'], '') AS property_water
        , NULLIF(a.$1['property/details']['result']['property']['year_built'], '') AS property_year_built
        , NULLIF(a.$1['property/details']['result']['property']['zoning'], '') AS property_zoning
        , NULLIF(a.$1['property/details']['result']['assessment']['apn'], '') AS assessment_apn
        , NULLIF(a.$1['property/details']['result']['assessment']['assessment_year'], '') AS assessment_year
        , NULLIF(a.$1['property/details']['result']['assessment']['tax_year'], '') AS assessment_tax_year
        , NULLIF(a.$1['property/details']['result']['assessment']['total_assessed_value'], '') AS assessment_total_assessed_value
        , NULLIF(a.$1['property/details']['result']['assessment']['tax_amount'], '') AS assessment_tax_amount
        , current_timestamp::TIMESTAMP_NTZ(9)           AS ETL_INSERTED_DATE
        , current_user()                                AS ETL_INSERTED_BY
        , TRUE                                          AS IS_CURRENT 
FROM @STAGE.AZSTAGE/HOUSECANARY/PROPERTY_DETAILS (file_format => 'STAGE.JSON_FORMAT') a 
WHERE ADDRESS_FULL <> 'null'
;