/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_PROPERTY_MELISSA_DETAILS 
AS
SELECT DISTINCT 
         COALESCE(C.formatted_address, M.propertyaddress_address,'UNKNOWN')      AS PROPERTYADDRESS_ADDRESS
         ,C.original_address
         ,UPPER(REPLACE(TRIM(REPLACE(COALESCE(C.formatted_address,M.propertyaddress_address,'UNKNOWN'), ',', '')), ' ', '-')) AS FORMATTED_ADDRESS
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
LEFT JOIN google.clean_address AS C ON TRIM(UPPER(REPLACE(REPLACE(C.formatted_address, ',', ''), ' ', '-'))) = UPPER(REPLACE(CONCAT(M.propertyaddress_address,'-',M.propertyaddress_city,'-',M.propertyaddress_state,'-', LEFT(M.propertyaddress_zip,5)), ' ' , '-')) AND C.is_processed = true AND C.is_current = TRUE
WHERE M.introominfo_bathpartialcount::DECIMAL(4, 2) < 10.0 AND M.is_current = true 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV_STAGE.VW_SAT_PROPERTY_MELISSA_DETAILS
;