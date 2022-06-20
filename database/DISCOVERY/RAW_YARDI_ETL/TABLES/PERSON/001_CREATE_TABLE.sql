/*CHANGE*/
CREATE OR REPLACE TABLE RAW_YARDI_ETL.PERSON (
  HMY NUMBER(18,0) NULL
, UCODE VARCHAR NULL
, IPERSONTYPE NUMBER(18,0) NULL
, ULASTNAME VARCHAR NULL
, SFIRSTNAME VARCHAR NULL
, SSALUTATION VARCHAR NULL
, SADDR1 VARCHAR NULL
, SADDR2 VARCHAR NULL
, SCITY VARCHAR NULL
, SSTATE VARCHAR NULL
, SZIPCODE VARCHAR NULL
, SEXTRAADDRLINE VARCHAR NULL
, SPHONENUM0 VARCHAR NULL
, SPHONENUM1 VARCHAR NULL
, SPHONENUM2 VARCHAR NULL
, SPHONENUM3 VARCHAR NULL
, SPHONENUM4 VARCHAR NULL
, SPHONENUM5 VARCHAR NULL
, SPHONENUM6 VARCHAR NULL
, SPHONENUM7 VARCHAR NULL
, SPHONENUM8 VARCHAR NULL
, SPHONENUM9 VARCHAR NULL
, SFEDID VARCHAR NULL
, SFEDNAME VARCHAR NULL
, BGETS1099 NUMBER(18,0) NULL
, SCHECKMEMO VARCHAR NULL
, UP_LASTNAME VARCHAR NULL
, SEMAIL VARCHAR NULL
, SURL VARCHAR NULL
, SMAINTNOTES VARCHAR NULL
, SADDR3 VARCHAR NULL
, SADDR4 VARCHAR NULL
, SCOUNTRY VARCHAR NULL
, BACH NUMBER(18,0) NULL
, HCOUNTRY NUMBER(18,0) NULL
, SMICRCODE VARCHAR NULL
, SMIDDLENAME VARCHAR NULL
, BGETST5018 SMALLINT NULL
, SEMAIL2 VARCHAR NULL
, HPREFLANGUAGE INT NULL
, HUSERCREATEDBY NUMBER(18,0) NULL
, HUSERMODIFIEDBY NUMBER(18,0) NULL
, DTCREATED DATETIME NULL
, DTLASTMODIFIED DATETIME NULL
, SEXTREFERENCE VARCHAR NULL
, HFOREIGNDB NUMBER(18,0) NULL
, IPREFCORRESPONDENCE INT NULL
, TROWVERSION BIGINT NULL
, IPAYABLEPAYMENTMETHOD INT NULL
, SFEDIDSECURE VARCHAR NULL
, HCOPYFROM NUMBER(18,0) NULL
, SFEDIDSECUREHASH VARCHAR NULL
, SFEDIDSECURELASTFOURHASH VARCHAR NULL
, BVENDORPAY NUMBER(1,0) NULL
, BNOMIDDLENAME SMALLINT NULL
, SNICKNAME VARCHAR NULL
, SCRMVERSION VARCHAR NULL
, HRESCRMCUSTOMER NUMBER(18,0) NULL
, ETL_INSERTED_BY VARCHAR NULL DEFAULT CURRENT_USER()
, ETL_INSERTED_DTM TIMESTAMP_NTZ NULL DEFAULT CURRENT_TIMESTAMP()
, CONSTRAINT PK_PERSON PRIMARY KEY (HMY)
); 

/*ROLLBACK*/
CREATE OR REPLACE TABLE raw_yardi_etl.person
(
    hmy                                     NUMBER (18,0),
    ucode                                   VARCHAR(12),
    ipersontype                             NUMBER (18,0),
    ulastname                               VARCHAR(256),
    sfirstname                              VARCHAR(255),
    ssalutation                             VARCHAR(30),
    saddr1                                  VARCHAR(50),
    saddr2                                  VARCHAR(50),
    scity                                   VARCHAR(40),
    sstate                                  VARCHAR(5),
    szipcode                                VARCHAR(30),
    sextraaddrline                          VARCHAR(30),
    sphonenum0                              VARCHAR(24),
    sphonenum1                              VARCHAR(24),
    sphonenum2                              VARCHAR(24),
    sphonenum3                              VARCHAR(24),
    sphonenum4                              VARCHAR(20),
    sphonenum5                              VARCHAR(20),
    sphonenum6                              VARCHAR(20),
    sphonenum7                              VARCHAR(20),
    sphonenum8                              VARCHAR(20),
    sphonenum9                              VARCHAR(20),
    sfedid                                  VARCHAR(15),
    sfedname                                VARCHAR(40),
    bgets1099                               NUMBER (18,0),
    scheckmemo                              VARCHAR(20),
    up_lastname                             VARCHAR(256),
    semail                                  VARCHAR(80),
    surl                                    VARCHAR(160),
    smaintnotes                             VARCHAR(80),
    saddr3                                  VARCHAR(50),
    saddr4                                  VARCHAR(50),
    scountry                                VARCHAR(10),
    bach                                    NUMBER (18,0),
    hcountry                                NUMBER (18,0),
    smicrcode                               VARCHAR(40),
    smiddlename                             VARCHAR(50),
    bgetst5018                              NUMBER (5,0),
    semail2                                 VARCHAR(80),
    hpreflanguage                           NUMBER (10,0),
    husercreatedby                          NUMBER (18,0),
    husermodifiedby                         NUMBER (18,0),
    dtcreated                               TIMESTAMP_TZ,
    dtlastmodified                          TIMESTAMP_TZ,
    sextreference                           VARCHAR(20),
    hforeigndb                              NUMBER (18,0),
    iprefcorrespondence                     NUMBER (10,0),
    trowversion                             BIGINT,
    ipayablepaymentmethod                   NUMBER (10,0),
    sfedidsecure                            BINARY,
    hcopyfrom                               NUMBER (18,0),
    sfedidsecurehash                        VARCHAR(1024),
    sfedidsecurelastfourhash                VARCHAR(1024),
    bvendorpay                              NUMBER (1,0),
    bnomiddlename                           NUMBER (5,0),
    snickname                               VARCHAR(256),
    scrmversion                             VARCHAR(80),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_person PRIMARY KEY (hmy)
);
