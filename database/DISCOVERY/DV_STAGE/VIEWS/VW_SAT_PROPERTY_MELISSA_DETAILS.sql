/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_PROPERTY_MELISSA_DETAILS 
AS
WITH M AS (
    SELECT UTILITY.FN_BUILD_ADDRESS_ID(PROPERTYADDRESS_ADDRESS, NULL, PROPERTYADDRESS_CITY, PROPERTYADDRESS_STATE, LEFT(PROPERTYADDRESS_ZIP,5)) AS FORMATTED_ADDRESS_ID
            , *
    FROM MELISSA.LOOKUP_PROPERTY 
    WHERE IS_CURRENT = TRUE AND INTROOMINFO_BATHPARTIALCOUNT::DECIMAL(4, 2) < 10.0
)
SELECT DISTINCT 
         C.FORMATTED_ADDRESS_ID                                                                                                                                                  
         ,M.propertyaddress_address
         ,M.propertyaddress_city
         ,M.propertyaddress_state
         ,LEFT(M.propertyaddress_zip,5)                     AS PROPERTYADDRESS_ZIP 
         ,M.propertyuseinfo_yearbuilt
         ,M.tax_yearassesed
         ,M.tax_assessedvaluetotal
         ,M.tax_assessedvalueimprovements
         ,M.tax_assessedvalueland
         ,M.tax_assessedimprovementsperc
         ,M.tax_previousassesedvalue
         ,M.introominfo_bathcount
         ,M.introominfo_bedroomscount
         ,M.propertysize_areabuilding
         ,M.estimatedvalue_estimatedvalue
         ,M.estimatedvalue_estimatedminvalue
         ,M.estimatedvalue_estimatedmaxvalue
         ,M.estimatedvalue_confidancescore
         ,M.estimatedvalue_valuationdate
         ,M.introominfo_bathpartialcount::DECIMAL(4, 2)     AS INTROOMINFO_PARTIALBATHCOUNT
         ,M.ETL_INSERTED_DATE
         ,CURRENT_USER                                      AS ETL_INSERTED_BY
         ,TRUE                                              AS IS_CURRENT 
FROM M
JOIN DV_STAGE.VW_HUB_PROPERTY AS C ON C.FORMATTED_ADDRESS_ID = M.FORMATTED_ADDRESS_ID 
;


/*ROLLBACK*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_PROPERTY_MELISSA_DETAILS 
AS
SELECT DISTINCT 
         NVL(C.FORMATTED_ADDRESS_ID, UTILITY.FN_BUILD_ADDRESS_ID(M.PROPERTYADDRESS_ADDRESS, NULL, M.PROPERTYADDRESS_CITY, M.PROPERTYADDRESS_STATE, LEFT(M.PROPERTYADDRESS_ZIP,5))) AS FORMATTED_ADDRESS_ID
         ,C.FORMATTED_ADDRESS                                                                                                                                                    
         ,M.propertyaddress_address
         ,M.propertyaddress_city
         ,M.propertyaddress_state
         ,LEFT(M.propertyaddress_zip,5)                             AS PROPERTYADDRESS_ZIP 
         ,M.propertyuseinfo_yearbuilt
         ,M.tax_yearassesed
         ,M.tax_assessedvaluetotal
         ,M.tax_assessedvalueimprovements
         ,M.tax_assessedvalueland
         ,M.tax_assessedimprovementsperc
         ,M.tax_previousassesedvalue
         ,M.introominfo_bathcount
         ,M.introominfo_bedroomscount
         ,M.propertysize_areabuilding
         ,M.estimatedvalue_estimatedvalue
         ,M.estimatedvalue_estimatedminvalue
         ,M.estimatedvalue_estimatedmaxvalue
         ,M.estimatedvalue_confidancescore
         ,M.estimatedvalue_valuationdate
         ,M.introominfo_bathpartialcount::DECIMAL(4, 2)             AS INTROOMINFO_PARTIALBATHCOUNT
         ,M.ETL_INSERTED_DATE
         ,CURRENT_USER                                              AS ETL_INSERTED_BY
         ,TRUE                                                      AS IS_CURRENT 
FROM MELISSA.LOOKUP_PROPERTY    AS M 
JOIN DV_STAGE.VW_HUB_PROPERTY   AS C ON C.FORMATTED_ADDRESS_ID = UTILITY.FN_BUILD_ADDRESS_ID(M.PROPERTYADDRESS_ADDRESS,NULL,M.PROPERTYADDRESS_CITY,M.PROPERTYADDRESS_STATE,LEFT(M.PROPERTYADDRESS_ZIP,5)) 
WHERE M.IS_CURRENT = TRUE AND M.INTROOMINFO_BATHPARTIALCOUNT::DECIMAL(4, 2) < 10.0
;