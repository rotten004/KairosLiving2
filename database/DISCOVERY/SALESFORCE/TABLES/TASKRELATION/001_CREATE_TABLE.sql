/*CHANGE*/ 
 
CREATE OR REPLACE TABLE SALESFORCE.TASKRELATION (
	TABLE_KEY              VARCHAR(50) NOT NULL
	,Id                    VARCHAR(18)
	,RelationId                    VARCHAR(18)
	,TaskId                    VARCHAR(18)
	,IsWhat                    BOOLEAN
	,AccountId                    VARCHAR(18)
	,CreatedDate                    DATE
	,CreatedById                    VARCHAR(18)
	,LastModifiedDate                    DATE
	,LastModifiedById                    VARCHAR(18)
	,SystemModstamp                    DATE
	,IsDeleted                    BOOLEAN
	,ETL_INSERTED_DATE                    TIMESTAMP_NTZ(9) NOT NULL 
	,ETL_INSERTED_BY                      VARCHAR(100) NOT NULL 
	,IS_CURRENT                           BOOLEAN NOT NULL 
	,ETL_TASK_KEY                         NUMBER(38,0) NOT NULL 
	,HASH_DIFF_KEY                        VARCHAR(40) NOT NULL 
	,CONSTRAINT PK_SALESFORCE_TASKRELATION  PRIMARY KEY(TABLE_KEY)
	,CONSTRAINT AK1_SALESFORCE_TASKRELATION  UNIQUE(ID, ETL_INSERTED_DATE))
; 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.TASKRELATION;