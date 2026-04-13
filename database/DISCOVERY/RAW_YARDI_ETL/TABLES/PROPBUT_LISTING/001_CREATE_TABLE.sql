/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_propbut_listing;

CREATE OR REPLACE TABLE raw_yardi_etl.propbut_listing
(

    HMY                         NUMBER(18, 0),
    HCODE                       NUMBER(18, 0),
    SCODE                       VARCHAR(12),
    SNAME                       VARCHAR(30),
    ListingStatusDetails        VARCHAR(50),
    ReadyDate                   TIMESTAMP_TZ,
    DescriptionDetails          VARCHAR(50),
    DescriptionHeader           VARCHAR(200),
    DescriptionBody             VARCHAR(600),
    DescriptionDisclaimer       VARCHAR(600),
    ListingStatus               VARCHAR(50),
    PhotoURL                    VARCHAR(200),
    VideoURL                    VARCHAR(200),
    MediaDetails                VARCHAR(200),
    SpecialOfferDetails         VARCHAR(200),
    SpecialOffers               VARCHAR(200),
    SpecialOfferDescription     VARCHAR(500),
    SpecialOfferExpiration      TIMESTAMP_TZ,
    DefaultSettings             VARCHAR(50),
    Lockbox                     VARCHAR(100),
    PetsOk                      VARCHAR(50),
    CommunityAmenities          VARCHAR(400),
    Amenities                   VARCHAR(400),      
    ImportedAmenities           VARCHAR(400),
    AccessInstruction           VARCHAR(400),
    etl_inserted_by             VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm            TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_propbut_listing PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.propbut_listing;