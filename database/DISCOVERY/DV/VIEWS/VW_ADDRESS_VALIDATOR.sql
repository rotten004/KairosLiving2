/*CHANGE*/
CREATE OR REPLACE VIEW DV.VW_ADDRESS_VALIDATOR AS  
WITH CTE AS (
SELECT AV.address                                                           AS "Original Address"
        ,AV.city                                                            AS "Original City"
        ,AV.state_code                                                      AS "Original State Code" 
        ,AV.zip                                                             AS "Original Zip"
        ,AV.portfolio_tag                                                   AS "Portfolio Tag"
        ,PH.formatted_address                                               AS "Formatted Address"
        ,PH.street_address                                                  AS "Formatted Street Address"
        ,PH.city                                                            AS "Formatted City"
        ,PH.state_code                                                      AS "Formatted State Code"
        ,PH.zip                                                             AS "Formatted Zip"  
        ,PM.ZESTIMATE_AMT	                                                AS "Zestimate__c"
        ,PM.PROPERTY_VALUE_MEAN_AMT                                         AS "House_Canary_Value__c"
        ,PM.ESTIMATED_VALUE                                                 AS "Melissa_Value__c"
        ,PM.ZESTIMATE_RENTAL_AMT	                                        AS "Zillow_Rent__c"
        ,PM.RENTAL_MEAN_AMT                                                 AS "House_Canary_Rent__c"
        ,PD.ZILLOW_URL	                                                    AS "Zillow_Link__c"
        ,PS.HOUSE_CANARY_URL	                                            AS "House_Canary_Link__c"
        ,PD.ZILLOW_ID                                                       AS "Zillow_ID__c"
        ,PM.ASSESSMENT_TAX_AMT_HC	                                        AS "House_Canary_Taxes__c"
        ,PM.ZESTIMATE_OFFMARKET_AMT	                                        AS "Off_Market_Zestimate__c"
        ,PM.ZESTIMATE_LOWER_AMT	                                            AS "Zestimate_Low__c"
        ,PM.ZESTIMATE_UPPER_AMT	                                            AS "Zestimate_High__c"
        ,PM.PROPERTY_VALUE_LOWER_AMT                                        AS "House_Canary_Value_Low__c"
        ,PM.PROPERTY_VALUE_UPPER_AMT                                        AS "House_Canary_Value_High__c"
        ,PM.ZESTIMATE_RENTAL_LOWER_AMT                                      AS "Zillow_Rent_Low__c"
        ,PM.ZESTIMATE_RENTAL_UPPER_AMT                                      AS "Zillow_Rent_High__c"
        ,PM.RENTAL_LOWER_AMT                                                AS "House_Canary_Rent_Low__c"
        ,PM.RENTAL_UPPER_AMT                                                AS "House_Canary_Rent_High__c"
        ,PD.FLOOD_ZONE_CODE	                                                AS "Flood_Zone__c"
        ,PD.BEDROOM_COUNT_HC	                                            AS "House_Canary_Beds__c"
        ,PD.BATH_FULL_COUNT_HC	                                            AS "House_Canary_Baths__c"
        ,PS.SQUARE_FOOTAGE                                                  AS "House_Canary_Square_Feet__c"
        ,PD.YEAR_BUILT_HC	                                                AS "House_Canary_Year_Built__c"
        ,PD.BEDROOM_COUNT_ML	                                            AS "Assessment_Beds__c"
        ,PD.BATH_TOTAL_COUNT_ML + PD.BATH_PARTIAL_COUNT_ML                  AS "Assessment_Baths__c"
        ,PD.BUILDING_SQUARE_FEET_ML	                                        AS "Assessment_Square_Feet__c"
        ,PD.YEAR_BUILT_ML	                                                AS "Assessment_Year_Built__c"
        ,PD.CENSUS_TRACT                                                    AS "House_Canary_Census_Tract__c"
        ,PM.TOTAL_LIEN_AMT	                                                AS "House_Canary_Debt__c"
        ,PD.LOT_SIZE	                                                    AS "Lot_Size__c"
        ,PM.ASSESSMENT_TOTAL_VALUE_ML                                       AS "Assessed_Value__c"
        ,PM.ZILLOW_OFFMARKET_AIRPORT_NOISE_CODE                             AS "Airport_Noise__c"
        ,PM.ZILLOW_OFFMARKET_COLLATERAL_ANALYTICS                           AS "Collateral_Analytics__c"
        ,PM.ZILLOW_OFFMARKET_CORE_LOGIC                                     AS "Core_Logic__c"
        ,PD.FEMA_ZONE_CODE                                                  AS "FEMA_Zone__c"
        ,PM.ZILLOW_OFFMARKET_FLOOD_FACTOR_SCORE                             AS "Flood_Factor_Score__c"       
        ,PM.ZILLOW_OFFMARKET_LOCAL_NOISE_CODE                               AS "Local_Noise__c"
        ,PM.ZESTIMATE_OFFMARKET_AMT                                         AS "OffMarket_Zestimate__c"
        ,PM.ZILLOW_OFFMARKET_QUANTARIUM                                     AS "Quantarium__c"
        ,PD.REALTOR_URL                                                     AS "Realtor_URL__c"
        ,PM.ZILLOW_OFFMARKET_SCORE_CODE                                     AS "Score_Text__c"
        ,PM.ZILLOW_OFFMARKET_TOTAL_SCORE                                    AS "Total_Score__c"
        ,PM.ZILLOW_OFFMARKET_TRAFFIC_NOISE_CODE                             AS "Traffic_Noise__c"
        ,PM.ZILLOW_OFFMARKET_TRANSIT_SCORE                                  AS "Transit_Score__c"
        ,PM.ZILLOW_OFFMARKET_WALK_SCORE                                     AS "Walk_Score__c"
        ,GREATEST(NVL(AV.ETL_INSERTED_DATE, '01/01/1900')
                 ,NVL(PS.ETL_INSERTED_DATE, '01/01/1900')
                 ,NVL(PD.ETL_INSERTED_DATE, '01/01/1900')
                 ,NVL(PM.ETL_INSERTED_DATE, '01/01/1900')
                                )::TIMESTAMP_NTZ                            AS ETL_INSERTED_DATE
        ,AV.ETL_INSERTED_DATE                                               AS VALIDATOR_INSERTED_DATE
        ,PS.ETL_INSERTED_DATE                                               AS PROPERTY_SOURCE_INSERTED_DATE
        ,PD.ETL_INSERTED_DATE                                               AS PROPERTY_DETAILS_INSERTED_DATE
        ,PM.ETL_INSERTED_DATE                                               AS PROPERTY_METRICS_INSERTED_DATE
FROM DV.SAT_ADDRESS_VALIDATOR               AS AV 
LEFT JOIN DV.HUB_PROPERTY                   AS PH ON PH.FORMATTED_ADDRESS_ID = AV.FORMATTED_ADDRESS_ID 
LEFT JOIN DV.SAT_PROPERTY_SOURCE            AS PS ON PS.FORMATTED_ADDRESS_ID = AV.FORMATTED_ADDRESS_ID AND PS.IS_CURRENT = TRUE 
LEFT JOIN DV.SAT_PROPERTY_DETAILS           AS PD ON PD.FORMATTED_ADDRESS_ID = AV.FORMATTED_ADDRESS_ID AND PD.IS_CURRENT = TRUE 
LEFT JOIN DV.SAT_PROPERTY_METRICS           AS PM ON PM.FORMATTED_ADDRESS_ID = AV.FORMATTED_ADDRESS_ID AND PM.IS_CURRENT = TRUE 
WHERE AV.IS_CURRENT = TRUE 

UNION ALL 

SELECT '===END OF FILE==='                          AS "Original Address"
        ,NULL                                       AS "Original City"
        ,NULL                                       AS "Original State Code" 
        ,NULL                                       AS "Original Zip"
        ,NULL                                       AS "Deal Name"
        ,NULL                                       AS "Formatted Address"
        ,NULL                                       AS "Formatted Street Address"
        ,NULL                                       AS "Formatted City"
        ,NULL                                       AS "Formatted State Code"
        ,NULL                                       AS "Formatted Zip"
        ,NULL	                                    AS "Zestimate__c"
        ,NULL                                       AS "House_Canary_Value__c"
        ,NULL                                       AS "Melissa_Value__c"
        ,NULL	                                    AS "Zillow_Rent__c"
        ,NULL                                       AS "House_Canary_Rent__c"
        ,NULL	                                    AS "Zillow_Link__c"
        ,NULL	                                    AS "House_Canary_Link__c"
        ,NULL                                       AS "Zillow_ID__c"
        ,NULL	                                    AS "House_Canary_Taxes__c"
        ,NULL	                                    AS "Off_Market_Zestimate__c"
        ,NULL	                                    AS "Zestimate_Low__c"
        ,NULL	                                    AS "Zestimate_High__c"
        ,NULL                                       AS "House_Canary_Value_Low__c"
        ,NULL                                       AS "House_Canary_Value_High__c"
        ,NULL                                       AS "Zillow_Rent_Low__c"
        ,NULL                                       AS "Zillow_Rent_High__c"
        ,NULL                                       AS "House_Canary_Rent_Low__c"
        ,NULL                                       AS "House_Canary_Rent_High__c"
        ,NULL	                                    AS "Flood_Zone__c"
        ,NULL	                                    AS "House_Canary_Beds__c"
        ,NULL	                                    AS "House_Canary_Baths__c"
        ,NULL                                       AS "House_Canary_Square_Feet__c"
        ,NULL	                                    AS "House_Canary_Year_Built__c"
        ,NULL	                                    AS "Assessment_Beds__c"
        ,NULL                                       AS "Assessment_Baths__c"
        ,NULL                                       AS "Assessment_Square_Feet__c"
        ,NULL	                                    AS "Assessment_Year_Built__c"
        ,NULL                                       AS "House_Canary_Census_Tract__c"
        ,NULL                                       AS "House_Canary_Debt__c"
        ,NULL                                       AS "Lot_Size__c"
        ,NULL                                       AS "Assessed_Value__c"
        ,NULL                                       AS "Airport_Noise__c"
        ,NULL                                       AS "Collateral_Analytics__c"
        ,NULL                                       AS "Core_Logic__c"
        ,NULL                                       AS "FEMA_Zone__c"
        ,NULL                                       AS "Flood_Factor_Score__c"       
        ,NULL                                       AS "Local_Noise__c"
        ,NULL                                       AS "OffMarket_Zestimate__c"
        ,NULL                                       AS "Quantarium__c"
        ,NULL                                       AS "Realtor_URL__c"
        ,NULL                                       AS "Score_Text__c"
        ,NULL                                       AS "Total_Score__c"
        ,NULL                                       AS "Traffic_Noise__c"
        ,NULL                                       AS "Transit_Score__c"
        ,NULL                                       AS "Walk_Score__c"
        ,TO_DATE('9999-12-31')::TIMESTAMP_NTZ(9)    AS ETL_INSERTED_DATE
        ,NULL                                       AS VALIDATOR_INSERTED_DATE
        ,NULL                                       AS PROPERTY_SOURCE_INSERTED_DATE
        ,NULL                                       AS PROPERTY_DETAILS_INSERTED_DATE
        ,NULL                                       AS PROPERTY_METRICS_INSERTED_DATE
)
SELECT * 
FROM CTE 
ORDER BY ETL_INSERTED_DATE 
;

/*ROLLBACK*/
SELECT 1;