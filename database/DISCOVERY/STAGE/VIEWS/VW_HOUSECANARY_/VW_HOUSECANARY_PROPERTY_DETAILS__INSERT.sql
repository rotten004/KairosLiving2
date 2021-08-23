/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_PROPERTY_DETAILS__INSERT AS 
WITH CTE AS (
    SELECT PARSE_JSON(a.$1['property/details']['result'])       AS RESULT_DATA  
            ,PARSE_JSON(a.$1['address_info'])                   AS ADDRESS_INFO 
    FROM @STAGE.AZSTAGE/HOUSECANARY/PROPERTY_DETAILS (file_format => 'STAGE.JSON_FORMAT') AS a 
)
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(ADDRESS_INFO:address_full)                                             AS address_full
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:air_conditioning)                                AS property_air_conditioning
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:attic)                                           AS property_attic
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:basement)                                        AS property_basement
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:building_area_sq_ft),38,0)         AS property_building_area_sq_ft
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:building_condition_score),38,0)    AS property_building_condition_score
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:building_quality_score),38,0)      AS property_building_quality_score
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:construction_type)                               AS property_construction_type
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:exterior_walls)                                  AS property_exterior_walls
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:fireplace)                                       AS property_fireplace
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:full_bath_count),38,0)             AS property_full_bath_count
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:garage_parking_of_cars),38,0)      AS property_garage_parking_of_cars
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:garage_type_parking)                             AS property_garage_type_parking
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:heating)                                         AS property_heating
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:heating_fuel_type)                               AS property_heating_fuel_type
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:no_of_buildings),38,0)             AS property_no_of_buildings
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:no_of_stories),38,0)               AS property_no_of_stories
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:number_of_bedrooms),38,0)          AS property_number_of_bedrooms
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:number_of_units),38,0)             AS property_number_of_units
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:partial_bath_count),12,4)          AS property_partial_bath_count
        ,TRY_TO_BOOLEAN(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:pool))                            AS property_pool
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:property_type)                                   AS property_property_type
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:roof_cover)                                      AS property_roof_cover
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:roof_type)                                       AS property_roof_type
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:site_area_acres),12,4)             AS property_site_area_acres
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:style)                                           AS property_style
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:total_bath_count),12,4)            AS property_total_bath_count
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:total_number_of_rooms)                           AS total_number_of_rooms
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:sewer)                                           AS property_sewer
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:subdivision)                                     AS property_subdivision
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:water)                                           AS property_water
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:year_built),38,0)                  AS property_year_built
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:property:zoning)                                          AS property_zoning
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:assessment:apn)                                           AS assessment_apn
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:assessment:assessment_year),38,0)           AS assessment_year
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:assessment:tax_year),38,0)                  AS assessment_tax_year
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:assessment:total_assessed_value),38,0)      AS assessment_total_assessed_value
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:assessment:tax_amount),38,0)                AS assessment_tax_amount
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                                AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                     AS ETL_INSERTED_BY
        ,TRUE                                                                                               AS IS_CURRENT 
FROM CTE 
WHERE address_full IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY address_full ORDER BY ETL_INSERTED_DATE) = 1
;

/*ROLLBACK*/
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