/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.KL_gldetail_Latest;

CREATE OR REPLACE TABLE raw_yardi_etl.KL_gldetail_Latest
(
    hprop                                   NUMBER (18,0),
    hacct                                   NUMBER (18,0),
    ibook                                   NUMBER (18,0),
    itype                                   NUMBER (18,0),
    htran                                   NUMBER (18,0),
    hdetail                                 NUMBER (18,0),
    hperson                                 NUMBER (18,0),
    damount                                 NUMBER (21,2),
    strannum                                VARCHAR(20),
    sref                                    VARCHAR(50),
    snotes                                  VARCHAR(512),
    sdesc                                   VARCHAR(50),
    ssegment1                               VARCHAR(30),
    ssegment2                               VARCHAR(30),
    ssegment3                               VARCHAR(30),
    ssegment4                               VARCHAR(30),
    dtpost                                  TIMESTAMP_TZ,
    dtdate                                  TIMESTAMP_TZ,
    ify                                     NUMBER (4,0),
    ifperiod                                NUMBER (2,0),
    hacctgperiod                            NUMBER (18,0),
    soriginator                             VARCHAR(12),
    dtranamount                             NUMBER (21,2),
    htrancurrency                           NUMBER (18,0),
    dvatamount                              NUMBER (21,2),
    dvatamount2                             NUMBER (21,2),
    hparent3                                NUMBER (18,0),
    hmy                                     NUMBER (18,0),
    hvat                                    NUMBER (18,0),
    hvattrantype                            NUMBER (18,0),
    dexchrate                               NUMBER (18,10),
    ssegment5                               VARCHAR(30),
    ssegment6                               VARCHAR(30),
    ssegment7                               VARCHAR(30),
    ssegment8                               VARCHAR(30),
    ssegment9                               VARCHAR(30),
    ssegment10                              VARCHAR(30),
    ssegment11                              VARCHAR(30),
    ssegment12                              VARCHAR(30),
    bsupressfromgl                          NUMBER (1,0),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_KL_gldetail_Latest PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.KL_gldetail_Latest;