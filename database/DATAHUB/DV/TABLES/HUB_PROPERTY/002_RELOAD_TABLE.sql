/*CHANGE*/
INSERT OVERWRITE INTO dv.hub_property
SELECT  property_key       	
        ,formatted_address_id	
        ,formatted_address		
        ,street_number			
        ,street_name			
        ,city					
        ,state_code				
        ,LPAD(zip,5,'0') as zip					
        ,county					
        ,longitude				
        ,latitude				
        ,etl_inserted_date  	
        ,etl_inserted_by    	
        ,etl_task_key       	
        ,hash_diff_key			
  FROM dv.hub_property_bkp;

  DROP TABLE IF EXISTS dv.hub_property_bkp;

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.hub_property_bkp;