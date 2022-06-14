/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_kl_wo_priority_map;

CREATE OR REPLACE TABLE raw_yardi_etl.kl_wo_priority_map
(
    hwopriormap                             NUMBER(18,0),
    list                                    VARCHAR(200),
    priority                                VARCHAR(200),
    kl_priority_class                       VARCHAR(200),
    kl_priority                             VARCHAR(200),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_kl_wo_prior_map PRIMARY KEY (hwopriormap)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.kl_wo_priority_map;