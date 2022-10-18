/*CHANGE*/
CREATE OR REPLACE VIEW RAW_ADMIN.VW_HOA AS 
SELECT FREQUENCY
	,MULTIPLIER 
	,ETL_INSERTED_DATE 
	,ETL_INSERTED_BY 
	,IS_CURRENT 
      ,TRUE AS IS_ACTIVE 
  FROM RAW_ADMIN_ETL.HOA
  
UNION

SELECT o.FREQUENCY
	,o.MULTIPLIER 
    ,CURRENT_TIMESTAMP::timestamp_ntz(9)                                                    AS ETL_INSERTED_DATE
    ,CURRENT_USER()                                                                         AS ETL_INSERTED_BY
	,o.IS_CURRENT 
      ,FALSE AS IS_ACTIVE 
  FROM RAW_ADMIN.HOA AS o 
  LEFT JOIN RAW_ADMIN_ETL.HOA AS n ON n.frequency = o.frequency 
WHERE o.is_current = TRUE AND n.frequency IS NULL 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_ADMIN.VW_HOA;