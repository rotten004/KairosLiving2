/*CHANGE*/
CREATE OR REPLACE TABLE raw_yardi_etl.dbo_guestcard_approval
(
    hmy                                     NUMBER (18,0),
    hcode                                   NUMBER (18,0),
    scode                                   VARCHAR(24),
    sname                                   VARCHAR(60),
    approval_details                        VARCHAR(400),
    approval_notes                          VARCHAR(400),
    rent_app                                VARCHAR(400),
    id                                      VARCHAR(400),
    stubs                                   VARCHAR(400),
    lease_info                              VARCHAR(400),
    rent_app_notes                          VARCHAR(500),
    id_notes                                VARCHAR(500),
    stubs_notes                             VARCHAR(500),
    lease_info_notes                        VARCHAR(500),
    addt_terms                              VARCHAR(500),
    credit                                  NUMBER (3,0),
    income                                  NUMBER (6,0),
    sd_mif                                  NUMBER (5,0),
    screenlevel                             VARCHAR(400),
    type                                    VARCHAR(400),
    snotes                                  VARCHAR(2000),
    lease_details                           VARCHAR(400),
    deposit_type                            VARCHAR(400),
    sd_actual                               NUMBER (4,0),
    sd_jetty                                NUMBER (4,0),
    screen_notes                            VARCHAR(2000),
    subsidy_ha                              VARCHAR(400),
    subsidy_maxpaymentest                   NUMBER (18,4),
    subsidy_rtadt                           TIMESTAMP_TZ,
    subsidy_rentdetermination               NUMBER (18,4),
    subsidy_inspectionfrequency             VARCHAR(400),
    subsidy                                 VARCHAR(400),
    subsidy_status                          VARCHAR(400),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_guestcard_approval PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_guestcard_approval;