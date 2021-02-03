/*CHANGE*/
--remove bad records (want one record per original_address_id and formatted_address_id)
INSERT OVERWRITE INTO google.clean_address
SELECT table_key, place_id, original_address_id, formatted_address_id, formatted_address, street_number, 
       street_name, city, state_code, zip, county, longitude, latitude, 
       etl_inserted_date,
       etl_inserted_by,
       is_processed,
       hash_diff_key,
       etl_task_key
  FROM google.clean_address
QUALIFY ROW_NUMBER() OVER (PARTITION BY original_address_id ORDER BY etl_task_key DESC) = 1
;

DELETE FROM google.clean_address
 WHERE formatted_address_id LIKE '%+%';

/*ROLLBACK*/
