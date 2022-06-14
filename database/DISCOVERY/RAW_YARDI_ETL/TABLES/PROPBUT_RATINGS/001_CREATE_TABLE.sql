/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_propbut_ratings;

CREATE OR REPLACE TABLE raw_yardi_etl.propbut_ratings
(
    hmy                                     NUMBER (18,0),
    hcode                                   NUMBER (18,0),
    scode                                   VARCHAR(24),
    sname                                   VARCHAR(60),
    evaluationdt                            TIMESTAMP_TZ,
    crime                                   NUMBER (18,4),
    elementary                              NUMBER (18,4),
    middleschool                            NUMBER (18,4),
    highschool                              NUMBER (18,4),
    marketgrade                             VARCHAR(200),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_propbut_ratings PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.propbut_ratings;