/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.DBO_KL_DEV_DEALS;

CREATE OR REPLACE TABLE raw_yardi_etl.KL_DEV_DEALS (
  HDEVDEAL                                NUMBER(18,0) NULL
, DEV_DEAL                                VARCHAR NULL
, DESCRIPTION                             VARCHAR NULL
, etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER
, etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP
 
    ,CONSTRAINT pk_kl_dev_deals PRIMARY KEY (hdevdeal)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.KL_DEV_DEALS;