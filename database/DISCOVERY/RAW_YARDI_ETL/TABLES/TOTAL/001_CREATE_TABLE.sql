/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.DBO_TOTAL;

CREATE OR REPLACE TABLE raw_yardi_etl.TOTAL (
  HPPTY                                     NUMBER(18,0) NULL
, UMONTH                                    DATETIME NULL
, IBOOK                                     INT NULL
, HACCT                                     NUMBER(18,0) NULL
, SBEGIN                                    NUMBER(21,2) NULL
, SMTD                                      NUMBER(21,2) NULL
, SBEGINBUDGET                              NUMBER(21,2) NULL
, SBUDGET                                   NUMBER(21,2) NULL
, etl_inserted_by                           VARCHAR            NOT NULL DEFAULT CURRENT_USER
, etl_inserted_dtm                          TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP
 
    ,CONSTRAINT pk_total PRIMARY KEY (HACCT, HPPTY, IBOOK, UMONTH)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.TOTAL;