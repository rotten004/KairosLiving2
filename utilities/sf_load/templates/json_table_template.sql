/*CHANGE*/
 CREATE TABLE {schema}_ETL.{table}_JSON 
    (
        BI_KEY                              NUMBER IDENTITY,
        JSON                                VARIANT,
        BLOB_FILE_NAME                      string,
        BI_CREATED_DATETIME                 TIMESTAMP_TZ,
        BI_CREATED_BY                       string
    )
COMMENT ='Unstructured source for {source_name} blob {table}';

/*ROLLBACK*/  
DROP TABLE IF EXISTS {schema}_ETL.{table}_JSON;