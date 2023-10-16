/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.all_devices_export (
    
    property_id                         NUMBER(38,0),
    property_name                       VARCHAR,
    unit_number                         NUMBER(38,0),
    property_address                    VARCHAR,
    pms_datapull_id                     VARCHAR,
    vacancy_status                      VARCHAR,
    hub_serial_number                   NUMBER(38,0),
    hub_status                          VARCHAR,
    device_type                         VARCHAR,
    device_name                         VARCHAR,
    device_manufacturer                 VARCHAR,
    product_name                        VARCHAR,
    device_last_reported_connect_status VARCHAR,
    device_signal_strength              VARCHAR,
    device_last_reported_state          VARCHAR,
    device_last_reported_battery_status VARCHAR,
    code_status                         VARCHAR,
    room_temperature                    NUMBER(38,0),
    operating_status                    VARCHAR,
    cooling_setpoint                    VARCHAR,
    heating_setpoint                    VARCHAR,
    device_errors                       VARCHAR,
    company_name                        VARCHAR,
    api_code                            VARCHAR,

    etl_inserted_date 	                TIMESTAMP_NTZ(9)	NOT NULL DEFAULT CURRENT_TIMESTAMP,
    etl_inserted_by 	                VARCHAR 		    NOT NULL DEFAULT CURRENT_USER,
    is_current                          BOOLEAN             NOT NULL,
    ETL_TASK_KEY                        NUMBER(38,0)        NOT NULL
);


/*ROLLBACK*/

SELECT 1;