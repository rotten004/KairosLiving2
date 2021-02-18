/*CHANGE*/
CREATE OR REPLACE TABLE audit.test_summary (
    test_summary_key        NUMBER(38,0)    IDENTITY,
    test_case_key           NUMBER(38,0)    NOT NULL,
    execution_date          TIMESTAMP_NTZ   NOT NULL,
    db_name                 STRING,
    schema_name             STRING,
    object_name             STRING,
    test_name               STRING,
    error_count             NUMBER(38,0)    NOT NULL,
    sql_text                STRING,
  
    CONSTRAINT PK_test_summary PRIMARY KEY (test_summary_key),
    CONSTRAINT AK1_test_summary UNIQUE (test_case_key, execution_date)
);


/*ROLLBACK*/
DROP TABLE IF EXISTS audit.test_summary;