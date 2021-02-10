/*CHANGE*/
INSERT OVERWRITE INTO google.clean_address
SELECT DISTINCT 
       table_key
      ,place_id               
      ,original_address_id
      ,formatted_address_id
      ,formatted_address      
      ,street_number          
      ,street_name            
      ,city                   
      ,state_code             
      ,LPAD(zip,5,'0') AS zip                    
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
            TRIM(NVL(LPAD(zip,5,'0')::STRING, 'UNKNOWN')), '|',
            TRIM(NVL(county::STRING, 'UNKNOWN')), '|',
            TRIM(NVL(longitude::STRING, 'UNKNOWN')), '|',
            TRIM(NVL(latitude::STRING, 'UNKNOWN'))))) AS hash_diff_key          
      ,etl_task_key           
  FROM google.clean_address_bkp
QUALIFY ROW_NUMBER() OVER (PARTITION BY original_address_id ORDER BY place_id) = 1
;
/*ROLLBACK*/
