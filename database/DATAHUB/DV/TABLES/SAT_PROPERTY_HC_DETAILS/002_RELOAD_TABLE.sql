/*CHANGE*/
INSERT INTO DV.SAT_PROPERTY_HC_DETAILS 
WITH ROOT AS (
    SELECT DISTINCT 
            SHA1(CONCAT(FORMATTED_ADDRESS_ID,'|',ETL_INSERTED_DATE::STRING))    AS TABLE_KEY
            ,SHA1(FORMATTED_ADDRESS_ID)                                         AS PROPERTY_KEY
            ,IFF(ROW_NUMBER() OVER(PARTITION BY FORMATTED_ADDRESS_ID ORDER BY ETL_INSERTED_DATE DESC) = 1, '9999-12-31'::TIMESTAMP_NTZ(9), EFFECTIVE_TO_DATE) AS EFFECTIVE_TO_DATE 
            ,FORMATTED_ADDRESS_ID
            ,RV_PRICE_UPR 
            ,RV_PRICE_LWR 
            ,RV_PRICE_MEAN 
            ,RV_FSD 
            ,FLOOD_RISK 
            ,FLOOD_ZONE 
            ,PANEL_NUMBER 
            ,CENSUS_BLOCK_GROUP 
            ,CENSUS_BLOCK 
            ,CENSUS_COUNTY_NAME 
            ,CENSUS_FIPS 
            ,CENSUS_MSA_NAME 
            ,CENSUS_MSA 
            ,CENSUS_TRACT 
            ,CENSUS_TRIBAL_LAND 
            ,PROPERTY_AIR_CONDITIONING 
            ,PROPERTY_ATTIC 
            ,PROPERTY_BASEMENT 
            ,PROPERTY_SQFT
            ,PROPERTY_CONDITION_SCORE 
            ,PROPERTY_QUALITY_SCORE 
            ,PROPERTY_CONSTRUCTION_TYPE 
            ,PROPERTY_EXTERIOR_WALLS 
            ,PROPERTY_FIREPLACE 
            ,PROPERTY_FULL_BATH_COUNT 
            ,PROPERTY_GARAGE_PARKING_OF_CARS 
            ,PROPERTY_GARAGE_TYPE_PARKING 
            ,PROPERTY_HEATING 
            ,PROPERTY_HEATING_FUEL_TYPE 
            ,PROPERTY_NO_OF_BUILDINGS 
            ,PROPERTY_NO_OF_STORIES 
            ,PROPERTY_NUMBER_OF_BEDROOMS 
            ,PROPERTY_NUMBER_OF_UNITS 
            ,PROPERTY_PARTIAL_BATH_COUNT 
            ,PROPERTY_POOL 
            ,PROPERTY_TYPE 
            ,PROPERTY_ROOF_COVER 
            ,PROPERTY_ROOF_TYPE 
            ,PROPERTY_SITE_AREA_ACRES 
            ,PROPERTY_STYLE 
            ,PROPERTY_TOTAL_BATH_COUNT 
            ,PROPERTY_TOTAL_NUMBER_OF_ROOMS 
            ,PROPERTY_SEWER 
            ,PROPERTY_SUBDIVISION 
            ,PROPERTY_WATER 
            ,PROPERTY_YEAR_BUILT 
            ,PROPERTY_ZONING 
            ,ASSESSMENT_APN 
            ,ASSESSMENT_YEAR 
            ,ASSESSMENT_TAX_YEAR 
            ,ASSESSMENT_TOTAL_ASSESSED_VALUE 
            ,ASSESSMENT_TAX_AMOUNT 
            ,V_PRICE_LOWER 
            ,V_PRICE_UPPER 
            ,V_PRICE_MEAN 
            ,'HC ANCILLARY'                                     AS SOURCE_NAME
            ,SHA1(UPPER(CONCAT(
                  TRIM(NVL(RV_PRICE_UPR::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(RV_PRICE_LWR::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(RV_PRICE_MEAN::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(RV_FSD::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(FLOOD_RISK::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(FLOOD_ZONE::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PANEL_NUMBER::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(CENSUS_BLOCK_GROUP::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(CENSUS_BLOCK::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(CENSUS_FIPS::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(CENSUS_MSA_NAME::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(CENSUS_MSA::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(CENSUS_TRACT::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(CENSUS_TRIBAL_LAND::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_AIR_CONDITIONING::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_ATTIC::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_BASEMENT::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_SQFT::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_CONDITION_SCORE::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_QUALITY_SCORE::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_CONSTRUCTION_TYPE::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_EXTERIOR_WALLS::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_FIREPLACE::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_FULL_BATH_COUNT::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_GARAGE_PARKING_OF_CARS::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_GARAGE_TYPE_PARKING::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_HEATING::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_HEATING_FUEL_TYPE::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_NO_OF_BUILDINGS::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_NO_OF_STORIES::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_NUMBER_OF_BEDROOMS::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_NUMBER_OF_UNITS::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_PARTIAL_BATH_COUNT::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_POOL::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_TYPE::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_ROOF_COVER::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_ROOF_TYPE::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_SITE_AREA_ACRES::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_STYLE::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_TOTAL_BATH_COUNT::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_TOTAL_NUMBER_OF_ROOMS::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_SEWER::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_SUBDIVISION::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_WATER::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_YEAR_BUILT::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(PROPERTY_ZONING::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(ASSESSMENT_APN::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(ASSESSMENT_YEAR::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(ASSESSMENT_TAX_YEAR::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(ASSESSMENT_TOTAL_ASSESSED_VALUE::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(ASSESSMENT_TAX_AMOUNT::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(V_PRICE_LOWER::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(V_PRICE_UPPER::STRING,'UNKNOWN')),'|',
                  TRIM(NVL(V_PRICE_MEAN::STRING,'UNKNOWN'))
                                                                            ))) AS HASH_DIFF_KEY
            ,ETL_INSERTED_DATE
            ,ETL_INSERTED_BY
            ,IFF(ROW_NUMBER() OVER(PARTITION BY FORMATTED_ADDRESS_ID ORDER BY ETL_INSERTED_DATE DESC) = 1, TRUE, FALSE) AS IS_CURRENT
            ,ETL_TASK_KEY
    FROM DV.SAT_PROPERTY_HC_DETAILS_BKP 
)
--SELECT table_key, count(*) FROM ROOT GROUP BY table_key HAVING COUNT(*) > 1;
--SELECT property_key, etl_inserted_date, count(*) FROM ROOT GROUP BY property_key, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT formatted_address_id, etl_inserted_date, count(*) FROM ROOT GROUP BY formatted_address_id, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT property_key, count(*) FROM ROOT GROUP BY property_key HAVING MAX(is_current) = FALSE;
--SELECT property_key, count(*) FROM ROOT WHERE is_current = TRUE GROUP BY property_key HAVING COUNT(*) > 1;
--SELECT formatted_address_id, count(*) FROM ROOT GROUP BY formatted_address_id HAVING MAX(is_current) = FALSE;
--SELECT formatted_address_id, count(*) FROM ROOT WHERE is_current = TRUE GROUP BY formatted_address_id HAVING COUNT(*) > 1;
SELECT * FROM ROOT
;

/*ROLLBACK*/
SELECT 1;