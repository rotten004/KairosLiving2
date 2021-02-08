/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_zillow_details AS
SELECT c.formatted_address      AS address
      ,c.formatted_address_ID   AS ORIGINAL_ADDRESS
      ,c.formatted_address_ID   AS formatted_address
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
  FROM dv_stage.vw_hub_property c
  LEFT JOIN zillow.zestimates z ON c.formatted_address_ID = UTILITY.FN_CONVERT_ADDRESS_ID(z.address) AND z.is_current = true
  LEFT JOIN offmarket_zestimate.offmarket_zestimate AS o ON c.formatted_address_ID = UTILITY.FN_CONVERT_ADDRESS_ID(o.address) AND o.is_current = true
 WHERE z.address is not null
   OR o.address is not null
QUALIFY ROW_NUMBER() OVER(PARTITION BY c.formatted_address_id ORDER BY id) = 1
;
/*ROLLBACK*/
