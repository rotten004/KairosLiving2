/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_propbut_hoa;

CREATE OR REPLACE TABLE raw_yardi_etl.propbut_hoa
(
    hmy                                     NUMBER (18,0),
    hcode                                   NUMBER (18,0),
    scode                                   VARCHAR(24),
    sname                                   VARCHAR(60),
    hoaname                                 VARCHAR(500),
    mgmttype                                VARCHAR(500),
    mgmtcompany                             VARCHAR(500),
    propertyinfo                            VARCHAR(1000),
    rentalrestrictioninfo                   VARCHAR(1000),
    restrictions                            VARCHAR(500),
    access                                  VARCHAR(500),
    hoainfo                                 VARCHAR(500),
    gate                                    VARCHAR(500),
    unattachedstorage                       VARCHAR(500),
    assignedparking                         VARCHAR(500),
    rentalsprohibited                       VARCHAR(500),
    leasecapyn                              VARCHAR(500),
    agerestrictions                         VARCHAR(500),
    petrestrictions                         VARCHAR(500),
    tenantapprovalreqd                      VARCHAR(500),
    petrestrictiondetails                   VARCHAR(1000),
    rentalpermin                            VARCHAR(500),
    rentalpermax                            VARCHAR(500),
    parkingrestrictions                     VARCHAR(1000),
    pool                                    VARCHAR(500),
    amenities                               VARCHAR(1000),
    utilities                               VARCHAR(1000),
    trash                                   VARCHAR(500),
    snow                                    VARCHAR(500),
    electricity                             VARCHAR(500),
    water                                   VARCHAR(500),
    landscape                               VARCHAR(500),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_propbut_hoa PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.propbut_hoa;