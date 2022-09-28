/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently.leads (
    leads_key           VARCHAR,	
	id                  NUMBER,
	fullname            VARCHAR,
	status              VARCHAR,
	phone               NUMBER,
	email               VARCHAR,
	assigned_agent      VARCHAR,
	creditcard          VARCHAR,
	lead_created_at     TIMESTAMP_NTZ(9),
	comments            VARCHAR,
	account             VARCHAR,
	updated_at          TIMESTAMP_NTZ(9),
    etl_inserted_date   TIMESTAMP_NTZ(9) NOT NULL,
	etl_inserted_by     VARCHAR(100) NOT NULL,
  	etl_task_key        NUMBER(38,0) NOT NULL,
 	hash_diff_key       VARCHAR(40),

    CONSTRAINT pk_leads 	PRIMARY KEY (leads_key),
	CONSTRAINT uk_leads 	UNIQUE(id)
)
;

/*ROLLBACK*/
SELECT 1;