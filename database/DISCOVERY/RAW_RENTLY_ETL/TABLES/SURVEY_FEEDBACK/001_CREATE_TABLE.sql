/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.survey_feedback (
    address             VARCHAR,
    name                VARCHAR,
    rating              VARCHAR,
    apply               VARCHAR,
    improvement         VARCHAR,
    notes               VARCHAR,
    survey_feedback     VARCHAR,
    created_at          VARCHAR,
    updated_at          VARCHAR,
    lead_activity_id    VARCHAR,
    good_arrive         VARCHAR,
    good_leave          VARCHAR,
    interest2           VARCHAR,
    access_problem      VARCHAR,
    property_problem    VARCHAR,
    etl_inserted_by     VARCHAR 		NOT NULL DEFAULT CURRENT_USER, 
	etl_inserted_dtm    TIMESTAMP_NTZ 	NOT NULL DEFAULT CURRENT_TIMESTAMP
);

/*ROLLBACK*/
CREATE OR REPLACE TABLE raw_rently_etl.survey_feedback (
    address             VARCHAR,
    name                NUMBER,
    rating              VARCHAR,
    apply               VARCHAR,
    improvement         VARCHAR,
    notes               VARCHAR,
    survey_feedback     VARCHAR,
    created_at          TIMESTAMP_TZ,
    updated_at          TIMESTAMP_TZ,
    lead_activity_id    NUMBER,
    good_arrive         VARCHAR,
    good_leave          VARCHAR,
    interest2           VARCHAR,
    access_problem      VARCHAR,
    property_problem    VARCHAR,
    etl_inserted_by     VARCHAR 		NOT NULL DEFAULT CURRENT_USER, 
	etl_inserted_dtm    TIMESTAMP_NTZ 	NOT NULL DEFAULT CURRENT_TIMESTAMP
);
