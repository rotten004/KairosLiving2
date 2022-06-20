/*CHANGE*/
CREATE OR REPLACE TABLE ETL_MGMT.PIPELINE_FIELD (
  PIPELINE_KEY VARCHAR NOT NULL --Uniquely defined key that will be used to refer to this process, must tie back to Metadata.Process.ProcessKey
, SOURCE_FIELD VARCHAR NULL --For simple mappings the name of the source field (the name should be enclosed only when required)
, SOURCE_FIELD_DESCRIPTION VARCHAR NULL --[Informational] Description of the source field, ideal to populate from existing source data dictionary
, SOURCE_SQL_EXPRESSION VARCHAR NULL --This is evaluated in the mapping in the following order: COALESCE(SourceSQLExpression, 'SourceTable.' + SourceField, 'NULL')

, TARGET_FIELD VARCHAR NOT NULL --The target field on the target table, must be unique!
, TARGET_FIELD_BUSINESS_ALIAS VARCHAR NULL --Used when creating automatic views off of data warehouse facts and dimensions (mainly to insert spaces in to field names before BI ingest)
, TARGET_FIELD_DESCRIPTION VARCHAR NULL --[Informational] Description of the target field

, TARGET_COLUMN_INDEX INTEGER NULL --[Informational] Target field  column index number (purely informational)
, TARGET_TYPE VARCHAR NULL --[Informational] Target field datatype
, TARGET_MAX_LENGTH INTEGER NULL --[Informational] Target field max length
, TARGET_PRECISION INTEGER NULL --[Informational] Target field precision 
, TARGET_SCALE INTEGER NULL --[Informational] Target field scale
, TARGET_NULLABLE BOOLEAN NULL --[Informational] Target field nullability

, SKIP_FIELD_IN_SOURCE_SYSTEM_QUERY BOOLEAN NULL DEFAULT FALSE --Skip this field when dynamically constructing a source system query for ADF
, SKIP_FIELD_IN_INSERT_MAPPING BOOLEAN NULL DEFAULT FALSE --Skip this field when dynamically constructing an insert ELT SQL command
, SKIP_FIELD_IN_UPDATE_MAPPING BOOLEAN NULL DEFAULT FALSE --Skip this field when dynamically constructing an update ELT SQL command
, IS_PART_OF_PRIMARY_KEY BOOLEAN NULL DEFAULT FALSE --Actual explicit primary key field (can be set for multiple fields on the same table) this is used by Change Tracking CDC
, IS_UPDATE_KEY_FIELD BOOLEAN NULL DEFAULT FALSE --Business key field to use when determining if a record is new and should be inserted or changed and should be updated, and the key to use to apply updates (can be set for multiple fields on the same table)
, IS_SCD_CHANGE_FIELD BOOLEAN NULL DEFAULT FALSE --This data field should be used to determine if an update to a source record should generate a new SCD record or simply update the most recent record (example CustomerName should be True, while ChangeDateTime should be False)
, CONSTRAINT PK_PIPELINE_FIELD PRIMARY KEY (PIPELINE_KEY, TARGET_FIELD)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS ETL_MGMT.PIPELINE_FIELD;