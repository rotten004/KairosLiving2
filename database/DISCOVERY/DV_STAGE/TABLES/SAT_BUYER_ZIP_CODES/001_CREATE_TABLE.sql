/*CHANGE*/
CREATE OR REPLACE TABLE DV_STAGE.SAT_BUYER_ZIP_CODES (
    BUYER_KEY                   VARCHAR(40)         NOT NULL
    ,BUYER_ID                   VARCHAR(255)        NOT NULL
    ,ZIP                        VARCHAR(10)         NOT NULL
    ,IS_ACTIVE                  BOOLEAN             NOT NULL 
    ,ETL_INSERTED_DATE          TIMESTAMP_NTZ(9)    NOT NULL
    ,ETL_INSERTED_BY            VARCHAR(100)        NOT NULL
    ,IS_CURRENT                 BOOLEAN             NOT NULL 
    ,HASH_DIFF_KEY              VARCHAR(40)         NOT NULL
    ,ETL_TASK_KEY               NUMBER              NOT NULL  
);

/*ROLLBACK*/
DROP TABLE IF EXISTS DV_STAGE.SAT_BUYER_ZIP_CODES;