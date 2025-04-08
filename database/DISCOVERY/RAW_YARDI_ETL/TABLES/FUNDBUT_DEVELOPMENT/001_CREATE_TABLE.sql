/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.FUNDBUT_DEVELOPMENT;
CREATE OR REPLACE TABLE raw_yardi_etl.FUNDBUT_DEVELOPMENT
(

	HMY                     NUMERIC(18,0),
	HCODE                   NUMERIC(18,0),
	SCODE                   VARCHAR(12),
	SNAME                   VARCHAR(30),
	Units                   VARCHAR(200),
	Units_Townhomes         NUMERIC(5,0),
	Units_SFH               NUMERIC(5,0),
	Units_Total             NUMERIC(5,0),
	Project                 VARCHAR(200),
	Acres                   NUMERIC(18,6),
	Project_Address         VARCHAR(200),
	Project_City            VARCHAR(200),
	Project_State           VARCHAR(2),
	Project_Zipcode         VARCHAR(200),
	Project_MSA             VARCHAR(200),
	Dates                   VARCHAR(200),
	Land_Acq_Date           TIMESTAMP_TZ,
	Target_Horizontal_Date  TIMESTAMP_TZ,
	Actual_Horizontal_Date  TIMESTAMP_TZ,
    
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_FUNDBUT_DEVELOPMENT PRIMARY KEY (hmy) 
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.FUNDBUT_DEVELOPMENT;