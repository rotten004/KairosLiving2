/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_propbut_constcert;

CREATE OR REPLACE TABLE raw_yardi_etl.propbut_constcert
(
    hmy                                     NUMBER (18,0),
    hcode                                   NUMBER (18,0),
    scode                                   VARCHAR(24),
    sname                                   VARCHAR(60),
    dtconstcert                             TIMESTAMP_TZ,
    constcertby                             VARCHAR(16),
    dtmarketcert                            TIMESTAMP_TZ,
    marketcertby                            VARCHAR(16),
    consttimestamp                          TIMESTAMP_TZ,
    markettimestamp                         TIMESTAMP_TZ,
    sjobcode                                VARCHAR(32),
    sconsttype                              VARCHAR(6),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_propbut_constcert PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.propbut_constcert;