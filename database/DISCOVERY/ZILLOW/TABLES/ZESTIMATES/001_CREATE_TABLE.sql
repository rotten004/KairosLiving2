/*CHANGE*/
CREATE TABLE ZILLOW.ZESTIMATES (
	TABLE_KEY                   VARCHAR(40)
	,ID                         VARCHAR(255) NOT NULL
	,ZPID                       NUMBER(38,0)
	,ADDRESS                    VARCHAR(255)
	,COORDINATES                VARIANT
	,ZESTIMATE                  NUMBER(38,0)
	,UPPER                      NUMBER(38,0)
	,LOWER                      NUMBER(38,0)
	,DATE                       DATE
	,RENTAL_LOWER               NUMBER(38,0)
	,RENTAL_UPPER               NUMBER(38,0)
	,RENTAL_DATE                DATE
	,RENTAL_ZESTIMATE           NUMBER(38,0)
	,FORECLOSUREZESTIMATE       VARCHAR(255)
	,ZILLOWURL                  VARCHAR(255)
	,ETL_TASK_KEY               NUMBER(38,0) NOT NULL
	,ETL_INSERTED_DATE          TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY            VARCHAR(100) NOT NULL
	,IS_CURRENT                 BOOLEAN NOT NULL
	,HASH_DIFF_KEY              VARCHAR(40)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS ZILLOW.ZESTIMATES
;