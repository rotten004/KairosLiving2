/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently.all_devices_export (
    all_devices_key                     VARCHAR         NOT NULL,
    property_id                         NUMBER(38,0)    NOT NULL,
    property_name                       VARCHAR,
    unit_number                         NUMBER(38,0),
    property_address                    VARCHAR,
    pms_datapull_id                     VARCHAR,
    vacancy_status                      VARCHAR,
    hub_serial_number                   NUMBER(38,0),
    hub_status                          VARCHAR,
    device_type                         VARCHAR,
    device_name                         VARCHAR         NOT NULL,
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
    etl_task_key                        NUMBER(38,0)        NOT NULL,
    hash_diff_key                       VARCHAR(40)         NOT NULL,

    CONSTRAINT pk_all_devices           PRIMARY KEY (all_devices_key, etl_inserted_date),
    CONSTRAINT uk_all_devices           UNIQUE (hub_serial_number, device_name, etl_inserted_date)
);


/*ROLLBACK*/

CREATE OR REPLACE TABLE raw_rently.all_devices_export (
    all_devices_key                     VARCHAR         NOT NULL,
    property_id                         NUMBER(38,0)    NOT NULL,
    property_name                       VARCHAR,
    unit_number                         NUMBER(38,0),
    property_address                    VARCHAR,
    pms_datapull_id                     VARCHAR,
    vacancy_status                      VARCHAR,
    hub_serial_number                   NUMBER(38,0),
    hub_status                          VARCHAR,
    device_type                         VARCHAR,
    device_name                         VARCHAR         NOT NULL,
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

    etl_inserted_date 	                TIMESTAMP_NTZ(9)	NOT NULL DEFAULT CURRENT_TIMESTAMP,
    etl_inserted_by 	                VARCHAR 		    NOT NULL DEFAULT CURRENT_USER,
    is_current                          BOOLEAN             NOT NULL,
    etl_task_key                        NUMBER(38,0)        NOT NULL,
    hash_diff_key                       VARCHAR(40)         NOT NULL
);