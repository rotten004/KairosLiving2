/*CHANGE*/
CREATE OR REPLACE VIEW raw_rently.vw_lead_activities AS 
SELECT id,
       activity_created_at,
       access,
       property_id,
       fullname,
       phone,
       email,
       agent_name,
       credit_card,
       lead_id,
       lead_created_date,
       lead_status,
       account,
       source,
       total_viewings,
       address,
       tag,
       rating,
       feedback,
       pcode,
       is_viewing,
       account_id,
       time_zone,
       ip_address,
       showing_status,
	     etl_inserted_date,
       etl_inserted_by
  FROM raw_rently_etl.lead_activities
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_lead_activities;