/*CHANGE*/
CREATE OR REPLACE TABLE RAW_YARDI_ETL.MM2WO (
  HMY NUMBER(21,0) NULL
, SCODE VARCHAR NULL
, SBRIEFDESC VARCHAR NULL
, HPROPERTY NUMBER(18,0) NULL
, HUNIT NUMBER(18,0) NULL
, HTENANT NUMBER(18,0) NULL
, HVENDOR NUMBER(18,0) NULL
, HCHGRCD NUMBER(18,0) NULL
, HPAYRCD NUMBER(18,0) NULL
, HCOMMCHGRCD NUMBER(18,0) NULL
, HCOMMPAYRCD NUMBER(18,0) NULL
, HCMPPAYRCD NUMBER(18,0) NULL
, HASSET NUMBER(18,0) NULL
, HRECWO NUMBER(18,0) NULL
, HRELWO NUMBER(18,0) NULL
, HTMPL NUMBER(18,0) NULL
, BTAX NUMBER(1,0) NULL
, BPAYABLES NUMBER(1,0) NULL
, BCHARGES NUMBER(1,0) NULL
, BPAYFROMCHG NUMBER(1,0) NULL
, BEXTDESCRIPT NUMBER(1,0) NULL
, BPRINTED NUMBER(1,0) NULL
, BOKTOENTER NUMBER(1,0) NULL
, BTENRESP NUMBER(1,0) NULL
, ICOMMPORA NUMBER(1,0) NULL
, CCOMMAMT NUMBER(21,2) NULL
, CTOTAL0 NUMBER(21,2) NULL
, CTOTAL1 NUMBER(21,2) NULL
, DCOMMPERCENT NUMBER(21,6) NULL
, DNOTTOEXCEED NUMBER(18,0) NULL
, SCATEGORY VARCHAR NULL
, SSUBCAT VARCHAR NULL
, SAUTHORIZED VARCHAR NULL
, SSTATUS VARCHAR NULL
, SPRIORITY VARCHAR NULL
, SCALLERNAME VARCHAR NULL
, SPHONE VARCHAR NULL
, SEMAIL VARCHAR NULL
, SFULLDESC VARCHAR NULL
, SPROBDESCNOTES VARCHAR NULL
, SACCESSNOTES VARCHAR NULL
, STECHNOTES VARCHAR NULL
, SUSER1 VARCHAR NULL
, SUSER2 VARCHAR NULL
, SUSER3 VARCHAR NULL
, SUSER4 VARCHAR NULL
, SUSER5 VARCHAR NULL
, SUSER6 VARCHAR NULL
, SUSER7 VARCHAR NULL
, DTCALL DATETIME NULL
, DTSCHED DATETIME NULL
, DTINPROG DATETIME NULL
, DTWCOMPL DATETIME NULL
, DTCANC DATETIME NULL
, DTUSER1 DATETIME NULL
, DTUSER2 DATETIME NULL
, DTUSER3 DATETIME NULL
, DTUSER4 DATETIME NULL
, DTUSER5 DATETIME NULL
, DTINVOICE DATETIME NULL
, SINVNO VARCHAR NULL
, SBATCHNAME VARCHAR NULL
, HOCCUPANT NUMBER(18,0) NULL
, SREQUESTEDBY VARCHAR NULL
, DTDATEIN DATETIME NULL
, SUPDATEDBY VARCHAR NULL
, DTUPDATEDT DATETIME NULL
, IUSE NUMBER(18,0) NULL
, DTDUE DATETIME NULL
, BDONTSCHEDULE SMALLINT NULL
, SASSIGNEDTO VARCHAR NULL
, IFOLLOWUP TINYINT NULL
, IAPPROVALSTATE NUMBER(1,0) NULL
, SPHONE1 VARCHAR NULL
, SORIGINALSCODE VARCHAR NULL
, SIMPORTNOTES VARCHAR NULL
, HLOCATION NUMBER(18,0) NULL
, SRESOLUTION VARCHAR NULL
, SCALLCENTER VARCHAR NULL
, SORIGIN VARCHAR NULL
, HBUILDING NUMBER(18,0) NULL
, HFLOOR NUMBER(18,0) NULL
, BISCOMMWO SMALLINT NULL
, HTRANCURRENCY NUMBER(18,0) NULL
, DEXCHRATE NUMBER(21,10) NULL
, DPAYTRANTOTAL NUMBER(21,2) NULL
, DPAYTRANTAXTOTAL NUMBER(21,2) NULL
, DCHGTRANTOTAL NUMBER(21,2) NULL
, DCHGTRANTAXTOTAL NUMBER(21,2) NULL
, HROOMS NUMBER(18,0) NULL
, HDISPLAYTYPE NUMBER(18,0) NULL
, SGUID VARCHAR NULL
, SREASON VARCHAR NULL
, HFUNDING NUMBER(18,0) NULL
, SEXPENSETYPE VARCHAR NULL
, DTONHOLD DATETIME NULL
, DTWEB DATETIME NULL
, DTREQUESTREASSIGNMENT DATETIME NULL
, DTUSER6 DATETIME NULL
, DTUSER7 DATETIME NULL
, DTUSER8 DATETIME NULL
, DTUSER9 DATETIME NULL
, DTUSER10 DATETIME NULL
, HJOB NUMBER(18,0) NULL
, HCOMMONAREA NUMBER(18,0) NULL
, TROWVERSION BIGINT NULL
, HCOMPANY NUMBER(18,0) NULL
, IRATINGBYTENANT TINYINT NULL
, ITENANTCHARGEINSTRUCTIONS SMALLINT NULL
, DTRATINGBYTENANT DATETIME NULL
, HRESFMRECURSCHED NUMBER(18,0) NULL
, HIRRCD NUMBER(18,0) NULL
, SVENDORNOTES VARCHAR NULL
, HRESFMLOCATION NUMBER(18,0) NULL
, ETL_INSERTED_BY VARCHAR NULL DEFAULT CURRENT_USER()
, ETL_INSERTED_DTM TIMESTAMP_NTZ NULL DEFAULT CURRENT_TIMESTAMP()
, CONSTRAINT PK_MM2WO PRIMARY KEY (HMY)
); 

