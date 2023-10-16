/*CHANGE*/
DROP VIEW IF EXISTS raw_rently_etl.vw_rently_all_devices_export;
CREATE OR REPLACE VIEW raw_rently_etl.vw_all_devices_export AS (
    SELECT TRY_TO_NUMBER($1)                            AS	property_id,
        $2	                                            AS	property_name,
        TRY_TO_NUMBER($3)	                            AS	unit_number,
        $4              	                            AS	property_address,
        $5                                              AS  pms_datapull_id,
        $6                                              AS  vacancy_status,
        TRY_TO_NUMBER($7)                               AS  hub_serial_number,
        $8                                              AS  hub_status,
        $9                                              AS  device_type,
        $10                                             AS  device_name,
        $11                                             AS  device_manufacturer,
        $12                                             AS  product_name,
        $13                                             AS  device_last_reported_connect_status,
        $14                                             AS  device_signal_strength,
        $15                                             AS  device_last_reported_state,
        $16                                             AS  device_last_reported_battery_status,
        $17                                             AS  codes_status,
        TRY_TO_NUMBER($18)                              AS  room_temperature,
        $19                                             AS  operating_status,
        $20                                             AS  cooling_setpoint,
        $21                                             AS  heating_setpoint,
        $22                                             AS  device_errors,
        $23                                             AS  company_name,
        $24                                             AS  api_code,

	    CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)             AS  etl_inserted_date,
        CURRENT_USER                                    AS  etl_inserted_by,
        TRUE                                            AS  is_current
    FROM @STAGE.AZSTAGE/RENTLY/all_devices_export/ (file_format => 'STAGE.CSV_FORMAT_OLD') t
)
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently_etl.vw_all_devices_export;