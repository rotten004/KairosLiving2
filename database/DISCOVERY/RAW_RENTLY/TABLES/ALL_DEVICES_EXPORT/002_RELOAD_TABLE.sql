/*CHANGE*/
INSERT OVERWRITE INTO RAW_RENTLY.ALL_DEVICES_EXPORT
SELECT
    all_devices_key
    ,property_id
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
    ,null as api_code
    ,etl_inserted_date
    ,etl_inserted_by
    ,is_current
    ,ETL_TASK_KEY
    ,hash_diff_key
          

FROM RAW_RENTLY.ALL_DEVICES_EXPORT_BKP;

/*ROLLBACK*/
SELECT 1;