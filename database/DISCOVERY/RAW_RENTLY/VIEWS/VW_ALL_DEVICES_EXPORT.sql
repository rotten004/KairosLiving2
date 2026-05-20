/*CHANGE*/
CREATE OR REPLACE VIEW RAW_RENTLY.VW_ALL_DEVICES_EXPORT AS 
SELECT 
    property_id
    ,property_name
    ,unit_number
    ,property_address
    ,pms_datapull_id
    ,vacancy_status
    ,hub_serial_number
    ,hub_status
    ,device_type
    ,device_name
    ,device_manufacturer
    ,product_name
    ,device_last_reported_connect_status
    ,device_signal_strength
    ,device_last_reported_state
    ,device_last_reported_battery_status
    ,code_status
    ,room_temperature
    ,operating_status
    ,cooling_setpoint
    ,heating_setpoint
    ,device_errors
    ,company_name
    ,api_code
    ,etl_inserted_date
    ,etl_inserted_by
    ,ETL_TASK_KEY
    ,is_current                             
FROM RAW_RENTLY_ETL.ALL_DEVICES_EXPORT
WHERE property_id is not null 
AND SHA1(UPPER(CONCAT_WS('|',
        property_id,
        api_code,
        device_type,
        device_name,
        product_name,
        hub_serial_number
    ))) IS NOT NULL
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_RENTLY.VW_ALL_DEVICES_EXPORT;