/*CHANGE*/

INSERT OVERWRITE INTO raw_rently.lead_activities

SELECT
    lead_activities_key
	,id
	,activity_created_at
	,access
	,property_id
	,fullname
	,phone
	,email
	,agent_name
	,credit_card
	,lead_id
	,lead_created_date
	,lead_status
	,account
	,source
	,total_viewings
	,address
	,tag
	,rating
	,feedback
	,pcode
	,is_viewing
	,account_id
	,time_zone
	,null as ip_address
	,null as showing_status
    ,etl_inserted_date
	,etl_inserted_by
  	,etl_task_key
 	,hash_diff_key

FROM raw_rently.lead_activities_bkp;

/*ROLLBACK*/
SELECT 1;
