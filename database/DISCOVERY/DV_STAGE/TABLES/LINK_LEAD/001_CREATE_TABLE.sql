/*CHANGE*/
CREATE OR REPLACE TABLE dv_stage.link_lead (
    property_key                VARCHAR(40)	 	 NOT NULL
	,contact_key                VARCHAR(40)  	 NOT NULL
	,lead_source 				VARCHAR(50)		 NOT NULL 
	,lead_date                  DATE 			 NOT NULL 
    ,deal_source                VARCHAR(50)      NOT NULL 
	,formatted_address_id       VARCHAR(255) 	 NOT NULL
	,original_address_id		VARCHAR(255)	 NOT NULL 
	,salesforce_lead_id         VARCHAR(50)
	,salesforce_status          VARCHAR(50)
	,etl_inserted_date          TIMESTAMP_NTZ(9) NOT NULL
	,etl_inserted_by            VARCHAR(100) 	 NOT NULL
	,etl_task_key               NUMBER(38,0) 	 NOT NULL
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv_stage.link_lead;