/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_propbut_specs;

CREATE OR REPLACE TABLE raw_yardi_etl.propbut_specs
(
      hmy                                     NUMBER (18,0),
    hcode                                   NUMBER (18,0),
    SCODE                                   VARCHAR(20),
    SNAME                                   VARCHAR(30),
    FencedInYard                            VARCHAR(20),
    MarketingAmentities                     VARCHAR(20),
    AppliancesandMechanicals                VARCHAR(20),
    UtilityProviders                        VARCHAR(20),
    Stories                                 VARCHAR(20),
    Basement                                VARCHAR(20),
    Blinds                                  VARCHAR(20),
    BackyardFeature                         VARCHAR(20),
    CeilingFanLivingRoom                    VARCHAR(20),
    CeilingFanPrimaryBedroom                VARCHAR(20),
    OpenFloorPlan                           VARCHAR(20),
    DenOffice                               VARCHAR(20),
    GarageMotor                             VARCHAR(20),
    GarageCarSize                           VARCHAR(20),
    DrivewaySize                            VARCHAR(20),
    Fireplace                               VARCHAR(20),
    NaturalGas                              VARCHAR(20),
    HeatSourceHVAC                          VARCHAR(20),
    HeatSourceDryer                         VARCHAR(20),
    PrimaryBedroomSuite                     VARCHAR(20),
    PrimaryBedroomWalkinCloset              VARCHAR(20),
    MailboxType                             VARCHAR(20),
    TrashType                               VARCHAR(20),
    SewageType                              VARCHAR(20),
    WaterSource                             VARCHAR(20),
    Microwave                               VARCHAR(20),
    Dishwasher                              VARCHAR(20),
    GarbageDisposal                         VARCHAR(20),
    FenceMaterial                           VARCHAR(20),
    FlooringLivingArea                      VARCHAR(20),
    FlooringPrimaryBedroom                  VARCHAR(20),
    Exterior                                VARCHAR(20),
    Interior                                VARCHAR(20),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_propbut_specs PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.propbut_specs;