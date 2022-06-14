/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_propbut_valuations;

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

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.propbut_valuations;