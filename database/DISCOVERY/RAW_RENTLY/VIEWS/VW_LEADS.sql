/*CHANGE*/
CREATE OR REPLACE VIEW raw_rently.vw_leads AS 
SELECT id,	
       fullname,
       status,	
       phone,	
       email,	
       assigned_agent,	
       creditcard,	
       lead_created_at,	
       comments,
       account,
       updated_at,
       etl_inserted_date,
       etl_inserted_by
  FROM raw_rently_etl.leads 
;
/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_leads;