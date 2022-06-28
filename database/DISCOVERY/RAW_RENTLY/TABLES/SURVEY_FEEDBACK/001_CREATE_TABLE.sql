/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently.survey_feedback (
    survey_feedback_key     VARCHAR,
    address                 VARCHAR,
    name                    VARCHAR,
    rating                  VARCHAR,
    apply                   VARCHAR,
    improvement             VARCHAR,
    notes                   VARCHAR,
    survey_feedback         VARCHAR,
    created_at              VARCHAR,
    updated_at              VARCHAR,
    lead_activity_id        VARCHAR,
    good_arrive             VARCHAR,
    good_leave              VARCHAR,
    interest2               VARCHAR,
    access_problem          VARCHAR,
    property_problem        VARCHAR,
    etl_inserted_date      	TIMESTAMP_NTZ(9) NOT NULL,
	etl_inserted_by        	VARCHAR(100) NOT NULL,
  	etl_task_key           	NUMBER(38,0) NOT NULL,
 	hash_diff_key          	VARCHAR(40),

    CONSTRAINT pk_survey_feedback   PRIMARY KEY (survey_feedback_key),
    CONSTRAINT uk_survey_feedback   UNIQUE (address, created_at)
);

/*ROLLBACK*/
CREATE OR REPLACE TABLE raw_rently.survey_feedback (
    survey_feedback_key     VARCHAR,
    address                 VARCHAR,
    name                    NUMBER,
    rating                  VARCHAR,
    apply                   VARCHAR,
    improvement             VARCHAR,
    notes                   VARCHAR,
    survey_feedback         VARCHAR,
    created_at              TIMESTAMP_TZ,
    updated_at              TIMESTAMP_TZ,
    lead_activity_id        NUMBER,
    good_arrive             VARCHAR,
    good_leave              VARCHAR,
    interest2               VARCHAR,
    access_problem          VARCHAR,
    property_problem        VARCHAR,
    etl_inserted_date      	TIMESTAMP_NTZ(9) NOT NULL,
	etl_inserted_by        	VARCHAR(100) NOT NULL,
  	etl_task_key           	NUMBER(38,0) NOT NULL,
 	hash_diff_key          	VARCHAR(40),

    CONSTRAINT pk_survey_feedback   PRIMARY KEY (survey_feedback_key),
    CONSTRAINT uk_survey_feedback   UNIQUE (address, created_at)
);