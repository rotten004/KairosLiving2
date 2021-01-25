/*CHANGE*/
CREATE OR REPLACE VIEW {schema}.VW_{src_schema}_{table} 
COMMENT = 'Sourced from {schema}_RAW.VW_{src_schema}_{table}_FULL' AS
SELECT 
{column_data}    
FROM
    {schema}_RAW.VW_{src_schema}_{table}_FULL
WHERE 
    BI_ROW_NUMBER =1 ;

/*ROLLBACK*/
DROP VIEW IF EXISTS {schema}.VW_{src_schema}_{table};