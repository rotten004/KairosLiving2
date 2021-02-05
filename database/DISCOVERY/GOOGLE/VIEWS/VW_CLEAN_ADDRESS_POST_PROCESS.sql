/*CHANGE*/
CREATE OR REPLACE VIEW google.vw_clean_address_post_process AS 
-- No changes
SELECT C.table_key,
       C.place_id,
       C.original_address_id,
       C.formatted_address_id,
       C.formatted_address,
       C.street_number,
       C.street_name,
       C.city,
       C.state_code,
       C.zip,
       C.county,
       C.longitude,
       C.latitude,
       C.etl_inserted_date,
       C.etl_inserted_by,
       C.is_processed,
       C.hash_diff_key,
       C.etl_task_key
FROM   google.clean_address C
WHERE  is_processed = true
   OR  formatted_address NOT IN (SELECT address FROM stage.google_unprocessed_lead)

UNION

-- Update Is_processed
SELECT C.table_key,
       C.place_id,
       C.original_address_id,
       C.formatted_address_id,
       C.formatted_address,
       C.street_number,
       C.street_name,
       C.city,
       C.state_code,
       C.zip,
       C.county,
       C.longitude,
       C.latitude,
       C.etl_inserted_date,
       C.etl_inserted_by,
       true AS is_processed,
       C.hash_diff_key,
       C.etl_task_key
FROM   google.clean_address C
WHERE  C.is_processed = false
       AND formatted_address IN (SELECT address FROM stage.google_unprocessed_lead)
; 

/*ROLLBACK*/
DROP VIEW IF EXISTS google.vw_clean_address_post_process;