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
        ,ZD.ZESTIMATE	                                                    AS "Zestimate__c"
        ,HD.V_PRICE_MEAN                                                    AS "House_Canary_Value__c"
        ,MD.ESTIMATEDVALUE_ESTIMATEDVALUE                                   AS "Melissa_Value__c"
        ,ZD.RENTAL_ZESTIMATE	                                            AS "Zillow_Rent__c"
        ,HD.RV_PRICE_MEAN                                                   AS "House_Canary_Rent__c"
        ,ZD.ZILLOW_URL	                                                    AS "Zillow_Link__c"
        ,HL.URL	                                                            AS "House_Canary_Link__c"
        ,ZD.ZPID                                                            AS "Zillow_ID__c"
        ,HL.TAX_AMOUNT	                                                    AS "House_Canary_Taxes__c"
        ,ZD.OFFMARKET_ZESTIMATE	                                            AS "Off_Market_Zestimate__c"
        ,ZD.ZEST_LOWER	                                                    AS "Zestimate_Low__c"
        ,ZD.ZEST_UPPER	                                                    AS "Zestimate_High__c"
        ,HD.V_PRICE_LOWER                                                   AS "House_Canary_Value_Low__c"
        ,HD.V_PRICE_UPPER                                                   AS "House_Canary_Value_High__c"
        ,ZD.RENTAL_LOWER                                                    AS "Zillow_Rent_Low__c"
        ,ZD.RENTAL_UPPER                                                    AS "Zillow_Rent_High__c"
        ,HD.RV_PRICE_LWR                                                    AS "House_Canary_Rent_Low__c"
        ,HD.RV_PRICE_UPR                                                    AS "House_Canary_Rent_High__c"
        ,HD.FLOOD_ZONE	                                                    AS "Flood_Zone__c"
        ,HD.PROPERTY_NUMBER_OF_BEDROOMS	                                    AS "House_Canary_Beds__c"
        ,HD.PROPERTY_TOTAL_BATH_COUNT	                                    AS "House_Canary_Baths__c"
        ,HD.PROPERTY_SQFT                                                   AS "House_Canary_Square_Feet__c"
        ,HD.PROPERTY_YEAR_BUILT	                                            AS "House_Canary_Year_Built__c"
        ,MD.INTROOMINFO_BEDROOMSCOUNT	                                    AS "Assessment_Beds__c"
        ,MD.INTROOMINFO_BATHCOUNT + (MD.INTROOMINFO_PARTIALBATHCOUNT * .5)  AS "Assessment_Baths__c"
        ,MD.PROPERTYSIZE_AREABUILDING	                                    AS "Assessment_Square_Feet__c"
        ,MD.PROPERTYUSEINFO_YEARBUILT	                                    AS "Assessment_Year_Built__c"
        ,HD.CENSUS_TRACT                                                    AS "House_Canary_Census_Tract__c"
        ,HV.TOTAL_LIEN	                                                    AS "House_Canary_Debt__c"
        ,HL.LOT_AREA	                                                    AS "Lot_Size__c"
        ,MD.TAX_ASSESSEDVALUETOTAL                                          AS "Assessed_Value__c"
        ,ZD.AIRPORT_NOISE                                                   AS "Airport_Noise__c"
        ,ZD.COLLATERAL_ANALYTICS                                            AS "Collateral_Analytics__c"
        ,ZD.CORE_LOGIC                                                      AS "Core_Logic__c"
        ,ZD.FEMA_ZONE                                                       AS "FEMA_Zone__c"
        ,ZD.FLOOD_FACTOR_SCORE                                              AS "Flood_Factor_Score__c"       
        ,ZD.LOCAL_NOISE                                                     AS "Local_Noise__c"
        ,ZD.OFFMARKET_ZESTIMATE                                             AS "OffMarket_Zestimate__c"
        ,ZD.QUANTARIUM                                                      AS "Quantarium__c"
        ,ZD.REALTOR_URL                                                     AS "Realtor_URL__c"
        ,ZD.SCORE_TEXT                                                      AS "Score_Text__c"
        ,ZD.TOTAL_SCORE                                                     AS "Total_Score__c"
        ,ZD.TRAFFIC_NOISE                                                   AS "Traffic_Noise__c"
        ,ZD.TRANSIT_SCORE                                                   AS "Transit_Score__c"
        ,ZD.WALK_SCORE                                                      AS "Walk_Score__c"
        ,GREATEST(NVL(AV.ETL_INSERTED_DATE, '01/01/1900')
                 ,NVL(PH.ETL_INSERTED_DATE, '01/01/1900')
                 ,NVL(ZD.ETL_INSERTED_DATE, '01/01/1900')
                 ,NVL(HD.ETL_INSERTED_DATE, '01/01/1900')
                 ,NVL(MD.ETL_INSERTED_DATE, '01/01/1900')
                 ,NVL(HL.ETL_INSERTED_DATE, '01/01/1900')
                 ,NVL(HV.ETL_INSERTED_DATE, '01/01/1900')
                                )::TIMESTAMP_NTZ                            AS ETL_INSERTED_DATE
        ,AV.ETL_INSERTED_DATE                                               AS VALIDATOR_INSERTED_DATE
        ,PH.ETL_INSERTED_DATE                                               AS PROPERTY_HUB_INSERTED_DATE
        ,ZD.ETL_INSERTED_DATE                                               AS ZILLOW_INSERTED_DATE
        ,HD.ETL_INSERTED_DATE                                               AS HC_DETAILS_INSERTED_DATE
        ,MD.ETL_INSERTED_DATE                                               AS MELISSA_INSERTED_DATE
        ,HL.ETL_INSERTED_DATE                                               AS HC_LEAD_INSERTED_DATE
        ,HV.ETL_INSERTED_DATE                                               AS HC_LTV_INSERTED_DATE
