/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_PROPERTY_MELISSA_DETAILS 
AS
SELECT DISTINCT 
         COALESCE(C.formatted_address, M.propertyaddress_address,'UNKNOWN')      AS PROPERTYADDRESS_ADDRESS
         ,C.original_address_ID
         ,UPPER(REPLACE(TRIM(REPLACE(COALESCE(C.formatted_address_ID,M.propertyaddress_address,'UNKNOWN'), ',', '')), ' ', '-')) AS FORMATTED_ADDRESS
         ,M.propertyaddress_city
         ,M.propertyaddress_state
         ,M.propertyaddress_zip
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
         ,M.introominfo_bathpartialcount::DECIMAL(4, 2)              AS INTROOMINFO_PARTIALBATHCOUNT
         ,CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::timestamp_ntz  AS ETL_INSERTED_DATE
         ,CURRENT_USER                                               AS ETL_INSERTED_BY
         ,TRUE                                                       AS IS_CURRENT 
FROM melissa.lookup_property   AS M 
LEFT JOIN google.clean_address AS C ON C.formatted_address_ID = UTILITY.FN_BUILD_ADDRESS_ID(M.propertyaddress_address,NULL,M.propertyaddress_city,M.propertyaddress_state,LEFT(M.propertyaddress_zip,5)) AND C.is_processed = TRUE 
WHERE M.introominfo_bathpartialcount::DECIMAL(4, 2) < 10.0 AND M.is_current = true 
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW DISCOVERY_PROD.DV_STAGE.VW_SAT_PROPERTY_MELISSA_DETAILS AS
SELECT DISTINCT Nvl(Coalesce(C.formatted_address, M.propertyaddress_address),'UNKNOWN') AS PROPERTYADDRESS_ADDRESS, 
       C.original_address                 AS ORIGINAL_ADDRESS, 
       Upper(REPLACE(Trim(REPLACE(Nvl(Coalesce(C.formatted_address,M.propertyaddress_address),'UNKNOWN'), ',', '')), ' ', '-'))            AS FORMATTED_ADDRESS, 
       M.propertyaddress_city                               AS PROPERTYADDRESS_CITY, 
       M.propertyaddress_state                              AS PROPERTYADDRESS_STATE, 
       M.propertyaddress_zip                                AS PROPERTYADDRESS_ZIP, 
       M.propertyuseinfo_yearbuilt                          AS PROPERTYUSEINFO_YEARBUILT, 
       M.tax_yearassesed                                    AS TAX_YEARASSESED, 
       M.tax_assessedvaluetotal                             AS TAX_ASSESSEDVALUETOTAL, 
       M.tax_assessedvalueimprovements                      AS TAX_ASSESSEDVALUEIMPROVEMENTS, 
       M.tax_assessedvalueland                              AS TAX_ASSESSEDVALUELAND, 
       M.tax_assessedimprovementsperc                       AS TAX_ASSESSEDIMPROVEMENTSPERC, 
       M.tax_previousassesedvalue                           AS TAX_PREVIOUSASSESEDVALUE, 
       M.introominfo_bathcount                              AS INTROOMINFO_BATHCOUNT, 
       M.introominfo_bedroomscount                          AS INTROOMINFO_BEDROOMSCOUNT, 
       M.propertysize_areabuilding                          AS PROPERTYSIZE_AREABUILDING, 
       M.estimatedvalue_estimatedvalue                      AS ESTIMATEDVALUE_ESTIMATEDVALUE, 
       M.estimatedvalue_estimatedminvalue                   AS ESTIMATEDVALUE_ESTIMATEDMINVALUE, 
       M.estimatedvalue_estimatedmaxvalue                   AS ESTIMATEDVALUE_ESTIMATEDMAXVALUE, 
       M.estimatedvalue_confidancescore                     AS ESTIMATEDVALUE_CONFIDANCESCORE, 
       M.estimatedvalue_valuationdate                       AS ESTIMATEDVALUE_VALUATIONDATE, 
       M.introominfo_bathpartialcount :: DECIMAL(4, 2)      AS INTROOMINFO_PARTIALBATHCOUNT, 
       --@taskkey                 AS ETL_TASK_KEY, 
       Convert_timezone('UTC', CURRENT_TIMESTAMP) :: timestamp_ntz                 AS ETL_INSERTED_DATE, 
       CURRENT_USER                 AS ETL_INSERTED_BY, 
       true                 AS IS_CURRENT 
  FROM melissa.lookup_property M 
  LEFT JOIN google.clean_address C 
       ON Trim(Upper(REPLACE(REPLACE(C.formatted_address, ',', ''), ' ', '-'))) 
          = Upper( REPLACE(Concat(M.propertyaddress_address, 
                                 '-',M.propertyaddress_city, 
                                 '-',M.propertyaddress_state, 
                                 '-', LEFT(M.propertyaddress_zip,5)
                           ), ' ' , '-')) 
 WHERE  1=1
--    AND M.etl_inserted_date >= '@CDCMinDate' 
   AND M.introominfo_bathpartialcount :: DECIMAL(4, 2) < 10.0 
   AND M.is_current = true 
   AND C.is_processed = true 
   -- New JGH
   AND C.is_current = TRUE
;