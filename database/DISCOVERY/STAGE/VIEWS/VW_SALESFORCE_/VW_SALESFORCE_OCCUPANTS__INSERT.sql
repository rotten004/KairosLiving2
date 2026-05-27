/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_OCCUPANTS__INSERT AS
WITH CTE AS (
SELECT
    NULLIF(t.$1::STRING,'')                                    AS ID,
    NULLIF(t.$2::STRING,'')                                    AS NAME,
    NULLIF(t.$3::STRING,'')                                    AS CREATEDBYID,
    NULLIF(t.$4::STRING,'')                                    AS LASTMODIFIEDBYID,
    NULLIF(t.$5::STRING,'')                                    AS OWNERID,
    TRY_TO_TIMESTAMP_NTZ(NULLIF(t.$6::STRING,''))              AS CREATEDDATE,
    TRY_TO_TIMESTAMP_NTZ(NULLIF(t.$7::STRING,''))              AS LASTMODIFIEDDATE,
    NULLIF(t.$8::STRING,'')                                    AS FINDIGS_GROUP_ID__C,
    NULLIF(t.$9::STRING,'')                                    AS OPPORTUNITY__C,
    NULLIF(t.$10::STRING,'')                                   AS FIRST_NAME__C,
    NULLIF(t.$11::STRING,'')                                   AS LAST_NAME__C,
    NULLIF(t.$12::STRING,'')                                   AS RELATIONSHIP__C,
    NULLIF(t.$13::STRING,'')                                   AS OCCUPANT_TYPE__C,
    TRY_TO_DATE(NULLIF(t.$14::STRING,''))                      AS DATE_OF_BIRTH__C,
    NULLIF(t.$15::STRING,'')                                   AS CELL_PHONE__C,
    NULLIF(t.$16::STRING,'')                                   AS EMAIL__C,
    TRY_TO_NUMBER(NULLIF(t.$17::STRING,''),18,0)               AS LESSEE__C,
    NULLIF(t.$18::STRING,'')                                   AS PRIMARY_PROSPECT_CODE__C,
    TRY_TO_NUMBER(NULLIF(t.$19::STRING,''),18,0)               AS PRIMARY_PROSPECT_HMY__C

FROM @STAGE.AZSTAGE/SALESFORCE/OCCUPANTS/OCCUPANTS.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE t.$1 IS NOT NULL
)
SELECT
    ID,
    NAME,
    CREATEDBYID,
    LASTMODIFIEDBYID,
    OWNERID,
    CREATEDDATE,
    LASTMODIFIEDDATE,
    FINDIGS_GROUP_ID__C,
    OPPORTUNITY__C,
    FIRST_NAME__C,
    LAST_NAME__C,
    RELATIONSHIP__C,
    OCCUPANT_TYPE__C,
    DATE_OF_BIRTH__C,
    CELL_PHONE__C,
    EMAIL__C,
    LESSEE__C,
    PRIMARY_PROSPECT_CODE__C,
    PRIMARY_PROSPECT_HMY__C,
    CURRENT_TIMESTAMP::TIMESTAMP_NTZ AS ETL_INSERTED_AT,
    CURRENT_USER() AS ETL_INSERTED_BY
    ,TRUE AS is_current
FROM CTE
QUALIFY ROW_NUMBER() OVER (PARTITION BY PRIMARY_PROSPECT_CODE__C, OPPORTUNITY__C ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
SELECT 1;
