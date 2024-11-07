/*CHANGE*/

CREATE OR REPLACE TABLE RAW_KEYLESS_ETL.UNPLUGGED_HUB_EVENTS (
    HUB_ID                              VARCHAR(500) NOT NULL
    ,PROPERTY_ID                        VARCHAR(500) NOT NULL
    ,YARDI_ID                           VARCHAR(500) NOT NULL
    ,ADDRESS                            VARCHAR(255)
    ,CITY                               VARCHAR(255)
    ,STATE                              VARCHAR(255)
    ,ZIPCODE                            VARCHAR(255)
    ,MASTER_STATUS                      VARCHAR(255)
    ,ON_HOLD                            VARCHAR(255)   
    ,HOLD_REASON                        VARCHAR(255)
    ,HOLD_START_DATE                    DATE
    ,EVENT_ACTIVITY_TEXT                VARCHAR NOT NULL
    ,EVENT_ACTIVITY_CREATED_AT          DATE NOT NULL

    ,ETL_INSERTED_DATE                  TIMESTAMP_NTZ(9) NOT NULL
    ,ETL_INSERTED_BY                    VARCHAR(255) NOT NULL    
);

/*ROLLBACK*/

DROP TABLE IF EXISTS RAW_KEYLESS_ETL.UNPLUGGED_HUB_EVENTS;