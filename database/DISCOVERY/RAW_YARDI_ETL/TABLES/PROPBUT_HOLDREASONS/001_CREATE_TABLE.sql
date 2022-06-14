/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_propbut_holdreasons;

CREATE OR REPLACE TABLE raw_yardi_etl.propbut_holdreasons
(
    hmy                                     NUMBER (18,0),
    hcode                                   NUMBER (18,0),
    scode                                   VARCHAR(24),
    sname                                   VARCHAR(60),
    slaperiod                               VARCHAR(100),
    holdreason                              VARCHAR(200),
    startdate                               TIMESTAMP_TZ,
    enddate                                 TIMESTAMP_TZ,
    notescomments                           VARCHAR(500),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_propbut_holdreasons PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.propbut_holdreasons;