/*ROLLBACK*/
CREATE OR REPLACE TABLE raw_yardi_etl.mm2wo
(
    hmy                                     NUMBER (21,0),
    scode                                   VARCHAR(8),
    sbriefdesc                              VARCHAR(35),
    hproperty                               NUMBER (18,0),
    hunit                                   NUMBER (18,0),
    htenant                                 NUMBER (18,0),
    hvendor                                 NUMBER (18,0),
    hchgrcd                                 NUMBER (18,0),
    hpayrcd                                 NUMBER (18,0),
    hcommchgrcd                             NUMBER (18,0),
    hcommpayrcd                             NUMBER (18,0),
    hcmppayrcd                              NUMBER (18,0),
    hasset                                  NUMBER (18,0),
    hrecwo                                  NUMBER (18,0),
    hrelwo                                  NUMBER (18,0),
    htmpl                                   NUMBER (18,0),
    btax                                    NUMBER (1,0),
    bpayables                               NUMBER (1,0),
    bcharges                                NUMBER (1,0),
    bpayfromchg                             NUMBER (1,0),
    bextdescript                            NUMBER (1,0),
    bprinted                                NUMBER (1,0),
    boktoenter                              NUMBER (1,0),
    btenresp                                NUMBER (1,0),
    icommpora                               NUMBER (1,0),
    ccommamt                                NUMBER (21,2),
    ctotal0                                 NUMBER (21,2),
    ctotal1                                 NUMBER (21,2),
    dcommpercent                            NUMBER (21,6),
    dnottoexceed                            NUMBER (18,0),
    scategory                               VARCHAR(30),
    ssubcat                                 VARCHAR(30),
    sauthorized                             VARCHAR(30),
    sstatus                                 VARCHAR(30),
    spriority                               VARCHAR(30),
    scallername                             VARCHAR(200),
    sphone                                  VARCHAR(20),
    semail                                  VARCHAR(80),
    sfulldesc                               VARCHAR(1500),
    sprobdescnotes                          VARCHAR(1500),
    saccessnotes                            VARCHAR(1500),
    stechnotes                              VARCHAR(1500),
    suser1                                  VARCHAR(30),
    suser2                                  VARCHAR(30),
    suser3                                  VARCHAR(30),
    suser4                                  VARCHAR(30),
    suser5                                  VARCHAR(30),
    suser6                                  VARCHAR(30),
    suser7                                  VARCHAR(30),
    dtcall                                  TIMESTAMP_TZ,
    dtsched                                 TIMESTAMP_TZ,
    dtinprog                                TIMESTAMP_TZ,
    dtwcompl                                TIMESTAMP_TZ,
    dtcanc                                  TIMESTAMP_TZ,
    dtuser1                                 TIMESTAMP_TZ,
    dtuser2                                 TIMESTAMP_TZ,
    dtuser3                                 TIMESTAMP_TZ,
    dtuser4                                 TIMESTAMP_TZ,
    dtuser5                                 TIMESTAMP_TZ,
    dtinvoice                               TIMESTAMP_TZ,
    sinvno                                  VARCHAR(24),
    sbatchname                              VARCHAR(24),
    hoccupant                               NUMBER (18,0),
    srequestedby                            VARCHAR(120),
    dtdatein                                TIMESTAMP_TZ,
    supdatedby                              VARCHAR(120),
    dtupdatedt                              TIMESTAMP_TZ,
    iuse                                    NUMBER (18,0),
    dtdue                                   TIMESTAMP_TZ,
    bdontschedule                           NUMBER (5,0),
    sassignedto                             VARCHAR(50),
    ifollowup                               NUMBER (3,0),
    iapprovalstate                          NUMBER (1,0),
    sphone1                                 VARCHAR(20),
    soriginalscode                          VARCHAR(8),
    simportnotes                            VARCHAR(100),
    hlocation                               NUMBER (18,0),
    sresolution                             VARCHAR(50),
    scallcenter                             VARCHAR(10),
    sorigin                                 VARCHAR(2),
    hbuilding                               NUMBER (18,0),
    hfloor                                  NUMBER (18,0),
    biscommwo                               NUMBER (5,0),
    htrancurrency                           NUMBER (18,0),
    dexchrate                               NUMBER (21,10),
    dpaytrantotal                           NUMBER (21,2),
    dpaytrantaxtotal                        NUMBER (21,2),
    dchgtrantotal                           NUMBER (21,2),
    dchgtrantaxtotal                        NUMBER (21,2),
    hrooms                                  NUMBER (18,0),
    hdisplaytype                            NUMBER (18,0),
    sguid                                   VARCHAR(100),
    sreason                                 VARCHAR(100),
    hfunding                                NUMBER (18,0),
    sexpensetype                            VARCHAR(30),
    dtonhold                                TIMESTAMP_TZ,
    dtweb                                   TIMESTAMP_TZ,
    dtrequestreassignment                   TIMESTAMP_TZ,
    dtuser6                                 TIMESTAMP_TZ,
    dtuser7                                 TIMESTAMP_TZ,
    dtuser8                                 TIMESTAMP_TZ,
    dtuser9                                 TIMESTAMP_TZ,
    dtuser10                                TIMESTAMP_TZ,
    hjob                                    NUMBER (18,0),
    hcommonarea                             NUMBER (18,0),
    trowversion                             BIGINT,
    hcompany                                NUMBER (18,0),
    iratingbytenant                         NUMBER (3,0),
    itenantchargeinstructions               NUMBER (5,0),
    dtratingbytenant                        TIMESTAMP_TZ,
    hresfmrecursched                        NUMBER (18,0),
    hirrcd                                  NUMBER (18,0),
    svendornotes                            VARCHAR(8000),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_mm2wo PRIMARY KEY (hmy)
);