FROM DV.SAT_ADDRESS_VALIDATOR               AS AV 
LEFT JOIN DV.HUB_PROPERTY                   AS PH ON PH.FORMATTED_ADDRESS_ID = AV.FORMATTED_ADDRESS_ID 
LEFT JOIN DV.SAT_PROPERTY_ZILLOW_DETAILS    AS ZD ON ZD.FORMATTED_ADDRESS_ID = AV.FORMATTED_ADDRESS_ID AND ZD.IS_CURRENT = TRUE 
LEFT JOIN DV.SAT_PROPERTY_HC_DETAILS        AS HD ON HD.FORMATTED_ADDRESS_ID = AV.FORMATTED_ADDRESS_ID AND HD.IS_CURRENT = TRUE 
LEFT JOIN DV.SAT_PROPERTY_MELISSA_DETAILS   AS MD ON MD.FORMATTED_ADDRESS_ID = AV.FORMATTED_ADDRESS_ID AND MD.IS_CURRENT = TRUE 
LEFT JOIN DV.SAT_PROPERTY_LEAD_HOUSECANARY  AS HL ON HL.FORMATTED_ADDRESS_ID = AV.FORMATTED_ADDRESS_ID AND HL.IS_CURRENT = TRUE 
LEFT JOIN DV.SAT_PROPERTY_HC_LTV            AS HV ON HV.FORMATTED_ADDRESS_ID = AV.FORMATTED_ADDRESS_ID AND HV.IS_CURRENT = TRUE 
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
        ,NULL                                       AS PROPERTY_HUB_INSERTED_DATE
        ,NULL                                       AS ZILLOW_INSERTED_DATE
        ,NULL                                       AS HC_DETAILS_INSERTED_DATE
        ,NULL                                       AS MELISSA_INSERTED_DATE
        ,NULL                                       AS HC_LEAD_INSERTED_DATE
        ,NULL                                       AS HC_LTV_INSERTED_DATE
)
SELECT * 
FROM CTE 
ORDER BY ETL_INSERTED_DATE 
;

/*ROLLBACK*/
SELECT 1;