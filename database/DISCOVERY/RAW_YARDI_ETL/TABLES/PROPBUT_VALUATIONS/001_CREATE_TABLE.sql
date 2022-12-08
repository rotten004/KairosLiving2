/*CHANGE*/
CREATE OR REPLACE TABLE RAW_YARDI_ETL.PROPBUT_VALUATIONS (
  HMY NUMBER(18,0) NULL
, HCODE NUMBER(18,0) NULL
, SCODE VARCHAR NULL
, SNAME VARCHAR NULL
, VALUATIONDT DATETIME NULL
, VALUATIONTYPE VARCHAR NULL
, VALUATIONCO VARCHAR NULL
, ASISVALUE NUMBER(10,2) NULL
, REPAIREDVALUE NUMBER(10,2) NULL
, QUICKSALEVALUE NUMBER(10,2) NULL
, REPAIRCOST NUMBER(10,2) NULL
, CONDITION VARCHAR NULL
, PRODUCTTYPE VARCHAR NULL
, MSEXCLUDEFLAG VARCHAR NULL
, ETL_INSERTED_BY VARCHAR NULL DEFAULT CURRENT_USER()
, ETL_INSERTED_DTM TIMESTAMP_NTZ NULL DEFAULT CURRENT_TIMESTAMP()
, CONSTRAINT PK_PROPBUT_VALUATIONS PRIMARY KEY (HMY)
); 

/*ROLLBACK*/
CREATE OR REPLACE TABLE raw_yardi_etl.propbut_valuations
(
    hmy                                     NUMBER (18,0),
    hcode                                   NUMBER (18,0),
    scode                                   VARCHAR(24),
    sname                                   VARCHAR(60),
    valuationdt                             TIMESTAMP_TZ,
    valuationtype                           VARCHAR(40),
    valuationco                             VARCHAR(100),
    asisvalue                               NUMBER (10,2),
    repairedvalue                           NUMBER (10,2),
    quicksalevalue                          NUMBER (10,2),
    repaircost                              NUMBER (10,2),
    condition                               VARCHAR(50),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_propbut_valuations PRIMARY KEY (hmy)
);
