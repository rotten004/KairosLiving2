/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.vendor_access(
    id                  NUMBER,
    name                VARCHAR,
    call_in_date        TIMESTAMP_NTZ(9),
    phone               VARCHAR,
    property            VARCHAR,
    lockbox             NUMBER,
    unit_number         NUMBER,
    accesstype          VARCHAR,
    vendor_phone        VARCHAR,
    vendor_email        VARCHAR,
	etl_inserted_date   TIMESTAMP_NTZ(9) 	NOT NULL DEFAULT CURRENT_TIMESTAMP,
    etl_inserted_by     VARCHAR 		    NOT NULL DEFAULT CURRENT_USER,
    ETL_TASK_KEY        NUMBER(38,0)        NOT NULL
);

/*ROLLBACK*/
SELECT 1;