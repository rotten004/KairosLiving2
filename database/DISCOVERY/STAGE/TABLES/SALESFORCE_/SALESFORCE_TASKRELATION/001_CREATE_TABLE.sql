/*CHANGE*/ 
 
 CREATE OR REPLACE TABLE STAGE.SALESFORCE_TASKRELATION (
	Id                    VARCHAR(18)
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
); 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS STAGE.SALESFORCE_TASKRELATION;