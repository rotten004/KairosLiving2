/*CHANGE*/
CREATE OR REPLACE TABLE SALESFORCE.OCCUPANTS (
    TABLE_KEY                               VARCHAR(40) NOT NULL
    ,ID                                     VARCHAR(50) NOT NULL
    ,NAME                                   VARCHAR(255)
    ,CREATEDBYID                            VARCHAR(255)
    ,LASTMODIFIEDBYID                       VARCHAR(255)
    ,OWNERID                                VARCHAR(255)
    ,CREATEDDATE                            TIMESTAMP_NTZ(9)
    ,LASTMODIFIEDDATE                       TIMESTAMP_NTZ(9)
    ,FINDIGS_GROUP_ID__C                    VARCHAR(50)
    ,OPPORTUNITY__C                         VARCHAR(50)
    ,FIRST_NAME__C                          VARCHAR(255)
    ,LAST_NAME__C                           VARCHAR(255)
    ,RELATIONSHIP__C                        VARCHAR(255)
    ,OCCUPANT_TYPE__C                       VARCHAR(50)
    ,DATE_OF_BIRTH__C                       DATE
    ,CELL_PHONE__C                          VARCHAR(50)
    ,EMAIL__C                               VARCHAR(255)
    ,LESSEE__C                              NUMBER(18,0)
    ,PRIMARY_PROSPECT_CODE__C               VARCHAR(50)
    ,PRIMARY_PROSPECT_HMY__C                NUMBER(18,0)

    ,ETL_INSERTED_DATE                      TIMESTAMP_NTZ(9) NOT NULL
    ,ETL_INSERTED_BY                        VARCHAR(100) NOT NULL
    ,IS_CURRENT                             BOOLEAN NOT NULL
    ,ETL_TASK_KEY                           NUMBER(38,0) NOT NULL
    ,HASH_DIFF_KEY                          VARCHAR(40) NOT NULL
    ,CONSTRAINT PK_SALESFORCE_OCCUPANTS PRIMARY KEY(TABLE_KEY)
    ,CONSTRAINT AK1_SALESFORCE_OCCUPANTS UNIQUE(ID, ETL_INSERTED_DATE)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS SALESFORCE.OCCUPANTS;
