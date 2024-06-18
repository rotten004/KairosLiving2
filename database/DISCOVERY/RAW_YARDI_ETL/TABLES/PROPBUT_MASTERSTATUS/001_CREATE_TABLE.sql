/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_propbut_masterstatus;

CREATE OR REPLACE TABLE raw_yardi_etl.propbut_masterstatus
(
    hmy                                     NUMBER (18,0),
    hcode                                   NUMBER (18,0),
    scode                                   VARCHAR(24),
    sname                                   VARCHAR(60),
    effectivedate                           TIMESTAMP_TZ,
    status                                  VARCHAR(100),
    createdby                               VARCHAR(16),
    createddate                             TIMESTAMP_TZ,
    sjobcode                                VARCHAR(32),
    sconsttype                              VARCHAR(6),
    notableevent                            VARCHAR(30),
    notableeventdetails                     VARCHAR(300),    
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_propbut_masterstatus PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.propbut_masterstatus;