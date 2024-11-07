/*CHANGE*/

CREATE OR REPLACE TABLE RAW_SLACK_ETL.UNPLUGGED_HUB_EVENTS (
    HUB_ID                              VARCHAR(500) NOT NULL
    ,YARDI_ID                           VARCHAR(500)
    ,FULL_ADDRESS                       VARCHAR(500)
    ,MASTER_STATUS                      VARCHAR(255)
    ,ON_HOLD                            VARCHAR(255)   
    ,HOLD_REASON                        VARCHAR(255)
    ,HOLD_START_DATE                    VARCHAR(255)
    ,EVENT_ACTIVITY_TEXT                VARCHAR NOT NULL
    ,EVENT_ACTIVITY_CREATED_AT          DATE NOT NULL
    ,SLACK_LIST_ITEM_ID                 VARCHAR(250)

    ,ETL_INSERTED_DATE                  TIMESTAMP_NTZ(9) NOT NULL
    ,ETL_INSERTED_BY                    VARCHAR(255) NOT NULL
    ,DATA_EXPORT_DTM                    TIMESTAMP_NTZ(9)
    ,IS_CURRENT                         BOOLEAN NOT NULL    
);

/*ROLLBACK*/

DROP TABLE IF EXISTS RAW_SLACK_ETL.UNPLUGGED_HUB_EVENTS;