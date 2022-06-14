/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_leasebut_moveout;

CREATE OR REPLACE TABLE raw_yardi_etl.leasebut_moveout
(
    hmy                                     NUMBER (18,0),
    hcode                                   NUMBER (18,0),
    scode                                   VARCHAR(24),
    sname                                   VARCHAR(60),
    fwdaddress                              VARCHAR(400),
    fwdcity                                 VARCHAR(200),
    fwdstate                                VARCHAR(100),
    fwdzipde                                VARCHAR(100),
    fwdinfo                                 VARCHAR(400),
    fwdnotes                                VARCHAR(400),
    depositformdate                         TIMESTAMP_TZ,
    deposittracking                         VARCHAR(1000),
    depositheader                           VARCHAR(1000),
    disputeamount                           NUMBER (18,2),
    disputeapprover                         VARCHAR(400),
    disputedate                             TIMESTAMP_TZ,
    disputereason                           VARCHAR(400),
    pendingdamageform                       VARCHAR(100),
    damagereviseddate                       TIMESTAMP_TZ,
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_leasebut_moveout PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.leasebut_moveout;