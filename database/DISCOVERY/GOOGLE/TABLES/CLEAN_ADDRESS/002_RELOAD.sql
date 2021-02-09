/*CHANGE*/
-- fix columns
INSERT OVERWRITE INTO google.clean_address
SELECT DISTINCT 
       SHA1(UTILITY.FN_CONVERT_ADDRESS_ID(original_address))  AS table_key
      ,place_id               
      ,UTILITY.FN_CONVERT_ADDRESS_ID(original_address)        AS original_address_id
      ,UTILITY.FN_CONVERT_ADDRESS_ID(formatted_address)       AS formatted_address_id
      ,formatted_address      
      ,street_number          
      ,street_name            
      ,city                   
      ,state_code             
      ,zip                    
      ,county                 
      ,longitude              
      ,latitude               
      ,etl_inserted_date      
      ,etl_inserted_by        
      ,is_processed           
      ,SHA1(UPPER(CONCAT(
            -- TRIM(NVL(place_id::STRING, 'UNKNOWN')), '|',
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
      ,etl_task_key           
  FROM google.clean_address_old
WHERE is_current = true
QUALIFY ROW_NUMBER() OVER (PARTITION BY original_address_id ORDER BY place_id) = 1
;

/*ROLLBACK*/
