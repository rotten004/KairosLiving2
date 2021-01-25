--INSERT INTO datahub_prod.stage.sat_property_zillow_details 
CREATE OR REPLACE VIEW DV_STAGE.vw_sat_property_zillow_details AS
SELECT Nvl(COALESCE(c.formatted_address, z.address), 'UNKNOWN')                                                   AS address,
       c.original_address                                                                                         AS original_address,
       Upper(Replace(Trim(Replace(Nvl(COALESCE(c.formatted_address, z.address), 'UNKNOWN'), ',', '')), ' ', '-')) AS formatted_address , 
       z.id                                                                                                       AS id,
       z.zpid                                                                                                     AS zpid ,
       z.coordinates                                                                                              AS coordinates,
       z.zestimate                                                                                                AS zestimate,
       z.upper                                                                                                    AS upper ,
       z.lower                                                                                                    AS lower,
       z.date                                                                                                     AS date,
       z.rental_lower                                                                                             AS rental_lower ,
       z.rental_upper                                                                                             AS rental_upper,
       z.rental_zestimate                                                                                         AS rental_zestimate ,
       z.rental_date                                                                                              AS rental_date,
       z.foreclosurezestimate                                                                                     AS foreclosurezestimate,
       z.zillowurl                                                                                                AS zillowurl,
       o.offmarket_zestimate , 
       --@TaskKey                            AS etl_task_key, 
       CURRENT_TIMESTAMP::timestamp_ntz(9) AS etl_inserted_date, 
       CURRENT_USER()                      AS etl_inserted_by , 
       1                                   AS is_current 
  FROM zillow.zestimates z 
  LEFT JOIN google.clean_address c 
       ON upper(c.original_address) = upper(replace(trim(z.address), ' ', '-')) 
  LEFT JOIN offmarket_zestimate.offmarket_zestimate o 
       ON upper(replace(trim(z.address), ' ', '-')) = replace(replace(upper(trim(o.address)), ',', ''), ' ', '-') 
 WHERE 1=1
-- AND z.etl_inserted_date >= '@CDCMinDate' 
   AND z.is_current = true 
   AND c.is_processed = true 
   AND c.is_current = TRUE
   AND o.is_current = TRUE
qualify row_number() OVER( partition BY nvl(COALESCE(c.formatted_address, z.address), 'UNKNOWN') ORDER BY id) = 1
;

