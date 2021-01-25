/*CHANGE*/
CREATE OR REPLACE PIPE {schema}.PIPE_{src_schema}_{table}  
AUTO_INGEST = TRUE 
INTEGRATION = '#{{var_snowflake-integration-snowflakesaadesabi}}#'
AS COPY INTO {schema}.{src_schema}_{table} (JSON, FILE_NAME, BI_CREATED_DATETIME, BI_CREATED_BY) FROM
(
    SELECT
        $1               ,
        metadata$filename,
        localtimestamp() ,
        'PIPE_{src_schema}_{table}'
    FROM
        @{schema}.STAGE_{src_schema}_{table}
)
FILE_FORMAT = (TYPE = 'JSON' strip_outer_array = true);

/*ROLLBACK*/
DROP PIPE IF EXISTS {schema}.PIPE_{src_schema}_{table};
