/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_ETL.KL_MARKETING_STRATEGY_HISTORY;

CREATE OR REPLACE TABLE raw_yardi_ETL.KL_MARKETING_STRATEGY_HISTORY (
  hMarketingStrategyHistory               NUMBER(18,0) NULL
, HPROPERTY                               NUMBER(18,0) NULL
, HUNIT                                   NUMBER(18,0) NULL
, YARDI_ID                                VARCHAR NULL
, HVACANCY                                BIGINT NULL
, CONSTRUCTION_ID                         NUMBER(18,0) NULL
, Marketing_Strategy                      VARCHAR NULL
, START_DATE                              DATETIME NULL
, END_DATE                                DATETIME NULL
, RENTED_DATE                             DATETIME NULL
, Previous_Marketing_Strategy             VARCHAR NULL
, RANK_ASC                                NUMBER(18,0) NULL
, RANK_DESC                               NUMBER(18,0) NULL
, etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER
, etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP
 
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_ETL.KL_MARKETING_STRATEGY_HISTORY;