/*CHANGE*/
CREATE OR REPLACE TABLE dv.sat_contact (
	contact_key             VARCHAR(40)
	,listing_office_name    VARCHAR(150)
	,contact_name     		VARCHAR(100)
	,contact_phone    		VARCHAR(25)
	,contact_email    		VARCHAR(150)
	,source_name            VARCHAR(50)
	,hash_diff_key          VARCHAR(40)
	,etl_task_key           NUMBER(38,0) 	 	NOT NULL
	,etl_inserted_date      TIMESTAMP_NTZ(9) 	NOT NULL
	,etl_inserted_by        VARCHAR(100) 		NOT NULL

	,CONSTRAINT pk_sat_contact  PRIMARY KEY (contact_key)
	,CONSTRAINT ak1_sat_contact UNIQUE (listing_office_name, contact_name, contact_phone, contact_email, source_name)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS DV.SAT_AGENT_HC
;