/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.KL_RENT_CHANGE_HISTORY;

CREATE OR REPLACE TABLE raw_yardi_etl.KL_RENT_CHANGE_HISTORY (
  hRentChangeHistory                      NUMBER(18,0) NULL
, HPROPERTY                               NUMBER(18,0) NULL
, HUNIT                                   NUMBER(18,0) NULL
, YARDI_ID                                VARCHAR NULL
, Rent                                    NUMBER(21,2) NULL
, Amenity_Fee                             NUMBER(21,2) NULL
, START_DATE                              DATETIME NULL
, END_DATE                                DATETIME NULL
, Previous_Rent                           NUMBER(21,2) NULL
, RANK_ASC                                NUMBER(18,0) NULL
, RANK_DESC                               NUMBER(18,0) NULL
, etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER
, etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP
 
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.KL_RENT_CHANGE_HISTORY;