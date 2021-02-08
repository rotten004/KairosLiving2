/*CHANGE*/
CREATE OR REPLACE VIEW google.vw_clean_address_only AS 
SELECT 
     formatted_address_id   
    ,formatted_address      
    ,street_number          
    ,street_name            
    ,city                   
    ,state_code             
    ,zip                    
    ,county                 
    ,longitude              
    ,latitude               
  FROM google.clean_address
 WHERE is_processed = true
 QUALIFY ROW_NUMBER() OVER (PARTITION BY formatted_address_id ORDER BY etl_inserted_date DESC) = 1;

 /*ROLLBACK*/
 DROP VIEW IF EXISTS google.vw_clean_address_only;