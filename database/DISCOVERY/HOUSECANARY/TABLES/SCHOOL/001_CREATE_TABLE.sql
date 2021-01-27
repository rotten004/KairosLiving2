/*CHANGE*/
CREATE TABLE HOUSECANARY.SCHOOL (
	TABLE_KEY                                   VARCHAR(40)
	,ADDRESS_FULL                               VARCHAR(255) NOT NULL
	,ELEMENTARY_CITY                            VARCHAR(255)
	,ELEMENTARY_VERIFIED_SCHOOL_BOUNDARIES      BOOLEAN
	,ELEMENTARY_DISTANCE_MILES                  NUMBER(18,4)
	,ELEMENTARY_NAME                            VARCHAR(255)
	,ELEMENTARY_ZIPCODE                         VARCHAR(5)
	,ELEMENTARY_PHONE                           VARCHAR(15)
	,ELEMENTARY_STATE                           VARCHAR(50)
	,ELEMENTARY_SCORE                           NUMBER(18,4)
	,ELEMENTARY_LEVEL                           VARCHAR(255)
	,ELEMENTARY_ADDRESS                         VARCHAR(255)
	,ELEMENTARY_ASSESSMENT_YEAR                 NUMBER(38,0)
	,MIDDLE_CITY                                VARCHAR(255)
	,MIDDLE_VERIFIED_SCHOOL_BOUNDARIES          BOOLEAN
	,MIDDLE_DISTANCE_MILES                      NUMBER(18,4)
	,MIDDLE_NAME                                VARCHAR(255)
	,MIDDLE_ZIPCODE                             VARCHAR(5)
	,MIDDLE_PHONE                               VARCHAR(15)
	,MIDDLE_STATE                               VARCHAR(50)
	,MIDDLE_SCORE                               NUMBER(18,4)
	,MIDDLE_LEVEL                               VARCHAR(255)
	,MIDDLE_ADDRESS                             VARCHAR(255)
	,MIDDLE_ASSESSMENT_YEAR                     NUMBER(38,0)
	,HIGH_CITY                                  VARCHAR(255)
	,HIGH_VERIFIED_SCHOOL_BOUNDARIES            BOOLEAN
	,HIGH_DISTANCE_MILES                        NUMBER(18,4)
	,HIGH_NAME                                  VARCHAR(255)
	,HIGH_ZIPCODE                               VARCHAR(5)
	,HIGH_PHONE                                 VARCHAR(15)
	,HIGH_STATE                                 VARCHAR(50)
	,HIGH_SCORE                                 NUMBER(18,4)
	,HIGH_LEVEL                                 VARCHAR(255)
	,HIGH_ADDRESS                               VARCHAR(255)
	,HIGH_ASSESSMENT_YEAR                       NUMBER(38,0)
	,ETL_TASK_KEY                               NUMBER(38,0) NOT NULL
	,ETL_INSERTED_DATE                          TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                            VARCHAR(100) NOT NULL
	,IS_CURRENT                                 BOOLEAN NOT NULL
	,HASH_DIFF_KEY                              VARCHAR(40)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS HOUSECANARY.SCHOOL
;