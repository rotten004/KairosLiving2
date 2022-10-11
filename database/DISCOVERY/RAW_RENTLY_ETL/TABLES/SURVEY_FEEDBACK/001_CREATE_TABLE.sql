/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.survey_feedback (
    address             VARCHAR,
    name                NUMBER,
    rating              VARCHAR,
    apply               VARCHAR,
    improvement         VARCHAR,
    notes               VARCHAR,
    survey_feedback     VARCHAR,
    created_at          TIMESTAMP_NTZ(9),
    updated_at          TIMESTAMP_NTZ(9),
    lead_activity_id    NUMBER,
    good_arrive         VARCHAR,
    good_leave          VARCHAR,
    interest2           VARCHAR,
    access_problem      VARCHAR,
    property_problem    VARCHAR,
	etl_inserted_date   TIMESTAMP_NTZ(9) 	NOT NULL DEFAULT CURRENT_TIMESTAMP,
    etl_inserted_by     VARCHAR 		    NOT NULL DEFAULT CURRENT_USER,
    ETL_TASK_KEY        NUMBER(38,0)        NOT NULL
);


/*ROLLBACK*/
SELECT 1;