/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.DBO_KL_MASTER_STATUS_HISTORY;

CREATE OR REPLACE TABLE raw_yardi_etl.KL_MASTER_STATUS_HISTORY (
  HMASTERSTATUS                           NUMBER(18,0) NULL
, HPROPERTY                               NUMBER(18,0) NULL
, HUNIT                                   NUMBER(18,0) NULL
, YARDI_ID                                VARCHAR NULL
, MASTER_STATUS                           VARCHAR NULL
, START_DATE                              DATETIME NULL
, END_DATE                                DATETIME NULL
, RANK_ASC                                NUMBER(18,0) NULL
, NOTABLE_EVENT                           VARCHAR NULL
, NOTABLE_EVENT_DETAILS                   VARCHAR NULL
, PRECEDING_MASTER_STATUS                 VARCHAR NULL
, etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER
, etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP
 
    --,CONSTRAINT pk_kl_master_status_history PRIMARY KEY (hlleasehistory)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.KL_MASTER_STATUS_HISTORY;