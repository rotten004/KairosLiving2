/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_propbut_financing;

CREATE OR REPLACE TABLE raw_yardi_etl.propbut_financing
(
    hmy                                     NUMBER (18,0),
    hcode                                   NUMBER (18,0),
    scode                                   VARCHAR(24),
    sname                                   VARCHAR(60),
    dtfinanced                              TIMESTAMP_TZ,
    amountfinanced                          NUMBER (18,2),
    financetype                             VARCHAR(400),
    lender                                  VARCHAR(400),
    paydowncategory                         VARCHAR(400),
    dtpayoff                                TIMESTAMP_TZ,
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_propbut_financing PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.propbut_financing;