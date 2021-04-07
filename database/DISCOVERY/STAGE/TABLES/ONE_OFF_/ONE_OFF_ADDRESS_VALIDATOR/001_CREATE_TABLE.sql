/*CHANGE*/
CREATE OR REPLACE TABLE STAGE.ONE_OFF_ADDRESS_VALIDATOR (
	ADDRESS                             VARCHAR(255) NOT NULL
	,CITY                               VARCHAR(255) NOT NULL
	,STATE_CODE                         VARCHAR(50) NOT NULL
	,ZIP                                VARCHAR(15) NOT NULL
	,PORTFOLIO_TAG						VARCHAR(255)
	,ETL_INSERTED_DATE                  TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                    VARCHAR(100) NOT NULL
	,IS_CURRENT                         BOOLEAN NOT NULL
	,ETL_TASK_KEY                       NUMBER(38,0) NOT NULL
);

/*ROLLBACK*/
SELECT 1;