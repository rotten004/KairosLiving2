/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_zillow_details 
AS
SELECT nvl(c.formatted_address, 'UNKNOWN')                                                       AS address
          ,nvl(c.original_address_ID, 'UNKNOWN')     AS ORIGINAL_ADDRESS
          ,NVL(c.formatted_address_ID, UTILITY.FN_CONVERT_ADDRESS_ID(z.address)) AS formatted_address
          ,z.id
          ,z.zpid
          ,z.coordinates
          ,z.zestimate
          ,z.upper
          ,z.lower
          ,z.date
          ,z.rental_lower
          ,z.rental_upper
          ,z.rental_zestimate
          ,z.rental_date
          ,z.foreclosurezestimate
          ,z.zillowurl
          ,o.offmarket_zestimate
          ,CURRENT_TIMESTAMP        AS etl_inserted_date
          ,CURRENT_USER()           AS etl_inserted_by 
          ,TRUE                     AS is_current 
FROM zillow.zestimates                            AS z 
LEFT JOIN google.clean_address                    AS c ON c.original_address_ID = UTILITY.FN_CONVERT_ADDRESS_ID(z.address) AND c.is_processed = TRUE
LEFT JOIN offmarket_zestimate.offmarket_zestimate AS o ON UTILITY.FN_CONVERT_ADDRESS_ID(z.address) = REPLACE(REPLACE(UPPER(TRIM(o.address)), ',', ''), ' ', '-') AND o.is_current = TRUE
WHERE z.is_current = TRUE 
QUALIFY ROW_NUMBER() OVER(PARTITION BY COALESCE(c.formatted_address, z.address, 'UNKNOWN') ORDER BY id) = 1
;

/*ROLLBACK*/
