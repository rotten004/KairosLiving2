/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently.properties_status_history (
     property_status_history_key            VARCHAR          NOT NULL
    ,id                                     NUMBER           NOT NULL
    ,status_date                            DATE             NOT NULL
    ,active                                 BOOLEAN
    ,status_title                           VARCHAR
    ,price                                  DECIMAL
    ,ETL_INSERTED_DATE                      TIMESTAMP_NTZ(9) NOT NULL
    ,ETL_INSERTED_BY                        VARCHAR(100)     NOT NULL
    ,ETL_TASK_KEY                           NUMBER(38,0)     NOT NULL
    ,HASH_DIFF_KEY                          VARCHAR(40)      NOT NULL 

    ,CONSTRAINT pk_properties_status_history PRIMARY KEY (property_status_history_key)
    ,CONSTRAINT uk_properties_status_history UNIQUE (id,status_date)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_rently.properties_status_history;