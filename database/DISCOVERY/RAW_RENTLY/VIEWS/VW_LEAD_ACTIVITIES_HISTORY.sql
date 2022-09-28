/*CHANGE*/
DROP VIEW IF EXISTS raw_rently_history_etl.vw_lead_activities;

CREATE OR REPLACE VIEW raw_rently.vw_lead_activities_history AS 
SELECT TRY_TO_NUMBER(NULLIF(id,'null'))	                        AS id
      ,TRY_TO_TIMESTAMP_NTZ(NULLIF(activity_created_at,'null'))  AS activity_created_at
      ,NULLIF(access,'null')                                    AS access 
      ,TRY_TO_NUMBER(NULLIF(property_id,'null'))                AS property_id
      ,NULLIF(fullname,'null')                                  AS fullname 
      ,TRY_TO_NUMBER(NULLIF(phone,'null'))	                    AS phone
      ,NULLIF(email,'null')                                     AS email 
      ,NULLIF(agent_name,'null')                                AS agent_name
      ,NULLIF(credit_card,'null')                               AS credit_card 
      ,TRY_TO_NUMBER(NULLIF(lead_id,'null'))	                AS lead_id
      ,TRY_TO_TIMESTAMP_NTZ(NULLIF(lead_created_date,'null'))	AS lead_created_date
      ,NULLIF(lead_status,'null')                               AS lead_status
      ,NULLIF(account,'null')                                   AS account 
      ,NULLIF(source,'null')                                    AS source 
      ,NULLIF(total_viewings,'null')                            AS total_viewings 
      ,NULLIF(address,'null')                                   AS address
      ,TRY_TO_NUMBER(NULLIF(tag,'null'))                        AS tag
      ,NULLIF(rating,'null')                                    AS rating 
      ,NULLIF(feedback,'null')                                  AS feedback
      ,NULLIF(pcode,'null')                                     AS pcode 
      ,NULLIF(is_viewing,'null')                                AS is_viewing 
      ,TRY_TO_NUMBER(NULLIF(account_id,'null'))	                AS account_id
      ,NULLIF(time_zone,'null')                                 AS time_zone 
	  ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                        AS etl_inserted_date
      ,CURRENT_USER                                             AS etl_inserted_by
  FROM raw_rently_history_etl.custom_leadactivities
 WHERE TRY_TO_NUMBER(NULLIF(id,'null')) IS NOT NULL 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_lead_activities_history;