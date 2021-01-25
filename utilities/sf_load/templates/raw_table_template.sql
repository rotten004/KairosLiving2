/*CHANGE*/
 CREATE TABLE {schema}_ETL.{table}
 (
     {column_data}
 )
COMMENT ='Raw source data for  {table}';
/*ROLLBACK*/
DROP TABLE IF EXISTS {schema}_ETL.{table};