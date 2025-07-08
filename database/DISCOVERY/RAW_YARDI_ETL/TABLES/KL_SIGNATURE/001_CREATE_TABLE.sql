/*CHANGE*/
CREATE OR REPLACE TABLE RAW_YARDI_ETL.KL_SIGNATURE (

       HMY		                    NUMBER(18,0)
      ,IOBJECTTYPE		            INT
      ,HOBJECT		                NUMBER(18,0)
      ,ISUBOBJECTTYPE		        INT
      ,HSUBOBJECT		            NUMBER(18,0)
      ,SFILENAME		            VARCHAR
      ,HPMDOC		                NUMBER(18,0)
      ,SFIRSTNAME		            VARCHAR
      ,SLASTNAME		            VARCHAR
      ,SINITIAL		                VARCHAR
      ,ISTATUS		                INT
      ,DTSTATUS		                DATETIME
      ,IUSERNUMBER		            INT
      ,SOLDTOKENTYPE		        VARCHAR
      ,HFONT		                NUMBER(18,0)
      ,SEMAIL		                VARCHAR
      ,DTSIGNATURESAVEDUTC		    DATETIME
      ,DTDOCUMENTFIRSTVIEWEDUTC		DATETIME
      ,SDOCUMENTNAME		        VARCHAR
      ,STITLE		                VARCHAR
	  ,ETL_INSERTED_BY VARCHAR DEFAULT CURRENT_USER()
	  ,ETL_INSERTED_DTM TIMESTAMP_NTZ(9) DEFAULT CURRENT_TIMESTAMP()
);

/*ROLLBACK*/
DROP TABLE IF EXISTS RAW_YARDI_ETL.KL_SIGNATURE;
