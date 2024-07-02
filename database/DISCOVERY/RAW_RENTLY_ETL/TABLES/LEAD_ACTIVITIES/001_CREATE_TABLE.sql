/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.lead_activities (
	id                      NUMBER,
	activity_created_at     TIMESTAMP_NTZ,
	access                  VARCHAR,
	property_id             NUMBER,
	fullname                VARCHAR,
	phone                   NUMBER,
	email                   VARCHAR,
	agent_name              VARCHAR,
	credit_card             VARCHAR,
	lead_id                 NUMBER,
	lead_created_date       TIMESTAMP_NTZ(9),
	lead_status             VARCHAR,
	account                 VARCHAR,
	source                  VARCHAR,
	total_viewings          VARCHAR,
	address                 VARCHAR,
	tag                     NUMBER,
	rating                  VARCHAR,
	feedback                VARCHAR,
	pcode                   VARCHAR,
	is_viewing              VARCHAR,
	account_id              NUMBER,
	time_zone               VARCHAR,
	ip_address				VARCHAR,
	showing_status			VARCHAR,
	etl_inserted_date 		TIMESTAMP_NTZ(9)	NOT NULL DEFAULT CURRENT_TIMESTAMP,
    etl_inserted_by 		VARCHAR 			NOT NULL DEFAULT CURRENT_USER,
	ETL_TASK_KEY            NUMBER(38,0)        NOT NULL
);

/*ROLLBACK*/
SELECT 1;