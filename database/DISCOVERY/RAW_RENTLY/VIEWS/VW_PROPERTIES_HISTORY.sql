/*CHANGE*/
drop view if exists raw_rently_history_etl.vw_properties;

CREATE OR REPLACE VIEW raw_rently.vw_properties_history AS 
SELECT TRY_TO_NUMBER(NULLIF(id,'null'))	                            AS id
      ,TRY_TO_NUMBER(NULLIF(lockbox,'null'))	                    AS lockbox
      ,NULLIF(showing_hour_name,'null')	                            AS showing_hour_name
      ,NULLIF(address,'null')	                                    AS address
      ,NULLIF(summary,'null')	                                    AS summary
      ,NULLIF(headline,'null')	                                    AS headline
      ,NULLIF(description,'null')                                   AS description
      ,TRY_TO_DECIMAL(NULLIF(price,'null'))	                        AS price
      ,TRY_TO_DECIMAL(NULLIF(previous_rent,'null'))	                AS previous_rent
      ,TRY_TO_TIMESTAMP_NTZ(NULLIF(rent_updated_at,'null'))	        AS rent_updated_at
      ,NULLIF(status_title,'null')                 	                AS status_title
      ,TRY_TO_TIMESTAMP_NTZ(NULLIF(created_at,'null'))	            AS created_at
      ,NULLIF(active,'null')	                                    AS active
      ,TRY_TO_NUMBER(NULLIF(previous_lockbox,'null'))	            AS previous_lockbox
      ,TRY_TO_DATE(NULLIF(rent_ready_date,'null'))	                AS rent_ready_date
      ,NULLIF(lb_unassign_date,'null')	                            AS lb_unassign_date
      ,TRY_TO_TIMESTAMP_NTZ(NULLIF(inactive_date,'null'))	        AS inactive_date
      ,NULLIF(archive_date,'null')	                                AS archive_date
      ,NULLIF(unit_nbr,'null')	                                    AS unit_number
      ,NULLIF(stardard_address,'null')	                            AS stardard_address
      ,NULLIF(url,'null')	                                        AS url
      ,NULLIF(assigned_agents,'null')	                            AS assigned_agents
      ,NULLIF(lb_assigned_date,'null')	                            AS lb_assigned_date
      ,NULLIF(autoshowing_date,'null')	                            AS autoshowing_date
      ,NULLIF(agentshowing_date,'null')	                            AS agentshowing_date
      ,NULLIF(prelease_date,'null')	                                AS prelease_date
      ,NULLIF(agent_inactive_date,'null')	                        AS agent_inactive_date
      ,TRY_TO_NUMBER(NULLIF(total_showings,'null'))	                AS total_showings
      ,TRY_TO_NUMBER(NULLIF(current_week_showings,'null'))	        AS current_week_showings
      ,TRY_TO_NUMBER(NULLIF(prelease_preshow_signups,'null'))	    AS prelease_preshow_signups
      ,TRY_TO_NUMBER(NULLIF(total_calls,'null'))	                AS total_calls
      ,TRY_TO_NUMBER(NULLIF(current_week_calls,'null'))	            AS current_week_calls
      ,TRY_TO_NUMBER(NULLIF(total_inquiries,'null'))	            AS total_inquiries
      ,TRY_TO_NUMBER(NULLIF(current_week_inquiries,'null'))	        AS current_week_inquiries
      ,TRY_TO_NUMBER(NULLIF(last_7_days_leads,'null'))	            AS last_7_days_leads
      ,TRY_TO_NUMBER(NULLIF(last_8_to_14_days_leads,'null'))	    AS last_8_to_14_days_leads
      ,TRY_TO_NUMBER(NULLIF(last_15_to_30_days_leads,'null'))	    AS last_15_to_30_days_leads
      ,TRY_TO_NUMBER(NULLIF(greater_than_30_days_leads,'null'))	    AS greater_than_30_days_leads
      ,TRY_TO_NUMBER(NULLIF(last_7_days_showings,'null'))	        AS last_7_days_showings
      ,TRY_TO_NUMBER(NULLIF(last_8_to_14_days_showings,'null'))	    AS last_8_to_14_days_showings
      ,TRY_TO_NUMBER(NULLIF(last_15_to_30_days_showings,'null'))	AS last_15_to_30_days_showings
      ,TRY_TO_NUMBER(NULLIF(greater_than_30_days_showings,'null'))  AS greater_than_30_days_showings
      ,TRY_TO_NUMBER(NULLIF(interested,'null'))	                    AS interested
      ,TRY_TO_NUMBER(NULLIF(claimed_leads,'null'))	                AS claimed_leads
      ,TRY_TO_NUMBER(NULLIF(unclaimed_leads,'null'))	            AS unclaimed_leads
      ,NULLIF(tenant_name,'null')	                                AS tenant_name
      ,NULLIF(tenant_phone,'null')	                                AS tenant_phone
      ,NULLIF(access_start_date,'null')	                            AS access_start_date
      ,NULLIF(access_end_date,'null')	                            AS access_end_date
      ,NULLIF(move_in_move_out_type,'null')	                        AS move_in_move_out_type
      ,TRY_TO_NUMBER(NULLIF(hub,'null'))	                        AS hub
      ,NULLIF(pcode,'null')	                                        AS pcode
      ,NULL                                                         AS manager_app_access_allowed
      ,NULL                                                         AS manager_app_access_blocked_reason
	  ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                            AS etl_inserted_date
      ,CURRENT_USER                                                 AS etl_inserted_by 
  FROM raw_rently_history_etl.custom_properties   
 WHERE TRY_TO_NUMBER(NULLIF(id,'null')) IS NOT NULL
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_properties_history;