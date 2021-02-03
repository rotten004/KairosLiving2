/*CHANGE*/
CREATE OR REPLACE TABLE stage.hub_property (
	 property_key       		VARCHAR(40)
	,formatted_address_id		VARCHAR(255)
	,formatted_address			VARCHAR(255)
	,street_number				VARCHAR(255)
	,street_name				VARCHAR(255)
	,city						VARCHAR(255)
	,state_code					VARCHAR(255)
	,zip						NUMBER(38,0)
	,county						VARCHAR(255)
	,longitude					VARCHAR(255)
	,latitude					VARCHAR(255)
	,etl_inserted_date  		TIMESTAMP_NTZ(9)
	,etl_inserted_by    		VARCHAR(100)
	,etl_task_key       		NUMBER(38,0)
);

/*ROLLBACK*/
CREATE OR REPLACE TABLE STAGE.HUB_PROPERTY (
	PROPERTY_KEY VARCHAR(40),
	ETL_TASK_KEY NUMBER(38,0),
	ETL_INSERTED_DATE TIMESTAMP_NTZ(9),
	ETL_INSERTED_BY VARCHAR(100)
);
