/*CHANGE*/
CREATE TABLE {schema}.{table} 
    (
{column_data}
    )
;

/*ROLLBACK*/
DROP TABLE IF EXISTS {schema}.{table};
