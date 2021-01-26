/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_zillow_details 
AS
SELECT COALESCE(c.formatted_address, z.address, 'UNKNOWN')                                                       AS address
          ,c.original_address
          ,UPPER(REPLACE(TRIM(REPLACE(COALESCE(c.formatted_address, z.address, 'UNKNOWN'), ',', '')), ' ', '-')) AS formatted_address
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
LEFT JOIN google.clean_address                    AS c ON UPPER(c.original_address) = UPPER(REPLACE(TRIM(z.address), ' ', '-')) AND c.is_processed = TRUE AND c.is_current = TRUE 
LEFT JOIN offmarket_zestimate.offmarket_zestimate AS o ON UPPER(REPLACE(TRIM(z.address), ' ', '-')) = REPLACE(REPLACE(UPPER(TRIM(o.address)), ',', ''), ' ', '-') AND o.is_current = TRUE
WHERE z.is_current = TRUE 
QUALIFY ROW_NUMBER() OVER(PARTITION BY COALESCE(c.formatted_address, z.address, 'UNKNOWN') ORDER BY id) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_sat_property_zillow_details 
;