/*CHANGE*/
CREATE OR REPLACE TABLE audit.test_cases (
    test_case_key       NUMBER(30,0)    IDENTITY,
    db_name             STRING  NOT NULL,
    schema_name         STRING  NOT NULL,
    object_name         STRING  NOT NULL,
    test_name           STRING  NOT NULL,
    test_sql            STRING  NOT NULL,
    is_business_test    BOOLEAN DEFAULT false,

    CONSTRAINT pk_test_cases PRIMARY KEY (test_case_key),
    CONSTRAINT ak1_test_cases UNIQUE (db_name, schema_name, object_name, test_name)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS audit.test_cases;