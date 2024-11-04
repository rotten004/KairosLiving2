/*CHANGE*/
CREATE OR REPLACE TABLE RAW_SLACK.MARKETING_TO_CERTIFY(
    TABLE_KEY                                               VARCHAR(250)     NOT NULL
    ,WORK_ORDER_NUMBER                                      VARCHAR(250)    NOT NULL
    ,PROPERTY_ADDRESS                                       VARCHAR(250)    NOT NULL
    ,CONSTRUCTION_CERT_DATE                                 VARCHAR(250)    NOT NULL
    ,HCODE                                                  VARCHAR(250)
    ,MARKET                                                 VARCHAR(250)
    ,PROJECT_TYPE                                           VARCHAR(250)
    ,TOG_AGENT                                              VARCHAR(250)
    ,CURRENTLY_ON_WAITLIST                                  VARCHAR(250)
    ,RENT_UPDATED_ON                                        VARCHAR(250)
    ,RENT_AMOUNT                                            VARCHAR(250)                    
    ,LAWN_MAINTENANCE_INCLUDED                              VARCHAR(250)
    ,MAJOR_PEST_ISSUES                                      VARCHAR(250)    
    ,APPLICATION_FEE                                        VARCHAR(250)    
    ,MARKETING_PHOTO_SOURCE                                 VARCHAR(250)                             
    ,PHOTO_ORDER_DATE                                       VARCHAR(250)
    ,COVER_PHOTO_UPLOADED                                   VARCHAR(250)
    ,UPLOAD_LISTING_PHOTOS                                  VARCHAR(250)
    ,UPDATE_LISTING_DESCRIPTION                             VARCHAR(250)
    ,ILS_SYNDICATION                                        VARCHAR(250)
    ,RENTLY_ACTIVATION_SELF_SHOWING_DATE                    VARCHAR(250)
    ,ORIGINAL_RENT_READY_DATE                               VARCHAR(250)
    ,UNCHECK_AUTOCORRECT_ADDRESS_VERIFY_COORDINATES         VARCHAR(250)
    ,PRICE_VERIFIED_UPDATED                                 VARCHAR(250)
    ,VIRTUAL_TOUR                                           VARCHAR(250)
    ,LISTING_PREVIEW                                        VARCHAR(250)
    ,KAIROS_LIVING_APPROVAL                                 VARCHAR(250)
    ,MARKETING_CERTIFICATION_DATE                           VARCHAR(250)
    ,LISTING_ADDITIONS                                      VARCHAR(2500)
    ,CONCESSIONS_REALTOR                                    VARCHAR(250)        
    ,SLACK_LIST_ITEM_ID                                     VARCHAR(250)

    ,ETL_INSERTED_DATE                                       TIMESTAMP_NTZ(9)    NOT NULL
    ,ETL_INSERTED_BY                                        VARCHAR(250)    NOT NULL
    ,DATA_EXPORT_DTM                                        TIMESTAMP_NTZ(9)
    ,IS_CURRENT                                             BOOLEAN    NOT NULL
    ,ETL_TASK_KEY                                           NUMBER(38,0)    NOT NULL
    ,HASH_DIFF_KEY                                          VARCHAR(40)    NOT NULL

    ,CONSTRAINT PK_RAWSLACK_MARKETING_TO_CERTIFY PRIMARY KEY (TABLE_KEY)
    ,CONSTRAINT UK_RAWSLACK_MARKETING_TO_CERTIFY UNIQUE (WORK_ORDER_NUMBER, ETL_INSERTED_DATE)
)
;

/*ROLLBACK*/
DROP TABLE IF EXISTS RAW_SLACK.MARKETING_TO_CERTIFY;