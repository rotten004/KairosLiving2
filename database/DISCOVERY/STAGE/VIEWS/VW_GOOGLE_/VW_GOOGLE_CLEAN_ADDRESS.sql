/*CHANGE*/
CREATE OR REPLACE VIEW stage.vw_google_clean_address AS 
WITH src AS (
    SELECT SHA1(original_address_id) AS table_key, 
           place_id,
           original_address_id,
           formatted_address_id,
           formatted_address,
           street_number,
           street_name,
           city,
           state_code,
           zip,
           county,
           longitude,
           latitude,
           CURRENT_TIMESTAMP::timestamp_ntz(9) AS etl_inserted_date,
           etl_inserted_by,
           is_processed,
           etl_task_key,
           SHA1(UPPER(CONCAT(
                --   TRIM(NVL(place_id::STRING, 'UNKNOWN')), '|',
                  TRIM(NVL(original_address_id::STRING, 'UNKNOWN')), '|',
                  TRIM(NVL(formatted_address_id::STRING, 'UNKNOWN')), '|',
                  TRIM(NVL(formatted_address::STRING, 'UNKNOWN')), '|',
                  TRIM(NVL(street_number::STRING, 'UNKNOWN')), '|',
                  TRIM(NVL(street_name::STRING, 'UNKNOWN')), '|',
                  TRIM(NVL(city::STRING, 'UNKNOWN')), '|',
                  TRIM(NVL(state_code::STRING, 'UNKNOWN')), '|',
                  TRIM(NVL(zip::STRING, 'UNKNOWN')), '|',
                  TRIM(NVL(county::STRING, 'UNKNOWN')), '|',
                  TRIM(NVL(longitude::STRING, 'UNKNOWN')), '|',
                  TRIM(NVL(latitude::STRING, 'UNKNOWN'))))) AS hash_diff_key
      FROM stage.google_clean_address
      QUALIFY ROW_NUMBER() OVER (PARTITION BY original_address_id  ORDER BY place_id) = 1
)
-- reload unchanged records
SELECT tgt.table_key
      ,tgt.place_id
      ,tgt.original_address_id
      ,tgt.formatted_address_id
      ,tgt.formatted_address
      ,tgt.street_number
      ,tgt.street_name
      ,tgt.city
      ,tgt.state_code
      ,tgt.zip
      ,tgt.county
      ,tgt.longitude
      ,tgt.latitude
      ,tgt.etl_inserted_date
      ,tgt.etl_inserted_by
      ,tgt.is_processed
      ,tgt.hash_diff_key
      ,tgt.etl_task_key
 FROM google.clean_address AS tgt
 LEFT JOIN src ON tgt.table_key = src.table_key
WHERE src.table_key IS NULL                     --no incoming record
   OR tgt.hash_diff_key = src.hash_diff_key     --record had no differences

UNION ALL

-- inserts & updates
SELECT src.table_key
      ,src.place_id
      ,src.original_address_id
      ,src.formatted_address_id
      ,src.formatted_address
      ,src.street_number
      ,src.street_name
      ,src.city
      ,src.state_code
      ,src.zip
      ,src.county
      ,src.longitude
      ,src.latitude
      ,src.etl_inserted_date
      ,src.etl_inserted_by
      ,src.is_processed
      ,src.hash_diff_key
      ,src.etl_task_key
  FROM src
  LEFT JOIN google.clean_address AS tgt ON src.table_key = tgt.table_key
 WHERE tgt.table_key IS NULL                    --insert
    OR src.hash_diff_key <> tgt.hash_diff_key   --update
;


/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_GOOGLE_CLEAN_ADDRESS;