/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently.lead_activities (
	lead_activities_key		VARCHAR,
	id                      VARCHAR,
	activity_created_at     VARCHAR,
	access                  VARCHAR,
	property_id             VARCHAR,
	fullname                VARCHAR,
	phone                   VARCHAR,
	email                   VARCHAR,
	agent_name              VARCHAR,
	credit_card             VARCHAR,
	lead_id                 VARCHAR,
	lead_created_date       VARCHAR,
	lead_status             VARCHAR,
	account                 VARCHAR,
	source                  VARCHAR,
	total_viewings          VARCHAR,
	address                 VARCHAR,
	tag                     VARCHAR,
	rating                  VARCHAR,
	feedback                VARCHAR,
	pcode                   VARCHAR,
	is_viewing              VARCHAR,
	account_id              VARCHAR,
	time_zone               VARCHAR,
    etl_inserted_date      	TIMESTAMP_NTZ(9) NOT NULL,
	etl_inserted_by        	VARCHAR(100) NOT NULL,
  	etl_task_key           	NUMBER(38,0) NOT NULL,
 	hash_diff_key          	VARCHAR(40),

	CONSTRAINT pk_lead_activities 	PRIMARY KEY (lead_activities_key),
	CONSTRAINT uk_lead_activities 	UNIQUE (id)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_rently.lead_activities