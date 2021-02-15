/*CHANGE*/
CREATE OR REPLACE TABLE audit.test_top_errors (
    test_errors_key         NUMBER(38,0)    IDENTITY,
    test_summary_key        NUMBER(38,0)    NOT NULL,
    error_row_id            NUMBER(38,0)    NOT NULL,
    test_case_key           NUMBER(38,0),
    execution_date          TIMESTAMP_LTZ,
    db_name                 STRING,
    schema_name             STRING,
    object_name             STRING,
    test_name               STRING,
    value                   STRING,
  
    CONSTRAINT PK_test_top_errors PRIMARY KEY (test_errors_key),
    CONSTRAINT AK1_test_top_errors UNIQUE (test_summary_key, error_row_id)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS audit.test_top_errors;