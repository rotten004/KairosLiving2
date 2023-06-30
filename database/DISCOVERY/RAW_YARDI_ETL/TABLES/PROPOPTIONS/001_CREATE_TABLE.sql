
/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_ETL.PROPOPTIONS;

CREATE OR REPLACE TABLE raw_yardi_ETL.PROPOPTIONS
(
    HPROP                                   NUMBER (18,0),
    STYPE                                   VARCHAR(120),
    SVALUE                                  VARCHAR(120),
    HVALUE                                  numeric (18,4),
    DTDATE                                  TIMESTAMP_NTZ,
    hForeignDb                              NUMBER (18,0),
    sExtReference                           VARCHAR(255),
    hCopyFrom                               NUMBER (18,0),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP
 
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_ETL.PROPOPTIONS;
