/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_pmdocs;

CREATE OR REPLACE TABLE raw_yardi_etl.pmdocs
(
    hmy                                     NUMBER (18,0),
    itype                                   NUMBER (18,0),
    hrecord                                 NUMBER (18,0),
    dtdate                                  TIMESTAMP_TZ,
    sfile                                   VARCHAR(500),
    sdesc                                   VARCHAR(500),
    bsecur                                  NUMBER (1,0),
    hscnimgpdf                              NUMBER (18,0),
    bweblinks                               NUMBER (10,0),
    himages                                 NUMBER (9,0),
    hattachmenttype                         NUMBER (18,0),
    husercreatedby                          NUMBER (18,0),
    dtcreated                               TIMESTAMP_TZ,
    husermodifiedby                         NUMBER (18,0),
    dtlastmodified                          TIMESTAMP_TZ,
    hforeigndb                              NUMBER (18,0),
    sextreference                           VARCHAR(255),
    soriondocumentid                        VARCHAR(200),
    hcopyfrom                               NUMBER (18,0),
    hcondoinspection                        NUMBER (18,0),
    condomediablob                          BINARY,
    sspoldocumentid                         VARCHAR(800),
    bspololdfile                            BOOLEAN,
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_pmdocs PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.pmdocs;