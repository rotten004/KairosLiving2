/*CHANGE*/
CREATE OR REPLACE VIEW stage.vw_hub_property AS 
WITH src AS (
    SELECT  property_key       	
            ,formatted_address_id	
            ,formatted_address		
            ,street_number			
            ,street_name	
            ,street_address 
            ,city					
            ,state_code				
            ,zip					
            ,county					
            ,longitude				
            ,latitude				
            ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ AS etl_inserted_date	  	
            ,etl_inserted_by    	
            ,etl_task_key       	
            ,SHA1(UPPER(CONCAT(
                    TRIM(NVL(formatted_address::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(street_number::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(street_name::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(street_address::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(city::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(state_code::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(zip::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(county::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(longitude::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(latitude::STRING, 'UNKNOWN'))
                ))) AS hash_diff_key
      FROM stage.hub_property
)
--no changes
SELECT tgt.*
  FROM dv.hub_property AS tgt
  LEFT JOIN src ON tgt.property_key = src.property_key
 WHERE src.property_key IS NULL                 --no new record to process
    OR src.hash_diff_key = tgt.hash_diff_key    --no changes
 
 UNION ALL
 
--inserts/updates
SELECT src.*
  FROM src
  LEFT JOIN dv.hub_property tgt ON src.property_key = tgt.property_key
 WHERE tgt.property_key IS NULL                 --new record
    OR tgt.hash_diff_key <> src.hash_diff_key   --update
;


/*ROLLBACK*/
SELECT 1;