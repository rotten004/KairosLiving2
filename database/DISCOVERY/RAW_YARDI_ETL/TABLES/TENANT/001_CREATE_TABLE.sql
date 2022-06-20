/*CHANGE*/
CREATE OR REPLACE TABLE RAW_YARDI_ETL.TENANT (
  HMYPERSON NUMBER(18,0) NULL
, SCODE VARCHAR NULL
, HAPPLICANT NUMBER(18,0) NULL
, SLASTNAME VARCHAR NULL
, HPROPERTY NUMBER(18,0) NULL
, SUNITCODE VARCHAR NULL
, ISTATUS NUMBER(18,0) NULL
, SFIRSTNAME VARCHAR NULL
, SSALUTATION VARCHAR NULL
, SADDR1 VARCHAR NULL
, SADDR2 VARCHAR NULL
, SCITY VARCHAR NULL
, SSTATE VARCHAR NULL
, SZIPCODE VARCHAR NULL
, SEXTRAADDRLINE VARCHAR NULL
, SFEDID VARCHAR NULL
, DTLEASEFROM DATETIME NULL
, BGETS1099 NUMBER(18,0) NULL
, SLATEMIN NUMBER(21,2) NULL
, SLATEPERDAY NUMBER(21,2) NULL
, SRENT NUMBER(21,2) NULL
, IDUEDAY NUMBER(18,0) NULL
, DTMOVEIN DATETIME NULL
, DTMOVEOUT DATETIME NULL
, DTPAIDTO DATETIME NULL
, DTNOTICE DATETIME NULL
, DTLEASETO DATETIME NULL
, SLASTMONTH NUMBER(21,2) NULL
, ILATETYPE NUMBER(18,0) NULL
, ILATEGRACE NUMBER(18,0) NULL
, DLATEPERCENT NUMBER(21,6) NULL
, DINTEREST NUMBER(21,2) NULL
, IRENTINCMETHOD NUMBER(18,0) NULL
, SLEASENAME VARCHAR NULL
, SLEASECOMPANY VARCHAR NULL
, SLEASEADDR1 VARCHAR NULL
, SLEASEADDR2 VARCHAR NULL
, SLEASECITY VARCHAR NULL
, SLEASESTATE VARCHAR NULL
, SLEASEZIPCODE VARCHAR NULL
, SLEASEBUSTYPE VARCHAR NULL
, DLEASEGROSSSQFT NUMBER(21,6) NULL
, DLEASENETSQFT NUMBER(21,6) NULL
, DLEASEPERCENTSQFT NUMBER(21,6) NULL
, ILEASEOVGMONTH NUMBER(18,0) NULL
, BLEASEPAYRENT NUMBER(18,0) NULL
, SLEASEFIELD10 VARCHAR NULL
, SLEASEFIELD11 VARCHAR NULL
, SLEASEFIELD12 VARCHAR NULL
, SLEASEFIELD13 VARCHAR NULL
, SLEASEFIELD14 VARCHAR NULL
, SLEASEFIELD15 VARCHAR NULL
, SLEASEFIELD16 VARCHAR NULL
, SLEASEFIELD20 VARCHAR NULL
, SLEASEFIELD21 VARCHAR NULL
, SLEASEFIELD22 VARCHAR NULL
, SLEASEFIELD23 VARCHAR NULL
, SLEASEFIELD24 VARCHAR NULL
, SLEASEFIELD25 VARCHAR NULL
, SLEASEFIELD26 VARCHAR NULL
, SLEASEFIELD30 VARCHAR NULL
, SLEASEFIELD31 VARCHAR NULL
, SLEASEFIELD32 VARCHAR NULL
, SLEASEFIELD33 VARCHAR NULL
, SLEASEFIELD34 VARCHAR NULL
, SLEASEFIELD35 VARCHAR NULL
, SLEASEFIELD36 VARCHAR NULL
, SDEPOSIT0 NUMBER(21,2) NULL
, SDEPOSIT1 NUMBER(21,2) NULL
, SDEPOSIT2 NUMBER(21,2) NULL
, SDEPOSIT3 NUMBER(21,2) NULL
, SDEPOSIT4 NUMBER(21,2) NULL
, SDEPOSIT5 NUMBER(21,2) NULL
, SDEPOSIT6 NUMBER(21,2) NULL
, SDEPOSIT7 NUMBER(21,2) NULL
, SDEPOSIT8 NUMBER(21,2) NULL
, SDEPOSIT9 NUMBER(21,2) NULL
, SFIELDS0 VARCHAR NULL
, SFIELDS1 VARCHAR NULL
, SFIELDS2 VARCHAR NULL
, SFIELDS3 VARCHAR NULL
, SFIELDS4 VARCHAR NULL
, SFIELDS5 VARCHAR NULL
, SFIELDS6 VARCHAR NULL
, SFIELDS7 VARCHAR NULL
, SFIELDS8 VARCHAR NULL
, SFIELDS9 VARCHAR NULL
, SFIELDS10 VARCHAR NULL
, SFIELDS11 VARCHAR NULL
, SFIELDS12 VARCHAR NULL
, SFIELDS13 VARCHAR NULL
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
, DTRENEWDATE DATETIME NULL
, DTSIGNDATE DATETIME NULL
, IREASON NUMBER(18,0) NULL
, BSEPINC NUMBER(18,0) NULL
, HBILLTOTENANT NUMBER(18,0) NULL
, HUNIT NUMBER(18,0) NULL
, BBASEREL NUMBER(18,0) NULL
, PUTCODE VARCHAR NULL
, BSUBSIDIZED NUMBER(1,0) NULL
, SDFITRANSIT VARCHAR NULL
, SDFIACCTNO VARCHAR NULL
, SACCTNAME VARCHAR NULL
, BCOMMERCIAL NUMBER(1,0) NULL
, BCHECKING NUMBER(1,0) NULL
, BNOPAYMENTS NUMBER(1,0) NULL
, BNORENT NUMBER(1,0) NULL
, SEMAIL VARCHAR NULL
, SURL VARCHAR NULL
, SMAINTNOTES VARCHAR NULL
, BAPPLICANT NUMBER(18,0) NULL
, INSFCOUNT NUMBER(18,0) NULL
, ILATECOUNT NUMBER(18,0) NULL
, BMTCSSUBSIDIZED NUMBER(2,0) NULL
, HCOUNTRY NUMBER(18,0) NULL
, HLEASECOUNTRY NUMBER(18,0) NULL
, SLEASEADDR3 VARCHAR NULL
, BMOVEDOUT NUMBER(18,0) NULL
, DTSTAMP VARCHAR NULL
, SMIDDLENAME VARCHAR NULL
, HPROSPECT NUMBER(18,0) NULL
, HMAINTBILLTO NUMBER(18,0) NULL
, ILATEGRACE2 NUMBER(18,0) NULL
, DLATEAMT2 NUMBER(21,6) NULL
, DLATEPERCENT2 NUMBER(21,6) NULL
, DLATEAMTMAX NUMBER(21,6) NULL
, DLATEPERCENTMAX NUMBER(21,6) NULL
, ILATEDAYSMAX NUMBER(18,0) NULL
, ILATETYPE2 NUMBER(18,0) NULL
, ILATETYPEMAX NUMBER(18,0) NULL
, DLATEMINDUEAMT NUMBER(21,6) NULL
, DTCANCELMOVEIN DATETIME NULL
, DTCANCELNOTICE DATETIME NULL
, DTMRDY DATETIME NULL
, ILEASETYPE NUMBER(18,0) NULL
, HCUSTOMER NUMBER(9,0) NULL
, BACHOPTOUT NUMBER(18,0) NULL
, INOTICETYPE NUMBER(18,0) NULL
, BACH SMALLINT NULL
, BNONRESIDENT NUMBER(2,0) NULL
, SEMAIL2 VARCHAR NULL
, BEMPLOYEEUNIT NUMBER(18,0) NULL
, HBILLCURRENCY NUMBER(18,0) NULL
, HLEASECURRENCY NUMBER(18,0) NULL
, IBLOCKINVOICE NUMBER(18,0) NULL
, DTCONTRACTENDDATE DATETIME NULL
, IMETHODOFPAYMENT NUMBER(18,0) NULL
, HTRANTYPE NUMBER(18,0) NULL
, HCUREXCHRATETYPE NUMBER(18,0) NULL
, IINTERESTFREE NUMBER(18,0) NULL
, DLATEPERDAY NUMBER(21,2) NULL
, HBANK NUMBER(18,0) NULL
, DADJUSTMENT NUMBER(21,2) NULL
, CMINTHRESHOLD NUMBER(21,2) NULL
, CMAXTHRESHOLD NUMBER(21,2) NULL
, DMINPERCENTAGE NUMBER(21,2) NULL
, DMAXPERCENTAGE NUMBER(21,2) NULL
, ILATEFEECALCBASIS NUMBER(18,0) NULL
, HVENDOR NUMBER(18,2) NULL
, SREGNUM VARCHAR NULL
, DPROPTAXRECOVERY NUMBER(18,6) NULL
, DLFFACTOR NUMBER(21,6) NULL
, DLFADDITIONALFEE NUMBER(21,2) NULL
, ITYPE INT NULL
, SWEBSITE VARCHAR NULL
, DCONTRACTAREA NUMBER(18,4) NULL
, HUSERCREATEDBY NUMBER(18,0) NULL
, HUSERMODIFIEDBY NUMBER(18,0) NULL
, DTCREATED DATETIME NULL
, DTLASTMODIFIED DATETIME NULL
, HRULE NUMBER(18,0) NULL
, DTANNIVERSARY DATETIME NULL
, DTLIABILITY DATETIME NULL
, DTINTERESTPOST DATETIME NULL
, DTOTALCHARGES NUMBER(21,2) NULL
, BMTM INT NULL
, HROOM NUMBER(18,0) NULL
, HBED NUMBER(18,0) NULL
, ILEASETERM SMALLINT NULL
, SBEDCODE VARCHAR NULL
, SROOMCODE VARCHAR NULL
, BBILLTOCUSTOMER NUMBER(1,0) NULL
, BRGI NUMBER(1,0) NULL
, HFOREIGNDB NUMBER(18,0) NULL
, SEXTREFERENCE VARCHAR NULL
, DTRESPONSIBILITY DATETIME NULL
, DLASTINTPAID NUMBER(18,0) NULL
, HLEASINGAGENT NUMBER(18,0) NULL
, HBROKER NUMBER(18,0) NULL
, IRISKTYPE INT NULL
, DLATEMINLATEAMT NUMBER(21,2) NULL
, TROWVERSION BIGINT NULL
, SFEDIDSECURE VARCHAR NULL
, BTENANTRECONCILED SMALLINT NULL
, BRESCRMEMAILS SMALLINT NULL
, SSUFFIXNAME VARCHAR NULL
, TAXPOINT NUMBER(1,0) NULL
, BNOTICERENTRESPONSIBLE NUMBER(18,0) NULL
, HCOPYFROM NUMBER(18,0) NULL
, BRENTCONTROLLEDUNIT NUMBER(18,0) NULL
, IPREFERREDMOC INT NULL
, BSDAPOLICY NUMBER(18,0) NULL
, DSDAPOLICYAMT NUMBER(18,2) NULL
, BRESCRMPUSHTODEBIT NUMBER(1,0) NULL
, HBANK2 NUMBER(21,6) NULL
, DLFFACTOR2 NUMBER(21,6) NULL
, DADJUSTMENT2 NUMBER(21,2) NULL
, DMINPERCENTAGE2 NUMBER(21,2) NULL
, DMAXPERCENTAGE2 NUMBER(21,2) NULL
, ILATETYPEINV SMALLINT NULL
, DLATEPERCENTINV NUMBER(21,6) NULL
, ILATEMINLATEAMTTYPE SMALLINT NULL
, BAIRBNBHOST SMALLINT NULL
, ETL_INSERTED_BY VARCHAR NULL DEFAULT CURRENT_USER()
, ETL_INSERTED_DTM TIMESTAMP_NTZ NULL DEFAULT CURRENT_TIMESTAMP()
, CONSTRAINT PK_TENANT PRIMARY KEY (HMYPERSON)
); 

