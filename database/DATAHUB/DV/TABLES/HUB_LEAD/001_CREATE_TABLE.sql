/*CHANGE*/
CREATE OR REPLACE TABLE dv.hub_lead (
	lead_key            	VARCHAR(40) NOT NULL
    ,salesforce_lead_id		VARCHAR(50) NOT NULL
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
	,hash_diff_key			VARCHAR(40) NOT NULL

	,CONSTRAINT pk_hub_lead PRIMARY KEY (lead_key)
	,CONSTRAINT ak1_hub_lead UNIQUE (salesforce_lead_id)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS DV.HUB_LEAD
;