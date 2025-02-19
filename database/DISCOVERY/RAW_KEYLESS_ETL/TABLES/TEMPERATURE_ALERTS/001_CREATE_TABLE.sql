/*CHANGE*/

CREATE OR REPLACE TABLE RAW_KEYLESS_ETL.TEMPERATURE_ALERTS (
    HUB_ID                              VARCHAR(500) NOT NULL
    ,PROPERTY_ID                        VARCHAR(500) NOT NULL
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
    ,ROOM_TEMPERATURE                   NUMBER
    ,COOLING_SETPOINT                   NUMBER
    ,HEATING_SETPOINT                   NUMBER
    ,OPERATING_STATE                    VARCHAR(255)
    --,TEMPERATURE_ALERT_DATE             DATE
    ,FAN                                VARCHAR(255)
    ,MODE                               VARCHAR(255)
    ,UNIT_STATUS                        VARCHAR(255)
    ,ROOM_HUMIDITY                      NUMBER

    ,ETL_INSERTED_DATE                  TIMESTAMP_NTZ(9) NOT NULL
    ,ETL_INSERTED_BY                    VARCHAR(255) NOT NULL)
    ;

/*ROLLBACK*/

DROP TABLE IF EXISTS RAW_KEYLESS_ETL.TEMPERATURE_ALERTS;