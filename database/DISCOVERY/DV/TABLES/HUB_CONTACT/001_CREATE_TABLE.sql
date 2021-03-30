/*CHANGE*/
CREATE OR REPLACE TABLE dv.hub_contact (
	 contact_key            VARCHAR(40)	NOT NULL
    ,listing_office_name    VARCHAR(765)
    ,contact_name     		VARCHAR(765)
    ,contact_phone    		VARCHAR(765)
    ,contact_email    		VARCHAR(765)
	,source_name            VARCHAR(100)
	,etl_inserted_date      TIMESTAMP_NTZ(9) NOT NULL
	,etl_inserted_by        VARCHAR(100) NOT NULL
	,etl_task_key           NUMBER(38,0) NOT NULL
	,hash_diff_key	        VARCHAR(40)

	,CONSTRAINT pk_hub_contact PRIMARY KEY (contact_key)
	,CONSTRAINT ak1_hub_contact UNIQUE (listing_office_name, contact_name, contact_phone, contact_email)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.hub_contact;