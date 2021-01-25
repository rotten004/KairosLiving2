/*CHANGE*/
CREATE OR REPLACE STAGE {schema}_ETL.STAGE_{table}_BLOB
URL = '#{{azure-url-staging}}#/masterreporting/in/{src_schema}_{table}/' 
CREDENTIALS = (AZURE_SAS_TOKEN ='#{{azure-querystring-staging}}#');

/*ROLLBACK*/
DROP STAGE IF EXISTS STAGE {schema}_ETL.STAGE_{table}_BLOB;