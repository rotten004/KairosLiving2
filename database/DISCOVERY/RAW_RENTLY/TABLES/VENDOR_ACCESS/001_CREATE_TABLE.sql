/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently.vendor_access(
    vendor_access_key   VARCHAR,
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
    etl_inserted_date   TIMESTAMP_NTZ(9) NOT NULL,
	etl_inserted_by     VARCHAR(100) NOT NULL,
  	etl_task_key        NUMBER(38,0) NOT NULL,
 	hash_diff_key       VARCHAR(40),

    CONSTRAINT pk_vendor_access PRIMARY KEY(vendor_access_key),
    CONSTRAINT uk_vendor_access UNIQUE(id)
)
;

/*ROLLBACK*/
CREATE OR REPLACE TABLE raw_rently.vendor_access(
    vendor_access_key   VARCHAR,
    id                  NUMBER,
    name                VARCHAR,
    call_in_date        TIMESTAMP_TZ,
    phone               VARCHAR,
    property            VARCHAR,
    lockbox             VARCHAR,
    unit_number         VARCHAR,
    accesstype          VARCHAR,
    vendor_phone        VARCHAR,
    vendor_email        VARCHAR,
    etl_inserted_date   TIMESTAMP_NTZ(9) NOT NULL,
	etl_inserted_by     VARCHAR(100) NOT NULL,
  	etl_task_key        NUMBER(38,0) NOT NULL,
 	hash_diff_key       VARCHAR(40),

    CONSTRAINT pk_vendor_access PRIMARY KEY(vendor_access_key),
    CONSTRAINT uk_vendor_access UNIQUE(id)
)
;
