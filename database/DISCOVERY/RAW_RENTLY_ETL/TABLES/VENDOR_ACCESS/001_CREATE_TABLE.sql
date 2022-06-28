/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.vendor_access(
    id                  VARCHAR,
    name                VARCHAR,
    call_in_date        VARCHAR,
    phone               VARCHAR,
    property            VARCHAR,
    lockbox             VARCHAR,
    unit_number         VARCHAR,
    accesstype          VARCHAR,
    vendor_phone        VARCHAR,
    vendor_email        VARCHAR,
    etl_inserted_by     VARCHAR 		NOT NULL DEFAULT CURRENT_USER, 
	etl_inserted_dtm    TIMESTAMP_NTZ 	NOT NULL DEFAULT CURRENT_TIMESTAMP
);

/*ROLLBACK*/
CREATE OR REPLACE TABLE raw_rently_etl.vendor_access(
    id                  NUMBER,
    name                VARCHAR,
    call_in_date        TIMESTAMP_TZ,
    phone               VARCHAR,
    property            VARCHAR,
    lockbox             NUMBER,
    unit_number         NUMBER,
    accesstype          VARCHAR,
    vendor_phone        VARCHAR,
    vendor_email        VARCHAR,
    etl_inserted_by     VARCHAR 		NOT NULL DEFAULT CURRENT_USER, 
	etl_inserted_dtm    TIMESTAMP_NTZ 	NOT NULL DEFAULT CURRENT_TIMESTAMP
);