/*CHANGE*/
CREATE OR REPLACE TABLE stage.hub_lead (
	lead_key            	VARCHAR(40)
    ,salesforce_lead_id		VARCHAR(50)
	,formatted_address_id	VARCHAR(255)
	,formatted_address		VARCHAR(255)
	,property_key			VARCHAR(40)
	,current_status			VARCHAR(40)
	,lead_type				VARCHAR(255)
	,lead_subtype			VARCHAR(255)
	,lead_source			VARCHAR(255)
	,last_modified_date		TIMESTAMP_NTZ(9)
	,etl_inserted_date  	TIMESTAMP_NTZ(9) NOT NULL
	,etl_inserted_by    	VARCHAR(100) NOT NULL
	,etl_task_key       	NUMBER(38,0) NOT NULL
);

/*ROLLBACK*/
CREATE OR REPLACE TABLE STAGE.HUB_LEAD (
	LEAD_KEY VARCHAR(40),
	ETL_TASK_KEY NUMBER(38,0) NOT NULL,
	ETL_INSERTED_DATE TIMESTAMP_NTZ(9) NOT NULL,
	ETL_INSERTED_BY VARCHAR(100) NOT NULL
);