/*ROLLBACK*/
CREATE OR REPLACE TABLE raw_yardi_etl.tenant
(
    hmyperson                               NUMBER (18,0),
    scode                                   VARCHAR(8),
    happlicant                              NUMBER (18,0),
    slastname                               VARCHAR(256),
    hproperty                               NUMBER (18,0),
    sunitcode                               VARCHAR(8),
    istatus                                 NUMBER (18,0),
    sfirstname                              VARCHAR(256),
    ssalutation                             VARCHAR(30),
    saddr1                                  VARCHAR(50),
    saddr2                                  VARCHAR(50),
    scity                                   VARCHAR(40),
    sstate                                  VARCHAR(5),
    szipcode                                VARCHAR(30),
    sextraaddrline                          VARCHAR(50),
    sfedid                                  VARCHAR(14),
    dtleasefrom                             TIMESTAMP_TZ,
    bgets1099                               NUMBER (18,0),
    slatemin                                NUMBER (21,2),
    slateperday                             NUMBER (21,2),
    srent                                   NUMBER (21,2),
    idueday                                 NUMBER (18,0),
    dtmovein                                TIMESTAMP_TZ,
    dtmoveout                               TIMESTAMP_TZ,
    dtpaidto                                TIMESTAMP_TZ,
    dtnotice                                TIMESTAMP_TZ,
    dtleaseto                               TIMESTAMP_TZ,
    slastmonth                              NUMBER (21,2),
    ilatetype                               NUMBER (18,0),
    ilategrace                              NUMBER (18,0),
    dlatepercent                            NUMBER (21,6),
    dinterest                               NUMBER (21,2),
    irentincmethod                          NUMBER (18,0),
    sleasename                              VARCHAR(30),
    sleasecompany                           VARCHAR(120),
    sleaseaddr1                             VARCHAR(30),
    sleaseaddr2                             VARCHAR(30),
    sleasecity                              VARCHAR(20),
    sleasestate                             VARCHAR(5),
    sleasezipcode                           VARCHAR(30),
    sleasebustype                           VARCHAR(12),
    dleasegrosssqft                         NUMBER (21,6),
    dleasenetsqft                           NUMBER (21,6),
    dleasepercentsqft                       NUMBER (21,6),
    ileaseovgmonth                          NUMBER (18,0),
    bleasepayrent                           NUMBER (18,0),
    sleasefield10                           VARCHAR(30),
    sleasefield11                           VARCHAR(30),
    sleasefield12                           VARCHAR(30),
    sleasefield13                           VARCHAR(30),
    sleasefield14                           VARCHAR(30),
    sleasefield15                           VARCHAR(30),
    sleasefield16                           VARCHAR(30),
    sleasefield20                           VARCHAR(30),
    sleasefield21                           VARCHAR(30),
    sleasefield22                           VARCHAR(30),
    sleasefield23                           VARCHAR(30),
    sleasefield24                           VARCHAR(30),
    sleasefield25                           VARCHAR(30),
    sleasefield26                           VARCHAR(30),
    sleasefield30                           VARCHAR(8),
    sleasefield31                           VARCHAR(8),
    sleasefield32                           VARCHAR(8),
    sleasefield33                           VARCHAR(8),
    sleasefield34                           VARCHAR(8),
    sleasefield35                           VARCHAR(8),
    sleasefield36                           VARCHAR(8),
    sdeposit0                               NUMBER (21,2),
    sdeposit1                               NUMBER (21,2),
    sdeposit2                               NUMBER (21,2),
    sdeposit3                               NUMBER (21,2),
    sdeposit4                               NUMBER (21,2),
    sdeposit5                               NUMBER (21,2),
    sdeposit6                               NUMBER (21,2),
    sdeposit7                               NUMBER (21,2),
    sdeposit8                               NUMBER (21,2),
    sdeposit9                               NUMBER (21,2),
    sfields0                                VARCHAR(120),
    sfields1                                VARCHAR(120),
    sfields2                                VARCHAR(120),
    sfields3                                VARCHAR(120),
    sfields4                                VARCHAR(120),
    sfields5                                VARCHAR(120),
    sfields6                                VARCHAR(120),
    sfields7                                VARCHAR(120),
    sfields8                                VARCHAR(120),
    sfields9                                VARCHAR(120),
    sfields10                               VARCHAR(120),
    sfields11                               VARCHAR(120),
    sfields12                               VARCHAR(120),
    sfields13                               VARCHAR(120),
    sphonenum0                              VARCHAR(64),
    sphonenum1                              VARCHAR(32),
    sphonenum2                              VARCHAR(64),
    sphonenum3                              VARCHAR(64),
    sphonenum4                              VARCHAR(16),
    sphonenum5                              VARCHAR(16),
    sphonenum6                              VARCHAR(16),
    sphonenum7                              VARCHAR(16),
    sphonenum8                              VARCHAR(16),
    sphonenum9                              VARCHAR(16),
    dtrenewdate                             TIMESTAMP_TZ,
    dtsigndate                              TIMESTAMP_TZ,
    ireason                                 NUMBER (18,0),
    bsepinc                                 NUMBER (18,0),
    hbilltotenant                           NUMBER (18,0),
    hunit                                   NUMBER (18,0),
    bbaserel                                NUMBER (18,0),
    putcode                                 VARCHAR(24),
    bsubsidized                             NUMBER (1,0),
    sdfitransit                             VARCHAR(9),
    sdfiacctno                              VARCHAR(17),
    sacctname                               VARCHAR(22),
    bcommercial                             NUMBER (1,0),
    bchecking                               NUMBER (1,0),
    bnopayments                             NUMBER (1,0),
    bnorent                                 NUMBER (1,0),
    semail                                  VARCHAR(80),
    surl                                    VARCHAR(160),
    smaintnotes                             VARCHAR(80),
    bapplicant                              NUMBER (18,0),
    insfcount                               NUMBER (18,0),
    ilatecount                              NUMBER (18,0),
    bmtcssubsidized                         NUMBER (2,0),
    hcountry                                NUMBER (18,0),
    hleasecountry                           NUMBER (18,0),
    sleaseaddr3                             VARCHAR(50),
    bmovedout                               NUMBER (18,0),
    dtstamp                                 VARCHAR(22),
    smiddlename                             VARCHAR(50),
    hprospect                               NUMBER (18,0),
    hmaintbillto                            NUMBER (18,0),
    ilategrace2                             NUMBER (18,0),
    dlateamt2                               NUMBER (21,6),
    dlatepercent2                           NUMBER (21,6),
    dlateamtmax                             NUMBER (21,6),
    dlatepercentmax                         NUMBER (21,6),
    ilatedaysmax                            NUMBER (18,0),
    ilatetype2                              NUMBER (18,0),
    ilatetypemax                            NUMBER (18,0),
    dlatemindueamt                          NUMBER (21,6),
    dtcancelmovein                          TIMESTAMP_TZ,
    dtcancelnotice                          TIMESTAMP_TZ,
    dtmrdy                                  TIMESTAMP_TZ,
    ileasetype                              NUMBER (18,0),
    hcustomer                               NUMBER (9,0),
    bachoptout                              NUMBER (18,0),
    inoticetype                             NUMBER (18,0),
    bach                                    NUMBER (5,0),
    bnonresident                            NUMBER (2,0),
    semail2                                 VARCHAR(80),
    bemployeeunit                           NUMBER (18,0),
    hbillcurrency                           NUMBER (18,0),
    hleasecurrency                          NUMBER (18,0),
    iblockinvoice                           NUMBER (18,0),
    dtcontractenddate                       TIMESTAMP_TZ,
    imethodofpayment                        NUMBER (18,0),
    htrantype                               NUMBER (18,0),
    hcurexchratetype                        NUMBER (18,0),
    iinterestfree                           NUMBER (18,0),
    dlateperday                             NUMBER (21,2),
    hbank                                   NUMBER (18,0),
    dadjustment                             NUMBER (21,2),
    cminthreshold                           NUMBER (21,2),
    cmaxthreshold                           NUMBER (21,2),
    dminpercentage                          NUMBER (21,2),
    dmaxpercentage                          NUMBER (21,2),
    ilatefeecalcbasis                       NUMBER (18,0),
    hvendor                                 NUMBER (18,2),
    sregnum                                 VARCHAR(40),
    dproptaxrecovery                        NUMBER (18,6),
    dlffactor                               NUMBER (21,6),
    dlfadditionalfee                        NUMBER (21,2),
    itype                                   NUMBER (10,0),
    swebsite                                VARCHAR(100),
    dcontractarea                           NUMBER (18,4),
    husercreatedby                          NUMBER (18,0),
    husermodifiedby                         NUMBER (18,0),
    dtcreated                               TIMESTAMP_TZ,
    dtlastmodified                          TIMESTAMP_TZ,
    hrule                                   NUMBER (18,0),
    dtanniversary                           TIMESTAMP_TZ,
    dtliability                             TIMESTAMP_TZ,
    dtinterestpost                          TIMESTAMP_TZ,
    dtotalcharges                           NUMBER (21,2),
    bmtm                                    NUMBER (10,0),
    hroom                                   NUMBER (18,0),
    hbed                                    NUMBER (18,0),
    ileaseterm                              NUMBER (5,0),
    sbedcode                                VARCHAR(8),
    sroomcode                               VARCHAR(8),
    bbilltocustomer                         NUMBER (1,0),
    brgi                                    NUMBER (1,0),
    hforeigndb                              NUMBER (18,0),
    sextreference                           VARCHAR(250),
    dtresponsibility                        TIMESTAMP_TZ,
    dlastintpaid                            NUMBER (18,0),
    hleasingagent                           NUMBER (18,0),
    hbroker                                 NUMBER (18,0),
    irisktype                               NUMBER (10,0),
    dlateminlateamt                         NUMBER (21,2),
    trowversion                             BIGINT,
    sfedidsecure                            BINARY,
    btenantreconciled                       NUMBER (5,0),
    brescrmemails                           NUMBER (5,0),
    ssuffixname                             VARCHAR(6),
    taxpoint                                NUMBER (1,0),
    bnoticerentresponsible                  NUMBER (18,0),
    hcopyfrom                               NUMBER (18,0),
    brentcontrolledunit                     NUMBER (18,0),
    ipreferredmoc                           NUMBER (10,0),
    bsdapolicy                              NUMBER (18,0),
    dsdapolicyamt                           NUMBER (18,2),
    brescrmpushtodebit                      NUMBER (1,0),
    hbank2                                  NUMBER (21,6),
    dlffactor2                              NUMBER (21,6),
    dadjustment2                            NUMBER (21,2),
    dminpercentage2                         NUMBER (21,2),
    dmaxpercentage2                         NUMBER (21,2),
    ilatetypeinv                            NUMBER (5,0),
    dlatepercentinv                         NUMBER (21,6),
    ilateminlateamttype                     NUMBER (5,0),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_tenant PRIMARY KEY (hmyperson)
);
