/*CHANGE*/
CREATE OR REPLACE TABLE RAW_SLACK_ETL.WORKORDER_BIDSUBMITTED (
    WORKORDER_BIDSUBMITTED_KEY                              VARCHAR(250)    NOT NULL 
    ,WORK_ORDER_NUMBER                                      VARCHAR(250)    NOT NULL
    ,STATUS_TIMESTAMP                                       TIMESTAMP_NTZ(9)    NOT NULL
    ,PROPERTY_ADDRESS                                       VARCHAR(250)
    ,HCODE                                                  VARCHAR(250)
    ,MARKET                                                 VARCHAR(250)
    ,PRIORITY                                               VARCHAR(250)
    ,CATEGORY                                               VARCHAR(250)
    ,SUBCATEGORY                                            VARCHAR(250)
    ,STATUS                                                 VARCHAR(250)
    ,YEAR_BUILT                                             VARCHAR(250)
    ,BRIEF_DESCRIPTION                                      VARCHAR(250)
    ,WORK_ORDER_LINK                                        VARCHAR(250)
    ,WORK_ORDER_HISTORY_LINK                                VARCHAR(500)
    ,SLACK_LIST_ITEM_ID                                     VARCHAR(250)

    ,ETL_INSERTED_DTM                                       TIMESTAMP_NTZ(9)    NOT NULL
    ,ETL_INSERTED_BY                                        VARCHAR(250)    NOT NULL
    ,DATA_EXPORT_DTM                                        TIMESTAMP_NTZ(9)
    ,IS_CURRENT                                             BOOLEAN    NOT NULL

    ,CONSTRAINT PK_WOBIDSUBMITTED_KEY PRIMARY KEY (WORKORDER_BIDSUBMITTED_KEY)
)
;

/*ROLLBACK*/
DROP TABLE IF EXISTS RAW_SLACK_ETL.WORKORDER_BIDSUBMITTED;