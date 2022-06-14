/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_memo;

CREATE OR REPLACE TABLE raw_yardi_etl.memo
(
    hmy                                     NUMBER (18,0),
    hfilercd                                NUMBER (18,0),
    ifield                                  NUMBER (18,0),
    ifiletype                               NUMBER (18,0),
    udate                                   TIMESTAMP_TZ,
    itype                                   NUMBER (18,0),
    hstatus                                 NUMBER (18,0),
    stext                                   VARCHAR(8000),
    dtend                                   TIMESTAMP_TZ,
    hprop                                   NUMBER (18,0),
    hunit                                   NUMBER (18,0),
    hunittype                               NUMBER (18,0),
    sresponsible                            VARCHAR(80),
    sactivity                               VARCHAR(80),
    sstatus                                 VARCHAR(80),
    sresult                                 VARCHAR(80),
    ssubject                                VARCHAR(80),
    dtime                                   NUMBER (8,5),
    hemp                                    NUMBER (10,0),
    bcalendar                               NUMBER (10,0),
    hnotification                           NUMBER (18,0),
    saction                                 VARCHAR(20),
    sactionstatus                           VARCHAR(10),
    dtaction                                TIMESTAMP_TZ,
    snotetype                               VARCHAR(10),
    snotedesp                               VARCHAR(30),
    hforeigndb                              NUMBER (18,0),
    sextreference                           VARCHAR(255),
    hcopyfrom                               NUMBER (18,0),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_memo PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.memo;