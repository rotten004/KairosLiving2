/*CHANGE*/
CREATE OR REPLACE VIEW {schema}.{table}
COMMENT = 'Sourced from {schema}_ETL.{table}_JSON' AS
WITH CTE AS 
(
SELECT
{column_data}                                               
FROM
    {schema}_ETL.{table}_JSON
)
SELECT *
FROM CTE
WHERE BI_ROW_NUMBER = 1  
;

/*ROLLBACK*/
DROP VIEW IF EXISTS {schema}.{table};