/*CHANGE*/
CREATE OR REPLACE VIEW RAW_ADMIN.VW_ZIP_CODE_AMI AS 
SELECT ZIP_CODE 
	    ,MSA 
	    ,GEOGRAPHY  
	    ,GINI 
	    ,MEDIAN_INCOME_HOUSEHOLDS
	    ,ZILLOW_RENT  
	    ,INCLUDE_ZIP  
	    ,ETL_INSERTED_DATE  
	    ,ETL_INSERTED_BY  
	    ,TRUE AS IS_CURRENT         
      ,TRUE AS IS_ACTIVE 
  FROM RAW_ADMIN_ETL.ZIP_CODE_AMI

UNION 

SELECT o.ZIP_CODE 
      ,o.MSA 
      ,o.GEOGRAPHY  
      ,o.GINI 
      ,o.MEDIAN_INCOME_HOUSEHOLDS
      ,o.ZILLOW_RENT  
      ,o.INCLUDE_ZIP  
      ,CURRENT_TIMESTAMP::timestamp_ntz(9)      AS ETL_INSERTED_DATE
      ,CURRENT_USER()                           AS ETL_INSERTED_BY
      ,TRUE                                     AS IS_CURRENT         
      ,FALSE                                    AS IS_ACTIVE 
  FROM RAW_ADMIN.ZIP_CODE_AMI AS o 
  LEFT JOIN RAW_ADMIN_ETL.ZIP_CODE_AMI AS n ON n.zip_code = o.zip_code 
 WHERE o.is_current = TRUE AND n.zip_code IS NULL 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_ADMIN.VW_ZIP_CODE_AMI;