/*CHANGE*/

CREATE OR REPLACE TABLE RAW_SLACK_ETL.TEMPERATURE_ALERTS (
    HUB_ID                              VARCHAR(500) NOT NULL
    ,YARDI_ID                           VARCHAR(500)
    ,THERMOSTAT_ID                      VARCHAR(500)
    ,FULL_ADDRESS                       VARCHAR(500)
    ,MASTER_STATUS                      VARCHAR(255)
    ,ON_HOLD                            VARCHAR(255)   
    ,HOLD_REASON                        VARCHAR(255)
    ,HOLD_START_DATE                    VARCHAR(255)
    ,ROOM_TEMPERATURE                   VARCHAR(255)
    ,COOLING_SETPOINT                   VARCHAR(255)
    ,HEATING_SETPOINT                   VARCHAR(255)    
    ,OPERATING_STATE                    VARCHAR(255)
    ,FAN                                VARCHAR(255)
    ,MODE                               VARCHAR(255)
    ,UNIT_STATUS                        VARCHAR(255)
    ,ROOM_HUMIDITY                      VARCHAR(255)
    ,TEMPERATURE_ALERT_DATE             DATE
    ,SLACK_LIST_ITEM_ID                 VARCHAR(250)
    ,SLACK_LIST_ITEM_OWNER              VARCHAR(500)
    ,SLACK_LIST_ITEM_NOTES              VARCHAR

    ,ETL_INSERTED_DATE                  TIMESTAMP_NTZ(9) NOT NULL
    ,ETL_INSERTED_BY                    VARCHAR(255) NOT NULL
    ,DATA_EXPORT_DTM                    TIMESTAMP_NTZ(9)
    ,IS_CURRENT                         BOOLEAN NOT NULL    
);

/*ROLLBACK*/
DROP TABLE IF EXISTS RAW_SLACK_ETL.UNPLUGGED_HUB_EVENTS;