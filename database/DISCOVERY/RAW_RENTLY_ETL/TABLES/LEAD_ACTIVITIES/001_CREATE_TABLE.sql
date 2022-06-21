/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.lead_activities (
	id                      NUMBER,
	activity_created_at     TIMESTAMP_TZ,
	access                  VARCHAR,
	property_id             NUMBER,
	fullname                VARCHAR,
	phone                   NUMBER,
	email                   VARCHAR,
	agent_name              VARCHAR,
	credit_card             VARCHAR,
	lead_id                 NUMBER,
	lead_created_date       TIMESTAMP_TZ,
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
    etl_inserted_by 		VARCHAR 		NOT NULL DEFAULT CURRENT_USER, 
	etl_inserted_dtm 		TIMESTAMP_NTZ 	NOT NULL DEFAULT CURRENT_TIMESTAMP
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_rently_etl.lead_activities