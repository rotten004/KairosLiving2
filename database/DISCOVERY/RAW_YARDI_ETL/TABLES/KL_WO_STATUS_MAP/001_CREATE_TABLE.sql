/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_kl_wo_status_map;

CREATE OR REPLACE TABLE raw_yardi_etl.kl_wo_status_map
(
    hwostatmap                              NUMBER(18,0),
    list                                    VARCHAR(200),
    status                                  VARCHAR(200),
    kl_status_class                         VARCHAR(200),
    kl_status                               VARCHAR(200),
    kos_status                              VARCHAR(200),
    Yardi_Primary                           INT,
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_kl_wo_status_map PRIMARY KEY (hwostatmap)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.kl_wo_status_map;