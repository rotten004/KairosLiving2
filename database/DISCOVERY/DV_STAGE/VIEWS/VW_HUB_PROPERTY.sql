/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_hub_property AS
SELECT SHA1(formatted_address_id) AS property_key,
       formatted_address_id,
       formatted_address,
       street_number,
       street_name,
       NULLIF(TRIM(CONCAT(NVL(street_number,''), ' ', NVL(street_name,''))),'') AS street_address, 
       city,
       state_code,
       zip,
       county,
       longitude,
       latitude,
       true AS is_current,
       etl_inserted_date,
       CURRENT_USER()           AS etl_inserted_by 
  FROM google.clean_address
 WHERE is_processed = true
 QUALIFY ROW_NUMBER() OVER (PARTITION BY formatted_address_id ORDER BY etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
SELECT 1;