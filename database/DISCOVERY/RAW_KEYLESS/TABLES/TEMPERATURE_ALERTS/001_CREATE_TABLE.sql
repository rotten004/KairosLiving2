/*CHANGE*/
CREATE OR REPLACE TABLE RAW_KEYLESS.TEMPERATURE_ALERTS (
    TABLE_KEY                           VARCHAR(500) NOT NULL
    ,HUB_ID                             VARCHAR(500) NOT NULL
    ,YARDI_ID                           VARCHAR(500) NOT NULL
    ,THERMOSTAT_ID                      VARCHAR(500) NOT NULL
    ,ADDRESS                            VARCHAR(255)
    ,CITY                               VARCHAR(255)
    ,STATE                              VARCHAR(255)
    ,ZIPCODE                            VARCHAR(255)
    ,MASTER_STATUS                      VARCHAR(255)
    ,ON_HOLD                            VARCHAR(255)   
    ,HOLD_REASON                        VARCHAR(255)
    ,HOLD_START_DATE                    DATE
    ,ROOM_TEMPERATURE                   FLOAT
    ,COOLING_SETPOINT                   FLOAT
    ,HEATING_SETPOINT                   FLOAT
    ,OPERATING_STATE                    VARCHAR(255)
    ,TEMPERATURE_ALERT_DATE             DATE
    ,FAN                                VARCHAR(255)
    ,MODE                               VARCHAR(255)
    ,UNIT_STATUS                        VARCHAR(255)
    ,ROOM_HUMIDITY                      NUMBER
    ,ETL_INSERTED_DATE                  TIMESTAMP_NTZ(9) NOT NULL
    ,ETL_INSERTED_BY                    VARCHAR(255) NOT NULL
    ,ETL_TASK_KEY                       NUMBER(38,0) NOT NULL
    ,HASH_DIFF_KEY                      VARCHAR(40) NOT NULL

    ,CONSTRAINT PK_RAWKEYLESS_TEMPERATURE_ALERTS PRIMARY KEY (TABLE_KEY)
    ,CONSTRAINT UK_RAWKEYLESS_TEMPERATURE_ALERTS UNIQUE (THERMOSTAT_ID, ETL_INSERTED_DATE)    
);

/*ROLLBACK*/

DROP TABLE IF EXISTS RAW_KEYLESS.TEMPERATURE_ALERTS;