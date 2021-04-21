/*CHANGE*/
CREATE OR REPLACE TABLE dv_stage.hub_property (
	 property_key       		VARCHAR(40)
	,formatted_address_id		VARCHAR(255)
	,formatted_address			VARCHAR(255)
	,street_number				VARCHAR(255)
	,street_name				VARCHAR(255)
    ,street_address             VARCHAR(255)
	,city						VARCHAR(255)
	,state_code					VARCHAR(255)
	,zip						VARCHAR(10)
	,county						VARCHAR(255)
	,longitude					VARCHAR(255)
	,latitude					VARCHAR(255)
	,is_current					BOOLEAN
	,etl_inserted_date  		TIMESTAMP_NTZ(9)
	,etl_inserted_by    		VARCHAR(100)
	,etl_task_key       		NUMBER(38,0)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv_stage.hub_property;