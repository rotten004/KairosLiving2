

    /*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_ETL.COMPANY;

CREATE OR REPLACE TABLE raw_yardi_ETL.COMPANY
(
    HMY                 NUMBER (18,0),
    SCODE               VARCHAR(12),
    sDescription        VARCHAR(80),
    sNotes              VARCHAR(240),
    iType               NUMBER (1,0),
    iBasis              NUMBER (1,0),
    hEntity             NUMBER (18,0),
    hDueFrom            NUMBER (18,0),
    hDueTo              NUMBER (18,0),
    hDefaultCash        NUMBER (18,0),
    hDefaultBank        NUMBER (18,0),
    hchart              NUMBER (18,0),
    bInActive           NUMBER (1,0),
    bAutoPopulateOnIR   NUMBER (1,0),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP
 
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_ETL.COMPANY;
