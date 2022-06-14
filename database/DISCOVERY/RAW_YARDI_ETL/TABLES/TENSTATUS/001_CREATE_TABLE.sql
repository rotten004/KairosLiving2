/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.DBO_TENSTATUS;

CREATE OR REPLACE TABLE raw_yardi_etl.TENSTATUS (
  ISTATUS                                   INT                NOT NULL
, STATUS                                    VARCHAR            NULL
, etl_inserted_by                           VARCHAR            NOT NULL DEFAULT CURRENT_USER
, etl_inserted_dtm                          TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP
 
    ,CONSTRAINT pk_tenstatus PRIMARY KEY (istatus)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.TENSTATUS;