/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.KL_GLTOTAL_LATEST;

CREATE OR REPLACE TABLE raw_yardi_etl.KL_GLTOTAL_LATEST
(
    hppty                                   NUMBER (18,0),
    hacct                                   NUMBER (18,0),
    ibook                                   NUMBER (18,0),
    ify                                     NUMBER (4,0),
    ifperiod                                NUMBER (2,0),
    sbegin                                  NUMBER (21,4),
    smtd                                    NUMBER (21,4),
    sbudget                                 NUMBER (21,4),
    sbeginbudget                            NUMBER (21,4),
    ssegment1                               VARCHAR(30),
    ssegment2                               VARCHAR(30),
    ssegment3                               VARCHAR(30),
    ssegment4                               VARCHAR(30),
    umonth                                  TIMESTAMP_TZ,
    ssegment5                               VARCHAR(30),
    ssegment6                               VARCHAR(30),
    ssegment7                               VARCHAR(30),
    ssegment8                               VARCHAR(30),
    ssegment9                               VARCHAR(30),
    ssegment10                              VARCHAR(30),
    ssegment11                              VARCHAR(30),
    ssegment12                              VARCHAR(30),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_KL_GLTOTAL_LATEST PRIMARY KEY (hacct, hppty, ibook, ssegment1, ssegment10, ssegment11, ssegment12, ssegment2, ssegment3, ssegment4, ssegment5, ssegment6, ssegment7, ssegment8, ssegment9, umonth)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.KL_GLTOTAL_LATEST;