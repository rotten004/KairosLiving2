/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_unit_history;

CREATE OR REPLACE TABLE raw_yardi_etl.UNIT_HISTORY (

    hMy NUMBER(18, 0) NULL,
	hUnit NUMBER(18, 0) NULL,
	sType VARCHAR NULL,
	dtDate DATETIME NULL,
	cRent NUMBER(21, 2) NULL,
	cDeposit0 NUMBER(21, 2) NULL,
	dSqft NUMBER(21, 6) NULL,
	fSetAside NUMBER(9, 2) NULL,
	dUtilityAllowance NUMBER(21, 2) NULL,
	cContractRent NUMBER(18, 0) NULL,
	hRoom NUMBER(18, 0) NULL,
	hBed NUMBER(18, 0) NULL,
	iRDBasicRent NUMBER(18, 0) NULL,
	hRMNewRents NUMBER(18, 0) NULL,
	hUserModifiedBy NUMBER(18, 0) NULL,
	dtLastModified DATETIME NULL,
	dSec236BasicRent NUMBER(18, 0) NULL,
	dRentRestriction NUMBER(10, 2) NULL,
	tRowVersion timestamp NOT NULL,
	sAgent VARCHAR NULL,
	hAgent NUMBER(18, 0) NULL,
	dtCompleted DATETIME NULL,
	iActivityType int NULL,
	sNotes VARCHAR NULL,
	iIncomeAveragingRestriction int NULL,
	dHOMEIncomeRestriction NUMBER(10, 2) NULL,
	iHOMEType NUMBER(18, 0) NULL
, etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER
, etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP
 
    ,CONSTRAINT pk_unit_history PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.unit_history;