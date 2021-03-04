/*CHANGE*/
INSERT OVERWRITE INTO dv.hub_property
SELECT  property_key       	
        ,formatted_address_id	
        ,formatted_address		
        ,street_number			
        ,street_name	
        ,NULLIF(TRIM(CONCAT(NVL(street_number,''), ' ', NVL(street_name,''))),'') AS street_address
        ,city					
        ,state_code				
        ,LPAD(zip,5,'0') as zip					
        ,county					
        ,longitude				
        ,latitude				
        ,etl_inserted_date  	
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
FROM dv.hub_property_bkp
;

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.hub_property_bkp;