/*CHANGE*/
CREATE OR REPLACE TABLE SALESFORCE.PETS (
    TABLE_KEY                               VARCHAR(40) NOT NULL
    ,ID                                     VARCHAR(50) NOT NULL
    ,NAME                                   VARCHAR(255)
    ,CREATEDBYID                            VARCHAR(255)
    ,LASTMODIFIEDBYID                       VARCHAR(255)
    ,OWNERID                                VARCHAR(255)
    ,CREATEDDATE                            TIMESTAMP_NTZ(9)
    ,LASTMODIFIEDDATE                       TIMESTAMP_NTZ(9)
    ,TYPE__C                                VARCHAR(255)
    ,WEIGHT__C                              NUMBER(18,2)
    ,AGE__C                                 NUMBER(3,0)
    ,COLOR__C                               VARCHAR(255)
    ,NAME__C                                VARCHAR(255)
    ,BREED__C                               VARCHAR(255)
    ,GENDER__C                              VARCHAR(255)
    ,SPAYED_NEUTERED__C                     VARCHAR(255)
    ,SERVICE_ANIMAL__C                      VARCHAR(255)
    ,OPPORTUNITY__C                         VARCHAR(50)
    ,PROSPECT_CODE__C                       VARCHAR(50)

    ,ETL_INSERTED_DATE                      TIMESTAMP_NTZ(9) NOT NULL
    ,ETL_INSERTED_BY                        VARCHAR(100) NOT NULL
    ,IS_CURRENT                             BOOLEAN NOT NULL
    ,ETL_TASK_KEY                           NUMBER(38,0) NOT NULL
    ,HASH_DIFF_KEY                          VARCHAR(40) NOT NULL
    ,CONSTRAINT PK_SALESFORCE_PETS PRIMARY KEY(TABLE_KEY)
    ,CONSTRAINT AK1_SALESFORCE_PETS UNIQUE(ID, ETL_INSERTED_DATE)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS SALESFORCE.PETS;
