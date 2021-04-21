/*CHANGE*/
CREATE OR REPLACE TABLE dv_stage.link_lead (
	property_key			VARCHAR(40)	 	NOT NULL,
	agent_key				VARCHAR(40)  	NOT NULL,
	formatted_address_id    VARCHAR(255) 	NOT NULL, 
	listing_office_name    	VARCHAR(255) 	NOT NULL,
	listing_agent_name     	VARCHAR(255) 	NOT NULL,
	listing_agent_phone    	VARCHAR(255) 	NOT NULL,
	listing_agent_email    	VARCHAR(255) 	NOT NULL,
	salesforce_lead_id		VARCHAR,
	salesforce_status		VARCHAR,	
	is_current				BOOLEAN,
	etl_inserted_date      	TIMESTAMP_NTZ(9) NOT NULL,
	etl_inserted_by        	VARCHAR(100) 	NOT NULL,
	etl_task_key           	NUMBER(38,0) 	NOT NULL
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv_stage.link_lead;