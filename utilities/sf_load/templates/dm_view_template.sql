/*CHANGE*/
CREATE OR REPLACE VIEW {view_schema}.{table} 
AS
SELECT 
{column_data}    
FROM
    {raw_schema}.{table}
;

/*ROLLBACK*/
DROP VIEW IF EXISTS {view_schema}.{table};