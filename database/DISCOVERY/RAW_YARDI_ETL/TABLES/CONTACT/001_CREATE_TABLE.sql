
/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_ETL.CONTACT;

CREATE OR REPLACE TABLE raw_yardi_ETL.CONTACT
(
    hMy                  NUMBER(18, 0),
    sCode                VARCHAR(8),
    sDesc                VARCHAR(40),
    dtDate               TIMESTAMP_NTZ,
    sCompanyName         VARCHAR(120),
    sLastName            VARCHAR(256),
    sFirstName           VARCHAR(40),
    sSalutation          VARCHAR(20),
    sTitle               VARCHAR(40),
    sEmail               VARCHAR(80),
    sAddr1               VARCHAR(80),
    sAddr2               VARCHAR(80),
    sAddr3               VARCHAR(80),
    sAddr4               VARCHAR(80),
    sCity                VARCHAR(40),
    sState               VARCHAR(60),
    sZipcode             VARCHAR(16),
    hCountry             NUMBER(9, 0),
    sNotes               VARCHAR(2000),
    sPhoneNum0           VARCHAR(20),
    sPhoneNum1           VARCHAR(20),
    sPhoneNum2           VARCHAR(20),
    sPhoneNum3           VARCHAR(20),
    sPhoneNum4           VARCHAR(20),
    sPhoneNum5           VARCHAR(20),
    sPhoneNum6           VARCHAR(20),
    sPhoneNum7           VARCHAR(20),
    sPhoneNum8           VARCHAR(20),
    sPhoneNum9           VARCHAR(20),
    sEmailAlt            VARCHAR(80),
    hPerson              NUMBER(18, 0),
    sURL                 VARCHAR(128),
    hForeigndb           NUMBER(18, 0),
    sExtReference        VARCHAR(250),
    hUserCreatedBy       NUMBER(18, 0),
    dtCreated            TIMESTAMP_NTZ,
    hUserModifiedBy      NUMBER(18, 0),
    dtLastModified       TIMESTAMP_NTZ,
    hContactOwner        NUMBER(18, 0),
    dtCreatedUTC         TIMESTAMP_NTZ,
    dtLastModifiedUTC    TIMESTAMP_NTZ,
    hContactType         NUMBER(18, 0),
    hContactSubType      NUMBER(18, 0),
    tRowVersion          BIGINT NULL,
    sLinkedinURL         VARCHAR(128),
    sTwitterURL          VARCHAR(128),
    sFacebookURL         VARCHAR(128),
    etl_inserted_by      VARCHAR       NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm     TIMESTAMP_NTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_ETL.CONTACT;
