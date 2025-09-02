/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_wobut_marketing;

CREATE OR REPLACE TABLE raw_yardi_etl.wobut_marketing
(
    hmy                                     NUMBER (18,0),
    hcode                                   NUMBER (18,0),
    scode                                   VARCHAR(24),
    sname                                   VARCHAR(60),
    datesheader                             VARCHAR(100),
    notesheader                             VARCHAR(100),
    dtprelease                              TIMESTAMP_TZ,
    dtautoshow                              TIMESTAMP_TZ,
    preleasenotes                           VARCHAR(200),
    autoshownotes                           VARCHAR(200),
    constructionnotes                       VARCHAR(1000),
    leasingnotes                            VARCHAR(1000),
    moveinnotes                             VARCHAR(1000),
    property                                VARCHAR(1000),
    wo                                      VARCHAR(1000),
    certchecklist                           VARCHAR(100),
    floorplans                              VARCHAR(100),
    photos                                  VARCHAR(100),
    threed                                  VARCHAR(100),
    rentlyonline                            TIMESTAMP_TZ,
    rentlyorder                             TIMESTAMP_TZ,
    rentlyissuesresolved                    TIMESTAMP_TZ,
    rentlychargeback                        VARCHAR(40),
    rentlydetails                           VARCHAR(300),
    photovendor                             VARCHAR(50),
    photoorder                              TIMESTAMP_TZ,
    internalduedate                         TIMESTAMP_TZ,
    MarketingStrategy                       VARCHAR(200),
    PropInfo                                VARCHAR(200),
    LockBoxCode                             VARCHAR(20),
    InteriorLockBoxCode                     VARCHAR(20),
    ListingAgent                            VARCHAR(200),  
    PestIssues                              VARCHAR(20),  
    Integrations                            VARCHAR(200),
    SlackCheckOut                           VARCHAR(20),   
	LVPOrderDate                            TIMESTAMP_TZ,
	LVPDeliveryDate                         TIMESTAMP_TZ,
	DelayTracking                           VARCHAR(200),
	ApplianceOrderDate                      TIMESTAMP_TZ,
	ApplianceDeliveryDate                   TIMESTAMP_TZ,
    Lawn                                    VARCHAR(20),  
    Repaint                                 VARCHAR(20),  
    LVPInstall                              VARCHAR(20),  
    Appliance                               VARCHAR(20),  
    RentalRequirement                       VARCHAR(20),
    PropertyRequirements                    VARCHAR(500),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_wobut_marketing PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.wobut_marketing;