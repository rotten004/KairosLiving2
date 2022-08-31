/*CHANGE*/
CREATE OR REPLACE VIEW DM."Data Dictionary" AS 
SELECT MEASURE_FILTER_CATEGORY      AS "Measure-Filter Category"
      ,MEASURE_FILTER_TYPE          AS "Measure-Filter Type"
      ,MEASURE_FILTER_NAME          AS "Measure-Filter Name"
      ,MEASURE_FILTER_TABLE         AS "Measure-Filter Table"
      ,MEASURE_FILTER_DEFINITION    AS "Measure-Filter Definition"
FROM DM.DATA_DICTIONARY;

/*ROLLBACK*/
DROP VIEW IF EXISTS DM."Data Dictionary";