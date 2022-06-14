/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_wohistory;

CREATE OR REPLACE TABLE raw_yardi_etl.wohistory
(
    hmy                                     NUMBER(18,0)       NOT NULL,
    hwo                                     NUMBER(18,0),
    sstatus                                 NVARCHAR(30),
    sreason                                 NVARCHAR(100),
    spriority                               NVARCHAR(30),
    husermodifiedby                         NUMBER(18,0),
    dtusermodified                          TIMESTAMP_NTZ,
    sprioritynotes                          VARCHAR(500),
    scategory                               VARCHAR(30),
    ssubcat                                 VARCHAR(30),
    sexpensetype                            VARCHAR(50),
    sorigincode                             NVARCHAR(2), 
    sdetailsjson                            VARCHAR,
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_wohistory PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.wohistory;